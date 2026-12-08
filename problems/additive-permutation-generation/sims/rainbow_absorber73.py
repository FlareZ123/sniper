"""Finite diagnostics for the separated-terminal cographic estimates.

The large fixed-graph existence and probabilistic rainbow matching are proved
analytically, not inferred from these sampled tests. Python 3 standard library.
"""
from random import Random
from collections import Counter
from itertools import combinations


def components(n, edges, deleted=frozenset(), vertices=None):
    alive = set(range(n)) if vertices is None else set(vertices)
    adj = {v: [] for v in alive}
    for i, (a, b) in enumerate(edges):
        if i not in deleted and a in alive and b in alive:
            adj[a].append(b)
            adj[b].append(a)
    ans = []
    while alive:
        todo = [alive.pop()]
        cc = set(todo)
        for v in todo:
            for w in adj[v]:
                if w in alive:
                    alive.remove(w)
                    cc.add(w)
                    todo.append(w)
        ans.append(cc)
    return ans


def core(L, rng):
    """Color-respecting two-ring core with 9 specially color-shifted rungs."""
    special_top = []
    special_bottom = []
    remain_top = []
    remain_bottom = []
    for c in range(3):
        a = list(range(c, L, 3))
        b = list(range(c, L, 3))
        rng.shuffle(a); rng.shuffle(b)
        special_top.append(a[:3]); special_bottom.append(b[:3])
        remain_top.append(a[3:]); remain_bottom.append(b[3:])
    edges = [(p*L+i, p*L+(i+1)%L) for p in range(2) for i in range(L)]
    colors = [3-i%3-((i+1)%L)%3 for p in range(2) for i in range(L)]
    # Each ring uses the third color between consecutive rung colors.
    special = []
    for c in range(3):
        for a,b in zip(remain_top[c],remain_bottom[c]):
            edges.append((a,L+b)); colors.append(c)
        for a,b in zip(special_top[c],special_bottom[(c+1)%3]):
            special.append(len(edges))
            edges.append((a,L+b)); colors.append(-1)
    expanded = []
    expanded_colors = []
    terminal_colors = []
    for i,(a,b) in enumerate(edges):
        if i not in special:
            expanded.append((a,b)); expanded_colors.append(colors[i])
        else:
            T = 2*L+special.index(i)
            expanded.extend([(a,T),(b,T)])
            expanded_colors.extend([a%3,b%3])
            terminal_colors.append(3-a%3-b%3)
    vc = [Counter() for _ in range(2*L+9)]
    for (a,b),c in zip(expanded,expanded_colors):
        vc[a][c] += 1; vc[b][c] += 1
    for i,c in enumerate(terminal_colors):
        vc[2*L+i][c] += 1
    assert all(v==Counter({0:1,1:1,2:1}) for v in vc)
    assert Counter(expanded_colors)==Counter({0:L+3,1:L+3,2:L+3})
    return edges,set(special),expanded,terminal_colors


def check_overlap(L, edges, special, J):
    cs = components(2*L,edges,J)
    rho = len(J)-len(cs)+1
    assert rho >= 1 if J else rho==0
    d = len(special&J)
    j = len(J)+d  # largest possible number of selected arcs
    if len(cs)==1:
        assert j<=2*rho
        return False
    assert 3*len(cs)<=2*len(J)
    assert j<=3*rho+6
    giant = max(cs,key=len)
    H = set(range(2*L))-giant
    clusters = components(2*L,edges,vertices=H)
    # Check the precise geometric hypothesis used in the small-rank proof.
    if any(sum(a in C or b in C for i,(a,b) in enumerate(edges) if i in special)>1 for C in clusters):
        return False
    boundary = sum(sum((a in C) != (b in C) for a,b in edges) for C in cs if C is not giant)
    assert boundary >= 3*(len(cs)-1)
    assert boundary+d <= 2*len(J)
    assert j <= 3*rho
    return True


def check_cut(L, edges, special, expanded, W):
    n = 2*L
    H = W&set(range(n))
    cs = components(n,edges,vertices=H)
    if any(sum(a in C or b in C for i,(a,b) in enumerate(edges) if i in special)>1 for C in cs):
        return False
    cuts = sum((a in W)!=(b in W) for a,b in expanded)
    k = len(W)-len(H)
    assert cuts >= 2*k
    if 1<=k<=8:
        assert cuts >= min(k,9-k)+1
    return True


def main():
    rng = Random(7306623)
    ranks=0; compensated=0; cuts=0
    for L in (9,12,15,24,48,96):
        for trial in range(5):
            edges,special,expanded,terminal_colors=core(L,rng)
            # Enumerate every 1-, 2- and 3-edge deletion in the smallest cores.
            if L<=12 and trial==0:
                for size in (1,2,3):
                    for J in combinations(range(len(edges)),size):
                        compensated += check_overlap(L,edges,special,set(J))
                        ranks+=1
            for _ in range(3000):
                size=rng.randrange(1,len(edges)+1)
                J=set(rng.sample(range(len(edges)),size))
                compensated += check_overlap(L,edges,special,J)
                ranks+=1
                size=rng.randrange(min(10,2*L)+1)
                H=set(rng.sample(range(2*L),size))
                W=H|{2*L+i for i in range(9) if rng.randrange(2)}
                cuts += check_cut(L,edges,special,expanded,W)
    print('colored cores',30)
    print('cographic overlap rank inequalities',ranks)
    print('nontrivial compensated small-complement instances',compensated)
    print('conditional terminal cut inequalities',cuts)
    print('PASS')

if __name__=='__main__':
    main()
