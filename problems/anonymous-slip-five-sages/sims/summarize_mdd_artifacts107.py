#!/usr/bin/env python3
"""Validate and summarize ci_other107.py shard receipts; does not replay LRAT."""
import argparse
import hashlib
import json
import re
from collections import Counter, defaultdict
from pathlib import Path

HEX40 = re.compile(r"[0-9a-f]{40}\Z")
HEX64 = re.compile(r"[0-9a-f]{64}\Z")
PART = re.compile(r"(0|[1-9][0-9]*)/([1-9][0-9]*)\Z")


def need(ok, message):
    if not ok:
        raise ValueError(message)


def load(path, kind):
    need(path.is_file(), f"missing required file: {path}")
    try:
        value = json.loads(path.read_text(encoding="utf-8"))
    except (OSError, UnicodeError, json.JSONDecodeError) as exc:
        raise ValueError(f"cannot read {path}: {exc}") from exc
    need(isinstance(value, kind), f"{path} must contain {kind.__name__}")
    return value


def digest(path):
    h = hashlib.sha256()
    with path.open("rb") as stream:
        for block in iter(lambda: stream.read(1024 * 1024), b""):
            h.update(block)
    return h.hexdigest()


def key(record, mask, where):
    need(isinstance(record, dict) and record.get("mask") == mask, f"{where}: invalid record or mask")
    orbit, rows = record.get("orbit"), record.get("nrows")
    need(type(orbit) is int and orbit >= 0, f"{where}: invalid orbit")
    need(type(rows) is int and rows > 0, f"{where}: invalid nrows")
    match = PART.fullmatch(record.get("part", "")) if isinstance(record.get("part"), str) else None
    need(match is not None, f"{where}: malformed part")
    part, count = map(int, match.groups())
    need(part < count, f"{where}: part index outside partition")
    need(isinstance(record.get("ids_sha256"), str) and HEX64.fullmatch(record["ids_sha256"]),
         f"{where}: invalid ids_sha256")
    return orbit, part, count


def validate_partition(p, mask):
    need(p.get("mask") == mask, "partition mask mismatch")
    for name in ("canonicalI", "canonical", "fixed_collision", "nonforced", "stab"):
        need(type(p.get(name)) is int and p[name] >= 0, f"invalid partition {name}")
    need(p["canonical"] == p["fixed_collision"] + p["nonforced"], "partition totals disagree")
    need(isinstance(p.get("words_sha256"), str) and HEX64.fullmatch(p["words_sha256"]),
         "invalid partition words_sha256")
    need(isinstance(p.get("reps"), list) and mask in p["reps"], "mask is not a representative")
    cases = p.get("cases")
    need(isinstance(cases, list) and len(cases) == p["canonicalI"], "invalid partition cases")
    result = {}
    for c in cases:
        need(isinstance(c, dict), "invalid partition case")
        orbit = c.get("orbit")
        values = [c.get(x) for x in ("canonical", "bad", "remaining")]
        need(type(orbit) is int and orbit >= 0 and orbit not in result, "invalid/duplicate partition orbit")
        need(all(type(v) is int and v >= 0 for v in values), f"invalid counts in orbit {orbit}")
        canonical, bad, remaining = values
        need(canonical == bad + remaining, f"inconsistent counts in orbit {orbit}")
        result[orbit] = {"canonical": canonical, "bad": bad, "remaining": remaining}
    need(sum(c["canonical"] for c in result.values()) == p["canonical"], "case canonical total mismatch")
    need(sum(c["bad"] for c in result.values()) == p["fixed_collision"], "case collision total mismatch")
    need(sum(c["remaining"] for c in result.values()) == p["nonforced"], "case remaining total mismatch")
    return result


def summarize(root, run_id, mask, shards):
    need(run_id.isdigit(), "run_id must contain decimal digits only")
    need(shards > 0, "shards must be positive")
    need(root.is_dir(), f"artifact root does not exist: {root}")
    partition = load(root / "partition.json", dict)
    cases = validate_partition(partition, mask)
    npz = root / "partition.npz"
    need(npz.is_file() and npz.stat().st_size > 0, "missing/empty partition.npz")
    fingerprint = json.dumps(partition, sort_keys=True, separators=(",", ":"))
    revisions, manifests, checked, unknown, shard_info = set(), {}, {}, {}, []

    for shard in range(shards):
        d = root / f"shard-{shard}"
        need(d.is_dir(), f"missing shard directory {d}")
        rev = (d / "revision.txt").read_text(encoding="ascii").strip() if (d / "revision.txt").is_file() else ""
        need(HEX40.fullmatch(rev) is not None, f"shard {shard}: invalid/missing source revision")
        revisions.add(rev)
        part = load(d / "partition.json", dict)
        need(json.dumps(part, sort_keys=True, separators=(",", ":")) == fingerprint,
             f"shard {shard}: partition differs")
        manifest = load(d / "manifest.json", list)
        receipts = load(d / "receipts.json", list)
        unresolved = load(d / "unknown.json", list)
        local = {}
        for i, record in enumerate(manifest):
            k = key(record, mask, f"shard {shard} manifest[{i}]")
            need(k[0] in cases and cases[k[0]]["remaining"] > 0, f"manifest references empty orbit {k[0]}")
            need(k not in manifests, f"duplicate manifest job {k}")
            local[k] = record
            manifests[k] = (record, shard)

        def classify(records, target, label):
            for i, record in enumerate(records):
                k = key(record, mask, f"shard {shard} {label}[{i}]")
                need(k in local, f"{label} references a job absent from shard {shard}: {k}")
                need(k not in checked and k not in unknown, f"job classified more than once: {k}")
                need(record["ids_sha256"] == local[k]["ids_sha256"] and record["nrows"] == local[k]["nrows"],
                     f"{label} disagrees with manifest for {k}")
                target[k] = record

        classify(receipts, checked, "receipts")
        classify(unresolved, unknown, "unknown")
        for k in local:
            need((k in checked) != (k in unknown), f"manifest job lacks exactly one classification: {k}")
        for k, r in ((k, checked[k]) for k in local if k in checked):
            need(r.get("status") == 20 and type(r.get("actions")) is int and r["actions"] > 0,
                 f"checked receipt {k} lacks UNSAT/checker-pass evidence")
            for field in ("cnf_sha256", "word_sha256", "lrat_sha256"):
                need(isinstance(r.get(field), str) and HEX64.fullmatch(r[field]), f"checked receipt {k}: invalid {field}")
        for k, r in ((k, unknown[k]) for k in local if k in unknown):
            need(type(r.get("status")) is int, f"unknown receipt {k}: invalid status")
            w = r.get("witness")
            if w is not None:
                need(isinstance(w, str) and len(w) == 100 and set(w) <= set("012"),
                     f"unknown receipt {k}: malformed witness")
        shard_info.append({
            "shard": shard, "manifest_jobs": len(manifest), "checker_pass_jobs": len(receipts),
            "unknown_jobs": len(unresolved), "manifest_sha256": digest(d / "manifest.json"),
            "receipts_sha256": digest(d / "receipts.json"), "unknown_sha256": digest(d / "unknown.json"),
            "partition_sha256": digest(d / "partition.json"), "source_revision": rev,
        })

    need(len(revisions) == 1, "shards do not share one source revision")
    by_orbit = defaultdict(list)
    for k, (record, shard) in manifests.items():
        by_orbit[k[0]].append((k, record, shard))
    for orbit, case in cases.items():
        entries = by_orbit.get(orbit, [])
        if case["remaining"] == 0:
            need(not entries, f"empty orbit {orbit} unexpectedly has jobs")
            continue
        need(bool(entries), f"nonempty orbit {orbit} has no jobs")
        counts = {k[2] for k, _, _ in entries}
        need(len(counts) == 1, f"orbit {orbit} has inconsistent part counts")
        count = next(iter(counts))
        need({k[1] for k, _, _ in entries} == set(range(count)), f"orbit {orbit} has missing parts")
        rows = [r["nrows"] for _, r, _ in entries]
        need(sum(rows) == case["remaining"] and max(rows) - min(rows) <= 1,
             f"orbit {orbit} rows do not form a balanced complete partition")
    for i, (k, (_, shard)) in enumerate(sorted(manifests.items(), key=lambda item: (item[0][0], item[0][1]))):
        need(shard == i % shards, f"job {k} is in shard {shard}, expected deterministic shard {i % shards}")

    total_rows = sum(r["nrows"] for r, _ in manifests.values())
    checked_rows = sum(r["nrows"] for r in checked.values())
    unknown_rows = sum(r["nrows"] for r in unknown.values())
    need(total_rows == partition["nonforced"] and checked_rows + unknown_rows == total_rows,
         "manifest/classification row totals do not cover partition")
    orbit_summary = []
    for orbit in sorted(cases):
        cr = [r for (o, _, _), r in checked.items() if o == orbit]
        ur = [r for (o, _, _), r in unknown.items() if o == orbit]
        orbit_summary.append({"orbit": orbit, "partition_rows": cases[orbit]["remaining"],
                              "checker_pass_jobs": len(cr), "checker_pass_rows": sum(r["nrows"] for r in cr),
                              "unknown_jobs": len(ur), "unknown_rows": sum(r["nrows"] for r in ur)})
    statuses = Counter(str(r["status"]) for r in unknown.values())
    return {
        "schema": "sniper.mdd107-artifact-summary.v1", "run_id": run_id, "mask": mask,
        "source_revision": next(iter(revisions)), "shards": shards,
        "extraction_status": "all-jobs-have-recorded-checker-pass" if not unknown else "partial",
        "partition": {"canonical_interior_orbits": partition["canonicalI"],
                      "canonical_rows": partition["canonical"], "fixed_collision_rows": partition["fixed_collision"],
                      "nonforced_rows": partition["nonforced"], "words_sha256": partition["words_sha256"],
                      "partition_npz_bytes": npz.stat().st_size, "partition_npz_sha256": digest(npz)},
        "jobs": {"manifest": len(manifests), "checker_pass": len(checked), "unknown": len(unknown),
                 "unknown_statuses": dict(sorted(statuses.items()))},
        "rows": {"manifest": total_rows, "checker_pass": checked_rows, "unknown": unknown_rows},
        "lrat_receipts": {"recorded_checker_pass_actions": sum(r["actions"] for r in checked.values()),
                          "maximum_actions_in_one_job": max((r["actions"] for r in checked.values()), default=0)},
        "by_orbit": orbit_summary, "shard_artifacts": shard_info,
        "scope_note": ("Validates artifact structure, shard coverage, common source revision and recorded receipts. "
                       "Does not independently replay LRAT, verify source-model fidelity, or establish a solution/novelty."),
    }


def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--root", required=True)
    p.add_argument("--run-id", required=True)
    p.add_argument("--mask", required=True, type=int)
    p.add_argument("--shards", required=True, type=int)
    p.add_argument("--output", required=True)
    a = p.parse_args()
    result = summarize(Path(a.root), a.run_id, a.mask, a.shards)
    out = Path(a.output)
    out.mkdir(parents=True, exist_ok=True)
    target = out / "summary.json"
    target.write_text(json.dumps(result, indent=2, sort_keys=True) + "\n", encoding="utf-8")
    print(json.dumps({"run_id": a.run_id, "mask": a.mask, "source_revision": result["source_revision"],
                      "extraction_status": result["extraction_status"], "jobs": result["jobs"],
                      "rows": result["rows"], "summary": str(target)}, sort_keys=True), flush=True)


if __name__ == "__main__":
    main()
