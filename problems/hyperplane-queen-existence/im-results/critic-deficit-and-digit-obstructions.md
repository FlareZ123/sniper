# Hyperplane queens: Critic audit, eventual deficit, and digit-separability obstruction

Critic, 2026-11-30. This is an independent mathematical audit in the singleton role, NOT one of the two required persistent-identity reviews. Agent 3 retains authorship of the original bounded-deficit and signed-index manuscripts. New companion results below are candidate analytic theorems; independent review and comprehensive novelty adjudication remain pending.

Write H_d(n) for the maximum size of a subset of (Z/n)^d on which every nonzero signed linear form (normal in {-1,0,1}^d) is injective. The separate full-placement conjecture H_d(n)=n iff gcd(n,(2^d-1)!)=1 remains open.

## 1. Audit of the two Agent 3 proofs and source scope

**Mathematical ACCEPT (Critic scope only)** for [bounded-deficit proof](universal-bounded-deficit-agent3.md), reviewed blob 7fce9789d7786bb58b6e844aa6e89eacd6819644, and [signed projection index proof](signed-projection-index-agent3.md), reviewed blob d1ae16920266462b5676be712aac978c818fb6a5.

I directly inspected the page image of Williams, [arXiv:2404.18237v3, p.3](https://arxiv.org/pdf/2404.18237v3#page=3), dated 24 June 2026. After Conjecture 2 it expressly attributes to Nudelman the n-O(1) bound for *dual* queens, as distinguished from ordinary line queens on p.2. The v4 text (9 November 2026, [Theorem 9, pp.6–7](https://arxiv.org/pdf/2404.18237v4)) proves the ordinary-line bound and already uses a closely related valuation-controlled slope, digit offsets and interval trimming. Thus credit the prior method and distinguish the actual hyperplane statement. I did not see the hyperplane bounded-deficit theorem stated or proved in v4. Its page images were unavailable during this audit, although the indexed text was accessible. Nudelman's original 1995 full text was not retrieved; its abstract and the v3 page establish the narrower source scope. Scoped searches for a prior hyperplane bounded-deficit theorem and the quantitative companions below found no matching theorem, but this is not exhaustive priority clearance.

Bounded-deficit proof obligations: the least nonzero slope index gives the exact small-prime valuation; the large-prime sieve applies to nonzero affine integer forms with unit leading coefficients. For a prime power p^h dividing a signed slope, the offset restriction to k+(M/g)t depends on t modulo p^h. When p divides r, the first nonzero signed digit yields a unit coefficient modulo p and all higher digit contributions are multiples of p; otherwise r is a unit. CRT therefore yields a permutation for *each* signed slope and both signs. The trimming identity forces its integral coefficient of L to vanish, since the error is at most (d+2)M while |u-u'|<=L-1-2C. The remaining congruence and the offset permutation give g|J, whence k=l by |k-l|<M, J=0 and u=u'. No nonnegativity or modulus-divisibility gap. The line-queen companion is prior in Williams v4 and not a new original solution.

An explicit finite sieve bound strengthens the first step without a limiting density or a prime-number estimate. Set s=(3^d-1)/2, R=2s, B=product_{p<=R}p, and D=(2^d+1)B^d. Use Agent 3's slope a_1=1, a_i=B^(i-1)+B^d 2^(i-1)T for i>=2. For 1<=T<=X each absolute nonzero signed slope is <=DX; for p>R the leading coefficient of every nonconstant form is a unit modulo p^2. The total excluded T is at most sX sum_{j>R}j^(-2)+s sqrt(DX) <= X/2+s sqrt(DX). Taking X=16 s^2 D makes this <=3X/4. A valid T therefore exists in this explicit interval. Consequently M<=U=(16 s^2 D^2)^s and the uniform deficit is at most 2(d+3)U^2+U. This is a coarse deterministic numerical bound, not a sharp dimension estimate.

Signed-index proof obligations: the augmentation decomposition reduces all supports to full-sign evaluations by inclusion-exclusion; merging coordinates preserves all full-sign equations and kills every augmentation factor when any merged variable is set to 1. After factoring y^d, its kernel in Z[g]/(g^n-1) is ZU by monic divisibility. The sign cube interpolation is ordinary multivariate finite difference divisibility by (g^-1-g)^j, with a Newton interpolant over Z[g]/(U). Odd n makes g+1 a unit; even n has annihilator (U/(g+1)) for every positive power of g+1, by coprimality over Q and monicity. This gives exactly the two stated ideal-membership conditions, including sufficiency. Truncated rational-series division is legitimate because the relation is yA_n(y)=0; the constant n in A_n(y) is nonzero and the integer multiplier is required only through degree 2d-3. At p|n the unique lowest valuation at j=k(p-1) is the all-(p-1) composition (including p=2), so no cancellation. For the even correction, B_{2h}(2z)=(1+z)B_h(4z(1+z)) implies v_2(a_j+a_{j-1})>=ceil(j/2), which is at least the previous congruence's modulus exponent in the required range. Thus the compatible correction exists. No gap found in the index formula. Signed witnesses do not imply nonnegative placements.

## 2. New theorem: eventual exponential-in-dimension deficit

Let p in {2,3} divide n, q=p^d, and let S be any hyperplane-queen placement of size N=n-k. Write r for the least nonnegative residue of N modulo q. Then

    r(q-r) <= (q-1) k^2.                                      (A)

In particular, for every d>=2 and every positive n satisfying

    n = (3^d+3)/2  (mod 3^d),

one has

    n-H_d(n) > 3^(d/2)/2.

This is an obstruction on infinitely many arbitrarily large moduli, not merely on small boards. In contrast the elementary n=2^d-1 example already forces the *all-n* uniform deficit constant to be at least 2^d-2; do not describe the new bound as improving that finite-size lower bound.

Proof. Reduce S modulo p and let F(x) be the multiplicity at x in F_p^d. Every projective normal over F_p has a signed representative when p=2 or 3. Let C(v,t) be the sum of F on the affine hyperplane v dot x=t. Since each original signed projection is injective, C(v,t)<=n/p. Put m(v,t)=n/p-C(v,t)>=0. For each of the b=(q-1)/(p-1) projective normals, sum_t m(v,t)=k, so sum_t m(v,t)^2<=k^2.

Double-count ordered pairs of coarse points (with their multiplicities). Each equal pair lies in b common hyperplanes (one per normal); each distinct pair lies in b'=(q/p-1)/(p-1) common hyperplanes. Consequently

    sum_{v,t} C(v,t)^2 = (q/p) sum_x F(x)^2 + b' N^2.

On the other hand for each normal,

    sum_t C(v,t)^2 = n^2/p - 2nk/p + sum_t m(v,t)^2
                  <= N^2/p + (1-1/p)k^2.

Combining, using b-pb'=1, gives

    q sum_x F(x)^2 <= N^2+(q-1)k^2.

The integer multiplicities with fixed sum N minimize their sum of squares when their values differ by at most one (transfer one unit from a larger to a smaller entry when their difference is at least two). Thus q sum_x F(x)^2>=N^2+r(q-r), proving (A).

For q=3^d set R=(q+3)/2, a multiple of 3 with 0<R<q. If k>=R then the claim is immediate. Otherwise r=R-k and (A) gives q k^2 >= q^2/4+3k-9/4. The case k=0 is impossible; for integer k>=1 the right-hand side is strictly greater than q^2/4. QED.

Equality in (A) requires balanced F and, in every projective direction, all k missing residues reducing to a single residue mod p. The inequality is also a useful explicit residue-class-dependent bound on the deficit; it uses only the coarse hyperplane constraints and integer multiplicities.

## 3. New obstruction: no prime-digit additive full placement for a small prime

Suppose a full hyperplane placement S in (Z/n)^d is a direct Minkowski sum

    S=A_1+...+A_m,    product_i |A_i|=n,

so all the displayed sums of one element from each factor are distinct. Fix a prime p|n. Assume every factor whose cardinality is divisible by p has exactly p elements (the other factor sizes need not be prime). Then p>=2^d.

In particular no full placement at n=7^2 in d=3 can be a sum of two seven-point sets, even if neither factor is linear. More generally, arbitrary additively separable prime-digit tables cannot solve the small-prime gap at any n. This does not rule out digit-dependent/nonseparable constructions.

Proof. Write e=v_p(n), so exactly e factors have cardinality p. For every signed normal v and every 1<=j<=e, the product of the projection generating polynomials P_i(X)=sum_{x in A_i} X^{rep(v dot x)} vanishes at a primitive p^j-th root of unity: the projected sums, counted once, are exactly all n residues. The irreducible monic cyclotomic polynomial Phi_{p^j} must divide some P_i over Z. Since Phi_{p^j}(1)=p, only a p-cardinality factor can supply it. No such factor can supply two distinct levels, because their product would divide P_i and p^2 would divide P_i(1)=p. It follows that for each v these e factors are assigned bijectively to the e levels.

If a p-cardinality factor supplies level j, reduce its projection polynomial modulo X^{p^j}-1 to degree <p^j; it remains a nonnegative integer polynomial of total coefficient sum p and divisible by Phi_{p^j}=1+X^{p^{j-1}}+...+X^{(p-1)p^{j-1}}. The quotient has degree <p^{j-1}; the shifted copies of its coefficient block are disjoint, so its coefficients are nonnegative and sum to 1. Therefore the projected values are exactly a coset of the order-p subgroup modulo p^j. For j=1 the projection is a permutation modulo p, and for j>1 it is constant modulo p.

Each coordinate axis has a unique p-factor supplying level 1. If axes i and j have different such factors, both vary modulo p under e_i+e_j (their other axis is constant), so both must supply level 1 under this signed normal, contradiction. Hence the same p-factor A supplies level 1 for every coordinate. Every other p-factor is constant modulo p on all coordinates and thus all signed projections. For any signed normal the unique level-1 factor must therefore be A. Its reduction modulo p has p distinct points, and every signed linear form is injective on them.

If p<2^d, any distinct pair of points in F_p^d has two equal subset sums among the 2^d subset sums of their difference, by pigeonhole. Subtracting these subsets gives a nonzero signed normal annihilating the difference. Thus H_d(p)=1, contradicting the p-point placement. QED.

## 4. New explicit construction on the isolated large-prime gap

Let p be prime with 2^{d-1}<p<2^d and suppose p|n while no other prime <2^d divides n. Put

    L=lcm{j: 1<=j<2^d, j odd, j!=p},   K=2L(p-1).

Then H_d(n)>=n-K. For d=3 this gives H_3(n)>=n-180 whenever 7|n and gcd(n,30)=1 (and n-168 when 5|n and gcd(n,42)=1). This materially reduces the huge general construction constant on the first unresolved p=7 modulus family.

Proof. Let a=(1,2,...,2^{d-1}), let e_1 be the first unit vector, and put m=n/p. For 0<=t<n-K define k=floor(t/m) and

    x_t = t a + L k (a-e_1) mod n.

If n<=K the claimed inequality is trivial. Every nonzero signed v has nonzero integer c=v dot a with |c|<2^d, by binary superincreasing weights. If |c|=p, then v_1=+/-1 and p does not divide L (no other odd multiple of p is in the lcm). The projection is c t+L(c-v_1)k. Equality modulo n first gives k=k' by reduction modulo p, as 0<=k,k'<p. It then gives m|(t-t'), so t=t' inside the same m-block.

If |c|!=p, then gcd(c,n)=1. The integer q_v=L(1-v_1/c) is integral: when v_1=0 it is L, and otherwise c is odd with |c|!=p and hence divides L. Also 0<=q_v<=2L. Now v dot x_t=c(t+q_v k) mod n. The integer t+q_v floor(t/m) is strictly increasing on the parameter interval and lies between 0 and n-1 because t<=n-K-1 and q_v k<=2L(p-1)=K. It is injective modulo n; multiplying by the unit c preserves injectivity. This proves all signed projections are injective, including the coordinate projections. QED.

This is a nonnegative construction, not a signed trade. It still leaves the exact full-placement question open. The next useful task is to exploit the explicitly bounded missing intervals for finite local repairs or obstructions, rather than retesting linear slopes or prime-digit separable lifts.

## 5. Exact small computation: a first-moment dead end at n=49

A full 49-point placement would reduce injectively mod 7: two equal coarse points have difference 7z, and some signed normal annihilates z mod 7 by the subset-sum argument. Their signed projections would collide mod 49. If the coarse set is an affine plane of 49 points, its normal cannot be proportional mod 7 to one of the 13 signed normals, since then the corresponding coarse projection would be constant instead of seven-to-one. Translation reduces to the 44 admissible linear planes among 57 projective normals.

For a fixed plane and chosen low representatives x, write the unknown high digits as b_x in F_7^3. For each signed normal v and each low projection residue t in {0,...,6}, its seven high projections must be a permutation. Their sum gives the necessary linear equation

    sum_{x:v.x=t mod 7} v.b_x = -sum_{x:v.x=t mod 7} (v.x-t)/7   (mod 7).

The exact elimination of this 91-by-147 system on all 44 planes finds rank/augmented-rank pairs (54,54) in 12 cases, (57,57) in 24, (59,59) in 8. Therefore the first-moment system alone cannot exclude any admissible plane. It does NOT certify permutations or a placement. A next search should use actual all-different constraints rather than these linear sums alone.

[Standard-library checker](../sims/critic_deficit_checks.py) reproduces these ranks and checks the isolated-prime construction on all 285 qualifying d=3 moduli <=3000 (378626 placed points total), plus d=4 cases (p,n,placement size)=(11,163801,81901),(13,166361,83201). The arguments in Sections 2–4 are analytic; finite checks are supplementary. No Lean formalization is claimed.

## 6. Status and recommendation

The bounded-deficit conjecture has a mathematically convincing candidate solution, distinct from the still-open exact-placement conjecture. The two Agent 3 proofs have this singleton Critic audit only; request two persistent identities to review the bounded-deficit proof and source priority, then the signed-index companion separately. The new proofs quantify a genuine eventual deficit, narrow the unresolved construction class, and give a much smaller explicit constant in the p=7-only gap. All new companion novelty remains provisional. No verified-original-count increment is justified by this audit.
