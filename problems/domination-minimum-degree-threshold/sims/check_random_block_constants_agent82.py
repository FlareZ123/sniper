"""Exact rational diagnostics for the analytic random-block threshold proof.
No sampling, external libraries, or floating-point decisions.
"""
from fractions import Fraction as Q
from itertools import product
from math import factorial


def require(condition, label):
    if not condition:
        raise RuntimeError(label)


def log_upper(x, n=80):
    """atanh series with positive geometric remainder; x >= 1."""
    require(x >= 1, 'log argument')
    z = (x - 1) / (x + 1)
    partial = 2 * sum((z ** (2*k+1) / (2*k+1) for k in range(n)), Q(0))
    return partial + 2*z**(2*n+1)/((2*n+1)*(1-z*z))


def exp_negative_upper(x, n=80):
    """1 / positive partial Taylor sum for exp(x), x >= 0."""
    require(x >= 0, 'exp argument')
    return 1 / sum((x**k / factorial(k) for k in range(n+1)), Q(0))


def f_upper(mu, beta):
    return beta * (1 + log_upper(mu / beta))


def main():
    grid = list(map(Q, ['0.1','0.2','0.4','0.65','0.8']))
    for a,b in zip(grid,grid[1:]):
        A=f_upper(Q(1),b)-1+Q('1.1')*exp_negative_upper(10*a)
        B=f_upper(Q('0.9'),b)-Q('0.9')+exp_negative_upper(10*a)
        require(max(A,B)<Q('-0.004'),f'bootstrap {a} -> {b}')
        print(f'bootstrap {float(a):.2f}->{float(b):.2f} upper margins {float(A):.9f}, {float(B):.9f}')
    require(log_upper(Q(10))<Q('2.303'),'log 10')
    require(2*(Q('0.1')*Q('2.303')+Q('1.11')/10)<Q('0.99'),'both-low bound')
    require(Q('1.11')*exp_negative_upper(Q(8))<Q('0.000373'),'high tilt')
    require(Q('1.11')*exp_negative_upper(Q(7))<Q('0.001013'),'minority tilt')
    require(-Q('0.02')*Q('0.05')+Q('1.11')*Q('0.02')**2+Q('0.000373') < -Q('0.00018'),'majority concentration')
    require(-Q('0.01')+Q('0.001013') < -Q('0.0089'),'minority concentration')
    hvar=Q('4.1')*24/120000
    exponent=2*Q('0.055')**2/hvar
    require(2*exp_negative_upper(exponent)<Q('0.0013'),'Hoeffding bound')
    require(Q('0.028')+Q('0.002')+Q('0.055')==Q('0.085'),'window budget')
    require(Q('0.17')+Q('0.04')<Q('0.44')/2,'total window separation')
    require((Q('0.49')**2/3)/Q('0.34') > (3*(1-Q('0.998')**2))/Q('0.08'),'odd valley density')
    require(24*120000 < 2**22,'explicit additive constant')
    # Independently enumerate edge masks for 2 x 3 blocks; exact annealed identity.
    edges=list(product(range(2),range(3)))
    count=0
    for p in (Q(1,7),Q(1,2),Q(3,4)):
        for A in product((0,1),repeat=2):
            for B in product((0,1),repeat=3):
                lhs=Q(0)
                for mask in product((0,1),repeat=len(edges)):
                    active=sum(mask)
                    F=sum(z*A[i]*B[j] for z,(i,j) in zip(mask,edges))
                    lhs += p**active*(1-p)**(len(edges)-active)*Q(1,2)**F
                require(lhs==(1-p/2)**(sum(A)*sum(B)), 'annealed identity')
                count+=1
    print(f'PASS: 8 bootstrap inequalities, exact analytic constants, {count} annealed identities.')


if __name__ == '__main__':
    main()
