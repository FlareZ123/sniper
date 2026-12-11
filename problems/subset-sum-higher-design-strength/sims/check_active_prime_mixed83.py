"""Independent exact formula diagnostics (not the finite completeness certificate)."""
from math import comb, gcd


def divisors(n):
    return [d for d in range(1, n+1) if n % d == 0]


def mu(n):
    s = 1
    p = 2
    while p*p <= n:
        if n % p == 0:
            n //= p
            s = -s
            if n % p == 0:
                return 0
        p += 1
    return -s if n > 1 else s


def raw_vector(f, j, a, y):
    out = [0]*f
    for r in range(1, j+1):
        for i in range(j-r+1):
            out[(r*y+i*a) % f] += 1
    return out


def formula(n, k, a, y, w):
    ds = divisors(n)
    terms = {(n,k): n}
    for D in ds:
        if 1 < D < k:
            for h in range(1,(k-1)//D+1):
                j = k-h*D
                c = (-1)**h * comb(n//D,h)
                for f in ds:
                    if f > 1 and D % f == 0:
                        terms[f,j] = terms.get((f,j),0)+c*f*mu(D//f)
    ans = [0]*n
    for (f,j),c in terms.items():
        if c:
            A,B = raw_vector(f,j,a,y),raw_vector(f,j,a,w)
            for x in range(n):
                ans[x] += c*(A[x%f]-B[x%f])
    return ans


def forced(n,k,a,y):
    T = [[0]*n for _ in range(k)]
    T[0][0] = 1
    t = 0
    for v in range(n):
        if v in (0,a,y):
            continue
        t += 1
        for j in range(min(t,k-1),0,-1):
            old = T[j-1]
            for x in range(n):
                T[j][(x+v)%n] += old[x]
    return [T[k-1][(x-y)%n] for x in range(n)]


def main():
    literal = 0
    for n,a in [(90,5),(126,7),(150,5),(198,11),(210,7),(270,5),(330,15)]:
        assert 1<gcd(a,n)<n//2
        for k in (4,6,10,14):
            w=n//2
            R=forced(n,k,a,w)
            for y in (1,2,w+a):
                if y==a or y==w or y==0:
                    continue
                Q=forced(n,k,a,y)
                F=formula(n,k,a,y,w)
                assert F == [(-1)**(k-1)*n*(q-r) for q,r in zip(Q,R)], (n,a,k,y)
                literal += n
    # Bounds for congruence counts with matching residues mod gcd(a,f).
    bounds = 0
    for f in range(3,81):
        for a in range(1,f,2):
            d=gcd(a,f)
            for j in (4,8,14):
                y=(j+a)%f
                w=(y+d)%f
                A,B=raw_vector(f,j,a,y),raw_vector(f,j,a,w)
                assert max(abs(u-v) for u,v in zip(A,B))<=j
                bounds+=f
    print('literal incidence contrasts',literal,'raw bound cells',bounds,'PASS')


if __name__ == '__main__':
    main()
