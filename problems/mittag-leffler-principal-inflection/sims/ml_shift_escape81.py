"""General integer-shift diagnostics; analytic manuscript proves coverage.
mpmath==1.3.0, no claim of interval arithmetic or exhaustive zero isolation.
"""
from math import factorial
import mpmath as mp


def first_variation(M,w):
    p=mp.fsum((k+1)*(-1)**(M-1-k)*factorial(M-1-k)*w**k for k in range(M))
    ein=mp.fsum((-1)**(j-1)*w**j/(j*factorial(j)) for j in range(1,180))
    return p+w**M-w**M*mp.exp(w)*((w+M+1)*(ein-mp.euler)+1)


def exact_and_series_checks():
    with mp.workdps(80):
        for M in range(1,9):
            # Exact cancellation of all nonnegative powers in the left-sector expansion.
            for k in range(M):
                j=M-k
                assert (-1)**(M-1)*(k+1)*factorial(M-1-k)+(-1)**M*(M+1-j)*factorial(j-1)==0
            assert (M+1-(M+1))*factorial(M)==0
            assert (M+1-(M+2))*factorial(M+1)==-factorial(M+1)
            assert (M+1-(M+3))*factorial(M+2)==-2*factorial(M+2)
            for w in (mp.mpf(-2),mp.mpc(-3,4),mp.mpc(1,2)):
                p=mp.fsum((k+1)*(-1)**(M-1-k)*factorial(M-1-k)*w**k for k in range(M))
                literal=p-mp.fsum((k+1)*mp.digamma(k+1-M)*w**k/factorial(k-M) for k in range(M,180))
                assert abs(literal-first_variation(M,w))<mp.mpf('1e-63')
    print('Exact cancellation for M=1..8; 24 first-variation diagnostics PASS')


def eval_poly(M,delta,R):
    K=int(mp.ceil(6*(R+25)+120))
    c=[mp.rgamma(k+1-M+(k+1)*delta) for k in range(K+1)][::-1]
    return lambda w:mp.polyval(c,w)


def main():
    exact_and_series_checks()
    for M in (1,2,3,4,7):
        for L0 in (40,120):
            with mp.workdps(int(2*L0/mp.log(10))+100):
                L=mp.mpf(L0);delta=mp.exp(-L);p=M+2;K=mp.mpf(factorial(M+1))
                R=mp.findroot(lambda x:x-p*mp.log(x)-L+mp.log(K),L+p*mp.log(L))
                F=eval_poly(M,delta,R)
                eps=delta**(mp.mpf(1)/M);A=mp.mpf(factorial(M-1))**(mp.mpf(1)/M)
                small=[]
                for j in range(M):
                    a=-A*mp.exp(2*mp.pi*1j*j/M)
                    x=mp.findroot(lambda x:F(eps*x)/delta,(a-mp.mpf('.0001'),a+mp.mpf('.0001')),tol=mp.mpf('1e-50'))
                    assert abs(x-a)<mp.mpf('.05')
                    if M>=2:
                        predicted=a-mp.mpf(M+1)/(M*(M-1))*eps*a*a
                        assert abs(x-predicted)<100*eps**2
                    small.append(x*eps)
                roots=[]
                for n in range(3):
                    v=2*mp.pi*1j*n
                    pred=-R+v+p*(v+2)/R
                    f=lambda w:w*w*F(w)/((-1)**M*K*delta)
                    w=mp.findroot(f,(pred-mp.mpf('.01'),pred+mp.mpf('.01')),tol=mp.mpf('1e-50'))
                    assert abs(w-pred)*R**2<mp.mpf(10000)
                    roots.append(w)
                assert abs(roots[0].imag)<mp.mpf('1e-40') and abs(roots[0])<abs(roots[1])<abs(roots[2])
                print('M',M,'L',L0,'R',mp.nstr(R,9),'real escape',mp.nstr(roots[0].real,12),'first pair',mp.nstr(roots[1],12),'max scaled location error',mp.nstr(max(abs(w-(-R+2*mp.pi*1j*n+p*(2*mp.pi*1j*n+2)/R))*R**2 for n,w in enumerate(roots)),6))
    print('General fixed-shift small-root and escape diagnostics PASS (not exhaustive isolation)')


if __name__=='__main__':main()
