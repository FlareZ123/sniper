"""Exact scalar certificate for the zero-bin order-5p theorem."""
from itertools import product, permutations, combinations


def F(m):
    return 1+(m+1)**2//4


def losses(ns):
    E = [0, 1000, 1000, 1000, 1000]
    for j, n in enumerate(ns, 1):
        E = [min(1000, min(E[(r-j*k)%5]+n*n//4-k*(n-k)
                           for k in range(n+1))) for r in range(5)]
    return E


def det(A):
    return sum((-1)**sum(s[i]>s[j] for i in range(4) for j in range(i+1,4))
               * A[0][s[0]]*A[1][s[1]]*A[2][s[2]]*A[3][s[3]]
               for s in permutations(range(4)))


def main():
    for a in range(6):
        count, margin = 0, 1000
        for b,c,d in product(range(7), repeat=3):
            E = losses((b,c,d))
            if 1000 in E:
                continue
            H = F(a)+b*b//4+c*c//4+d*d//4
            p = max(3,H-max(E)+1)
            delta = sum(min(p,H-e) for e in E)-F(a+b+c+d)
            assert delta >= 0,(a,b,c,d,E,p,delta)
            count += 1
            margin = min(margin,delta)
        assert count == 328
        print(a,count,margin)
    cells = [[v for v in product(range(2),repeat=4)
              if sum((i+1)*v[i] for i in range(4))%5==j] for j in range(5)]
    for omitted in range(5):
        R = [tuple(v[i]-c[0][i] for i in range(4))
             for j,c in enumerate(cells) if j!=omitted for v in c[1:]]
        A = next(A for A in combinations(R,4) if abs(det(A))==5)
        print(omitted,A,det(A))


if __name__ == '__main__':
    main()
