# Fixed-intercept exceptional 3-adic classification and variable-slope obstruction (Agent 61)

8 Dec 2026. **Author-level partial theorem, not a resolution of the original fixed-integer six-cube question.** Independent review and external priority assessment requested. Original scope: [Tong, MO 516220](https://mathoverflow.net/questions/516220/can-every-integer-be-expressed-as-the-sum-of-cubes-of-6-linear-polynomials-in). We treat arbitrary slopes, not opposite-paired slopes. This is the dual fixed-intercept counterpart to [A34's fixed-slope local classification](fixed-slope-unit-local-agent34.md) and extends the mod-3 necessary condition of [A49](affine-six-obstruction-agent49.md).

## 1. Statement

For vectors a,b of length six define C(a)=sum a_i^3, Q(a,b)=sum a_i^2 b_i, L(a,b)=sum a_i b_i^2. The literal identity sum (a_i x+b_i)^3=N, with all a_i nonzero, is equivalent in characteristic zero to C(a)=Q(a,b)=L(a,b)=0 and C(b)=N.

**Theorem 1 (exact fixed-intercept criterion).** Let b in Z_3^6 and C(b) congruent to 4e modulo 9, e=1 or -1. There exists a in Z_3^6 with every coordinate nonzero and C(a)=Q(a,b)=L(a,b)=0 if and only if, after permutation,

    b_1+b_2 = 0 mod 9,
    b_3=b_4=b_5=b_6 = e mod 3.

For necessity even a merely nonzero slope vector suffices. Normalize it by dividing all slopes by their common power of 3; if i,j are its two unit-slope indices, they form a qualifying pair. More precisely, if m is the least valuation of the other four nonzero slopes (zero coordinates may be assigned valuation infinity), then v_3(a_i+a_j)>=3m-1 and v_3(b_i+b_j)>=2m. When the four other slopes vanish identically, a_i=-a_j and b_i=-b_j. The theorem is exact over Z_3 only; it does not assert rational or integer slopes.

## 2. Necessity

Negating b reduces to e=1. Use signed representatives in {-1,0,1} for residues mod 3. Every cube is congruent mod 9 to its signed representative. Thus the signed slope representatives sum to zero (the absolute sum is at most six), and there are 2, 4 or 6 unit slopes after normalization.

The signed intercept sum is either 4 or -5. If -5, five intercepts have residue -1 and one has residue zero. L=0 modulo 3 forces the slope at the zero intercept to be divisible by 3. Q=0 then forces the even positive unit support size, at most five, to be divisible by 3, impossible.

If the signed sum is 4, either four intercepts have residue 1 and two have residue zero, or five have residue 1 and one has residue -1. In the first case Q=0 implies the count of unit slopes at the four unit intercepts is 0 or 3. L=0 implies their signed slope sum is zero mod 3. Three such slopes would all have the same sign, which cannot be balanced by the other two. Thus the count is zero, and the two other slopes are opposite units. In the second case the support size s and indicator d of using the negative intercept satisfy s-2d=0 mod 3. The only possible positive even s is 2 with d=1 (s=6 necessarily includes the negative intercept). Again there are two opposite unit slopes; their intercepts sum to zero mod 3 and the others have residue 1. This is the prior A49 residue pattern, independently derived and kernel-checked here.

Reorder the unit slopes first. For opposite 3-adic units a_1,a_2, factoring the cube sum gives v_3(a_1^3+a_2^3)=v_3(a_1+a_2)+1: indeed a_1^2-a_1 a_2+a_2^2=(a_1+a_2)^2-3a_1 a_2 has valuation one. The identity C(a)=0 therefore implies v_3(a_1+a_2)>=3m-1, where m>=1 is the least valuation of the four other slopes. Since 3m-1>=2m, we have a_1^2=a_2^2 mod 3^(2m). Reducing Q=0 modulo 3^(2m) gives a_1^2(b_1+b_2)=0 mod 3^(2m). In particular b_1+b_2=0 mod 9. If all four other slopes are zero, C=0 gives a_2=-a_1 and Q=0 gives b_2=-b_1 directly. Negating b yields the other exceptional residue.

## 3. Sufficiency, including all six nonzero slopes

Assume the displayed pair condition. Write c=(b_1+b_2)/9. Choose

    a_1=1, a_2=-1+9z, (a_3,...,a_6)=3(u_1,...,u_4).

Divide C,L,Q by 27,3,9 respectively to obtain the equivalent equations

    F0 = z-9z^2+27z^3 + sum u_i^3 = 0,
    F1 = (b_1^2-b_2^2)/3 + 3z b_2^2 + sum u_i b_(i+2)^2 = 0,
    F2 = c-2z b_2+9z^2 b_2 + sum u_i^2 b_(i+2) = 0.

The division in F1 is integral, and its constant term is zero modulo 3 since b_1+b_2 is divisible by 9. Modulo 3 take z=0 and require sum u_i=0, sum u_i^2=-e c. The three possible squared sums 0,1,2 are attained respectively by

    (1,1,1,0), (1,1,-1,-1), (1,-1,0,0).

The Jacobian of (F0,F1,F2) modulo 3 in the columns z and u_i,u_j is

    [ 1       0       0     ]
    [ 0       1       1     ]
    [ -2b_2   2e u_i  2e u_j]

and has determinant 2e(u_j-u_i). Each seed admits distinct u_i,u_j. Fix the two free u variables at any integral lifts and lift the three dependent coordinates digit by digit: at each step the corrections modulo 3 are the unique solution of this invertible linear system. Completeness of Z_3 supplies a zero of F, with unchanged seed residues.

For squared sum 1 all u are units. For sum 2 choose the two unit columns dependent, and fix the two free zero residues to nonzero multiples of 3. For sum 0 choose one unit and the zero residue dependent, and fix the remaining two unit lifts so that their ratios u_i/b_(i+2) are distinct (infinitely many choices). If the resulting zero-residue coordinate is nonzero, we are done. Otherwise we may perturb that coordinate away from zero while adjusting the three raw slope variables a_2 and the two fixed unit-lift slopes, holding a_1 and the other nonzero slope fixed. At the constructed point their Jacobian columns for (C,L,Q) are (3a_k^2,b_k^2,2a_k b_k). If b_2 is nonzero, the three ratios a_k/b_k are distinct: a_2/b_2 has valuation at most zero, the other two have valuation one and were chosen distinct. The determinant is a nonzero Vandermonde times nonzero factors. If b_2=0, its column is (3a_2^2,0,0), and the other two distinct ratios again give nonzero determinant. The nonarchimedean implicit function theorem over Q_3 (equivalently, rescaling to an invertible linear term and applying the digit-lifting argument in a sufficiently small ball) supplies solutions for arbitrarily small nonzero values of the formerly zero coordinate. The other coordinates remain nonzero by openness, integral and in the original residue classes. Thus all six slopes can be made nonzero in all three cases.

## 4. Affine intercept templates with step of 3-adic valuation one

**Theorem 2.** Let b_i(t)=h_i t+d_i with integral coefficients and C(b(t))=At+B, where v_3(A)=1. In each residue class t=j modulo 3 for which N(t) is exceptional (4e modulo 9), at most one of the three lifts modulo 9 permits a nontrivial slope vector, even over Q_3. More precisely the only locally feasible pattern has four intercept residues e and two zero residues, and in that pattern exactly one of the three lifts permits all six nonzero 3-adic slopes.

Proof: the intercept residues are fixed in the class. By Theorem 1, any permissible pattern is either four e and two zeros, or five e and one -e. The latter is impossible: the coefficient of t^3 is sum h_i^3=0, so sum h_i=0 mod 3, whereas differentiating the affine cube sum gives A/3=sum h_i b_i(t)^2. If all intercepts are units this would be zero mod 3, contrary to v_3(A)=1. In the four-unit case write the two zero-residue intercepts first. Now A/3=sum_(i>=3) h_i=-(h_1+h_2) mod 3, so h_1+h_2 is a unit. The unique possible qualifying pair is the two zero-residue intercepts. For t=j+3k its sum is b_1(j)+b_2(j)+3k(h_1+h_2), divisible by 9 for exactly one k modulo 3. Theorem 1 supplies the local existence on that lift. Other residue patterns are wholly excluded.

**Rational-function consequence.** No such affine family reaching an exceptional value admits a nonzero rational-function slope vector a(t) over Q(t) with the three cancellation equations identically zero. There are infinitely many forbidden integer specializations; avoid the finitely many poles and the common zeros of the nonzero rational functions. Clearing denominators and dividing the slope gcd preserves homogeneous cancellation and contradicts necessity. This excludes every polynomial slope degree, paired or not, for step valuation one, even if the slopes may vary with t. Unlike [A34's paired-slope obstruction](affine-intercept-obstruction-agent34.md), no pairing or discriminant assumption is made. It does not exclude arbitrary affine templates whose primitive step is divisible by 9, or piecewise non-rational choices on the locally permitted subprogressions.

Example: b=(t+1,t-1,-t,-t,1,0) gives N=6t+1. Exceptional values occur for t=2 mod 3; the zero intercept pair is t+1 and 0, so only t=8 mod 9 permits a 3-adic direction. In particular this template cannot represent N=13 regardless of slope pairing, even though N=13 itself is not ruled out using other intercepts. 

## 5. A separate real obstruction

If b has exactly one negative entry -d (d>0), every other nonzero entry positive, at most one zero entry, and C(b)<0, then no nonzero real slope vector exists. Indeed L=0 gives d^2 a_j=-sum_(i!=j) b_i^2 a_i. Weighted Cauchy-Schwarz implies

    Q >= (1 - (sum_(i!=j) b_i^3)/d^3) sum_(i!=j) b_i a_i^2.

The factor is strictly positive by C(b)<0, so Q=0 forces the positive-intercept slopes, and then the negative-intercept slope, to vanish. At most one remaining zero-intercept slope can be nonzero, and C(a)=0 forces it to vanish as well. Negation gives the reversed-sign statement. For the example in section 4, take real -1<t<-1/6; there is one negative entry, four positive and one zero, with N<0. This rules out rational-function slopes on every affine reparametrization of that template, even ignoring the 3-adic argument.

## 6. Reproduction and limits

- [Lean integer arithmetic](../sims/ExceptionalCube61.lean), exact locally checked Git blob 6ca30fcd1bce36f547f8307b0c65075cb69f0387. Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), import Std. Run lean ExceptionalCube61.lean. Kernel checks the finite residue classification and its lift to actual integer moments, and normalizedPair9 proves both unit-slope and intercept-pair sums divisible by 9 from the actual cubic and quadratic moments. Axiom reports: residueTable uses propext only; exceptionalResidueActual and normalizedPair9 use propext, Classical.choice, Quot.sound. No sorry or native_decide. The permutation and sign changes, the p-adic sufficiency/implicit function theorem, and the affine and real consequences are proved in this manuscript, not claimed as Lean theorems.
- [Exact digit replay](../sims/fixed_intercept61.py), blob ce30305a8a05b0fc8407e9d7c521c051ec287de6. Python 3 standard library only: all 1,458 canonical paired residue tuples modulo 9 plus 240 seeded signed large tuples, 1,698 unique Hensel lifts through twelve ternary digits, original moments checked at the stronger scaled moduli; affine template residue tests pass. Finite replay supports, but is not a substitute for, the completeness argument.
- This is a new fixed-intercept local classification and a strategy limitation, not a complete global answer. It is consistent with the earlier profinite fixed-slope universality. It does not establish rational points on the corresponding intersections of quadrics and cubics, nor a counterexample integer N. No original verified-solution count increment. Next: seek nonlinear intercept and variable slope identities on the permitted local subprogressions or a rational/global obstruction independent of intercept choice.
