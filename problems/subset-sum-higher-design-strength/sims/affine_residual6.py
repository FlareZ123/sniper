"""Exact all-p residual of the two rational-middle-strip theorems.
Only Python standard library. Run: python affine_residual6.py 20
Uses earlier Runge quotient reduction, newly universal CRT grid.
"""
from math import gcd,isqrt
import sys

def ceildiv(a,b): return -(-a//b)

def prime_sieve(n):
    p=bytearray(b'\x01')*(n+1);p[:2]=b'\0\0'
    for i in range(2,isqrt(n)+1):
        if p[i]:p[i*i:n+1:i]=b'\0'*((n-i*i)//i+1)
    return p

def test_shape(d,j,stats):
    A=2*d*d-2*d+1;L=4*d-3;T=A-L;R=(3*d-1)*(2*d-2*j-1);W=T*R
    X=A-j*L;Y=A+(d-j)*L;t=T*X*Y;base=j*(d-j)*L*L
    B2=-2*d*j-d+2*j;B1=-2*d*d+2*d*j+3*d+2*j-2;B0=4*d-4*j-2
    C3=-j*(d-j);C2=d*j+d-j*j-2*j;C1=-d+2*j+1
    pmin=d*d+2;amin=A*pmin-L;rad=8*d*j-4*j*j-4*j+1
    root=(-W*B2+isqrt(W*W*d*d*rad))//(2*A)
    E=ceildiv(4*W,pmin)+ceildiv(W*L+abs(t),amin)
    low,high=root-E,root+1+E
    step=A*d//gcd(A,L)
    for flip,e in [(False,-3*j*j-4*j),(True,-3*j*j-12*j-4)]:
        k0=base+A*e
        hmin,hmax=ceildiv(low-k0,step),(high-k0)//step
        for h in range(hmin,hmax+1):
            stats['quotients']+=1
            k=k0+h*step
            v,rem=divmod(t-L*k,A);assert rem==0
            q2=C3*R;q1,rem=divmod(B2*X*Y+C2*A*R+L*q2,A);assert rem==0
            q0,rem=divmod(B1*X*Y+C1*A*R+L*q1,A);assert rem==0
            P2=A*k*k+B2*W*k+C3*W*W
            P1=2*A*k*v+B1*W*k+W*T*q1
            P0=A*v*v+B0*W*k+W*T*q0
            if abs(P2)*pmin*pmin>abs(P1)*pmin+abs(P0):
                stats['dominant']+=1;continue
            if P2==0:
                stats['linear']+=1
                if P1==0:
                    assert P0!=0, 'zero polynomial'
                    continue
                num,den=-P0,P1; roots=[num//den] if num%den==0 else []
            else:
                stats['discriminants']+=1
                Delta=P1*P1-4*P2*P0
                if Delta<0:continue
                S=isqrt(Delta)
                if S*S!=Delta:continue
                stats['squares']+=1
                roots=[num//(2*P2) for num in (-P1+S,-P1-S) if num%(2*P2)==0]
            for p in set(roots):
                stats['integral_roots']+=1
                if p<pmin:continue
                stats['large_roots']+=1
                # Necessary digit and integrality conditions; no primality of p is needed to reject.
                if (not flip and (j*p-1)%d) or (flip and ((j+1)*p+1)%d):continue
                u,rem=divmod(k*p+v,W)
                if rem or not 2<=u<=p-2:continue
                l,rem=divmod(u-1+j*p,2)
                if rem or not 1<=l<d*p:continue
                if flip:u,l=p-u,d*p-l-1
                if l%d or u%(d*d):continue
                assert u*(u-1)*(d*p-1)*(d*p-2)==(p-1)*l*((p+2*u)*d*p-4*u-2*p*l)
                stats['survivors'].append((d,j,p,u,l,flip))

def main(B):
    D=6000*(B*B+1)-1;pr=prime_sieve(D)
    for a,C in [(1,1200),(2,6000)]:
        stats={k:0 for k in ('shapes','quotients','dominant','linear','discriminants','squares','integral_roots','large_roots')};stats['survivors']=[]
        for d in range(2049,C*(B*B+1),2):
            if not pr[d]:continue
            # b ≡ -a*d mod 5 and d<C*(b*b+1). The growing-strip theorem handles the complement.
            b0=-B+((-a*d+B)%5)
            for b in range(b0,B+1,5):
                if d>=C*(b*b+1):continue
                j=(a*d+b)//5
                if not 1<=j<=d-2:continue
                stats['shapes']+=1;test_shape(d,j,stats)
        print('a',a,'B',B,stats,flush=True)
        assert not stats['survivors']
if __name__=='__main__':main(int(sys.argv[1]) if len(sys.argv)>1 else 20)
