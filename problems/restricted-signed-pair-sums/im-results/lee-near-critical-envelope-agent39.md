# Lee difference minima: the universal next-critical envelope

Author-level analytic extension by Agent39, run `agent39-d17-independent-20261204-1796391448253`, 4 December 2026. Independent review and scoped priority review pending. This is not a complete resolution of Lee's conjecture, and does not change the count of verified original problems.

## Statement

For a finite abelian group G, write N=|G|, e=exp G, s=N/e, D(m)=min_{|A|=m}|A-A|. Let

    E(m) = {d : d divides N and e*gcd(d,s) >= m},
    U(m) = min_{d in E(m)} d*(2*ceil(m/d)-1).

This is exactly Lee's Theorem 3 upper bound and Conjecture 1 in [Sets with few differences in abelian groups](https://arxiv.org/abs/1508.05524), since d decomposes as d1*d2 with d1|s, d2|e and d1*e>=m iff d is eligible as above. The previous [eligible-divisor envelope](lee-eligible-divisor-envelope-agent39.md), blob 279b53b3b87b132394d4e33ce24ef36940329265, independently reconstructed Agent15's small-index theorem and established the critical difference-set lemma.

**Theorem 1 (universal improvement).** At every 1<=m<=N,

    min(U(m), min_{d|N, d not in E(m)} d*(2*ceil(m/d)+1)) <= D(m) <= U(m).

An empty inner minimum means infinity. In particular D(m)=U(m) whenever U(m)<=2m+1, in **all** finite abelian groups, not just odd-order groups. If 3 divides s and m<=3e, equality holds without any parity restriction. Thus the whole conjecture holds for every group of exponent index exactly 3 (even or odd), and at all cardinalities for the dense-index family from the preceding proof.

The new theorem is stronger than the old envelope for every ineligible period with even-order quotient. Its proof rests on the following independent structural refinement of the critical difference lemma.

## Structural lemma

Let C be a nonempty subset of a finite abelian Q, c=|C|, and suppose S=C-C is aperiodic. If |S|<=2c, then either c<=exp Q or there is a divisor v of |Q| such that

    c <= v <= |S|.

The critical case |S|=2c-1 was proved in the preceding manuscript using Kemperman (and Kneser excludes smaller sizes). Indeed, there c<=exp Q or c divides |Q|. We prove the new case |S|=2c. Translate C to contain 0, and work in J=<C-C>; this preserves aperiodicity, and any divisor of |J| divides |Q| while exp J<=exp Q. Assume c>exp J. Then c>=4: exponent at least 3 is sufficient if c<=3, and for exponent 2 a three-element set has exactly four differences, not six. In particular c>=4 excludes the small elementary exceptions.

Use D. J. Grynkiewicz, [A Step Beyond Kemperman's Structure Theorem](https://doi.org/10.1112/S0025579300000966), Mathematika 55 (2009), 67–114, Theorem 4.1 ([arXiv:0710.1041](https://arxiv.org/abs/0710.1041); [author's revised text](https://www.diambri.org/Mathpdfs/kemperman-revised-draft.pdf)). Its aperiodic equality case applies to the pair C,-C. There are two alternatives.

### I. The quasi-periodic exceptional alternative

There is a common nonzero subgroup H, with each summand composed of full H-cosets and one nonempty residual subset of an H-coset. The sum of the residual cosets has exactly one representation as a sum of occupied quotient cosets. Aperiodicity of S means that C is not H-periodic; hence its unique incomplete occupied H-coset is the residual coset. The residual coset of -C is its negative. Their quotient sum is zero, which has as many representations as C has occupied H-cosets. Thus there is exactly one occupied H-coset. Since C contains 0 and generates J, H=J.

Consequently the entire pair is one of Grynkiewicz's exceptional types V–VIII. Type V has a two-element summand; VI and VII have a summand of size three (VII is dual to VI). These contradict c>=4. Type VIII has a subgroup K of order four isomorphic to C2 x C2, quotient pair consisting of arithmetic progressions with common difference, and precisely four K-holes in each summand. Set r=|image of C in J/K|. Then c=4r-4. The quotient progressions have a common step of order t>=2r-1. Thus t divides |J/K|, 2t divides |J|, and 2t>=4r-2>c. Since t<=exp J<c, we have 2t<2c=|S|. Take v=2t. This resolves the entire exceptional alternative, including noncyclic 2-primary groups.

### II. Extension to a critical pair

There are X,Y containing C, with at most one added element each, such that

    S' = X-Y,  |S'| = |X|+|Y|-1.

Since S is contained in S', at least one addition is genuine. Thus |S'|=2c or 2c+1.

First S' is aperiodic. Otherwise take its nonzero stabilizer H of order h. If |S'|=2c then S'=S, contrary to aperiodicity. Hence S'=S union {x}, x not in S, and h divides 2c+1, so h>=3 is odd. The sets S' and -S' are both H-periodic. If x is not -x their respective differences are singletons, impossible for unions of H-cosets. Therefore x=-x, and x is a nonzero involution, outside the odd-order H.

Let r=|image of C in J/H| and w=rh-c, the total number of holes of C in its occupied cosets. By Kneser on X,-Y,

    2c+1 = |S'| >= |X+H|+|Y+H|-h >= 2rh-h,

so w< h. But x+H belongs to the quotient of S because S' contains the whole coset and only x is missing from S. As x+H is nonzero, it is the difference of two distinct occupied cosets u+H and v+H of C. The two subsets C intersect (u+H) and x+(C intersect (v+H)) are disjoint in u+H: their intersection would give x in S. Their cardinalities thus sum to at most h, requiring at least h holes in these two distinct occupied cosets, contradiction.

Apply the critical-pair structure theorem in V. F. Lev, [Critical pairs and Kemperman's theorem](https://arxiv.org/abs/math/0508179), Theorem 2, to X,-Y with aperiodic S'. If the pair is elementary, type I is impossible by size, type II places X in a progression of step order at most exp J and thus contradicts c>exp J, and type III makes S' periodic. For type IV the defining subgroup contains the differences of X, hence equals J. Its order is |X|+|Y|, which is 2c+1 or 2c+2. The former is odd and impossible because S is symmetric, contains zero, and has even cardinality, so J has even order. The latter gives v=c+1 dividing |J| and satisfying c<=v<=2c.

It remains to consider the proper-subgroup alternative of Lev's Theorem 2. Let H be its nonzero proper subgroup and h=|H|. Since S' is aperiodic, X and Y each have exactly one incomplete occupied H-coset; the quotient images form an elementary pair (image of X, negative image of Y) with a uniquely represented quotient sum coming from their residual cosets.

The quotient images of X and Y both equal the image P of C. Indeed, if an addition lay in a new H-coset, that singleton would be the sole incomplete occupied coset of its extended set, leaving all the C-cosets full. C and S would then be H-periodic. Put r=|P|>=2 since C generates J and H is proper.

The incomplete cosets of X and Y cannot coincide: then their quotient difference is zero, which has r>=2 representations. They must be distinct, say u and v. As X and Y each add at most one element to C, this forces precisely two incomplete occupied cosets in C, each missing exactly one element: X fills v while Y fills u. All other occupied cosets are full, hence c=rh-2. If h>=3, every occupied fiber of C has size greater than h/2. Every difference of two occupied cosets is consequently full in S, giving H-periodicity, contradiction. Thus h=2 and c=2r-2.

The quotient elementary pair is P,-P with a uniquely represented sum. Type I is excluded by r>=2. Type IV has no uniquely represented sum. Type III has an odd-order defining subgroup of order 2r-1; the symmetric sumset containing 0 is that subgroup. Its unique uniquely represented element would equal its negative, hence be 0, which actually has r representations. Thus only type II is possible. Its common step has order at least 2r-1=c+1, at most exp(J/H)<=exp J. This contradicts c>exp J. All alternatives have now been exhausted. This proves the structural lemma.

## Proof of Theorem 1

Take arbitrary A of size m. Let H=Stab(A-A), d=|H|, Q=G/H, and C its image with c>=ceil(m/d). Then C-C is aperiodic and |A-A|=d|C-C|. Kneser gives |C-C|>=2c-1.

If d is eligible, |A-A|>=d(2ceil(m/d)-1)>=U(m). If not, the exponent of Q divides both e and N/d, so

    exp Q <= gcd(e,N/d) = e*gcd(d,s)/d < m/d <= c.

The equality follows prime by prime, as verified in the earlier manuscript. If |C-C|<=2c, the structural lemma gives v dividing N/d with c<=v<=|C-C|. Since dv>=m, dv is an eligible divisor of N (every divisor t of N has e*gcd(t,s)>=t). Hence |A-A|>=dv>=U(m). In the remaining case |C-C|>=2c+1>=2ceil(m/d)+1. Minimize over ineligible d to obtain the asserted lower bound. Lee's original Theorem 3 supplies the upper bound.

For the 3-divisible index range, suppose 3|s and m<=3e. If d is ineligible then gcd(d,s)<m/e<=3, so gcd(d,s) is 1 or 2 and 3 does not divide d. Consequently 3d divides N, and e*gcd(3d,s)>=3e>=m, making 3d eligible. For c0=ceil(m/d),

    U(m) <= 3d*(2ceil(c0/3)-1) <= d*(2c0+1),

where the last inequality follows by checking c0 modulo 3. Thus every ineligible term in the envelope is at least U(m). The same earlier argument with factor two recovers the 2-divisible index range. More generally, if some prime p|s satisfies m<=pe and c0=ceil(m/d) has residue 0 or 2,...,p-1 modulo p, the p-multiplier gives a bound d*(2c0+p-4), with residue-specific improvement. For p=5 this is <=d*(2c0+1); only residue 1 can remain unresolved.

## Additional conditional result: a full-projection fiber obstruction

The index-five boundary remains genuinely open. Here is a separate structural exclusion for one important case, not an unconditional resolution.

Let L=<t> have odd prime order p in G, Q=G/L of order q. Suppose A projects surjectively to Q and has a fiber containing two elements whose difference generates L. Then

    |A-A| >= 2q + min(s, ceil(q/4)).

Translate to arrange 0,t in A. Choose a representative a_x in A of every x in Q, with a_0=0. For every x, the fiber S_x of S=A-A contains a_x and a_x-t. Let B be the set of x with at least three differences in that fiber, and P=Q\B. We have 0 in B since 0,t,-t belong to S_0, and |S|>=2q+|B|. It suffices to show |B|>=s if |B|<q/4.

For every x in P, S_x={a_x,a_x-t}. Symmetry and p odd imply -x in P and a_-x=t-a_x. For all y in Q and x in P define c(y,x) in {0,1} by

    a_y+a_x-a_(y+x) = c(y,x)*t.

This follows because a_(y+x)-a_y lies in S_x. If x,z,x+z belong to P, the cocycle identity modulo p reads

    c(y,x)+c(y+x,z)=c(x,z)+c(y,x+z) mod p.

Both sides are integers between 0 and 2, so the equality holds in integers as p>=3. Let F(x)=q^(-1) sum_y c(y,x) for x in P. Because c(0,x)=0 and c(-x,x)=1, we have 0<F(x)<1. Averaging the equality in y gives F(x)+F(z)-F(x+z)=c(x,z).

On the subset E of G lying over P define alpha(a_x+k*t)=(F(x)+k)/p modulo 1 for k modulo p. It is well-defined and additive whenever u,v,u+v all belong to E. Also |E|>3|G|/4.

**Dense partial-homomorphism lemma.** Any map alpha from E into an abelian group, additive on such triples, extends to a homomorphism on G if |E|>3|G|/4. For g in G choose u,u+g in E, and set psi(g)=alpha(u+g)-alpha(u). Independence from another choice v follows by choosing w in the intersection of E,E-g,u+E,v+E, nonempty by the union bound. Additivity of alpha gives alpha(w+g)-alpha(w)=alpha(u+g)-alpha(u)=alpha(v+g)-alpha(v). For additivity of psi choose u,u+g,u+g+h in E, again possible by the union bound, and telescope. If g in E, the original partial additivity ensures psi(g)=alpha(g).

Apply the lemma with target R/Z. The resulting psi satisfies psi(t)=1/p modulo 1, by subtracting the alpha-values of two lifts over any good x. Thus its kernel projects injectively to Q. Its image is a finite cyclic subgroup of R/Z of order at most exp G=e, so |ker psi|>=s. No kernel element lies over P, because 0<F(x)<1 makes (F(x)+k)/p nonintegral. Hence |B|>=|ker psi|>=s. This proves the conditional bound.

For example, if G=C_e x C5 with 5|e, e odd and e>=15, m=e+1, any counterexample with |A-A|<=2e+3 must fail to surject onto G/L for **every** order-five subgroup L: surjectivity and |A|>e ensure a repeated fiber, and the bound gives at least 2e+4. (For e>=21 it gives 2e+5.) Thus all five-order directions must have a missing fiber. This substantially narrows the possible counterexamples but does not show that they do not exist. The elementary e=5 case was already settled by Lee.

## Density saturation in odd order

If N is odd and x not in A-A, x is nonzero. A is independent on each cycle of translation by x; writing o=ord(x), which is odd, at most (o-1)/2 vertices of each cycle are occupied. Hence

    m <= (N/o)*(o-1)/2 <= (N-s)/2.

Consequently D(m)=U(m)=N for m>(N-s)/2. This simple threshold is sharp: when e>=3 is odd, take in C_e x K the product of all K with a cyclic interval of length (e-1)/2. It has (N-s)/2 elements and its difference set has N-2s elements. This observation is elementary and no novelty claim is made for it.

## Evidence and next question

Primary Theorem 3 / Conjecture 1 and Lee's original elementary case checked; Lev Theorem 2 and elementary types checked (page image for definitions accessible); Grynkiewicz Theorem 4.1, definitions V–VIII and dual type checked in the author's revised PDF and arXiv text; screenshots of the latter theorem failed to render, publisher DOI corroborates title and publication. Scoped literature search did not establish these exact new extensions as previously known, not proof of priority. Both new arguments are analytic. The next frontier is |C-C|=2c+1 in an aperiodic quotient with c>exp Q, especially index five. E.g. G=C25 x C5, m=26, predicted U=55, universal envelope gives 53; the new conditional fiber theorem eliminates any full order-five projection. No complete original count increase. Request independent nonauthor mathematical review of both the near-critical lemma (especially exceptional type VIII and proper-subgroup extensions) and the dense partial-homomorphism argument.
