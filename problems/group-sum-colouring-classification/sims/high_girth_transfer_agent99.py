"""Exact arithmetic and finite diagnostics for fixed_girth_agent99.md.
Run with Python 3, sympy, numpy and networkx. The proof does not depend on
these finite samples. The symbolic determinant calculation is exact.
"""
import itertools
import math
import sympy as sp
import numpy as np
import networkx as nx
Q,z=sp.symbols('Q z'); R=Q-1
M=sp.Matrix([[0,1,0,0],[-Q,0,0,-1],[0,1,-R,-1],[0,-1,-1,0]])
N=sp.Matrix([[Q*R,R-1,R],[Q,1,1],[0,1,-R]])
assert sp.expand(M.charpoly(z).as_expr()-(z**4+(Q-1)*z**3+(Q-2)*z**2+(Q**2-2*Q)*z-Q))==0
assert sp.expand(N.charpoly(z).as_expr()-(z**3-(Q**2-2*Q+2)*z**2-Q*(Q-1)**2*z+Q*(Q-1)))==0
sigma=[-2,0,1,2,4]; mult=[]
for j,t in enumerate(sigma):
    mult.append(16*(4+sum((t-u+1)*v for u,v in zip(sigma[:j],mult))))
assert mult==[64,3136,104512,3500096,174951488]
assert sum(mult)==178559296
for j in range(5):
    assert -mult[j]+16*sum((sigma[j]-sigma[i]+1)*mult[i] for i in range(j))==-64
print('PASS symbolic characteristic polynomials and five filter exponents, degree',sum(mult))

# Exact literal state-space checks over cyclic and noncyclic groups.
for inv in [(4,), (2,2), (5,), (6,), (8,), (2,4), (2,2,2), (3,3), (12,), (2,6)]:
    G=list(itertools.product(*(range(n) for n in inv))); h=len(G); ix={x:i for i,x in enumerate(G)}
    add=np.array([[ix[tuple((a+b)%n for a,b,n in zip(x,y,inv))] for y in G] for x in G])
    a,b=np.array(list(itertools.product(range(1,h),range(h)))).T; t=add[a,b]
    E=((a[:,None]==a)&(b[:,None]!=b)).astype(np.int64)
    J=(t[:,None]==t).astype(np.int64); A=((a[:,None]==b)&(b[:,None]==a)).astype(np.int64)
    T=(J-A)@E; d=(b==0); e=(t==0)
    W=np.array([np.ones(len(a),np.int64),d,e]).T
    assert np.array_equal(T@W,W@np.array(N.subs(Q,h-1),np.int64))
    for i in range(2,h):
        f=np.zeros(h,np.int64);f[1]=1;f[i]=-1
        V=np.array([f[a],f[b],f[t],d*f[a]]).T
        assert np.array_equal(T@V,V@np.array(M.subs(Q,h-1),np.int64))
        W=np.column_stack([W,V])
    assert np.linalg.matrix_rank(W)==W.shape[1]
    print('PASS literal relay',inv,'states',len(a),'invariant dimension',W.shape[1])

# Exact support lemma on a representative high-girth cap (Heawood graph).
G=nx.heawood_graph(); u,v=next(iter(G.edges)); G.remove_edge(u,v)
# A symmetric doubled cap, joined between second terminal of first and first of copy.
H=nx.disjoint_union(G,G); n=len(G); H.add_edge(v,v+n)
term=[u,u+n]; edges=[tuple(sorted(e)) for e in H.edges]; Eset=set(edges)
inc={x:{e for e in Eset if x in e} for x in H}
supports=[{e} for e in edges]
supports += [(inc[x]|inc[y])-{(x,y)} for x,y in edges]
supports += [inc[t] for t in term]
for i,j in itertools.combinations(range(len(supports)),2):
    assert len(supports[i]&supports[j])<=1
    assert (supports[i]-supports[j]) or (supports[j]-supports[i])
exception=[]
for triple in itertools.combinations(range(len(supports)),3):
    s=[supports[i] for i in triple]
    if not any(s[i]-(s[(i+1)%3]|s[(i+2)%3]) for i in range(3)):
        exception.append(triple)
        assert sorted(map(len,s))==[1,1,2]
        assert triple[-1]>=len(supports)-2
        assert s[0]|s[1]==s[2]
assert len(exception)==2
print('PASS doubled Heawood cap',len(H),'vertices',len(edges),'internal edges',len(supports),'bad events',len(exception),'exceptional triples')
