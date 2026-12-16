"""Finite cases for the generalized odd-dihedral TF classification.

Coordinates are Cartesian products in lexicographic order. Every positive
witness is checked by exact rooted color refinement; the negative identity
case P=C3^2, Q=1 uses exhaustive affine automorphisms.
"""
from itertools import product
from math import prod
W={
 ((3,),(9,)):(0x4e27000,0x2d49230,[3,4,11,57,102,108]),
 ((3,),(3,3)):(0x64b2400,0x13dd3b1,[3,4,11,56,101,108]),
 ((5,),(3,3)):(0x1c7060338e00,0x1f827a86bf11,[3,4,14,99,177,180]),
 ((3,3),(3,)):(0x434ca90,0x71fe039,[3,4,12,59,103,108]),
}
def group(A):
    X=list(product(*(range(a) for a in A)));I={x:i for i,x in enumerate(X)}
    plus=[[I[tuple((a+b)%m for a,b,m in zip(x,y,A))] for y in X] for x in X]
    minus=[I[tuple(-a%m for a,m in zip(x,A))] for x in X]
    return len(X),plus,minus
def check(P,Q,um,vm):
    p,pa,pn=group(P);q,qa,qn=group(Q)
    assert p>1 and q>1 and p%2==q%2==1
    assert 0<=um<1<<(p*q) and 0<=vm<1<<(p*q)
    U={(a,b) for a,b in product(range(p),range(q)) if um>>(a*q+b)&1}
    V={(a,b) for a,b in product(range(p),range(q)) if vm>>(a*q+b)&1}
    assert all(a!=0 and (pn[a],b) in U for a,b in U)
    assert all((a,qn[b]) in V for a,b in V)
    N=2*p*q;coords=list(product(range(2),range(p),range(q)))
    adj=[[] for _ in range(2*N)]
    for i,(j,a,b) in enumerate(coords):
        for v,(l,c,d) in enumerate(coords):
            edge=(pa[c][pn[a]],qa[d][qn[b]]) in U if j==l else (pa[c][a],qa[d][b]) in V
            if edge:adj[i].append(N+v);adj[N+v].append(i)
    col=[0]+[1]*(N-1)+[2]*N;counts=[3]
    while True:
        keys=[(col[i],tuple(sorted(col[j] for j in nbr))) for i,nbr in enumerate(adj)]
        z={x:i for i,x in enumerate(sorted(set(keys)))};col=[z[x] for x in keys]
        if len(z)==counts[-1]:return counts
        counts.append(len(z))
        if len(z)==2*N:return counts
def negative_id():
    X=list(product(range(3),repeat=2));I={x:i for i,x in enumerate(X)}
    maps=[]
    for a,b,c,d in product(range(3),repeat=4):
        if (a*d-b*c)%3==0 or (a,b,c,d)==(1,0,0,1):continue
        L=[I[((a*x+b*y)%3,(c*x+d*y)%3)] for x,y in X]
        for e,f in X:
            M=[I[((a*x+b*y+e)%3,(c*x+d*y+f)%3)] for x,y in X]
            maps.append((L,M))
    assert len(maps)==47*9
    R=[{i,I[tuple(-a%3 for a in X[i])]} for i in range(1,9)
       if i<I[tuple(-a%3 for a in X[i])]]
    assert len(R)==4
    for u in range(16):
        U=set().union(*(s for i,s in enumerate(R) if u>>i&1))
        Ms=[v for L,v in maps if {L[i] for i in U}==U]
        for v in range(512):
            V={i for i in range(9) if v>>i&1}
            assert any({M[i] for i in V}==V for M in Ms),(u,v)
    print("C3^2, identity involution: all 8192 U,V pairs have a nontrivial ordinary affine stabilizer.")
if __name__=="__main__":
    for (P,Q),(u,v,want) in W.items():
        got=check(P,Q,u,v)
        assert got==want and got[-1]==4*prod(P)*prod(Q)
        print(P,Q,hex(u),hex(v),got)
    negative_id()
    for q in (3,5):
        for mask in range(1<<q):
            S={a for a in range(q) if mask>>a&1}
            assert any({(c-a)%q for a in S}==S for c in range(q))
    print("All subsets of C3 and C5 admit the requisite reflection.")
