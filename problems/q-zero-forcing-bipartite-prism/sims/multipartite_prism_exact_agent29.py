"""Independent exact minimax diagnostic for multipartite K2 prisms.

q=0: a single force in one white component suffices to realize each
permitted free recoloring, including any repeated forcing sequence.
q=1: all ordinary forces and all progressive endpoints of each possible
nonempty response to every pair of offered components are enumerated.
Larger offers cannot improve on their best constituent pair.  No greedy
closure or monotonicity of the q=1 game is assumed.
"""
from functools import lru_cache
from itertools import combinations_with_replacement


def solve(sizes, q):
    n = sum(sizes)
    parts = []
    offsets = []
    for p, m in enumerate(sizes):
        offsets.append(len(parts))
        parts.extend([p] * m)
    adj = []
    for i in range(n):
        for l in range(2):
            adj.append((1 << (2*i+1-l)) | sum(1 << (2*j+l) for j in range(n) if parts[i] != parts[j]))
    allv = (1 << (2*n))-1

    def canon(s):
        def sort(x):
            return tuple(sorted(x, key=lambda a: (sum(a), a)))
        return min(sort(s), sort(tuple((a,c,b,d) for a,b,c,d in s)))

    def state(b):
        s = [[0]*4 for _ in sizes]
        for i,p in enumerate(parts):
            s[p][(b >> (2*i)) & 3] += 1
        return canon(tuple(tuple(x) for x in s))

    def board(s):
        b = 0
        for i,x in zip(offsets,s):
            for m,c in enumerate(x):
                for _ in range(c):
                    b |= m << (2*i)
                    i += 1
        return b

    def components(w):
        ans = []
        while w:
            a = w & -w
            frontier = a
            while frontier:
                x = frontier & -frontier
                frontier -= x
                f = adj[x.bit_length()-1] & w & ~a
                a |= f
                frontier |= f
            ans.append(a)
            w ^= a
        return ans

    def targets(b,w):
        t = 0
        x = b
        while x:
            y = x & -x
            x -= y
            z = adj[y.bit_length()-1] & w & ~b
            if z and not z & (z-1):
                t |= z
        return t

    def bits(t):
        while t:
            x = t & -t
            t -= x
            yield x

    def endpoints(b,w):
        seen = {b}
        todo = [b]
        while todo:
            a = todo.pop()
            for x in bits(targets(a,w)):
                z = a | x
                if z not in seen:
                    seen.add(z)
                    todo.append(z)
        seen.remove(b)
        return {state(a) for a in seen}

    @lru_cache(None)
    def val(s):
        b = board(s)
        w = allv ^ b
        if not w:
            return 0
        cs = components(w)
        t = targets(b,w)
        if q == 0:
            for c in cs:
                t |= targets(b,c)
        ans = 2*n
        for x in bits(t):
            ans = min(ans,val(state(b|x)))
        if ans == 0:
            return 0
        if q == 1:
            single = [endpoints(b,c) for c in cs]
            for j,c in enumerate(cs):
                if not single[j]:
                    continue
                for i,d in enumerate(cs[:j]):
                    if not single[i]:
                        continue
                    union = endpoints(b,c|d)
                    if union:
                        ans = min(ans,max(min(val(a) for a in z) for z in (single[i],single[j],union)))
        if ans == 0:
            return 0
        for i,x in enumerate(s):
            for m,c in enumerate(x):
                if c:
                    for l in range(2):
                        if not m & (1 << l):
                            z = list(s)
                            y = list(x)
                            y[m] -= 1
                            y[m | (1 << l)] += 1
                            z[i] = tuple(y)
                            ans = min(ans,1+val(canon(z)))
        return ans

    z = val(canon(tuple((m,0,0,0) for m in sizes)))
    return z,val.cache_info().currsize


def main():
    for q,cap,total in [(0,5,13),(1,3,8)]:
        instances = states = 0
        for k in range(2,5):
            for sizes in combinations_with_replacement(range(1,cap+1),k):
                n = sum(sizes)
                if n > total:
                    continue
                actual,c = solve(sizes,q)
                predicted = min(n,2*(n-max(sizes))) if q == 0 else n-int(k==2 and max(sizes)==n-1 and n>=3)
                assert actual == predicted, (q,sizes,actual,predicted)
                instances += 1
                states += c
        print(f"PASS q={q} instances={instances} memo_states={states}",flush=True)


if __name__ == '__main__':
    main()
