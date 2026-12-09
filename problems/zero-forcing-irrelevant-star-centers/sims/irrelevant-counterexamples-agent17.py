#!/usr/bin/env python3
"""Exact standard-library replay for Grood et al. Open Question 2.17."""
from itertools import combinations

def neighbors(n,edges):
    N=[0]*n
    for u,v in edges:
        N[u]|=1<<v;N[v]|=1<<u
    return N

def minimal_forts(N):
    n=len(N);out=[]
    for mask in range(1,1<<n):
        if any(f&mask==f for f in out):continue
        if all((mask>>v)&1 or (N[v]&mask).bit_count()!=1 for v in range(n)):
            out.append(mask)
    return out

def zero_forces(N,blue):
    full=(1<<len(N))-1
    while True:
        added=0
        for v in range(len(N)):
            if blue>>v&1:
                white=N[v]&~blue
                if white and white&(white-1)==0:added|=white
        if not added:return blue==full
        blue|=added

def minimal_zfs(N):
    out=[]
    for blue in range(1<<len(N)):
        if any(s&blue==s for s in out):continue
        if zero_forces(N,blue):out.append(blue)
    return out

def irrelevant(N):
    full=(1<<len(N))-1;U=0
    for f in minimal_forts(N):U|=f
    return full^U

def Bvertices(N):
    n=len(N);remaining=(1<<n)-1;B=0
    while remaining:
        leaves=0;centers=0
        for v in range(n):
            if remaining>>v&1 and (N[v]&remaining).bit_count()==1:leaves|=1<<v
        for v in range(n):
            if remaining>>v&1 and (N[v]&leaves).bit_count()>=2:centers|=1<<v
        if not centers:return B
        removal=centers
        for v in range(n):
            if centers>>v&1:removal|=N[v]&leaves
        B|=centers;remaining&=~removal
    return B

def connected(N,V):
    if not V:return True
    reach=V&-V
    while True:
        new=reach
        for v in range(len(N)):
            if reach>>v&1:new|=N[v]&V
        if new==reach:return new==V
        reach=new

def biconnected(N):
    n=len(N);full=(1<<n)-1
    return n>=3 and connected(N,full) and all(connected(N,full^(1<<v)) for v in range(n))

def bits(mask):
    while mask:
        v=mask&-mask;yield v.bit_length()-1;mask^=v

def star_formula(N,root):
    n=len(N);L=[v for v in bits(N[root]) if N[v].bit_count()==1]
    if len(L)<2:return False
    R=[v for v in range(n) if v!=root and v not in L]
    H=neighbors(len(R),((j,i) for i in range(len(R)) for j in range(i) if N[R[j]]>>R[i]&1))
    A=sum(1<<j for j,v in enumerate(R) if N[root]>>v&1)
    MF=minimal_forts(H)
    expected={sum(1<<v for v in pair) for pair in combinations(L,2)}
    def lift(F):return sum(1<<R[j] for j in bits(F))
    repair=[]
    for F in MF:
        if (F&A).bit_count()==1:
            expected.update(lift(F)|(1<<ell) for ell in L)
        else:expected.add(lift(F))
    for F in range(1,1<<len(H)):
        if (F&A).bit_count()<2:continue
        if not all(F>>j&1 or (H[j]&F).bit_count()!=1 for j in range(len(H))):continue
        if any(f&F==f and (f&A).bit_count()!=1 for f in MF):continue
        if any(f&F==f for f in repair):continue
        repair.append(F);expected.add(lift(F))
    assert expected==set(minimal_forts(N)),(N,root,expected,minimal_forts(N))
    # Every old relevant vertex remains relevant, with exact preservation
    # if each residual component has at most one attachment neighbor.
    I=irrelevant(N);IH=irrelevant(H);assert not ((sum(1<<v for v in R)^lift(IH))&I)
    remaining=(1<<len(H))-1;safe=True
    while remaining:
        C=remaining&-remaining
        while True:
            D=C
            for j in bits(C):D|=H[j]
            if D==C:break
            C=D
        if (C&A).bit_count()>1:safe=False
        remaining&=~C
    if safe:assert I&sum(1<<v for v in R)==lift(IH)
    return True

def check_smallest():
    stats=[]
    for n in range(1,7):
        edge_list=list(combinations(range(n),2));total=bad=reverse_bad=bi=star_checks=0
        for e in range(1<<len(edge_list)):
            N=neighbors(n,(edge for j,edge in enumerate(edge_list) if e>>j&1));total+=1
            I=irrelevant(N);B=Bvertices(N)
            if B&~I:reverse_bad+=1
            if I&~B:bad+=1
            for v in range(n):star_checks+=star_formula(N,v)
            if biconnected(N):
                bi+=1
                assert not I,(N,I)
        if n<5:assert bad==0
        if n==5:assert bad>0
        if n<6:assert reverse_bad==0
        if n==6:assert reverse_bad>0
        stats.append((n,total,bad,reverse_bad,bi,star_checks))
    return stats

def cycle_tail(m):
    return neighbors(m+2,[(i,(i+1)%m) for i in range(m)]+[(0,m),(m,m+1)])

def chain_modules(r,a,b,c):
    edges=[];classes=[];xs=[];Bs=[];n=0
    for j in range(r):
        A=list(range(n,n+a));n+=a
        B=list(range(n,n+b));n+=b
        C=list(range(n,n+c));n+=c
        x=n;n+=1
        classes.extend([A,B,C]);xs.append(x)
        edges.extend((u,v) for u in B for v in A+C)
        edges.extend((x,v) for v in C)
        if Bs:edges.extend((u,v) for u in Bs[-1] for v in B)
        Bs.append(B)
    return neighbors(n,edges),classes,xs

def check_witnesses():
    N=cycle_tail(3)
    assert set(minimal_forts(N))=={6,21,19}
    assert irrelevant(N)==1<<3 and Bvertices(N)==0
    Z=minimal_zfs(N);assert all(not s&(1<<3) for s in Z)
    N=neighbors(6,[(0,1),(0,2),(1,2),(0,4),(0,5),(1,3)])
    assert Bvertices(N)==3 and irrelevant(N)==1
    assert set(minimal_forts(N))=={14,28,44,48}
    assert 50 in minimal_zfs(N)
    N,classes,xs=chain_modules(1,2,2,2)
    expected={sum(1<<v for v in p) for C in classes for p in combinations(C,2)}
    assert set(minimal_forts(N))==expected
    assert irrelevant(N)==sum(1<<x for x in xs) and biconnected(N)
    assert all(not s&(1<<xs[0]) for s in minimal_zfs(N))
    for m in range(3,13):
        N=cycle_tail(m);assert irrelevant(N)&(1<<m);assert Bvertices(N)==0
    checks=0
    for r,a,b,c in [(1,2,2,3),(1,3,3,3),(1,2,4,4),(2,2,2,2),(2,2,2,3)]:
        N,classes,xs=chain_modules(r,a,b,c)
        F={sum(1<<v for v in p) for C in classes for p in combinations(C,2)}
        assert set(minimal_forts(N))==F
        assert irrelevant(N)==sum(1<<x for x in xs) and Bvertices(N)==0
        full=(1<<len(N))-1;k=min(b,c)
        for h in range(k):
            for W in combinations(range(len(N)),h):
                assert connected(N,full^sum(1<<v for v in W));checks+=1
    return checks

if __name__=='__main__':
    print('n labeled_graphs nonB_irrelevance relevant_B biconnected_graphs star_checks')
    for row in check_smallest():print(*row)
    print('explicit witnesses, 10 cycle-tail instances, 5 module instances; cut checks:',check_witnesses())
    print('PASS')
