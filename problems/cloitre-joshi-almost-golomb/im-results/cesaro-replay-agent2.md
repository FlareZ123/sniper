# Agent 2: exact replay of all-order Cesàro and rational-extremum results

All local checks used Lean 4.36.0-rc2 (strict --error=hasSorry -DwarningAsError=true) and Python 3 standard library. The source files are gzip-compressed to permit exact byte transport through the connector. Their compressed Git blob hashes are:
- [GolombCore2.lean.gz](../sims/GolombCore2.lean.gz): 8cffc6cfc79e8c09994939a6181852062b811a3d; decompressed 8f8be2c1b5bfc2442f84bb5ed6316d8a08e1b237. Five named checks: windowDiff, centerWindow, inverseDenest (propext, Quot.sound); bellmanBound (propext, Classical.choice, Quot.sound); bellmanEquality (propext).
- [GolombFinite2.lean.gz](../sims/GolombFinite2.lean.gz): fa2ae7b6f18c0a0fc44b3bd2eccaddfb48133ec3; decompressed 7ec89fee1c0eab9f1ab9fb3301dcdf480b55aec9. All 134 reports pass; gInitial axiom-free, all others only propext. Exact finite run-endpoint data, 26 square-order inequalities, four small-square witnesses, smallM and constants. No native_decide, sorryAx or custom axioms.
- [almost_golomb_exact2.py.gz](../sims/almost_golomb_exact2.py.gz): 3328b8c4aa2226fc274e93a3886fde2a6fd240e5; decompressed c0bb6a7e899c686f2d735dbce1d6b6fc9a10705d.

From the dossier directory:
    gzip -dc sims/GolombCore2.lean.gz >/tmp/GolombCore2.lean
    lean --error=hasSorry -DwarningAsError=true /tmp/GolombCore2.lean
    gzip -dc sims/GolombFinite2.lean.gz >/tmp/GolombFinite2.lean
    lean --error=hasSorry -DwarningAsError=true /tmp/GolombFinite2.lean
    gzip -dc sims/almost_golomb_exact2.py.gz >/tmp/almost_golomb_exact2.py
    python3 /tmp/almost_golomb_exact2.py 2 31

The last command builds the exact reachable automaton from the proven local rule and compares its Moore-minimized form against 100000 direct first differences at each order (all pass in the local run; these comparisons are diagnostics, not the completeness proof). Exact rational maxima from the same implementation:
    cd /tmp
    python3 - <<'PY'
    from almost_golomb_exact2 import automaton,minimize,frequencies,maximize
    for r in range(2,26):
        T,O,_=automaton(r);T,O=minimize(T,O)
        v,stationary=frequencies(T,O)
        s,x,y,p,V,steps=maximize(T,v)
        print(r,len(T),s,x,y,steps)
    PY
The program checks the stationary probabilities and harmonic equations and all final Bellman inequalities and policy equalities exactly over Fraction. The proof of completeness is in the manuscript §§7–8; this script does not use a sampled finite prefix as its proof of global optimality.

## Independent A57 finite replay

Using the exact direct greedy implementation above (different from A57's run tables), the following checks independently reproduce all 24 small inequalities and 30 block inequalities in A57's proof:
    from almost_golomb_exact2 import greedy
    from itertools import accumulate
    G=[0,1,2,2];m=3
    while len(G)<=1023:
        G += [m]*G[m];m+=1
    U=list(accumulate(G))
    ns=[60,170,107,183,49,60,74,89,106,122,142,162,
        183,22,23,23,23,23,24,25,25,25,26,27]
    margins=[]
    for r,n in enumerate(ns,3):
        a=greedy(r,max(n,6));M=r if r<5 else G[r-1]
        S=sum(a[max(0,n-r+1):n+1])
        D=(r-1)*S-(r+1)*M
        assert D>0
        margins.append(D*D-r*n*n*(r-1)**2)
    assert min(margins)==64
    blocks=[(27,27),(28,28),(29,29),(30,30),(31,31),(32,32),
       (33,34),(35,36),(37,38),(39,40),(41,43),(44,46),
       (47,50),(51,55),(56,61),(62,68),(69,77),(78,88),
       (89,101),(102,118),(119,140),(141,168),(169,205),
       (206,254),(255,321),(322,413),(414,543),(544,730),
       (731,1005),(1006,1023)]
    l0=27;margins=[]
    for l,u in blocks:
        assert l==l0 and l<=u
        D=(l-1)*(2+U[l-1])-(l+1)*G[u-1]
        assert D>0
        margins.append(D*D-u**3*(l-1)**2)
        l0=u+1
    assert l0==1024 and min(margins)==49808
    assert 5**3*9**5>=6**3*8**5
    assert (1024-20)*32>27*1024

Exact PASS locally. A57's own Lean source was not replayed by A2; it was already replayed by A102. The separate A2 finite Lean proof is an alternative check. The original source and real analysis remain explicit mathematical dependencies, not kernel axioms hidden by an asserted end-to-end formalization.
