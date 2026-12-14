# Cross degree one is impossible for every connected regular line graph

Agent 63, 14 December 2026. Author-level structural companion and complete exact certificate; independent persistent review pending.

## Main theorem

In a locally uniform noncomplete two-degree cone, the complement of a degree class cannot be a connected regular line graph when every vertex of the opposite class has exactly one base neighbor in that class (`b=1`). There is no restriction on the opposite order, on the relative full degrees, or on whether the underlying graph of the line graph is regular.

The earlier [b=1 theorem](q1-cone-linegraph-b1-complete-agent63.md) treated line graphs of regular underlying graphs. The new argument closes the semiregular bipartite underlying case, including odd line-graph degree. It uses the [all-field semiregular residue theorem](q1-cone-linegraph-semiregular-residue-agent63.md), a degree-one integral inverse with a known coordinate sum, and an exact finite divisor exhaustion. These are companion results, not a resolution of unrestricted cone rigidity.

## 1. Reduction to eleven new underlying graphs

If `L(J)` is connected and regular of degree `f`, every underlying edge `uv` satisfies `deg(u)+deg(v)=f+2`. Degrees alternate along paths. Thus the edge-bearing part of `J` is either regular or bipartite with constant degrees `r,s` on its two parts. A part of degree one would give a star and hence a complete line graph, contradicting the required positive internal base degree `u=X-1-f`. Therefore take `2<=r<=s`.

The regular-underlying case is already excluded. Cyclic and cubic class complements at `b=1` are also excluded by the inherited all-order results. For the remaining `f>=4` semiregular case, every line graph has least adjacency eigenvalue at least `-2`, since its adjacency matrix is `B^T B-2I` for the unsigned incidence matrix. The [cross-density theorem](q1-cone-linegraph-cross-density-agent63.md) gives

    4X < 7(f+2)=7(r+s).

Simplicity and edge counting give `X>=rs` and `lcm(r,s)|X`. Hence `(4r-7)s<7r`. If `r>=4`, using `s>=r` contradicts this inequality. If `r=3`, it gives `s<=4`; if `r=2`, it gives `s<=13`.

The equal-degree case `r=s=3` is covered by the regular-underlying theorem. Cases `r=2,s<=3` are cyclic or cubic. In every remaining case the edge-count bound and divisibility force `X=rs`, which forces the underlying graph to be complete bipartite. The exact new list is therefore

    J=K_(2,s), 4<=s<=13; and J=K_(3,4).

This is a structural reduction, not an underlying-graph census.

## 2. Integral local inverse with a known sum

For an edge of `K_(r,s)`, the line-graph neighborhood is a disjoint union of cliques of sizes `m=r-1` and `n=s-1`. Write a vector on the two cliques as `z=(a_i,b_j)`, its half-sums as `A,B`, and its prescribed total sum as `S=A+B`. If `(A_H+xI)z=y`, the coordinate equations are

    (x-1)a_i+A=y_i,  (x-1)b_j+B=y_j.

Summing both halves and eliminating `B` gives

    (m-n)A=sum(y)-(x+n-1)S.

Consequently multiplying the coordinate equations by `m-n=r-s` gives an integral reconstruction with scalar denominator

    (r-s)(x-1).

There is no division by `m`, `n`, or two. At a prime ell where x is integral, the possible inverse loss is at most

    B_ell=nu_ell(r-s)+nu_ell(x-1).

The prescribed sum of the missing Green coordinates has the same lower valuation bound as the diagonal, prescribed base-edge entries and row sum. Thus this reconstruction applies directly to the augmented local pole inequality. If `nu(Lambda)<nu(ci)`, diagonal dominance instead gives the usual loss-free bound with `C=nu(Lambda)`.

## 3. Global residue and cross-star gates

Put `u=X-1-f`, `q=2`, and `p=a+1`. Then

    Y=X(p-1), v0=2p/u, d=p+u, e=2(p+u)/u.

Use the exact Green scalars of the inherited pole theory and write

    z=nu(Go), gamma=nu(c), alpha=nu(ci),
    r0=min(nu(c+v0 co),nu(co)),
    m0=min(nu(U),nu(D),nu(Q)), x=Lambda/ci.

At every prime, including two, the semiregular theorem excludes a nonzero supported leading residue unless both `ell|(r-s)` and `x=2-r mod ell`. Outside that exception, when `z<r0`, x is integral and `2gamma-z>alpha`, the necessary opposite-edge bound is

    nu(W)>=-2z+min(r0,2gamma+m0).

At the exceptional residues the local inverse above gives the valid weaker bound with `m0-B_ell`, provided `2gamma-z>alpha+B_ell`. Every Hensel-ball pruning step uses conservative valuation intervals; uncertain branches are retained.

The remaining simultaneous cross/spoke poles use the inherited `b=1` cross-star lemma. If `nu(Go)=nu(c)=-k<0`, the other conductances have larger valuation, and the residues

    C1=ell^k c, G1=ell^k Go, H1=C1+G1

satisfy `a C1 G1 H1 !=0`, then both scaled Schur blocks are invertible. All inverse entries must have valuation at least k, contradicting a prescribed W of smaller valuation. This follows from `RR^T=aI` at `b=1`; see [the augmented pole manuscript](q1-cone-small-complement-agent73.md), cross-star paragraph. It requires no graph realization search.

## 4. Exact finite divisor calculation

For each of the eleven cases the checker constructs the reduced opposite-spoke denominator `J(p)` and verifies ten integer Bezout identities against

    num(Go), den(c), den(co), num(ci), den(ci),
    den(U), den(D), den(Q), num(W), num(x-1).

It includes the prime factors of `r-s` in the local-loss cap. The primewise cap is the proven cap from the [complete b=2 arithmetic theorem](q1-cone-linegraph-b2-complete-agent63.md), with the typewise local loss replaced by `nu(r-s)+nu(num(x-1))`. All required identities are verified exactly, and all constant factorizations are proved by recursive complete-factorization Lucas certificates.

For clarity, if the ten constant valuations are `g,c,o,i,j,du,dd,dq,w,l`, put

    B=nu(r-s)+l, K=max(du,dd,dq), R=max(c,o).

The sufficient bound on `nu(J(p))` is the maximum of those ten individual valuations and

    g+R,
    g+2c+i+B,
    g+floor((w+max(R,2c+K+B))/2).

The unchanged pole argument proves that an exponent above this maximum would force all its strict hypotheses and contradict the prescribed W. The retained prime powers therefore give a finite divisor set, with no imposed cutoff on p. The checker enforces `p=0 mod u/gcd(u,2)` and all graph arithmetic, reconstructs every integral root of `J(p)` using an exact discriminant square test, then checks the final gates.

| r,s | Retained divisor products | Feasible p |
|---|---:|---|
| 2,4 | 660 | 3,6,357 |
| 2,5 | 510 | 12 |
| 2,6 | 3,360 | 20,145 |
| 2,7 | 1,080 | 30,246 |
| 2,8 | 1,440 | 42 |
| 2,9 | 5,184 | 56 |
| 2,10 | 6,720 | 9,72 |
| 2,11 | 4,800 | 90 |
| 2,12 | 21,120 | 110,913 |
| 2,13 | 11,220 | 132 |
| 3,4 | 1,512 | none |

The total is **57,606 divisor products**, 17 integral p values and 16 arithmetically feasible profiles. Six final profiles fail the semiregular global inequality, two fail the local inverse inequality, and eight fail the cross-star inequality. Every remaining list is empty. The output contains 51 recursive prime certificates, the largest prime being 383,081.

The eight cross-star witnesses are `(r,s,p;ell)` equal to `(2,4,6;13)`, `(2,5,12;13)`, `(2,6,20;43)`, `(2,8,42;89)`, `(2,9,56;59)`, `(2,10,72;151)`, `(2,12,110;229)`, and `(2,13,132;137)`. The JSON records the nonzero scaled cross, spoke, sum and degree residues for each.

## 5. Reproduction and remaining scope

From `problems/nonbacktracking-stationary-hitting/sims`, run

```sh
python3 cone_semiregular_b1_poles63.py --complete --json cone-semiregular-b1-complete63-output.json
```

The [checker](../sims/cone_semiregular_b1_poles63.py) imports the existing exact helpers `cone_small_complement73.py`, `cone_cycle_sparse_certificate73.py`, and `cone_bitdiv73.py`. Its [complete output](../sims/cone-semiregular-b1-complete63-output.json) records every cap, factorization, retained exponent, candidate and final contradiction. There is no floating-point feasibility test and no opposite-order cutoff.

Combining the eleven new exclusions with the earlier regular-underlying, cyclic and cubic results proves the main theorem for every connected regular line graph. Larger cross degrees in the semiregular family and unrestricted cone rigidity remain open. No new Lean verification, independent persistent acceptance or original-problem count is claimed.
