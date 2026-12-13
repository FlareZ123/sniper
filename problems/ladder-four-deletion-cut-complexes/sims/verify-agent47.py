"""Independent finite checks for the all-order ladder cut-complex theorem.
Python 3; SymPy required only for the optional integral Smith check.
Default: exhaustive deletion tests for n=5..20, both barrier seam parities.
"""
from itertools import combinations
from math import comb
import argparse

def data(n,mu):
    V=set(range(2*n))
    R=[(2*i+a,2*((i+1)%n)+(a^(mu if i==n-1 else 0))) for i in range(n) for a in range(2)]
    rungs=[(2*i,2*i+1) for i in range(n)]
    B=rungs+R
    E=rungs+[(a,b^1) for a,b in R]
    adj={v:set() for v in V}; radj={v:set() for v in V}
    for a,b in E: adj[a].add(b); adj[b].add(a)
    for a,b in R: radj[a].add(b); radj[b].add(a)
    def disconnected(S):
        remain=V-set(S); visited={next(iter(remain))}; stack=list(visited)
        while stack:
            a=stack.pop()
            for b in (adj[a]&remain)-visited: visited.add(b); stack.append(b)
        return visited!=remain
    brute={frozenset(s) for s in combinations(V,4) if disconnected(s)}
    K=set(); missing=[]
    for e,f in combinations(B,2):
        s=frozenset(e+f)
        if len(s)!=4:continue
        cols={a//2 for a in s}
        adjacent=lambda i,j: (i-j)%n in (1,n-1)
        bad=(len(cols)==2 and adjacent(*cols)) or (len(cols)==3 and e in R and f in R)
        if bad: missing.append((e,f))
        else:K.add(s)
    N=[frozenset({v}|radj[v]) for v in V]
    A={p|{w} for v,p in zip(V,N) for w in V-p-{v^1}}
    assert brute==K|A,(n,mu,len(brute),len(K|A),len(brute-(K|A)),len((K|A)-brute))
    assert len(missing)==4*n
    assert len(K)==comb(3*n,2)-10*n
    triangles={frozenset(t) for s in brute for t in combinations(s,3)}
    K2={frozenset(t) for s in K for t in combinations(s,3)}
    expectedK2={frozenset(t) for t in combinations(V,3) if any(set(e)<=set(t) for e in B)}
    assert K2==expectedK2
    assert len({frozenset(t) for s in K for t in combinations(s,2)})==comb(2*n,2)
    D=0 if not mu and n==5 else 8 if not mu and n==6 else 2*n
    assert len(triangles)==10*n*n-28*n-D
    assert len(brute)==(17*n*n-55*n)//2
    assert {frozenset(s) for s in combinations(V,3) if disconnected(s)}==set(N)
    if not mu:
        W=lambda i,k:(i<k)-(i>k)
        for s in brute:
            a=sorted(v//2 for v in s if v%2==0)
            b=sorted(v//2 for v in s if v%2==1)
            if len(a)==2:
                i,j=a;k,l=b
                assert W(j,l)-W(j,k)-W(i,l)+W(i,k)==0
    return (len(V),comb(2*n,2),len(triangles),len(brute)),(n*n-5*n)//2+D+1

def smith(n,mu):
    import sympy as sp
    from sympy.matrices.normalforms import smith_normal_form
    from sympy.polys.domains import ZZ
    r=lambda i:i%n
    l=lambda i,a:n+2*(i%n)+a
    eps=lambda i:-1 if i%n==n-1 and mu else 1
    flip=lambda i:int(eps(i)==-1)
    E=[(2*i,2*i+1) for i in range(n)]+[(2*i+a,2*((i+1)%n)+(a^flip(i))) for i in range(n) for a in range(2)]
    q=[]
    for i in range(n):
        x=[0]*(3*n);x[r(i)]=-1;x[r(i+1)]=eps(i);x[l(i,0)]=1;x[l(i,1)]=-1;q.append(x)
    z=[0]*(3*n)
    for i in range(n):z[l(i,0)]=1
    z[r(0)]=-mu
    q.append(z)
    assert all(all(sum(x[j]*((v==b)-(v==a)) for j,(a,b) in enumerate(E))==0 for v in range(2*n)) for x in q)
    S=[]
    for i in range(n):S.append([(r(i),r(i+1),1),(l(i,0),l(i,1),-eps(i))])
    for i in range(n):
        for a in range(2):S.append([(l(i-1,a^flip(i-1)),l(i,1-a),1)])
    rel=[]
    for i,x in enumerate(q):
        for j in range(i,len(q)):
            y=q[j];rel.append([sum(s*(x[e]*y[f]+(y[e]*x[f] if i!=j else 0)) for e,f,s in pairs) for pairs in S])
    D=smith_normal_form(sp.Matrix(rel),domain=ZZ)
    vals=[abs(D[i,i]) for i in range(min(D.shape)) if D[i,i]]
    assert 3*n-len(vals)==1-mu and all(x==1 for x in vals)
    return 3*n-len(vals)

if __name__=='__main__':
    p=argparse.ArgumentParser()
    p.add_argument('--max-n',type=int,default=20)
    p.add_argument('--smith',action='store_true')
    a=p.parse_args()
    for n in range(5,a.max_n+1):
        for mu in range(2):
            print(n,mu,*data(n,mu))
            if a.smith: print('H2 matching-cell quotient rank',smith(n,mu))
