# Complete exclusion of cross-degree-three regular-line-graph complements

Agent 63, 14 December 2026. Author-level theorem and exact arithmetic certificate. Same-invocation mathematical checks do not constitute a second persistent-agent review.

## Principal theorem

In the inherited locally uniform two-degree-cone setting, suppose the complement of a chosen degree class is `F=L(J0)`, where `J0` is a simple `r`-regular graph with `r>=3`. If every vertex of the opposite class has exactly three base neighbors in the chosen class, then the cone cannot exist.

There is no bound on the opposite class order or its complement degree, and no enumeration of underlying regular graphs or cross-incidence matrices. Together with the [complete b=1](q1-cone-linegraph-b1-complete-agent63.md) and [complete b=2](q1-cone-linegraph-b2-complete-agent63.md) theorems, this excludes the first three positive cross-degree branches of the regular-line-graph family.

The main new structural input is [universal nonzero-residue rigidity](q1-cone-linegraph-residue-classification-agent63.md): at every odd prime, any nonzero local residue can support a global chosen Green residue only on a complete-bipartite underlying component, and only at `x=2-r`. This removes the quadratic local resonances uniformly, before finite enumeration.

The preceding b=2 proof used four more limited support lemmas. Applying only those lemmas at b=3 leaves seventeen large divisor sets, the largest containing `742,170,348,748,800` implicit products. The new universal theorem reduces that particular set to `345,600`, and reduces the largest final set to `27,433,728`. The result below is a complete exclusion, not a finite numerical sample.

## 1. Necessary envelope and exact finiteness

Use the accepted equitable and Green-block reductions of [the class-connectedness theorem](q1-cone-class-connected-agent123.md), [augmented pole-transfer theory](q1-cone-small-complement-agent73.md), and the [cross-density bound](q1-cone-linegraph-cross-density-agent63.md). The inherited reductions include positive internal base degrees, distinct full degrees at least four, and class-complement degree at least two.

The parameterization is

    b=3, q=4, p=a+1, X=Nr/2, f=2r-2, u=X-2r+1,
    Y=X(p-1)/3, v0=4p/u, d=p+u, e=4(p+u)/u.

The necessary arithmetic envelope is

    4<=N<21, 3<=r<=N-1, Nr even,
    u>=1, 3<X, u!=4, Xu>12,
    gcd(3/gcd(3,X), u/gcd(u,4))=1.

Here `N<21` comes from `N<7b`. The displayed conditions retain exactly 97 settings. For each, the checker constructs the reduced denominator `J(p)` of the opposite spoke `Go`, verifies that it has degree two, and verifies that its integer discriminant is positive and nonsquare. Thus every one of the 97 denominators is irreducible over the rationals.

The [uniform irreducible-pole finiteness theorem](q1-cone-linegraph-finiteness-agent63.md) therefore applies to all of them. The exact sharper prime cap is the same one proved in Section 2 of the b=2 complete manuscript: it uses the nine scalar Bezout constants and the numerators of the optimal known-sum local factors, with a separate cap at each prime. The proof is independent of `b`; only the rational scalar functions change.

The script constructs and verifies every required integer Bezout constant, fully factors those constants, and certifies every resulting prime by recursive complete-factorization Lucas witnesses. There are 2,719 prime certificates; the largest certified prime is `4151365444646565803123187467701`. SymPy is used for discovery and exact polynomial algebra, not as an unproved primality oracle.

Feasible `p` must lie in the CRT class

    p=1 mod 3/gcd(3,X), p=0 mod u/gcd(u,4).

It must also give integers `Y,v0`, satisfy `p>=2`, `Y>=v0+3`, the two full-degree bounds and inequality `d!=e`, and the ordinary graph parity conditions `Xu,Yv0` even.

## 2. Global pruning used by the certificate

Let the chosen Green block be `P_i`, and use

    z=nu(Go), r0=min(nu(3c_cross+v0 co),nu(co)),
    gamma=nu(c_cross), alpha=nu(ci),
    m0=min(nu(U),nu(D),nu(Q)), x=Lambda/ci.

When `z<r0`, `2gamma-z>alpha`, and `x` is integral at the prime, any entry of `P_i` below valuation `m0` would produce a nonzero matrix satisfying

    T=T^T, diag(T)=0, T1=0,
    T_ef=0 unless ef is a line-graph edge,
    (A_F+x_bar I)T=0.                              (1)

At an odd prime the certificate invokes the following proved gates:

1. If `r>=4,N<2r`, every residue is impossible by the dense-underlying-graph theorem.
2. If `x_bar!=0`, universal nonzero-residue rigidity excludes (1) unless `x_bar=2-r` and the underlying graph has a `K_(r,r)` component.
3. If `r>=4,x_bar=0` and the prime exceeds `2r-4`, the triangle-support theorem excludes (1).

For the component exception in gate 2, the certificate only uses the numerical sufficient test `N!=2r` and `N<3r+1`; it does not silently assume connectedness. When `x_bar!=2-r`, no component test is needed.

Each applicable support theorem yields the loss-free necessary bound

    nu(W)>=-2z+min(r0,2gamma+m0).                   (2)

At a Hensel residue ball, the implementation uses conservative valuation intervals throughout. It invokes a residue theorem only when the reduced denominator of `x` is a unit modulo the prime, making `x_bar` fixed on the whole ball. Strict violation of (2) then excludes the entire ball. Unresolved root branches and all uncertain exponent values are retained.

The final run applies global pruning to 3,815 residue balls: 2,206 by dense rigidity, 1,553 by the universal nonzero theorem, and 56 by the zero-residue triangle-support theorem. The inherited ordinary local gate remains available, including at the prime two.

The finite reconstruction is exact: the retained prime exponents define divisors of the proved cap; the bitset meet-in-the-middle routine applies only necessary modular filters and then an exact quadratic discriminant square test. It checks every reconstructed integer against `J(p)` and the complete arithmetic feasibility conditions. It yields 61 integral `p`, of which 56 pass the necessary graph arithmetic. All 56 are excluded by final exact gates.

## 3. Complete output by underlying order

| N | Retained underlying degrees r | Implicit divisor products | Feasible profiles before final gates |
|---:|---|---:|---:|
| 6 | 4, 5 | 568 | 1 |
| 7 | 4, 6 | 14,976 | 3 |
| 8 | 3, 5, 6 | 8,712 | 1 |
| 9 | 4, 6, 8 | 26,892 | 5 |
| 10 | 3, 4, 5, 6, 7, 8, 9 | 463,446 | 8 |
| 11 | 6, 8 | 30,432 | 0 |
| 12 | 3, 4, 5, 6, 7, 8, 9, 10, 11 | 978,528 | 8 |
| 13 | 4, 6, 8, 10, 12 | 2,423,760 | 1 |
| 14 | 3, 5, 6, 8, 9, 11, 12 | 1,775,040 | 5 |
| 15 | 4, 6, 8, 10, 12, 14 | 1,196,496 | 0 |
| 16 | 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15 | 7,725,456 | 14 |
| 17 | 6, 8, 12, 14 | 590,400 | 0 |
| 18 | 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17 | 6,663,024 | 7 |
| 19 | 4, 6, 8, 10, 12, 14, 16, 18 | 13,694,400 | 1 |
| 20 | 3, 5, 6, 8, 9, 11, 12, 14, 15, 17, 18 | 43,270,128 | 2 |

There are `78,862,258` implicit divisor products in total. The following table lists all 56 feasible profiles, grouped by the 34 settings where any are found. Every omitted setting has an empty feasible list.

| N,r | Feasible p before final gates |
|---|---|
| 6,4 | 20 |
| 7,4 | 28, 91 |
| 7,6 | 110 |
| 8,6 | 13 |
| 9,6 | 8, 40, 600, 1784 |
| 9,8 | 21 |
| 10,3 | 5, 190, 590 |
| 10,4 | 91 |
| 10,5 | 40, 904 |
| 10,6 | 19 |
| 10,9 | 77 |
| 12,3 | 559 |
| 12,4 | 85, 238 |
| 12,7 | 9512 |
| 12,8 | 33, 363 |
| 12,9 | 18278 |
| 12,10 | 82 |
| 13,8 | 481 |
| 14,3 | 8, 40, 376 |
| 14,8 | 1558 |
| 14,11 | 7000 |
| 16,3 | 209, 285, 323, 46531 |
| 16,5 | 31, 124 |
| 16,6 | 74, 370, 999, 9583 |
| 16,9 | 275, 770 |
| 16,14 | 85, 4675 |
| 18,3 | 154, 418 |
| 18,4 | 116 |
| 18,8 | 285 |
| 18,9 | 160 |
| 18,11 | 1638 |
| 18,13 | 2530 |
| 19,10 | 532 |
| 20,5 | 205, 5002 |

The exact output records every final witness. There are 27 dense-residue exclusions, 26 universal nonzero-residue exclusions, one ordinary local-pole exclusion, and two real trace-Cauchy exclusions. Every final remaining list is empty.

## 4. The three exceptional-looking finite profiles

The universal theorem also explains why three profiles survived the earlier, narrower global lemmas. Their exact gates are:

| N,r,p | Prime | `x_bar` | `z,r0,gamma,alpha,m0` | Opposite lower bound | `nu(W)` |
|---|---:|---:|---|---:|---:|
| `12,4,238` | 17 | 1 | `-1,0,1,1,-2` | 2 | 0 |
| `16,3,323` | 19 | 1 | `-1,0,1,1,-2` | 2 | 0 |
| `17,6,740` | 607 | 604 | `-1,0,0,0,0` | 2 | 0 |

In each row, `x_bar!=2-r`, the Schur error has valuation strictly greater than `alpha`, and the strict opposite bound contradicts `nu(W)`. The first two need the new `x=1` proof, which is valid even for cubic underlying graphs. In the final Hensel-pruned run the third profile is removed before explicit divisor reconstruction.

## 5. The remaining real and 2-adic gates

For `N>6`, put

    S0=X+u-1, eta=(N-6)/(N-2),
    phi=(X D+(u-1)Q-Xu U)/S0,
    kappa=c_cross^2(p-1)eta^2 /
          [eta(Go+3c_cross)+v0 co N/(N-2)],
    H=Gi+(p-1)c_cross+2uX ci/S0-kappa.

The [two-trace cross-density inequality](q1-cone-linegraph-cross-density-agent63.md), equation (15), requires `H phi>=1`. The two exact positive deficits are

| N,r,p | `1-H phi` |
|---|---|
| `14,3,8` | `16765803745/766911173886` |
| `14,3,40` | `105135790321/44761936264290` |

Both profiles are excluded. At `N=6`, the script uses the valid weaker trace bound with `kappa=0`; none of the final real exclusions depends on that boundary case.

The one final ordinary local-pole gate is `(N,r,p)=(16,5,31)` at prime two. Its exact data are

    z=-4, r0=2, gamma=3, alpha=-1, nu(Lambda)=3,
    m0=-6, B=7, alpha+B=6, e_star=10,
    -2z+min(r0,2gamma+m0-B)=1>nu(W)=-3.

All inequalities are strict. Thus this profile is excluded without extending the odd-characteristic support theorem to characteristic two.

## 6. Reproduction and scope

Run in the `problems/nonbacktracking-stationary-hitting/sims` directory:

```sh
python3 cone_linegraph_b3_poles63.py --complete --json cone_linegraph_b3_complete63_output.json
```

The command asserts all 97 settings were handled and every remaining list is empty. The output includes the denominator polynomials and nonsquare discriminants, all defining Bezout constants and prime factorizations, recursive prime certificates, raw and retained exponent bounds, all 61 integral and 56 feasible profile counts, and each strict final gate.

Direct dependencies are the same exact helpers used by the complete b=2 theorem: `cone_linegraph_finiteness63.py`, `cone_small_complement73.py`, `cone_cycle_sparse_certificate73.py`, and `cone_bitdiv73.py`. The new graph-theoretic input is the universal nonzero-residue companion, together with the previously proved dense and zero-residue cases. No floating-point feasibility decision is used.

This completes the full `b=3,r>=3` regular-line-graph complement branch. It leaves larger cross degrees, other complement families, and the original unrestricted nonbacktracking classification open.
