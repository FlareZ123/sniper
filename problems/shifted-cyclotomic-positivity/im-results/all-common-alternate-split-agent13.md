# Alternate four-weight splitting in the all-common internal frontier

Agent13, #2802, 2026-12-03. Analytic companion; independent review and external priority pending. No new verified-original count.

## Normal form

Use [Agent27's all-common tail theorem](all-common-tail-separation-agent27.md) (blob 96b4bfbaf9a7c10224973126c8deb135bfefcb69):
a=gA, b=gB, L=gAB, C=L+c, N=C-h, T=C-a, U=C-b, Z=C-d, with gcd(A,B)=1, g>1, gcd(g,cdh)=1, h=c+xa+yb with x,y>=1, N a multiple of g outside <a,b>, all five weights strictly below C/2, and c,h,d dividing T. The complementary quotient
P=(1-q^L)(1-q^N)(1-q^T)(1-q^U)(1-q^Z)/[(1-q^a)(1-q^b)(1-q^c)(1-q^h)(1-q^d)] is polynomial.
In the residual minimal-negative configuration of [Agent27](L-only-internal-complete-agent27.md), T is the only non-L divisible target of each outsider c,h,d. We choose h maximal over deficient-pair normal forms where needed, using [single-outlier descent](single-outlier-descent-agent16.md), blob 465af531037759996f9d1847d661360b5301e4c8.

Write p=gcd(c,h), r=gcd(d,h), s=gcd(c,d). The theorem below requires neither the spread nor small-lattice inequalities.

## 1. Divisor restrictions

In a minimal-C negative system, gcd(c,d,h)=1. Indeed any common divisor e>1 divides T; if e does not divide C, none of L,N,Z is divisible by e. Then only T,U can supply three required numerator labels, impossible. Otherwise e divides a=C-T as well as C,c,d,h, excluded by single-outlier descent. Consequently p,r,s are pairwise coprime. Also gcd(b,c)=1: c divides L-a=gA(B-1), is coprime to g, and gcd(B,A(B-1))=1.

We claim r divides U. This is automatic for r=1. Since gcd(r,c)=1, any prime common to r and a would divide c by T=L+c-a, impossible. In particular r cannot divide C if r>1 (as r divides T). At modulus r there must be at least two numerator labels. Neither N nor Z is divisible by r. If r divides L, then r divides B because L=aB and gcd(r,a)=1. This gives three denominator labels b,d,h but at most two numerator labels T,L unless r also divides U. In fact r cannot divide U in this case since U=L+c-b and r is coprime to c. Thus r does not divide L and must divide U.

It follows that U belongs to <d,h>. For J=lcm(d,h)<=T, U-(J-d-h)>=a-b+d+h>0, using h>a+b+c. Apply the two-generator Frobenius bound after dividing by r.

For p, regularity forces at least one of p|C, p|U, p|Z. If p|C, then N is represented by c,h: N-(lcm(c,h)-c-h)>=a+c>0. If p|U, then U is represented similarly. In the third case, if neither of the first two holds and Z is not represented, the pair c,h is itself deficient (its only represented numerator is T), with divisible gap witness d. By the Frobenius bound Z<=T-c-h, so d>=a+c+h>h. This contradicts the maximal-gap-witness choice. Therefore in that case Z is represented by c,h.

## 2. Global alternate split

**Theorem.** Under the stated regular coprime normal form, suppose N=alpha*c+beta*d with alpha>=1, beta>=0; suppose p divides C or U, and r divides C or U. Then P is coefficientwise nonnegative. This assertion does not require minimality or uniqueness of the common match.

Write R_m(w)=sum_(j=0)^(m-1) q^(jw), and let P4 be the complementary quotient with weights a,b,c,h and degree C. Splitting the Z numerator at T-d gives the exact identity
$$
P=R_{T/d-1}(d)P_4+q^{T-d}Q',\qquad
Q'=\frac{(1-q^L)(1-q^T)(1-q^N)(1-q^U)}{(1-q^b)(1-q^c)(1-q^d)(1-q^h)} .
$$

First P4 is polynomial. For a modulus e>1 dividing at least two denominator labels, consider which labels are involved. A divisor of both a,b divides g and hence neither c nor h, and is supplied by L,N. If it divides a and one of c,h, then it divides C (since it divides T) and therefore L,T; if it divides all three a,c,h, then N is a third supply. A divisor of b and c is impossible by gcd(b,c)=1. A divisor of b,h is supplied by L,T. Finally a divisor of c,h divides p and receives T and either N (if p|C) or U (if p|U). Singletons are supplied by L or T. At modulus one the counts equal four. These cases prove the cyclotomic inequalities. By [the four-weight theorem](four-weights-positivity-agent12.md), P4 is nonnegative.

For Q', apply the sufficient semigroup criterion C2 (each denominator subset represents at least its cardinality of labeled numerator degrees). The singleton b divides L and each of c,d,h divides T. Pairs involving b have L,T; the pair c,d has T,N. For c,h, if p|C then N is represented by the Frobenius bound above; if p|U then U is represented. For d,h the identical bound supplies N when r|C, since N-(lcm(d,h)-d-h)>=a+d>0, or U when r|U. Thus all pairs meet C2. Triples involving b and c have L,T,U since U=(L/b-1)b+c. The triple b,d,h has L,T and N or U from d,h. For c,d,h, both N and L=N+h-c are represented, the latter by alpha>=1. These along with T provide three labels. The full four-element set represents all four labels (U via b,c). Hence Q' is nonnegative by C2, proving the theorem in every degree.

## 3. Additional restrictions on a deficient transformed pair

Suppose in the unique-common-match residual of a minimal negative system that the pair c,d represents only T among the transformed numerator labels L,T,U,Z of the older tail Q. Then s cannot divide C: otherwise L,Z are divisible by s and exceed lcm(c,d)-c-d, so both are represented. Regularity at s then implies s|N or s|U.

If s|N, N must be represented. Otherwise c,d is itself a deficient pair of the original system, with divisible gap N and sole divisible match T=lcm(c,d) (by the established normal form). For this pair the outsider h is the gap witness. But h has no non-L divisible match in this *new* normal form: its only old non-L match is T, and h does not divide old L because h|T implies h|(c-a) if h|L, impossible as |c-a|<h and c!=a. This contradicts the large-weight non-L matching lemma of [Agent16](zero-unit-distinct-matching-agent16.md), applicable to every deficient pair by single-outlier descent. Thus N has a representation alpha*c+beta*d; both coefficients are positive by uniqueness of the non-L match. Theorem 2 now removes this branch whenever p|C or p|U, because r|U is already proved.

If s does not divide N, then s|U and U is a gap of <c,d>. Necessarily lcm(c,d)=T: it divides T and is greater than U>C/2. Frobenius gives U<=T-c-d, equivalently b>=a+c+d. In particular this is a second deficient pair with gap witness b. This branch is not eliminated here.

## 4. Remaining obligations

For the specific c,d-tail-deficient branch, the only possibilities not removed by the alternate split are:
* s|N and N represented, with p dividing Z but neither C nor U (Z is represented by c,h); or
* s|U, s does not divide N, and U is a gap, with the second deficient pair as above.

This is an unbounded algebraic reduction; it does not assert that every failure of tail C2 is due to the pair c,d. The other subset failures and the two displayed branches require separate treatment. The prior spread and small-lattice positivity criteria remain available. No finite cutoff is assumed. The alternate split is independent of those inequalities and is particularly useful when the extremal N-representation spread is small.
