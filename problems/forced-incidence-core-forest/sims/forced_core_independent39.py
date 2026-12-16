#!/usr/bin/env python3
"""Independent finite regression for Agent 13's forced-core criterion.

Enumerates all left-row multisets for 1<=|L|<=3, 2<=|R|<=5,
with either all right capacities two or one designated capacity one.
"""
from itertools import combinations, combinations_with_replacement
from collections import Counter
from functools import reduce

def pairs(mask):
    v=[i for i in range(mask.bit_length()) if mask>>i&1]
    return [(1<<a)|(1<<b) for a,b in combinations(v,2)]

def feasible_selections(adj,caps):
    use=[0]*len(caps); out=[]; opts=[pairs(a) for a in adj]
    def rec(i,rows):
        if i==len(adj):
            out.append(tuple(rows)); return
        for m in opts[i]:
            a,b=[j for j in range(len(caps)) if m>>j&1]
            if use[a]<caps[a] and use[b]<caps[b]:
                use[a]+=1; use[b]+=1; rows.append(m)
                rec(i+1,rows)
                rows.pop(); use[a]-=1; use[b]-=1
    rec(0,[])
    return out

def has_cycle(forced,nr):
    nl=len(forced); adj=[set() for _ in range(nl+nr)]
    for i,m in enumerate(forced):
        for j in range(nr):
            if m>>j&1:
                adj[i].add(nl+j); adj[nl+j].add(i)
    seen=set()
    for v in range(len(adj)):
        if v in seen or not adj[v]: continue
        stack=[(v,-1)]; seen.add(v)
        while stack:
            x,parent=stack.pop()
            for y in adj[x]:
                if y==parent: continue
                if y in seen: return True
                seen.add(y); stack.append((y,x))
    return False

def degree_one_condition(adj,nr):
    for U in range(1<<nr):
        low=sum((a & ~U).bit_count()<=1 for a in adj)
        if low>U.bit_count(): return False
    return True

def run():
    counts=Counter(); bad=[]
    for nl in range(1,4):
      for nr in range(2,6):
        for adj in combinations_with_replacement(range(1<<nr),nl):
          for capone in range(-1,nr):
            caps=[1 if j==capone else 2 for j in range(nr)]
            counts["systems"]+=1
            sels=feasible_selections(adj,caps)
            if not sels: continue
            counts["feasible"]+=1
            forced=tuple(reduce(lambda a,b:a&b,(s[i] for s in sels)) for i in range(nl))
            cyc=has_cycle(forced,nr)
            prop=degree_one_condition(adj,nr)
            if cyc:
                counts["cyclic_forced"]+=1
                if prop: bad.append((nl,nr,adj,caps,forced))
                else: counts["cyclic_and_condition_fails"]+=1
            if prop:
                counts["degree_one_condition"]+=1
                if any(not has_cycle(s,nr) for s in sels):
                    counts["condition_with_acyclic_selection"]+=1
    if bad: raise SystemExit("FAIL: cyclic forced core satisfies degree-one condition: "+repr(bad[0]))
    expected={"systems":44862,"feasible":21176,"cyclic_forced":1077,
              "cyclic_and_condition_fails":1077,"degree_one_condition":14138,
              "condition_with_acyclic_selection":14138}
    got=dict(counts)
    if got!=expected: raise SystemExit(f"COUNT MISMATCH: {got} != {expected}")
    print("PASS",got)

if __name__=="__main__":
    run()
