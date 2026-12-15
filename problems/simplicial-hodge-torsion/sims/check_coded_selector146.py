"""Independent exact orbit-column and weighted-code selector arithmetic."""
from itertools import product, combinations
from math import gcd, prod, ceil, log2


def dot(x, y, p):
    return sum(a*b for a, b in zip(x,y)) % p


def orbit_columns(p, d):
    vectors = list(product(range(p), repeat=d))[1:]
    e1 = (1,) + (0,)*(d-1)
    e2 = (0,1) + (0,)*(d-2)
    # Normalized projective vectors, used without assuming the orbit matrices.
    projective = [v for v in vectors if next(z for z in v if z) == 1]
    h = [[0,0],[0,0]]
    k = [[0,0],[0,0]]
    for i, x in enumerate((e1,e2)):
        for y in projective:
            if dot(x,y,p) == 0:
                h[int(y[0] != 0)][i] += 1
    for i, x in enumerate((e2,e1)):
        for y in projective:
            if dot(x,y,p) == 0:
                k[int(y != e1)][i] += 1
    w = p**(d-2)
    t = (p**(d-1)-1)//(p-1)
    assert h == [[t,t-w],[0,w]]
    assert k == [[1,0],[t-1,t]]
    assert [row[0]-row[1] for row in h] == [w,-w]
    assert [row[0]-row[1] for row in k] == [1,-1]
    if p == 2:
        return d-2
    # H-orbit columns: singleton multiples of e1, then generic e2.
    # K-orbit columns: covector value x[0], with zero last.
    labels = list(range(1,p)) + [0]
    representatives_h = [(pow(c,-1,p),)+(0,)*(d-1) for c in labels[:-1]] + [e2]
    representatives_k = [(c,)+(0,)*(d-1) for c in labels[:-1]] + [e2]
    h = [[0]*p for _ in range(p)]
    k = [[0]*p for _ in range(p)]
    for j,x in enumerate(representatives_h):
        for y in vectors:
            if dot(x,y,p) == 1:
                h[labels.index(y[0])][j] += 1
    for j,x in enumerate(representatives_k):
        for y in vectors:
            if dot(x,y,p) == 1:
                label = pow(y[0],-1,p) if not any(y[1:]) else 0
                k[labels.index(label)][j] += 1
    squares = {i*i % p for i in range(1,p)}
    chi = [1 if c in squares else -1 for c in labels[:-1]] + [0]
    assert sum(chi) == 0
    assert [sum(a*b for a,b in zip(row,chi)) for row in h] == [p**(d-1)*z for z in chi]
    assert [sum(a*b for a,b in zip(row,chi)) for row in k] == chi
    return d-1


def distance(b,c,weights):
    return sum(w for x,y,w in zip(b,c,weights) if x != y)


def scalar(p,b,c,x,weights):
    return prod(p**w for bi,ci,xi,w in zip(b,c,x,weights) if bi != ci and xi == bi)


def check_code(p,m,code,weights):
    assert len(set(code)) == len(code)
    assert all(distance(b,c,weights) >= m for b,c in combinations(code,2))
    modulus=p**m
    for b in code:
        for x in code:
            relations=[scalar(p,b,c,x,weights) for c in code if c != b]
            assert gcd(modulus,*relations) == (modulus if x==b else 1)


def greedy(n,delta,s):
    code=[]
    for x in product((0,1), repeat=n):
        if all(sum(a!=b for a,b in zip(x,y)) >= delta for y in code):
            code.append(x)
            if len(code)==s:
                return code
    raise AssertionError('greedy code insufficient')


def simplex(k):
    cols=list(product((0,1),repeat=k))[1:]
    return [tuple(dot(x,y,2) for y in cols) for x in product((0,1),repeat=k)]


def main():
    checks=0
    for p,d in [(2,4),(3,4),(5,3),(7,3)]:
        e=orbit_columns(p,d)
        for k in range(1,5):
            code=simplex(k)
            weights=[e]*len(code[0])
            check_code(p,e*2**(k-1),code,weights)
            checks+=1
        for m,s in [(1,3),(2,5),(3,7)]:
            n=max(6*ceil(log2(s)),4*ceil(m/e))
            code=greedy(n,ceil(n/4),s)
            check_code(p,m,code,[e]*n)
            checks+=1
    # Exhaustive weighted triple patterns, beyond constant weights.
    for n in range(1,6):
        words=list(product((0,1),repeat=n))
        weights=list(range(1,n+1))
        for b,c,x in product(words,repeat=3):
            val=scalar(3,b,c,x,weights)
            assert val == 3**sum(w for bi,ci,xi,w in zip(b,c,x,weights) if bi!=ci and xi==bi)
            assert scalar(3,b,c,b,weights)==3**distance(b,c,weights)
            assert scalar(3,b,c,c,weights)==1
            checks+=1
    assert 2**14 < 3**9  # exact entropy-free greedy packing estimate
    print(f'PASS: {checks} exact code/triple checks; 4 literal orbit-column pairs')
    print('p=2,m=8,s=4: old', (2**10-1)**2, 'new', (2**6-1)**3)


if __name__ == '__main__':
    main()
