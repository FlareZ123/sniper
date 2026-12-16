#!/usr/bin/env python3
"""Exact bounded-defect lucky-mask recognition, with literal diagnostics.

This implements the finite-control pushdown parser in the accompanying note.
The separate fixed-defect tree-automaton counting theorem is proved in the note;
this executable does not compile its MSO formula to a tree automaton.
"""
from functools import lru_cache
from itertools import product
import argparse
import random


def physical(word):
    occupied = set()
    slots = []
    for a in word:
        b = a
        while b in occupied:
            b += 1
        occupied.add(b)
        slots.append(b)
    return ''.join('L' if a == b else 'X' for a, b in zip(word, slots)), slots


def parse_mask(mask):
    """Return an actual Stirling permutation with this mask, or None.

    Pair ranks: A phase p has rank 2*p+1; B index i has rank 2*i.
    Finite state: seen target bits, opened B bits, blocked A-phase bits.
    Target value d+1 means never used as a B target.
    """
    N = len(mask)
    if N == 0:
        return ()
    if N % 2 or set(mask) - {'L', 'X'}:
        return None
    n = N // 2
    k = mask.count('L')
    d = n-k
    if not (1 <= k <= n and mask[0] == 'L' and mask[-1] == 'X'):
        return None
    pref = [0]
    h = 2*d
    for a in mask:
        pref.append(pref[-1] + (a == 'L'))
        h += 1 if a == 'L' else -1
        if h < 0:
            return None
    full = (1 << d)-1
    bit = lambda i: 1 << (i-1)

    @lru_cache(None)
    def xstep(state, rank):
        seen, opened, bad = state
        out = []
        for c in range(1, d+2):
            # A finite target must be introduced before its consumer and unique.
            if c <= d and (rank >= 2*c or seen & bit(c)):
                continue
            # The first eligible, not-yet-consumed X at B_i must be its target.
            if any(rank < 2*i and c >= i and not (seen & bit(i)) and c != i
                   for i in range(1, d+1)):
                continue
            seen2 = seen | (bit(c) if c <= d else 0)
            bad2 = bad
            for p in range(1, d+1):
                if rank < 2*p+1 and c > p:
                    bad2 |= bit(p)
            out.append((c, (seen2, opened, bad2)))
        return tuple(out)

    @lru_cache(None)
    def starts(ch, parent, state):
        seen, opened, bad = state
        if ch == 'L':
            return tuple((2*p+1, 0, state) for p in range(d+1)
                         if 2*p+1 >= parent and (p == 0 or not bad & bit(p)))
        out = []
        for i in range(1, d+1):
            b = bit(i)
            if 2*i < parent or not seen & b or opened & b:
                continue
            for c, st in xstep((seen, opened | b, bad), 2*i):
                out.append((2*i, c, st))
        return tuple(out)

    @lru_cache(None)
    def forest(l, r, parent, state):
        # Every complete forest interval has exactly (length/2 - #L) B pairs.
        if l == r:
            return {state: None}
        need = (r-l)//2 - (pref[r]-pref[l])
        if (r-l) % 2 or need < 0 or need > d-state[1].bit_count():
            return {}
        ans = {}
        for rank, c0, st1 in starts(mask[l], parent, state):
            for j in range(l+1, r, 2):
                if mask[j] != 'X':
                    continue
                for st2, inside in forest(l+1, j, rank, st1).items():
                    for c1, st3 in xstep(st2, rank):
                        for end, after in forest(j+1, r, parent, st3).items():
                            if end not in ans:
                                ans[end] = ((l,j,rank,c0,c1), inside, after)
        return ans

    for (seen, opened, _), pairs in forest(0,N,0,(0,0,0)).items():
        if seen != full or opened != full:
            continue
        # Earlier rank = earlier preference label; within an A phase, the
        # rightmost closing endpoint is introduced first.
        descriptors = []
        todo = [pairs]
        while todo:
            tree = todo.pop()
            if tree is not None:
                pair, inside, after = tree
                descriptors.append(pair)
                todo.extend((inside,after))
        word = [0]*N
        for label,(l,r,rank,c0,c1) in enumerate(sorted(descriptors,key=lambda a:(a[2],-a[1])),1):
            word[l] = word[r] = label
        assert all(word)
        result = tuple(word)
        assert physical(result)[0] == mask, (mask,result,pairs)
        check_stirling(result)
        check_ancestor(result, mask)
        return result
    return None


def check_stirling(word):
    n = len(word)//2
    for a in range(1,n+1):
        p = [i for i,b in enumerate(word) if a == b]
        assert len(p) == 2 and all(b>a for b in word[p[0]+1:p[1]])


def check_ancestor(word, mask):
    """Check the exact 2B / (2B-1) bounded-ancestor formula on a witness.

    Canonical nodes are their padded open positions; virtual opens are negative.
    This checks the geometric lemma, not an automaton compilation.
    """
    n = len(word)//2
    d = n-mask.count('L')
    # Build unique padded Dyck forest.
    stack = []
    parent = {}
    node = {}
    end = {}
    for i in range(-2*d,len(mask)):
        a = 'L' if i < 0 else mask[i]
        if a == 'L':
            parent[i] = stack[-1] if stack else None
            node[i] = i
            stack.append(i)
        else:
            assert stack
            x = stack.pop()
            node[i] = x
            end[x] = i
    assert not stack
    actual = {}
    for i,a in enumerate(word):
        actual.setdefault(a,[]).append(i)
    flips = {l for l,r in actual.values() if mask[l] == 'X'}
    assert len(flips) == d
    for l,r in actual.values():
        B = sum(l <= f <= r for f in flips)
        dist = 2*B - (l in flips)
        assert 0 <= dist <= 2*d
        u = node[l]
        for _ in range(dist):
            u = parent[u]
            assert u is not None, (word,mask,l,r,dist)
        assert end[u] == r, (word,mask,l,r,B,dist,end[u])
    return len(actual)


def exhaustive(N):
    words = [()]
    total_masks = total_pairs = total_words = 0
    for n in range(1,N+1):
        words = [w[:i]+(n,n)+w[i:] for w in words for i in range(len(w)+1)]
        masks = set()
        for w in words:
            mask,_ = physical(w)
            masks.add(mask)
            total_pairs += check_ancestor(w,mask)
        got = set()
        for a in product('LX', repeat=2*n):
            m = ''.join(a)
            w = parse_mask(m)
            if w is not None:
                got.add(m)
            assert (w is not None) == (m in masks), (n,m,w)
            total_masks += 1
        assert got == masks
        total_words += len(words)
        by_defect = [sum(n-m.count('L') == d for m in got) for d in range(n)]
        print('order',n,'words',len(words),'masks',len(got),'by defect',by_defect,flush=True)
    print('PASS literal words',total_words,'ancestor pairs',total_pairs,'all input masks',total_masks,flush=True)


def randomized(seed, samples, max_n):
    rng = random.Random(seed)
    pairs = 0
    for _ in range(samples):
        n = rng.randint(1,max_n)
        w = ()
        for i in range(1,n+1):
            j = rng.randrange(len(w)+1)
            w = w[:j]+(i,i)+w[j:]
        m,_ = physical(w)
        pairs += check_ancestor(w,m)
    print('PASS seeded ancestor witnesses',samples,'max order',max_n,'pairs',pairs,'seed',seed,flush=True)

if __name__ == '__main__':
    ap=argparse.ArgumentParser()
    ap.add_argument('--exhaustive',type=int,default=6)
    ap.add_argument('--samples',type=int,default=2000)
    ap.add_argument('--max-n',type=int,default=150)
    ap.add_argument('--seed',type=int,default=137)
    ap.add_argument('--mask')
    a=ap.parse_args()
    if a.mask is not None:
        print(parse_mask(a.mask))
    else:
        exhaustive(a.exhaustive)
        randomized(a.seed,a.samples,a.max_n)
