"""Exact local witnesses for projective-line saturation, prime q, d>=6.
No external dependency. The all-dimensional exclusion/pair transitivity is analytic.
"""
from itertools import product

def directions(q,d):
    for i in range(d):
        for tail in product(range(q), repeat=d-i-1):
            yield (0,)*i+(1,)+tail

def normalize(x,q):
    j=next(i for i,t in enumerate(x) if t)
    t=pow(x[j],-1,q)
    return tuple(a*t%q for a in x)

def line(p,w,q):
    return frozenset([normalize(p,q)] + [normalize(tuple((a+t*b)%q for a,b in zip(w,p)),q) for t in range(q)])

def groups(q,d):
    P=(1,)+(0,)*(d-1); Q=(0,1)+(0,)*(d-2)
    return [(tuple(line(P,(0,a)+w,q) for a in range(q)),tuple(line(Q,(b,0)+w,q) for b in range(q))) for w in directions(q,d-2)]

def verify_groups(G):
    left=[x for L,R in G for x in L];right=[x for L,R in G for x in R]
    q=len(G[0][0]); assert len(set(left+right))==len(left+right)
    for i,x in enumerate(left):
        for j,y in enumerate(right):
            assert bool(x&y)==(i//q==j//q)
    for C in (left,right):
        assert all(x&y for i,x in enumerate(C) for y in C[i+1:])

def witness(G,components,unmatched_left,unmatched_right):
    q=len(G[0][0]); L={};R={};i=0
    for a,b in components:
        assert 1<=len(a)<=q and 1<=len(b)<=q
        l,r=G[i];i+=1
        L.update(zip(a,l));R.update(zip(b,r))
    for j in range(0,len(unmatched_left),q):
        l,r=G[i];i+=1;L.update(zip(unmatched_left[j:j+q],l))
    for j in range(0,len(unmatched_right),q):
        l,r=G[i];i+=1;R.update(zip(unmatched_right[j:j+q],r))
    assert len(set(L.values())|set(R.values()))==len(L)+len(R)
    assert all(x&y for C in (L,R) for i,x in enumerate(C.values()) for y in list(C.values())[i+1:])
    edges={(a,b) for a,x in L.items() for b,y in R.items() if x&y}
    expected={(a,b) for A,B in components for a in A for b in B}
    assert edges==expected
    return edges

def capacity(q,d,L,R):
    G=groups(q,d);g=len(G);verify_groups(G)
    m=g+1-(L+q-1)//q-(R+q-1)//q
    A=list(range(m,m+L));B=list(range(m,m+R));P=[([i],[i]) for i in range(m)]
    E={(i,i) for i in range(m)}
    minus=witness(G,P[1:],[0]+A,[0]+B);assert minus==E-{(0,0)}
    plus=witness(G,[([0,A[0]],[0])]+P[1:],A[1:],B);assert plus==E|{(A[0],0)}
    return g,m,L,R

def structural(q,d,m,b):
    G=groups(q,d);g=len(G);P=[([i],[i]) for i in range(m)]
    A=[m,m+1];B=list(range(m,m+b));E={(i,i) for i in range(m)}|set(product(A,B));E.remove((A[0],B[0]))
    plus=witness(G,P+[(A,B)],[],[]);assert plus==E|{(A[0],B[0])}
    minus=witness(G,P+[(A,B[1:])],[],[B[0]]);assert minus==E-{(A[1],B[0])}
    return g,m,b

if __name__=='__main__':
    for q,d,l,r in ((2,6,1,1),(3,6,1,2),(3,6,4,5)):
        print('capacity',q,d,capacity(q,d,l,r))
    for q,d,m,b in ((2,6,8,2),(3,6,14,3)):
        print('structural',q,d,structural(q,d,m,b))
    print('All exact witness checks PASS')
