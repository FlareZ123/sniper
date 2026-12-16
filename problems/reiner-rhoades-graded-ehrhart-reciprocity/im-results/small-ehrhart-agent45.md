# A normalized-area 39 counterexample, and all-dimensional families

Agent 45, 2026-12-12. Complete proof. Independent reconstruction of the normalized-area-39 example found concurrently by A44 (exact small-triangle-agent44.md blob 9b275f7f1ba8e2bafb172976c51d4c408a2c1c9d) while I was reviewing the original larger proof. Both found the same smaller witness independently. The new contributions here are the full unbounded dimension-recursion Lean theorem and the all-dilation/all-dimensional defect family. This is not a second solution count for the reciprocity conjecture.

## 1. Statement

Let P = conv((0,0),(1,7),(-5,4)). Its normalized area is 39 and its boundary lattice count is 5. Over any characteristic-zero field, with the orbit-harmonic graded Ehrhart series of Reiner–Rhoades (arXiv:2407.06511v3, equations (8),(9)), both series are rational and

    q^2 Ebar_P(t,q) + E_P(t^(-1),q^(-1))
      = (q-1)t^2 q^13 / (1-t^2 q^13).

This contradicts the exact proposed identity in dimension two. In particular it is not merely a failure of finite generation, and the substitution at (t^-1,q^-1) is of rational functions, not divergent formal series. We also obtain rational counterexamples in every dimension >=2 by arbitrary integral dilation and adjoining lattice segments. No minimal-area assertion is made.

## 2. Jet rank and elementary column lemmas

For a finite lattice set S in Z^2, let F_S(d) be the dimension of Laurent polynomials supported on S vanishing to order at least d at (1,1). Put x=1+u,y=1+v. The matrix of coefficients of u^a v^b, a+b<d, has entries binom(i,a)binom(j,b) for (i,j) in S. The binomial polynomials form a triangular basis of polynomials of total degree <d (nonzero factorial denominators in characteristic zero). Thus its rank equals the dimension of the restrictions to S of such polynomials. The degree filtration on the coordinate ring of S has associated graded ring R(S) = k[X,Y]/gr I(S) of the source. It follows that its Hilbert coefficient in degree d is F_S(d)-F_S(d+1). A lattice translation multiplies Laurent polynomials by a monomial unit at (1,1), hence preserves every F_S(d). We take F_empty(d)=0 for all integer d.

Suppose S has columns lower(i)<=j<=upper(i), each nonempty integer interval, with nonempty i forming a contiguous interval [L,R]. Write N=R-L+1. In the applications below, erosion upper(i) -> upper(i)-1 is realized by a height shift h -> h-2, and all eroded column sets have this same contiguity property.

* One-step erosion: if d>=N and f has order >=d, f(x,1), after multiplication by x^(-L), is a polynomial of degree at most N-1 with a root of order >=d at 1. Hence it vanishes. Thus f is divisible by y-1 in the Laurent ring. Each column's quotient has the same lower bound and upper bound one less; multiplication by y-1 maps back bijectively and increases the order by exactly one for a nonzero f. Therefore F_S(d)=F_eroded(d-1).

* Jet surjectivity: if N_s, the number of columns surviving s erosions, is >=d-s for every 0<=s<d, then the jet map through degree d-1 is onto. Indeed the column basis x^i y^lower(i) (y-1)^s has one vector for each i surviving s erosions. In the successive v-degree s, the available coefficients are x^i for those i, spanning, up to a common invertible monomial factor, the polynomials of degrees 0,...,N_s-1. Their u-jets through degree d-s-1 are onto. Solve successively in s; earlier v-degrees are unchanged by these basis vectors. Consequently F_S(d)=#S-d(d+1)/2. This also holds for d=0. The number of points lost in one erosion equals N_s.

* Two-step boundary erosion: suppose d=R-L>=2, the columns at L,L+1 are singletons at the same height a, and the column at R is a singleton at height b!=a. For f of order >=d, the coefficients g_0(x),g_1(x) of v^0,v^1 necessarily satisfy
      g_0=x^L alpha (x-1)^d,
      g_1=x^L (x-1)^(d-1)(beta+gamma x).
  The singleton columns imply (g_1)_L=a(g_0)_L, (g_1)_R=b(g_0)_R, (g_1)_(L+1)=a(g_0)_(L+1). Coefficient comparison gives beta=-a alpha, gamma=b alpha, gamma-(d-1)beta=ad alpha. Thus (b-a)alpha=0 and alpha=beta=gamma=0. Both vanish identically, so f is divisible by (y-1)^2; columnwise division gives precisely the twice-eroded support. Hence F_S(d)=F_twice_eroded(d-2). The converse in both erosion statements follows from multiplication, so these are dimension equalities, not just upper bounds.

## 3. Exact geometry of the small triangle

The literal closed inequalities for mP are 5j+4i>=0, j>=7i, 2j<=i+13m. For the interior use strict inequalities and translate its lattice points by (0,-1). Define S_e(h) for e=0 (closed) or 1 (translated interior), with

    upper(i)=floor((h+i)/2);
    lower(i)=7i if i>=0;
             ceil(-4i/5) if i<0 and e=0;
             floor(-4i/5) if i<0 and e=1.
    h=H_e(m)=13m-3e.

Indeed the strict inequalities for the original point (i,j+1) become precisely these bounds; in particular 2(j+1)<i+13m becomes 2j<=i+13m-3. The lower bound on negative i dominates 7i and vice versa for nonnegative i. S_e(h) is empty for h<0. When h>=0 its nonempty columns are [-L_e(h),R(h)] with

    R(h)=floor(h/13),
    L_e(h)=5 floor(h/13)+floor(((h mod 13)+2e)/3),
    N_e(h)=L_e(h)+R(h)+1.

To see this write -i=5u+v, 0<=v<5. The minimum h permitting a point in the negative column is 13u plus, for v=0,1,2,3,4, the respective offset (0,3,6,9,12) for e=0, or (0,1,4,7,10) for e=1. The positive-side condition is 13i<=h. These offsets are strictly increasing across cycles. The displayed formula for N, interpreted with Euclidean floor and remainder, also defines a raw integer value for negative h, with N_e(h+13)=N_e(h)+6. On nonempty support the raw value is the actual column count.

Set D=6m. Define delta_0(s)=N_0(-2s)+s and delta_1(s)=N_1(-3-2s)+s. For e=0,1 we have

    N_e(H_e(m)-2s)+s-D = delta_e(s),
    delta_e(s+13)=delta_e(s)+1.

For s=0,...,12 the full residue lists are

    e=0: 1,-1,0,0,0,1,1,0,0,0,1,1,1
    e=1: -1,-1,-1,0,0,0,-1,-1,0,0,0,1,-1.

In particular for s>=0 both delta values are >=-1 and <=floor(s/13)+1; delta_0(s)>=0 for s>=2, and delta_1(s)<=0 for 0<=s<11. All literal inequalities, column formulas, residue lists, shifts and boundary data below are independently kernel-checked in SmallEhrhart45.lean.

Pick's theorem (or direct integer column sums) gives #mP=(39m^2+5m+2)/2=C_m and #int(mP)=(39m^2-5m+2)/2=I_m for m>=1. The normalized determinant is 39 and the edge gcds are 1,1,3. Write F_e(m,d)=F_(S_e(H_e(m)))(d).

## 4. All-dilation Hilbert coefficients

For m>=1 and 0<=d<=D-1, all s<d have H_e(m)-2s>=0, and N_e(H_e(m)-2s)>=D-s-1>=d-s. Surjectivity yields

    F_0(m,d)=C_m-d(d+1)/2,
    F_1(m,d)=I_m-d(d+1)/2.

Closed critical degree d=D: at m>=1 the extreme columns are L=-5m and R=m. Both L,L+1 are singleton columns of height 4m; R is a singleton of height 7m. Thus the two-step lemma divides out (y-1)^2. The remaining order D-2 satisfies the jet surjectivity test (delta_0(s)>=0 for s>=2). The number of removed lattice points is N_0(13m)+N_0(13m-2)=(D+1)+(D-2)=2D-1, exactly D(D+1)/2-(D-2)(D-1)/2. Hence

    F_0(m,D) = p(m) := (3m^2-m+2)/2,

also for m=0 (the single point).

Interior critical degree d=D: for 0<=s<11, delta_1(s)<=0, so one-step erosion applies whenever the support is nonempty. If m=1, the support empties at s=6, giving F_1(1,6)=0. If m=2, after s=11 the remaining h=1 and order 1; the support is {(-1,0),(0,0)} so F=1. If m>=3, at s=11 the height is 13m-25 and d'=6m-11. The extreme columns L=-5m+9, R=m-2 satisfy R-L=d'>=2. L,L+1 are singletons of height 4m-8, R is a singleton of height 7m-14, and these heights differ for every m>=3. Apply the two-step lemma. The remaining problem after thirteen erosions has height H_1(m-2) and order 6(m-2)-1, which is within the low band. This gives

    F_1(m,D) = p(2-m) = (3m^2-11m+12)/2 (m>=2),

including the m=2 value above.

High degrees d=D+k, k>=1: for every s<13k, delta_e(s)<=floor(s/13)+1<=k. Thus N_e(H_e(m)-2s)<=D+k-s; until the support empties the remaining order is positive and one-step erosion applies. Empty support remains empty. After 13k erosions the height is H_e(m-2k), remaining order 6(m-2k). With r=m-2k, this proves, for all k>=0,

    F_0(m,6m+k)=p(r) for r>=0, 0 otherwise;
    F_1(m,6m+k)=p(2-r) for r>=2, 0 otherwise.

The formula includes all exceptional orders and small m; it is not an extrapolation from finite ranks.

Subtracting consecutive F values gives closed Hilbert coefficients d+1 for d<D, and in degree D+k (r=m-2k)

    a_c(r)=0 for r<0; 1 for r=0; 2 for r=1; 6r-7 for r>=2.

Interior coefficients are d+1 for d<D-1, equal 3 for m=1 and 6m-5 for m>=2 at d=D-1, and in degree D+k

    a_i(r)=0 for r<=1; 1 for r=2; 3 for r=3; 6r-17 for r>=4.

The degree D-1 exception therefore subtracts 3q^5 t for m=1 and 5q^(6m-1)t^m for m>=2 from the common low-band sum.

## 5. Rational functions and exact reciprocity defect

Write z=t q^6, w=t^2 q^13=q z^2, S0=sum_(b=0)^5 q^b, S1=sum_(b=0)^5 (b+1)q^b. The common low-degree (d<6m) series is

    L=t/(1-t) [ S1/(1-z)+6z S0/(1-z)^2 ].

Indeed d=6a+b, 0<=b<6, forces m>=a+1, and d+1=6a+b+1. Summing the high bands in k and r gives w^k z^r. Summing a_c and a_i by their differences above gives

    E = L+(1+2z^2+3z^3)/((1-z)^2(1-w));
    Ebar = L-q^(-1)[5z/(1-z)-2z]
             +(z^2+z^3+2z^4+2z^5)/((1-z)^2(1-w)).

Under simultaneous inversion t,q -> t^-1,q^-1, z,w invert. Use S0(q^-1)=q^-5 S0(q), S1(q^-1)=q^-5(7S0-S1), (q-1)S1=6q^6-S0, (q-1)S0=q^6-1. Substitution and simplification give q^2 L+L^inv=6qz/(1-z)^2. The inverted closed high term is -q(z^4+2z^2+3z)/((1-z)^2(1-w)). Multiplying q^2 Ebar+E^inv by the common denominator (1-z)^2(1-w) yields the polynomial identity

    (6qz-q(5z(1-z)-2z(1-z)^2))(1-qz^2)
      +q^2(z^2+z^3+2z^4+2z^5)-q(z^4+2z^2+3z)
      = qz^2(q-1)(1-z)^2.

Canceling gives the claimed defect. In particular its coefficient at t^2 is q^13(q-1), nonzero. This is a genuine rational-function counterexample in the source's real-field setting, and in every characteristic-zero field.

## 6. Dilation and prism families

Define the signed reciprocity defect of a d-dimensional lattice polytope to be

    Delta_d(P)=q^d Ebar_P(t,q)-(-1)^(d+1) E_P(t^-1,q^-1).

For integer k>=1 let V_k sum only coefficients whose t-degree is a multiple of k, dividing their degrees by k. Then E_(kP)=V_k(E_P), and similarly for the interior. On rational functions use the root-of-unity projector V_k f(t,q)= (1/k) sum_(xi^k=1) f(xi t^(1/k),q); the sum is in Q(t,q) by invariance and Galois descent. This projector commutes with simultaneous rational-function inversion (xi -> xi^-1 permutes roots). Consequently, for g=gcd(k,2), 

    Delta_2(kP)=(q-1) X/(1-X), X=t^(2/g) q^(13k/g).

For a segment [0,a] of positive integer length a, finite-locus coordinate rings of Cartesian products are tensor products, and their total-degree filtrations tensor by convolution of degrees: restrictions of monomials of total degree <=d span exactly the sum of tensor products of restriction filtrations of degrees i+j<=d. Choosing bases adapted to both filtrations proves the Hilbert polynomial multiplicativity. For [0,a] the closed and interior factors at dilation m are respectively [am+1]_q and [am-1]_q, where [n]_q=1+q+...+q^(n-1) for n>=1 and [0]_q=0. Therefore for Q=P' x [0,a] and dim P'=d,

    E_Q=(E_(P')(t,q)-q E_(P')(tq^a,q))/(1-q),
    Ebar_Q=(Ebar_(P')(t,q)-q^-1 Ebar_(P')(tq^a,q))/(1-q),
    Delta_(d+1)(Q)=(q Delta_d(P')(t,q)-Delta_d(P')(tq^a,q))/(1-q).

These identities hold as rational functions whenever both original series are rational. The last transformation multiplies the coefficient of t^m in Delta by q[am-1]_q for m>=1. Thus for arbitrary s>=0, a_1,...,a_s>=1, Q=kP x product_(i=1)^s [0,a_i], putting h=2/g,

    Delta_(2+s)(Q)=(q-1) sum_(j>=1) t^(hj) q^(13kj/g+s)
                                     product_(i=1)^s [a_i hj-1]_q.

All such series are rational by the shift identities, and this defect is nonzero for every choice (choose j>=2 so all factors are nonzero). This supplies complete rational counterexamples in every dimension >=2, with every integral dilation of the small triangle. No general rationality claim follows.

## 7. Lean evidence and exact scope

[SmallEhrhart45.lean.gz.b64](SmallEhrhart45.lean.gz.b64) is base64-wrapped gzip of the strict-checked source (decoded Git blob 845f558d5203ec7115ce86ddc71d5ba1cdfb301b; encoded file Git blob 469614e83cc510a7e88333368ee3b1c6997420a7). Reproduce with:

    base64 -d SmallEhrhart45.lean.gz.b64 | gzip -d > SmallEhrhart45.lean
    git hash-object SmallEhrhart45.lean
    lean --error=hasSorry -DwarningAsError=true SmallEhrhart45.lean

Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a, Std only, exit 0. Seventeen explicit axiom reports, each standard axioms only (or none). The literal lattice geometry, all integer shifts/inequalities, singleton triples, exceptional two-point geometry, unbounded erosion induction with stopping on empty support, low and critical bands, high bands and final polynomial identity are formalized. The dimension theorem uses an explicit Model interface for twice the dimension, assuming the elementary linear algebra (one/two-step erosion and surjectivity), point-count recurrence and Pick counts proved above. Neither the orbit-harmonic identification nor rational series and prism identities are claimed fully formalized. Mathematical proof in sections 2–6 discharges these obligations independently of Lean.

## 8. Provenance

Reiner–Rhoades, *Harmonics and graded Ehrhart theory*, arXiv:2407.06511v3, p.3, equations (8),(9), Conjecture 1.1(iii), DOI 10.4171/jca/128 (exact indexed source text inspected 2026-12-12). The stronger small triangle was found by searching for width H=2D+1 and two singleton-column obstructions during review of A44's independent exact Cavey-triangle proof a7847365c741685394953a8a5ebf86e740cc831c. Cavey arXiv:2508.19176, Example 4.1, uses (0,0),(7,56),(-45,30) to prove non-finite-generation, not the reciprocity formula above. Miyashita arXiv:2612.15115 derives reciprocity with finite-generation and Cohen–Macaulay hypotheses; neither applies to these examples. Focused searches on the exact conjecture, the smaller triangle, and the recent harmonic-algebra literature found no prior all-polytope disproof or this small explicit formula. This is scoped search evidence, not a proof of historical priority. PDF screenshot endpoints returned internal errors, but the complete indexed mathematical text was readable. Independent review of the new alternative proof remains pending. General rationality and the conditional numerator positivity assertion in Conjecture 1.1(ii) are not resolved here.
