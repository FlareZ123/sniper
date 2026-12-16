import json
import os
from pathlib import Path
import subprocess
import tempfile
import unittest
from lean_missing_name_hints import hint_program, parse_hints, unresolved_names, validate_rows


def diagnostic(line, data, severity="error"):
    return json.dumps({"pos": {"line": line}, "severity": severity, "data": data}).encode() + b"\n"


class HintsTests(unittest.TestCase):
    def test_exact_unknown_names(self):
        names = ["foo", "A.good", "other"]
        raw = (diagnostic(2, "Unknown identifier `foo`") +
               diagnostic(3, "Unknown constant `foo`") +
               diagnostic(5, "Unknown constant `A.good`") +
               diagnostic(6, "Unknown identifier `A.good`") +
               diagnostic(7, "unrelated"))
        self.assertEqual(unresolved_names(raw, names), ["foo", "A.good"])
        self.assertEqual(unresolved_names(raw+b"broken", names), [])
        self.assertEqual(unresolved_names(raw, ["foo\n#eval 0"]), [])

    def test_late_missing_name_in_expanded_scope(self):
        names = [f"n{i}" for i in range(32)]
        raw = diagnostic(65, "Unknown constant `n31`")
        self.assertEqual(unresolved_names(raw, names), ["n31"])
        self.assertEqual(unresolved_names(raw, names + ["overflow"]), [])
        with self.assertRaises(ValueError):
            hint_program(names + ["overflow"])

    def test_bounded_hint_rows(self):
        row = dict(requested="good", count=5, matches=["A.good", "B.good", "C.good", "D.good"])
        raw = diagnostic(7, "SNIPER_NAME_HINT " + json.dumps(row), "information")
        self.assertEqual(parse_hints(raw, ["good"]), [row])
        for bad in (dict(row, count=3), dict(row, matches=["A.wrong", *row["matches"][1:]]),
                    dict(row, matches=list(reversed(row["matches"]))), dict(row, requested="wrong")):
            with self.assertRaises(ValueError):
                validate_rows([bad], ["good"])
        with self.assertRaises(ValueError):
            parse_hints(raw + raw, ["good"])
        with self.assertRaises(ValueError):
            parse_hints(raw.replace(b'"line": 7', b'"line": 8'), ["good"])
        with self.assertRaises(ValueError):
            hint_program(["a\n#eval 0"])

    @unittest.skipUnless(os.environ.get("SNIPER_LEAN_NAME_HINTS_LIVE") == "1", "optional real Lean regression")
    def test_real_compiled_module(self):
        with tempfile.TemporaryDirectory() as td:
            root = Path(td)
            source = "import Lean\nnamespace A\ntheorem good : True := True.intro\ndef foo : Nat := 1\nprivate theorem hidden : True := True.intro\nend A\nnamespace B\ntheorem good : True := True.intro\nend B\nnamespace C.A\ntheorem good : True := True.intro\nend C.A\n"
            (root / "SniperAuditSource.lean").write_text(source)
            names = ["good", "A.good", "foo", "hidden", "Nat.add"]
            (root / "SniperNameHints.lean").write_bytes(hint_program(names))
            env = dict(os.environ, LEAN_PATH=str(root))
            subprocess.check_call(["lean", "--json", "-o", "SniperAuditSource.olean", "SniperAuditSource.lean"], cwd=root, env=env, timeout=30)
            raw = subprocess.check_output(["lean", "--json", "SniperNameHints.lean"], cwd=root, env=env, timeout=30)
            self.assertEqual(parse_hints(raw, names), [
                dict(requested="good", count=3, matches=["A.good", "B.good", "C.A.good"]),
                dict(requested="A.good", count=1, matches=["C.A.good"]),
                dict(requested="foo", count=1, matches=["A.foo"]),
                dict(requested="hidden", count=0, matches=[]),
                dict(requested="Nat.add", count=0, matches=[])])


if __name__ == "__main__":
    unittest.main()
