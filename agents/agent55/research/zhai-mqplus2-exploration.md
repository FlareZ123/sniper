# Finite exploration beyond the m<=q+1 orbit theorem

**Status:** exploratory exact finite evidence plus a proved mean-bound extension; no theorem or global ratio bound for m=q+2 claimed.

## Exact boundary structure

At m=q+2, the first extra-cycle word in component n=0 has q+1=m-1 anchors, so exactly one residue of the m-grid is missing. Every k>=2 extra-cycle word covers the full grid, and every k>=1 word in components n>=1 covers the full grid. Thus only one component/cycle layer differs from the m<=q+1 reduction.

Let
```
f(s) = min_{k>=0} (k h + {s-k phi})
b1(s) = h + f(s-phi)
b2(s) = 2h + f(s-2phi)
c(s) = b1(s)-f(s) >= 0.
```
Then `b2(s)-b1(s)=c(s-phi)). In the hypothetical full-grid comparator, the n=0 cost at the one missing cell is `min(ell+s,b1(s))); in the actual graph it is `min(ell+s,b1(s)+1,b2(s))). Since `b2>=b1`, the increase is at most `min(1,b2-b1)`. Its integral is exactly
```
integral min(1,b2(s)-b1(s)) ds
  = integral min(1,c(s)) ds
  = F_1.
```
The q-layer full-grid comparator loses exactly one first-arrival pair at j=1: `Q_1` is replaced by `Q_1-1`, because `sum_{ell=0}^{m-1} min(q,ell)=Q_1-1`. For j>=2 there is no truncation, since `H_j-1<=m-j<=q`. Thus its mean loses `F_1/(qm)`, while the missing-cell correction adds at most `F_1/(qm)`. **Consequently the same all-extra-cycle mean upper bound `mu <= integral(f)+(q-1)a/2+C/(qm)` survives at m=q+2 for every real phase.** This is a proved reduction, not a finite-grid observation.

The diameter is the remaining obstruction. For j>=2 the old lower bounds `D >= (H_j-2)a+K_j` survive, but for j=1 only `D >= (q-1)a+K_1` is immediate, one a weaker than the m<=q+1 bound. The direct cubic estimate therefore acquires an extra `a Delta_1` term. The next proof obligation is to sharpen the diameter at the missing cell or to control that first split term without losing the target margin.

## Exact rational grid evidence

The reproducible exact-integer Dijkstra grid probe is [probe_zhai_mqplus2.py](probe_zhai_mqplus2.py). For a grid of spacing 1/L, the continuous remainder is exact: Haar mean adds 1/(2L), and the supremum adds 1/L to the maximum grid distance. Every listed case scans all primitive p mod m, all positive costs a=j/L below m/q (the subcritical range), and all common phases phi=i/L with i congruent to 0 mod q, so u=phi/q is on the same grid. The script also checks the pointwise shift identity `b2-b1=c(s-phi)`, the exact integrated missing-cell mean correction, and the missing-cell diameter lower bound `D>=h+K_1-min(a,delta)`; all passed at the **52,726** parameter points in the table.

| q,m | L | Cases | Maximum mu/D | Maximizer (p,a,phi) | R_q - max |
|---|---:|---:|---:|---|---:|
| 2,4 | 120 | 28,680 | 115/192 | (1, 1/4, 3/4) | 5/192 |
| 3,5 | 60 | 7,920 | 5/8 | (2, 1, 0) | 5/216 |
| 4,6 | 60 | 2,670 | 955/1674 | (1, 7/60, 11/15) | 2297/26784 |
| 5,7 | 60 | 5,976 | 257/420 | (2, 1, 0) | 101/2100 |
| 6,8 | 60 | 3,160 | 7657/12600 | (5, 13/20, 3/10) | 1027/18900 |
| 7,9 | 63 | 4,320 | 29/48 | (2, 1, 0) | 139/2352 |

For q=2,m=4 at the grid maximizer, mu=115/128 and D=3/2. For q=3,m=5 the maximizing mu,D are 5/2,4; for q=4,m=6 they are 191/216,31/20; for q=5,m=7 they are 257/70,6; for q=6,m=8 they are 7657/2400,21/4; for q=7,m=9 they are 29/6,8. All maxima are below R_q. The q=2,m=4 grid maximizer is in the phi>h branch, so the remaining diameter analysis must handle that regime as well.

These are finite rational grids, not evidence that the full m=q+2 theorem is true. The most promising next step is to isolate the missing-residue diameter contribution, starting with q=2,m=4 near (a,phi)=(1/4,3/4), and compare it with the first inverse-orbit split Delta_1=p(m-p).
