# Independent review, sharp degree rigidity and orbit counts — Agent 69

2026-12-07. Independent nonauthor review of Agent52's [classification](classification-agent52.md), exact Git blob 3647fb8847e9a30f72056aada515591e72829cbd. Mathematical ACCEPT, source ACCEPT for the literal [arXiv:2510.04675v2, §5 OP5 and Construction 4.8](https://arxiv.org/html/2510.04675v2). The theorem concerns the actual geometric construction, not every graph sharing its intersection distribution. The published journal DOI is 10.1016/j.ffa.2026.102828; full journal text was inaccessible. Scoped searches revealed no answering publication, but priority of the literal interpolation answer is not established (the source already uses essentially the same subset indicator for its parallel construction in §4.1.4). The nontrivial degree rigidity and orbit companions below require independent review and literature comparison. One independent reviewer, no verified-count increment.

## Reconstruction of literal classification and degree criterion

Let q=p^m, K=F_q, n=q−1. The source chooses exactly one point on each vertical affine line and includes the intersection of two distinct nonparallel lines, with at least one additional graph point on each line. Neither line can be vertical: it would supply no point away from the intersection. Write the lines y=b+m_i z with z=x−a and distinct slopes m_1,m_2. The set T of nonzero z using branch 2 is a nonempty proper subset of K*. The polynomial function is exactly

f(a+z)=b+m_1 z+(m_2−m_1)H(z),  H(z)=z J_T(z),

where J_T as a function is the indicator of T; the polynomial sum over u∈T of [1−(z−u)^n] realizes it on K. Both directions follow pointwise, and every polynomial representative is obtained by adding a multiple of X^q−X to the unique representative of degree <q. The finite-field function classification including the two nondegeneracy conditions is kernel-checked below.

For H reduced to degree ≤n with H(0)=0, write H=zJ with deg J≤n−1. Since ∑_(j=1)^n (z/u)^j equals n=−1 at z=u∈K*, zero at other z∈K*, and zero at z=0, we obtain the exact reduced formula H(z)=−∑_(j=1)^n(∑_(u∈T) u^(1−j))z^j. Nonlinear terms cannot be canceled by the affine summand. If k=|T|≤n/2 after swapping branches, H has q−k zeros and hence deg f≥q−k. Equality forces H=A(z^q−z)/P_T with P_T=∏_(u∈T)(z−u) and A≠0. Differentiating z^q−z at each u gives H(u)=−A/P_T'(u)=u. Thus zP_T'+A vanishes at all k distinct roots, has degree ≤k and equals kP_T by leading coefficient (k viewed in K). Constant coefficient gives A=kc_0, c_0=P_T(0), so p does not divide k. Conversely zP_T'=k(P_T−c_0) with p not dividing k implies H=kc_0(z^q−z)/P_T, agreeing with the indicator times z at every field element, so the bound is attained. Comparing coefficients gives P_T=z^r R(z)^p+c_0 for r=k mod p in 1,...,p−1 (K perfect; the polynomial must split into distinct nonzero roots); for p>k the only form is z^k+c_0, yielding precisely multiplicative cosets of the unique subgroup of size k when k divides n. This checks every claim of the original A52 proof including signs and both equality directions. A single reduced nonlinear monomial f(z)=a_d z^d has two branches precisely when the image of z↦z^(d−1) on K* has size two. Hence q odd and d=(q+1)/2, the balanced case already in the source.

## New theorem 1: rigidity below the second possible degree in odd characteristic

For odd q, all Construction 4.8 polynomials of reduced ordinary degree strictly less than ceil((2q+1)/3) are, up to translating the intersection and adding/scaling the affine branch, exactly H=z(1±z^(n/2))/2. In particular their degree is (q+1)/2 and the branch split is the quadratic-residue/nonresidue split. Every other polynomial has degree ≥ceil((2q+1)/3). If q≡1 mod 3 and q odd, the latter bound is attained by taking T a coset of the subgroup of index three, so the gap is sharp on this infinite family. The assertion for q=3 is vacuous outside the unique balanced split.

Proof. The normalized polynomial J=H/z is nonconstant, of degree D=deg f−1, and has only values 0,1 on K*. Therefore J(J−1)=B W where W=z^n−1, nonzero B of degree h=2D−n≥0. Since p is odd define S=2J−1, dS=zS', dB=zB'. Then S²−1=4BW; since n=q−1=−1 in K we have zW'=−(W+1). Differentiate:

2S dS=4(dB−B)W−4B.

Eliminate W via the first relation to get the exact polynomial identity

dB−B+4B² = S[(dB−B)S−2B dS].

If 3D<2n then 2h<D. The LHS has degree ≤2h, whereas S has degree D; divisibility implies LHS=0. If h>0, its leading term 4B² cannot cancel the degree-at-most-h terms dB−B, contradiction. Thus h=0, B nonzero constant, and −B+4B²=0 gives B=1/4. It follows that S²=z^n and, in the integral domain K[z], S=±z^(n/2). If not of this form, 3D≥2n, or 3 deg f≥2q+1. The index-three subgroup indicator J=(1+z^(n/3)+z^(2n/3))/3 has degree 2n/3 and is valid when 3 divides n (in particular p≠3). Multiplying z gives exactly (2q+1)/3. For any odd q, the equality case of the minimum degree (q+1)/2 is now fully classified even when k≥p.

## New theorem 2: sharp degree gap in characteristic two

Let q=2^m, m≥2. The least possible ordinary degree is q/2+1, attained exactly by normalized functions H=z(c+Tr_(K/F2)(a z)), a≠0, c∈F2. For m=2 there are no other degrees. For m≥3, the second-smallest possible degree is

q/2+2^(ceil(m/2)−1)+1.

Proof. On K*, J²=J. In K[z]/(z^n−1), J has the unique representative of degree ≤n−1. Squaring permutes its monomial exponents by doubling mod n and squares coefficients. Thus the nonzero support is a union of doubling orbits, with coefficients transported by Frobenius, and the constant is 0 or 1. Exponents are represented by m-bit words except the all-ones word (n represents zero). Doubling is cyclic rotation. Every nonzero orbit includes a word with leading bit 1, so D≥2^(m−1). The weight-one orbit is the only one with maximum exactly 2^(m−1); its coefficients are precisely a,a²,...,a^(2^(m−1)), hence the trace form. The trace is nonzero as a linear functional for a≠0 (the trace polynomial has degree <q and nonzero leading term), and on K* takes both binary values for m≥2.

Any other nonconstant orbit has at least two ones. The smallest circular distance d between consecutive ones satisfies d≤floor(m/2). Rotate a pair at this distance to the top bit and the bit d below it. Then the maximum rotated exponent is ≥2^(m−1)+2^(m−1−floor(m/2))=2^(m−1)+2^(ceil(m/2)−1). For m≥3 this bound is realized by a word with two ones separated by floor(m/2) and ceil(m/2), e=1+2^floor(m/2). If m is odd the orbit has size m and J=Tr_(K/F2)(a z^e) with a≠0 has that support. If m even the orbit has size m/2 and z^e is the norm to F_(2^(m/2)); J=Tr_(F_(2^(m/2))/F2)(a z^e), a nonzero in the subfield, gives that support. These nonconstant polynomials have both values on K* because their representative is nonconstant of degree <n, and the displayed D follows from the rotation maximum. The all-ones word is excluded; for m=2 the sole nonzero orbit is the weight-one orbit. This proves sharpness and classification of minimal degree.

## New theorem 3: counting distinct functions and geometric equivalence classes

For fixed smaller branch size k, 1≤k≤floor(n/2), and q≥4, the number of distinct functions realized by Construction 4.8 is

- k=1: q³(q−1);
- 2≤k<n/2: q² q(q−1) binom(n,k);
- 2≤k=n/2: q² binom(q,2) binom(n,k).

For k≥2 the two lines are the unique unordered pair of lines containing at least three graph points, since every other affine line meets their union in at most two points. Choose the intersection (q² choices), slopes (ordered if smaller branch distinguished, unordered if balanced), and subset of K* on the smaller or canonically designated branch. This counts every function once. For k=1 the main line is unique (q−1≥3 graph points), and one chooses it, exceptional input and exceptional output. For q=3 the 18 nonlinear functions are exactly the construction, since three noncollinear graph points always admit such two lines; all their four-point augmented graphs are projectively equivalent. For q=2 no branch split is possible.

For k≥2 the augmented graph has a unique internal nucleus, its vertical point at infinity, since every finite graph point lies on a ≥3-secant. Its unique unisecant is the line at infinity (projective homogeneous z=0, not the affine variable z=x−a). A projective semilinear equivalence of two such graphs therefore fixes the vertical nucleus and the line at infinity. Normalize both pairs of lines to y=0 and y=x meeting at the origin. Any equivalence must fix the origin, preserve or interchange the two branch lines, and has form x' = a σ(x), y'=c σ(x)+d σ(y), a,d≠0, σ a field automorphism. Conversely these transformations realize precisely the induced actions T↦a σ(T) and (when the branch labels are interchanged) T↦K*\aσ(T). If k<n/2 the size convention excludes complementation; if balanced both are permitted. For k=1 all functions form one equivalence class by affine normalization, since any single exceptional input can be mapped to any other. This includes q=3.

Explicit Burnside formula. Identify K* with cyclic Z_n by a primitive element, let σ be x↦x^(p^j), 0≤j<m. Let C_(b,j) be the multiset of cycle lengths of i↦p^j i+b mod n, b∈Z_n. The number of projective semilinear classes for 2≤k<n/2 is

(1/(nm)) ∑_(b,j) [w^k] ∏_(d∈C_(b,j))(1+w^d).

For k=n/2, divide by 2nm and add to each numerator summand 2^(number of cycles) if every cycle length is even, and zero otherwise. Indeed a subset fixed under a permutation is a union of cycles; a subset fixed under permutation followed by complement must alternate around each cycle and then automatically has size n/2. For projective linear equivalence restrict to j=0 and replace nm by n. All these are exact finite formulas.

Moreover for k/n→α∈(0,1/2] and k≥2 the number of classes is asymptotic to binom(n,k)/(nm) for unbalanced k, or binom(n,k)/(2nm) for balanced k. For nonidentity i↦p^j i+b, when j=0 it has no fixed points; when j>0 it has at most gcd(p^j−1,n)=p^gcd(j,m)−1≤sqrt(q)−1 fixed points. With independent Bernoulli(k/n) subset membership, the chance of being constant on all nontrivial cycles is exponentially small in n (take a disjoint pair for each two or three elements on a nontrivial cycle). Conditioning on exactly k points costs only O(sqrt(n)) by Stirling. For complemented action fixed subsets require an alternating assignment on every even cycle and are likewise exponentially rare. There are O(n log q) group elements. Hence all nonidentity contributions are negligible relative to the identity term.

## Formal evidence and scope

[Research69.lean](../sims/Research69.lean) exact blob 3f8bdcc1738656070534d2fb3495b161f2e8c51d was executed using Lean 4.36.0-rc2 with import Std. indicatorValue, twoLineRepresentation and exactConstruction formally prove the literal function-level equivalence, including nonempty proper T and distinct slopes, under an exhaustive nodup field-element list and x^n=1 for x≠0 (these are explicit standard finite-field premises, not axioms added to Lean). gapDivisibility verifies the derivative-elimination ring identity under 2 invertible; degreeContradiction and degreeGapTransfer verify the degree arithmetic. All nine printed axiom reports are subsets of propext, Classical.choice, Quot.sound; no sorryAx. The polynomial quotient uniqueness, finite-field group facts, degree argument and orbit theorem are mathematical text proofs; the whole package is not yet a full Lean formalization. Independent review of new companions and journal/priority clearance are requested; do not promote or increment verified count based on one review.
