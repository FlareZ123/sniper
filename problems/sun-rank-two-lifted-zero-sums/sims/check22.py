"""Exact second-stage verifier; takes the length-22 census profile file."""
import itertools as it
import sys
V=[(1,0),(0,1),(4,0),(0,4),(2,0),(3,0),(0,2),(0,3)]+list(it.product(range(1,5),repeat=2))
P=[tuple(map(int,l.split())) for l in open(sys.argv[1])]
assert len(P)==len(set(P))==28
def subs(m):
    return it.product(*(range(x+1) for x in m))
def mul(c,V):
    return tuple(sum(x*v[j] for x,v in zip(c,V)) for j in range(2))
for m0 in P:
    assert len(m0)==24 and sum(m0)==22 and all(0<=a<=4 for a in m0) and m0[:2]==(4,4)
    idx=[i for i in range(len(V)) if m0[i]]
    m=tuple(m0[i] for i in idx); W=[V[i] for i in idx]
    Z=[c for c in subs(m) if 0<sum(c)<=5 and all(x%5==0 for x in mul(c,W))]
    for i,v in enumerate(W):
        assert m[i]==1 or any(0<c[i]<m[i] for c in Z), (m,W,i)
    # e1,e2 lifts normalized to exactly e1,e2.
    sols=[]
    for j in range(2):
        U=[c for c in it.product(range(5),repeat=len(W)-2) if all((mul(z,W)[j]//5+sum(x*y for x,y in zip(z[2:],c)))%5==0 for z in Z)]
        sols.append(U)
    assert list(map(len,sols))==[1,1],(m,W,sols)
    L=[(1,0),(0,1)]+[(v[0]+5*a,v[1]+5*b) for v,a,b in zip(W[2:],sols[0][0],sols[1][0])]
    good=[]
    for c in subs(m):
        if 0<sum(c)<=9:
            x,y=mul(c,L)
            if x%5==y%5==0 and (x%25 or y%25):good.append(c)
    pair=next(((c,d) for c in good for d in good if all(x+y<=z for x,y,z in zip(c,d,m))),None)
    assert pair,(m,W,L)
    print(m,W,L,"pair",pair)
print("PASS: all 28 profiles have a forced normalized lift and two disjoint good blocks")
