from fractions import Fraction as Q
from math import comb


def add(a, b):
    n = max(len(a), len(b))
    return [(a[i] if i < len(a) else Q(0)) + (b[i] if i < len(b) else Q(0)) for i in range(n)]


def scale(a, c):
    return [c*x for x in a]


def mul(a, b):
    c = [Q(0)]*(len(a)+len(b)-1)
    for i, x in enumerate(a):
        for j, y in enumerate(b):
            c[i+j] += x*y
    return c


def power(a, k):
    b = [Q(1)]
    for _ in range(k):
        b = mul(b, a)
    return b


def bernstein_min(p, pieces):
    n = len(p)-1
    vals = []
    for i in range(pieces):
        a = [sum(p[j]*comb(j,k)*Q(i,pieces)**(j-k)*Q(1,pieces)**k
                 for j in range(k,n+1)) for k in range(n+1)]
        vals.extend(sum(a[k]*Q(comb(j,k),comb(n,k)) for k in range(j+1))
                    for j in range(n+1))
    return min(vals)


def main():
    x = [Q(0), Q(1)]
    D = add(power(x,2), scale(mul([Q(1),-Q(1)],power([Q(1,5),Q(1,2)],2)),Q(19,20)))
    p = add(scale(power(D,3),361),scale(mul(power(x,4),power([Q(2),-Q(1)],4)),-25))
    checks = [(p,4,Q(1031490668383,62914560000000))]
    for c,K,pieces,expected in [(Q(1,2),Q(3,4),2,Q(6075,22528)),(Q(2,3),Q(3,2),1,Q(1874,6237))]:
        D = [Q(1),-2*c,Q(1)]
        p = add(scale(power(D,5),16*K*K),scale(mul(power([Q(1),Q(0),-Q(1)],4),power(add(D,[Q(0),Q(3)]),2)),-1))
        checks.append((p,pieces,expected))
    for p,pieces,expected in checks:
        m=bernstein_min(p,pieces)
        if m != expected or m<=0:
            raise AssertionError((m,expected))
        print('degree',len(p)-1,'pieces',pieces,'minimum',m)
    print('PASS: three exact positive polynomials')

if __name__ == '__main__':
    main()
