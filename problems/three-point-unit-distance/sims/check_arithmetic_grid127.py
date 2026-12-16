from fractions import Fraction
from itertools import product
from math import gcd,isqrt

Qs=[((1,0,0),(0,1,0),(0,0,1)),((2,1,0),(1,3,1),(0,1,4)),((5,4,0),(4,5,0),(0,0,1))]
V=[v for v in product(range(-2,3),repeat=3) if v!=(0,0,0)]

def dot(x,y): return sum(a*b for a,b in zip(x,y))
def mul(Q,x): return tuple(dot(row,x) for row in Q)
def inner(Q,x,y): return dot(x,mul(Q,y))
def cross(x,y): return (x[1]*y[2]-x[2]*y[1],x[2]*y[0]-x[0]*y[2],x[0]*y[1]-x[1]*y[0])
for Q in Qs:
    ncases=0; right=0; max_fiber=0
    for b in V:
        A=inner(Q,b,b)
        q=mul(Q,b)
        u=next(cross(q,e) for e in ((1,0,0),(0,1,0),(0,0,1)) if cross(q,e)!=(0,0,0))
        w=cross(q,mul(Q,u)); U=inner(Q,u,u); W=inner(Q,w,w)
        assert min(A,U,W)>0 and inner(Q,b,u)==inner(Q,b,w)==inner(Q,u,w)==0
        fibers={}
        for z in V:
            B=inner(Q,z,z); C=inner(Q,b,z); D=A+B-2*C; delta=A*B-C*C
            if delta<=0: continue
            X=inner(Q,u,z);Y=inner(Q,w,z)
            assert (A*W*X)**2+A*A*U*W*Y*Y==A*U*W*W*delta
            K,L=(lambda f:(f.numerator,f.denominator))(Fraction(A*B*D,delta))
            assert (K*C-L*A*B)**2==A*(K-L*A)*B*(K-L*B)
            if L*A<K and L*B<K:
                ncases+=1
                DA=A*(K-L*A);DB=B*(K-L*B)
                assert DA>0 and DB>0 and isqrt(DA*DB)**2==DA*DB
                d=DA; f=2
                while f*f<=d:
                    while d%(f*f)==0:d//=f*f
                    f+=1
                assert DB%d==0 and isqrt(DB//d)**2==DB//d
                t=isqrt(DB//d)
                assert (K-2*L*B)**2+L*d*(2*t)**2==K*K
                fibers[K,L]=fibers.get((K,L),0)+1
            elif L*A==K or L*B==K: right+=1
        max_fiber=max(max_fiber,max(fibers.values(),default=0))
    print(Q,'strict leg cases',ncases,'boundary anchor cases',right,'max strict anchored fiber',max_fiber)
