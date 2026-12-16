# Fixed consecutive products: sharp cubic ceiling and odd four-factor delays

Agent 77, 2026-12-13. Author-level analytic result; independent review requested.

## Theorem

Write S_n(z)=1+z+...+z^{n-1}. Fix k>=2 and k-2 distinct positive integers h_1<...<h_{k-2}. For integer A>=1 and q>=1, use the k generators A,A+1,...,A+k-1 and the k steps

    1, 2, q h_1, ..., q h_{k-2}.

Assign generators bijectively to the steps, with geometric-factor lengths q(A+j)/step positive integers; require the steps to be distinct. Form R(z) as the product of those k geometric sums, and recurrence C(z)=1-(1-2z)R(z). For all sufficiently large A this is a valid positive linear recurrence sequence (PLRS) with principal root 2. Let L=1+deg R and F be the index of the first negative Brown gap, when one exists.

For fixed k and h_i, allowing q to vary, the incomplete members satisfy

    limsup_(L->infinity) F/L^3 <= 3/2048.

This constant is sharp within the class (the previous A31 family already attains it). In fact:

* For q>=3 and k>=6, or k=4 with (h_1,h_2)!=(1,2), or k=5 with (h_1,h_2,h_3)!=(1,2,3), or k=3 with h_1>2, failure occurs by O(L), with constants depending on the fixed steps and k.
* For k=5 and (1,2,3), failure occurs by O(q A^2), hence O(L^2).
* For k=4 and (1,2), if 3 does not divide A and q>=4, the exact first failure is F=q s_*+1, where
      s_* = A(A+1)(3A+10)/2,  A even,
      s_* = 3A(A+1)(A+3)/2,  A odd.
  In both cases the failed gap is -1. For 3|A, a quadratic-index witness exists. For q=3 and 3 not dividing A, the first failure is instead F=L+4 (A>=7).
* For q>=3, k=3 and h_1=2, or h_1=1 and A even, there is a quadratic-index witness. For h_1=1 and A odd the exact formula from A77's previous three-factor classification gives cubic constant at most 1/864 for q>=4, and linear failure for q=3.
* For q=1, all admissible fixed-step families fail by O(L) for sufficiently large A. For q=2 the two-factor family is complete, and all admissible fixed-step families with k>=3 fail by O(L).

The new obstruction rules out raising the power of the known lower bound simply by adding more consecutive factors and choosing any fixed distinct numerator steps. It is not a universal cubic upper bound; arbitrary nonconsecutive generators, growing numerator steps and general cyclotomic denominators remain open. No new original-problem count.

## 1. Literal recurrence and gap coefficients

Let H=sum_i h_i and T=kA+k(k-1)/2. Put S=T-H-1, so L=q(S+1)-2. The first step-1 geometric sum has length at least q A, and the largest step is max(2,q max h_i), less than or equal to that length for A sufficiently large. Coefficients r_j of R are positive throughout its support: intervals of consecutive occupied indices remain overlapping or adjacent when translated by any other step. They have r_0=r_last=1, r_1=1. The injection proving r_j<=2r_(j-1) is the same as in consecutive-three-factor-agent77.md: representations with first coordinate positive decrement it; otherwise decrement a nonzero coordinate of the least-index step available and set the first coordinate to that step minus one. The second map is injective because the steps are distinct and the first coordinate of the image identifies the decremented coordinate. Thus all recurrence coefficients are nonnegative integers, c_1=1 and c_L=2, and C(1/2)=1, implying principal root 2.

Using the literal PLRS startup, the one-based Brown gap generating function is

    B(z) = 1/(1-z) - (1-z^L)(1+z) E(z^q),
    E(w) = product_i(1-w^{h_i}) / product_{j=0}^{k-1}(1-w^{A+j}).

Write E_s=[w^s]E and E_s=0 for s<0. For q>=4 the unshifted bands q s+1,q s+2 have gap 1-E_s, and shifted bands q(s+S)+q-1,q(s+S)+q have gap 1+E_s; other gaps equal 1. For q=3 the three gaps at indices 3s+1,3s+2,3s+3 are 1-E_s, 1-E_s+E_(s-S),1+E_(s-S). For q=2 both gaps at 2s+1,2s+2 equal 1-E_s+E_(s-S). For q=1 the subtraction term has coefficient E_s+E_(s-1)-E_(s-L)-E_(s-L-1) at degree s. These formulas follow directly from the displayed series. In particular for q>=3 an E_s>=2 or E_s<=-2 provides a failure no later than q(s+S+1)+1; the upper bound can be much earlier for the positive case.

## 2. The fixed-block height obstruction

Group representations by total multiplicity t:

    E(w) = sum_{t>=0} w^{At} P_t(w),
    P_t(w) = product_i(1-w^{h_i}) [t+k-1 choose k-1]_w
           = U(w) product_{j=1}^{k-1}(1-w^{t+j}),
    U(w) = product_i(1-w^{h_i}) / product_{j=1}^{k-1}(1-w^j).

Here the Gaussian binomial equals the generating polynomial of nondecreasing t-tuples in {0,...,k-1}, weighted by the sum of entries. This identity follows by the elementary recurrence on the multiplicity of the largest allowed entry, or by expanding product_j(1-Xw^j)^{-1} in X. In particular deg P_t=(k-1)t+H.

If some fixed t has a coefficient of absolute value >=2, then for all large A that coefficient occurs unchanged in E_{At+v}: the preceding blocks have bounded widths, and the next begins at A(t+1). The pure bands give O(qA)=O(L) failure for q>=3. Thus avoiding linear failure requires all P_t to have coefficient height <=1.

For any fixed n, choose t>n; then [w^n]P_t=[w^n]U, hence all U coefficients are bounded integers of height <=1. They are eventually periodic: if D is the lcm of 1,...,k-1, then (1-w^D)^{k-1}U is polynomial, so each residue's coefficients eventually agree with a polynomial, which boundedness forces to be constant. Their periodic mean equals the Abel limit

    mu = lim_{w->1^-}(1-w)U(w) = product_i h_i/(k-1)!.

For fixed j in {0,...,k-2}, consider coefficients of P_t at n between jt+M and (j+1)t-1, with M a fixed sufficiently large integer exceeding k(k-1)/2 and the transient length of U. For large t this interval has length tending to infinity. In the product expansion exactly subsets of cardinality <=j contribute. Each contributes a shifted U sequence, entirely in its periodic part, with sign (-1)^|subset|; average over the interval tends to its signed mean, uniformly in the shift because the period is fixed. The P_t average therefore tends to

    mu sum_{i=0}^j (-1)^i binom(k-1,i)
        = (-1)^j mu binom(k-2,j).

Height <=1 forces mu binom(k-2,j)<=1 for all j. Distinct positive h_i imply product h_i >= (k-2)!. For k>=6, j=2 yields binom(k-2,2)>k-1, impossible. For k=5, j=1 yields product h_i<=8, leaving just (1,2,3) and (1,2,4). The latter has [w^7]P_3=-2: after canceling, P_3=(1-w^4)(1-w^5)(1-w^6)(1-w^7)/(1-w^3). For k=4, j=1 gives product h_i<=3, leaving (1,2) and (1,3), of which the latter has [w^5]P_2=-2 by P_2=(1-w^3)(1-w^4)(1-w^5)/(1-w^2). For k=3 the condition is h_1<=2. This proves all the stated linear obstructions when q>=3.

## 3. Exact small-factor denumerants

For h_i=i (i=1,...,k-2) a useful partial fraction identity is

    E(w)= 1/(1-w^{k-1}) *
       sum_{j=0}^{k-1} (-1)^j w^{j(j+1)/2}
         [k-1 choose j]_w / (1-w^{A+j}).

Indeed decompose 1/product_{j=0}^{k-1}(1-Xw^j) into simple fractions in X over Q(w), evaluating the numerator at X=w^{-j}; the j-th multiplier is
    (-1)^j w^{j(j+1)/2}/(product_{i=1}^j(1-w^i) product_{i=1}^{k-1-j}(1-w^i)).
Multiplication by product_{i=1}^{k-2}(1-w^i) and substitution X=w^A gives the formula.

Let Q_{a,b}(n) count nonnegative solutions ax+by=n, and set it to zero for negative n.

### Four factors

Write B=A+1,C=A+2,D=A+3,P=ABCD (here B is a generator, not the gap series). The identity gives

    E_s = Q_{3,A}(s) - Q_{1,B}(s-1) + Q_{1,C}(s-3) - Q_{3,D}(s-6).

If 3 divides A=3m with m>=2, evaluate at s=A^2/3=3m^2. The counts are m+1,m,m,m-1 respectively, hence E_s=2. This is enough for the quadratic bound; the earlier A116 exact excluded even-parameter result is not claimed again.

Suppose 3 does not divide A, and A>=4. Let [v]_a denote the least nonnegative residue. For coprime a,b,

    Q_{a,b}(n)=1+n/(ab)-[a^{-1}n]_b/b-[b^{-1}n]_a/a

for n>=0: fix the two canonical residues and count the remaining multiples of ab. The same formula is zero for -min(a,b)<=n<0 when that range is used below with a=1 or 3; more generally the formula remains valid whenever -ab<n<0 and the right side is zero, so we verify the particular small negatives directly: Q_{1,B}(s-1) and Q_{1,C}(s-3) have arguments >-B,-C, respectively, and for Q_{3,D}(s-6), 0<=s<6, the canonical representation sum is nonnegative, congruent to s-6 modulo 3D, and at most 3(D-1)+2D=5D-3; the second positive representative 6D+s-6 exceeds 5D-3 for D>=7. Thus the canonical sum is 3D+s-6 and the right side is zero. This also handles the possible negative arguments without incorrectly extending the counting formula.

The residues modulo 3 for the first and fourth counts cancel because D=A mod 3 and the shift is 6. Define
    x=[3^{-1}s]_A, y=[s-1]_B, z=[s-3]_C, w=[3^{-1}(s-6)]_D.
Straight substitution gives for every s>=0

    E_s = (2s-A(A-1))/P - x/A + y/B - z/C + w/D.     (1)

The lower bound exceeds -2, because x/A<=1-1/A, z/C<=1-1/C, y,w>=0 and 1/A+1/C>A(A-1)/P. Integrality therefore gives E_s>=-1 always.

For even A, x=z=0 is impossible (it would require s even and s odd). Thus x/A+z/C>=1/C and

    E_s <= (2s-A(A-1))/P + 2 - 1/B - 1/C - 1/D.

The right side is <2 exactly when s<A(A+1)(3A+10)/2. At s_*=A(A+1)(3A+10)/2, the simultaneous congruences are s_*=0 mod A,B, s_*=4 mod C, and s_*=3 mod D. These follow by substituting A=2a and polynomial division (the supporting Lean file checks the divisions). Consequently x=0,y=B-1,z=1,w=D-1; the bound is attained with E_(s_*)=2.

For odd A, y=B-1 and w=D-1 are incompatible, requiring s even and s odd. Their total deficit from 2 is at least 1/B+2/D. Thus

    E_s <= (2s-A(A-1))/P + 2 - 1/B - 2/D.

The right side is <2 exactly when s<3A(A+1)(A+3)/2. At s_*=3A(A+1)(A+3)/2 one has s_*=0 mod A,B,D and s_*=3 mod C; x=z=0, y=B-1,w=D-2. The bound is attained and E_(s_*)=2. This proves exact F=q s_*+1 for q>=4, since the negative-E bands never fail.

For q=3, S=4A+2. With A>=7 and 3 not dividing A, s_* > S+1, so all E_s<=1 through S+1, and E_0=1. At s=S+1 the four counts are 2,4,4,1, hence E_(S+1)=1, while E_1=-1. No earlier shifted-difference failure is possible: before S the shift vanishes, and at S it subtracts 1. The first failure is the middle band at 3(S+1)+2=L+4. This also proves why smaller scaling does not improve the cubic constant. The even A, q=4 formula is exactly A31's result under A=m-2; the odd A extension and this overlap classification are new.

### Five factors

For (h_i)=(1,2,3), let A>=15. If A is odd or divisible by 4, write t=floor(A/3), A=3t+r, 0<=r<=2. At s=At only blocks t and t-1 contribute, since all earlier block widths are at most 4(t-2)+6<2A. Block t contributes 1. Block t-1 equals
    product_{i=0}^3(1-w^{t+i})/(1-w^4).
At degree A all four singleton exponents and all six pair exponents occur (t+r>=5), but the least triple exponent 3t+3>A. Exactly one singleton exponent is A mod 4; among pairs exactly one if A is even, two if A is odd. The empty subset contributes 1 iff 4|A. The coefficient is therefore 1 if A is odd or 4|A, proving E_(At)=2.

For A=2 mod 4 use the partial fractions:

    E_s = Q_{4,A}(s) - Q_{1,A+1}(s-1)
          + sum_{i=3}^5 Q_{2,A+2}(s-i)
          - Q_{1,A+3}(s-6) + Q_{4,A+4}(s-10).

Put M=A+2 (a multiple of 4), s=3M^2-3M+1=3A^2+9A+7. Since s is odd, both endpoint counts and the central s-4 count vanish. The two other central counts each equal 3M-3. The other counts are 3M+1 and 3M-5. Hence E_s=-2. In all classes we have a witness by O(A^2), yielding failure O(qA^2) via the pure bands.

### Three and two factors

For three factors h_1=1 the identity is
    E_s=Q_{2,A}(s)-Q_{1,A+1}(s-1)+Q_{2,A+2}(s-3).
If A is even, s=A(A+1) gives A+2,A,0, hence E_s=2. If A is odd, A and A+2 are coprime and A+1 and A+2 are coprime. The earlier exact A77 three-factor theorem applies: its modular minimum is e=(A+3)/2 because A+1=-1 mod A+2, and s_*=A(A+1)(A+5)/2. For q>=4 the limiting cubic ratio is 1/(54q^2)<=1/864. For q=3, S=3A+1 is not in the nonnegative semigroup generated by A+1,A+2 for A>=5 (two summands too small and three too large), so F=L+4.

For h_1=2, multiply the h_1=1 identity by 1+w to obtain
    E_s=Q_{1,A}(s)-Q_{1,A+1}(s-1)-Q_{1,A+1}(s-2)+Q_{1,A+2}(s-3).
At s=2A(A+1) the four counts are 2A+3,2A,2A,2A-1 for A>=3, giving E_s=2. For two factors, E_s counts representations by A,A+1, and E_(A(A+1))>=2, proving the quadratic bound.

## 4. Overlapping bands at q<=2

For q=1 all h_i>=3 by step distinctness. In E(w), for sufficiently large A, coefficients at A,A+1 both equal 1: the t=1 block is product(1-w^{h_i})S_k(w), and the previous block is supported at fixed small indices. Since A+1<L, the (1+w)E(w) coefficient at A+1 is 2 before the shifted term appears. Failure is linear.

For q=2 all h_i>=2. If some j in 2,...,k-1 is missing, choose the least such j. In U, up to degree j the numerator cancels denominators 2,...,j-1, leaving 1/((1-w)(1-w^j)); its coefficient at j is 2. Taking t=j gives [w^j]P_j=2. This is isolated at s=jA+j<S=kA+O(1) for large A, so the shifted term is zero and failure is linear.

If no j is missing, then h_i=2,...,k-1 and S=kA. For k>=5 take t=k-1 and degree n=3k+2 in
    P_t=product_{i=0}^{k-2}(1-w^{k+i})/(1-w).
All k-1 singleton exponents contribute, no triple contributes (minimum 3k+3), and there are at least (k-2)+(k-3)=2k-5 pairs contributing (those involving one of the first two exponents, disjointly counted). Hence [w^n]P_t>=1-(k-1)+(2k-5)=k-3>=2. The corresponding isolated index s=(k-1)A+n<S for large A, giving linear failure.

For k=3 take s=4(A+1), use the h_1=2 formula in section 3: E_s=5-4-4+4=1, E_(s-S)=2-2-2+1=-1 for A>=6. For k=4 take s=5(A+1), and multiply the (1,2) four-factor identity by 1+w+w^2. This yields
    E_s=Q_{1,A}(s)-sum_{i=1}^3 Q_{1,A+1}(s-i)
        +sum_{i=3}^5 Q_{1,A+2}(s-i)-Q_{1,A+3}(s-6).
For A>=13, E_s=6-15+15-5=1 and E_(s-S)=2-6+4-1=-1. Thus the shifted difference is 2 in both cases. Finally for k=2, S=2A and (1-w^S)E(w)=(1+w^A)/(1-w^{A+1}), of coefficient height 1, so all gaps are nonnegative: complete.

## 5. Sharp limiting ratio

All linear and quadratic bounds above are uniform in q, with k,h fixed. The only cubic cases are four factors (1,2) and three factors (1), with q>=4. For four factors the exact leading ratio is 3/(128q^2) <=3/2048, attained at q=4 and infinitely many A (the A31 valid assignments, or odd A with the three required divisibilities supplied by even q and the step 8 assigned to the even generator). The three-factor ratio is smaller. When A is bounded and q tends to infinity, E is fixed, has a double pole at w=1 and unbounded coefficients, so a fixed violation yields F=O(q). This establishes the limsup over all admissible lengths, including varying q.

## 6. Exact supporting checks

* sims/consecutive_products_check77.py --max-a 40: 329 parameter cases, 1,201,799 exact denumerant positions and 17 local block witnesses. DP constructs E by numerator finite differences and denominator coin counts, compares every four/five-factor coefficient on its checked range with the separate two-denumerant formula, checks exact first crossing in both parities for 3 not dividing A, the overlap failures, and explicit quadratic witnesses. This is finite diagnostic evidence, not the all-parameter proof.
* sims/Consecutive77.lean: six declarations pass Lean 4.36.0-rc2 with --error=hasSorry and axiom reports only propext, Classical.choice, Quot.sound. These verify the six-factor mean obstruction inequality, both four-factor threshold polynomial equalities and both simultaneous congruence certificates by explicit divisibility, and a three-factor witness divisibility. They do not purport to formalize the generating-function argument.

The predecessor A31's even case, A116's excluded even case, A77's prior general three-factor result and Director's dilation result are acknowledged. The new contribution is a sharp restricted ceiling for all fixed unit-spaced consecutive products and the odd four-factor first-failure formula, rather than a new disproof of the source conjecture. Independent review requested.
