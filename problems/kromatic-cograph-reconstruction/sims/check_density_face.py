"""Exact induced-profile density-face diagnostics.
Components are represented by their complement's connected blocks.
Profiles are obtained by literal clique enumeration, never by the face formula.
The tests are finite illustrations, not premises of the all-parameter theorem.
"""
from collections import Counter
from itertools import combinations, product
from math import comb, gcd
from functools import reduce


def mul(p,q):
    z=[0]*(len(p)+len(q)-1)
    for i,a in enumerate(p):
        for j,b in enumerate(q): z[i+j]+=a*b
    return tuple(z)


def add_join(p,q):
    return (1,)+tuple((p[i] if i<len(p) else 0)+(q[i] if i<len(q) else 0)
        for i in range(1,max(len(p),len(q))))


def coeff(p,j): return p[j] if j<len(p) else 0


def graph(n,edges): return (n,{tuple(sorted(e)) for e in edges})
def clique(n): return graph(n,combinations(range(n),2))
def bipartite(a,b): return graph(a+b,((i,j) for i in range(a) for j in range(a,a+b)))
def cycle(n): return graph(n,((i,(i+1)%n) for i in range(n)))
def multipartite(sizes):
    labels=[i for i,n in enumerate(sizes) for _ in range(n)]
    return graph(len(labels),((i,j) for i,j in combinations(range(len(labels)),2) if labels[i]!=labels[j]))


def block_profiles(block):
    n,E=block
    cliques=[s for k in range(n+1) for s in combinations(range(n),k)
             if all(e in E for e in combinations(s,2))]
    b=max(map(len,cliques)); top=[s for s in cliques if len(s)==b]
    # Vertex and edge uniform positive incidence; b=1 has no edges.
    v=[sum(i in s for s in top) for i in range(n)]
    assert len(set(v))==1 and min(v)>0
    if b>=2:
        e=[sum(set(p)<=set(s) for s in top) for p in E]
        assert len(set(e))==1 and min(e)>0
    masks=[(sum(1<<v for v in s),len(s)) for s in cliques]
    out=Counter()
    for m in range(1<<n):
        p=[0]*(b+1)
        for c,k in masks:
            if c&m==c: p[k]+=1
        while len(p)>1 and p[-1]==0: p.pop()
        out[tuple(p)]+=1
    full=tuple(sum(len(s)==k for s in cliques) for k in range(b+1))
    return out,full,v[0],(e[0] if b>=2 else 0)


def comp(blocks):
    counts=Counter({(1,):1}); full=(1,); regs=[]
    for H in blocks:
        ps,f,r1,r2=block_profiles(H); regs.append((len(f)-1,r1,r2))
        new=Counter()
        for p,a in counts.items():
            for q,b in ps.items(): new[add_join(p,q)]+=a*b
        counts=new; full=add_join(full,f)
    assert len(set(regs))==1, regs
    return counts,full


def union(comps):
    counts=Counter({(1,):1}); full=(1,)
    for ps,f in comps:
        new=Counter()
        for p,a in counts.items():
            for q,b in ps.items(): new[mul(p,q)]+=a*b
        counts=new; full=mul(full,f)
    return counts,full


def exposed(comps):
    C,F=union(comps); d=len(F)-1; e=F[2]; t=F[-1]
    assert d>=3 and e>0 and t>0
    weight=lambda p: e*coeff(p,d)-t*coeff(p,2)
    assert all(weight(p)<=0 for p in C)
    face=Counter({p:a for p,a in C.items() if weight(p)==0})
    axis=Counter({p:a for p,a in C.items() if coeff(p,2)==0})
    assert max(coeff(p,2) for p in C)==e
    assert sum(a for p,a in C.items() if coeff(p,2)==e)==1
    return C,F,face,axis


def ordinary(groups):
    comps=list(map(comp,groups)); C,F,face,axis=exposed(comps)
    expected=axis.copy(); expected[F]+=1
    assert face==expected
    print('strict face:',[(f[1],len(f)-1) for _,f in comps],
          'literal subsets',sum(C.values()),'profiles',len(C),'face',sum(face.values()))


def mixed(a,p,H):
    comps=[comp([clique(1)]*a),comp([H]*p)]
    C,F,face,axis=exposed(comps)
    _,P,_,_=block_profiles(H); b=len(P)-1
    expected=axis.copy()
    for k in range(1,p+1):
        q=mul((1,a),(1,)+tuple(k*v for v in P[1:]))
        expected[q]+=comb(p,k)
    assert face==expected
    u=tuple(coeff(P,j)+a*coeff(P,j-1) for j in range(2,b+2))
    g=reduce(gcd,u)
    print('mixed face: clique',a,'blocks',p,'profile',P,'monomial gcd',g,
          'subsets',sum(C.values()),'face',sum(face.values()))


if __name__=='__main__':
    ordinary([[clique(1)]*3,[clique(1)]*6,[clique(1)]*9])
    ordinary([[clique(3)]*2,[bipartite(2,2)]*2,[clique(1)]*2])
    ordinary([[bipartite(2,2)]*2,[bipartite(3,3)]*2])
    ordinary([[clique(3)]*2,[multipartite((2,2,2))]*2])
    ordinary([[cycle(5)]*2,[clique(2)]*2])
    for a,p,H in [(1,2,clique(3)),(3,3,clique(3)),(1,2,bipartite(2,2)),
                  (2,3,bipartite(2,2)),(3,2,multipartite((2,2,2))),
                  (2,2,cycle(5))]: mixed(a,p,H)
    print('PASS: all exact regular-incidence density faces')
