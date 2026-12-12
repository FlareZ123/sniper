"""Exact row and orbit coverage for the A40 type-3 k=0 sweep."""
import argparse, collections, gzip, hashlib, json, pathlib, subprocess

NAMES = ("candidates", "profiles", "subnodes", "packnodes", "disjoint",
         "fano", "ground", "pair", "surviving_rows")
def sha(data):
    return hashlib.sha256(data).hexdigest()

def summarize(rows, n):
    ids, counts, witnesses = [], collections.Counter(), []
    for line in rows.decode().splitlines():
        if line.startswith("WITNESS "):
            witnesses.append(line)
            continue
        a=line.split()
        ids.append(int(a[0]))
        if a[1:] == ["COLLISION"]:
            counts["collision"] += 1
        else:
            assert len(a)==10, line
            counts["packed"] += 1
            counts.update(dict(zip(NAMES, map(int,a[1:]))))
    assert ids==list(range(n)), (len(ids),n)
    assert counts["collision"]+counts["packed"]==n
    assert len(witnesses)==counts["surviving_rows"]
    return dict(counts)

def reps(path):
    a=[list(map(int,l.split())) for l in pathlib.Path(path).read_text().splitlines()]
    b=[r for r in a if r[0]==0]
    assert len(b)==228 and [r[1] for r in b]==list(range(228))
    assert sum(r[2] for r in b)==36960
    return b

def run(args):
    a=reps(args.reps)
    out=pathlib.Path(args.out)
    out.mkdir(parents=True,exist_ok=True)
    records=[]
    for r in a[228*args.shard//32:228*(args.shard+1)//32]:
        k,i,m,*b=r
        b=list(map(str,b))
        rr=subprocess.check_output([args.pack,"list",*b])
        n=len(rr.splitlines())
        assert len(set(rr.splitlines()))==n
        rp=out/f"{i}.R.txt"
        rp.write_bytes(rr)
        data=subprocess.check_output([args.pack,"pack",*b,str(rp),"0",str(n)])
        counts=summarize(data,n)
        for name,val in (("R",rr),("rows",data)):
            (out/f"{i}.{name}.gz").write_bytes(gzip.compress(val,mtime=0))
        rp.unlink()
        rec=dict(id=i,mass=m,basis=b,R=n,R_sha256=sha(rr),rows_sha256=sha(data),counts=counts)
        records.append(rec)
        print(json.dumps(rec,sort_keys=True),flush=True)
    (out/"summary.json").write_text(json.dumps(records,indent=2,sort_keys=True)+"\n")

def aggregate(args):
    a=reps(args.reps)
    allrecords=[]
    total=collections.Counter()
    for path in pathlib.Path(args.root).glob("*/summary.json"):
        for r in json.loads(path.read_text()):
            i=r["id"]
            expected=a[i]
            assert r["mass"]==expected[2] and list(map(int,r["basis"]))==expected[3:]
            rr=gzip.decompress((path.parent/f"{i}.R.gz").read_bytes())
            rows=gzip.decompress((path.parent/f"{i}.rows.gz").read_bytes())
            assert sha(rr)==r["R_sha256"] and sha(rows)==r["rows_sha256"]
            assert len(rr.splitlines())==len(set(rr.splitlines()))==r["R"]
            assert summarize(rows,r["R"])==r["counts"]
            total.update(r["counts"])
            allrecords.append(r)
    allrecords.sort(key=lambda r:r["id"])
    assert [r["id"] for r in allrecords]==list(range(228))
    assert sum(r["mass"] for r in allrecords)==36960
    assert sum(r["R"] for r in allrecords)==total["packed"]+total["collision"]
    result=dict(representatives=228,raw_bottoms=36960,totals=total,records=allrecords)
    pathlib.Path(args.out).write_text(json.dumps(result,sort_keys=True,indent=2)+"\n")
    print("COMPLETE COVERAGE",json.dumps({k:v for k,v in result.items() if k!="records"},sort_keys=True))

if __name__=="__main__":
    p=argparse.ArgumentParser()
    s=p.add_subparsers(dest="cmd",required=True)
    q=s.add_parser("run")
    q.add_argument("reps");q.add_argument("pack");q.add_argument("shard",type=int);q.add_argument("out")
    q=s.add_parser("aggregate")
    q.add_argument("reps");q.add_argument("root");q.add_argument("out")
    a=p.parse_args()
    (run if a.cmd=="run" else aggregate)(a)
