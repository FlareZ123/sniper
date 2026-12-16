"""Independent exact finite diagnostics. Requires sympy for charpoly only."""
from collections import Counter
from math import ceil
from sympy import Matrix, symbols, Poly


def check_flow():
    edges = [(0,18,0,171),(9,18,1,-171),(1,19,1,-151),(10,19,2,151),
             (2,20,2,178),(11,20,0,-178),(3,21,0,-1),(12,21,1,1),
             (4,22,1,-23),(13,22,2,23),(5,23,2,265),(14,23,0,-265),
             (6,24,0,-73),(15,24,1,73),(7,25,1,-290),(16,25,2,290),
             (8,26,2,-76),(17,26,0,76),(0,1,2,-345),(1,2,0,-194),
             (2,3,1,-372),(3,4,2,-371),(4,5,0,-348),(5,6,1,-613),
             (6,7,2,-540),(7,8,0,-250),(8,0,1,-174),(9,10,0,-299),
             (10,14,1,-450),(14,12,2,-185),(12,13,0,-186),(13,17,1,-209),
             (17,15,2,-285),(15,16,0,-358),(16,11,1,-648),(11,9,2,-470)]
    div = Counter(); cols = [Counter() for _ in range(27)]
    slopes = [set() for _ in range(3)]
    for a,b,c,z in edges:
        assert 0 < abs(z) <= 648 and abs(z) not in slopes[c]
        slopes[c].add(abs(z)); div[a] += z; div[b] -= z
        cols[a][c] += 1; cols[b][c] += 1
    assert [len(s) for s in slopes] == [12]*3 and not any(div.values())
    for i in range(18,27): cols[i][(i-18+2)%3] += 1
    assert all(c == {0:1,1:1,2:1} for c in cols)
    bottom = [0,1,5,3,4,8,6,7,2]
    def cut(mask, order):
        return sum(((mask >> i) ^ (mask >> j)) & 1
                   for i,j in zip(order, order[1:]+order[:1]))
    topcuts = [cut(m,list(range(9))) for m in range(512)]
    botcuts = [cut(m,bottom) for m in range(512)]
    minima = [100]*10
    for a in range(512):
        for b in range(512):
            same = (a & b).bit_count(); diff = (a ^ b).bit_count()
            c = topcuts[a]+botcuts[b]+diff
            for k in range(10):
                minima[k] = min(minima[k], c+2*max(0,same-k,k-same-diff))
    assert minima == [0,2,4,4,5,5,4,4,2,0]
    print('flow: 36 literal slopes, 262144 ring-mask pairs, minima', minima)


def spectra(r):
    n = 2*r+1
    ss = [0]+[j for j in range(r+1,n+1) if j not in {ceil(3*r/2),ceil(3*r/2)+1}]
    tt = [j for j in range(r+1,n+1) if j != 3*r//2+1]
    assert len(ss) == len(tt) == r
    return ss,tt


def check_spectrum():
    x = symbols('x')
    for r in range(1,41):
        n = 2*r+1
        S = Matrix(r,r,lambda i,j: (2*r-i if i==j else 0)-2*int(bool(i+j>=r-1)))
        T = Matrix(r,r,lambda i,j: (2*r-i if i==j else 0)+int(bool(i+j>=r-1)))
        ss,tt = spectra(r)
        for mat, roots in [(S,ss),(T,tt)]:
            p = Poly(1,x)
            for k in roots: p *= Poly(x-k,x)
            assert mat.charpoly(x).all_coeffs() == p.all_coeffs()
        if r <= 10:
            G = Matrix(3*n,3*n,lambda i,j: (n-abs(i%n-r) if i==j else 0)
                       if i//n==j//n else int(bool(abs(i%n+j%n-2*r)<=r)))
            p = Poly(x**3*(x*x-3*n*x+6*r*(r+1)),x)
            for k in ss[1:]: p *= Poly((x-k)**2,x)
            for k in tt: p *= Poly((x-k)**4,x)
            assert G.charpoly(x).all_coeffs()==p.all_coeffs()
    print('spectrum: 80 exact reduced characteristic polynomials, 10 full matrices')


def check_weights():
    edges = 0
    for r in range(2,101):
        n=2*r+1; R=r*(r+1); den=12*n*R*R
        def num(v,w):
            return (2*R*(r-1)*(r+2)+2*n*(3*R+2)*v+21*R*v*v
                    -6*n*v*v*v+6*(n*v-R)*w)
        rows = [0]*n
        for a in range(-r,r+1):
            for b in range(-r,r+1):
                c = -a-b
                if abs(c)>r: continue
                v=max(abs(a),abs(b),abs(c)); s,t=sorted(map(abs,(a,b,c)))[:2]
                assert s+t==v
                w=s*t; value=num(v,w)
                assert 9*value>=12*R*R and 2*value<=49*R*R
                rows[a+r]+=value; edges+=1
        assert rows==[den]*n
    print('weights:',edges,'literal edges, exact unit row sums and bounds')


if __name__ == '__main__':
    check_flow(); check_spectrum(); check_weights()
