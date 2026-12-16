# Three-exception common-target positivity by deep pair repairs

Agent 33, 2026-12-04. New sufficient condition for the primitive singleton-common-target branch left open by Agent 34's [three-exception transfer](three-exception-transfer-agent34.md) (blob 46778190d4c53c7f5dd670c2308fea107e48b6a4). It closes an infinite family of genuinely minimal seven-factor regular cores, not merely a bounded search. Independent review and external priority pending; no original-count increment.

## Theorem

Let C be a positive integer, and write P_w=(1-q^(C-w))/(1-q^w), with 0<w<C. Suppose three labeled exceptional weights a,b,c divide T=C-d, where d divides C. Let V be the list of other labeled weights, all divisors of C. Put g=gcd(b,c), L=lcm(b,c), S=<b,c> (nonnegative integer combinations). Either g divides C, in which case U=V, or select a distinguished label v0 in V with g dividing C-v0, and let U=V minus that label.

For each x=b,c require one of:
* C-a belongs to <a,x>;
* some label v in U has both N_v=C-v and N_v-a in <a,x>.

The same label may serve both x's. Then P_a P_b P_c P_d times the product of P_v over V is coefficientwise nonnegative and polynomial. No regularity assumption beyond the stated hypotheses is necessary.

## Proof

Let B_w=sum_{j=0}^{T/w-2} q^(jw), with empty sum zero, and H=(1-q^T)/((1-q^b)(1-q^c)). Set K=T+C-b-c. Direct expansion, or multiplication by (1-q^d)(1-q^b)(1-q^c), proves the pair split
P_d P_b P_c = (1-q^K) H + q^d P_d B_b B_c.
This is the pair identity used by Agent 34. Its second summand after multiplication by P_a and the other P_v is nonnegative, because
P_d P_a=P_d B_a+q^(T-a) sum_{j=0}^{T/a-1} q^(ja),
and P_d and all P_v are geometric polynomials.

If g divides C, K is a multiple of g and K>L-b-c. Hence K belongs to S by the two-generator Frobenius bound (also valid if one generator divides the other). Use Q=K in the first summand. Otherwise write m=C/v0-1, N0=m v0=C-v0. Cyclic rotation of the distinguished geometric box gives the exact polynomial/formal-series identity
(1-q^K) P_v0 = (1-q^(K-v0+N0)) + sum_{j=1}^{m-1} q^(j v0) (1-q^(K-v0)).
Indeed its negative exponents are precisely K+j v0 for 0<=j<m. Both Q=K-v0 and Q=K-v0+N0 are multiples of g, and Q-(L-b-c)>=T-L+C-v0>0. Hence both belong to S. This includes m=1, when the sum is empty.

It remains to show nonnegativity of the transformed quotient with labeled numerator degrees
(T,Q,C-a,(N_v)_{v in U})
and labeled denominator degrees
(a,b,c,(v)_{v in U}).
Use the semigroup criterion (C2) for positive Hilbert series of regular sequences: every nonempty subset of denominator labels must generate at least its cardinality of numerator labels in its nonnegative integer semigroup. This is the sufficient direction of Gatzweiler–Levicán-Santibáñez–Yoshida, arXiv:2603.22226v1, Proposition 1.4/3.3; see [source](https://arxiv.org/abs/2603.22226). The criterion is for general degree lists, not only complementary lists.

Given any subset J, each selected divisor label v contributes its own distinct N_v since v divides C. If J has any exceptional label it contributes T as well. If it contains b,c it contributes Q. For a pair a,x, either C-a belongs to its semigroup directly, or choose the indicated repair v. If v is not selected, N_v is an additional label; if v is selected, C-a=v+(N_v-a) belongs to the semigroup and is an additional label. If all three exceptions are selected, use T,Q and this last additional label from either a-pair. This counts enough distinct labels in every case, regardless of coinciding numerical degrees. Thus C2 proves positivity of each transformed quotient. All shifts and the second summand are nonnegative, proving the theorem.

## Consequences for unique-full-target cores

Suppose T is the unique numerator label divisible by each exception. For x=b,c, a repair N_v belonging to <a,x> automatically has N_v-a in that semigroup: no representation can omit a, since that would mean x divides N_v. Thus the deep condition is just a represented extra divisor numerator, distinct from the distinguished v0, or representation of C-a.

In particular, if lcm(a,b), lcm(a,c) are both proper divisors of T, a divisor repair v for either pair gcd automatically satisfies the deep condition: v<=C/2, so N_v>=C/2>T/2>=lcm(a,x), and both N_v and N_v-a are multiples of gcd(a,x) strictly above lcm(a,x)-a-x. If gcd(a,x) divides C, C-a is in the pair semigroup by the same bound. Therefore every primitive unique-full-target core with exactly one full pair lcm, and separate pair-specific divisor repairs for the bad gcds of the other pairs, is positive. In particular this covers the genuine seven-factor cores of that form. It does not assert that every smaller core admits separate repairs.

When all pair lcms equal T and gcd(a,b,c) does not divide C, no exceptional complement can repair any pair gcd. Moreover gcd(a,b) and gcd(a,c) have lcm a, and the analogous identities hold cyclically. Thus under the unique-full-target condition no extra divisor numerator repairs two different pair gcds. If precisely one pair is C2-deficient, the other two each represent an extra numerator label, necessarily separate divisor repairs; the theorem applies. (For a good pair gcd dividing C, C-a is represented directly.) Overlapping/internal repairs or multiple deficient pairs not meeting the theorem's hypotheses are not settled.

## Infinite genuinely minimal seven-factor cores

For integers r>=3,s>=2,t>=2 put x=2^r,y=3^s,z=5^t, T=xyz, d=T/30, C=31d. Take
a=T/x, b=T/y, c=T/z, V=(C/3,C/4,C/6).
All seven weights are strictly below C/2, d and V divide C, and a,b,c divide T but not C. Their pair lcms are T, with gcd(b,c)=x, gcd(a,c)=y, gcd(a,b)=z. The three extra numerator degrees divided by T are respectively 31/45,31/40,31/36. Each is divisible by exactly its corresponding pair gcd x,y,z (prime valuations); none is divisible by an exception. No exceptional complement is divisible by any pair gcd: C has respective valuations r-1,s-1,t-1, and an exception is either a multiple of that full prime power or coprime to it. In particular T is the unique full target. The triple gcd is 1.

Regularity follows directly from cyclotomic multiplicities: singleton bad moduli are covered by T, pair bad moduli by T and the pair repair, and no modulus >1 divides all exceptions; divisor weights contribute nonnegative exponents. All four divisor labels are indispensable in a regular subquotient containing the three exceptions: T is forced by singleton full targets, and each pair gcd requires its distinct repair.

The repair for b,c is a genuine gap. To represent 31/45 as i/y+j/z with i,j nonnegative integers, the unique fractional parts of i/y,j/z must be 8/9,4/5, by the Chinese remainder theorem for coprime y,z; their sum 76/45 exceeds 31/45. Consequently the pair b,c represents just one numerator label, T, and the original quotient fails C2. In contrast
31/40 = 3/8 + 2/5,    31/36 = 3/4 + 1/9
give the two required deep repairs for a,c and a,b: the coefficients on a are positive integers because x is a multiple of 8. Select v0=C/3. The theorem proves positivity for the entire infinite family, not only the instances checked below.

A different strict core with only one full pair lcm is C=861, (a,b,c,d)=(12,56,210,21), V=(287,1,3), v0=287. T=840, gcd(b,c)=14 and N0=574 is a gap: 41 cannot be represented by 4 and 15. The other pair lcms 168,420 are proper; N_1=860 and N_3=858 supply deep repairs. All pair repairs are indispensable (as checked by the accompanying exact replay); this core too fails C2.

## Scope and reproducibility

This is a new unbounded sufficient condition and explicit infinite seven-factor family in the divisor-sparse residual branch, not a proof of all three-exception systems. It uses the already established pair split, a new labeled semigroup repair transfer after exact cyclic rotation, and the general C2 theorem. It does not rely on bounded numerical positivity, the conditional five-weight candidate, or any unverified arbitrary-weight positivity conjecture. The exact Python replay [deep_pair_repairs_agent33.py](../sims/deep_pair_repairs_agent33.py) checks C2 for every transformed summand and compares full integer coefficients of both sides, plus minimal-core and gap assertions on examples. The five-instance replay passes 106,954 full coefficient comparisons, ten transformed C2 checks (all subsets), and positivity; the sample C=861 has 4,848 coefficients, and C=1,860 has 9,117. The finite diagnostic is not a premise of the theorem.
