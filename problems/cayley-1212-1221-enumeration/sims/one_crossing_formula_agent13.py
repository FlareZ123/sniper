from fractions import Fraction as F
from math import comb, factorial
from subprocess import check_output
import sys

def one_crossing(N):
    # u=H-1, H=1+z H^3. C is the exceptional decorated block.
    C=[F(0)]+[F((-1)**(j-1)+2**j,9*j)+F((-1)**j,3) for j in range(1,N+1)]
    # I=integral_0^u (1+x) C(x) dx, V=I/(1+u)^2.
    I=[F(0)]+[(C[j-1]+(C[j-2] if j>=2 else 0))/j for j in range(1,N+1)]
    V=[sum(I[i]*(-1)**(j-i)*(j-i+1) for i in range(j+1)) for j in range(N+1)]
    out=[]
    for k in range(1,N+1):
        n=2*factorial(k-1)*sum(j*V[j]*comb(3*k,k-j) for j in range(1,k+1))
        assert n.denominator==1 and n>=0
        out.append(int(n))
    return out

def shortest(k):return factorial(k-1)*comb(3*k-3,k-1)//(2*k-1)

if __name__=='__main__':
    vals=one_crossing(30)
    assert vals[:9]==[0,0,2,62,2016,75384,3252192,160182000,8898794496]
    if len(sys.argv)>1:
        lines=check_output([sys.argv[1],'9'],text=True).splitlines()
        for k,line in enumerate(lines[:9],1):
            assert line==f'{k} shortest={shortest(k)} one_constrained={vals[k-1]}'
        assert lines[9]=='PASS'
    for k,n in enumerate(vals[:15],1):print(k,n)
    print('PASS exact formal coefficients and oriented event DP')
