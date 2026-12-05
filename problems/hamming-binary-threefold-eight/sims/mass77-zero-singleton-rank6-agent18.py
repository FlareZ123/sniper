"""Exact zero-singleton support-rank <=6 exclusion at mass77."""
from itertools import product, combinations, combinations_with_replacement
from collections import Counter, defaultdict

Y = list(product((1, -1), repeat=5))
B = [(1,) + y for y in Y]
EDGES = list(combinations(range(10), 2))
MASK = [sum(1 << j for j in e if j != 9) for e in EDGES]
TRIP = [sum(1 << j for j in e) for e in combinations(range(9), 3)]
CUT = [z for z in range(512) if z.bit_count() % 2 == 0]
IX = {x: i for i, x in enumerate(CUT)}
CH = [[(-1)**((z & m).bit_count() % 2) for m in MASK] for z in CUT]
SW = [sum((c == -1) << j for j, c in enumerate(ch)) for ch in CH]
NEI = [[IX[z ^ (511 ^ (1 << i))] for i in range(9)] for z in CUT]

def sg(v):
    return (0, 1, -1)[v % 3]

def dot(a, b):
    return sum(x*y for x, y in zip(a, b))

def res(w, m):
    return sum(v*(-1)**((z & m).bit_count() % 2) for z, v in w) % 3

def cost(x):
    return 2*x*x-x

def kmax(p):
    return 81-2*p-2-(6 if p % 2 == 0 else 0)

def generate():
    allwords = defaultdict(set)
    cases = []
    for h in range(6):
        for c in (0, 1):
            a = (c,) + (1,)*h + (0,)*(5-h)
            S = [(y, sg(dot(a, y))) for y in B if dot(a, y) % 3]
            p = len(S)
            if not 20 <= p <= 23:
                continue
            cases.append((h, c, p))
            forms = []
            for b in product((0, 1, -1), repeat=6):
                if next((x for x in b if x), 0) != 1:
                    continue
                if all(dot(b, y) % 3 for y, v in S):
                    forms.append(b)
            assert len(forms) == 7
            assert set(forms) == {a, *[tuple(int(i == j) for i in range(6)) for j in range(6)]}
            stat = Counter()
            seen = set()
            for bs in combinations_with_replacement(forms, 3):
                w = []
                for y, v in S:
                    l = [sg(dot(b, y)) for b in bs]
                    prodl = l[0]*l[1]*l[2]
                    zr = prodl
                    for yi in y[1:]:
                        zr *= yi
                    z = [zr*yi for yi in y[1:]] + [zr] + [zr*x for x in l]
                    mask = sum((x == -1) << i for i, x in enumerate(z))
                    assert mask.bit_count() % 2 == 0
                    w.append((mask, (v*prodl) % 3))
                assert len(set(z for z, v in w)) == p
                stat['forms'] += 1
                if any(res(w, m) for m in [0, *[1 << i for i in range(9)], *TRIP]):
                    continue
                stat['moments'] += 1
                ar = [res(w, m) for m in MASK]
                nz = sum((v != 0) << j for j, v in enumerate(ar))
                ng = sum((v == 2) << j for j, v in enumerate(ar))
                s = nz.bit_count()
                if 45-s > kmax(p):
                    continue
                for sign in (1, 2):
                    w1 = [(z, v*sign % 3) for z, v in w]
                    h1 = sum(v == 1 for z, v in w1)
                    h3 = (75-2*p+h1)//3
                    if (75-2*p+h1) % 3 or h3 < 0 or h1+h3 < 21:
                        continue
                    for shift, sw in zip(CUT, SW):
                        neg = (ng if sign == 1 else ng ^ nz) ^ (nz & sw)
                        if 45-s+3*neg.bit_count() > kmax(p):
                            continue
                        seen.add(tuple(sorted((z ^ shift, v) for z, v in w1)))
            allwords[p].update(seen)
            print('case', h, c, p, stat['forms'], stat['moments'], len(seen))
    assert set(cases) == {(3,1,20),(4,0,20),(4,1,22),(5,0,22),(5,1,21)}
    return allwords

def lift(p, words):
    stat = Counter()
    for w in sorted(words):
        a = [res(w, m) for m in MASK]
        u = [1 if x == 0 else 0 if x == 1 else -1 for x in a]
        k0 = sum(map(cost, u))
        U = sum(u)
        par = 0
        for (i,j), x in zip(EDGES,u):
            if x % 2:
                par ^= (1<<i)|(1<<j)
        r = [0]*256
        for z,v in w:
            r[IX[z]] = v
        rr = [sum(r[j] for j in n) for n in NEI]
        choices = []
        for j, ((i,k), x, aa) in enumerate(zip(EDGES,u,a)):
            alt = [(y,cost(y)-cost(x)) for y in range(-5,6)
                   if y != x and (1-y)%3 == aa and 0 < cost(y)-cost(x) <= kmax(p)-k0]
            if alt:
                choices.append((j,(1<<i)|(1<<k),alt))
        def dfs(j,K,par,U):
            stat['arrays'] += 1
            if K%4 == 1 and U%4 == 1 and U >= 5 and par in (0,1023):
                stat['spectral'] += 1
                nums = [33-sum((1-4*v)*cc for v,cc in zip(u,ch)) for ch in CH]
                if all(x >= 8 and x%16 == 8 for x in nums):
                    stat['tpositive'] += 1
                    b = [v//8-rn-2*ri for v,rn,ri in zip(nums,rr,r)]
                    assert all(x%3 == 0 for x in b)
                    if min(b) >= 0:
                        stat['bpositive'] += 1
                        print('SURVIVOR',p,w,u)
            for i in range(j,len(choices)):
                ei,bit,alt = choices[i]
                old = u[ei]
                for y,inc in alt:
                    if K+inc <= kmax(p):
                        u[ei] = y
                        dfs(i+1,K+inc,par^(bit if (y-old)&1 else 0),U+y-old)
                u[ei] = old
        dfs(0,k0,par,U)
    counts = tuple(stat[k] for k in ('arrays','spectral','tpositive','bpositive'))
    print('lift',p,len(words),*counts)
    assert (len(words),*counts) == {20:(40,40,40,40,0),21:(230,4451,160,0,0),22:(2,2,0,0,0)}[p]

if __name__ == '__main__':
    words = generate()
    for p in (20,21,22):
        lift(p,words[p])
    print('PASS: no rank <=6 zero-singleton mass77 word in p=20..23')
