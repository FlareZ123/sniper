#!/usr/bin/env python3
"""Verify shard coverage; preserve exact raw receipts and unresolved cases."""
import gzip, json, pathlib, sys
from rank7_m34_rectangular import keys
root=pathlib.Path(sys.argv[1]);out=pathlib.Path(sys.argv[2])
mode=sys.argv[3] if len(sys.argv)>3 else "p9"
assert mode in ("p8","p9")
expected,D=keys(8,8,9,17) if mode=="p8" else keys(9,14,8,17)
shard_count=16 if mode=="p8" else 8
seen={}; shards=[]; allbad=[]; failures=[]
for p in sorted(root.glob(f"m34-{mode}-*")):
    summary=json.loads((p/"summary.json").read_text())
    records=[json.loads(l) for l in (p/"keys.jsonl").read_text().splitlines()]
    sk=summary["shard"]; n=summary["shards"]
    assert n==shard_count and {tuple(r["key"]) for r in records}==set(expected[sk::n]) and len(records)==len(expected[sk::n])
    assert not (set(seen)&{tuple(r["key"]) for r in records})
    for r in records:
        assert (r["counts"] is None and not r["bad"]) or (r["counts"][-1]==len(r["bad"]))
        seen[tuple(r["key"])]=r
    b=sorted(x for r in records for x in r["bad"])
    assert (p/"bad.txt").read_text()=="".join(x+"\n" for x in b)
    s=(p/"support.txt").read_text()
    classes=[l for l in s.splitlines() if l.startswith("CLASS ")]
    sup=[l for l in s.splitlines() if l.startswith("SUPPORT ")]
    fail=[l for l in s.splitlines() if l.startswith("FAIL ")]
    assert len(classes)==len(sup)==len(b)==summary["bad"]==summary["support_records"] and len(fail)==summary["unresolved"]
    for i,(l,x) in enumerate(zip(classes,b)):
        c=l.split();v=x.split();assert c[1]==str(i) and c[2:4]==v[1:3] and c[4:]==v[4:]
    allbad.extend(b); failures.extend(fail)
    shards.append({"summary":summary,"support":s})
assert len(shards)==shard_count and {s["summary"]["shard"] for s in shards}==set(range(shard_count))
assert set(seen)==set(expected) and len(allbad)==len(set(allbad))
totals=[sum(r["counts"][i] for r in seen.values() if r["counts"] is not None) for i in range(8)]
summary={"keys":len(seen),"skips":sum(r["counts"] is None for r in seen.values()),"totals":totals,"bad":len(allbad),"unresolved":len(failures),"dimensions":{}}
for k,r in seen.items():
    label=f"{k[0]}x{k[1]}"
    v=summary["dimensions"].setdefault(label,[0,0,0,0])
    v[0]+=1
    if r["counts"] is None: v[1]+=1
    else: v[2]+=r["counts"][-2];v[3]+=r["counts"][-1]
data={"summary":summary,"records":[seen[k] for k in sorted(seen)],"shards":shards}
out.mkdir(parents=True,exist_ok=True)
(out/f"rank7-m34-{mode}-ci.json.gz").write_bytes(gzip.compress(json.dumps(data,sort_keys=True,separators=(",",":")).encode(),mtime=0))
(out/f"rank7-m34-{mode}-ci-summary.json").write_text(json.dumps(summary,sort_keys=True,indent=2)+"\n")
print(json.dumps(summary,sort_keys=True))
