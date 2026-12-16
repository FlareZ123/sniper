"""Exact endpoint/interior certificate, Python 3.10+ standard library.
Compile endpoint_patterns_director.cpp with -O3 -std=c++17.
For i in 0..5, run ./a.out i > ep<i>.txt.
Run this driver in that directory (optionally --start / --stop).
"""
import itertools as I
import math
import collections as C
import argparse
from fractions import Fraction as F
T=list(I.permutations(range(5),3)); idx={t:i for i,t in enumerate(T)}
P=list(I.permutations(range(5))); Q=list(I.permutations(range(5),2))
qi={q:i for i,q in enumerate(Q)}
rows=[tuple(idx[s[j:j+3]] for j in range(3)) for s in P]
end=[(qi[s[:2]],20+qi[s[3:]]) for s in P]
allrows=[e+tuple(40+i for i in r) for e,r in zip(end,rows)]
conflicts=[(i,j) for i in range(120) for j in range(i) if set(allrows[i])&set(allrows[j])]
assert len(conflicts)==1260
A=[[0]*60 for _ in range(60)]
for row in rows:
    for i in row:
        for j in row:
            if i!=j:A[i][j]+=1
assert all(sum(r)==12 for r in A)
def rref(M,n):
    R=[[F(x) for x in row] for row in M];piv=[];rr=0
    for j in range(n):
        k=next((k for k in range(rr,len(R)) if R[k][j]),None)
        if k is None:continue
        R[k],R[rr]=R[rr],R[k];q=R[rr][j];R[rr]=[x/q for x in R[rr]]
        for i in range(len(R)):
            if i!=rr and R[i][j]:
                q=R[i][j];R[i]=[x-q*y for x,y in zip(R[i],R[rr])]
        piv.append(j);rr+=1
        if rr==len(R):break
    assert all(not any(r[n:]) for r in R[rr:])
    return R[:rr],piv
def sums(a):
    v=[0]
    for w in a:v += [x+w for x in v]
    return v
def interior(mask):
    K=[i for i in range(60) if not(mask>>i&1)]
    R,piv=rref([A[i]+[4] for i in K],60); assert len(piv)==len(K)
    free=[i for i in range(60) if i not in piv];n=len(free);h=n//2;eq=[]
    for r in R:
        d=math.lcm(*(x.denominator for x in r))
        eq.append((tuple(int(-d*r[i]) for i in free),int(d*r[60]),d))
    scored=[]
    for i,(a,c,d) in enumerate(eq):
        L=C.Counter(sums(a[:h]));R=C.Counter(sums(a[h:]))
        count=sum(m*(L.get(-c-v,0)+L.get(d-c-v,0)) for v,m in R.items())
        if count==0:return []
        scored.append((count,i))
    order=[k for _,k in sorted(scored)];i,j=order[:2]
    a,c,d=eq[i];b,e,f=eq[j]
    L=C.defaultdict(list)
    for k,xy in enumerate(zip(sums(a[:h]),sums(b[:h]))):L[xy].append(k)
    S=[]
    for k,(x,y) in enumerate(zip(sums(a[h:]),sums(b[h:]))):
        for z in (-c-x,d-c-x):
            for w0 in (-e-y,f-e-y):
                for q0 in L.get((z,w0),()):
                    q=q0|(k<<h);ones=[u for u in range(n) if q>>u&1];w=0
                    for ii in order:
                        a0,c0,d0=eq[ii];v=c0+sum(a0[u] for u in ones)
                        if v!=0 and v!=d0:break
                        if v==d0:w|=1<<piv[ii]
                    else:
                        w|=sum(1<<free[u] for u in ones)
                        assert all(sum(a for u,a in enumerate(A[ii]) if w>>u&1)==4 for ii in K)
                        S.append(w)
    assert len(set(S))==len(S)
    return S
def endpoint(mask):
    R=[]
    for i in range(60):
        if mask>>i&1:continue
        e=[end[j] for j,r in enumerate(rows) if i in r];assert len(e)==6
        for l,r in e[1:]:
            a=[0]*40;a[l]+=1;a[r]+=1;a[e[0][0]]-=1;a[e[0][1]]-=1;R.append(a)
    R,piv=rref(R,40);free=[i for i in range(40) if i not in piv];out=[]
    for b in range(1<<len(free)):
        ones=[free[j] for j in range(len(free)) if b>>j&1];w=sum(1<<j for j in ones)
        for i,j in enumerate(piv):
            v=-sum(R[i][k] for k in ones)
            if v not in (0,1):break
            if v:w|=1<<j
        else:
            for i in range(60):
                if mask>>i&1:continue
                h=[sum(w>>k&1 for k in end[j]) for j,r in enumerate(rows) if i in r]
                assert len(set(h))==1
            out.append(w)
    return len(free),out
def partitions(S,n):
    full=(1<<n)-1;ss=set(S);out=[]
    for x in S:
        for y in S:
            if x>y or x&y:continue
            z=full^(x|y)
            if y<=z and z in ss:out.append((x,y,z))
    return out
def check(mask):
    S=interior(mask);ip=partitions(S,60)
    if not ip:
        print(mask.bit_count(),mask,len(S),0,flush=True)
        assert mask!=15372451688985595
        return
    n,E=endpoint(mask);ep=partitions(E,40);tested=0;best=1260
    for a in ep:
        for b in ip:
            for c in set(I.permutations(b)):
                w=[x|(y<<40) for x,y in zip(a,c)]
                h=[tuple(sum(m>>k&1 for k in row) for m in w) for row in allrows]
                bad=sum(h[i]==h[j] for i,j in conflicts)
                tested+=1;best=min(best,bad)
                assert bad>0
    print(mask.bit_count(),mask,len(S),len(ip),n,len(E),len(ep),tested,best,flush=True)
    assert (mask,len(S),len(ip),n,len(E),len(ep),tested,best)==(15372451688985595,11,3,3,6,3,54,174)
def canonical_edges(e):
    return min(tuple(sorted(tuple(sorted((p[a],p[b]))) for a,b in e)) for p in P)
types=[[(0,1),(0,2),(0,3),(0,4),(1,2)],[(0,1),(0,2),(0,3),(1,2),(1,3)],
       [(0,1),(0,2),(0,3),(1,2),(1,4)],[(0,1),(0,2),(0,3),(1,2),(3,4)],
       [(0,1),(0,2),(0,3),(1,4),(2,4)],[(0,1),(0,2),(1,3),(2,4),(3,4)]]
assert len({canonical_edges(t) for t in types})==6
assert {canonical_edges(t) for t in types}=={canonical_edges(t) for t in I.combinations(list(I.combinations(range(5),2)),5)}
expected=[(7684,14720,4049),(7620,14336,3985),(7696,14536,4165),
          (7720,14478,4335),(7760,14610,4291),(7784,14552,4461)]
M=set()
for k,(a,b,c) in enumerate(expected):
    with open(f"ep{k}.txt") as f:
        assert f.readline().strip()==f"mode={k} candidates={a} triples={b} masks={c}"
        D={}
        for line in f:
            tag,m,n=line.split();m=int(m);n=int(n)
            assert tag=="M" and 0<=m<1<<60 and m.bit_count()<=35 and m not in D and n>0
            D[m]=n
        assert len(D)==c and sum(D.values())==b
        M.update(D)
assert len(M)==10889 and sum(m.bit_count()<=34 for m in M)==7205
perms=[tuple(idx[tuple(p[x] for x in (t[::-1] if rev else t))] for t in T) for p in P for rev in (False,True)]
reps=[]
while M:
    m=next(iter(M));ii=[i for i in range(60) if m>>i&1]
    orb={sum(1<<p[i] for i in ii) for p in perms}
    reps.append(min(orb));M.difference_update(orb)
reps.sort(key=lambda m:(m.bit_count(),m))
assert C.Counter(m.bit_count() for m in reps)=={0:1,15:1,24:6,25:1,26:2,27:1,28:3,29:4,30:4,31:6,32:12,33:25,34:22,35:38}
reps=[m for m in reps if m.bit_count()<=34]
assert len(reps)==88
parser=argparse.ArgumentParser()
parser.add_argument("--start",type=int,default=0)
parser.add_argument("--stop",type=int,default=88)
args=parser.parse_args()
assert 0<=args.start<=args.stop<=88
for m in reps[args.start:args.stop]:check(m)
print("completed",args.start,args.stop,flush=True)
