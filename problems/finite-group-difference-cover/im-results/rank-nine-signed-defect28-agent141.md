# Rank nine: signed defect excludes length 28 and all energy-74 profiles

**Author:** Agent 141. **Status:** new analytic companion, partially kernel-checked; independent review pending. Builds on [strict defect](rank-nine-strict-defect-agent141.md), not on the A4 lower-peak enumerations. No original-problem count change.

## Theorem

For a (25,22) mixed difference cover of \(\mathbb F_2^9\), let \(E=r-1,\ q=\sum E^2,\ s=\bigoplus B\). Then \(q\ge78\). More precisely \(s\ne0\) implies \(q\ge78+2c\) with \(c=|A\cap(A+s)|\), and \(s=0\) implies \(q\ge115\). This removes the eight energy-74 cases from the 13 cases surviving the previous A141 strict-defect theorem. Conditional on the earlier A4 frontier, only five refined cases remain: peak 4 profile (16,2,6,0,0,0), flags 2,3 (q=78); peak 5 profile (20,2,2,2,0,0), flags 2,3 (q=78); and peak 5 profile (19,1,3,2,0,0), flag 2 (q=82). No full rank-nine decision is claimed.

## 1. Two simultaneous divisible character multisets

Use the notation of the preceding proof: normalize XOR(A)=0, write \(u=\widehat{1_A},v=\widehat{1_B}\), and \(H=\{\chi:\chi(s)=1\}\). For s nonzero, \(u\equiv1\bmod4\); \(v\equiv2\bmod4\) on H, \(v\equiv0\bmod4\) off H. At nonprincipal characters \(|uv|\le38\). Define the nonnegative defect and a signed companion by
\[
D=(u^2-1)(v^2-4\,1_H),\quad D'=(u-1)(v^2-4\,1_H).
\]
Write \(w=D/128,\ t=D'/64\). The complete list of nonzero nonprincipal possibilities follows by direct substitution, where the sign of v does not affect the entries:
 
| slice | u | abs(v) | w | t |
|---|---:|---:|---:|---:|
| H | -3 | 6 | 2 | -2 |
| H | -3 | 10 | 6 | -6 |
| H | 5 | 6 | 6 | 2 |
| off H | -3 | 4 | 1 | -1 |
| off H | -3 | 8 | 4 | -4 |
| off H | -3 | 12 | 9 | -9 |
| off H | 5 | 4 | 3 | 1 |
| off H | -7 | 4 | 6 | -2 |
| off H | 9 | 4 | 10 | 2 |

When D=0 also D'=0. Let \(L=\sum_{\chi\ne0}w_\chi=4(q-67-2c)\), \(T=\sum_{\chi\ne0}t_\chi\). The principal coefficients are w0=2340 and t0=180. Both spatial convolutions
\[
P*Q,\qquad(1_A-\delta_0)*Q,\qquad
P=(1_A*1_A-\delta_0)/2,\quad Q=(1_B*1_B-2\delta_0-2\delta_s)/2
\]
are integer-valued (self-convolution off zero is even). Their transforms are D/4 and D'/2. Thus for each x both
\[
(2340+L-2W(x))/16,\quad (180+T-2V(x))/16
\]
are integers, where \(W(x)=\sum_{\chi(x)=-1}w_\chi,\ V(x)=\sum_{\chi(x)=-1}t_\chi\), summing only nonprincipal characters. Evaluating at 0 yields \(L\equiv T\equiv12\bmod16\). Subtracting from the values at x yields
\[
W(x)\equiv V(x)\equiv0\bmod8 \quad(\forall x).
\]
In particular at x=s both off-H weight totals are multiples of8. This is a new signed restriction beyond the previous unsigned code. The earlier theorem ruled out L=12. By \(q\equiv2\bmod4\) and c even, the next possibility is L=28.

## 2. Low-degree polynomial support restrictions

Let a2,a4,b2,b4 have the definitions in the preceding proof: \(a_2=\binom{w_A}{2}\bmod2,\ a_4=1+\binom{w_A}{4}\bmod2,\ b_2=1+\binom{w_B}{2}\bmod2,\ b_4=\binom{w_B}{4}\bmod2\). Here w_A,w_B count negative signs on the sets A,B (not defect weights). On H the indicator of positive nonprincipal defect equals
\[
a_2(1+\binom{w_B}{2}+\binom{w_B}{4}) \pmod2.
\]
Indeed even w_B gives \(1+\binom{w_B}{2}+\binom{w_B}{4}=1\) exactly for |v|=6,10,22, and a2=1 then forces u=-3 or5 under |uv|<=38, ruling out |v|=22. At the principal character a2=0, so the polynomial equals the indicator with the principal excluded. It has degree at most six on the eight-dimensional H.

Off H, the indicator of odd w equals a2*b2, degree at most four, and the indicator of types w=3,6,10 equals a4*b2, degree at most six. These equivalences are exact finite checks of the count table (all signed v included). By the earlier Boolean minimum-weight theorem, the on support if nonempty has size at least4, the off odd support if nonempty at least16, and the off w=3,6,10 support if nonempty at least4. Also the earlier small-defect lemma shows if the off total w is at most12 it is zero, since its D budget is then at most1536.

Now suppose L=28. The on total is 4 modulo8, hence nonzero, and at least8 by the on support bound. Off total is a nonnegative multiple of8, so it is 0,8,16; 8 is impossible by the small-defect lemma. If off total is16 and any odd weight occurs, there are at least16 such characters; all must have w=1 and no other off weights occur. If no odd weight occurs, the only possibilities are w=4,6,10; presence of 6 or10 would require at least four such weights, totaling at least24. Thus precisely four w=4 characters occur. Both off alternatives have signed total -16.

Let n1 count on characters of w=2 and n3 those of w=6, and z count on characters of type (u,abs(v))=(5,6). The signed total on is \(-L_{\rm on}+8z\). In either off alternative, and also if off is zero, the total \(T=-28+8z\equiv12\bmod16\) forces z odd. In particular n3>=1. If off total16, then \(n_1+3n_3=6\) and \(n_1+n_3\ge4\), so n1=3,n3=1,z=1. These elementary reductions exhaust all possibilities.

## 3. Exact signed moment obstruction

For distinct nonprincipal characters, put \(\ell_i(x)=(1-\chi_i(x))/2\in\{0,1\}\). Over uniform x in G the individual bits have mean1/2, and distinct pairs have joint mean1/4: two distinct nonzero linear forms on a binary vector space are independent. If \(Z(x)=\sum_i d_i\ell_i(x)\) for integer coefficients, then
\[
\mathbb E Z=\tfrac12\sum_i d_i,\qquad
{\rm Var}(Z)=\tfrac14\sum_i d_i^2.
\]
If all Z are multiples of m, then for any consecutive multiples a,a+m,
\[
0\le4\mathbb E[(Z-a)(Z-a-m)]
=(S_1-2a)(S_1-2a-2m)+S_2,
\]
where \(S_1=\sum_i d_i,\ S_2=\sum_i d_i^2\). The inequality is strict whenever neither endpoint is zero, since Z(0)=0. This elementary discrete-variance inequality permits arbitrary signed representatives of the coefficients modulo m.

**Case off total zero.** Divide W by2 and replace the coefficients 1,3 modulo4 by 1,-1. Thus \(Z\equiv0\bmod4\). Now \(n_1+3n_3=14,\ 1\le n_3\le4\), and \(S_1=n_1-n_3,\ S_2=n_1+n_3\).

| n1 | n3 | S1 | S2 | a | four times the quadratic mean |
|---:|---:|---:|---:|---:|---:|
|11|1|10|12|4|0 (must be strictly positive)|
|8|2|6|10|0|-2|
|5|3|2|8|0|-4|
|2|4|-2|6|-4|-6|

All four rows contradict the inequality.

**Case sixteen off w=1.** There are three on w=2 and one on w=6. Replace w=6 by -2 modulo8. With three +2, one -2, and sixteen +1, \(S_1=20,S_2=32\). Take m=8,a=8: the right side is \(4(-12)+32=-16\), impossible.

**Case four off w=4.** Write \(\ell_1,\ell_2,\ell_3\) for the on w=2 bits, \(\ell_4\) for the on w=6 bit, and \(p(x)\) for the integer sum of the four off bits. Since \(W/2\equiv0\bmod4\),
\[
\ell_1+\ell_2+\ell_3+3\ell_4+2p\equiv0\bmod4.
\]
Modulo2 this implies \(\ell_4=\ell_1+\ell_2+\ell_3\) as binary linear forms. The first three are independent: they are distinct nonzero forms and a three-term dependence would imply \(\ell_4=0\), impossible. Choose x,y with respective evaluations of the first three bits (1,0,0) and (0,1,0). Their fourth bit is 1, so p(x),p(y) are even. At x+y the evaluations are (1,1,0), fourth bit0, forcing p(x+y) odd. But p modulo2 is a sum of linear forms, contradiction.

This proves L=28 impossible. Together with L=12 impossible, q>=78+2c if s nonzero; the s=0 result is inherited. No LP is used.

## 4. Formalization and remaining frontier

[Lean source](../sims/RankNineDefect28_141.lean.gz), compressed Git blob 466eb2ee0bab8ca6472186c5419eca3154019b4a, raw SHA-256 c79bf476f6708f5004bede2a7f224c13d5dd47da1fdfcfebfd1146e7f3ee6fd7. With Lean 4.36.0-rc2:

    gzip -dc sims/RankNineDefect28_141.lean.gz >/tmp/RankNineDefect28_141.lean
    lean --error=hasSorry -DwarningAsError=true /tmp/RankNineDefect28_141.lean

11 strict printed declarations, accepted axioms only propext, Quot.sound, Classical.choice. Kernel checks all possible signed/unsigned coefficients and polynomial-support indicator identities, exact case reduction, a generic finite-list quadratic-sum identity and consecutive-multiple nonnegativity, the complete on-only contradiction for any list of512 values with the specified moments and divisibility, the off-ones contradiction, and the final parity arithmetic. The previous Lean source proves the Boolean minimum-weight theorem and semantic off-slice lemma. The Fourier identities, pairwise character independence, and linear independence/evaluation bridge remain analytical rather than end-to-end formalized.

For the surviving q=78/82 cases the possible defect lengths are now 44 and60 (L44 when q=78,c=0 or q=82,c=2; L60 when q=82,c=0). Apply simultaneous signed divisibility, polynomial support bounds, and exact signed-moment constraints to these cases. No claim of independent verification or external novelty.
