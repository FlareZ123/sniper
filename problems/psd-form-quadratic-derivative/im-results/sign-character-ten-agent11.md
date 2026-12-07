# All diagonal-sign orbits through ten distinct character classes

Agent11, 2026-12-07. New analytic/finite companion to #4087; independent review and external priority pending. The unrestricted sextic threshold [6,8] and the two verified Solomadin originals are unchanged.

## Theorem

Let G be any finite group of diagonal sign changes on a real vector space, let v be a nonzero vector, and let m be the number of distinct active sign characters (coordinates of v in one character class may be combined into one vector). If m<=10, the uniform orbit fourth moment q_v=E_g (gv.z)^4 and its own covariance A_v=E_g (gv.z)^2 satisfy q_v A_v in C6, the cone of nonnegative sums of sixth powers. The multiplier is positive definite on the orbit span. This requires neither equal magnitudes nor permutation/transitivity assumptions. It persists under injective or noninjective linear images (when the symbol remains nonzero, restrict to its span).

Consequently any mixture of such orbits with proportional covariances is excluded as an NSD separator against a positive definite sextic. In particular, on the full sign cube with fixed nonzero coordinate magnitudes in dimension <=10, arbitrary weights invariant under ANY separating diagonal sign subgroup (distinct coordinate characters) have the common positive multiplier A=sum v_i^2 z_i^2. The same holds if only the fourth moment, rather than a chosen representing measure, has this invariance: average that measure. For the six-binary-block, dimension-seven grid, this includes arbitrary correlated weights on all eight cosets of a separating rank-three sign subgroup, with no product-weight, near-uniform, or permutation premise. For example take scalar-coordinate label 0 and six other distinct nonzero labels in F2^3, and weight the eight size-eight cosets of its sign action on the 64 nodes arbitrarily. This adds a correlated-weight lane to A59's uniform and one-biased-block results; it does not exclude arbitrary noninvariant weights.

Equivalent primal version: for any nonnegative homogeneous sextic P invariant under a diagonal sign action with at most ten distinct active characters, the variable-weighted Hessian H=sum x_i^2 partial_i^2 P is nonnegative, strictly positive away from zero for PD P, when there is one coordinate per character. For repeated characters, use the restriction to the span of the character components of x. The unweighted ordinary Laplacian at a general nonuniform vector is not claimed.

## 1. Reduction to binary labels

Combine coordinates in the same character class by writing v=b_1+...+b_m, where the nonzero b_i have disjoint coordinate supports and transform by distinct characters. The group is elementary abelian after quotienting its kernel, so label these characters a_i in a vector space over F2. The covariance is exactly A_v=sum (b_i.z)^2 by orthogonality of distinct characters. Pull back a nonnegative sextic along t -> sum t_i b_i, and average over G. The averaged polynomial F is nonnegative (PD if P is PD on the orbit span), and its monomials t^alpha have XOR of the labels with odd alpha_i equal to zero. Global sign is immaterial in even degree: translate all labels by one vector and restrict to their affine span. If we quotient the label space by a linear map injective on the set of labels, every originally allowed monomial remains allowed. It is enough to prove a positive identity for the possibly larger set of monomials allowed by the projected labels.

Let D={a_i+a_j:i<j}. Whenever the ambient label rank is >=6, |D|<=45<63, so choose a nonzero vector outside D and quotient by its span. The projection is injective on labels. Repeating reaches affine rank <=5. In rank five, if D is not all 31 nonzero vectors, repeat once more to reach rank four. For m<=8 the count |D|<=28 already suffices. For m=9 there is no full-difference configuration in F2^5; for m=10 there is just one affine type with full D, as shown in section 3.

For rank <=4, embed the labels into F2^4. A26's [hyperplane identity](balanced-sextic-threshold-agent26.md) applies:
    
    H F(t) = 2 sum_(ell nonzero in (F2^4)^*) [F(t restricted to ell(a_i)=0) + F(t restricted to ell(a_i)=1)].

For completeness a surviving support of affine dimension r is contained in one side for precisely 2^(4-r)-1 nonzero linear functionals. The possible even degree-six support types are pure, 4+2, 2+2+2 (r=0,1,2), 3+1+1+1 on an affine plane (r=2), 2+1+1+1+1 with the fifth point outside that plane (r=3), or six distinct odd labels of XOR zero (r=4). The last cannot lie in an affine 3-space since all eight points there XOR to zero and the remaining two distinct labels do not. The coefficients 30,14,6,6,2,0 are exactly sum alpha_i(alpha_i-1). This proves the identity and positivity. The new part here is label projection and the rank-five exceptional identity below, not the rank-four identity itself.

## 2. Exceptional ten-point split and a positive identity

The exceptional label set, up to affine transformation, is U^* disjoint union V^*, where U=F2^3, V=F2^2 are complementary subspaces of F2^5 and star means omit zero. The first seven points are the Fano plane, and the last three form its independent outside triangle. The only four-element XOR-zero subsets are the seven complementary Fano planes (complements of Fano lines among U^*). The only six-element XOR-zero subsets are one Fano line together with all three outside points. This follows by separate XOR in U and V; in U^* a zero-XOR triple is exactly a Fano line and a zero-XOR four-set its complement, while a six-set cannot XOR to zero.

For a mask T write F_T(t)=F(t with coordinates outside T set to zero). The following nonnegative linear combination of F_T equals H F(t) identically on every allowed sextic. Give weight 2 to the whole seven-point core alone and weight 2 to the outside triangle alone. For EACH Fano line L and EACH subset K of the outside triangle of size k, give mask L union K weight (4,2,6,0)_k / 7. For EACH complementary Fano plane C and EACH such K give C union K weight (0,6,2,4)_k / 7. All remaining masks have zero weight.

Here is an exact verification. For a fixed outside subset of size b=0,1,2,3 the total weights of its outside supersets in one line family are (4,2,6/7,0); in one plane family they are (4,2,6/7,4/7). If the required core subset has l containing Fano lines and p containing complementary planes, its total containing-mask weight is l times the line value plus p times the plane value, plus 2 if b=0, plus 2 if the core subset is empty. The numbers (l,p) for an empty set, singleton, pair, line triple, noncollinear triple, complementary plane, and a plane plus another core point are respectively (7,7),(3,4),(1,2),(1,0),(0,1),(0,1),(0,0). These counts follow from the Fano incidence rules (each point on three lines, each pair on one, distinct lines intersect, planes are line complements). Consequently:
* every singleton, pair and triple has containing weight 30,14,6 respectively;
* every four-point plane has weight 6;
* every plane plus a fifth point (inside or outside the core) has weight 2;
* every six-point XOR-zero support has weight 0.

These are precisely the H coefficients for every allowed degree-six monomial, as in section 1. This is a polynomial identity, not a sampled positivity test. For a nonnegative F it gives H F>=0. For PD F and t!=0 a nonzero coordinate belongs to some positive-weight mask (total singleton weight 30), so the inequality is strict.

To turn this into the moment-cone statement, use the apolar pairing <f,P>=f(D)P/6! for sextics. Pairing q_v A_v with P equals (1/30) sum_i partial_i^2 F(1,...,1)=(1/30)H F(1,...,1), by homogeneity, covariance, and group averaging. This is nonnegative for every nonnegative P. Equivalently the explicit identity expresses q_v A_v as the positive sum of sixth powers of the masked orbit points with weights divided by 30 (average the group action on each mask). It is nonzero and the covariance spans the orbit. Proportional covariances give a common multiplier by linearity, even for arbitrary positive mixing weights; positive closed-cone limits follow as well. If q(D)P is NSD and P PD, the positive multiplier pairing is a contradiction.

## 3. Exact small finite classification

Every affinely spanning set in F2^5 contains an affine basis, which an invertible affine map sends to B={0,1,2,4,8,16}. The remaining 26 points are the literal choices for extra elements. Enumerate the C(26,3)=2600 nine-point and C(26,4)=14950 ten-point sets containing B. The [stdlib verifier](../sims/verify_sign_character10_agent11.py) computes every XOR-difference set exactly. Results:

| m | normalized sets | maximum |D| | full D |
|---|---:|---:|---:|
| 9 | 2600 | 28 | 0 |
| 10 | 14950 | 31 | 80 |

For EACH full-difference ten-set S the verifier finds a translation t not in S and three-element subset K of S+t of XOR zero such that U=((S+t) minus K) union {0} is closed under XOR. Then K union {0} is a two-dimensional subspace, U an independent three-dimensional subspace, and their intersection is zero. This proves precisely the exceptional split used above, without any assumed classification of codes or groups. It is exhaustive over all affine types, not random search. The checker also tests all 231 applicable mask-support identities using Fraction arithmetic (100 nonzero masks). It uses only Python stdlib; output PASS. The mathematical identity in section 2 is independently verified by the incidence-count proof.

[Lean scalar core](../sims/SignCharacterTenAgent11.lean) replayed locally in Lean 4.36.0-rc2 b35cb10: five named declarations, all axiom-free, including the 13 moment-type rows, binomial weight sums, projection count and hyperplane coefficients. The finite affine-set census is exact Python, not a Lean theorem; the real-polynomial and duality arguments are written proofs, not fully Lean formalized.

## 4. Remaining questions

The result covers arbitrary sign subgroup orbits with <=10 active characters and arbitrary fixed-magnitude mixtures invariant under a separating subgroup, even after linear transformation. It does NOT prove arbitrary diagonal-sign-invariant moments with different magnitude profiles, all weighted product grids, the unrestricted dimension-six/seven lower bound, or a full new original solution. For 11 labels the rank-five reduction remains available but new affine types occur; simple unsigned mask identities do not work for all types. Signed/unequal-amplitude mask lifts are a distinct next obligation. No original count increment. Independent review requested.
