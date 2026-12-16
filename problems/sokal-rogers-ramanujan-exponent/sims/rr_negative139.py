#!/usr/bin/env python3
"""Independent exact negative-q coefficient certificate, Agent 139.
Use a=-q=x/(1+x), b=3-p, c_j=1/(D_2...D_j).
Check the entire rectangle x>=0, 0<=b<=1 in each requested degree.
"""
from math import factorial, isqrt
import sys

def T(j): return j*(j-1)//2

def D(j,x):
    A=x+1
    if j%2==0:
        return sum(x**(2*i)*A**(j-2-2*i) for i in range(j//2))
    return sum(x**(2*i)*A**(j-2-2*i) for i in range((j-1)//2))+x**(j-1)

def degD(j): return j-2 if j%2==0 else j-1

def vectors(n,J):
    # First coordinate m_2 is fixed by the weighted sum.
    m=[0]*(J+1)
    def visit(j,left):
        if j==2:
            m[2]=left
            yield tuple(m)
        else:
            for k in range(left//T(j)+1):
                m[j]=k
                yield from visit(j-1,left-k*T(j))
    yield from visit(J,n)

def certificate(n):
    J=(1+isqrt(1+8*n))//2
    E=[0]*(J+1)
    for j in range(2,J+1): E[j]=n//T(j)
    d=sum(degD(j)*E[j] for j in range(2,J+1))
    # All term coefficient l1 norms <= n! (2n)^(n-1) prod D_j(1)^E_j.
    # At most 2^(n-1) vectors (sorted compositions of n).
    C=2**n*factorial(n)*(2*n)**(n-1)
    for j in range(2,J+1): C*=D(j,1)**E[j]
    bits=C.bit_length()+2
    base=1<<bits
    mask=base-1
    # Independent x-packing; retain b coefficients in an ordinary list.
    x=base
    powers=[[1] for _ in range(J+1)]
    for j in range(2,J+1):
        q=D(j,x)
        for k in range(E[j]): powers[j].append(powers[j][-1]*q)
    acc=[0]*n; num=0
    for m in vectors(n,J):
        num+=1
        M=sum(m); L=sum((j-1)*m[j] for j in range(2,J+1))
        assert 1<=M<=n and 1<=L<=n
        prod=1
        for k in m: prod*=factorial(k)
        assert factorial(n)%prod==0
        z=factorial(n)//prod
        # For n>=4, M>=2 implies L>=3; all factors have nonnegative coeffs.
        if M>=2: assert L>=3
        poly=[1]
        for i in range(M-1):
            c=L-2+i
            poly=[c*poly[0]]+[c*poly[j]+poly[j-1] for j in range(1,len(poly))]+[poly[-1]]
        tail=0
        for j in range(J,1,-1):
            tail+=m[j]
            assert tail<=E[j]
            z*=powers[j][E[j]-tail]
        if sum(j*m[j] for j in range(2,J+1))%2: z=-z
        for k,v in enumerate(poly): acc[k]+=v*z
    nz=0; negative=[]; first_nonzero=None; x0b0=0; bx=0; x0=0
    for k in range(n):
        value=acc[k]
        for i in range(d+1):
            v=value&mask
            if v>=base//2: v-=base
            value=(value-v)>>bits
            if v<0: negative.append((i,k,v))
            if v>0: nz+=1; first_nonzero=first_nonzero or (i,k)
            if i==k==0: x0b0=v
            if k==0: bx+=v
            if i==0: x0+=v
        assert value==0
    # Nonnegativity on the orthant. bx and x0 certify strictness if x>0
    # or x=0,b>0 respectively (positive constant is not required).
    assert not negative, (n,negative[:5])
    print(n, 'vectors',num,'degrees',d,n-1,'bits',bits,'positive cells',nz,'constant positive',x0b0>0,flush=True)
    return bx>0 and x0>0

if __name__=='__main__':
    N=int(sys.argv[1]) if len(sys.argv)>1 else 44
    assert all(certificate(n) for n in range(4,N+1))
    print('PASS all degrees 4..'+str(N))
