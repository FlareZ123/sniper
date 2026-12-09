"""Exact checks of the equal-block cycle and normalized moment recurrences.
All computations are integers. The theorem itself is analytic/unbounded.
"""
from math import comb, prod


def fall_scaled(a, d, k):
    return prod(a - d*i for i in range(k))


def cycle(r, b, k, d):
    # D_l=(rl)! d^(rl) E_l(k/d).
    A = [fall_scaled(r*j*k, d, r*j) for j in range(b+1)]
    D = [1]
    for l in range(1, b+1):
        num = sum(comb(r*l,r*j)*A[j]*D[l-j] for j in range(1,l+1))
        x, rem = divmod(num,l)
        assert rem == 0
        D.append(x)
    return D[-1]


def residual(a, tail, k, d):
    # (s+j)!/a! times normalized moment, multiplied by d^(s-a+j).
    m = sum(tail)
    s = a
    H = [fall_scaled(a*(k-d), d, j) for j in range(m+1)]
    for r in tail:
        f = [fall_scaled(r*k,d,j) for j in range(len(H))]
        H = [sum(comb(s+r+j,r+j-l)*f[r+j-l]*H[l]
                 for l in range(r+j+1)) for j in range(len(H)-r)]
        s += r
    return H[0]


def lattice(r,b,t):
    # Direct coordinate-by-coordinate lattice point DP, no moment identity.
    v = [1]
    for i in range(1,r*b+1):
        cap = r*((i+r-1)//r)*t
        out = [0]*(cap+1)
        running = 0
        for j in range(cap+1):
            if j<len(v): running += v[j]
            out[j] = running
        v = out
    return sum(v)


def sign(x):
    return (x>0)-(x<0)


if __name__ == '__main__':
    from math import factorial
    checks=0
    for r in range(1,9):
        for b in range(1,10):
            n=r*b
            m=n-r
            for k in range(n+1):
                P=residual(r,(r,)*(b-1),k,n)
                E=cycle(r,b,k,n)
                assert E==fall_scaled(r*k,n,r)*P,(r,b,k)
                assert sign(P)==(-1)**(m-k+k//b),(r,b,k)
                checks+=1
            for t in range(4):
                assert cycle(r,b,t+1,1)==factorial(n)*lattice(r,b,t),(r,b,t)
    print(f'PASS {checks} exact grid comparisons and 288 direct lattice-count comparisons')
