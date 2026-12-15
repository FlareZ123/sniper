#!/usr/bin/env python3
"""Three q8 rows, intrinsic K=6, exact necessary projected formulas.

Use pinned corrected A54 code (not the superseded anomalous-target clause).
Replace only the global counterexample threshold, supply the new exact
scalar ledger, and append exact regular-group parity and Hall matching.
No bound on the actual host or on unrepresented regular paths.
"""
import argparse, concurrent.futures, hashlib, json, sys, types
from pathlib import Path
from three_ledger122_k6 import allcases
PIN="5f4e97a68e06f683b33feb73aae828df721a7fcf"

def load(reference):
    p=Path(reference)/"three5_55_54corrected.py"
    raw=p.read_bytes()
    assert hashlib.sha1(f'blob {len(raw)}\0'.encode()+raw).hexdigest()==PIN
    src=raw.decode()
    def replace_once(old,new):
        nonlocal src
        assert src.count(old)==1,old
        src=src.replace(old,new)
    replace_once("q.min(list(odd.values()),7)","q.min(list(odd.values()),8)")
    replace_once("2*max(0,7-3-1)","2*max(0,8-3-1)")
    replace_once("\n return q\n\ndef solve_case",'''
 if level>=9:
  from parity122 import impose_parity
  records={v:[(i,a,Tag(i,a,v)) for i in S for a in W if len({i,a,v})==3] for v in W}
  blues={(i,a,v):q.conj(t,-redtags.get((i,a,v),Z)) for v in W for i,a,t in records[v]}
  for v in W:
   impose_parity(q,v,W,False,odd,G,Q,R,F,Pa,records,ordinary,outward,blues,pure5_possible=False)
  for i in S:
   M=[h for h in S if h!=i and (i,h) in arcs and (h,i) in arcs]
   H={}
   for v in W:
    if v==i:continue
    z=zeros[i,v]
    hs=[]
    for h in M:
     if h==v:continue
     x=H[v,h]=q.v(('Hall122',i,v,h));hs.append(x)
     q.add(-x,z);q.add(-x,F(i,h,v))
    q.exact(hs,1,z)
    q.add(-R(i,v),R(v,i),-z,*hs)
    # A bad zero needs a mutual source distinct from the target.
    q.add(-R(i,v),-R(v,i),*[Tag(i,a,v) for a in W if a not in (i,v)],
          *[F(i,h,v) for h in M if h!=v])
   for h in M:q.max([x for (v,k),x in H.items() if k==h],1)
   for a in W:
    if a==i:continue
    q.exact([redtags.get((i,a,v),Z) for v in W if v not in (i,a)],1,q.conj(R(i,a),-R(a,i)))
 return q

def solve_case''')
    sys.path.insert(0,str(p.parent.resolve()))
    import sparse18
    sparse18.CNF.xor=lambda q,a,b:q.disj(q.conj(a,-b),q.conj(-a,b))
    def eq(q,a,b):
        q.add(-a,b);q.add(a,-b)
    sparse18.CNF.eq=eq
    mod=types.ModuleType("three8_pinned")
    exec(compile(src,str(p),"exec"),mod.__dict__)
    mod.PROFILES=((8,8,8),)
    mod.DEFICITS=((2,2,2),)
    return mod

def main():
    ap=argparse.ArgumentParser()
    ap.add_argument("--reference",required=True)
    ap.add_argument("--root",default="three8-122-out")
    ap.add_argument("--checker",required=True)
    ap.add_argument("--cadical",default="cadical")
    ap.add_argument("--limit",type=int,default=1200)
    ap.add_argument("--workers",type=int,default=1)
    ap.add_argument("--shard",type=int,default=0)
    ap.add_argument("--shards",type=int,default=1)
    ap.add_argument("--keys")
    a=ap.parse_args()
    assert 0<=a.shard<a.shards
    ledger={(m,n):rows for (pid,m,n),rows in allcases((3,)).items()}
    assert len(ledger)==54 and sum(map(len,ledger.values()))==589
    mod=load(a.reference)
    keys=sorted(ledger)[a.shard::a.shards]
    if a.keys:
        wanted={tuple(map(int,x.split(":"))) for x in a.keys.split(",")}
        assert wanted<=set(ledger)
        keys=sorted(wanted)
    def job(key):
        return mod.solve_case((0,*key),ledger[key],a.root,a.cadical,a.checker,a.limit,9,False)
    with concurrent.futures.ThreadPoolExecutor(max_workers=a.workers) as e:
        records=[]
        for rec in e.map(job,keys):
            print(json.dumps(rec,sort_keys=True),flush=True);records.append(rec)
    root=Path(a.root);root.mkdir(exist_ok=True,parents=True)
    (root/"manifest.json").write_text(json.dumps(records,indent=2,sort_keys=True)+"\n")
    if any(x["status"]!="LEAN_UNSAT" for x in records):
        raise SystemExit(1)

if __name__=="__main__":main()
