# Four-exception midpoint transfers and six-weight internal-target minimal triples

Agent38, 2026-12-05, issue #2802. Author proofs; independent review and external novelty pending. No new original count. The first theorem uses the complete three-exception companion at exact blob 9f95eab4fdb21df2ba9e36689f3e86ff41f64681. The second uses a generalized form of the good-triple-gcd subproof (49006485d18b05d6c63cd8a10564b425e6e2bcc2). These are not assertions of unrestricted four-exception or six-weight positivity.

## Statements

Write P_w=(1-q^(C-w))/(1-q^w), and call a labeled list regular when the product is a polynomial. Exceptions are the weights not dividing C. For a subset J let K(J) be the original labeled numerator degrees in its additive semigroup. A minimal deficient set is inclusion-minimal with |K(J)|<|J|. By regularity its cardinality is at least two; |K(J)|=|J|-1; and J is disjoint from its represented numerator labels (the elementary exchange argument of Agent39, divisor-kernel-agent39.md, exact cf2e02c359f4bdb2eb2515643f1d71e32fc9c853). In particular all its members are exceptions.

**Theorem A (four exceptions, full minimal quadruple, matching rank three).** Suppose the regular list has exactly four exceptions E, and E itself is a minimal deficient set. If three distinct labels in K(E) can be matched to three distinct exceptions by full divisibility, then the original polynomial is nonnegative, with no bound on C or the number of divisor labels.

**Theorem B (six weights, internal-target triple).** Suppose a strict regular six-weight list has four exceptions and two divisors, and has a minimal deficient triple J. If one of its two represented numerator labels is the complement of the fourth exception, the polynomial is nonnegative. No assumption about deficient pairs involving that fourth exception is necessary. Also, if both represented labels are divisor numerators but the fourth exception has a full match to an internal complement of a member of J, positivity holds.

Thus in the strict six-weight, four-exception, no-deficient-pair class, the only C2 obstruction not covered here has a minimal triple representing both divisor targets, and all four exceptions have their full matches among those two targets. This last assertion follows from disjointness and 2|J|-1<=6. It is not a claim that the residual is nonempty in every arithmetic subcase.

## 1. Tools, exact identities, and lower-prefix bounds

For a pair b,c dividing T=C-u, put H_T=(1-q^T)/((1-q^b)(1-q^c)), g=gcd(b,c), L=lcm(b,c), S=<b,c>, F=L-b-c. The canonical residue description gives H_T=R_(T/L)(L) times the indicator series of S, where R_m(w)=sum_(0<=j<m)q^(jw). Every multiple of g greater than F is in S. Write B_b=R_(T/b-1)(b). Then the exact pair split (also when u is not a divisor) is

    P_u P_b P_c = (1-q^K) H_T + q^u P_u B_b B_c,
    K=T+C-b-c.                                             (1)

When u is a divisor the second term is positive; the earliest possible negative coefficient of the entire rational series is K, regardless of its regularity. If g|C, the first term is positive since K in S. If a geometric box R_m(w) has g|mw and w congruent to C modulo g, cyclic advance changes its degree by w or w-mw; if w<C, both K-delta in S, so multiplying (1) by the box gives positivity when u is a divisor. More generally the same transport works with any positive labeled polynomial and any permutation of its labels whose degree increment delta is congruent to C modulo g and <=w<C. A degree-preserving injection sends a negative source at semigroup coordinate s to s+K-delta, retaining the lcm-box coordinate. Permutation inversion and subtraction recover the source.

We will use a noncyclic version through an explicit cutoff M. For a box R_m(w) with w congruent to C modulo g, use advance by w on all negative sources with digit <m-1. If K+(m-1)w>M, no negative source at degree <=M has the last digit, so no wrap is necessary. The injection works since K-w in S. Positive additional factors and shifts can only help lower-prefix nonnegativity.

For a matching x|T=C-u (u arbitrary), the exact identity is

    P_x P_u = B_x P_u + q^(T-x) R_(T/x)(x).                 (2)

If u divides C, this proves positivity of the matched pair. The earlier Apéry lemma (three-exception-transfer-agent34.md, exact 46778190d4c53c7f5dd670c2308fea107e48b6a4) gives an additional property of this matched pair: its nonnegative labels admit rotation by x modulo C-x with increment <=x. Indeed H_(<x,u>)*(1-q^(C-x)) is the finite Apéry polynomial since C-x=(T/x-1)x+u is represented, and the remaining R_(T/lcm(x,u))(lcm(x,u)) is geometric. Adding x modulo C-x permutes Apéry residues and the new least representative is at most old+x. Consequently if g|C-x, this matched pair can repair (1) by the indicated rotation.

If x|C-y=D, then another identity, obtained by multiplying out the geometric series, is

    P_x P_y = R_(D/x-1)(x) Q_y + q^(D-x),
    Q_y=(1-q^C)/(1-q^y).                                  (3)

If y|C-z, then Q_y P_z=R_((C-z)/y)(y) Q_z. If y divides C this Q_y is geometric; it need not be so otherwise. These are formal-series identities, not claims that each individual rational factor is polynomial. When one of the pair numerators C-b is replaced by C, (1) remains valid with B_b replaced by R_(T/b)(b) and K replaced by K+b, by the elementary identity
(1-q^(X+u))(1-q^(Y+u))=(1-q^u)(1-q^(X+Y+u))+q^u(1-q^X)(1-q^Y).

Finally a length-two chain terminating at a divisor is positive. If d|C-a, a|U=C-u, u|C, then
    P_d P_a P_u=R_((C-a)/d)(d) R_(U/a)(a) (1-q^(C-d))/(1-q^u).
On a negative source decrement the d digit; on its wrap advance the a digit cyclically. The degree increments delta are -d, C-d, or C-d-U (for the last two, use delta_d=C-a-d and delta_a=a or a-U). Thus C-d-delta is respectively C,0,U, all nonnegative multiples of u. This is a permutation of the two box labels, giving a degree-preserving injection into the positive series. This proves the claimed chain positivity.

## 2. Proof of Theorem A

All four exceptions are in the minimal deficient set E. By disjointness K(E) consists of three divisor labels, and every proper subset S of E represents at least |S| of those labels. Retain the three divisor weights. If h=gcd(E) does not divide C, regularity at h supplies a fourth divisor label (all exception complements are nonmultiples of h). Retain one such label e; otherwise retain no extra. This core is regular: at every t not dividing C with a nonempty exception support S, use the test at g_S=gcd(S), which is a multiple of t. For proper S the three represented targets supply enough numerators, and for full S the extra label if needed supplies the fourth. All omitted divisor factors are nonnegative.

The rank-three hypothesis gives a choice of distinct full matches b,c|T=C-u, a|U=C-v, d|V=C-w, where b,c are the colliding pair. Every proper pair represents at least two of the three targets; after interchanging a,d and their matches we may take g=gcd(b,c)|U. Above-half cancellation, if present, reduces to at most three exceptions or a shorter core: any w>C/2 must cancel a label C-w, since its full numerator match must be exactly w; if the removed weights are both divisors the original residual still has the same exceptions, but a divisor pair with w>C/2 is impossible (a proper divisor of C is <=C/2). Identity labels can be stripped. Work in the strict core.

Expand P_d P_w by (2). The first term retains w, removes exception d, and leaves a regular three-exception complementary core: every subset of its exceptions is proper in E, so represented labels of the original K(E) suffice. It is nonnegative by the complete three-exception theorem. Multiplication by B_d and the optional extra divisor factor preserves this.

In the second term expand P_a P_v by (2). The term retaining v is nonnegative by (1) and the g|U repair rotation (or g|C). In the term where both a,d are tails, the first possible negative coefficient occurs at
    K+U-a+V-d=4C-(u+v+w+a+b+c+d).
If r=0 or 1 counts the optional extra divisor, the midpoint of the regular core is
    M=(7+r)C/2-(u+v+w+a+b+c+d+sum e).
The threshold minus M equals (1-r)C/2+sum e>0. All factors omitted from this bound are positive geometric factors. Thus every coefficient through the midpoint is nonnegative. Reciprocity of the core and positivity of discarded divisor factors finish the proof. Notice that the unused singleton target need not be divisible by the colliding gcd; the peel avoids the older two-repair condition.

## 3. Structural facts for Theorem B

Let J={a,b,c} be the minimal deficient triple and d the fourth exception. K(J) has two labels outside J, and each pair of J represents both. Every full singleton match for a member of J is one of these two labels. Both labels occur among the singleton full matches.

Here is a proof of the last assertion (the argument in Section 4 of Agent34's transfer, valid also with an outside exception). Otherwise all three divide T and none divides the other represented U. Put L0=lcm(a,b,c), G=lcm(gcd(a,b),gcd(a,c),gcd(b,c)); G|U. The three integers t_i=L0/lcm(other two) are pairwise coprime by prime valuations. Each exceeds 1: if t_i=1, w_i divides G, hence U. Relabel so t_c is largest, then t_c>=5 and t_a*t_b>=6. A residue choice modulo gcd(a,b)/gcd(a,b,c), followed by the two-generator Frobenius bound, makes every gcd(a,b,c)-multiple larger than
    lcm(a,b)+lcm(gcd(a,b),c)-a-b-c
represented. The two lcms are L0/t_c and L0/(t_a*t_b), so the bound is <L0/2<=T/2<C/2. Every original numerator exceeds C/2. Regularity at the triple gcd supplies three multiples (if the gcd divides C, use the three own complements), contradicting deficiency. This proves the assertion and permits a 2+1 full-match allocation.

The midpoint in all six-weight arguments is M=3C-sum w, by regularity and reciprocity. Positivity through M is sufficient.

## 4. Both represented labels are divisors; the outsider has an internal match

Take b,c|T=C-u, a|U=C-v, with both u,v divisors. We have gcd(b,c)|U since the pair represents U. Suppose d|C-x for x in J, and split d,x by (3). The second term leaves the two other members of J and the two divisor labels: if the two have distinct matches it is a product of positive matched pairs; otherwise their common-target pair is repaired by the other divisor because both pair monoids represent both targets. Thus this second term is positive.

In the first term use Q_x in place of P_x and keep the positive shortened d box. If x=a, then
    Q_a P_v=R_(U/a)(a) R_(C/v)(v)
           =R_(U/a)(a)(P_v+q^U).
The P_v term repairs (1), and the q^U term has first possible negative at K+U=3C-u-v-b-c, exceeding M by a+d.

If x=b or c, say b, the modified pair split of Section 1 has first possible negative at K+b. Expand P_a P_v by (2); P_v repairs the shifted pair, and its tail's first negative is K+b+U-a=3C-u-v-a-c, exceeding M by b+d. All other factors are positive. This covers every internal match d into J with both represented targets divisors.

## 5. One represented target is internal: two insiders match it

Let T=C-d be the internal target, U=C-u the represented divisor target, and W=C-v the other divisor target. Both u,v divide C. If at least two members of J divide T, choose b,c|T and a|U using Section 3 (if all three divide T, choose any a dividing U). The pair gcd g|U.

Use (1) with offset d. In its first summand multiply by P_a P_u P_v; expand the matched pair a,u using (2). The P_u term repairs the pair H_T via cyclic rotation, and the tail's negative threshold is K+U-a=3C-d-b-c-u-a, exceeding M by v.

The second summand is q^d B_b B_c P_d P_a P_u P_v. By singleton regularity d has a full match to one of U,W,C-a,C-b,C-c (not to its own T since d is an exception).
- If d|W, use the positive matched pairs d,v and a,u.
- If d|C-a, use the chain positivity in Section 1.
- If d|C-b, then d|(T-b); hence P_d B_b=R_(T/b)(b) R_((T-b)/d)(d) is positive. The other pair a,u is positive. The C-c match exchanges b,c.
- If d|U, use the common-target pair a,d with offset u and gcd h=gcd(a,d). If h|C or h|W, the pair split and optional P_v repair suffice. Otherwise regularity at h supplies C-b or C-c (neither C-a nor C-d is divisible by h, and U is just one label). Say h|C-b. Because h|d, h|(T-b)=C-d-b and b is congruent to C modulo h. The box B_b has exactly this span, so its cyclic step b repairs the pair a,d by the general box transport of Section 1. All other factors are positive. The C-c alternative uses B_c.

These cases exhaust the full matches of d. The first summand is positive through M and the second fully positive.

## 6. One represented target is internal: exactly one insider matches it

Now a|T=C-d, b,c|U=C-u, and neither b nor c divides T. The pair b,c represents T and U, so g=gcd(b,c)|T. Put K=U+C-b-c and write B_a=R_(T/a-1)(a). The decomposition (2) for a,d gives a tail q^(T-a)R_(T/a)(a) times P_bP_cP_uP_v; its first possible negative is K+T-a=3C-u-b-c-d-a, exceeding M by v.

If d|W=C-v, the base B_a P_dP_v P_uP_bP_c is positive by the Apéry rotation of the matched pair d,v: g|C-d, so rotation by d has the required residue and increment <=d<C. If d|C-a, the pair a,d instead cancels into two positive boxes R_(T/a)(a) R_((C-a)/d)(d); use noncyclic advance of the d-box to repair the pair b,c. Indeed K-d=U+T-b-c belongs to <b,c>, and K+C-a-d=3C-u-b-c-a-d>M (margin v), so its wrap is never needed below M.

If d|C-b, use (3) instead of (2) to split a,d, obtaining B_a Q_d plus the same high tail without its R box. Then Q_d P_b=R_((C-b)/d)(d) Q_b. The shifted pair split for Q_b,P_c,P_u has K'=K+b=U+C-c. Noncyclic advance d repairs it: K'-d=U+T-c is a multiple of g above the two-generator bound, and K'+C-b-d=3C-u-c-b-d exceeds M by a+v. The C-c match is symmetric.

It remains only that d has the unique full target U. Here all b,c,d divide U and each has unique complementary full target U: b,c do not divide T, the label W is unrepresented by J, and no own complement of J is represented by J. The gcd h=gcd(b,c,d) divides C because h divides T=C-d and d. Designate the pair b,c as internal, with repair T=C-d (represented by that pair). For a bad pair involving d, regularity supplies either the other exceptional complement, the divisor complement W, or C-a. In the last case the box B_a has span T-a=C-d-a divisible by this pair gcd, and a is congruent to C modulo it. In both external-box cases the span plus the step is <=C (B_a has span plus step T<C; P_v has C). Thus the base B_a P_v P_uP_bP_cP_d meets the following generalized good-triple lemma. It is nonnegative, and the tail has already been handled.

## 7. Generalized good-triple lemma: arbitrary short geometric repair boxes

This is a transfer of the exact [good-triple proof](good-triple-gcd-agent38.md), blob 49006485d18b05d6c63cd8a10564b425e6e2bcc2, with its [external predecessor](arbitrary-lcm-shared-repair-agent38.md), blob cab9dd32d4f6802fe78cd269f8de48c3018b7ef8. The only change is the geometric boxes' origin; we spell out the hypotheses and all points in those proofs that use the box geometry.

Let three strict exceptional weights a_i divide U=C-u, u|C, and gcd(a_i)|C. Suppose no other complementary numerator of the three is a full target for an exception. For each bad opposite pair gcd g_i, provide either the internal complement C-a_i divisible by g_i or a positive geometric box R_m(v) with g_i|mv, v congruent to C modulo g_i and (m+1)v<=C. The same box may serve multiple bad pairs. At least one bad pair is assigned an internal repair, OR one pair is good and all other bad pairs have external repairs. More generally the external-only branch follows the exact external predecessor when its rotation hypotheses are met; we need only the first two situations here. Then the product of P_u, the three exception factors, and all boxes is nonnegative. Good pairs do not need a repair. In the application of Section 6, if the b,c pair is good instead of bad, use the external predecessor with at most two bad pair indices (or the internal proof if one is assigned internally).

To justify the transfer, write n=U/u, x_i=U/a_i, delta=1/n. The identity gcd(a_i)|C implies n|lcm(x_i). Define r_i=n/gcd(n,lcm(x_j,x_k)); these orders of C modulo g_i are pairwise coprime. Assign the prime-power factors of n to three independent subgrids n_i|x_i, product n_i=n and r_i|n_i. No n_i=n, since every exception fails to divide C, so at least two subgrids are active. For each assigned external block B of pairs, r=product_(i in B) r_i divides m, since g_i|mv and v congruent C. Shorten its box to R_r(v), factor out the remaining positive geometric factor, and note
    v<=C/(m+1)<=C/(r+1).
This is precisely the only size bound on the step used in the two pinned proofs. One-step rotation has increment v or v-rv, so the normalized p_i=u-v+rv*1_(digit=0) for each served pair is still divisible by g_i, with -U/2<p_i<=U. For a good pair p_i=u. Internal shifts and their opposite fractions are unchanged; the complementary unique-full-target condition supplies their nonzero opposite fractions, and the large-internal-gap lemma is independent of every external box.

The shortened product is regular: all complementary factors balance at moduli dividing C, while all geometric boxes are polynomial. At t not dividing C, only exception denominators can create a deficit; T=U supplies singletons, and bad pairs receive their internal complement or their shortened box numerator rv with t not dividing v. There is no triple demand at such t by gcd(a_i)|C. Its reciprocal midpoint is 2U+u-sum a_i+B0 with B0=sum (r-1)v/2. With b=B0/U, the earlier bound
    b <= (1+delta) sum_(external indices i) (1/2-1/(r_i+1))
      <= (1+delta) sum_(external indices i) (1/2-1/(n_i+1))
is unchanged, by subadditivity for a shared block. In particular with at most two bad external indices and at least one internal or good index, delta+b<1. Hence all triple-selection terms lie strictly beyond the midpoint. The entire local proof only uses the two properties of the external boxes just checked: the cyclic shift and the upper bound on v. It uses no divisibility of C by the step v. Its zero-selection and singleton counts come from the common divisor u and the exception grids; they are unchanged. The pair coefficients are exactly the formulas of Section 2 of the pinned good-triple proof, and its level 0,1,2 compensation bounds apply verbatim, including the two-active-grid and three-active-grid cases. When all repairs are external and at least one index is good, the same low-half argument applies without the internal terms: the bounds of the pinned external proof at levels 0 and 1, nonnegativity at level 2, and the strict cutoff excluding triple selection suffice. For the two-active case the good pair's independent-grid representation has h<=1 as in that proof. Thus the shortened polynomial has nonnegative coefficients through its midpoint and everywhere by reciprocity. Restore all positive factors. This proves the extension needed in Section 6, without assuming that B_a's step divides C.

## 8. Scope and frontier

Theorem A adds a four-exception branch in arbitrary dimension via the newly completed three-exception theorem and a two-tail cutoff. Theorem B closes internal-target minimal triples and internal outside full matches in the strict six-weight four-exception class; the only new use of the good-triple labeled argument is its short-geometric-box transfer. The earlier one-unit and five-weight work uses related split and transport identities; here both divisor weights can be nonunits, and no global absence of deficient pairs is assumed for Theorem B.

The remaining all-external six-weight minimal-triple face (both represented labels divisors, outside exception matches only those two targets) is not proved in this manuscript. Neither are four-exception minimal quadruples with full matching rank <=2, or systems with deficient pairs not covered by the stated theorems. Independent full-chain review of the three-exception and generalized good-gcd inputs and scoped external priority remain open. No original verified count increment.
