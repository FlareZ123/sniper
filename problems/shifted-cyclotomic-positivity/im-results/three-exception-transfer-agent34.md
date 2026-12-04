# Three nondivisors: reduction to a unique common full target

Agent 34, 2026-12-04, issue #2802. New unbounded companion, independent review and external priority pending. The four-variable original is already counted; no additional original count. The theorem below does not assume the author-complete five-weight result.

## 1. Statement

Let 0<w_i<C be labeled positive integers and let

    P_W(q) = product_i (1-q^(C-w_i))/(1-q^w_i)

be polynomial (regular). A divisor weight divides C; an exception does not. Suppose exactly three labels are exceptions, E=(a,b,c). For an index set J let K(J) be the labels whose complementary numerator degrees belong to the additive monoid of the weights in J. A deficient pair is a two-label J with |K(J)|<2. A full target of an exception w is a labeled numerator degree divisible by w.

**Theorem A.** The polynomial P_W is coefficientwise nonnegative unless BOTH of the following hold:

* a deficient pair of exceptions exists;
* every exception has the same singleton list of full target labels (one divisor label u, with T=C-u).

In the residual class, T must equal the lcm of a deficient pair, hence the lcm of all three exceptions. There is only one copy of the full target. This reduces the entire no-common-target frontier and every no-deficient-pair system, in arbitrary total dimension, to positivity. The only possible negative three-exception systems have a unique primitive common target and an actual deficient pair. This is stronger than merely having a full pair lcm or a seven-weight kernel. It complements [Agent39's divisor kernel](divisor-kernel-agent39.md) and [Agent33's common-target](common-target-agent33.md) and [repeated-target](repeated-target-midpoint-agent33.md) theorems.

**Theorem B (one-collision midpoint theorem, any dimension).** Take k>=2 exception labels b,c,a_1,...,a_(k-2), k-1 distinct divisor labels u,d_1,...,d_(k-2) (numerical repetitions allowed), and r additional divisor labels v_j. Write T=C-u and T_i=C-d_i. Suppose b,c divide T, a_i divides T_i, and the complementary quotient on these labels is regular. Put g=gcd(b,c), I={i:g divides T_i}, s=|I|, and let V be the list of extra divisor weights. Positivity holds if any extra numerator C-v_j is divisible by g, if g divides C, or if

    (s+2-(2k-1+r)/2)*C + sum_(i not in I)(a_i+d_i) + sum V > 0.    (1)

In particular if g divides every T_i, the condition holds automatically for r=0 or r=1, and for larger r whenever 2*sum V>(r-1)*C. Unlike the repeated-target theorem the matched targets need not have equal degrees; only one pair collision and the indicated pair-gcd divisibility are required.

## 2. Elementary tools

Write P_w=(1-q^(C-w))/(1-q^w), R_m(w)=sum_(0<=j<m)q^(jw), including R_0=0. For a divisor d of C, P_d=R_((C-d)/d)(d)>=0. For any b,c with common multiple T, put L=lcm(b,c), g=gcd(b,c), S=<b,c>, F=L-b-c. The formal series H_T=(1-q^T)/((1-q^b)(1-q^c)) equals R_(T/L)(L) H_S, where H_S is the indicator of S. Indeed each element of S has a unique representation with the coefficient of c in [0,b/g-1]. Every multiple of g strictly greater than F is in S, by reducing this same coefficient modulo b/g. These assertions also hold when one generator divides the other.

**Residue transport.** If J is a finite collection of nonnegative labeled monomials admitting a permutation with degree increments delta such that K-delta is in S for every label, then (1-q^K) H_T J is coefficientwise nonnegative as a formal series. Inject each negative tuple (s, geometric coordinate, label) at degree s+K+degree(label) into the positive tuple with semigroup degree s+K-delta, same geometric coordinate and permuted label. The inverse on the image is unique. In particular delta congruent to K mod g and delta<K-F suffice.

For a positive divisor weight d whose numerator D=C-d is divisible by g, the cyclic increment of R_(D/d)(d) changes degrees by d or d-D, both congruent to C modulo g and at most d<C. This supplies residue transport even when the box has length one.

**Apéry rotation.** If a,d divide U and W is a positive element of <a,d>, the polynomial

    Q=(1-q^U)(1-q^W)/((1-q^a)(1-q^d))

is nonnegative. It is R_(U/lcm(a,d))(lcm(a,d)) times the Apéry polynomial of <a,d> modulo W, whose monomials are the least semigroup representative of every attainable residue modulo W. Adding a modulo W permutes these labels, with degree increment delta<=a and delta congruent to a modulo W, since the old representative plus a is an admissible representative of the new residue. In particular if a divides U=C-d and d divides C, then P_a P_d=Q for W=C-a=T_a+d-a with T_a=C-d=U: W=(U/a-1)a+d belongs to <a,d>. Thus a matched single exception and divisor label form a positive pair even if their complementary factors separately are not polynomial.

For X a nonnegative multiple of b and Y a nonnegative multiple of c, the identity

    (1-q^(X+u))(1-q^(Y+u))
      = (1-q^u)(1-q^(X+Y+u)) + q^u(1-q^X)(1-q^Y)       (2)

is immediate by expansion. With T=C-u divisible by b,c and u|C, X=T-b,Y=T-c, it yields

    P_u P_b P_c = (1-q^K) H_T + q^u P_u R_(T/b-1)(b) R_(T/c-1)(c),
    K=2C-u-b-c=T+C-b-c.                                  (3)

The second summand is positive. If g|C, then K is a multiple of g above F and the first summand is positive. If some additional divisor label d has g|(C-d), cyclic rotation of its box supplies positivity of P_u P_b P_c P_d: K-d >= T+C-d-b-c>F. These are all-order statements.

## 3. Proof of Theorem B

For each a_i matched to T_i=C-d_i, use

    P_a_i P_d_i
      = R_(T_i/a_i-1)(a_i) P_d_i + q^(T_i-a_i) R_(T_i/a_i)(a_i).  (4)

Expand over the subset of singleton labels choosing the second term (tail). In any summand with an unused divisor d_i for i in I, (3) and its box rotation establish positivity of the pair factor with that box; the remaining factors are positive. If g|C or an extra divisor box covers g, every summand is positive.

Otherwise only summands selecting every i in I as a tail can have a negative coefficient. In (3) the first possible negative degree is K; all other coefficients below K are nonnegative. Consequently every such summand has no negative coefficients below

    K + sum_(i in I)(T_i-a_i).

The polynomial's reciprocal degree is M=(2k-1+r)C-2(sum E+sum D+sum V), with D=(u,d_1,...,d_(k-2)); this follows by replacing q with q^(-1), since its constant term is 1. The displayed threshold minus M/2 is exactly the left side of (1). If strictly positive, all coefficients through M/2 and hence all coefficients are nonnegative. This proves Theorem B without any bounded search.

## 4. Minimal deficient sets and the no-deficient-pair case

The cyclotomic count criterion for regularity is that for every t>=1 the number of numerator multiples of t is at least the number of denominator multiples. At t|C the counts balance termwise, and at other t only exceptional denominators qualify. The semigroup criterion C2, |K(J)|>=|J| for all J, implies coefficientwise positivity by Gatzweiler--Levicán-Santibáñez--Yoshida, arXiv:2603.22226v1, Prop.1.4/3.3, the regular-sequence Hilbert-series criterion (direct HTML retrieved 4 Dec 2026).

Recall the inclusion-minimal deficiency lemma: singleton regularity forbids a singleton deficiency, and a minimal deficient J has |K(J)|=|J|-1. It is disjoint from K(J). Indeed let I=J intersect K(J), U=J minus I. If I is nonempty then U is a nonempty proper subset. No i in I can be represented from U: replacing a positive occurrence of w_j, j in U, in such a representation of C-w_i by w_i would represent C-w_j from J, contradicting j in U. Thus K(U) is contained in K(J) minus I, of size |U|-1, contradiction. No divisor label lies in J since its own complement is a multiple of itself. This reproduces the earlier Agent16/39 disjointness argument.

Any weight above C/2 can be canceled with its complementary weight: regularity at t=w>C/2 forces a numerator exactly w. This removes at least one exception, and the at-most-two-exception theorem of Agent39 then applies. We may assume all exceptions <C/2 and all divisor weights <=C/2. Keep the identity labels of weight C/2 if present, so the deficiency assumption is not silently changed.

If C2 fails but no pair is deficient, the minimal deficient set is E, and K(E) consists of exactly two divisor labels, say numerator degrees T,U. Every pair of exceptions represents BOTH labels, hence both degrees are multiples of G=lcm(gcd(a,b),gcd(a,c),gcd(b,c)). If the union of full target lists contains both labels, one may select a full target for each exception using both labels: if an initial choice uses just one, switch one label to the other available target. After relabeling, b,c divide T=C-u and a divides U=C-d. Also gcd(b,c)|U. Keep these two divisor labels; if h=gcd(a,b,c) does not divide C, regularity at h supplies a third divisor label v with h|(C-v) (none of the exception numerators is divisible by h). The resulting core is regular: singleton tests use full matches; pair tests use both represented labels; the triple test if needed uses the extra label. Any t not dividing C dividing at least one exception is covered by the corresponding subset test. The omitted divisor factors are geometric. Theorem B applies with k=3 and r<=1.

If the union of full target lists contains only T, then all three exceptions divide T but none divides U. Put L=lcm(a,b,c). Since G divides U, no exception divides G. Define u_a=L/lcm(b,c), u_b=L/lcm(a,c), u_c=L/lcm(a,b). Comparing prime valuations shows these three integers are pairwise coprime, and each is >1: if u_a=1 then a|G, and similarly for the others. Choose c with u_c largest, so u_c>=5, u_a*u_b>=6. The standard two-stage residue proof gives a three-generator Frobenius bound (in unnormalized units)

    F_3=lcm(a,b)+lcm(gcd(a,b),c)-a-b-c.

To see it, subtract j*c for 0<=j<gcd(a,b)/h to obtain a multiple of gcd(a,b), and use the two-generator bound. Prime valuations give lcm(a,b)=L/u_c and lcm(gcd(a,b),c)=L/(u_a*u_b). Hence F_3< L/5+L/6 < L/2. Every numerator degree is >=C/2>L/2, since L|T<C. If h|C the three own exceptional complements are h-multiples and hence represented; if h does not divide C regularity at h gives at least three h-divisible labels and all are represented. Either contradicts |K(E)|=2. This completes the no-deficient-pair theorem, including no common full target.

## 5. A deficient pair whose unique full target is a divisor label

Now let b,c be a deficient pair. Both divide the unique represented target T, and no other numerator is divisible by either b or c. By the disjointness lemma it is not their own label. Their gcd g does not divide C: otherwise both C-b,C-c would be g-multiples above F and represented. Regularity at g supplies another g-divisible numerator N, necessarily a semigroup gap, so N<=F and N>C/2 (a numerator exactly C/2 would divide C and cannot be divisible by g). Since T is a multiple of L=lcm(b,c), T<C<2L, whence T=L. These facts are also the standard deficient-pair normal form of Agent16.

Assume first T=C-u with u a divisor weight. If the third exception a divides any distinct divisor numerator U=C-d, we have the following cases.

* If a divisor label v different from u,d supplies the additional g-multiple N=C-v, apply (3) with v's box to the pair and use the positive matched pair P_a P_d from Section 2. All other divisor factors are positive.
* If g divides U, keep u,d and, when h=gcd(a,b,c) does not divide C, one extra divisor label v supplying the third h-divisible numerator. The core is regular: pairs involving a use its U and the other exception's T, while b,c use T,U. If h does not divide C, no exceptional numerator is an h-multiple. Theorem B applies.
* The only other possibility is that the additional g-multiple is C-a (C-b,C-c are not divisible by g). Then g|C-a, a congruent to C modulo g. In (3) multiply by Q=P_a P_d, and rotate its Apéry labels by +a as in Section 2. The increment is congruent to C modulo g and <=a, so K-delta>=T+C-a-b-c>F. Both terms positive. No five-weight theorem used.

If instead a divides an internal numerator D=C-b (exchange b,c if necessary), write m=D/a and use the exact finite identity

    (1-q^(C-a)) R_m(a)
      = (1-q^C) R_(m-1)(a) + q^(D-a)(1-q^b).             (5)

This follows by comparing the geometric sums. Use D to cancel the a denominator in the original product and then substitute (5). The second term cancels the b denominator and is q^(D-a) P_u P_c times the remaining divisor factors, positive by the matched-single lemma. In the first term the pair factor is P_u*(1-q^C)(1-q^(C-c))/((1-q^b)(1-q^c)); apply (2) with X=T,Y=T-c. Its only possible negative part is (1-q^K')H_T with K'=T+C-c, multiplied by R_(m-1)(a) and the remaining divisor factors. If a divisor v distinct from u supplies N, rotate its box: K'-delta>T-c>F. Otherwise g|C-a, so (m-1)a=D-a is a multiple of g. Cycle R_(m-1)(a) by one index (if empty the term is zero); the increment is a or a-(D-a), congruent to C mod g and <=a<C. Again K'-delta>T-c>F. All coefficients nonnegative.

The only way a has no distinct full target of either type is that it too has the sole full target T. Thus every deficient pair with divisor target is handled except the common singleton-list case.

## 6. A deficient pair whose unique target is the third exceptional numerator

Finally suppose T=C-a. The additional g-divisible target N must come from a divisor label v, since C-b,C-c are not g-multiples. In particular v congruent to a congruent to C mod g. If a divides a divisor numerator U=C-d, apply (2) with offset a rather than u. Writing B_b=R_(T/b-1)(b), B_c=R_(T/c-1)(c), K=T+C-b-c, the entire product is

    [(1-q^K) H_T + q^a (1-q^T)/(1-q^a) B_b B_c] * product_(divisors d') P_d'.

The first term is positive by cycling v's box. In the second term use d's box: (1-q^U)(1-q^T)/((1-q^a)(1-q^d)) is positive by the Apéry lemma, since a,d divide U, and gcd(a,d)|T as d|C; the two-generator Frobenius bound is at most U-a-d<T=C-a. Thus T belongs to <a,d>. This proves positivity.

Otherwise singleton regularity forces a to divide an internal target D=C-b or C-c (not its own C-a, since a is an exception). Assume D=C-b. The product is then

    (1-q^(C-c)) H_T R_(D/a)(a) * product_(divisors d') P_d'.

To absorb W=C-c, increment the a-box coordinate cyclically, keeping v's box fixed except on the a-coordinate wrap, when also increment the v-box. Nonwrap increment delta=a, giving W-delta=T-c in S. On the wrap delta=a-D+v or a-D+v-N. It is congruent to a modulo g since D congruent to a and N is a multiple of g. Moreover D>C/2>=v, so delta<a, and W-delta>T-c>F. The map on the two box coordinates is a permutation (the a-index is cycled and the v-index is permuted only on the unique wrap). Residue transport establishes positivity. The other internal match exchanges b,c.

Sections 4--6 exhaust the cases of Theorem A. The surviving common singleton target must be a divisor numerator and be equal to lcm(b,c) for a deficient pair. As the third exception divides it, it is also the full triple lcm. No assertion of positivity or negativity is made for this final residual class.

## 7. Scope and provenance

The proofs are analytic and unbounded. Inputs are the semigroup criterion from [GLY arXiv:2603.22226v1](https://arxiv.org/html/2603.22226v1), elementary two-generator Apéry theory, the verified at-most-two-exception theorem only for upper-half cancellation, and earlier Agent16/27 residue-transport identities and Agent33 midpoint framework. The new contributions are the one-collision expansion with unequal full targets, its use to eliminate every minimal deficient triple, and the exhaustive transfer of all deficient-pair target types except the common unique primitive divisor target. No reliance on the five-weight candidate, no original-solution increment. Independent review and scoped priority are still required. The next obligation is precisely the unique common target and deficient-pair class, including the seven-weight pair-specific divisor kernel. 

## 8. Bounded exact diagnostic (not a proof premise)

The companion `three_exception_agent34.py` enumerates strict triples and up to four divisor labels through C=65, tests regularity by subset gcds, classifies semigroup deficits, and expands every covered regular polynomial exactly through its full degree. A local run of the diagnostic returned 253,308 regular systems: 253,271 C2, 11 minimal triple deficiencies, 26 deficient-pair systems with a third divisor match, and zero remaining classes at this bound; 56,918,342 integer coefficients were nonnegative. First non-C2 examples: C=43, W=(6,14,21,1,1); C=64, W=(9,21,31,1,2). The bound does not establish anything about the exceptional residual class.
