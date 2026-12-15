from itertools import product
from math import comb
from collections import Counter


def ud(code):
    """Finite Sardinas-Patterson reachability; the empty residual is ambiguity."""
    todo = {v[len(u):] for u in code for v in code if u != v and v.startswith(u)}
    seen = set()
    while todo:
        x = todo.pop()
        if not x:
            return False
        if x in seen:
            continue
        seen.add(x)
        for w in code:
            if x.startswith(w):
                todo.add(x[len(w):])
            if w.startswith(x):
                todo.add(w[len(x):])
    return True


def check(code):
    size = max(map(len, code), default=0)
    delta = [1] + [0]*size
    for w in code:
        a, b = w.count('a'), w.count('b')
        for j in range(b+1):
            delta[a+j] -= (-1)**j*comb(b,j)
    if not any(delta):
        return 'complete'
    e = next(i for i, d in enumerate(delta) if d)
    assert delta[e] > 0
    m = next((len(w) for w in code if set(w)=={'b'}), 0)
    a_marker = next((len(w) for w in code if set(w)=={'a'}), size+1)
    counts = Counter((w.count('a'),w.count('b')) for w in code)
    H, J = {}, {}
    H[-1] = J[-1] = J[-2] = 0
    for s in range(e+1):
        H[s] = H[s-1]+int(a_marker>s)-counts[s,1]
        J[s] = J[s-1]+H[s]-counts[s,2]
    if m in (1,2):
        assert all(H[s]==counts[s,2] and J[s]==0 for s in range(e))
    if m==3:
        assert all(J[s]==int(s==0) for s in range(e))
    free = ['']
    for k in range(1,e+1):
        free = [x+c for x in free for c in 'ab']
        for b in range(k+1):
            for _ in range(counts[k-b,b]):
                w = next(w for w in free if w.count('b')==b)
                free.remove(w)
    hist = Counter(w.count('b') for w in free)
    assert hist[0]==int(a_marker>e)
    assert hist[1]==H[e-1]
    assert hist[2]==J[e-2]
    assert not any(b>=3 for b in hist)
    if hist[0] and not hist[1] and hist[2]:
        assert m==3 and e==2 and H[1]==0 and hist[2]==1
        assert counts[2,1]==counts[2,2]==0 and a_marker>2
        assert set(free)=={'aa','bb'}
        assert counts[1,2]==1 and counts[0,3]==1
        return 'exception'
    if hist[0] and not hist[1]:
        assert free==['a'*e]
        n = [counts[e+1-b,b] for b in range(4)]
        assert sum(n[b]*3**b for b in range(4))<=4
        return 'sole-axis'
    return 'ordinary'


def main():
    words = [''.join(w) for k in range(1,4) for w in product('ab',repeat=k)]
    stats = Counter()
    for mask in range(1,1<<len(words)):
        code = [w for i,w in enumerate(words) if mask>>i&1]
        if ud(code):
            stats[check(code)] += 1
    assert check(['b','ab'])=='sole-axis'  # e=2, H_1=0, H_2=1
    assert check(['ab','ba','bbb','abb'])=='exception'
    tested = 0
    for U in range(25):
        for n in range(25):
            for r in range(U+2*n+1):
                if U==0 and r%2:
                    continue
                z=min(r,U)
                if (r-z)%2:
                    z-=1
                t=(r-z)//2
                assert 0<=z<=U and 0<=t<=n and z+2*t==r
                if r<4 and U>=1 and n>=2:
                    assert t<n
                tested += 1
    print('UD head classification:', dict(sorted(stats.items())))
    print('Mixed payments checked:', tested)
    print('Explicit indexing counterexample and exceptional head: PASS')

if __name__=='__main__':
    main()
