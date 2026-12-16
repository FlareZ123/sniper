#!/usr/bin/env python3
"""Exact lucky-mask recognition, with XP complexity in defect n-k.

No dependency on the conjectured canonical overflow coloring.  Positions and
labels are zero based.  The search returns a literal Stirling witness or None.
The finite phase solver is deliberately elementary and uses arbitrary integers.
"""
from itertools import combinations, permutations, product


def parking(word):
    seen = set()
    mask = []
    for a in word:
        p = a
        while p in seen:
            p += 1
        seen.add(p)
        mask.append('L' if p == a else 'X')
    return ''.join(mask)


def stirling(word):
    n = len(word) // 2
    return (len(word) == 2*n and set(word) == set(range(n)) and
            all(word.count(a) == 2 and
                all(b > a for b in word[word.index(a)+1:word.index(a, word.index(a)+1)])
                for a in range(n)))


def noncrossing(xs):
    """All noncrossing perfect matchings of the given sorted positions."""
    if not xs:
        return ((),)
    out = []
    for j in range(1, len(xs), 2):
        for left in noncrossing(xs[1:j]):
            for right in noncrossing(xs[j+1:]):
                out.append(((xs[0], xs[j]),) + left + right)
    return tuple(out)


def a_matching(mask, omitted):
    """Unique stack matching of A endpoints, or failure if not Dyck."""
    stack, pairs = [], []
    for i, b in enumerate(mask):
        if i in omitted:
            continue
        if b == 'L':
            stack.append(i)
        elif not stack:
            return None
        else:
            pairs.append((stack.pop(), i))
    return tuple(sorted(pairs)) if not stack else None


def parents(pairs, n):
    owner = {x: j for j,p in enumerate(pairs) for x in p}
    stack, rel = [], []
    for i in range(2*n):
        j = owner[i]
        if i == pairs[j][0]:
            if stack:
                rel.append((stack[-1], j))
            stack.append(j)
        elif not stack or stack.pop() != j:
            return None
    return rel, owner


def least_phases(domains, edges):
    """Solve finite allowed domains and inequalities p_i <= p_j.

    Return the coordinatewise least solution; None iff no solution exists.
    No search or assumption that domains are contiguous.
    """
    if any(not x for x in domains):
        return None
    p = [min(x) for x in domains]
    while True:
        changed = False
        for i,j in edges:
            if p[i] > p[j]:
                vals = [q for q in domains[j] if q >= p[i]]
                if not vals:
                    return None
                p[j] = min(vals)
                changed = True
        if not changed:
            return p


def schedule(mask, aa, bb, rel, owner):
    """For a specified noncrossing A/B pair matching, find a label order."""
    k,d = len(aa),len(bb)
    n = k+d
    pairs = aa+bb
    xs = [i for i,b in enumerate(mask) if b == 'X']
    # Fix order of the B pairs; i-th B has index i (one based).
    for order in permutations(range(k,n)):
        time = {j:i+1 for i,j in enumerate(order)}
        allowed = [set(range(d+1)) for _ in aa]
        edges = []
        ok = True
        for p,q in rel:
            if p<k and q<k:
                edges.append((p,q))
            elif p<k:
                allowed[p] &= set(range(time[q]))
            elif q<k:
                allowed[q] &= set(range(time[p],d+1))
            elif time[p] >= time[q]:
                ok = False
                break
        if not ok or any(not a for a in allowed):
            continue
        # Each B consumes a distinct earlier X endpoint.  Its origin must
        # already have been introduced; B origins can be pruned now.
        targets = []
        for i,j in enumerate(order,1):
            targets.append([x for x in xs if x < pairs[j][0] and
                            (owner[x]<k or time[owner[x]]<i)])
        for pops in product(*targets):
            if len(set(pops)) != d:
                continue
            c = {x:i+1 for i,x in enumerate(pops)}
            dom = [set(a) for a in allowed]
            # At B_i, its chosen endpoint is present and all smaller
            # unconsumed endpoints have origins not yet introduced.
            valid = True
            for i,x in enumerate(pops,1):
                o = owner[x]
                if o<k:
                    dom[o] &= set(range(i))
                for y in xs:
                    if y>=x:
                        break
                    if c.get(y,d+1)<i:
                        continue
                    z = owner[y]
                    if z<k:
                        dom[z] &= set(range(i,d+1))
                    elif time[z]<i:
                        valid = False
                        break
                if not valid:
                    break
            if not valid or any(not a for a in dom):
                continue
            # Fix phases of A sources of popped endpoints; <= d variables.
            special = tuple(sorted({owner[x] for x in pops if owner[x]<k}))
            for values in product(*(sorted(dom[p]) for p in special)):
                fixed = dict(zip(special,values))
                dom2 = [set(a) for a in dom]
                es = list(edges)
                for p,t in fixed.items():
                    dom2[p] = {t}
                # At A_Q, every smaller X endpoint must not be pending.
                for q,(a,b) in enumerate(aa):
                    for x in xs:
                        if x>=a:
                            break
                        o = owner[x]
                        i = c.get(x,d+1)
                        if o>=k:
                            # B_o already inserted iff time[o] <= phase(q).
                            dom2[q].difference_update(range(time[o],i))
                        elif o in fixed:
                            # Same phase: Q precedes P because b_Q > b_P.
                            dom2[q].difference_update(range(fixed[o]+1,i))
                        else:
                            # Unconsumed A-origin; its phase >= Q's phase.
                            es.append((q,o))
                p = least_phases(dom2,es)
                if p is None:
                    continue
                label_order = []
                for t in range(d+1):
                    label_order.extend(sorted((j for j in range(k) if p[j]==t),
                                              key=lambda j:pairs[j][1],reverse=True))
                    if t<d:
                        label_order.append(order[t])
                word = [-1]*(2*n)
                for label,j in enumerate(label_order):
                    a,b = pairs[j]
                    word[a]=word[b]=label
                # Independent check of returned witness.  Not part of proof.
                assert stirling(word), (mask,word,'Stirling')
                assert parking(word)==mask, (mask,word,'parking')
                return tuple(word)
    return None


def recognize(mask):
    """Return a Stirling permutation with this exact mask, or None."""
    if any(c not in 'LX' for c in mask) or len(mask)%2:
        return None
    if not mask:
        return ()
    n,k=len(mask)//2,mask.count('L')
    d=n-k
    if d<0 or k==0 or mask[0]!='L' or mask[-1]!='X':
        return None
    xs=[i for i,c in enumerate(mask) if c=='X']
    for omitted in combinations(xs,2*d):
        aa=a_matching(mask,set(omitted))
        if aa is None:
            continue
        for bb in noncrossing(omitted):
            po=parents(aa+bb,n)
            if po is None:
                continue
            w=schedule(mask,aa,bb,*po)
            if w is not None:
                return w
    return None


def literal_masks(n):
    words=[()]
    for m in range(n):
        words=[w[:i]+(m,m)+w[i:] for w in words for i in range(len(w)+1)]
    return {parking(w) for w in words}


def all_masks(n,d):
    k=n-d
    if k==0:
        yield 'X'*(2*n)
        return
    for pos in combinations(range(1,2*n-1),k-1):
        S={0,*pos}
        yield ''.join('L' if i in S else 'X' for i in range(2*n))


def selftest(limit=5,maxdefect=3):
    import time
    for n in range(1,limit+1):
        truth=literal_masks(n)
        for d in range(min(n,maxdefect+1)):
            t=time.monotonic();ct=tot=0
            for mask in all_masks(n,d):
                got=recognize(mask) is not None
                assert got==(mask in truth),(n,d,mask,got)
                ct+=got;tot+=1
            print(f'n={n} d={d} checked={tot} admissible={ct} seconds={time.monotonic()-t:.3f}',flush=True)

if __name__=='__main__':
    import sys
    if len(sys.argv)>1 and sys.argv[1]=='test':
        selftest(int(sys.argv[2]) if len(sys.argv)>2 else 5,
                 int(sys.argv[3]) if len(sys.argv)>3 else 3)
    else:
        for mask in sys.argv[1:]:
            print(mask,recognize(mask))
