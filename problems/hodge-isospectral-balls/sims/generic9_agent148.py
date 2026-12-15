"""Exact generic common-point Hodge-isospectral triangulations of one bipyramid."""
from itertools import combinations as C
from geometry8_agent148 import det,boundary,graded

P=[(0,0,0),(30,0,0),(0,30,0),(9,11,-1),(19,9,1),(16,11,1),(1,20,1),(10,10,30),(10,10,-30)]
D=[['014','026','034','036','124','235','236','245','345'],['014','026','034','036','124','245','256','346','456']]
K=[[tuple(map(int,t))+(v,) for t in s for v in (7,8)] for s in D]

def check():
    ds={t:det(P,t) for t in C(range(9),4)}
    assert all(ds.values()) and min(map(abs,ds.values()))==3
    h=set()
    for f in C(range(9),3):
        vals=[det(P,(*f,v)) for v in range(9) if v not in f]
        if min(vals)>0 or max(vals)<0:h.add(f)
    assert h==boundary(K[0])==boundary(K[1])=={tuple(sorted((*e,a))) for e in C(range(3),2) for a in (7,8)}
    cir=[]
    for U in C(range(9),5):
        z=[(-1)**i*ds[U[:i]+U[i+1:]] for i in range(5)]
        assert min(z)<0<max(z)
        cir.append((frozenset(v for v,x in zip(U,z) if x>0),frozenset(v for v,x in zip(U,z) if x<0)))
    vol=sum(abs(det(P,(*f,0))) for f in h if 0 not in f)
    assert vol==54000
    for ts in K:
        assert sum(abs(ds[t]) for t in ts)==vol
        for A,B in C(map(frozenset,ts),2):
            assert not any((p<=A and q<=B) or (q<=A and p<=B) for p,q in cir)
    assert graded(K[0])==graded(K[1])
    assert graded(K[0])[0]==(9,29,39,18)
    print('PASS: all 126 four-point determinants nonzero; 126 Radon circuits; both meshes volume*6=54000; identical degree spectra')
if __name__=='__main__':check()
