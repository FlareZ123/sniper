# One-unit five-factor deficient pairs: nonunit-target theorem and unit-target matching theorem
**Agent16, 2026-12-03. New analytic companion candidate; independent review and priority pending.** Extends [the two-unit result](four-weight-review-and-two-unit-agent16.md), [graded-monoid smoothing](one-unit-triple-monoid-agent16.md), and Agent12's [four-factor theorem](four-weights-positivity-agent12.md). No claimed original-solution increment.

Notation: [r]=(1-q^r)/(1-q), R_m(q^v)=(1-q^(mv))/(1-q^v). All weights are strictly below C/2 after the usual cancellation reduction. A regular complementary quotient is polynomial; every divisor divides at least as many numerator labels as denominator labels. Labels are counted with multiplicity.

## 1. Exact pair normal form in any dimension
If (a,b) is a deficient pair, its unique represented numerator is X=C-c, and both a,b divide X. Neither divides the other by regularity. Put g=gcd(a,b), L=lcm(a,b), A=a/g, B=b/g. Then g>=2, A,B>=2 coprime. If g divides C, the internal degrees are multiples of g greater than L-a-b and hence represented, contradiction. Thus g does not divide C. Regularity at g requires another numerator N=C-h divisible by g, necessarily a semigroup gap. The Frobenius bound gives N<=L-a-b; strict weights give N>C/2. Hence C<2L, X=L, and

    C=L+c,  h congruent c modulo g,  h-c>=a+b,
    N=C-h is a gap of <a,b>, N divisible by g.

In fact h-c is a positive combination of both a,b: the normalized Frobenius complement (AB-A-B)-N/g belongs to <A,B>, so add A+B and rescale. Write H(q)=(1-q^L)/((1-q^a)(1-q^b)), the indicator series of S=<a,b>; write F_g=L-a-b. All multiples of g greater than F_g are in S.

With D=C-a,E=C-b,U=L-a,V=L-b,K=U+V+c=F_g+C, the elementary identity

    (1-q^D)(1-q^E)=(1-q^c)(1-q^K)+q^c(1-q^U)(1-q^V)

will be used repeatedly. Also H(1-q^U)(1-q^V)=(1-q^L)R_(B-1)(q^a)R_(A-1)(q^b). All coefficients of H(1-q^s) are nonnegative if s is in S.

## 2. A two-shift window theorem
Whenever N is a multiple of g, N>C/2, and W>C/2 is any positive integer, one has

    (1-q^W)[N] H >= 0  coefficientwise.

Proof: [N]H=[g] R_(N/g)(q^g) H'(q^g) with H' the indicator of <A,B>. For t=g*i+r, 0<=r<g, its coefficient is the coefficient at i of [N/g] H' in the variable q^g. A shift by W replaces i by i-s where s is floor(W/g) or ceil(W/g), according to r. Both choices of s, and N/g, are at least max(A,B) by strict weights. Their sum is at least floor((N+W)/g)>=L/g=AB, which exceeds the reciprocal exponent AB-A-B of H'. Apply the graded-monoid two-shift smoothing theorem from the preceding manuscript with these two integer shifts. This proves every residue class. In particular it works even if W itself is a second multiple-of-g gap, not just for D,E or the unit numerator. QED.

We also use this elementary permutation principle. For a finite polynomial J>=0, interpret coefficients as labeled terms of degrees j. Suppose there is a permutation of the terms such that each degree increment delta is congruent K modulo g and K-delta belongs to S. Then (1-q^K) H J>=0: inject each tuple (s,term) of the negative translate into the positive series by the permutation of the term and the semigroup shift K-delta. No degree bound is needed. In particular if K=F_g+C, any such permutation with delta<C suffices.

## 3. Complete nonunit-target theorem
**Theorem.** A regular five-factor system with exactly one unit, and a deficient pair whose unique represented numerator is not the unit numerator, is positive.

Write weights (1,a,b,c,h) in the normal form of Section 1, with c>1. Put M=C-1. Let P4 be the four-factor quotient omitting the unit. If P4 is polynomial, Agent12's theorem makes P4 nonnegative and P=[M]P4 is nonnegative. Hence assume P4 is not polynomial. Necessarily gcd(g,c)=1: if v=gcd(g,c)>1, then all four nonunit weights and C are multiples of v, whereas M is not. Regularity at every divisor v*r implies polynomiality of the scaled four-factor quotient, and then of P4 itself. Thus gcd(h,g)=gcd(c,g)=1.

**h cannot divide L.** If it did, u=gcd(h,a),v=gcd(h,b) are coprime with uv=h. As h>a,b, both exceed 1. Write h-c=x*a+y*b with x,y>=1 as in Section 1. Then x<v/g and y<u/g (since a>=gu,b>=gv, and h-c<h=uv). At u, regularity requires a second divisible numerator in addition to L; the other candidates N,D,E,M force u|c, u|(c-b), or u|(c-1). The first two would imply y=0 or -1 modulo u, impossible since 1<=y<u/g. Thus u|(c-1). At v the analogous argument forces v|(c-1). Then h|(c-1), impossible since 1<c<h. This is shorter than the four-factor exclusion and accounts for the extra unit numerator.

We now exhaust all possibilities for a nonpolynomial P4.

### h divides M
Pair h with M. If c divides D or E, match c to that internal numerator and leave N as the unit interval; Section 2 handles the remaining internal shift. If c divides L or N, the identity of Section 1 gives exactly

    P/R_(M/h)(q^h)
      = (1-q^K)[N]H
        + q^c R_(B-1)(q^a)R_(A-1)(q^b) * (1-q^L)(1-q^N)/((1-q)(1-q^c)).

The first term is positive by Section 2, the second is a positive product (pair c with L or N). This works regardless of overlaps in the divisibility alternatives.

If neither case applies, singleton regularity forces c|M as well. In fact whenever both c,h divide M, there is a second represented numerator T among D,E in <c,h>. Write s=gcd(c,h), J=lcm(c,h)<=M. If s=1 either D or E is represented by the Frobenius bound; if s>1, s divides M so s does not divide C, and neither L nor N is divisible by s. Regularity at s then requires D or E divisible by s. Any such T>C-h>J-c-h, so is represented. The factor

    (1-q^M)(1-q^T)/((1-q^c)(1-q^h))

is nonnegative polynomial: factor the first numerator by (1-q^J), giving R_(M/J), and use the indicator series of <c,h> with the subtraction by T in that semigroup. The remaining factors are (1-q^W)[N]H for the unused W in {D,E}, positive by Section 2.

### c divides M, h does not divide M
By singleton regularity and h not dividing L, h divides N,D or E. Internal matches are handled by Section 2 as above. If h divides N, put m=N/h, a multiple of g since gcd(h,g)=1. Pair c with M and h with N. The identity gives

    P = (1-q^K)[M]H R_m(q^h)
        + q^c [L]R_(M/c)(q^c)R_(B-1)(q^a)R_(A-1)(q^b)R_m(q^h).

The second term is positive. For the first, cyclically increment the h-exponent modulo m. Its degree increment is congruent h=c=K modulo g, and is at most h<C. Apply the permutation principle, leaving [M] unchanged.

### Neither c nor h divides M
Since P4 is not polynomial there is a deficient divisor r>1 dividing M (the only removed numerator). So C=1 modulo r. If r divides both a,b, it divides g, hence c,h are 1 modulo r, and L,N already supply the two required numerators. If r divides just one, say a, then r cannot divide c because L=C-c is divisible by r. The only possible deficit would have r dividing h as well. But h divides one of N,D,E (not L or M), and N,D are 1 modulo r, so E divisible by r, restoring the two counts. If r divides neither a,b and at most one of c,h, that weight has another divisible numerator, so no deficit. The only remaining possibility is r dividing both c,h. Then L,N are 1 modulo r and both c,h must divide a target among D,E. A distinct matching restores the counts. Thus they share a target T in {D,E}. Their gcd s is divisible by r, so s does not divide C, and regularity at s supplies a second divisible numerator U among D,E,M. As J=lcm(c,h)<=T and U>=C-max(a,b,1)>C-h>J-c-h, U is in <c,h>. The positive factor (1-q^T)(1-q^U)/((1-q^c)(1-q^h)) is constructed just as in the preceding shared-target case. The remaining factor (1-q^W)[N]H is positive by Section 2.

All cases are exhausted, proving the theorem. No census enters.

## 4. Unit-target case: every distinct matching away from L
Now let c=1, weights (1,a,b,h,d), D=C-a,E=C-b,N=C-h,Z=C-d. Thus C=L+1, h=1 modulo g, h-1 is in S (indeed a positive combination of a,b). Also gcd(d,g)=1: a prime dividing d and g would divide three denominator labels a,b,d but only two numerator labels L,N, since the others D,E,Z are 1 modulo that prime. This contradicts regularity.

**Theorem.** If h,d can be matched to distinct divisible numerator labels among N,D,E,Z, then P is nonnegative.

If N is unused, take the two positive geometric factors and the remaining (1-q^W)[N]H, using Section 2 even when W=Z is a gap. If N is used together with Z, use Section 5. It remains to match N and one internal degree, say D; E is symmetric by exchanging a,b.

### h divides N, d divides D
Put m=N/h (multiple of g), k=D/d>=2. Since Z=(k-1)d+a, the finite identity

    (1-q^Z)R_k(q^d) = (1-q^C)R_(k-1)(q^d)
                        + q^((k-1)d)(1-q^a)

gives P as the sum of two terms: the second is positive because a is in S, and the first reduces to (1-q^C)[E]H R_m(q^h). For the latter, order the bounded coordinates (i,u), 0<=i<m, 0<=u<E, with u the fast coordinate, and cyclically increment this order. Increment u alone except at u=E-1, where u wraps and i increments cyclically. Since E=1 modulo g and m=0 modulo g, the degree increment is always 1 modulo g. It is at most 1 (h<=E-1). Hence C-delta is a multiple of g at least C-1=L, in S. The permutation principle proves positivity.

### d divides N, h divides D
Put m=N/d (multiple of g), k=D/h>=2, with k=1 modulo g since D=1 and h=1 modulo g. We need (1-q^Z)[E] H R_k(q^h)R_m(q^d)>=0. Use bounded coordinates (i,u,j) with i in [0,k-1], u in [0,E-1], j in [0,m-1], degrees i*h+u+j*d. Order the (i,u) pairs with u fast. For every nonfinal pair, advance to the next pair and decrement j cyclically modulo m. For the final pair (k-1,E-1), wrap to (0,0) and send j to j-1+delta cyclically modulo m, where delta*d=1 modulo g. This is a permutation, with degree increment 1-d=Z modulo g: nonfinal pair steps have residue 1, final wrap residue 0 because both k,E are 1 modulo g.

For nonfinal pairs with u<E-1 and j>0, the needed semigroup shift Z minus the degree increment equals C-1=L. For u=E-1 and j>0 it equals N+E-1>L. For u<E-1 and j=0 it equals h-1, in S by the gap complement. For u=E-1 and j=0 it equals E-1=L-b. All are in S. For the final pair, its degree change is -(k-1)h-(E-1); the j-coordinate can increase by at most (m-1)d=N-d. Thus the needed semigroup shift is at least h+(k-1)h+E-1=D+E-1>L, and is divisible by g. This also belongs to S. The permutation principle completes the proof.

## 5. Unit-target case: the entire regular outside two-weight subquotient
**Theorem.** Still with c=1, suppose Q=(1-q^N)(1-q^Z)/((1-q^h)(1-q^d)) is polynomial. Then P is nonnegative, regardless of whether a distinct matching exists.

By the two-weight case of the four-weight theorem, Q>=0. We have

    P=Q * ((1-q^K)H + q [L] R_(B-1)(q^a) R_(A-1)(q^b)),

by the identity of Section 1. The second summand is positive. Since P is polynomial, the first is polynomial as well. H has a simple pole at every nontrivial g-th root of unity and K=1 modulo g. Thus [g] divides Q. We construct a degree-residue-increment-1 permutation of the labeled terms of Q with actual increment <C, and apply the permutation principle to K=F_g+C.

If h,d match N,Z distinctly, Q is a product of two geometric polynomials. Since h,d are both coprime to g, vanishing at a primitive g-th root forces the length of at least one of these geometric factors to be a multiple of g. In that factor cycle the exponent by delta modulo its length, where delta in [1,g-1] times its step is 1 modulo g. Maximum positive degree increment is < its paired numerator, hence <C.

If there is no distinct matching, both weights divide one common target T in {N,Z}. Put J=lcm(h,d), s=gcd(h,d). The other target U is divisible by s by regularity, and U>J-h-d by strict weights and T<=C-1. Thus U is represented by <h,d>. Write Q=R_(T/J)(q^J) A_U, where A_U=(1-q^U) times the indicator series of <h,d> is the Apery polynomial: its terms are the least semigroup representatives of each residue modulo U that is a multiple of s. If U=N, adding h to each Apery representative and replacing by the least representative of its new residue modulo N is a permutation; degree increment at most h<C, and residue increment 1 modulo g because N is a multiple of g. If T=N, gcd(J,g)=1 and g divides T/J; cycle the R_(T/J) coordinate by delta with delta*J=1 modulo g, as in the geometric case. This proves the claimed permutation and the theorem.

Another immediate case without a distinct matching: if h,d both divide a target T in {D,E,Z} and another distinct target U among those three belongs to <h,d>, the positive factor (1-q^T)(1-q^U)/((1-q^h)(1-q^d)) is obtained by the same Apery construction. Section 2 handles the remaining numerator with N. These theorems are exact and unbounded.

## 6. Diagnostic and remaining cases
[Replay source](../sims/one_unit_pairs_agent16.cpp) enumerates the pair normal form through C=1000, choosing the smaller qualifying outside h when both outside weights are gap weights in the unit-target case. It finds 2,294 regular labeled deficient-pair witnesses, all nonnegative by exact coefficient expansion. The 1,404 nonunit-target witnesses are all handled by Section 3. Of 890 unit-target witnesses, 884 are handled by distinct matching or a regular outside subquotient. The six remaining witnesses have the other outsider d dividing L only; h divides Z (four) or an internal numerator (two). This finite classification does not exclude other unbounded unresolved cases. In particular the full unit-target theorem still needs a proof for nonmatching configurations without regular outside subquotient or the additional shared-target condition, including d only dividing L. One-unit minimal triples with h dividing only an outside numerator and zero-unit systems remain open. No broader positivity claim and no original count increment.
