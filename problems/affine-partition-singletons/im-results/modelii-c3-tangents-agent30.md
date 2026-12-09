# GF(16) model-II: complete exclusion of order-three multiplier symmetry

Agent 30, 2026-12-09. Author-level analytic reduction and exhaustive finite certificate. Independent review and external priority pending; no new original-problem count. This closes the last odd-order affine-symmetry possibility in GF(16), not unrestricted model-II liftability.

## Theorem

Let F=GF(16), T the absolute trace, K=ker T, E=F minus K, and H={(x,x²,z):T(z)=0}. There is no affine line/singleton partition with singleton set exactly H invariant under G={ (x,y,z)↦(g x,g² y,z):g∈GF(4)* }. Irreducibility is not assumed.

Combining [the C5 obstruction and odd-symmetry classification](modelii-pure-tangent-agent30.md) with the affine-stabilizer conjugacy in [binary-equality-symmetry-agent30.md](binary-equality-symmetry-agent30.md), an irreducible GF(16) model-II partition can have only an elementary abelian affine symmetry group of order 1, 2 or 4. In particular no nontrivial odd-order symmetry is possible for any vertical multiplicity.

## 1. Tangent bundles and their exact compatibility

The established odd multiplier theorem forces k=0, both tangent projection parameters positive, and every nonzero finite projection parameter zero. Put r=rho_0, so 1≤r≤7 and rho_infinity=8−r. Every base line y=t² has exactly r lifts, every base line x=t has exactly 8−r lifts, every finite nonzero-slope nonsecant of the parabola has exactly one lift, and every secant has none.

All horizontal (constant-z) blocks are the eight mandatory axis blocks through the trace-one origins, one at each such z. Indeed no constant-z block can occur in a trace-zero slice: an axis-parallel line meets the hole parabola, and a line in another direction intersects its distinct G-image. The 240 nonhole points in a trace-zero slice force exactly 240 transversals, leaving only 8 of the 248 blocks horizontal, all accounted for by the fixed origins. These arguments and the projection identity are given in the linked prior proof.

For each t∈F let D_t⊂E be the z-values at (t,t²) covered by the x-directed tangent bundle. Then |D_t|=r and the y-directed bundle covers E minus D_t there. Within a fixed projected line all lifts are parallel (otherwise they intersect in its inverse-image plane). Consequently their z-sets at the projected intersection (s,t²) are respectively

    D_t + A(t)(s+t),
    (E minus D_s) + B(s)(t²+s²).

Here A(0)=B(0)=0 by the axis condition. For nonzero t both A(t),B(t) are nonzero: a constant-z block outside the axes is impossible. By G-invariance D_gt=D_t, A(gt)=A(t)/g and B(gt)=B(t)/g². Thus the parameters

    alpha_t=t A(t), beta_t=t² B(t), D_t

are constant on each of the five nonzero multiplicative G-orbits. The entire pure tangent system is specified by D_0 and five triples (alpha,beta,D).

Set Delta=A(t)(s+t)+B(s)(t²+s²). At (s,t²) the two z-sets are automatically disjoint if T(Delta)=1, and for T(Delta)=0 they are disjoint iff D_t+Delta is a subset of D_s, equivalently D_t+Delta=D_s by equal cardinality. This is necessary and sufficient for all pure tangent blocks to be mutually disjoint: x-bundles with distinct y and y-bundles with distinct x already have disjoint projections.

In the cases t=0 or s=0 this condition reduces to

    T(alpha)=0 implies D+alpha=D_0,
    T(beta)=0 implies D_0+beta=D.

For t,s in the same nonzero orbit with s=g t, g∈G, g⁻²=g, hence Delta=(alpha+beta)(1+g). The condition is D+Delta=D for each trace-zero such Delta. For distinct orbit representatives t_i,t_j put u=g t_j/t_i, g∈G. The six directed intersection tests (both orientations) are exactly

    Delta=alpha_i(1+u)+beta_j(1+u⁻²);
    T(Delta)=0 implies D_i+Delta=D_j.

No geometric compatibility test has been relaxed here.

## 2. A much stronger obstruction than spatial exact cover

Represent F as GF(2)[X]/(X⁴+X+1), binary polynomial labels. Then G={1,6,7}, K={0,...,7}, E={8,...,15}. A mask d encodes the subset {8+i : bit i of d is one}. Translation in z by K and simultaneous coordinate squaring preserve H and the C3 invariance condition. Enumerating all 254 nonempty proper masks D_0 under these operations gives exactly 20 representative masks, listed below. No normalization on the other five triples is used.

For each D_0 enumerate all 1≤alpha,beta≤15 and masks D with the same population count as D_0. Retain exactly those satisfying the axis and same-orbit tests of Section 1. Construct the exact pair compatibility matrix for every pair of the five nonzero orbits, then enumerate every complete compatible tuple by intersecting the remaining domains at each depth. This only uses exact integer field arithmetic.

It is unnecessary to solve a spatial exact-cover problem. For every complete pure tuple, each projected nonsecant y=a x+b (a≠0, T(b/a²)=1) must admit some lift

    (x,a x+b,c x+e), c≠0.

Choose the least representative a in each of the five G-orbits and every one of its eight nonsecant intercepts b. This is exactly one representative of each of the 40 mixed projected-line orbits. Enumerate all 15·16 pairs (c,e), deleting those meeting either origin tangent bundle: at x=0, e must avoid E minus D_0; at y=0, c b/a+e must avoid D_0.

For each nonzero t, the line intersects the x-tangent base y=t² at x=(t²+b)/a. Its crossing value in the x-bundle coordinate is c x+e+(alpha_t/t)(x+t), which must avoid D_t. At x=t the y-bundle crossing value is c t+e+(beta_t/t²)(a t+b+t²), which must avoid E minus D_t. These are literal field evaluations. For the three t in each orbit, precompute the forbidden mask of trace-one x-bundle crossing values and the required mask of trace-one y-bundle values. A lift is compatible with that triple iff the forbidden mask is disjoint from D and the required mask is contained in D. Intersect the five compatibility bitsets to get the full set of individually possible lifts for that mixed orbit.

A necessary condition is that every one of the 40 mixed orbits has at least one such lift. This ignores possible intersections between distinct mixed lines, so its failure is already an obstruction. The exact enumeration below finds **zero** pure tuples passing this weaker condition.

## 3. Complete finite certificate

[Standalone C++20 checker](../sims/ModelIIC3Tangents30.cpp), exact blob d3344205191a6cb40650e9df159ca2a7f8fe7d49. Compile and run:

    g++ -O3 -std=c++20 ModelIIC3Tangents30.cpp -o c3
    ./c3

Optional half-open case-index ranges permit parallel replay. No search cutoff, random choice, external solver, numerical tolerance or SAT premise. The field table checks every nonzero inverse, the trace labels and order-three group. The five domains use one option list per D_0, pair bitsets, and exhaustive depth-five branching. Each mixed bitset has four 64-bit words (at most 240 candidate lifts). The only leaf rejection is a literal empty mixed-lift domain.

| D_0 mask (decimal) | r | single-orbit options | complete pure tuples | mixed-local survivors |
|---:|---:|---:|---:|---:|
| 1 | 1 | 327 | 200 | 0 |
| 3 | 2 | 1127 | 1420 | 0 |
| 5 | 2 | 1161 | 1840 | 0 |
| 7 | 3 | 2247 | 1400 | 0 |
| 15 | 4 | 2923 | 278524 | 0 |
| 20 | 2 | 1127 | 1420 | 0 |
| 21 | 3 | 2247 | 1400 | 0 |
| 23 | 4 | 2855 | 273744 | 0 |
| 28 | 3 | 2247 | 1400 | 0 |
| 29 | 4 | 2855 | 273744 | 0 |
| 31 | 5 | 2247 | 1400 | 0 |
| 60 | 4 | 2873 | 290254 | 0 |
| 61 | 5 | 2247 | 1400 | 0 |
| 63 | 6 | 1127 | 1420 | 0 |
| 85 | 4 | 2923 | 278924 | 0 |
| 86 | 4 | 2855 | 273744 | 0 |
| 87 | 5 | 2247 | 1400 | 0 |
| 95 | 6 | 1161 | 1840 | 0 |
| 125 | 6 | 1127 | 1420 | 0 |
| 127 | 7 | 327 | 200 | 0 |
| **Total** | | | **1687094** | **0** |

All 20 cases completed locally. The first empty domain always occurred among the first nine mixed representatives, but the checker tests all 40 if necessary. This strictly supersedes the earlier unfinished 1328-column/10816-row C3 spatial search: the obstruction arises before any mixed–mixed intersection needs testing.

## 4. Scope and next obligation

The old C5 exact-cover UNSAT and the new C3 complete exclusion cover the only prime odd divisors of |F*|=15. The previously established irreducible symmetry kernel is elementary abelian of order at most four. The affine multiplier image therefore is trivial by Cauchy's theorem and the conjugacy of an odd-order symmetry to a pure multiplier. The positive-k restrictions already proved still apply, in particular k1 is asymmetric. The separate [unrestricted Fourier-sign proof](modelii16-unrestricted-agent30.md) now excludes k12 altogether. Asymmetric k8, small positive k, k0 without odd symmetry, and model I are NOT excluded by this theorem.

The field and finite search are exact; the geometric reduction is analytic, not fully Lean-formalized. Independent mathematical/computational review and external priority are pending. No change to the original-solution count.


Update: the [unrestricted GF16 k8 proof](modelii16-half-unrestricted-agent30.md) eliminates all half-size candidates. The remaining GF16 counts are k=0,1,2,4.
