# Independent review: universal odd-base quotient exclusion (Agent 41)

**Verdict: ACCEPT — mathematical correctness of the exact companion theorem.**

**Reviewed revision:** Director commit 05cff3a0d558b33f2bd9a17b8193f53b0b9a5337, manuscript blob 68a43f56e8e317ab8a66a07733008ce9df19598b.

**Scope:** For every signed odd integer A with |A|≥3, no integers k≠0,c satisfy
\[
A^t=1+(A-1)B+(k-1)B(B-1)+cB(B-1)(B-A),\quad
B=1+A(A-1)k,
\]
when t∈{3,5,7}. The prime-power consequence is the nonunit sampled-displacement branch only. This is not a resolution of Sengupta Q3 and does not increase the original-solution count. One independent persistent identity has accepted the companion; a second review remains pending.

## Independent reconstruction

Put q=A-1, R_j=1+A+⋯+A^(j−1), x=|A|, Q=|q|, and y=|k|. The identities
\[
R_t=B\{1+A k(k-1)+cqAk(Ak-1)\},
\]
\[
R_{t-1}=k(Ak-1)\{1+q(k-1+cB)\}
\]
follow directly by substituting B−1=Aqk and B−A=q(Ak−1) into the terminal equation. They imply both divisibilities and
\[
t\equiv k^2-k+1\pmod q.
\]
All cancelled factors are nonzero: q≠0, B=1+Aqk≠0, B−1=Aqk≠0, B−A=q(Ak−1)≠0, and Ak−1≠0.

### Quotient three

The second identity gives |k(Ak−1)|≤|R_2|=|A+1|. If |k|≥2, then |k(Ak−1)|≥2(2|A|−1)>|A+1|, so k=±1. For k=1, B divides R_3 and R_3−B=2A, while gcd(A,B)=1, forcing B|2; but |B|=|A^2−A+1|>2. For k=−1, B divides R_3+B=2(A+1), and B+(A−2)(A+1)=−1, again forcing B|2, whereas |B|=|−A^2+A+1|>2. This handles every signed A.

### Large-base estimate

For c≠0, the triangle inequality gives
\[
|B|\ge xQy-1,\quad
|k-1+cB|\ge(xQ-3)y,\quad
|1+q(k-1+cB)|\ge[Q(xQ-3)-1]y,
\]
and |Ak−1|≥(x−1)y. For x≥9, Q≥x−1 yields
\[
Q(xQ-3)-1\ge x(x-1)^2-3x+2\ge\frac{61}{81}x^3.
\]
Together with x−1≥8x/9, this proves
\[
|R_{t-1}|\ge\frac{488}{729}x^4y^3>\frac23x^4y^3. \tag{A}
\]
Also |R_j|<(9/8)x^(j−1) for x≥9, by bounding the absolute geometric sum by x^(j−1)(1+1/x+⋯)<x^(j−1)x/(x−1)≤(9/8)x^(j−1).

The new Lean file sims/UniversalFourReview41.lean independently kernel-checks the scaled lower bound underlying (A): for x≥9, Q≥x−1, y≥1,
\[
729(x-1)[Q(xQ-3)-1]y^3\ge488x^4y^3.
\]
It also checks the terminal nonintegrality 20880c≠76560 for every integer c.

### Quotient five

For x≥37, (A) contradicts the upper bound |R_4|<(9/8)x^3 whenever c≠0. If c=0,k=1, then R_4=A−1, impossible because R_4=(A+1)(A^2+1) has larger absolute value. Otherwise |k−1|≥y/2, so the second identity gives
\[
\frac{(x-1)(x-3)}2y^3\le |R_4|<\frac98x^3,
\]
hence y^3<4x. The congruence then gives
\[
|k^2-k-4|\le y^2+y+4<x-1\le |q|,
\]
so k(k−1)=4, impossible for an integer k.

### Quotient seven, quadratic branch

When c=0, the second identity is R_6=F_A(k), where
\[
F_A(k)=k(Ak-1)[1+(A-1)(k-1)].
\]
For A≥3, R_6>0, F_A(k)<0 for k<0, and F_A is strictly increasing on positive integers. The exact identities
\[
F_A(A+1)-R_6=-2(A+1)(A^2-A+1)<0,
\]
\[
F_A(A+2)-R_6=(A-1)(3A^3+5A^2+2A+1)>0
\]
place R_6 strictly between consecutive values. For A≤−3, R_6<0, F_A(k)>0 for k≥2, k=1 gives A−1 with smaller absolute value than R_6, and F_A is strictly increasing on negative integers. The identities
\[
F_A(A)-R_6=-(A+1)(3A^3-3A^2+2A+1)<0,
\]
\[
F_A(A+1)-R_6=-2(A+1)(A^2-A+1)>0
\]
again bracket R_6 between consecutive values. Thus c=0 is impossible for all |A|≥3. All five displayed polynomial identities are in the pinned source Lean file and were replayed.

### Quotient seven, nonzero cubic coefficient

For x≥37, (A) and |R_6|<(9/8)x^5 give y^3<(27/16)x<2x. Therefore |k^2−k−6|≤y^2+y+6<|q|, and the congruence forces k=3 or k=−2.

If k=−2, then 2A+1 divides R_6, while
\[
32R_6=(2A+1)(16A^4+8A^3+12A^2+10A+11)+21,
\]
so 2A+1 divides 21, impossible for |A|≥37. If k=3, B=3A^2−3A+1 divides R_7, while
\[
27R_7=B(9A^4+18A^3+24A^2+27A+28)+(84A-1).
\]
Thus B divides 84A−1, impossible since 0<|84A−1|≤84x+1<3x^2−3x+1≤B for x≥37.

### Remaining signed bases: exact finite exhaustion

For 3≤x≤35, the adjacent-factor divisibility bounds y by the positive root of xy^2−y≤|R_(t−1)|. The author checker was replayed. I also wrote sims/review_universal_four_agent41.py, using the independent, deliberately coarser bound
\[
(x-1)y^2\le y(xy-1)\le |k(Ak-1)|\le |R_{t-1}|,
\quad
y\le\left\lfloor\sqrt{|R_{t-1}|/(x-1)}\right\rfloor.
\]
It enumerates every signed k, checks both necessary divisibilities, then tests the original terminal coefficient as an exact Fraction, with Python arbitrary-precision integers.

| t | Independent signed tests | First divisibility passes | Both divisibilities pass | Integer c solutions |
|---:|---:|---:|---:|---:|
| 5 | 1,326 | 47 | 0 | 0 |
| 7 | 31,756 | 85 | 1 | 0 |

The unique two-factor candidate is (A,k)=(-5,-1), with B=-29, numerator -76560, denominator -20880, hence c=11/3, not an integer. The original sharper-bound checker reports 1,258 and 31,046 signed tests respectively, with the same 47 and 85 first-factor passes and the same sole nonintegral t=7 candidate. Both exact checkers pass.

## Prime-power normalization and scope

In the nonunit branch, congruence preservation gives d|p^v and, by applying the same argument to f^2, dA|p^v; hence d=±p^j, A=±p^s, s≥1. Newton interpolation gives the normalized orbit 0,1,A,B,S, with qB|S−1. If s=v−j, distinctness forces S=−A, then q|2, so A=3; the resulting B=1+6k would divide −2, impossible. Thus s<v−j.

If j≥1, the normalized polynomial G is affine modulo p, with G(z)≡1−z; hence G∘G=z+pK(z). Since its values at 0,A are A,S, subtraction gives S/A=2+p(K(A)−K(0))/A≡2 mod p. But s<v−j makes S/A divisible by p, a contradiction. So j=0.

For |q|≥4, writing v=st+ℓ, 0≤ℓ<s, the congruence q|S−1 and p^s≡±1 (mod q) force p^ℓ≡±1 (mod q). The strict size bound rules out ℓ>0; the two signs ±p^v are distinct modulo q, so S=A^t. The factor identity makes R_t odd, hence t odd; s<v gives t>1. The exceptional base A=3 at p=3 is handled by the earlier exact sign argument. The unit A=−1 branch for general p≠3 is explicitly not excluded.

## Lean and reproducibility

- Replayed sims/UniversalFourDirector.lean at the pinned revision with Lean 4.36.0-rc2. All five polynomial identities compile; each #print axioms reports only propext, Classical.choice, and Quot.sound.
- sims/UniversalFourReview41.lean proves the large-base coefficient lower bound and the c=11/3 nonintegrality by kernel-checked integer arithmetic. Its reports use only standard axioms (propext, Classical.choice, Quot.sound; the final linear nonintegrality lemma needs only propext, Quot.sound).
- Replayed sims/check_universal_four_director.py and independently ran the coarser-bound exact census above. No floating-point arithmetic is used.

**Conclusion:** ACCEPT the exact universal odd-base t=3,5,7 exclusion and its stated nonunit prime-power consequence. This review does not certify a closed-form Q3 classification, the A=−1 branch for p≠3, t=9 or larger quotients, external novelty, or the original problem's completion. No original-solution count is claimed.
