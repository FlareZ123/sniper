#!/usr/bin/env python3
"""Exact local minimax and finite relation closure for all cubic subdivisions.
No external dependencies. A phase must maintain properness at every prefix.
"""
from functools import lru_cache
from itertools import product, combinations_with_replacement

K = 3
TYPES = tuple(product(range(K+1), repeat=2))
N = len(TYPES)
FULL = (1 << N) - 1

def require(condition, label):
    if not condition:
        raise AssertionError(label)

def output_type(s, a):
    f = a-s
    return N//(K+1)*s + (f if 1 <= f <= K else 0)

@lru_cache(None)
def phase(types, targets, goal):
    """Can force the tuple of output types into the bitset goal?"""
    @lru_cache(None)
    def visit(a, finished):
        if -1 not in finished:
            index = 0
            for i in targets:
                index = N*index + output_type(finished[i], a)
            return bool(goal >> index & 1)
        for i, t in enumerate(types):
            if finished[i] >= 0:
                continue
            s, f = TYPES[t]
            for b in range(1, K+1):
                # Ban protects previous hub; others protect present hub.
                if b == f or s+b == a or a+b == s or a+b in finished:
                    continue
                inward = finished[:i] + (s,) + finished[i+1:]
                outward = finished[:i] + (s+b,) + finished[i+1:]
                if visit(a+b, inward) and visit(a, outward):
                    return True
        return False
    return visit(0, (-1,)*len(types))

def local(types):
    return phase(tuple(sorted(types)), (), 1)

@lru_cache(None)
def predecessor(e, allowed):
    # The third edge is fresh, and its resulting type is transmitted.
    return sum(1 << t for t in range(N)
               if phase((e,t,0), (2,), allowed))

def prepend(e, relation):
    return tuple(predecessor(e, allowed) for allowed in relation)

def first_goal(relation):
    # Relation indexed by right type; bit positions are left types.
    return sum(1 << (N*l+r) for r, allowed in enumerate(relation)
               for l in range(N) if allowed >> l & 1)

def main():
    short = 0
    for n in range(3):
        for types in combinations_with_replacement(range(N), n):
            require(local(types), ('short',types))
            short += 1
    fresh = 0
    for t,u in combinations_with_replacement(range(N),2):
        require(local((0,t,u)), ('fresh',t,u))
        fresh += 1
    # Terminal hub: one external, two earlier cycle edges.
    initial = [tuple(sum(1 << l for l in range(N) if local((e,l,r)))
                     for r in range(N)) for e in range(N)]
    # Close under prepending an arbitrary external type. A finite invariant
    # for path words of every positive length, not a length-limited test.
    seen = set(initial)
    front = seen.copy()
    layers = []
    transitions = 0
    starts = 0
    while front:
        layers.append(len(front))
        new = set()
        for relation in front:
            goal = first_goal(relation)
            for e in range(N):
                require(phase((e,0,0), (1,2), goal), ('start',e,relation))
                starts += 1
                nxt = prepend(e, relation)
                transitions += 1
                if nxt not in seen:
                    new.add(nxt)
        seen.update(new)
        front = new
        # An erroneous nonterminating computation cannot be reported PASS.
        require(len(seen) <= 1000, 'unexpected relation explosion')
    require(layers == [12,31,17,2], ('closure layers', layers))
    # Three parallel edges: both hubs are the whole component.
    final_goal = sum(1 << (N*N*a+N*b+c) for a,b,c in product(range(N),repeat=3)
                     if local((a,b,c)))
    require(phase((0,0,0),(0,1,2),final_goal), 'three parallel edges')
    # As a cross-check, count all losing unordered three-type profiles.
    losses = [types for types in combinations_with_replacement(range(N),3)
              if not local(types)]
    require(len(losses)==19, ('loss count',len(losses)))
    print('PASS short profiles:',short,'fresh triples:',fresh)
    print('PASS closure layers:',layers,'relations:',len(seen),
          'transitions:',transitions,'start tests:',starts)
    print('PASS three parallel edges; losing triples:',len(losses))
    print('local phase queries:',phase.cache_info().currsize,
          'predecessor queries:',predecessor.cache_info().currsize)
    return seen, initial

if __name__ == '__main__':
    main()
