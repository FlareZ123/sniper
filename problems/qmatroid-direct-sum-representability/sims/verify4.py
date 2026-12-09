"""Independent exact quotient-incidence verifier for q=4,m=11.
F4 = F2[w]/(w^2+w+1), w=2; K=F4[X]/(X^11+X+w).
Packed codes are little-endian base four, with each digit encoding F4.
No logarithm tables, determinant tensors, or randomized decisions.
"""
from itertools import combinations
Q=4; M=11; N=Q**M; MASK=N-1
R=(35321,3219825,3695524,3174675)
F4=((0,0,0,0),(0,1,2,3),(0,2,3,1),(0,3,1,2))
def smul(a,s):
    z=0; j=0
    while a:
        z |= F4[s][a&3]<<j
        a >>= 2; j += 2
    return z

def mul(a,b):
    z=0
    while b:
        z ^= smul(a,b&3)
        top=a>>(2*(M-1))
        a=((a<<2)&MASK)^smul(6,top)  # X^11=X+w
        b >>= 2
    return z

def power(a,k):
    z=1
    while k:
        if k&1: z=mul(z,a)
        a=mul(a,a); k>>=1
    return z

def inv(a):
    assert a
    b=power(a,N-2)
    assert mul(a,b)==1
    return b

def proj(a):
    assert a
    return min(smul(a,s) for s in range(1,4))

def span(*bs):
    w={0}
    for b in bs:
        w={x^smul(b,s) for x in w for s in range(4)}
    return w

def points(W): return sorted({proj(x) for x in W if x})

def quot(U,V):
    iv=[inv(v) for v in points(V)]
    return {proj(mul(u,j)) for u in points(U) for j in iv}

def hascopy(W,r): return any(x and mul(x,r) in W for x in W)

def extensions(W,r):
    assert len(W)==64
    assert not hascopy(W,r)
    U=span(1,r); Wp=points(W); Up=points(U)
    slopes=[]
    for v in Up:
        vp=next(x for x in U if x not in span(v))
        slopes.append(mul(vp,inv(v)))
    out=set()
    for w in Wp:
        for s in slopes:
            y=mul(w,s)
            assert y not in W
            V=frozenset(x^smul(y,t) for x in W for t in range(4))
            assert len(V)==256
            out.add(V)
    return out

def main():
    # X^(4^11)=X means every irreducible factor has degree dividing prime 11,
    # and is simple. No F4 root implies irreducibility of the degree-11 modulus.
    assert power(4,N)==4
    assert all(power(x,11)^x^2 for x in range(4))
    a,b,c,d=R
    assert all(4<=r<N for r in R)
    for x,y in combinations(R,2): assert len(span(1,x,y,mul(x,y)))==256
    A=span(1,a); B=span(1,b)
    T=quot(A,B)
    Rc=quot(span(1,a,c,mul(a,c)),span(1,b,c,mul(b,c)))
    Rd=quot(span(1,a,d,mul(a,d)),span(1,b,d,mul(b,d)))
    print('quotient sets',len(T),len(Rc),len(Rd),'intersection',len(Rc&Rd),'outside T',len((Rc&Rd)-T),flush=True)
    assert not ((Rc&Rd)-T)
    print('T',sorted(T),flush=True)
    counts=[]
    for t in sorted(T):
        W=span(1,a,t,mul(t,b))
        assert len(W)==64
        assert not hascopy(W,c) and not hascopy(W,d)
        Ec=extensions(W,c); Ed=extensions(W,d)
        assert not (Ec&Ed)
        counts.append((len(Ec),len(Ed)))
    print('extension counts',counts,flush=True)
    print('PASS q=4,m=11',R,'all',len(T),'rank-three exceptional scales')
if __name__=='__main__':main()
