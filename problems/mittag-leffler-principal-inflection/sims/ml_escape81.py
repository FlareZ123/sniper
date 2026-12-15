"""Diagnostics for the sharp near-order-one escape theorem.
The analytic proof, not these floating-point tests, establishes the theorem.
mpmath==1.3.0. All displayed numerical roots are high-precision diagnostics.
"""
from math import factorial
import mpmath as mp


def first_variation(w):
    # Ein(w)=sum_(n>=1) (-1)^(n-1) w^n/(n*n!).
    ein=mp.fsum((-1)**(n-1)*w**n/(n*factorial(n)) for n in range(1,180))
    return w*w-1+2*w-w*w*mp.exp(w)*((w+3)*(ein-mp.euler)+1)


def check_first_variation():
    with mp.workdps(80):
        for w in (mp.mpf(-2),mp.mpc(-3,4),mp.mpc(1,2)):
            literal=-1+2*w-mp.fsum((k+1)*mp.digamma(k-1)*w**k/factorial(k-2) for k in range(2,180))
            assert abs(literal-first_variation(w))<mp.mpf('1e-70')
    # Coefficient of z^-j in (3-z)*sum n!/z^(n+1).
    assert [3*factorial(j-1)-factorial(j) for j in range(1,7)]==[2,1,0,-6,-48,-360]
    print('Harmonic first-variation identity diagnostics and exact algebraic coefficients: PASS')


def evaluator(delta,R,N):
    # Gamma increasing on [2,infinity) gives eventual term ratio <= |w|/(k-1).
    # The long fixed truncation is a diagnostic numerical evaluation, not an interval proof.
    K=int(mp.ceil(6*(R+2*mp.pi*N+10)+120))
    coeff=[mp.rgamma(k-1+(k+1)*delta) for k in range(K+1)]
    def f(w):
        return w*w*mp.polyval(coeff[::-1],w)/(6*delta)
    return f


def main():
    check_first_variation()
    for L0 in (10,20,40,80,160):
        with mp.workdps(int(2*L0/mp.log(10))+100):
            L=mp.mpf(L0);delta=mp.exp(-L)
            R=mp.findroot(lambda x:x-4*mp.log(x)-L+mp.log(6),L+4*mp.log(L))
            f=evaluator(delta,R,2)
            roots=[]
            for n in range(3):
                v=2*mp.pi*1j*n
                predicted=-R+v+(8+4*v)/R
                w=mp.findroot(f,(predicted-mp.mpf('.01'),predicted+mp.mpf('.01')),tol=mp.mpf('1e-50'))
                roots.append(w)
                scaled_error=abs(w-predicted)*R**2
                scaled_modulus=(abs(w)-R)*R
                assert scaled_error<mp.mpf(2000)
                print('L',L0,'n',n,'R',mp.nstr(R,12),'root',mp.nstr(w,15),'R^2 location error',mp.nstr(scaled_error,7),'R*(modulus-R)',mp.nstr(scaled_modulus,8))
            assert abs(roots[0].imag)<mp.mpf('1e-40') and roots[0].real<0
            assert abs(roots[0])<abs(roots[1])<abs(roots[2])
    print('Five near-one scales, 15 escaping-root diagnostics: PASS (not a completeness certificate)')


if __name__=='__main__':main()
