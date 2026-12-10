"""Finite obstruction for I_2 join B, three B components, an A-empty state.

No third party packages. All masks and game operations are exact.
Type t in {0,1,2,3} has bit j iff v -> A[j].
"""
from itertools import combinations, product, permutations
from collections import Counter


def vertices(roots, masks):
    # (component, type, is_anchor); -1 is the independent side A.
    return [(-1,0,False),(-1,0,False)] + [
        item for c in range(3) for item in
        [(c,roots[c],True)]+[(c,t,False) for t in range(4) if masks[c]>>t&1]
    ]


def elimination(roots,masks):
    vs=vertices(roots,masks); n=len(vs)
    def move(i,j):
        if i==j:return True
        ci,ti,ri=vs[i];cj,tj,rj=vs[j]
        if i<2:return j>=2 and not(tj>>i&1)
        if j<2:return bool(ti>>j&1)
        return ci==cj and not rj
    out=[tuple(j for j in range(n) if move(i,j)) for i in range(n)]
    def admissible(s):
        bs=[v for v in s if v>=2]
        if len(set(vs[v][0] for v in bs))!=len(bs):return False
        if len(bs)==3 and not all(vs[v][2] for v in bs):return False
        return set().union(*(set(out[v]) for v in s))==set(range(n))
    states=[s for s in combinations(range(n),3) if admissible(s)]
    state_set=set(states)
    moves={s:set(tuple(sorted(t)) for t in product(*(out[i] for i in s)))&state_set for s in states}
    # Independently cross-check all transitions by explicit bijections.
    for s in states:
        assert moves[s]=={t for t in states if any(all(move(i,j) for i,j in zip(s,p)) for p in permutations(t))}
    live=state_set.copy(); ranks={}; round_no=0
    while live:
        round_no+=1
        dead={}
        for s in live:
            covered=set().union(*(set(t) for t in moves[s]&live))
            missing=set(range(n))-set(s)-covered
            if missing:dead[s]=min(missing)
        if not dead:break
        for s,v in dead.items():ranks[s]=(round_no,v)
        live.difference_update(dead)
    # Every rank is a finite attacker certificate; verify directly.
    for s,(r,v) in ranks.items():
        assert v not in s
        assert all(t in ranks and ranks[t][0]<r for t in moves[s] if v in t)
    return len(states),len(ranks),max((r for r,v in ranks.values()),default=0),live


def all_cases():
    for a in range(3):
        for m in range(1,16):yield (a,1,2),(m,0,0)
    for m in range(1,16):
        for n in range(1,16):yield (1,1,2),(m,n,0)


if __name__=='__main__':
    rounds=Counter(); count=states=0; maxstates=0
    for roots,masks in all_cases():
        s,r,k,live=elimination(roots,masks)
        assert s==r and not live, (roots,masks,live)
        states+=s;maxstates=max(maxstates,s);rounds[k]+=1;count+=1
    assert count==270
    print(f'{count} cases; {states} initial states; largest case {maxstates} states; no survivors')
    print('elimination depth distribution:', sorted(rounds.items()))
