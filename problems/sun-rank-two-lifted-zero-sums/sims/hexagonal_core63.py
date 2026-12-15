"""Exact diagnostics for the near-saturated hexagonal-core bound."""
from itertools import product
V=((1,0),(1,1),(0,1),(-1,0),(-1,-1),(0,-1))
def norm(w):
    a,b=w
    return max(abs(a),abs(b),abs(a-b))
def det(u,v): return u[0]*v[1]-u[1]*v[0]
def times(s,v): return s*v[0],s*v[1]
def plus(u,v): return u[0]+v[0],u[1]+v[1]
def minus(u,v): return u[0]-v[0],u[1]-v[1]
def cones(w):
    for i,v in enumerate(V):
        u=V[(i+1)%6]
        a,b=det(w,u),det(v,w)
        assert det(v,u)==1
        if min(a,b)>=0:
            assert plus(times(a,v),times(b,u))==w
            assert a+b==norm(w)
            yield i,a,b
def covering_checks():
    checks=0
    for p in (5,7,11,13,17,19,23,29,31,37,41,43,47,53,59,61,67,71,73,79,83,89,97):
        for x,y in product(range(p),repeat=2):
            cand=[(x+i*p,y+j*p) for i,j in product((-1,0,1),repeat=2)]
            w=min(cand,key=norm); r=norm(w)
            assert 3*r<=2*p
            for i,a,b in cones(w):
                v,u=V[i],V[(i+1)%6]
                assert norm(minus(w,times(p,v)))==p-a
                assert norm(minus(w,times(p,u)))==p-b
                assert min(p-a,p-b)<=p-(r+1)//2
                checks+=1
    return checks
def completion_checks():
    checks=0
    for p in (11,17,29,47,71,101):
        for d in range(1,p//4+1):
            for a in range(3*d-1):
                for b in range(3*d-1-a):
                    T=a+b
                    if not d<=T<=3*d-2: continue
                    for m in range(1,T//2+1):
                        assert a>=m or b>=m
                        for i,v in enumerate(V):
                            u=V[(i+1)%6]
                            if a>=m:
                                assert minus(v,u) in V
                                c,e=p-T,b
                                assert 0<=c<=p-d and 0<=e<=p-d
                                assert m+c+e<=p
                                assert plus(plus(times(a,v),times(b,u)),plus(times(c,v),times(e,minus(v,u))))==times(p,v)
                            else:
                                assert minus(u,v) in V
                                c,e=p-T,a
                                assert 0<=c<=p-d and 0<=e<=p-d
                                assert m+c+e<=p
                                assert plus(plus(times(a,v),times(b,u)),plus(times(c,u),times(e,minus(u,v))))==times(p,u)
                            checks+=1
    return checks
def deficit_checks():
    checks=0
    for ds in product(range(1,7),repeat=6):
        assert sum(max(ds[i],ds[(i+1)%6])-1 for i in range(6))<=2*sum(ds)-12
        checks+=1
    return checks
if __name__=='__main__':
    print('PASS covering and second representative:',covering_checks())
    print('PASS hexagonal cone completion:',completion_checks())
    print('PASS deficit inequality:',deficit_checks())
