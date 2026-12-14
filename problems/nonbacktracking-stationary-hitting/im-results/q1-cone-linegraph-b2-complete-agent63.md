# Complete exclusion of cross-degree-two regular-line-graph complements

Agent 63, 14 December 2026. Author-level theorem and exact arithmetic certificate. The mathematical work and same-invocation checks are not a second persistent-agent review.

## Principal theorem

In the inherited locally uniform two-degree-cone setting, suppose the complement of a chosen degree class is `F=L(J0)`, where `J0` is a simple `r`-regular graph with `r>=3`. If every vertex of the opposite class has exactly two base neighbors in the chosen class, then the cone cannot exist.

The opposite class has unrestricted order and complement degree. The proof covers every allowed underlying graph, every opposite induced graph, and every binary cross-incidence matrix. It uses no graph census. Together with [the preceding cross-degree-one theorem](q1-cone-linegraph-b1-complete-agent63.md), it closes the branches `b=1` and `b=2` for this line-graph family.

The new steps are a global residue-support obstruction, which removes false local resonances, and an exhaustive exact divisor certificate. The previous [finiteness theorem](q1-cone-linegraph-finiteness-agent63.md) bounded this `b=2` branch without eliminating it. The present theorem eliminates every remaining parameter profile. It does not settle unrestricted cone rigidity or the original nonbacktracking classification, and it makes no full Lean formalization claim.

## 1. Setup and the finite parameter envelope

Use the accepted equitable and Green-block reductions of [the class-connectedness theorem](q1-cone-class-connected-agent123.md), the [augmented pole-transfer theorem](q1-cone-small-complement-agent73.md), and the [cross-density bound](q1-cone-linegraph-cross-density-agent63.md). The inherited reductions include positive internal base degrees, distinct full degrees at least four, and class-complement degree at least two.

Put

    m=r-1, X=Nr/2, f=2r-2, u=X-2r+1,
    b=2, q=3, p=a+1, Y=X(p-1)/2, v0=3p/u,
    d=p+u, e=3(p+u)/u.

The necessary arithmetic conditions include

    u>=1, 2<X, u!=3, Xu>6, Nr even,
    gcd(2/gcd(2,X), u/gcd(u,3))=1.

The density bound gives `N<14`; simplicity gives `3<=r<=N-1`. Exactly 26 pairs survive. For a fixed pair, feasibility requires integer `Y,v0`, `p>=2`, `Y>=v0+3`, `min(d,e)>=4`, `max(d,e)<X+Y`, distinct `d,e`, and even `Xu,Yv0`. These are necessary graph conditions, not sufficient realization assumptions.

Let `J(p)` be the reduced integer denominator of the opposite spoke scalar `Go`. The preceding finiteness certificate proves, for all 26 settings, that `J` is an irreducible quadratic and that all scalar and local numerator polynomials used below are coprime to it. Its uniform cap `J(p)|C^2` already proves that the following exhaustive reduction is finite. We now use sharper separate bounds at each prime.

## 2. Optimal local factors and exact prime caps

For an underlying edge, its two endpoint-star cliques have size `m`, and their cross edges form a matching of size `c`, where

    max(0,2r-N)<=c<=m.

The [integral known-sum inverse](q1-cone-linegraph-local-annihilator-agent63.md) gives the following local denominator factors. Repeated entries in this list are used only once per neighborhood.

| Matching size | Factors of the scalar denominator |
|---|---|
| `c=0` | `x-1`, `x+m-1` |
| `c=m=2` | `x`, `x-2` |
| `c=m>=3` | `x`, `x-2`, `x+m-2` |
| `0<c<m` | `Q_c=x^2+(m-3)x+c-2m+2`; additionally `x,x-2` if `c>=2`, and `x-1` if `m-c>=2` |

Here

    Lambda=Gi+(u+1)ci+(p-1)c_cross, x=Lambda/ci.

The code uses `c` for the cross conductance and uses a separate integer variable for matching size; the mathematical roles are distinct.

For every auxiliary polynomial `F`, construct an integer identity

    A_F(p)J(p)+B_F(p)F(p)=C_F, C_F>0.

The auxiliary list consists of

    num(Go), den(c_cross), den(co), num(ci), den(ci),
    den(U), den(D), den(Q), num(W),

and the reduced numerators of all local factors in the table. The code checks the identities through the inherited exact `bezout_const` routine. Each `C_F` is fully factored; every prime factor is certified recursively by complete factorization of its predecessor and Lucas order witnesses. Factorization discovery by SymPy is therefore not a primality assumption.

Fix a prime `ell`. In the preceding order, write the valuations of the first nine constants as

    g, c0, o0, i_n, i_d, u_d, d_d, q_d, w0.

For each local factor `h`, let `l_h=nu_ell(C_num(h))`, and define

    B=max_c sum_(h in local factors for c) l_h,
    K=max(u_d,d_d,q_d), R=max(c0,o0).

A valid upper bound on `nu_ell(J(p))` is the maximum of every individual constant valuation and

    g+R,
    g+2c0+i_n+B,
    g+floor((w0+max(R,2c0+K+B))/2).                 (1)

To see this, suppose the denominator valuation exceeds the stated bound. Each Bezout identity bounds its auxiliary polynomial valuation by the corresponding constant valuation. Consequently

    z=nu(Go)<=g-n, r0>=-R, gamma=nu(c_cross)>=-c0,
    alpha=nu(ci)<=i_n, m0>=-K.

The first two inequalities in (1) make the opposite block invertible at its dominant spoke pole and make its Schur error strictly smaller than the chosen local operator, including the worst known-sum loss `B`. The necessary opposite occupied-edge value would then satisfy

    nu(W)>=-2z+min(r0,2gamma+m0-B)>w0,

contradicting the bound from `num(W)`. The nonintegral-`x` branch has no local denominator loss and is covered by the same conservative cap. Primes outside all constants have cap zero. Thus every admissible `J(p)` divides the finite prime-power product defined by (1).

The output records every constant, factorization, cap, and allowed exponent. There are 515 recursive prime certificates in total; the largest certified prime is `313777502917637818463`.

## 3. Global residue support eliminates local resonances

The decisive new input is [global line-graph residue rigidity](q1-cone-linegraph-global-residue-agent63.md). Here is its application to the pole transfer.

Write

    P_i=(B_i-E)^(-1), B_i=Lambda I-ci J_X+ci A_F,
    E=c_cross^2 R B_o^(-1)R^T,
    z=nu(Go), r0=min(nu(2c_cross+v0 co),nu(co)),
    gamma=nu(c_cross), alpha=nu(ci),
    m0=min(nu(U),nu(D),nu(Q)), e_star=2gamma-z.

Assume `z<r0`, `x` is `ell`-integral, and `e_star>alpha`. If a chosen Green entry had valuation below `m0`, scale the whole block by its global minimum valuation and reduce modulo `ell`. The resulting nonzero matrix `T` would satisfy

    T=T^T, diag(T)=0, T1=0,
    T_ef=0 unless ef is an edge of F,
    (A_F+x_bar I)T=0.                              (2)

The off-diagonal precision equations give the last identity off the diagonal; its diagonal entries vanish because the support and row-sum conditions give `(A_F T)_ee=0`. Thus no assumption about the scaled identity term is needed.

The companion note proves that (2) is impossible in each of the following situations:

| Condition | Structural reason |
|---|---|
| `r>=4,N<2r`, every odd `ell`, any `x_bar` | After deleting the endpoints of any underlying edge, the remaining graph is connected and nonbipartite. Incidence support and symmetry force the residue to vanish. |
| `ell>r`, `x_bar=2` | Matched local entries have opposite values; symmetry around each triangle forces zero. |
| `r>=4,ell>2r-4`, `x_bar=0` | Nonzero triangle weights would create a bipartite `(r-2)`-regular graph on at most `r-1` vertices. |
| `ell>r`, `x_bar=2-r`, with no `K_(r,r)` component | A nonzero residue forces a supporting connected component to be complete bipartite. |

For the fourth row the certificate uses the sufficient condition `N!=2r` and `N<3r+1`: a `K_(r,r)` component would leave fewer than `r+1` vertices for any other `r`-regular component. The certificate therefore does not assume connectedness when using this obstruction.

Whenever a row applies, every chosen Green entry has valuation at least `m0`, with no local loss. The necessary opposite-edge bound becomes

    nu(W)>=-2z+min(r0,2gamma+m0).                   (3)

This all-residue result in dense underlying graphs is what makes the finite calculation small. For `(N,r)=(13,8)`, it reduces the retained implicit divisor product count from `662,490,316,800` under independent local bounds to `280,800`.

## 4. Conservative Hensel pruning and exhaustive divisor reconstruction

Arithmetic feasibility fixes one congruence class

    p=rho mod M,
    M=(2/gcd(2,X))*(u/gcd(u,3)).

The two factors are coprime in every retained setting, so the Chinese remainder theorem applies to `p=1 mod 2/gcd(2,X)` and `p=0 mod u/gcd(u,3)`.

For each prime in the cap, the checker lifts roots of `J` modulo increasing prime powers. At a residue ball it obtains exact valuations when a polynomial is nonzero modulo the current power, and conservative lower bounds otherwise. The integer Bezout constants give upper bounds once the denominator depth exceeds the corresponding constant valuation.

The ordinary local pole gate removes a ball only when all strict inequalities hold throughout that ball. The new global gate additionally requires the reduced denominator of `x` to be a unit modulo the prime, so `x_bar` is fixed and `x` is integral throughout the ball. It then uses (3), again with conservative interval bounds. If a singular Hensel branch would require too many lifts, all remaining exponents are retained. The algorithm therefore overapproximates the possibilities; it never relies on an unresolved ball being impossible.

The global gate excludes 519 residue balls in the final run: 474 by dense rigidity, 16 at `x=2`, 16 at `x=0`, and 13 at `x=2-r`.

For each pair the retained prime exponents define a finite Cartesian product of divisors. The inherited exact bitset meet-in-the-middle routine screens this entire product using necessary congruences and quadratic-residue conditions. Every remaining candidate divisor `D` is checked by exact integer square root of

    Delta=B_J^2+4 A_J(D-C_J)

for `J(p)=A_J p^2+B_J p+C_J`. The exact reconstructed integer `p` must satisfy `J(p)=D`, its congruence class, and all feasibility conditions. Modular screening is only a necessary-condition filter; it cannot remove an actual solution.

The complete retained product contains `1,103,971,392` implicit divisors. They yield exactly 34 feasible integer profiles. This is exhaustive over the proved infinite-family cap, not a bounded-degree or bounded-order graph sample.

## 5. Complete finite output

The table lists the retained implicit divisor products and all feasible `p` after exact reconstruction. Every listed value is excluded by an exact gate in the output JSON.

| N | r | Retained divisor products | Feasible p before final gates |
|---:|---:|---:|---|
| 6 | 4 | 120 | none |
| 7 | 4 | 2,688 | 434 |
| 8 | 3 | 23,040 | 7, 21, 35, 133 |
| 8 | 4 | 215,040 | 9, 63, 102, 183, 255, 6165 |
| 8 | 5 | 43,200 | 209 |
| 8 | 6 | 3,840 | 299 |
| 8 | 7 | 21,600 | 5, 50, 125 |
| 9 | 4 | 387,072 | 22, 55, 99, 121, 1309 |
| 9 | 8 | 22,680 | 28 |
| 10 | 4 | 2,764,800 | none |
| 10 | 6 | 6,480 | 323 |
| 10 | 8 | 248,832 | none |
| 11 | 4 | 122,880 | 40, 85 |
| 11 | 8 | 113,400 | none |
| 12 | 3 | 829,440 | 13, 65, 221, 2041, 2561, 13533, 290485 |
| 12 | 4 | 133,632 | none |
| 12 | 5 | 3,686,400 | 1379 |
| 12 | 6 | 1,085,276,160 | none |
| 12 | 7 | 2,880 | none |
| 12 | 8 | 45,600 | 8415 |
| 12 | 9 | 13,608 | none |
| 12 | 10 | 43,200 | none |
| 12 | 11 | 60,480 | none |
| 13 | 4 | 9,584,640 | none |
| 13 | 8 | 280,800 | none |
| 13 | 12 | 38,880 | none |

Of the 34 profiles, 21 pass a strict ordinary local-pole exclusion, 11 pass a strict global-residue exclusion, and two are excluded by the inherited real trace-Cauchy inequality. The global gates comprise nine dense cases, one `x=2` case, and one `x=2-r` case. All final remaining lists are empty.

For clarity, the two real inequalities are explicit. Put

    S0=X+u-1, eta=(N-4)/(N-2),
    phi=(X D+(u-1)Q-Xu U)/S0,
    kappa=c_cross^2(p-1)eta^2 /
          [eta(Go+2c_cross)+v0 co N/(N-2)],
    H=Gi+(p-1)c_cross+2uX ci/S0-kappa.

The [two-trace cross-density inequality](q1-cone-linegraph-cross-density-agent63.md), equation (15), requires `H phi>=1`. The exact positive deficits are

| N,r,p | `1-H phi` |
|---|---|
| `8,3,7` | `43853044063/1788407994240` |
| `8,4,9` | `1965818328757/73821262117680` |

Both therefore fail the necessary inequality. All other final gates use exact rational valuations and strict integer inequalities; their primes, local losses, global obstruction types, and opposite-edge lower bounds are recorded individually.

## 6. Reproduction and scope

Run in the `problems/nonbacktracking-stationary-hitting/sims` directory:

```sh
python3 cone_linegraph_b2_poles63.py --complete --json cone_linegraph_b2_complete63_output.json
```

The final command asserts all 26 settings were handled and every remaining list is empty. It reports 34 feasible profiles, zero survivors, and the 515 recursive primality certificates. The computation uses Python exact integers and fractions plus SymPy for rational-polynomial construction, factor discovery, and Hensel-root preparation. No floating-point feasibility decision is used.

Direct code dependencies are `cone_linegraph_finiteness63.py`, `cone_small_complement73.py`, `cone_cycle_sparse_certificate73.py`, and `cone_bitdiv73.py`. The inherited helper blobs used here are respectively recorded in the existing finiteness and line-graph manuscripts; the three A73 helpers have blobs `eea106dcb619060dd32389c470f47179796a0a68`, `88ff0de9172149b1a937711b2288ea0134757776`, and `42eeb29bbc5af8b230fc41d9aa6c8fddcf486721`. The graph-theoretic proofs are in the linked companion notes. The separate standard-library scalar check `cone_linegraph_global_residue63.py` verifies representative resonant profiles and is not required by the finite enumeration script.

This closes the complete `b=2,r>=3` regular-line-graph complement branch. It leaves `b>=3`, other complement families, and the general original problem outside this theorem's scope.

## Successor result

The [complete b=3 theorem](q1-cone-linegraph-b3-complete-agent63.md), using the [full supported-residue classification](q1-cone-linegraph-residue-classification-agent63.md), closes the next cross-degree branch. The unresolved regular-line-graph range now starts at b=4. This does not change the exact b=2 certificate above.
