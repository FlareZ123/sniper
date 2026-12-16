#!/usr/bin/env python3
"""Independent exact construction, coarse rigidity and rectangular insertion replay."""
from itertools import combinations
from collections import Counter

def pairs_present(bits):
    n=len(bits)
    if all(bits):raise ValueError("full cyclic run")
    z=bits.index(False);run=[];pairs=[]
    for i in range(1,n+1):
        j=(z+i)%n
        if bits[j]:run.append(j)
        else:
            if len(run)%2:return None
            pairs.extend(run[::2]);run=[]
    return pairs

def check_partition(n,m,tiles):
    seen={}
    for idx,T in enumerate(tiles):
        assert len(T)>=3 and all(v not in seen for v in T)
        for r,c in T:
            assert sum(v in T for v in [((r-1)%n,c),((r+1)%n,c),(r,(c-1)%m),(r,(c+1)%m)])>=2
            seen[r,c]=idx
    assert len(seen)==n*m

def rect(rows,cols):return {(r,c) for r in rows for c in cols}
def interval(start,length,mod):return [(start+j)%mod for j in range(length)]
def square(i,j,n,m):return rect(interval(i,2,n),interval(j,2,m))
def full_torus(n,m):
    a,b=m//2,n//2
    goal=max(n,m) if min(n,m)==3 else a*b if n%2==m%2==0 else a*b+1 if (n+m)%2 else a*b+max(1,(min(m,n)-3)//12)
    if min(n,m)==3:
        T=[rect(range(n),[c]) for c in range(m)] if n==3 else [rect([r],range(m)) for r in range(n)]
    elif n%2==m%2==0:T=[square(i,j,n,m) for i in range(0,n,2) for j in range(0,m,2)]
    elif n%2 and m%2==0:T=[rect([0],range(m))]+[square(i,j,n,m) for i in range(1,n,2) for j in range(0,m,2)]
    elif m%2 and n%2==0:T=[rect(range(n),[0])]+[square(i,j,n,m) for i in range(0,n,2) for j in range(1,m,2)]
    elif min(m,n)<27:
        T=[rect([0],range(m))|rect(range(n),[0])]+[square(i,j,n,m) for i in range(1,n,2) for j in range(1,m,2)]
    else:
        k=4*((min(m,n)-3)//12)+1
        anchors=coarse_anchors(tuple(2*i%k for i in range(k)))
        R=[list(range(3*i,3*i+3)) for i in range(k)]
        C=[list(range(3*j,3*j+3)) for j in range(k)]
        R[-1].extend(range(3*k,n));C[-1].extend(range(3*k,m))
        T=[]
        for i,j in anchors:
            rr=R[i]+R[(i+1)%k];cc=C[j]+C[(j+1)%k]
            for x in range(0,len(rr),2):
                for y in range(0,len(cc),2):T.append(rect(rr[x:x+2],cc[y:y+2]))
        for i in range(k):
            rr=R[i];cc=C[2*i%k]
            rp=[rr[:3]]+[rr[x:x+2] for x in range(3,len(rr),2)]
            cp=[cc[:3]]+[cc[y:y+2] for y in range(3,len(cc),2)]
            T.extend(rect(r,c) for r in rp for c in cp)
    assert len(T)==goal,(n,m,len(T),goal)
    check_partition(n,m,T)

def coarse_anchors(holes):
    k=len(holes);starts=[{(h+1+2*j)%k for j in range((k-1)//2)} for h in holes]
    result=[]
    for j in range(k):
        pp=pairs_present([j in row for row in starts])
        if pp is None:return None
        result.extend((i,j) for i in pp)
    coverage=[(r,c) for i,j in result for r,c in square(i,j,k,k)]
    assert len(coverage)==len(set(coverage))==k*(k-1)
    assert set(coverage)=={(r,c) for r in range(k) for c in range(k) if c!=holes[r]}
    return result

def enumerate_perms(k):
    t=(k-1)//4
    P=[sum(1<<((h+1+2*j)%k) for j in range(2*t)) for h in range(k)]
    compat={}
    for h in range(k):
        for C in combinations([j for j in range(k) if P[h]>>j&1],t):
            A=sum(1<<j for j in C);compat.setdefault(A,[]).append(h)
    count=0;nodes=0;slopes=Counter();p=[0]*k
    def dfs(i,prev,first,used):
        nonlocal nodes,count
        nodes+=1
        if i==k:
            if prev!=first:return
            count+=1
            ds={(p[(i+1)%k]-p[i])%k for i in range(k)}
            assert len(ds)==1,tuple(p)
            slopes[next(iter(ds))]+=1
            return
        for h in compat[prev]:
            if used>>h&1:continue
            p[i]=h;dfs(i+1,P[h]^prev,first,used|1<<h)
    for first in compat:
        if first&P[0]==first:dfs(1,P[0]^first,first,1)
    expected={sign*2*d%k for d in range(1,t+1) if t%d==0 for sign in (-1,1)}
    assert slopes==Counter({a:1 for a in expected})
    return count,nodes

def vstarts(r,n):return {(r+3+2*j)%n for j in range((n-3)//2)}
def inserted_tiling(n,cols):
    m=sum(w for w,r in cols);vertical=[];T=[];offset=0
    for w,r in cols:
        T.append(rect(interval(r,3,n),interval(offset,w,m)))
        vertical.extend([vstarts(r,n)]*w);offset+=w
    for u in range(n):
        pp=pairs_present([u in c for c in vertical])
        if pp is None:return None
        T.extend(square(u,j,n,m) for j in pp)
    check_partition(n,m,T)
    return T

def check_insertions(t):
    k=4*t+1;n=3*k;checked=0
    for d in range(1,t+1):
        if t%d:continue
        for sign in (-1,1):
            holes=tuple(sign*2*d*i%k for i in range(k))
            anchors=coarse_anchors(holes);rows=[holes.index(j) for j in range(k)]
            options=[]
            for j in range(k):
                crossing={(3*i+2*h)%n for i,c in anchors if c==j for h in range(3)}
                assert len(crossing)==3*t
                allowed=[r for r in range(n) if crossing<=vstarts(r,n)]
                assert len(allowed)==3*t//d+1
                options.append(allowed);checked+=1
            cols=[]
            for j in range(k):
                cols.extend([(3,3*rows[j]),(2,options[j][0]),(2,options[j][-1])])
            T=inserted_tiling(n,cols)
            assert T is not None
            m=sum(w for w,r in cols)
            assert len(T)==(m//2)*(n//2)+t
            if t<=2:
                for r in range(n):
                    cols=[(3,3*rows[j]) for j in range(k)];cols.insert(1,(2,r))
                    assert (inserted_tiling(n,cols) is not None)==(r in options[0])
    return checked
if __name__=="__main__":
    count=0
    for n in range(3,50):
        for m in range(3,50):full_torus(n,m);count+=1
    print("full-torus dimensions:",count,flush=True)
    nodes=0
    for k in range(5,38,4):
        c,v=enumerate_perms(k);nodes+=v;print("coarse normalized k=",k,"packings=",c,"nodes=",v,flush=True)
    print("total DFS states",nodes,flush=True)
    print("rectangular gap checks",sum(check_insertions(t) for t in range(1,13)),flush=True)
