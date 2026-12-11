"""Exact rational checks for the integer-power clique-path-star construction."""
from fractions import Fraction as F
from itertools import combinations


def weight(d, e, p):
    return F(d, e)**p + F(e, d)**p


def direct(h, b, q, p):
    # Vertex types K(root), K(nonroot), path, leaves; all non-clique edges are bridges.
    deg = [h] + [h-1]*(h-1) + [2]*(b-1) + [q+1] + [1]*q
    def level(x):
        return min(b+1, x-h+1)
    def res(x, y):
        if y < h:
            return F(2,h)
        if x < h:
            return level(y) + (F(2,h) if x else 0)
        if x >= h+b:
            return F(2)
        return F(level(y)-level(x))
    return sum((weight(deg[x],deg[y],p)*res(x,y)
                for x,y in combinations(range(h+b+q),2)), F(0))


def classes(h,b,q,p):
    m=b-1
    S=F(h**p+(h-1)**(p+1))
    U=F(1,h**p)+F(h-1,(h-1)**p)
    offset=F(2,h)*(h-1)
    def core_to(d, distances, count):
        return (S/d**p+U*d**p)*distances+offset*weight(h-1,d,p)*count
    return (F(2,h)*((h-1)*(h-2)+(h-1)*weight(h,h-1,p))
            +core_to(2,F(b*(b-1),2),m)
            +core_to(q+1,b,1)
            +core_to(1,q*(b+1),q)
            +F(m**3-m,3)
            +weight(2,q+1,p)*F(b*(b-1),2)
            +weight(2,1,p)*F(q*(b-1)*(b+2),2)
            +weight(q+1,1,p)*q+2*q*(q-1))


def main():
    count=0
    for p in (1,2,3,4):
        for h in range(2,9):
            for b in range(2,9):
                for q in range(1,8):
                    assert classes(h,b,q,p)==direct(h,b,q,p), (h,b,q,p)
                    count+=1
    print(f"PASS: {count} exact pair-class/direct comparisons")
    C=F(216,21875)
    K=-F(2799,1500625)
    print('p=2 leading C=',C,'second K=',K)
    print('n, normalized second coefficient, normalized residual times n')
    for k in (1,2,10,100,1000,10000):
        n=35*k; h=21*k; b=8*k-1; q=n-h-b
        val=classes(h,b,q,2)
        second=(val-C*n**5)/n**4
        print(n, f'{float(second):.12f}', f'{float((second-K)*n):.9f}')
    print('Checks support the lower construction; unrestricted upper proof is analytic.')

if __name__=='__main__':
    main()
