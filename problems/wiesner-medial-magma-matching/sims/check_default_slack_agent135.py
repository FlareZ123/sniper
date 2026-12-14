from itertools import product, combinations

N = 11
slots = [(r, t, r-1 if r == t else r+t-5)
         for r in range(N) for t in range(r, N)]
base = {(r,t) for r,t,w in slots if w < 0}
zero = [(r,t) for r,t,w in slots if w == 0]
unit = [(r,t) for r,t,w in slots if abs(w) == 1]
assert len(zero) == 4
stats = {}
for p in range(7,12):
    for b in range(2,6):
        u = (b,) + (1,)*(p-1) + (0,)*(N-p)
        cases = [('zero',None,u)] + [(str(e),e,u) for e in unit]
        if b == 2:
            cases.append(('B-top',None,(1,b)+u[2:]))
        if p < N:
            cases.append(('B-tail',None,u[:p-1]+(0,1)+u[p+1:]))
        for key,flip,v in cases:
            for bits in product(range(2),repeat=4):
                E = base.symmetric_difference({flip} if flip is not None else set())
                E |= {e for e,a in zip(zero,bits) if a}
                d = tuple(sum(r in e for e in E) for r in range(N))
                H = tuple(x+y for x,y in zip(v,d))
                T = tuple(r*H[r]+sum(H[r+1:]) for r in range(N))
                if any(H[i]<H[i+1] for i in range(N-1)):
                    continue
                if any(d[i] and not v[i] for i in range(N)):
                    continue
                slack = tuple(T[r]-(p-1)-2*d[r] for r in range(N))
                R = [r for r in range(N) if v[r] == 1]
                if key == 'zero':
                    assert all(slack[r] >= int(d[r]>0) for r in R)
                for r,t in combinations(R,2):
                    if (r,t) not in E or min(d[r],d[t]) != 1:
                        continue
                    assert key != 'zero'
                    assert slack[r]+slack[t] >= 1
                    assert d[r]+d[t] <= 7
                    a = stats.setdefault(key,[999,0,set()])
                    a[0] = min(a[0],slack[r]+slack[t])
                    a[1] = max(a[1],d[r]+d[t])
                    a[2].add((r,t))
expected = {'(0, 4)': [2,6,{(1,4)}],
            '(1, 5)': [4,7,{(1,5)}],
            'B-top': [1,7,{(0,4),(0,5)}]}
assert stats == expected, stats
print("PASS: all zero/unit rank states; exact feasible pair classes",stats)
