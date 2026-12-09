"""Exact bounded certificate for the fixed direction (1,80,-27,-45,-57,-60)."""
from itertools import product
from math import gcd,isqrt

A=(1,80,-27,-45,-57,-60)
B=A[1]
W=tuple(-a for a in A[2:])


def moments(b):
    return (sum(a**3 for a in A),sum(a*a*x for a,x in zip(A,b)),
            sum(a*x*x for a,x in zip(A,b)),sum(x**3 for x in b))


def z_range(m,w):
    h=isqrt(m*m//w)
    return range(-h+(w*m+h)%B,h+1,B)


def scan(M):
    # Normalization b1=0 via integer shift, and gcd(w_j^2)=9 imply 9|m=b2.
    assert gcd(*(w*w for w in W))==9 and gcd(B,9)==1
    counts=[0,0,0]
    exceptional=[]
    for m in range(9,M+1,9):
        Z=[z_range(m,w) for w in W]
        table={}
        for x,y in product(Z[0],Z[1]):
            counts[0]+=1
            key=(W[0]**2*x+W[1]**2*y,W[0]*x*x+W[1]*y*y)
            table.setdefault(key,[]).append((x,y))
        for z,t in product(Z[2],Z[3]):
            counts[1]+=1
            key=(m-W[2]**2*z-W[3]**2*t,m*m-W[2]*z*z-W[3]*t*t)
            for x,y in table.get(key,[]):
                b=(0,m,*((v-w*m)//B for v,w in zip((x,y,z,t),W)))
                s,l,q,N=moments(b)
                assert (s,l,q)==(0,0,0)
                counts[2]+=1
                if N%9 in (4,5): exceptional.append((m,b,N))
    return counts,exceptional


if __name__=='__main__':
    assert sum(a**3 for a in A)==0
    assert min(W)>1 and sum(W)==189
    assert min(W)**3*8**2>1000**2
    assert 992*477**3>1000*210*B**3
    counts,solutions=scan(476)
    assert counts==[71,38,0] and not solutions
    print('m <= 476: pair tests and moment-valid vectors',counts)
    counts,solutions=scan(477)
    print('m <= 477: pair tests and moment-valid vectors',counts)
    print('exceptional:',solutions)
    assert counts==[77,40,1]
    assert solutions==[(477,(0,477,-160,-268,-340,-358),-211)]
    assert moments((0,477,-160,-268,-340,-358))==(0,0,0,-211)
    print('PASS: exact least absolute exceptional constant = 211')
