"""Exact projective-plane line-deletion construction; Python 3, stdlib only.
Examples: q=8,16 via irreducible binary polynomials, and odd primes.
Checks every vertex-pair and every distinct edge-pair, not sampling.
"""
from itertools import combinations
import sys
sys.setrecursionlimit(100000)


def matching(options):
    owner = {}
    def augment(i, seen):
        for s in options[i]:
            if s in seen:
                continue
            seen.add(s)
            if s not in owner or augment(owner[s], seen):
                owner[s] = i
                return True
        return False
    for i in range(len(options)):
        assert augment(i, set()), ('matching failure', i)
    answer = [None] * len(options)
    for s, i in owner.items():
        answer[i] = s
    return answer


def bose_blocks(n):
    N = n + ((3-n) % 6)
    s = N // 3
    half = pow(2, -1, s)
    T = [tuple(3*x+i for i in range(3)) for x in range(s)]
    T += [(3*x+i, 3*y+i, 3*((x+y)*half % s)+(i+1)%3)
          for i in range(3) for x,y in combinations(range(s),2)]
    # Verify the full STS, then truncate dummy vertices.
    pairs = [p for t in T for p in combinations(sorted(t),2)]
    assert len(pairs) == len(set(pairs)) == N*(N-1)//2
    B = [tuple(x for x in t if x<n) for t in T]
    return [b for b in B if len(b)>=2], (n-1+2*(N-n)+5)//6


def plane(q, poly=None):
    if poly is None:
        assert q > 2 and all(q%d for d in range(2, int(q**.5)+1))
        mul = lambda a,b: a*b % q
        add = lambda a,b: (a+b) % q
    else:
        assert q & (q-1) == 0
        def mul(a,b):
            z = 0
            while b:
                if b&1: z ^= a
                b >>= 1
                a <<= 1
                if a&q: a ^= poly
            return z
        add = lambda a,b: a^b
        assert all(len({mul(a,b) for b in range(q)})==q for a in range(1,q))
    v = q*q+q+1
    lines = [{x*q+add(mul(a,x),b) for x in range(q)} | {q*q+a}
             for a in range(q) for b in range(q)]
    lines += [{x*q+y for y in range(q)} | {v-1} for x in range(q)]
    lines += [set(range(q*q,v))]
    arc = {x*q+mul(x,x) for x in range(q)} | {v-1}
    if poly is not None: arc.add(q*q)
    assert len(lines)==v and all(len(l)==q+1 and len(l&arc)<=2 for l in lines)
    return lines, arc


def check(q, poly=None):
    lines, arc = plane(q, poly)
    v = len(lines)
    ext = [i for i,l in enumerate(lines) if not l&arc]
    deleted = ext[:1 if poly is not None else 2]
    ext = [i for i in ext if i not in deleted]
    incident = {x:[i for i in ext if x in lines[i]] for x in set().union(*(lines[i] for i in deleted))}
    extra = {i:[] for i in range(v) if i not in deleted}
    if poly is not None:
        L = sorted(lines[deleted[0]])
        for j,x in enumerate(L):
            out = [L[(j+t)%(q+1)] for t in range(1,q//2+1)]
            chunks = [out[z:z+2] for z in range(0,len(out),2)]
            assert len(incident[x])>=len(chunks)
            for i,chunk in zip(incident[x],chunks): extra[i] = chunk
    else:
        B,C = bose_blocks(q+1)
        assert C <= (q-5)//4
        requests = []
        for i in deleted:
            L = sorted(lines[i])
            anchors = matching([[(x,j) for x in b for j in range(C)] for b in B])
            for b,(x,_) in zip(B,anchors):
                requests.append((L[x], [L[y] for y in b if y!=x]))
        assigned = matching([incident[x] for x,_ in requests])
        for i,(_,pad) in zip(assigned,requests): extra[i] = pad
    copies = {x:v+j for j,x in enumerate(sorted(arc))}
    n = v+len(arc)
    k = q+3
    edges = []
    for i,pad in extra.items():
        l = lines[i]
        e = l | {copies[x] for x in l&arc} | set(pad)
        assert len(e)<=k and not set(pad)&l and len(pad)<=2
        for x in range(n):
            if len(e)==k: break
            e.add(x)
        assert len(e)==k
        edges.append(e)
    m = len(edges)
    assert n-m==k
    full = (1<<n)-1
    masks = [sum(1<<x for x in e) for e in edges]
    covered = [0]*n
    for e,mask in zip(edges,masks):
        for x in e: covered[x] |= mask
    assert all(c==full for c in covered)
    largest = max((a&b).bit_count() for a,b in combinations(masks,2))
    assert largest<=6 and largest<=k-2
    print(f'q={q} k={k} n={n} m={m} pair_checks={n*(n-1)//2} edge_pair_checks={m*(m-1)//2} max_overlap={largest} PASS', flush=True)


if __name__=='__main__':
    for q,p in [(8,0b1011),(16,0b10011),(41,None),(43,None),(47,None),(59,None)]:
        check(q,p)
