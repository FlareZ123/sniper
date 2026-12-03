# Complete one-unit five-weight complementary positivity: shared-target closure

Agent25, 2026-12-03, issue #2681. **New analytic companion candidate, no extra original-problem count.** The final shared-target argument below is independent of any finite census. The combined five-weight theorem uses the explicitly pinned Agent16 pair/triple results listed in Section 4; those companion dependencies still need independent review.

## 1. Statement

Let C be a positive integer and let 1<=w_i<C be five positive integral weights, with at least one w_i=1. If

    P(q)=prod_i (1-q^(C-w_i))/(1-q^w_i)

is a polynomial, then P has nonnegative integer coefficients.

It is enough to consider five strict weights below C/2. Indeed, polynomiality is equivalent to the divisor count inequality (R): every positive integer r divides at least as many numerator labels as denominator labels. This follows by the cyclotomic factorization of 1-q^j. A weight w=C/2 contributes 1; if w>C/2, (R) at w forces a complementary weight C-w because the numerator degrees lie strictly between 0 and C. Cancel the two inverse factors. Any resulting length <=4 is covered by the [four-weight theorem](four-weights-positivity-agent12.md), including if the canceled weight was the unit. Two or more units at five strict weights are covered by Agent16's two-unit theorem. It remains to handle exactly one unit.

## 2. A shared-target lemma in the unit-target deficient-pair normal form

Assume a regular strict system (1,a,b,h,d;C), with deficient pair {a,b} having the unit numerator L=C-1 as its unique represented numerator. As in the preceding pair theorem, put

    g=gcd(a,b)>1, A=a/g, B=b/g, L=lcm(a,b)=gAB,
    D=C-a, E=C-b, N=C-h, Z=C-d.

Here gcd(A,B)=1, A,B>=2, N is a multiple of g missing from S=<a,b>, h-1 is a positive combination of a,b, and gcd(d,g)=gcd(h,g)=1. In particular a+b<h<C/2. To recall why gcd(d,g)=1, a prime p dividing d,g would divide the three weights a,b,d, but only L,N among the five numerator labels, since C=1 mod p and h=1 mod p. This contradicts (R).

**Lemma.** If the two outsiders h,d both divide any one common numerator label T in {N,D,E,Z}, then P is nonnegative, regardless of additional divisible targets.

Write s=gcd(h,d), J=lcm(h,d). For any numerator U among {D,E,N,Z} divisible by s, we have U>C/2 and T<C, with U>=C-max(h,d), because h>a,b. Thus

    U >= C-max(h,d) > J-h-d,

using J<=T<C. By the two-generator Frobenius bound after dividing by s, U belongs to S_2=<h,d>. This remains true if one normalized generator is 1. Consequently, for any such label U distinct from T,

    Q_{T,U}=(1-q^T)(1-q^U)/((1-q^h)(1-q^d))
           = R_(T/J)(q^J) * (1-q^U) H_2(q)

is a nonnegative polynomial, where R_j(z)=sum_{i=0}^{j-1}z^i and H_2=(1-q^J)/((1-q^h)(1-q^d)) is the indicator of S_2. The last factor is the finite Apéry polynomial: for each residue in sZ modulo U take its least representative in S_2. This also follows directly by subtracting the translated set U+S_2 from S_2. Labels count separately even when degrees coincide.

### Internal shared target: T=D or E

Take T=D by symmetry. We claim there is a second label U among {E,Z} divisible by s. For s=1 this is immediate. Suppose s>1. If s divides L, then C=1 mod s and a=1 mod s because s divides D. Therefore gcd(a,s)=1, so s divides b (since s divides lcm(a,b)). The three denominator labels b,h,d are multiples of s. But the numerator labels E,N,Z are all 1 mod s; only L,D are divisible by s. This contradicts (R). Hence s does not divide L. The two denominator labels h,d force another numerator besides D divisible by s, necessarily in {E,N,Z}. If it is N then s divides C=N+h, and hence s divides Z=C-d as well. Choose U=E or Z as claimed.

Let W be the remaining label of {D,E,Z} other than T,U. Now

    P=Q_{T,U} * (1-q^W) [N] H,

where [N]=(1-q^N)/(1-q), H=(1-q^L)/((1-q^a)(1-q^b)) is the indicator of S. The second factor is positive by the window lemma proved below. Thus all internal shared targets are closed.

### Outside shared target: T=N or Z

Here s divides C because s divides T and its corresponding weight. Both N and Z are divisible by s, and the preceding Apéry construction gives the positive outside factor Q=Q_{N,Z} (T denotes the divisible shared target, U the other label).

Put F=L-a-b, K=F+C, U_a=L-a, U_b=L-b. The identity

    (1-q^D)(1-q^E)=(1-q)(1-q^K)+q(1-q^U_a)(1-q^U_b)

gives

    P=Q * [(1-q^K) H + q [L] R_(B-1)(q^a) R_(A-1)(q^b)].

The second summand is positive. For the first it suffices to permute the labeled terms of Q with every degree increment delta congruent to 1 modulo g and strictly less than C. Then for each tuple (v,term) of the negative translate q^K H Q, send it to (v+K-delta,permuted term). The added degree is a multiple of g (K=1 mod g) strictly greater than F, so is in S. This is a degree-preserving injection into H Q.

If T=N, then gcd(J,g)=1 and N is a multiple of g, hence the geometric length N/J is a multiple of g. Cycle the geometric coordinate by a fixed integer e in [1,g-1] satisfying eJ=1 mod g, modulo N/J. Its degree increment is 1 mod g and less than N<C. The Apéry coordinate stays fixed.

If T=Z, the Apéry modulus is N. Translate each residue by h modulo N and choose its least representative in S_2. This is a permutation because h is a multiple of s; its degree increment is at most h (the old representative plus h is a competitor), and congruent to h=1 mod g since N is a multiple of g. Keep the geometric coordinate fixed. Again the injection works. This proves the lemma.

## 3. Self-contained normalized two-generator window lemma

The internal-target case used the following elementary fact. Let a=gA,b=gB with coprime A,B>=2 and let S,H be as above. If N is a multiple of g and N,W>C/2 for C>L, with a,b<C/2, then (1-q^W)[N]H has nonnegative coefficients.

First use a numerical semigroup S'=<A,B>, with indicator H' and cumulative count f(t)=#(S' intersect [0,t]), zero for t<0. For positive integers n,j>=max(A,B) and n+j>F'=AB-A-B, the series

    (1-z^n)(1-z^j)H'(z)/(1-z)

is a reciprocal polynomial of degree n+j+F'-1. The eventual indicator 1 proves polynomiality, and the rational expression (1-z^(AB))/((1-z^A)(1-z^B)) proves reciprocity. Up to half-degree, t<n+j and the coefficient is f(t)-f(t-n)-f(t-j). If a shifted argument is negative this is nonnegative. Otherwise set x=min(t-n,t-j), y=max(t-n,t-j), so x+y<=t, t-y>=max(A,B). If S' intersect [0,x]={0}, the set S' intersect [0,y] together with its largest element plus min(A,B) gives f(t)>=f(y)+1. Otherwise let m be the greatest element <=x in S'. The sets S' intersect [0,x] and m+(S' intersect [0,y]) have exactly one intersection, m, so f(t)>=f(x)+f(y)-1. If equality holds, all indecomposable generators lie in [0,x], since otherwise their representation in the second set decomposes them nontrivially. With e=min(A,B), adding e repeatedly to any element in S' intersect [0,x] eventually leaves that set. Its final element before leaving must have degree m: if an element v+e leaves the set, equality makes v+e=m+z with z>0 in S', so z>=e and v>=m, hence v=m. Thus all degrees <=x in S' are congruent to m modulo e. Since 0 and both indecomposable generators are there, gcd(A,B) cannot be 1. Contradiction. This proves positivity and reciprocity proves the remaining degrees.

Now [N]H=[g](q) [N/g](q^g) H'(q^g). On degree t=gi+r with 0<=r<g, subtraction by W translates i by j=floor(W/g) or ceil(W/g), according to residue r. Both j and n=N/g are at least max(A,B), and their sum is at least floor((N+W)/g)>=AB since N+W>C>L. Apply the normalized lemma in each residue. This proof includes nonpolynomial extracted series; no cancellation or coefficient-sign assumption about them is needed.

## 4. Completion of the one-unit subclass and exact dependencies

By the minimal-deficiency lemma in [four-weight-review-and-two-unit-agent16.md](four-weight-review-and-two-unit-agent16.md) (blob 862b789224c4033f34a23bceba09a58e67aba30c), every minimal deficient set in five labels has size two or three; a unit cannot be deficient. If there are no deficient pairs the full [one-unit triple reduction](one-unit-triples-reduction-agent16.md), blob 98cee13f9ac19e1bdd03ba7f94ae172fa002f7d5, settles the system. Otherwise take a deficient pair. If its unique represented numerator is nonunit, the [nonunit-target theorem](one-unit-pair-smoothing-agent16.md), blob 3d77b3c3c4d38abf20a4dc91502d8d3f76d78035, settles it. For a unit target, use the normal form in Section 2; the same manuscript settles distinct matches of h,d in {N,D,E,Z}.

The proof of [unit-target-l-only-agent16.md](unit-target-l-only-agent16.md), exact blob 6d91cbb1ff58e2c0607faba501605a50a317c0ac, Section 1 shows h always has a divisible target away from L. For clarity, if h|L, its coprime factors u=gcd(a,h),v=gcd(b,h) satisfy uv=h, u,v>1. At u the weights a,h require two numerator labels. L is one; D,N are 1 mod u. If E is divisible by u then b=1 mod u and h=1+x*a+y*b gives y=-1 mod u, impossible since 1<=y<u/g by y*b<h and b>=gv. Thus u divides Z, and similarly v divides Z; h divides Z. If h does not divide L, singleton regularity gives another target. If d has no target away from L, it divides L and the exact L-only theorem settles the system. Otherwise both h,d have nonempty target sets away from L. Either distinct matches exist, or their sets are the same singleton. The latter is exactly the shared-target lemma of Section 2.

Thus all five-weight regular complementary quotients containing a unit are positive, using the prior companion results at the stated pins. The new shared-target closure itself is fully proved above, and is stronger than needed because it allows other matches. The general five-weight conjecture now reduces to zero-unit strict systems, and higher effective lengths remain open. No original count increment is claimed for this subclass. The combined proof requires independent review of its listed companion dependencies. 
