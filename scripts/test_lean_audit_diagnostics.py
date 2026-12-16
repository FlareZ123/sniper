#!/usr/bin/env python3
import contextlib
import io
import json
from pathlib import Path
import tempfile
import unittest

from lean_audit_diagnostics import (INVENTORY_SCHEMA, LOG_BYTES, MAX_MANIFEST,
                                    MAX_NAME, MAX_AUDIT_LOG, report)


def write_manifest(path, record):
    path.mkdir(parents=True, exist_ok=True)
    (path / "manifest.json").write_text(json.dumps(record), encoding="utf-8")


def capture(root, batch=False, module=False):
    output = io.StringIO()
    with contextlib.redirect_stdout(output):
        report(root, batch, module)
    raw = output.getvalue()
    assert "##[" not in raw and "::" not in raw
    return [json.loads(line.split(" ", 1)[1]) for line in raw.splitlines()]


class DiagnosticsTests(unittest.TestCase):
    def setUp(self):
        self.tmp = tempfile.TemporaryDirectory()
        self.addCleanup(self.tmp.cleanup)
        self.root = Path(self.tmp.name) / "out"

    def test_missing_and_invalid_manifest(self):
        self.assertEqual(capture(self.root)[0]["preview_status"], "missing-or-nonordinary")
        self.root.mkdir()
        (self.root / "manifest.json").write_bytes(b"!" * (MAX_MANIFEST + 1))
        self.assertEqual(capture(self.root)[0]["preview_status"], "unavailable")

    def test_compile_failure_preview_is_bounded_and_escaped(self):
        write_manifest(self.root, {"status": "compile-failed-or-source-changed",
                                  "compile": {"status": "fail", "exit_code": 1}})
        data = b"::error::first\n" + b"x" * (3 * LOG_BYTES) + b"\n##[last]"
        (self.root / "compile.log").write_bytes(data)
        manifest, log = capture(self.root)
        self.assertEqual(manifest["phases"]["compile"]["exit_code"], 1)
        self.assertEqual(log["omitted_bytes"], len(data) - 2 * LOG_BYTES)
        self.assertTrue(log["head"].startswith("::error::first"))
        self.assertTrue(log["tail"].endswith("##[last]"))

    def test_strict_failure_and_nested_named_result(self):
        write_manifest(self.root, {"status": "statement-check-failed-or-input-changed",
                                  "statement_check": {"status": "fail"}})
        nested = self.root / "named-audit"
        write_manifest(nested, {"status": "audited-within-allowlist", "audit": {"status": "pass"}})
        (nested / "statement-check.log").write_text("wrong type", encoding="utf-8")
        outer, log, inner = capture(self.root)
        self.assertEqual(log["log"], "named-audit/statement-check.log")
        self.assertEqual(inner["status"], "audited-within-allowlist")
        self.assertEqual(outer["status"], "statement-check-failed-or-input-changed")

    def test_batch_keeps_failed_and_passing_cases_distinct(self):
        write_manifest(self.root, {"results": [{"id": "01", "status": "fail"},
                                               {"id": "02", "status": "pass"}]})
        write_manifest(self.root / "01", {"status": "unparsed", "audit": {"status": "pass"}})
        (self.root / "01" / "audit.log").write_text("unexpected output", encoding="utf-8")
        write_manifest(self.root / "02", {"status": "audited-outside-allowlist", "results": [
            {"declaration": "X.bad", "outside_allowlist": ["X.extra"]}]})
        batch, first, log, second = capture(self.root, True)
        self.assertEqual([x["status"] for x in batch["cases"]], ["fail", "pass"])
        self.assertEqual(first["status"], "unparsed")
        self.assertEqual(log["log"], "01/audit.log")
        self.assertEqual(second["outside_allowlist"][0]["axioms"], ["X.extra"])

    def test_gzip_transport_pins_are_distinct(self):
        transport = {"format": "gzip", "archive_blob": "a" * 40,
                     "archive_sha256": "b" * 64, "archive_bytes": 77,
                     "decoded_blob": "c" * 40, "decoded_sha256": "d" * 64,
                     "decoded_bytes": 120, "unexpected": "omit"}
        write_manifest(self.root, {"source": "proof.lean.gz", "source_blob": "c" * 40,
                                  "source_transport": transport})
        result = capture(self.root)[0]
        self.assertEqual(result["source_blob"], "c" * 40)
        self.assertEqual(result["source_transport"],
                         {k: v for k, v in transport.items() if k != "unexpected"})

    def test_inventory_exact_names_bounded_previews_and_paging(self):
        names = ["Multiplier50.quadratic_conjugate", "Multiplier50.shift3_correct",
                 "Z" * (MAX_NAME + 1)]
        rows = [dict(name=name, kind="theorem", private=False,
                     simple_nonprivate_name=True, axioms=["propext", "Quot.sound"], universes=["u"],
                     type="::error::" + "x" * 300, type_truncated=False)
                for name in names]
        write_manifest(self.root, {"schema": INVENTORY_SCHEMA,
                                   "status": "inventoried-not-statement-checked",
                                   "page": dict(total=6, offset=2, limit=3,
                                                next_offset=5, rows=rows)})
        manifest, page, first, second, third = capture(self.root)
        self.assertEqual(page["inventory_page"],
                         dict(total=6, offset=2, limit=3, next_offset=5, rows=3))
        self.assertEqual(first["name"], names[0])
        self.assertEqual(second["name"], names[1])
        self.assertEqual(first["inventory_row"], 2)
        self.assertEqual(first["axiom_count"], 2)
        self.assertEqual(first["axioms"], ["propext", "Quot.sound"])
        self.assertFalse(first["axioms_omitted"])
        self.assertEqual(first["universes"], ["u"])
        self.assertEqual(page["next_inventory_selector"], "@inventory:5:3")
        self.assertEqual(len(first["type_preview"]), 240)
        self.assertTrue(first["type_preview_truncated"])
        self.assertTrue(third["name_omitted"])
        self.assertIsNone(third["name"])
        self.assertEqual(manifest["status"], "inventoried-not-statement-checked")

    def test_filtered_inventory_reports_scope_and_complete_or_omitted_names(self):
        row = dict(name="A.clean", kind="theorem", private=False, simple_nonprivate_name=True,
                   type="True", type_truncated=False, axioms=["x" * 1025], universes=[])
        record = {"schema": INVENTORY_SCHEMA, "status": "inventoried-not-statement-checked",
                  "inventory_scope": "noninternal",
                  "page": dict(total=2, offset=0, limit=1, next_offset=1, rows=[row],
                               scope="noninternal", unfiltered_total=526)}
        write_manifest(self.root, record)
        _, page, result = capture(self.root)
        self.assertEqual(page["inventory_page"]["unfiltered_total"], 526)
        self.assertEqual(page["next_inventory_selector"], "@inventory-noninternal:1:1")
        self.assertEqual(result["axiom_count"], 1)
        self.assertIsNone(result["axioms"])
        self.assertTrue(result["axioms_omitted"])
        self.assertEqual(result["universes"], [])
        record["page"]["unfiltered_total"] = 1
        write_manifest(self.root, record)
        self.assertEqual(capture(self.root)[1]["inventory_preview"], "invalid-page")
        record["page"]["unfiltered_total"] = 526
        del record["inventory_scope"]
        write_manifest(self.root, record)
        self.assertEqual(capture(self.root)[1]["inventory_preview"], "invalid-page")

    def test_inventory_empty_page_invalid_page_and_failed_status(self):
        record = {"schema": INVENTORY_SCHEMA, "status": "inventoried-not-statement-checked",
                  "page": dict(total=0, offset=0, limit=32, next_offset=None, rows=[])}
        write_manifest(self.root, record)
        self.assertEqual(capture(self.root)[1]["inventory_page"]["rows"], 0)
        record["page"]["limit"] = 33
        write_manifest(self.root, record)
        self.assertEqual(capture(self.root)[1]["inventory_preview"], "invalid-page")
        record["status"] = "inventory-failed-or-input-changed"
        write_manifest(self.root, record)
        self.assertEqual(len(capture(self.root)), 1)

    def test_unresolved_names_are_exact_and_position_checked(self):
        write_manifest(self.root, {"schema": 1, "status": "audit-failed-or-input-changed",
                                  "audit": {"status": "fail"},
                                  "declarations": ["quadratic_conjugate", "inverse_bezout", "clean"]})
        def error(line, text):
            return json.dumps(dict(severity="error", pos={"line": line}, data=text))
        tick = chr(96)
        unknown = lambda kind, name: "Unknown " + kind + " " + tick + name + tick
        data = "\n".join([error(2, unknown("identifier", "quadratic_conjugate")),
                          error(3, unknown("constant", "quadratic_conjugate")),
                          error(5, unknown("constant", "inverse_bezout")),
                          error(2, unknown("identifier", "clean")),
                          error(6, "arbitrary error")])
        logpath = self.root / "audit.log"
        logpath.write_text(data, encoding="utf-8")
        manifest, hint, log = capture(self.root)
        self.assertEqual(hint["unresolved_requested_names"], ["quadratic_conjugate", "inverse_bezout"])
        self.assertEqual(hint["inventory_selector"], "@inventory:0:32")
        self.assertEqual(manifest["status"], "audit-failed-or-input-changed")
        self.assertEqual(log["phase"], "audit")
        logpath.write_bytes(b"x" * (MAX_AUDIT_LOG + 1))
        self.assertEqual(len(capture(self.root)), 2)

    def test_expanded_scope_late_axiom_and_missing_name(self):
        names = [f"n{i}" for i in range(32)]
        results = [dict(declaration=n, outside_allowlist=[]) for n in names]
        results[-1]["outside_allowlist"] = ["Unexpected.ax"]
        write_manifest(self.root, {"schema": 1, "status": "audited-outside-allowlist",
                                  "declarations": names, "results": results})
        manifest = capture(self.root)[0]
        self.assertEqual(manifest["outside_allowlist_count"], 1)
        self.assertEqual(manifest["outside_allowlist"][0]["declaration"], "n31")
        write_manifest(self.root, {"schema": 1, "status": "audit-failed-or-input-changed",
                                  "audit": {"status": "fail"}, "declarations": names})
        (self.root / "audit.log").write_text(json.dumps(
            {"severity": "error", "pos": {"line": 65}, "data": "Unknown constant `n31`"}))
        self.assertEqual(capture(self.root)[1]["unresolved_requested_names"], ["n31"])

    def test_namespace_hint_preview_keeps_failed_audit(self):
        record = {"schema": 1, "status": "audit-failed-or-input-changed",
                  "audit": {"status": "fail"}, "declarations": ["good"],
                  "name_hints": {"status": "navigation-only", "requested": ["good"],
                                 "rows": [{"requested": "good", "count": 2,
                                           "matches": ["A.good", "B.good"]}]}}
        write_manifest(self.root, record)
        (self.root / "audit.log").write_text(json.dumps(
            {"severity": "error", "pos": {"line": 2}, "data": "Unknown identifier `good`"}))
        manifest, unresolved, hint, log = capture(self.root)
        self.assertEqual(manifest["status"], "audit-failed-or-input-changed")
        self.assertEqual(unresolved["unresolved_requested_names"], ["good"])
        self.assertEqual(hint["namespace_hint"]["matches"], ["A.good", "B.good"])
        record["name_hints"]["rows"][0]["matches"] = ["A.wrong", "B.good"]
        write_manifest(self.root, record)
        self.assertEqual(len(capture(self.root)), 3)

    def test_no_follow_symlink_or_untrusted_log_field(self):
        write_manifest(self.root, {"status": "compile-failed", "compile": {"status": "fail", "log": "../secret"}})
        secret = self.root.parent / "secret"
        secret.write_text("never print", encoding="utf-8")
        (self.root / "compile.log").symlink_to(secret)
        self.assertEqual(len(capture(self.root)), 1)


    def module_manifest(self, status, **changes):
        record = dict(schema="sniper-lean-module-audit-v1", status=status,
                      revision="a" * 40, target_module="Final",
                      modules=[dict(module=name, source=f"problems/p/sims/{name}.lean",
                                    blob=ch * 40, compile=None, kernel_replay=None)
                               for name, ch in (("Base", "b"), ("Final", "c"))])
        record.update(changes)
        return record

    def test_module_compile_failure_ignores_passing_and_unrun_logs(self):
        record = self.module_manifest("compile-failed")
        record["modules"][0]["compile"] = {"status": "pass"}
        record["modules"][1]["compile"] = {"status": "fail", "exit_code": 1}
        write_manifest(self.root, record)
        (self.root / "Base.compile.log").write_text("passing noise")
        (self.root / "Final.compile.log").write_text(json.dumps(
            {"severity": "error", "pos": {"line": 7}, "data": "::error:: proof failed"}))
        (self.root / "audit.log").write_text("unrun noise")
        summary, base, final, log = capture(self.root, module=True)
        self.assertEqual(summary["revision"], "a" * 40)
        self.assertEqual(base["compile"]["status"], "pass")
        self.assertEqual(final["blob"], "c" * 40)
        self.assertEqual(final["kernel_replay"]["status"], "not-run")
        self.assertEqual(log["log"], "Final.compile.log")
        self.assertEqual(log["error_scan"]["errors"][0]["pos"]["line"], 7)
        self.assertEqual(log["error_scan"]["errors"][0]["data"], "::error:: proof failed")

    def test_module_kernel_and_unparsed_statement_failure(self):
        record = self.module_manifest("kernel-replay-failed-or-input-changed")
        for item in record["modules"]:
            item["compile"] = {"status": "pass"}
        record["modules"][0]["kernel_replay"] = {"status": "fail"}
        write_manifest(self.root, record)
        (self.root / "Base.kernel.log").write_text("kernel error")
        self.assertEqual(capture(self.root, module=True)[-1]["log"], "Base.kernel.log")
        for item in record["modules"]:
            item["kernel_replay"] = {"status": "pass"}
        record.update(status="statement-check-unparsed", audit={"status": "pass"},
                      statement_check={"status": "pass"})
        write_manifest(self.root, record)
        (self.root / "statement-check.log").write_text("unexpected statement markers")
        self.assertEqual(capture(self.root, module=True)[-1]["log"], "statement-check.log")

    def test_module_success_and_inventory_keep_status_without_log_dump(self):
        record = self.module_manifest("statements-match-outside-allowlist",
                                      results=[{"declaration": "X.bad", "outside_allowlist": ["X.extra"]}],
                                      declarations=["X.bad"], matched_declarations=["X.bad"])
        for item in record["modules"]:
            item.update(compile={"status": "pass"}, kernel_replay={"status": "pass"})
        record.update(audit={"status": "pass"}, statement_check={"status": "pass"})
        write_manifest(self.root, record)
        (self.root / "audit.log").write_text("full log belongs to artifact")
        summary, _, _ = capture(self.root, module=True)
        self.assertEqual(summary["outside_allowlist_count"], 1)
        self.assertEqual(summary["matched_declarations_count"], 1)
        record.update(status="inventoried-not-statement-checked",
                      inventory_request={"module": "Final", "offset": 0, "limit": 16},
                      inventory_page={"total": 40, "offset": 0, "limit": 16, "next_offset": 16})
        write_manifest(self.root, record)
        summary, _, _ = capture(self.root, module=True)
        self.assertEqual(summary["inventory_page"]["next_offset"], 16)

    def test_module_diagnostic_rejects_bad_names_and_symlinks(self):
        self.assertEqual(capture(self.root, module=True)[0]["preview_status"],
                         "missing-or-nonordinary")
        record = self.module_manifest("compile-failed")
        record["modules"][1]["module"] = "../secret"
        write_manifest(self.root, record)
        self.assertEqual(capture(self.root, module=True)[0]["preview_status"], "unavailable")
        record["modules"][1]["module"] = "Final"
        record["modules"][1]["compile"] = {"status": "fail", "log": "../secret"}
        write_manifest(self.root, record)
        secret = self.root.parent / "secret"
        secret.write_text("must not be printed")
        (self.root / "Final.compile.log").symlink_to(secret)
        summary, _, _, missing = capture(self.root, module=True)
        self.assertEqual(missing["preview_status"], "missing-or-nonordinary")
        self.assertNotIn("must not be printed", str(missing))


if __name__ == "__main__":
    unittest.main()
