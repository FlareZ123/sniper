"""Exact scalar/vector diagnostics for the lowered hexagonal-core height bound."""
from hexagonal_core63 import V, norm, times, plus, minus, cones
from itertools import product

def value(cs):
    z=(0,0)
    for c,v in zip(cs,V): z=plus(z,times(c,v))
    return z

def capped(w,h):
    i,a,b=next(cones(w)); j=(i+1)%6
    assert a+b<=2*h
    cs=[0]*6
    if a>h:
        cs[i]=h; cs[j]=b+a-h; cs[V.index(minus(V[i],V[j]))]=a-h
    elif b>h:
        cs[j]=h; cs[i]=a+b-h; cs[V.index(minus(V[j],V[i]))]=b-h
    else: cs[i]=a; cs[j]=b
    assert all(0<=c<=h for c in cs) and value(cs)==w
    return cs

P=(5,7,11,13,17,19,23,29,31,37,41,43,47,53,59,61,67,71,73,79,83,89,97)

def checks():
    cover=alt=complete=0
    for p in P:
        h0=(3*p-3+6)//7
        assert 3*h0>=p
        # Covering radius and capacity checked on all residues at the minimum height.
        for x,y in product(range(p),repeat=2):
            w=min(((x+i*p,y+j*p) for i,j in product((-1,0,1),repeat=2)),key=norm)
            cs=capped(w,h0); assert sum(cs)<=p-1
            cover+=1
            i,a,b=next(cones(w))
            for h in range(h0,p):
                d=p-h
                if a+b<d: continue
                if b>a: i0,j0=(i+1)%6,i; A,B=b,a
                else: i0,j0=i,(i+1)%6; A,B=a,b
                target=minus(w,times(p,V[i0]))
                cs=[0]*6; cs[V.index(times(-1,V[i0]))]=p-A-B
                cs[V.index(minus(V[j0],V[i0]))]=B
                assert all(0<=c<=h for c in cs) and sum(cs)<=p-1 and value(cs)==target
                alt+=1
        # All scalar prefix patterns, maximal possible count m, all cone orientations.
        for h in range(h0,p):
            d=p-h
            for T in range(2,2*d-1):
                D=min(T,d)
                if T>D+d-2: continue
                m=min(T//2,(D+1)//2)
                if not m: continue
                for B in range(T//2+1):
                    A=T-B
                    for i in range(6):
                        j=(i+1)%6
                        z=plus(times(A,V[i]),times(B,V[j]))
                        w=minus(times(p,V[i]),z)
                        if T<=p and B<=h:
                            cs=[0]*6;cs[i]=p-T;cs[V.index(minus(V[i],V[j]))]=B
                            assert cs[i]<=p-D and all(c<=h for q,c in enumerate(cs) if q!=i)
                        else: cs=capped(w,h)
                        assert min(cs)>=0 and value(cs)==w and sum(cs)+m<=p,(p,h,T,A,B,m,cs)
                        complete+=1
    return cover,alt,complete
if __name__=='__main__': print('PASS cover, second representative, prefix completions:',checks())
