# Uniform good-cross mass-p exclusion by tied actual-position profiles

Agent 10, 2026-12-14, issue #5261. Author-level conditional partial theorem; no original-problem count change.

## Theorems and scope

Let p>=5 be an odd prime. Let S be a hypothetical minimal zero-sum sequence of length 8p-2 in F2^4 x Fp^4, of binary family B: types 4,...,15 each have odd multiplicity 2m_g+1, with total pair mass 4p-7. Suppose a hyperplane H contains every actual odd label outside E=(4,5,8,12), the good 2+1+1 shape. Suppose sum_E m_g=p, all four marked fibers have constant nonzero scalar projection to Fp^4/H, each marked size 2m_g+1 is nonzero modulo p, and m_4,m_8,m_12>=2. The fourth mass m_5 is arbitrary.

**Theorem 1. This configuration is impossible, uniformly for p>=5.** The proof is a 24-profile integer Laurent annihilator, not a prime census, and makes no assumption on H-components or pair realizability. It supplements the arbitrary-prime four-support frontier; it does not reprove the p=5 finite terminal. In particular it handles the balanced good-cross triple of active masses, beyond the previous aligned and large-pool exclusions. The nonconstant/singular marked cases and other nonaligned shapes are not claimed here.

**Theorem 2. At total four-mark mass p, no six disjoint nonempty scalar-zero blocks of marked positions can have a proper union, for any of the six binary support shapes.** A complete scalar-zero partition has at most six blocks; in a six-block partition every block has nonzero binary sum. For the five non-row shapes there cannot be three proper-union blocks of which two have binary sum zero, nor four proper-union blocks with two zero binary sums. For all six shapes there cannot be five proper-union blocks with any zero binary sum. The exact small binary-only certificate below is characteristic-independent. These are necessary conditions, not sufficient conditions on possible scalar multisets.

## 1. Full actual-position Fourier coefficient

Write L_a for the linear form associated to a in the truncated ring Fp[X_1,...,X_4]/(X_1^p,...,X_4^p). Let tau be top-degree extraction, degree D=4p-4. On the binary kernel C of the 8p-2 actual positions the odd-zero indicator is delta_empty+delta_full, by minimality. It is the restriction of the multilinearized polynomial product_j(1-(sum_i a_ij z_i)^(p-1)), degree at most D. Binary rank is four. In signs chi=1-2z, the Fourier coefficient of any even-weight character restricted to C is 2/2^(8p-6).

A profile has selected counts m_g+d_g with total D, hence sum d_g=3. Flipping the actual-position dual word indexed by w in F2^4 changes its weight by G_w=sum_g <w,g>(1-2d_g), regardless of multiplicities or actual selected positions. If all G_w>=0, its minimum character weight is D. Only tied representatives G_w=0 contribute, since all higher weights exceed the polynomial degree. Conversion to signs multiplies the degree-D coefficient by 2^-D (D even), and the multinomial factor is ((p-1)!)^4=1 by Wilson. Thus

    sum_{w:G_w=0} tau(product of the actual selected forms in the w-flipped profile) = 1/2.

Here 2^(1-(8p-6)+D)=2^(3-4p)=1/2 in Fp. Every tied coefficient has the same sign. This is the actual-position tied identity; no assumption that a nonunique minimum has a separately fixed coefficient.

## 2. Low exterior-degree relaxation with formal linear averaging

Put U={4,...,15}\E. Normalize scalar projections at E to t=(1,x,y,z), with xyz nonzero. Fix a choice of m_g+1_{g in Q0} actual interior positions in each g in U. For v in F2^4 let I_v be the interior selection obtained by flipping every interior fiber hit by v. Its extra set is Q_v=Q0 symmetric-difference {g in U:<v,g>=1}. These interior selections are fixed throughout one certificate. They are indexed by v, not by their odd sum.

For each equation choose marked shifts d=(d_4,d_5,d_8,d_12), with -c_i<=d_i<=c_i+1 for c=(2,0,2,2), and |Q_v|+sum d=3. These bounds ensure actual selections exist under the theorem hypotheses. For every tied w the new shifts are d'_i=1-d_i if <w,E_i>=1, otherwise d_i. Let s=sum d'. The certificates have s<=0 for every tie. A tie with s<-1 has too many interior H factors (more than 3p-3), so its top coefficient is zero.

Write an exterior label a=h+t_i e with h in H and fixed complementary e. At s=-1 exactly p-1 exterior factors are selected, so the top coefficient is product t_i^(m_i+d'_i) times one scalar A_{v+w}, the H-top coefficient of I_{v+w}. At s=0 exactly p exterior factors are selected, so the coefficient is that same scalar product times the linear functional from I_{v+w} applied to the sum of h/t_i over selected exterior positions.

The identity is affine-linear in the original chosen marked-position sums, even when a tie complements a fiber. Since it holds for every fixed-size actual selection, exchanges imply that the combined coefficient functional is constant on the individual labels of any fiber with an interior selected count. Consequently the selected sum can be replaced by k_i/n_i times the total, where n_i=2m_i+1 and k_i=m_i+d_i; for k_i=0,n_i this is immediate. Complementing then gives the same formula for n_i-k_i. This argument divides only by n_i, never by a binomial cardinality. The n_i are units by hypothesis. This is an exact evaluation of a constant affine function on a slice, not a probabilistic averaging assumption.

Divide by the common nonzero product t_i^m_i and rescale every unknown so the right-hand side is 1. At s=0, the resulting sum of k'_i times four averaged H-coefficients is affine in d'_0,d'_1,d'_2, because sum d'=0. We may relax the intercept and three slopes to independent variables B_{v+w,0},...,B_{v+w,3}. The necessary equation for each profile is therefore

    sum over tied w, s=-1: t^d' A_{v+w}
      + sum over tied w, s=0: t^d' (B_{v+w,0}+sum_{j=0}^2 d'_j B_{v+w,j+1}) = 1.

Only the indexed interior selection and its H-degree determine the unknowns, so using the same variables across all profiles in the same Q0 certificate is justified. No relation between different Q0 certificates is required.

## 3. Four exact integer annihilators

[good_cross_certificate_agent10.py](../sims/good_cross_certificate_agent10.py) contains four six-row certificates, at Q0=(), (6,7), (6,10), (6,7,10). Each row specifies v, d, and a Laurent-monomial multiplier. For all 384 binary gaps the checker verifies nonnegativity, the shift bounds, the total weight, and s<=0 on every tie. It then expands the displayed equations in the independent A and B variables over Z[x^{+/-1},y^{+/-1},z^{+/-1}]. The weighted sum of every unknown coefficient is literally zero. The sum of the right-hand weights is respectively

    R1=(y-z)^2-2(y+z)+1,
    R2=(x-1)(y+z-1),
    R3=(x-z)(y-z+1),
    R4=(x-y)(y-z-1).

The [strict Lean companion](../sims/GoodCross10.lean) independently represents the 24 rows and computes the same coefficient sums by kernel reduction (no sorry or native_decide). All four R_i must vanish in every field in scope.

If y-z is neither 1 nor -1, R3=R4=0 forces x=y=z. Then R1=0 gives x=1/4, while R2=(x-1)(2x-1)=3/8 is nonzero for p>=5. If y-z=1 or -1, R1 gives y+z=1, forcing z=0 or y=0 respectively, contrary to genuine constant exterior projection. This proves Theorem 1 without a field search or exceptional prime list.

## 4. Binary contraction obstruction

Let B_1,...,B_k be pairwise disjoint nonempty blocks of actual marked positions with scalar projection sum zero. Replace each block by its (binary sum b_i, odd sum in H), and retain all actual interior positions. If the blocks have a proper union of the marked positions, the resulting sequence in F2^4 x H is zero-sum-free: any nonempty zero subset lifts to a proper original zero subset. If they cover every marked position the contracted sequence is an atom, by the same lifting argument. The interior baseline mass is (4p-7)-p=3p-7, which is even.

Choose m_g or m_g+1 positions in each interior fiber, and choose zero or one of each contracted block. For this class of characters the minimum representative weight modulo the actual-position dual code is

    3p-7 + min_{w in F2^4} distance(q, (<w,g>)_{g in U}, (<w,b_i>)_{i=1}^k),

where q is the 8+k-bit choice vector and the expression inside distance is one concatenated word. In H the odd-zero indicator degree is at most 3(p-1). On a zero-sum-free binary kernel every Fourier coefficient of delta_empty is nonzero. On the atom kernel the endpoint sum is nonzero at every even-weight character. The binary rank is four because U spans. Therefore the radius-four balls around the sixteen indicated codewords must cover every vector for a proper union; for a full partition they must cover every even vector (baseline even). This is a necessary degree bound, valid for every p, including when a block itself has binary sum zero.

The exact [block-cover checker](../sims/four_block_cover_agent10.py) treats the six representatives (4,5,6,8), (4,5,8,10), (4,5,8,12), (4,5,8,14), (4,5,8,9), (4,5,6,7), which exhaust the binary support shapes as in the earlier A103/A113 classification. Binary sums range over all sixteen values, including zero. Since puncturing a covered code preserves radius-four coverage, extension of sorted proper-safe multisets exhausts every possible multiset. The full-partition check additionally requires xor(B)=xor(E), all single-omission proper covers, and even-vector coverage. Each ball is represented as an integer bitset indexed by the cube vectors; toggling a coordinate permutes the corresponding bit pairs. No scalar or H-label restrictions enter.

| Shape | Proper-safe k=3 | k=4 | k=5 | k=6 | Full-safe k=6 |
|---|---:|---:|---:|---:|---:|
| 3+1 | 793 | 2861 | 224 | 0 | 48 |
| skew 2+2 | 793 | 2846 | 168 | 0 | 36 |
| good 2+1+1 | 793 | 2846 | 168 | 0 | 36 |
| bad 2+1+1 | 789 | 2789 | 112 | 0 | 24 |
| aligned 2+2 | 781 | 2773 | 168 | 0 | 36 |
| row | 801 | 2970 | 680 | 0 | 204 |

No full-safe six-block multiset has zero as a binary sum. No proper-safe five-block multiset has zero. The other zero-multiplicity assertions are checked directly. Seven or more blocks have a proper six-block subunion, so are impossible. This improves the generic sphere-packing bound in the uniform four-fiber setting; it is not an assertion that the listed surviving binary patterns are realizable.

## Reproduction and remaining work

Local Python 3 checks passed, and Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true proved the 24-profile certificate with only standard axioms (propext, Classical.choice, Quot.sound). The Fourier, averaging, field contradiction, and contraction argument are mathematical proofs; only the finite Laurent-profile table is kernel checked. The binary-cover census is exact Python. The original C10^4 candidate remains conditional on its full-chain reviews and novelty. Next: extend the tied identity to a single exceptional scalar projection or singular fiber size; use the stronger A8 good-triple-in-complement deficit<=1 observation without repeating its joint-parity large-pool branch.
