#!/usr/bin/env python3
"""Exact certificate for both residual D8 classes; standard library only."""
from collections import Counter
from fractions import Fraction as F
from itertools import combinations
N=8
E=tuple(range(N))
PAIRS=list(combinations(range(N),2))
def mp(p,q): return tuple(p[i] for i in q)
def act(p,m): return sum(1<<p[i] for i in range(N) if m>>i&1)
def par(m): return m.bit_count()%2
def norm(p,s): return p,s^(255 if s&1 else 0)
def mul(A,B):
    p,s=A;q,t=B
    return norm(mp(p,q),s^act(p,t))
def inv(A):
    p,s=A;q=tuple(p.index(i) for i in range(N))
    return norm(q,act(q,s))
def closure(gens):
    S={E};Q=[E]
    for p in Q:
        for q in gens:
            h=mp(p,q)
            if h not in S:S.add(h);Q.append(h)
    return sorted(S)
G=closure([tuple(map(int,s)) for s in ('10325476','23016745','45760132')])
assert [''.join(map(str,p)) for p in G]==['01234567','10325476','23016745','32107654','45760132','54671023','67542310','76453201']
assert all(len({p[i] for p in G})==N for i in range(N))
def basis(code):
    B={}
    for w in sorted(code):
        while w:
            i=w.bit_length()-1
            if i in B:w^=B[i]
            else:B[i]=w;break
    return list(B.values())
def span(B):
    S=[0]
    for w in B:S += [u^w for u in S]
    return S
def lifts(code,ep):
    B=basis(code);S=span(B)
    assert sorted(S)==code
    H={(p,s) for k,p in enumerate(G) for s in range(0,256,2)
       if all(par(s&w)==par((ep>>(k*len(B)))&S.index(w)) for w in B)}
    assert (E,0) in H and all(inv(A) in H for A in H)
    assert all(mul(A,B) in H for A in H for B in H)
    return H
def orbit(seed,D,J):
    S={seed};Q=[seed]
    for A in Q:
        for B in (inv(A),mul(D,A),mul(A,D),mul(J,A),mul(A,J)):
            if B not in S:S.add(B);Q.append(B)
    return S
def vec(terms):
    z=dict.fromkeys(PAIRS,0);z.update(terms);return z
def off(A,x):
    p,s=A;z=vec({})
    for i,j in PAIRS:
        u,v=sorted((p[i],p[j]))
        z[u,v]=(-1)**par(s&((1<<u)|(1<<v)))*x[i,j]
    return z
def add(*xs):return {ij:sum(x[ij] for x in xs) for ij in PAIRS}
def scale(a,x):return {ij:a*v for ij,v in x.items()}
def osum(S,x):return add(*(off(A,x) for A in S))
def diag(d):return [[d[i] if i==j else 0 for j in range(4)] for i in range(4)]
def swaps(a,b):return [[0,0,0,a],[0,0,b,0],[0,b,0,0],[a,0,0,0]]
def verify(code,ep,d,j,terms,rows):
    H=lifts(code,ep);D=norm(E,d);J=norm(G[j],86)
    assert D in H and J in H and mul(D,J)==mul(J,D)
    p,s=J
    assert mp(p,p)==E and act(p,s)^s==255
    A={(E,0),D,J,mul(D,J)}
    assert len(A)==4 and all(mul(g,h) in A for g in A for h in A)
    B=[vec(t) for t in terms]
    for i,e in enumerate(B):
        assert all(off(g,e)==e for g in A)
        assert sum(v*v for v in e.values())==2
        assert all(sum(e[k]*f[k] for k in PAIRS)==0 for f in B[:i])
    for ij in PAIRS:
        assert osum(A,vec({ij:1}))==add(*(scale(2*e[ij],e) for e in B))
    classes=[];used=set()
    for k,s,counts,M in rows:
        S=orbit(norm(G[k],s),D,J)
        assert S<=H and not S&used
        used |= S;classes.append(S)
        assert Counter(G.index(p) for p,s in S)==Counter(counts)
        for i,e in enumerate(B):
            assert osum(S,e)==add(*(scale(M[a][i],B[a]) for a in range(4)))
    assert (E,0) in classes[0]
    return H,B,classes
C1=[0,15,86,89,166,169,240,255]
C2=[0,15,53,58,86,89,99,108,147,156,169,197,202,240,255]
T1=[{(0,1):1,(4,5):-1},{(0,5):1,(1,4):1},{(2,3):1,(6,7):-1},{(2,6):1,(3,7):1}]
T2=[{(0,2):1,(1,3):-1},{(0,3):1,(1,2):1},{(4,6):1,(5,7):1},{(4,7):1,(5,6):-1}]
K1={0:2,4:2};K2={1:2,5:2};K3={2:4,3:4,6:4,7:4}
S13=lambda c:[[0,0,c,0],[0,0,0,0],[c,0,0,0],[0,0,0,0]]
R1=[(0,0,K1,diag([4]*4)),(5,46,K2,diag([4,-4,-4,-4])),
    (5,180,K2,diag([-4,-4,4,-4])),(6,182,K3,S13(8)),(6,124,K3,S13(-8))]
R2=[(0,0,{0:2,1:2},diag([4]*4)),(3,60,{2:2,3:2},diag([4,-4,-4,-4])),
    (3,154,{2:2,3:2},diag([-4,-4,-4,4])),(6,86,{6:4,7:4},swaps(0,8)),
    (5,60,{4:2,5:2},swaps(4,-4)),(5,154,{4:2,5:2},swaps(-4,-4))]
H1,B1,A1=verify(C1,2785960,51,4,T1,R1)
H2,B2,A2=verify(C2,11184640,15,1,T2,R2)
assert len(H1)==128 and len(H2)==64
def weights(a,c,case):
    z=[F(1,2),(1+a)/4,(1-a)/4]
    return z+([(1+c)/8,(1-c)/8] if case==1 else [F(1,4),(1+c)/4,(1-c)/4])
for case,B,classes in [(1,B1,A1),(2,B2,A2)]:
    i,j=(0,2) if case==1 else (0,3)
    # Affine identity: three affinely independent parameter values suffice.
    for a,c in [(F(0),F(0)),(F(1),F(0)),(F(0),F(1))]:
        w=weights(a,c,case)
        assert all(v>=0 for v in w)
        assert all(sum(wk*sum(p==g for p,s in S) for wk,S in zip(w,classes))==1 for g in G)
        for ij in PAIRS:
            x=vec({ij:1})
            lhs=add(*(scale(wk,osum(S,x)) for wk,S in zip(w,classes)))
            u,v=[sum(e[k]*x[k] for k in PAIRS)/F(2) for e in (B[i],B[j])]
            rhs=add(scale(2*((1+a)*u+c*v),B[i]),scale(2*((1-a)*v+c*u),B[j]))
            assert lhs==rhs
    # Exact homogeneous polynomial cancellation over Z.
    def prod(x,y):
        z=Counter()
        for (i,j),a in x.items():
            for (k,l),b in y.items():z[i+k,j+l]+=a*b
        return {k:v for k,v in z.items() if v}
    def psum(x,y):return {k:v for k,v in ((k,x.get(k,0)+y.get(k,0)) for k in x.keys()|y.keys()) if v}
    U={(1,0):1};V={(0,1):1};D={(2,0):1,(0,2):1}
    A={(2,0):-1,(0,2):1};C={(1,1):-2}
    assert not psum(prod(psum(D,A),U),prod(C,V))
    assert not psum(prod(psum(D,{k:-v for k,v in A.items()}),V),prod(C,U))
    print(f'class {case}: projective group size {len(H1 if case==1 else H2)}; exact group, orbit and full covariance identities PASS')
