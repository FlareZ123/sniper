"""Independent DP membership + exact vector enumeration, no normal-form omega formula."""
from math import gcd

pairs = targets = ties = 0
for a in range(2, 13):
    for b in range(a+1, 25):
        if gcd(a, b) != 1:
            continue
        D = a*a*(1+(a-2)//(b-a))-a
        E = a*a*(1+(a-1)//(b-a))
        stop = max(D, E)+2*a*b
        # All allowable excesses are at most F+b, with F=ab-a-b.
        cap = stop+a*b
        member = bytearray(cap+1)
        member[0] = 1
        for x in range(cap+1):
            if member[x]:
                if x+a <= cap: member[x+a] = 1
                if x+b <= cap: member[x+b] = 1
        def mem(x): return x >= 0 and bool(member[x])
        allowed = [(y, not mem(y-a), not mem(y-b))
                   for y in range(a*b+1) if mem(y) and (not mem(y-a) or not mem(y-b))]
        # Compute actual maxima for each target without using the candidate formula.
        values, pure_b = {}, {}
        for x in range(1, stop+1):
            if not mem(x): continue
            best, vecs = -1, []
            for y, ca, cb in allowed:
                for t in range((x+y)//b+1):
                    if t and not cb: continue
                    w = x+y-t*b
                    if w % a: continue
                    p = w//a
                    if p and not ca: continue
                    if p+t > best: best, vecs = p+t, [(p,t)]
                    elif p+t == best: vecs.append((p,t))
            assert best >= 0
            values[x] = best
            pure_b[x] = any(p == 0 for p,t in vecs)
            assert all(p == 0 or t == 0 for p,t in vecs), (a,b,x,vecs)
            ties += len(vecs) > 1
        # Recover eventual continuation from the last observed value per residue,
        # instead of using either pure-bullet formula.
        ref = {r: max(x for x in values if x % a == r) for r in range(a)}
        disagreements = [x for x,w in values.items() if w != values[ref[x%a]]-(ref[x%a]-x)//a]
        assert max(disagreements) == D, (a,b,D,max(disagreements))
        assert max(x for x,p in pure_b.items() if p) == E, (a,b,E)
        pairs += 1
        targets += len(values)
print(f'PASS {pairs} coprime pairs, {targets} positive targets, {ties} tied maximum sets')
