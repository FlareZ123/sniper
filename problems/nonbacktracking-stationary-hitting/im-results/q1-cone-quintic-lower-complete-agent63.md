# Complete exclusion of every lower-full-degree quintic class complement

Agent 63 research team, 14 December 2026. Author-level theorem, exact local identities, exhaustive arithmetic certificate, and global residue proofs. The work and checks within this invocation do not constitute independent persistent-agent reviews.

## Principal theorem

In a noncomplete locally uniform two-degree cone, the induced class complement belonging to the lower full degree cannot be 5-regular.

This theorem assumes neither a private-neighbor property nor a line-graph representation. The opposite class order and complement degree are unrestricted. It combines a uniform analytic reduction, six exact integral known-sum inverses for arbitrary five-vertex neighborhoods, exhaustive denominator-divisor arithmetic, and three structural residue arguments. It completes the whole lower-degree quintic branch, not merely a family of prescribed complement topologies.

The result does not settle the original unrestricted nonbacktracking classification or every possible higher-degree class complement. It does not claim a full Lean formalization or change the original-problem solution count.

## 1. The complete arithmetic envelope

Use the accepted equitable and Green-block reductions of [the class-connectedness theorem](q1-cone-class-connected-agent123.md). Both induced class complements are connected and have degree at least two. Write

    f=5, u=X-6, q=b+1, p=a+1,
    Y=X(p-1)/b, v0=pq/u,
    d=p+u, e=q(p+u)/u,
    m=X-b-5.

The chosen class carries the lower full degree, so `d<e`, equivalently `u<q`, and hence `m<2`. The [quintic analytic reduction](q1-cone-quintic-lower-reduction-agent63.md) exhausts the possible branches as follows:

| Branch | Remaining unbounded arithmetic fibers | Isolated boundary profiles |
|---|---|---|
| `m=-1` | `b=10,12,14,16,18` | `b=20`, `p=126,156,186` |
| `m=0` | odd `b=3,5,...,23` | `b=25`, `p=36,96` |
| `m=1` | `b=2,6` | none |

For clarity, the analytic argument rules out every more negative `m`, the `m=-1` tail from `b>=22`, the zero-ray tail from `b>=36`, and the five odd zero-ray fibers `b=27,29,31,33,35`. The positive-unit ray has `b|6`; parity leaves only two and six. The exact boundary restriction is part of the analytic reduction, so no unproved cutoff in `p` is introduced here.

One listed fiber is arithmetically empty. At `(m,b)=(-1,16)`, `X=20,u=14`; cross-incidence integrality requires `p=1 mod 4`, while reciprocity requires `p=0 mod 14`. The parity contradiction rules it out. Thus there are 18 bookkeeping fibers but only 17 actual unbounded fibers.

The five isolated profiles are all excluded by the separate exact checker `cone_quintic_fixed63.py`:

| m,b,p | Selected order | Prime | Choice of local gate |
|---|---:|---:|---|
| `0,25,36` | 30 | 59 | selected quintic class |
| `0,25,96` | 30 | 401 | selected quintic class |
| `-1,20,126` | 24 | 19 | swapped opposite class, order150 and complement degree2 |
| `-1,20,156` | 24 | 23 | swapped opposite class, order186 and complement degree3 |
| `-1,20,186` | 24 | 191 | selected quintic class |

The remaining sections exclude all 17 unbounded fibers.

## 2. Local inversion with the known row sum

The ordinary characteristic-polynomial approach for five unknown local coordinates has 27 distinct factors, including cubics and quartics. It leaves prohibitively large divisor products. The new [integral known-sum theorem](q1-cone-quintic-known-sum-agent63.md) replaces them by six sufficient denominators:

    6x, 2x(x-1), (x-1)(x+1),
    3(x^2-x-1), 6(x-1), x(x-2).                     (1)

This covers every one of the 1024 simple labeled graphs on five vertices. The generator checks 34 isomorphism representatives, their complete permutation-orbit coverage, and explicit integer identities. With `O_d=[1^T;1^T A;...;1^T A^(d-1)]`, each identity has the form

    D g(-A)=C O_d

for an integer matrix `C` and `D` in `{1,2,3,6}`. The known sum and the local equation `(xI+A)y=b` give every entry of `O_d y` by an integer recurrence. The identity therefore recovers every coordinate of `y` with denominator `Dg(x)`. The proof and full integer matrices are in the companion note and `cone_quintic_known_sum63_output.json`.

In the cone application,

    Lambda=Gi+(u+1)ci+(p-1)c_cross, x=Lambda/ci.

For integral `x`, the local valuation loss at a prime is bounded by

    B=max_types [nu(D_type)+sum_(factors in type) nu(factor(x))].   (2)

For nonintegral `x`, the inherited dominant-diagonal argument has zero local loss. The fixed factors two and three in (1) are retained explicitly; no division at those primes is suppressed.

## 3. Exact finite caps and exhaustive reconstruction

Let `J(p)` be the reduced positive integer denominator of the opposite spoke `Go`. For each actual fiber, the checker constructs integer Bezout identities between `J` and the following auxiliary polynomials:

    num(Go), den(c_cross), den(co), num(ci), den(ci),
    den(U), den(D), den(Q), num(W),

together with the reduced numerators of the five factors in (1). All 238 identities are checked exactly. The output includes every constant and its complete prime factorization.

The per-prime cap is the standard augmented pole cap with the improved loss (2). To make the finite reduction explicit, at a prime let the first nine constant valuations be

    g,c0,o0,i_n,i_d,u_d,d_d,q_d,w0,

and let `B_*` be the typewise maximum obtained from (2) by substituting each factor's Bezout-constant valuation. Put `K=max(u_d,d_d,q_d)` and `R=max(c0,o0)`. A sufficient cap on `nu(J(p))` is the maximum of all individual constant valuations and

    g+R,
    g+2c0+i_n+B_*,
    g+floor((w0+max(R,2c0+K+B_*))/2).               (3)

The prime factors of the fixed type denominators are included. If the denominator valuation exceeded (3), the Bezout bounds would make the opposite pole dominant, control the local inverse, and force

    nu(W)>=-2nu(Go)+min(r0,2nu(c_cross)+m0-B)>w0,

contradiction. Here

    r0=min(nu(b c_cross+v0 co),nu(co)),
    m0=min(nu(U),nu(D),nu(Q)).

Thus `J(p)` divides a fully explicit finite prime-power product. The result applies to both the linear denominators on the zero ray and the quadratic denominators on the adjacent rays.

The checker certifies every prime recursively using complete factorization of its predecessor and Lucas order witnesses. There are 112 such certificates, and the largest prime is `16081548911`. Factor discovery does not act as a primality assumption.

Arithmetic feasibility fixes the CRT conditions

    p=1 mod b/gcd(b,X), p=0 mod u/gcd(u,b+1).

Conservative Hensel-ball pruning removes only balls on which the strict pole inequalities hold throughout. Uncertain branches are retained. The exact bitset meet-in-the-middle reconstruction screens the full retained divisor product with necessary congruences and then checks the exact linear equation or quadratic discriminant square. Every candidate is checked against the original `J(p)` and all graph arithmetic conditions, including positive internal degrees, the two full-degree conditions, both parity conditions, and opposite complement degree at least two.

The retained product consists of `1,974,132` implicit divisors. Exactly 60 integer candidates survive reconstruction, and all 60 pass the arithmetic feasibility filters. There is no imposed upper bound on the opposite class order. Some retained candidates have very large `p`; the certificate still treats their exact rational scalars without approximation.

## 4. Complete finite table

| m | b | X | Retained implicit divisors | Feasible p before final gates |
|---:|---:|---:|---:|---:|
| -1 | 10 | 14 | 921,600 | 0 |
| -1 | 12 | 16 | 152,064 | 0 |
| -1 | 14 | 18 | 27,648 | 0 |
| -1 | 16 | 20 | 0 | 0 |
| -1 | 18 | 22 | 829,440 | 0 |
| 0 | 3 | 8 | 288 | 35 |
| 0 | 5 | 10 | 24 | 5 |
| 0 | 7 | 12 | 60 | 2 |
| 0 | 9 | 14 | 384 | 0 |
| 0 | 11 | 16 | 144 | 0 |
| 0 | 13 | 18 | 2,304 | 2 |
| 0 | 15 | 20 | 48 | 2 |
| 0 | 17 | 22 | 13,824 | 2 |
| 0 | 19 | 24 | 18,432 | 7 |
| 0 | 21 | 26 | 1,536 | 0 |
| 0 | 23 | 28 | 1,152 | 2 |
| 1 | 2 | 8 | 2,112 | 2 |
| 1 | 6 | 12 | 3,072 | 1 |

Every final remaining list is empty. Of the 60 profiles, 40 are excluded by a strict ordinary local-pole gate using (1). The remaining 20 are excluded by the global arguments below: fourteen by the order-eight cycle argument, two by the order-ten residue certificate, one by the exceptional order-eight cross-incidence argument, and three by the golden-residue surface theorem.

## 5. The universal order-eight cycle gate

For `X=8,f=5`, the chosen internal base graph `H` is 2-regular. Therefore it is `C8`, `C5+C3`, or `C4+C4`. A leading chosen Green residue `T` has zero diagonal, zero row sums, vanishes on every `H` edge, and satisfies

    (A_F+xI)T=0, equivalently A_H T=(x-1)T.          (4)

On the cycle containing the column index, the diagonal and its two neighboring entries are zero. The cycle eigenvector recurrence forces that whole component to vanish. Thus only cross blocks between distinct cycles could remain.

For `C5+C3`, the zero row and column sums give the incompatible scalar equations from `lambda+1` and `lambda^2+lambda-1`; their Bezout constant is a unit. That cross block vanishes over every field. For `C4+C4`, the exact identity `A_C4(A_C4+2I)=2J` forces `lambda(lambda+2)=0`. Hence every nonzero residue must satisfy

    x^2=1.

At a pole with integral `x` and `x_bar^2!=1`, all local valuation loss is therefore zero. The strict opposite bound excludes fourteen of the fifteen profiles that ordinary local bounds left in the fiber `(m,b)=(0,3)`.

The proof and exact cycle identities are in [the order-eight companion](q1-cone-quintic-x8-residue-agent63.md). The one remaining profile is handled in Section 7.

## 6. The order-ten golden residue at prime 71

The fiber `(m,b)=(0,5)` leaves `p=80,222` after ordinary local bounds. Both have the same exact pole at prime71:

    x_bar=9, x_bar^2-x_bar-1=0,
    z=-1, r0=gamma=alpha=m0=0,
    e_star=1, opposite lower bound=2>nu(W)=0.        (5)

The checker `cone_quintic_x10_residue63.py` proves that no simple 5-regular graph `F` on ten vertices can support a nonzero residue at this scalar. Its finite reduction is explicit and small.

Choose a nonzero column and relabel its vertex as zero. The known-sum table shows that its five-neighbor graph must be one of four isomorphism types: `P4` plus an isolated vertex, the bull graph, `C5`, or the gem graph. These account for 192 labeled local graphs. The other known-sum factors and integer constants are units at71.

For a fixed representative, the four outside vertices must induce exactly as many edges as the five-neighbor graph. Their degrees then determine the column sums of the five-by-four cross-incidence matrix, while the local degrees determine its row sums. The checker enumerates every such binary matrix and every possible outside graph. The completion counts are:

| Active vertex neighborhood | All regular completions | Nonempty active-core cases requiring rank |
|---|---:|---:|
| `P4` plus isolated vertex | 540 | 24 |
| bull | 480 | 0 |
| `C5` | 1,860 | 120 |
| gem | 0 | 0 |

The gem would require seven edges on four outside vertices and is impossible. Total completions are 2,880.

For each local type, exact modular ranks prove that every nonzero local known-sum kernel vector has at least four nonzero coordinates. Therefore vertices whose local type is inactive, and then vertices with fewer than four remaining eligible neighbors, have zero columns. After this safe pruning, 144 cases remain.

For each, the checker writes all variables of a symmetric matrix supported on the eligible `F` edges and imposes `T1=0` and every entry of `(A_F+9I)T=0`. Exact Gaussian elimination modulo71 has full column rank in every case. Thus `T=0`. This completes the residue obstruction for every possible graph, without an external graph database or an assumed enumeration result. Combining it with (5) excludes both arithmetic profiles.

## 7. The exceptional profile p=205

The remaining order-eight profile has

    X=8, f=5, b=3, p=205,
    Y=544, v0=410, g=133, d=207, e=414.

At prime97 it forces the chosen base graph to be `C4+C4`. Its leading residue is supported on the two alternating cycle vectors. The exact opposite diagonal has valuation one while the prescribed opposite occupied-edge value is a unit.

The [order-eight cross-incidence proof](q1-cone-quintic-x8-residue-agent63.md) shows that each cross column, a three-element subset of the eight chosen vertices, must lie on exactly one of two alternating axes. If the chosen Green block has minimal valuation minus two, the opposite base graph would have to be bipartite between the axes; its degree410 on544 vertices is impossible. If the pole is deeper, the opposite base graph must stay within the axes, forcing one axis empty. An exact Schur eigenvector then has only a simple pole, contradicting the assumed deeper residue. Both cases are excluded.

The checker `cone_quintic_x8_residue63.py` verifies the exact scalar ledger, all 56 cross triples, the 40 zero-product axis triples, both degree contradictions, and the Schur eigenvalue. The main arithmetic checker invokes it directly for this profile.

## 8. The three large-order profiles

The only profiles remaining after the preceding gates are

| X | b | p | Prime | `x_bar` |
|---:|---:|---:|---:|---:|
| 18 | 13 | 53,695,596,072 | 1,172,959 | 228,207 |
| 20 | 15 | 31,801 | 1,361 | 83 |
| 28 | 23 | 4,779,443,724 | 2,922,739 | 900,013 |

At each listed prime,

    x_bar^2-x_bar-1=0,
    z=-1, r0=gamma=alpha=m0=nu(W)=0,
    e_star=1, opposite lower bound=2.

The [golden-residue theorem](q1-cone-quintic-golden-residue-agent63.md) proves that a connected 5-regular graph supporting such a nonzero residue over characteristic greater than five has order at most twelve. Its local symmetry argument eliminates the three noncycle golden neighborhood types and any inactive boundary. Every vertex would therefore have neighborhood `C5`. The clique complex is a closed triangulated surface with Euler characteristic `X/6`, which cannot exceed two. Hence `X<=12`.

All three profiles have `X>12` and primes greater than five. They have no leading residue, so the strict lower bound `2>nu(W)=0` excludes them. This closes the final unbounded fibers and proves the principal theorem.

## 9. Reproduction and precise scope

Run from the `im-results` directory:

```sh
python3 cone_quintic_known_sum63.py
python3 cone_quintic_x10_residue63.py
python3 cone_quintic_poles63.py --complete --json cone_quintic_fibers63_output.json
```

The final command asserts that all 18 bookkeeping fibers have empty remaining lists and records the complete counts and each final witness. Its direct arithmetic dependencies are the existing `cone_small_complement73.py`, `cone_cycle_sparse_certificate73.py`, and `cone_bitdiv73.py`, plus the new known-sum table. The special order-eight gate also uses `cone_quintic_x8_residue63.py` and its scalar dependency `cone_quintic_fixed63.py`.

The analytic envelope and its five isolated profiles are certified separately by the linked reduction and fixed-profile checker. The full proof therefore has no private-neighbor assumption, no line-graph assumption, no hidden bound on the opposite class, and no unresolved finite profile. All computational decisions use exact integers, rational numbers, integer matrix identities, or exact finite-field ranks.
