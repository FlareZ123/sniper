"""Exact trace, optimal slope budget, and small literal repair diagnostics.
No external packages. Analytic proof handles arbitrary m and old-old pairs.
"""

def field(m):
    q = 1 << m
    for f in range(q+1, 2*q, 2):
        x, e, seen = 1, [], set()
        while x and x not in seen:
            e.append(x); seen.add(x)
            x <<= 1
            if x & q: x ^= f
        if len(e) == q-1 and x == 1: break
    else: raise AssertionError('no primitive polynomial')
    log = {x:i for i,x in enumerate(e)}
    def mul(x,y):
        return e[(log[x]+log[y])%(q-1)] if x and y else 0
    sq = [mul(x,x) for x in range(q)]
    tr = []
    for x in range(q):
        z, a = x, 0
        for _ in range(m): a ^= z; z = sq[z]
        assert a in (0,1)
        tr.append(a)
    assert sum(tr) == q//2
    return q,e,log,mul,sq,tr


def parameters(m):
    q = 1 << m
    h0 = next(h for h in range(1,m+1) if h >= 2**(m-h+1)+4)
    h1 = next(h for h in range(1,m+1) if h >= 2**(m-h+1)+5)
    assert h1 in (h0,h0+1)
    if h0 == h1: return q,h0,h1,(q-1)//h1,0
    B = 2*h0-5
    t = min((q-1)//h0,(q-1+B)//h1)
    b = max(0,h1*t-(q-1))
    assert b <= min(B,t)
    return q,h0,h1,t,b


def check(m,literal):
    q,h0,h1,t,b = parameters(m)
    _,e,log,mul,sq,tr = field(m)
    groups, offset = [], 0
    for i in range(t):
        h = h0 if i<b else h1
        groups.append(e[offset:offset+h]); offset += h
    assert offset <= q-1
    repair = [set() for _ in groups]
    for i in range(t):
        for j in range(i+1,t):
            if j<b: # balanced tournament on the tight groups
                owner = i if 2*(j-i)<=b else j
            elif i<b: owner = j
            else: owner = i
            repair[owner].add(j if owner==i else i)
    assert sum(map(len,repair)) == t*(t-1)//2
    assert all(len(repair[i]) <= h0-3 for i in range(b))
    v = q*q+q+1
    marked = {x*q+sq[x] for x in range(q)} | {q*q,q*q+q}
    old_marked = marked | set(range(v,v+q+2))
    old_unmarked = set(range(v))-marked if literal else None
    old_count = v+q+2
    line_checks = 0
    for i,U in enumerate(groups):
        h = len(U)
        slopes = [e[-log[u]%(q-1)] for u in U]
        zs = [z for z in range(1,q) if all(not tr[mul(z,u)] for u in U)]
        assert len(zs)+1 == 2**(m-h)
        M = q*len(zs)+(q-1-h)
        g = h*q//2
        assert 2*(q+2)+M+len(repair[i]) <= g
        if literal:
            # Enumerate actual external lines and their affine points.
            lines, covered = [], set()
            for s,u in zip(slopes,U):
                for c in range(q):
                    if tr[mul(c,sq[u])]:
                        lines.append((s,c))
                        covered.update(x*q+(mul(s,x)^c) for x in range(q))
                        covered.add(q*q+s)
            assert len(lines)==g and len(set(lines))==g
            misses = old_unmarked-covered
            assert not (covered & marked) and len(misses)==M
            exact = {x*q+sq[x^z] for z in zs for x in range(q)}
            exact |= {q*q+s for s in range(1,q) if s not in slopes}
            assert misses==exact
            targets = old_marked | misses | {old_count+j for j in repair[i]}
            assert len(targets)==2*(q+2)+M+len(repair[i])<=len(lines)
            for (s,c),target in zip(lines, sorted(targets)):
                assert target != old_count+i
                if target < q*q:
                    x,y=divmod(target,q)
                    assert y != (mul(s,x)^c)
                elif target < v: assert target != q*q+s
            assert covered | (targets & set(range(old_count))) == set(range(old_count))
            line_checks += len(lines)*q
    print(f'm={m} q={q} h0={h0} h1={h1} t={t} tight={b} n={old_count+t} slopes={offset} literal_affine_incidences={line_checks}')

if __name__ == '__main__':
    for m in range(7,13): check(m,m<=8)
    for m in range(7,65):
        q,h0,h1,t,b=parameters(m)
        # the bound is exactly the maximum allowed by the two slope budgets
        assert h1*t-b <= q-1
        if h0==h1: assert h1*(t+1)>q-1
        else: assert h0*(t+1)>q-1 or h1*(t+1)>q-1+2*h0-5
    print('PASS: trace and repair checks m=7..12; exact budget arithmetic m=7..64')
