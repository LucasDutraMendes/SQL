"""Structural checks; not a substitute for SQL Server execution."""
from pathlib import Path
import re
import unittest

ROOT = Path(__file__).resolve().parents[1] / "AdventureWorks2017"

class ModulesTest(unittest.TestCase):
    def test_all_twelve_modules_have_one_script(self):
        dirs = sorted(p for p in ROOT.iterdir() if p.is_dir())
        self.assertEqual(len(dirs), 12)
        for number, directory in enumerate(dirs, start=1):
            with self.subTest(module=number):
                self.assertTrue(directory.name.startswith(f"{number:02d}_"))
                script = directory / f"module_{number:02d}.sql"
                self.assertTrue(script.is_file())
                self.assertGreater(len(script.read_text(encoding="utf-8-sig").strip()), 100)

    def test_utf8_without_bom_and_closed_comments(self):
        for script in sorted(ROOT.glob("*/module_*.sql")):
            with self.subTest(script=script.name):
                raw = script.read_bytes()
                self.assertFalse(raw.startswith(b"\xef\xbb\xbf"))
                text = raw.decode("utf-8")
                self.assertEqual(text.count("/*"), text.count("*/"))

    def test_database_context_not_overridden(self):
        for script in sorted(ROOT.glob("*/module_*.sql")):
            with self.subTest(script=script.name):
                text = script.read_text(encoding="utf-8-sig")
                self.assertIsNone(re.search(r"^\s*USE\s+", text, re.IGNORECASE | re.MULTILINE))

if __name__ == "__main__":
    unittest.main()
