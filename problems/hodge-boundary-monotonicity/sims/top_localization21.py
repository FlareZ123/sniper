#!/usr/bin/env python3
"""Exact rational diagnostics for top-chain localization under local diamonds.
The analytic proof is universal; these finite cases check signs, projection,
upper-kernel decomposition, and the explicit nonfactorizable witness.
"""
from fractions import Fraction as Q
from itertools import combinations
from random import Random

def subs(V,k): return list(combinations(V,k))
def rm(S,i): return tuple(j for j in S if j!=i)
def add(S,i): return tuple(sorted(S+(i,)))
def sg(i,S): return (-1)**S.index(i)
def norm(f,m): return sum(m[S]*a*a for S,a in f.items())
def cob(f,T): return sum(sg(i,T)*f.get(rm(T,i),0) for i in T)
def adj(f,F,V,m):
    return sum(sg(i,add(F,i))*m[add(F,i)]*f[add(F,i)] for i in V if i not in F and add(F,i) in f)/m[F]

def check(V,p,X,m,x):
    P=sorted(S for S in X if len(S)==p)
    E=sorted(S for S in X if len(S)==p-1)
    T=sorted(S for S in X if len(S)==p+1)
    assert T and set(x)==set(T)
    for t in T:
        for i,j in combinations(t,2):
            assert m[t]*m[rm(rm(t,i),j)]<=m[rm(t,i)]*m[rm(t,j)]
    down={s:adj(x,s,V,m) for s in P}
    D=norm(down,m); N=L=U=Q(0)
    B=sum(m[t]**2*x[t]**2/m[rm(t,i)] for t in T for i in t)
    delta=max(sum(s in [rm(t,i) for i in t] for t in T) for s in P)
    assert D<=delta*B
    for i in V:
        r={s:m[add(s,i)]/m[s] for s in P if i not in s and add(s,i) in x}
        if not r: continue
        # All lower projection cutoff values are included, even if they exceed
        # every supported interval length; then the integrand is zero there.
        rr={e:m[add(e,i)]/m[e] for e in E if i not in e and add(e,i) in down}
        cuts=sorted({Q(0),*r.values(),*rr.values()})
        proj={e:Q(0) for e in rr}
        for a,b in zip(cuts,cuts[1:]):
            g={s:sg(i,add(s,i))*x[add(s,i)] for s,v in r.items() if v>=b}
            N+=(b-a)*norm(g,m)
            low={e:adj(g,e,V,m) for e in E}
            L+=(b-a)*norm(low,m)
            U+=(b-a)*sum(m[t]*cob(g,t)**2 for t in T)
            for e in rr:
                if b<=rr[e]: proj[e]+=(b-a)*low[e]
        for e,v in rr.items():
            s=add(e,i)
            assert proj[e]==-sg(i,s)*v*down[s],(i,e,proj[e],down[s])
    assert N==(p+1)*norm(x,m)
    assert L>=p*D and U>=B
    # The upper-layer localization identity; independently integrate A^2+A.
    K=Q(0); small=True
    for u in subs(V,p+2):
        I=[i for i in u if rm(u,i) in x]
        small &= len(I)<=3
        a={i:sg(i,u)*x[rm(u,i)] for i in I}
        M={(i,j):m[rm(u,i)]*m[rm(u,j)]/m[rm(rm(u,i),j)] for i in I for j in I if i!=j}
        k=sum(M[i,j]*a[j]**2 for i in I for j in I if i!=j)+2*sum((M[j,k]+sum(min(M[i,j],M[i,k]) for i in I if i not in (j,k)))*a[j]*a[k] for j,k in combinations(I,2))
        cuts=sorted({Q(0),*M.values()}); k2=Q(0)
        for lo,hi in zip(cuts,cuts[1:]):
            z={i:sum(a[j] for j in I if i!=j and M[i,j]>=hi) for i in I}
            k2+=(hi-lo)*sum(z[i]**2+a[i]*z[i] for i in I)
        assert k==k2
        if len(I)<=3: assert k>=0
        K+=k
    assert U==D+K,(U,D,K)
    if small: assert U>=D
    return small

def witness():
    V=tuple(range(5)); T=[(0,1,2,3),(0,1,3,4),(0,2,3,4)]
    X={F for t in T for k in range(5) for F in subs(t,k)}
    def g(s):
        if not s:return -12
        if len(s)==1:return -4
        if len(s)==5:return -20
        if s in ((0,1,2,4),(1,2,3,4)):return -5
        return int(s==(1,2))+int(s==(0,1,2))-int(0 in s and 1 in s)
    m={s:Q(2)**g(s) for k in range(6) for s in subs(V,k)}
    for s in m:
        for i,j in combinations(s,2): assert m[s]*m[rm(rm(s,i),j)]<=m[rm(s,i)]*m[rm(s,j)]
    for t,expected in zip(T,[[1,0,0,0,1,1],[1,0,0,0,0,0],[0]*6]):
        assert [g(rm(t,i))+g(rm(t,j))-g(t)-g(rm(rm(t,i),j)) for i,j in combinations(t,2)]==expected
    # Check every signed basis vector and every pair sum, enough for all
    # quadratic identities on the three-dimensional upper cochain space.
    for a in range(3):
        assert check(V,3,X,m,{t:Q(i==a) for i,t in enumerate(T)})
        for b in range(a+1,3): assert check(V,3,X,m,{t:Q(i in (a,b)) for i,t in enumerate(T)})

def main():
    rng=Random(2105305); count=small=0
    for n in range(3,9):
        V=tuple(range(n))
        for p in range(1,n):
            for trial in range(18):
                top=subs(V,p+1)
                if trial%3==0: top=rng.sample(top,min(3,len(top)))
                else: top=[t for t in top if rng.random()<rng.choice([.2,.5,.8])]
                if not top: continue
                P={s for t in top for s in subs(t,p)}|{s for s in subs(V,p) if rng.random()<.2}
                E={s for t in P for s in subs(t,p-1)}
                X=set(top)|P|E
                m={s:Q(2)**rng.randrange(-5,6) for s in P|E}
                for t in top:
                    m[t]=min(m[rm(t,i)]*m[rm(t,j)]/m[rm(rm(t,i),j)] for i,j in combinations(t,2))/Q(2)**rng.randrange(3)
                x={t:Q(rng.randrange(-4,5),rng.randrange(1,5)) for t in top}
                small+=check(V,p,X,m,x);count+=1
    witness()
    print(f'PASS: {count} arbitrary local-diamond rational cases; {small} have upper facet count <=3; six exact witness basis/pair checks')
if __name__=='__main__':main()
