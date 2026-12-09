from itertools import combinations
from collections import defaultdict
from math import comb

def comps(s,k,lo,hi):
    if k==0:
        if s==0: yield ()
        return
    for a in range(max(lo,s-(k-1)*hi), min(hi,s-(k-1)*lo)+1):
        for b in comps(s-a,k-1,lo,hi): yield (a,)+b

def matrix(n,d,edges):
    rows={(e,b):i for i,(e,b) in enumerate((e,b) for e in edges for s in range(d+1) for b in comps(s,n-2,0,d))}
    cols=[]
    for a in comps(2*d,n,0,d):
        c={rows[e,tuple(a[k] for k in range(n) if k not in e)]:1 for e in edges if a[e[0]]+a[e[1]]>=d}
        if c:cols.append(c)
    return len(rows),cols

def units(n,cols):
    # Maintain sparse columns and inverted row index. Each chosen unit
    # isolates one row/column by integer operations; residual must be zero.
    inv=defaultdict(set)
    for j,c in enumerate(cols):
        for i in c:inv[i].add(j)
    piv=0
    while True:
        best=None
        for j,c in enumerate(cols):
            if not c:continue
            for i,z in c.items():
                if abs(z)==1:
                    score=(len(c)-1)*(len(inv[i])-1)
                    if best is None or score<best[0]:best=(score,j,i,z)
                    if score==0:break
            if best is not None and best[0]==0:break
        if best is None:break
        _,j,i,z=best;c=cols[j]
        for k in list(inv[i]-{j}):
            other=cols[k]; mult=other[i]*z
            for t,x in c.items():
                nv=other.get(t,0)-mult*x
                if nv:other[t]=nv;inv[t].add(k)
                else:other.pop(t,None);inv[t].discard(k)
        for t in c:inv[t].discard(j)
        cols[j]={};piv+=1
    return n-piv, sum(bool(c) for c in cols)

def check(n,d,edges):
    edges=sorted(edges); E=set(edges)
    N=[set() for _ in range(n)]
    for i,j in E:N[i].add(j);N[j].add(i)
    assert all(not N[i]&N[j] for i,j in E)
    c4=sum(comb(len(N[i]&N[j]),2) for i,j in combinations(range(n),2))//2
    nr,cols=matrix(n,d,edges)
    rank,res=units(nr,cols)
    assert res==0 and rank==(n-3)*c4+comb(len(E),2),(n,d,edges,rank,res,c4)

def main():
    cnt=0
    for n in range(2,5):
        pairs=list(combinations(range(n),2)); c=0
        for mask in range(1<<len(pairs)):
            E=[e for i,e in enumerate(pairs) if mask>>i&1];s=set(E)
            if any((i,j) in s and (i,k) in s and (j,k) in s for i,j,k in combinations(range(n),3)):continue
            for d in range(4,9):check(n,d,E);c+=1
        print(n,c,flush=True);cnt+=c
    for n in range(5,7):
        for p in range(1,n):
            E=list((i,j) for i in range(p) for j in range(p,n))
            for d in (4,5,6):check(n,d,E);cnt+=1
        print('bipartite',n,'pass',flush=True)
    print('all m>=5 PASS',cnt,flush=True)
    for n,E,expected in [(5,[(0,1),(1,2),(2,3),(3,4),(0,4)],10),(6,[(i,j) for i in range(3) for j in range(3,6)],62)]:
        nr,cols=matrix(n,3,E)
        assert units(nr,cols)==(expected,0)
    print('m=4 exceptions PASS 2',flush=True)
if __name__=='__main__':main()
