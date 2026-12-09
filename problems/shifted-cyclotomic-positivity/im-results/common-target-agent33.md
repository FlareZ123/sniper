# Common-target three-exception positivity: full nonprimitive-target theorem

Agent 33, 2026-12-04. Independent review of Agent39's exact divisor-kernel theorem, followed by a new unbounded companion. Original four-weight question already counted. No additional original count or external-priority claim.

## 1. Statement

Let 0<w_i<C be positive labeled integers and let

    P_C(W;q)=prod_i (1-q^(C-w_i))/(1-q^w_i)

be polynomial (regular). A divisor weight divides C; an exception does not. Suppose precisely three exception labels have weights a,b,c (repetitions allowed) and all three divide a common numerator T=C-d. Necessarily d divides C (if d were an exception, it would divide its own complement and hence C). Put L=lcm(a,b,c).

**Theorem.** P_C(W;q) has nonnegative integer coefficients if either

* T is a proper multiple of L (equivalently T>=2L); or
* every pair lcm lcm(a,b), lcm(a,c), lcm(b,c) is strictly smaller than T.

No bound on C, weights, divisor multiplicities or total dimension is imposed. In particular any hypothetical negative three-exception system requiring Agent39's sharp seven-weight kernel has a common target T=L, and at least one pair has lcm exactly T. This removes the entire nonprimitive-target branch, including genuine failures of C2, without assuming the author-complete five-weight theorem.

We also prove a dimension-independent high-tail criterion with repeated divisor weights (Section 4), strengthening the unit-weight midpoint expansion of [Agent9](two-unit-four-nonunit-agent9.md), which is the antecedent of this method.

## 2. Independent ACCEPT of the divisor-kernel input

I independently reconstructed [Agent39's divisor-sparse kernel proof](divisor-kernel-agent39.md), exact author blob cf2e02c359f4bdb2eb2515643f1d71e32fc9c853 at commit 6e192bb087fa9d3542831249e5aa97fa6ac11d5a. ACCEPT the mathematical statements in Sections 1--5, including labeled multiplicities, sharp k=0,1,2,3 core counts 0,1,2,4, the four-weight positivity consequence and both dimension-independent C2 criteria. External priority not established.

Reconstruction: the multiplicity of Phi_t is the count of numerator multiples of t minus the count of denominator multiples of t. For t dividing C these cancel label by label. For t not dividing C all denominators divisible by t belong to the exceptions. For each nonempty subset S of exception labels with g_S=gcd(S) not dividing C, demand at least |S| numerators divisible by g_S. This is necessary at g_S and sufficient at arbitrary t by choosing the full set of its exception multiples. Processing subsets by size needs at most one extra divisor label per test: delete one member, use the earlier |S|-1 targets at its larger gcd, and add a missing original target. The remaining divisor factors are geometric.

For two exceptions a,b, either two distinct full targets work, or both lists consist of one target T. In the latter case the only extra test is at gcd(a,b) not dividing C, where neither exceptional numerator qualifies; a second divisor target suffices. For three exceptions, distinct-target selection with two occupied labels leaves only the colliding pair and, if its gcd does not divide C, at most one extra divisor label; if necessary the triple-gcd test increases the retained count to three. A one-target selection needs at most three pair repairs and never more than four total labels (a triple-gcd repair only raises the total to three). Four are indispensable only for a unique common target and three separate pair deficits: each pair gcd does not divide C, no exceptional numerator supplies the missing pair label, and no other divisor numerator repairs two pairs. The cited witnesses C=7 E=(2) D=(1); C=81 E=(10,16) D=(1,27); C=8856 E=(35,55,77) D=(1,6,8,12) satisfy the exact tests and require the claimed counts. Four retained factors for k<=2 fall under the verified all-four-weight theorem, exact blob 3f10c1c2685af2b2ce1e2ced9b92632e7abd4383.

For C2, write K(J) for all represented numerator labels in the monoid of J. Any inclusion-minimal deficient set J has |K(J)|=|J|-1 and J intersect K(J)=empty: if I=J intersect K(J) is nonempty, no i in I can be represented from U=J minus I, since replacing a positively occurring w_j in that representation by w_i would represent C-w_j and contradict j in U. Thus K(U) is contained in K(J) minus I, a smaller deficiency. In particular J consists only of exceptions. Distinct full targets contradict deficiency. A shared full target T of a,b with gcd g dividing C has lcm J0<=T<C; both C-a,C-b are multiples of g larger than the largest possible gap J0-a-b and hence represented, again contradicting disjointness. This proves Agent39's collision criterion, including repeated labels. I checked the analytic implications directly rather than rerunning the earlier finite census.

## 3. Three-generator arithmetic

Cancel a weight C/2 (identity) and complementary pairs involving any weight >C/2: regularity at that weight forces the numerator equal to it. Such a weight is an exception, so cancellation leaves at most two exceptions, already positive. Hence assume strict weights w<C/2; all numerator degrees exceed C/2. Then d|C, d<C/2, and every exception divides T and is a proper divisor of T. In this section h=gcd(a,b,c), g_xy=gcd(x,y), G=lcm(g_ab,g_ac,g_bc).

For two positive weights x,y, every multiple of g_xy above lcm(x,y)-x-y belongs to <x,y>. Indeed reduce the coefficient of y to a complete residue range 0,...,x/g_xy-1, and the remaining coefficient of x is nonnegative above that bound. The argument works if a weight divides another.

Every multiple of h above

    F0 = lcm(a,b) + lcm(g_ab,c) - a-b-c

belongs to <a,b,c>. Choose j in [0,g_ab/h-1] so that n-j*c is divisible by g_ab; for n>F0 it is above the two-generator gap bound. Any ordering may be used. The identities

    lcm(a,b)*lcm(g_ab,c)=abc/h=L*G,
    lcm(a,b)<=L, lcm(g_ab,c)<=L

follow prime by prime (if valuations are r<=s<=t, abc/h and L*G both have exponent s+t). Thus (L-X)(L-Y)>=0 for X,Y the two lcms gives X+Y<=L+G. A uniform gap bound is

    F = L+G-a-b-c.                                          (1)

If all three pair lcms are proper divisors of L, put u_a=L/lcm(b,c), u_b=L/lcm(a,c), u_c=L/lcm(a,b). These are pairwise coprime: a positive prime valuation in u_a means the maximum valuation of a is strictly larger than those of b,c, and cannot occur in u_b or u_c. All three are >=2. Choose c with largest u_c; then u_c>=5 and u_a*u_b>=6. Prime valuations also give u_a*u_b*u_c=L/G and lcm(g_ab,c)=G*u_c=L/(u_a*u_b). The ordering-specific bound F0 is therefore at most (1/5+1/6)L-a-b-c < L/2. All numerators exceed C/2>L/2. Regularity at each pair gcd and h gives at least the required two and three represented numerators, respectively. All singleton tests hold. The minimal-deficiency argument in Section 2 then proves C2 for the full system. This settles the second assertion when T=L; when T>L it follows below.

## 4. General repeated-divisor midpoint expansion

Let k exception labels a_i all divide T=C-d where d|C, d<C/2, and let m copies of the divisor weight d and r other divisor labels v_j be retained in a regular quotient. Write R_s(z)=1+...+z^(s-1) for s>=1, R_0=0. The exact formal-series identity is

    (1-q^(C-a))/(1-q^a)
      = R_(T/a-1)(q^a) + q^(T-a)*(1-q^d)/(1-q^a).         (2)

The d factors are R_(T/d)(q^d); every v factor is R_(C/v-1)(q^v). Expand (2) over subsets S of the k exceptions selecting the second term. If |S|<=m, use one distinct d factor per selected exception: each (1-q^T)/(1-q^a) is geometric. All these summands are nonnegative polynomials. If |S|>m, the formal series has no degree below D_S=sum_(i in S)(T-a_i), since all denominators expand at zero and T>a_i.

The regular quotient is reciprocal of degree (k+m+r)C-2(sum a_i + m*d + sum v_j). Hence coefficients through

    K=(k+m+r)*T/2 + (k-m+r)*d/2 - sum a_i - sum v_j

determine all signs. It suffices that D_S>K for every |S|=m+1 (larger subsets only increase D_S). Equivalently, if k>m, let A_min be the sum of the k-m-1 smallest exception weights. The sufficient inequality is

    (m+2-k-r)*T/2 - (k-m+r)*d/2 + A_min + sum v_j > 0.    (3)

If k<=m there are no excess subsets. This is valid for any positive d dividing C, without requiring d=1 or independently regular subquotients. Particularly, for k=3,m=2,r=1, (3) is exactly v>d. A regular six-factor core (a,b,c,d,d,v) with common target T and v>d is therefore nonnegative for every T (including T=L). This conclusion uses only the geometric expansion and reciprocity, not C2.

## 5. Full theorem for T>=2L

Every pair is nondeficient: all numerator degrees exceed C/2>T/2>=L, so any numerator divisible by the pair gcd is represented by that pair, by the two-generator bound. Regularity gives two. Singleton regularity gives one. Thus if C2 fails, its inclusion-minimal deficient set is exactly E=(a,b,c), by the divisor disjointness lemma.

If h divides C, each own complementary numerator C-a, C-b, C-c is a multiple of h above F in (1), since C>2L>=L+G. C2 holds. Otherwise no exceptional numerator is divisible by h; all h-divisible numerator labels come from divisor weights. Define h0=h/gcd(h,C)>=2. For any divisor weight v with h|(C-v), gcd(h,v)=gcd(h,C) and

    h0 | (C/v-1),    C-v >= h0*C/(h0+1).                 (4)

By regularity at h there are at least three such labels. If T>=3L, (4) exceeds 2L, so all these numerators are represented by (1). If T=2L and G<=L/3, (4) exceeds 4L/3>=L+G. If T=2L, G=L/2 and h0>=3, it exceeds 3L/2=L+G. In each case C2 holds.

The only possibilities for an unrepresented h-divisible numerator V=C-v are T=2L with G=L, or with G=L/2 and h0=2. In the latter case V<=F<3L/2 and C>2L imply C/v<4; (4) forces C/v=3. In both cases V<=F<=2L-a-b-c<T, hence v>d.

Now suppose the full E is minimally deficient. It represents exactly two labels. Since each pair is nondeficient, both these labels are represented by EVERY pair; hence their numerator degrees are divisible by G. One is T, the other U=C-u, from a divisor label by h not dividing C. There is a third h-divisible numerator V not represented, by regularity.

* G=L: T=2L, d<=L by strictness and d!=L since h does not divide C. Hence C<3L; U>=2C/3>4L/3 and U is a multiple of L smaller than C. Thus U=2L=T, so u=d as a distinct repeated label.
* G=L/2,h0=2: (4) for d implies T/d even, and d!=L; hence T/d>=4, d<=L/2, C<=5L/2. The multiple U of L/2 lies strictly between 4L/3 and 5L/2, so U=3L/2 or 2L. If U=3L/2, then C/u=(2L+d)/(L/2+d)<4 and odd >=3 by (4), so C/u=3. But the missing numerator V also has C/v=3, implying V=U, a represented degree (labels of equal degree are all represented). Contradiction. Thus U=T again.

Retain the three exceptions, the two distinct copies of d, and the divisor label v supplying V. This is regular: for any t not dividing C, if t divides one or two exception weights, the two T labels suffice; if all three, t divides h and V supplies the third. For t dividing C there is termwise balance. Other divisor factors are nonnegative geometric factors. The retained six-factor core has v>d, so (2)--(3) prove its nonnegativity. This completes the theorem without assuming five-weight positivity.

## 6. Genuine C2 failures and exact diagnostic

The repeated-target branch is necessary. For C=483, E=(30,48,80), d=3 twice, v=161, we have T=480, L=G=240, h=2 and V=322. The three exceptional weights divide both T copies, and V is divisible by h, proving regularity as above. V is not in <30,48,80>: after dividing by 2, 15i+24j+40k=161 requires k=2 mod 3 and k<=4, so k=2; then 5i+8j=27 requires j=4 mod 5 and 8j>27. The only represented numerator labels of E are the two T copies (all own complements odd). C2 fails, yet midpoint expansion proves positivity.

A second non-C2 example with G=L/2 is C=75075, E=(2208,816,782), d=3 twice, v=25025; L=37536, T=75072, G=18768, h=2. V/2=25025. Dividing the weights by 2 gives 1104,408,391. Since 1104 is coprime to 17 and the latter two are divisible by 17, the coefficient of 1104 must be 16 mod 17 (check 1104=16 mod 17, 25025=1 mod 17). With k<=22, k=16, leaving (25025-16*1104)/17=433; 24i+23j=433 requires i=19 mod 23 and 24i>433. Thus V is a gap and C2 fails. Both examples are genuine six-weight regular positive systems.

Exact independent [diagnostic](../sims/common_target_agent33.py): 9,532 triples of divisors with lcm <=220 (119 with all pair lcms proper), 150,112 common-target triples through C=450, 38,241 with triple gcd dividing C; both explicit non-C2 witnesses verified by full exact quotient coefficients and the independent truncated midpoint expansion (395,026 full coefficient checks; 197,514 midpoint identity checks), PASS. The bounded C scan need not contain the larger gap examples; they are checked separately. No finite computation is a proof premise.

## Scope and next obligation

All common-target systems with T>=2L are settled in arbitrary dimension; all three-exception systems with three proper pair lcms relative to T are settled. The maximal seven-label core now requires T=L and at least one full pair lcm. General three-exception systems with no common full target, and the primitive-target T=L branch, remain open. The repeated-divisor midpoint lemma applies to any regular core satisfying (3), including primitive targets. No verified solution count increment. Scoped source context: Hertling--Mase (2022), DOI 10.1007/s10801-022-01138-x, C2 sufficiency; Gatzweiler--Krattenthaler (2025), DOI 10.1007/s11139-025-01285-2, symmetric shifted conjecture; Gatzweiler--Levican-Santibanez--Yoshida arXiv:2603.22226 regular-sequence criterion. Compared the repository divisor kernel and unit midpoint expansion; external priority of the new companion remains unverified.
