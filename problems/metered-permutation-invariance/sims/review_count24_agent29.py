"""A29 independent n24 review: literal FIFO fiber rows, source-log checks,
and exact separate-rate growth. No dependence on A118's checker.
"""
from fractions import Fraction as F
from collections import defaultdict
from functools import lru_cache
from itertools import permutations
from math import comb
from pathlib import Path
import hashlib, os, re, subprocess, sys
CAP=32760
ROOT=Path(__file__).resolve().parents[1]
def blob(path):
    data=path.read_bytes()
    return hashlib.sha1(b"blob "+str(len(data)).encode()+b"\0"+data).hexdigest()
def pattern_count(b,K=5):
    # Independently count the selected-edge signatures: arbitrary ordered
    # prefix, then locations of remaining old ages. Anonymous ages are not ordered.
    k=min(K,b); a=min(2,b)
    @lru_cache(None)
    def rec(j,o,u):
        if j==k:
            return 0 if o>b-k else __import__("math").perm(b-k,o)
        return (o*rec(j+1,o-1,u) if o else 0)+(u*rec(j+1,o,u-1) if u else 0)
    return rec(0,a,b-a)
def census(n,t,L,K):
    def layer(p):
        return sum(comb(L,b)*comb(p,b)*pattern_count(b,K)
                   for b in range(max(0,p-(n-L)),min(p,L)+1))
    return layer(t),sum(layer(p) for p in range(t+1))
def parse(s):
    head,*lines=s.splitlines()
    rows=[tuple(map(int,x.split())) for x in lines if re.fullmatch(r"[0-9 -]+",x)]
    assert rows and all(len(x)==7 for x in rows)
    assert [r[0] for r in rows]==list(range(len(rows)))
    return head,rows
def envelope(rows,sgn,n):
    prod=1; v=[]; rate={}
    for i,mn,mx,z,d,rn,rd in rows:
        assert -CAP<=mn<=z<=mx<=CAP and mn*sgn>0 and mx*sgn>0
        if i:
            prev=rows[i-1]
            assert d==max(1,(n*max(abs(prev[1]),abs(prev[2]))+CAP-1)//CAP)
            prod*=d
        else:
            assert (mn,mx,z,d)==(sgn*CAP,sgn*CAP,sgn*CAP,0)
        v.append(F(sgn*z*prod,CAP))
        if i>=2:
            assert rn>0 and rd>0
            rate[i-1]=F(d*rn,rd)
    return v,rate
def archived():
    base=ROOT/"im-results/count24-agent118"
    paths=[base/"lower.log",base/"upper.log",ROOT/"sims/count_ferrers118.cpp",ROOT/"sims/rate_ferrers118.cpp"]
    pins=["85a419873b9b2b8197932877566420f39c6a2341","8177a4b9aefc98583f222a345ddaf251747d549d","fba5a767e608da4c4f93dc52c17f6cf6d01b4a67","2bd19687cb5d8ad7064e112e588a4dd3842d2a32"]
    assert [blob(p) for p in paths]==pins
    vals=[];rates=[]
    for p,sgn,t,L in zip(paths[:2],[1,-1],[10,11],[12,11]):
        head,rows=parse(p.read_text())
        full,total=census(24,t,L,5)
        assert f"full={full} total={total}" in head
        assert f"n=24 t={t} L={L} K=5 B=0 K1=0 board=2, young=0, count=1 sign={sgn}" in head
        print("CENSUS",t,full,total)
        v,r=envelope(rows,sgn,24);vals.append(v);rates.append(r)
    lo,up=vals;lr,ur=rates
    L,U=lr[51],ur[43]
    assert L==F(3507,151) and U==F(21413,922) and L>F(929,40)>U
    # Directly use the distinct, stronger rate for each sign, no common-rate gate.
    ratios=[]
    for m in range(12,52):
        low=lo[m]
        high=up[m] if m<len(up) else up[43]*U**(m-43)
        if m>=43: high=min(high,up[43]*U**(m-43))
        assert low>high
        ratios.append((low/high,m))
    anchor=lo[51]/(up[43]*U**8)
    assert anchor>1
    print("ARCHIVED PASS: 40 strict direct comparisons; minimum floor ppm",int(min(ratios)[0]*10**6),"at",min(ratios)[1])
    print("SEPARATE RATES: L/U =",L/U,"anchor ratio floor ppm",int(anchor*10**6))
    print("For all m>=51, A10/A11 >= anchor*(L/U)**(m-51).")
def literal(n,t,L,K,sgn,H,exe):
    # Signature is the literal list of selected edges, NOT A118's canonical
    # largest-remaining-age permutation. Aggregate all concrete FIFO rows.
    def key(q):
        visible=sorted((x,i) for i,x in enumerate(q) if x<L)
        S=sum(1<<i for x,i in visible); M=sum(1<<x for x,i in visible)
        ages={age:j for j,age in enumerate(sorted(i for x,i in visible))}
        sel=tuple((j,ages[i]) for j,(x,i) in enumerate(visible)
                  if j<K or ages[i]<2)
        return len(q),S,M,sel
    queues=[q for p in range(t+1) for q in permutations(range(n),p)]
    ids={k:j for j,k in enumerate(sorted({key(q) for q in queues}))}
    qid={q:ids[key(q)] for q in queues}
    fs=[set() for _ in ids]
    for q in queues:
        occ=set(q); row=[]
        for y in range(n):
            x=next((x for x in range(y,-1,-1) if x not in occ),-1)
            if x>=0: row.append(qid[(q+(x,))[-t:]])
        fs[qid[q]].add(tuple(sorted(row)))
    args=[exe,*map(str,(n,t,L,K,0,0,2,0,sgn,n+1 if sgn>0 else 1,1,H))]
    head,rows=parse(subprocess.check_output(args,text=True,env={**os.environ,"OMP_NUM_THREADS":"2"}))
    assert len(rows)==H+1
    assert len(ids)==census(n,t,L,K)[1]
    assert f"full={census(n,t,L,K)[0]} total={len(ids)}" in head
    v=[CAP*sgn]*len(ids)
    assert rows[0][1:5]==(CAP*sgn,CAP*sgn,CAP*sgn,0)
    for i in range(1,H+1):
        d=max(1,(n*max(map(abs,v))+CAP-1)//CAP)
        w=[min(sum(v[j] for j in row) for row in rr)//d for rr in fs]
        got=rows[i]
        assert got[1:5]==(min(w),max(w),w[qid[()]],d),(args,i,got)
        if i>=2:
            exact=(min if sgn>0 else max)(F(abs(a),abs(b)) for a,b in zip(w,v))
            assert F(got[5],got[6])==exact,(args,i,got,exact)
        v=w
    print("LITERAL PASS",n,t,L,K,sgn,"steps",H,"queues",len(queues),"fibers",len(ids))
if __name__=="__main__":
    archived()
    lower,upper=sys.argv[1:3]
    for n,t,L,K in [(5,2,2,0),(6,3,3,1),(7,4,4,2),(8,5,5,3),(8,4,5,0),(7,4,2,1)]:
        literal(n,t,L,K,1,30,lower)
        literal(n,t,L,K,-1,30,upper)
    print("ALL PASS")
