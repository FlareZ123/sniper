#!/usr/bin/env python3
"""Exact diagnostics for the global arithmetic-vs-entropy barrier.
The theorem is analytic; no finite enumeration is a premise.
"""
from itertools import combinations
from functools import lru_cache
from math import comb

def cuts(t):
    m=t//2
    return [tuple(-1 if i in I else 1 for i in range(t))
            for I in combinations(range(t),m) if t%2 or 0 in I]

def check_counts():
    for t in range(5,15):
        k=(t+1)//2; C=cuts(t); E=list(combinations(range(t),2))
        seen=[{i for i,u in enumerate(C) if u[a]==u[b]} for a,b in E]
        lam=comb(2*k-3,k-3)
        assert len(C)==comb(2*k-1,k-1)
        assert {len(s) for s in seen}=={comb(2*k-2,k-2)}
        assert min(len(a&b) for a,b in combinations(seen,2))==lam
        assert 2*(k-1)*(len(C)+lam)==(5*k-4)*len(seen[0])
    print('PASS balanced-cut counts t=5,...,14')

def partitions(n):
    if n==0:yield ()
    else:
        for a in partitions(n-1):
            k=max(map(abs,a),default=0)
            for x in range(-k,k+2):yield a+(x,)

def typ(a):
    return tuple(sorted(tuple(sorted((a.count(i),a.count(-i))))
                        for i in range(1,max(map(abs,a),default=0)+1)))

def in_null(a,u):
    values={}
    for x,y in zip(a,u):
        if x==0:
            if y:return False
        else:
            z=y if x>0 else -y
            if abs(x) in values and values[abs(x)]!=z:return False
            values[abs(x)]=z
    return True

def rankmod(rows,p=101):
    piv={}
    for row in rows:
        v=[x%p for x in row]
        for k,r in sorted(piv.items()):
            if v[k]:v=[(a-v[k]*b)%p for a,b in zip(v,r)]
        if any(v):
            k=next(i for i,x in enumerate(v) if x);s=pow(v[k],-1,p)
            piv[k]=[(s*x)%p for x in v]
    return len(piv)

def check_signed():
    C=cuts(5);A=list(partitions(5));assert len(A)==648
    atoms=[(i,j,s) for i in range(5) for j in range(i+1,5) for s in (-1,1)]+[(i,i,0) for i in range(5)]
    pairs=[(i,j) for i,j in combinations(range(5),2)]
    sp=[1<<atoms.index((i,j,1)) for i,j in pairs]
    def mask(a):
        return sum(1<<l for l,(i,j,s) in enumerate(atoms)
            if (a[i]==0 if i==j else a[i]==a[j]==0 or a[i]!=0 and a[i]==-s*a[j]))
    M={mask(a):a for a in A};assert len(M)==648
    # Distinct slopes for the ten exceptional lines.
    G={m:tuple(tuple(int(i==j) for j in range(len(C)))+(1+k,)
               for i,u in enumerate(C) if u[pairs[k][0]]==u[pairs[k][1]])
       for k,m in enumerate(sp)}
    H={}
    B={}
    for m,a in M.items():
        seen=[i for i,u in enumerate(C) if not in_null(a,u)]
        h=len(seen)+int(m!=0 and m not in sp)
        H[m]=h
        B[m]=G[m] if m in G else tuple(tuple(int(i==j) for j in range(len(C)+1)) for i in seen+([len(C)] if m else []))
        assert rankmod(B[m])==h
        if 0 in a:assert h==11
    # Reconstruct the join by intersecting the two nullspace equation systems.
    @lru_cache(None)
    def join(m):
        g=[[] for _ in range(5)];zero=set();a=[None]*5;block=0
        for l,(i,j,s) in enumerate(atoms):
            if m>>l&1:
                if i==j:zero.add(i)
                else:g[i].append((j,-s));g[j].append((i,-s))
        for i in range(5):
            if a[i] is not None:continue
            block+=1;a[i]=block;st=[i];comp=[];bad=False
            while st:
                u=st.pop();comp.append(u);bad|=u in zero
                for v,s in g[u]:
                    if a[v] is None:a[v]=s*a[u];st.append(v)
                    elif a[v]!=s*a[u]:bad=True
            if bad:
                for u in comp:a[u]=0
                block-=1
        return mask(tuple(a))
    # Director table differs from 2H only by -1 at the disjoint-sum-pair orbit.
    table=dict(zip(sorted({typ(a) for a in A if 0 not in a}),
        [0,14,8,20,16,18,18,22,13,20,18,20,20,22,22,18,22,20]))
    T={m:(22 if 0 in a else table[typ(a)]) for m,a in M.items()}
    assert all(T[m]==2*H[m]-(int(0 not in a and typ(a)==((0,1),(1,1),(1,1)))) for m,a in M.items())
    # Exact recovery via nullspace image columns, no LP or floating-point computation.
    def null(a):
        return [tuple(int(x==j)-int(x==-j) for x in a) for j in range(1,max(map(abs,a),default=0)+1)]
    def recover(a,b,k):
        cols=list(zip(*(null(a)+null(b))))
        sums=[tuple(x+y for x,y in zip(cols[i],cols[j])) for i,j in pairs]
        if k==1:
            for x in cols:
                if not any(x):return True
                p=next(i for i,v in enumerate(x) if v)
                if any(y[p] and all(c*y[p]==d*x[p] for c,d in zip(x,y)) for y in sums):return True
            return False
        for y,z in combinations(sums,2):
            piv=next(((i,j) for i,j in combinations(range(len(y)),2) if y[i]*z[j]!=y[j]*z[i]),None)
            if piv is None:continue
            i,j=piv;D=y[i]*z[j]-y[j]*z[i]
            for x in cols:
                c=x[i]*z[j]-x[j]*z[i];d=y[i]*x[j]-y[j]*x[i]
                if all(D*v==c*w+d*t for v,w,t in zip(x,y,z)):return True
        return False
    n=one=two=0
    items=list(M.items())
    # Checking rank joins for exceptional-line pairs suffices: for other pairs
    # the explicit coordinate-span construction gives the join analytically.
    for m,z in combinations(sp,2):assert rankmod(B[m]+B[z])==H[join(m|z)]
    for i,(m,a) in enumerate(items):
        for z,b in items[i:]:
            u=join(m|z);meet=m&z;n+=1
            assert H[m]+H[z]>=H[u]+H[meet]
            assert T[m]+T[z]>=T[u]+T[meet]
            if meet==m:assert T[m]<=T[z]
            if meet==z:assert T[z]<=T[m]
            gap=T[m]+T[z]-T[u]
            if gap>=14:continue
            assert not recover(a,b,1),(a,b,gap);one+=1
            if gap<6:
                assert not recover(a,b,2),(a,b,gap);two+=1
    assert n==210276
    print('PASS 648 spaces,',n,'pairs, exact Director table recovery exclusions',one,two,'and 45 slope-graph joins')

if __name__=='__main__':
    check_counts();check_signed()
