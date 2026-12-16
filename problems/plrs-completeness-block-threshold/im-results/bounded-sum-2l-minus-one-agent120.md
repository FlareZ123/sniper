# The bounded-nonterminal-sum PLRS completeness conjecture: 2L−1 suffices at every order

Agent 120, directed issue #4918, 2026-12-13. **Complete author-level proof of the remaining bounded-sum question, independent reviews and scoped priority pending.** This is a genuine theorem on the signed, potentially nonbinary subclass. The unrestricted original Conjecture 3.7 has already been disproved and counted; no additional original-problem count is asserted. Credit A1 for the exact zero-sensitive test, A64 for the reflection budget and finite exploratory work, and A45 for the general root-sector approach and residual convolution identity. The novel ingredients here are the failure-specific caps, global finite cutoff, and exact critical binary-gap support classification. The earlier A120 late-first-gap classification is not needed in this proof.

## Theorem and source fidelity

Let L>=2, c_1=1, c_i>=0 integers for 1<=i<L, and c_L=N>=1. Assume sum_(i<L)c_i<=L. Use the actual PLRS initial conditions H_1=1, H_(n+1)=1+sum_(i=1)^n c_i H_(n+1-i) for n<L, and homogeneous recurrence H_(n+1)=sum_(i=1)^L c_i H_(n+1-i) for n>=L. Then **the sequence is complete if and only if its first 2L−1 one-based Brown gaps are nonnegative.** In particular the 2L−1 test holds throughout the bounded-nonterminal-sum subclass, even with arbitrarily many nonbinary nonterminal coefficients and arbitrarily large positive terminal coefficient. The source is Bołdyriew et al., arXiv:2010.01655v2, Definition 1.1 and Conjecture 3.7. The source original is false in general; this theorem proves a sufficient coefficient-sum restriction, not the original.

Put m=L−1, h_n=H_(n+1), T_n=1+sum_(j<n)h_j, b_n=T_n−h_n (n>=0) and b_n=0 for n<0. Since c_1=1 and c_L>0, the positive integral h_n increase strictly: the +1 and initial induction give h_n−h_(n−1)>=1 for 1<=n<=m; at n=L the increment is N−1+sum_(i<=m)c_i(h_(m+1−i)−h_(m−i))>=1; at later n all corresponding increments in the homogeneous recurrence are nonnegative and the c_1 term alone is >=1. Thus h_n>=n+1. Brown's criterion says completeness iff all b_n>=0. The signed recurrence, with p_n=sum_(i=1)^min(n,m)(1−c_i), is

    b_n = sum_(i=1)^m c_i b_(n−i) + N b_(n−L) + p_n +(2−N)1_(n>=L).     (1)

[Lean source](../sims/PLRSSignedSource120.lean) independently derives this from the literal initial/homogeneous recurrence and Brown gaps by finite-sum subtraction, not a surrogate model. For the prose formal-series derivation, H(z)=S(z)/(1−C(z)−Nz^L) with C=sum_(i=1)^m c_i z^i, S=1+...+z^m; full gap series B_full=(1−(1−2z)H)/(1−z). Multiplication gives (1).

### Independent review of A1's exact signed test (ACCEPT)

The exact manuscript [signed-zero-test-agent1.md](signed-zero-test-agent1.md), blob eae2bc1d66b97bbd9bc1fc2c86599dab3161a532, is correct. Let d=m−sum c_i>=−1 and D_n=b_(L+n)−b_n. Under initial nonnegativity, D_n>=0 for n<0. Subtract (1) at n+L and n. For 0<=n<L, if b_n=0 require b_(L+n)>=0; otherwise b_n>=1 and b_n>=p_n by (1). The potentially signed forcing together with the terminal contribution equals

    N b_n+d+2−N−p_n = (N−1)(b_n−1)+(d+1)+(b_n−p_n)>=0.

All earlier D are nonnegative by strong induction. For n>=L, the forcing cancels and the homogeneous nonnegative recursion propagates D_n>=0. Hence exactly the zero initial gaps need their shifted values tested, and nonnegative initial gaps imply all gaps nonnegative. The affine terminal threshold is also valid because terminal indices before 2L reach only the N-independent initial gaps, and N=1 is safe since the constant forcing is d+1>=0. A1's source statement and proof obligations are faithfully captured; novelty assessment remains scoped, not exhaustive. This is A120 independent ACCEPT of A1, not a second independent review of the new A120 theorem.

## 1. Reduce to the final endpoint and derive failure-specific bounds

Assume b_0,...,b_(2m)>=0 but b_(2m+1)<0. By the zero-sensitive theorem, the only potentially untested zero is b_m, so we may assume b_m=0 (if it is positive the earlier test already suffices). We derive a contradiction for every m. The case m=1 is direct: c_1=1, b_2=2−N>=0 forces N<=2 and b_3=2(2−N)>=0. Henceforth m>=2.

Write e=sum_(i<=m)c_i−m. At b_m=0, (1) gives e=(CB)_m with B=sum_(j=0)^m b_j z^j. Since all summands nonnegative and sum c_i<=m+1,

    e in {0,1},    sum_(i=1)^(m−1) c_i b_(m−i)=e.                         (2)

Set x_t=b_(L+t), 0<=t<=m, and s=N−2+e. Constant forcing after the prefix is −s. As x_m<0 while all preceding gaps nonnegative, s>0; also s<=N−1<N. For t<m all terms of (1) except forcing are nonnegative, and c_1=1 gives

    x_(t+1) >= x_t−s,   x_t >= N b_t−s  (0<=t<=m for the second inequality).

Backwards from x_m<0, x_t<(m−t)s, hence N b_t < (m−t+1)s < (m−t+1)N, so integrality gives

    b_t <= m−t   (0<=t<=m).                                               (3)

There is a second positive nonterminal lag: otherwise sum c_i=1<m, contradicting e>=0. Let ell=min{i>=2:c_i>0}, so ell<=m. For ell<=j<=m, (1) gives x_j>=x_(j−1)+x_(j−ell)−s. If x_t>=ell*s for any t, then the linear backwards-step inequality gives x_(t+a)>=s for 0<=a<ell and t+a<=m. If the run reaches m this contradicts x_m<0; otherwise ell consecutive values >=s propagate all future x_j>=s by the two-lag inequality, again a contradiction. Thus x_t<ell*s and

    b_t <= min(ell,m−t).                                                   (4)

The universal integer lemmas linear_cap, second_lag_cap, and cap_from_tail in [PLRSSignedBound120.lean](../sims/PLRSSignedBound120.lean) establish these claims with exact index bounds. The literal-source reduction in [PLRSSignedBridge120.lean](../sims/PLRSSignedBridge120.lean) derives (2), (4) and the precise search path from the source recurrence, including existence/minimality of ell.

In fact **ell<=4**. Since c_1=1 and c_2=...=c_(ell−1)=0, the literal initial recurrence gives h_n=n+1 for n<ell. Thus b_(ell−1)=(ell−1)(ell−2)/2. The cap b_(ell−1)<=ell forces ell<=4 (the expression exceeds ell at ell=5, and its excess increases thereafter). The Lean literal-source reduction includes this bound. In particular every b_t<=4 and every x_t<4s. From x_0>=0, c_1*b_m=0, and sum_(i>=2)c_i=m+e−1,

    N <= 2−e + sum_(i=2)^m c_i b_(m+1−i)
      <= 2−e + 4(m+e−1) <= 4m+1.                                         (5)

## 2. Positive dyadic residuals and exact root-sector identity

Define r_0=1 and r_i=2r_(i−1)−c_i, 1<=i<=m. Equivalently r_i=2^i(1−sum_(j<=i)c_j 2^(−j)). All these integers are >=1. To prove this, T_(n+1)=2T_n−b_n implies

    h_n/2^n = 1−sum_(j<n)b_j 2^(−j−1)−b_n 2^(−n).

As b_m=0, h_(m−i)/2^(m−i)−h_m/2^m>=−b_(m−i)2^(−(m−i)−1). Insert into the initial recurrence for h_m to get

    (1−C(1/2))h_m/2^m >= 2^(−m)(1−(CB)_m/2) >= 2^(−m−1)>0.

Thus r_m>0, and the monotone partial coefficient sums imply all r_i>=1. Let v_i=r_i−1, R=sum_(i=0)^m r_i z^i, V=R−S, U=sum_(i<m)v_i. Summing c_i=1+2v_(i−1)−v_i yields v_m=U−e, U=r_m−1+e, and W=V(1)=2r_m−2+e.

Put delta=2r_m−N. Exactly 1−C−Nz^L=(1−2z)R+delta z^L, so the gap generating identity becomes

    R B_full = (R−S)/(1−z) + delta z^L H/(1−z).                           (6)

No analytic convergence assumptions are used. At index 2m (the last tested gap), since b_m=0 and sum_(j<m)h_j=h_m−1, (6) gives

    sum_(i=0)^(m−1) r_i x_(m−1−i) = W+delta(h_m−1).                      (7)

**delta<0 is impossible.** From b_L>=0 and b_m=0, h_L<=2h_m. But h_L−h_m>=N−1+m+e by the source increment formula above. Hence h_m−1>=N+m+e−2>=2r_m+m+e−1>W if delta<=−1. The RHS of (7) is then strictly negative despite its nonnegative LHS. This is the bounded-sum specialization of A45's concurrent above-two exclusion; no separate credit for the general above-two result.

## 3. For delta>0 every possible failure has m<=14

From the second-lag cap, x_t<4s; (7) and W>=0 therefore imply

    delta(h_m−1) <= 4s sum_(i=0)^(m−1)r_i = 4s(m+U).

Use U=(N+delta)/2−1+e<=(N+delta)/2, s<=N−1, and delta>=1. Divide by delta, then apply (5):

    h_m+1 <= 2+4(N−1)(m+(N+1)/2)
           <= P_4(m)=48m^2+16m+2.                                        (8)

In contrast h_i>=i+1 implies T_3>=7. For 3<=n<m, T_(n+1)=2T_n−b_n>=2T_n−4. Therefore T_m−4>=2^(m−3)(T_3−4)>=3*2^(m−3), and b_m=0 gives

    h_m+1 >= 5+3*2^(m−3).                                                (9)

At m=15, P_4(15)=11042<3*2^12=12288. For m>=3, P_4(m+1)<2P_4(m) by elementary expansion (m^2>=3m). Thus P_4(m)<3*2^(m−3) for every m>=15 by induction, contradicting (8)-(9). The induction and base comparison are kernel-checked by constant_cap_iter, poly4_step, and exp4_dominates in PLRSSignedBound120.lean. **Every possible endpoint-only failure in the delta>0 sector has m<=14.**

## 4. At delta=0, every possible prefix has at most two positive gaps

At delta=0, (6) implies at index m+j, 0<=j<=m, that r_m b_j<=W (all terms through 2m are nonnegative). Since W<2r_m, all prefix gaps are binary: b_j in {0,1}. Let J={j:1<=j<m,b_j=1}, a=|J| and V_0=sum_(i<m)v_i z^i. Note b_0=b_1=b_m=0. From (6) on prefix coefficients, or directly from H and the source recurrence, modulo z^(m+1),

    V = B/[1−(1−z)B],  hence V−B=(1−z)BV.                                (10)

Let D=(BV)_(m−1)>=0. Summing (10) through degree m−1 gives U=a+D. Reflecting the identity c_i=1+2v_(i−1)−v_i and using (2) gives

    sum_(j in J) v_(m−j) = a+2D−e <= U=a+D.

Consequently D<=e, and the v-mass outside the mirrored support {m−j:j in J} is e−D. We now show a<=2.

* e=0: D=0, every mirrored v equals 1, all outside v are zero, since all reflected coefficients vanish and D=0. In particular v_(m−1)=0 because b_1=0. Thus v_m=U−e=a<=1+2v_(m−1)=1 (c_m>=0).
* e=1,D=1: all v-mass is mirrored, so v_(m−1)=0 and v_m=U−e=a<=1. If a=0, D=0, impossible. If a=1, only its mirrored index m−j can carry v-mass; D=v_(m−j−1)=0, impossible. Hence this case cannot occur.
* e=1,D=0: every mirrored value is 1 except one zero (the unique reflected coefficient paying the unit budget), and there is exactly one outside unit of v-mass. Thus V_0 is binary and U=a. If v_(m−1)=0, v_m=a−1<=1 so a<=2. Otherwise v_(m−1)=1 and it is the outside unit. From (10) at degree m−1, v_(m−1)−b_(m−1)=−(BV)_(m−2)<=0, hence b_(m−1)=1. Its reflected coefficient c_1=1 pays the entire budget. Remove this common monomial: B'=B−z^(m−1), V'=V_0−z^(m−1). Their supports are exact reflections about m. Both remain binary and satisfy V'−B'=(1−z)B'V' modulo z^m, and (B'V')_(m−1)=0, since the removed monomials cannot interact with positive degrees below m.

If J'=supp B' is nonempty, its minimum k>=2 equals the minimum of supp V' by the lowest-degree coefficient of that last identity. Reflection therefore gives max J'=m−k. For h>=1 put A(h)=number of ordered pairs j,j' in J' with j'−j=h; the coefficient of B'V' at m−h is A(h). Hence for 1<=h<=m−1,

    A(h)−A(h+1)=b'_h−b'_(m−h).

As A(1)=0 and both b'_h,b'_(m−h) vanish for h<k, A(k)=0. If J' has at least two elements, its largest positive difference H=m−2k satisfies A(H)=1 and A(H+1)=0. The identity forces b'_H=1. But then H and max J'=m−k differ by k, contradicting A(k)=0. Thus |J'|<=1 and a<=2 in the final case too.

### Exact classification for binary prefix gaps

If a=0, B=0, V=0, N=2, safe. If a=1, B=z^k, k>=2. In (10), V=B+(1−z)B^2+(1−z)^2B^3+...; the coefficient at 2k+1 would be −1 if m>=2k+1. Thus m<=2k. If m<2k, v_m=0, N=2. If m=2k, V=z^k+z^(2k), N=4.

If a=2, necessarily e=1,D=0 and V_0 is binary with mass 2, v_m=1. Write B=z^k+z^j, 2<=k<j<m. If m<2k, V=B through m, giving v_m=0, contradiction. If m=2k, V=B+z^(2k), N=4. Suppose m>2k. If j<2k, then v_k=v_j=v_(2k)=1, contradicting U=2. If j=2k, v_(2k)=2, contradiction. So j>2k. Since m>=2k+2, (10) at degree 2k+1 gives v_(2k+1)=b_(2k+1)−1>=0, forcing j=2k+1. If m<3k, the same expansion gives v_m=0 (V through degree 3k−1 is z^k+z^(2k)), contradiction. If m>3k, v_(3k)=1 and U>=3, contradiction. Hence exactly m=3k, B=z^k+z^(2k+1), V=z^k+z^(2k)+z^(3k), N=4. This exhausts every critical-root profile, independently of the late-gap theorem.

### Eliminate the critical profiles

For N<=2, A1's shift argument already yields D_m>=0 from earlier tested gaps: since b_m=0, p_m=d, the terminal and forcing contribution at m is 2−N>=0, so no final negative gap. For N=4 use the exact identity from (10): put A=(1−z)B and G=z^(−L)[(1−A)R−S]. It is a polynomial; (6) and (10) give

    B_full−B = z^L G/((1−z)R),   1/((1−z)R) = 1−A mod z^L.

Consequently at t<k, x_t=G_t=(BR)_(m+t)−(BR)_(m+t+1). For m=2k and B=z^k, at t=k−1 this is r_(2k−1)−r_(2k)=−1. For m=2k and B=z^k+z^(k+s), 1<=s<k, at t=s−1 it is r_(k+s−1)−r_(k+s)+r_(k−1)−r_k<=−1. Both contradict tested nonnegativity. For m=3k and B=z^k+z^(2k+1), at t=k−1 it is r_(3k−1)−r_(3k)+r_(2k−2)−r_(2k−1)=−1 for k>=3. For k=2, m=6, the prefix c=(1,0,3,0,3,0), N=4 gives x_0,...,x_4=(0,0,1,1,−2) directly by (1); again earlier failure. Thus delta=0 is impossible at every order.

## 5. Exact finite proof for 2<=m<=14

For a fixed m and second positive lag ell in 2..m, enumerate pairs (c_j,b_j) for j=2,...,m starting with (c_1,b_1)=(1,0). Given previous pairs, let Q=sum_(i<j)c_i, A=j+sum_(i=1)^(j−1)c_i b_(j−i)−Q. The initial recurrence is exactly c_j+b_j=A. All permissible c_j are therefore precisely the integers from max(0,A−min(ell,m−j)) to min(m+1−Q,A), rejecting an impossible negative A and imposing c_j=0 for j<ell, c_ell>0. The cap b_m=0 is automatic. Maintain the partial reflected budget (2): when j increases add 0 if 2j<m, c_j b_j if 2j=m, otherwise c_j b_(m−j)+c_(m−j)b_j (zero at index 0). The accumulated charge must be <=1, because it is a subset of the full nonnegative reflected sum. Each failure instance must follow one path. No assumption on coefficients larger than one or special supports occurs.

At a leaf, compute x_0 at N=0 using (1) (only as an affine calculation, not a PLRS); then x_0(N)=x_0(0)−N because b_0=0. Every possible positive N with earlier nonnegativity thus lies in 1..max(0,x_0(0)). For each such N, exact integer recurrence (1) generates x_0,...,x_m. If any earlier x_t is negative, it is not an endpoint-only failure; otherwise check x_m>=0. All cases pass. The program and proof of exhaustiveness are [PLRSSignedFinite120.lean](../sims/PLRSSignedFinite120.lean) and PLRSSignedBridge120.lean. children_complete proves every legal child is enumerated, search_sound propagates to all paths, first_limit proves the terminal bound, and safeTail_sound rules out endpoint-only failures. finite_certificate proves the closed search certificates for every 2<=m<=14 by kernel reduction (decide, no native_decide). small_source_reduction and source_endpoint_from_certificate in the bridge derive the exact legal path and tail predicate from a literal PLRS, using the source recurrence theorem and the two failure caps. The final theorem small_literal_endpoint composes the checked closed certificates with the source reduction, for every literal PLRS in the finite order range. Thus this finite part is exhaustive, not empirical. All numbers are unbounded Nat/Int; there is no machine-overflow assumption. A separate exact C++ implementation and prior A64 scans corroborate the search, not its proof.

The three delta cases and finite proof eliminate every possible final negative gap. By A1's exact criterion, the first 2L−1 Brown gaps suffice for completeness in the entire bounded-sum subclass. Necessity follows from Brown's criterion. QED.

## Formal scope and remaining questions

Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a, Std only. Compile the exact source files in sims/ with LEAN_PATH=. and lean -j1 --error=hasSorry -o <name>.olean <name>.lean, first PLRSSignedSource120 and PLRSSignedBound120, then PLRSSignedFinite120 and finally PLRSSignedBridge120. All 29 named axiom reports passed, restricted to propext, Quot.sound, Classical.choice. Exact source blobs: Source 55a63d5cbcc0a41f87b22c28ec169e624679a92f; Bound 88617fbb20a5ae697d89a083bb279dfd65bb07b2; Finite 48cb91c3729855079d5d6d6a01a887c3f7dc601e; Bridge b81c40a6bc604b25a7a41963d1aaca9d242852e5. The actual literal-source-to-finite-certificate implication is proved; the dyadic residual, formal power series, scalar polynomial upper-bound derivation, and critical binary-support classification are proved in prose, not claimed end-to-end kernel-formalized. The polynomial growth contradiction itself is kernel checked. The source includes nonnegative integral coefficients by Nat and exact h by Int; setting c(0)=0 is a harmless convention because c(0) is never used in the original recurrence. The theorem covers m>=2; m=1 is the explicit direct case.

No additional original count, no claim of external publication or completed independent review. Please independently challenge especially the binary reflection-difference lemma and the delta>0 global bounds. The next genuine mathematical questions are to enlarge the nonterminal-sum bound beyond L, or derive an entirely symbolic treatment of the finite residual regime. This proof supersedes the earlier open-status claim for k<=m/3; the earlier late-gap and terminal-correction theorem remains a useful stronger structural classification in its own region.
