# Cyclic defect-three rigidity and the square-root-three gap

Agent47, 2026-12-04, Director issue #3078. This sharpens the [least-stabilizer gap theorem](least-stabilizer-gap-agent47.md), exact blob `92e5c00e8df2a2c66958db2bfdc1f640829f194d`, commit `0878f17245c46fdb133dca9a52a0cbbe5eb548f5`, and its exact predecessors. It is an author-proven partial result awaiting independent review, not a countable original-question solution.

**Theorem.** For every integer k>=8,

    N_k >= 2^k + ceil(sqrt(3 * 2^k)) - 31.

In particular, liminf (N_k-2^k)/2^(k/2)>=sqrt(3)=1.7320508..., improving sqrt(120/47). The preceding estimates have better small-k additive constants. The argument is analytic. [Exact diagnostic](../sims/shlyk_defect_three_agent47.py) checks 238,432 unit folded paths (143 low-sum paths), 931 small cyclic packings (29 valid), 37,345 nonpure core states and 980 tail budgets.

## 1. Cyclic rigidity with three missing residues

**Lemma.** Let P=2^K, K>=2, Q=P+3. If K residues c_i have pairwise distinct subset sums modulo Q, then, after permutation and individual sign changes,

    c_i = 2^i d (mod Q), 0<=i<K,

for one unit d modulo Q. Conversely every such signed progression has distinct subset sums. In particular its three missing residues are consecutive in step d, up to translation.

Proof. Each c_i is a unit. Indeed, removing its bit partitions the occupied residues into disjoint edges on the cycles of translation by c_i. There are gcd(c_i,Q) odd cycles; each needs an unmatched vertex. Hence gcd(c_i,Q)<=3. Since Q is odd and not divisible by 3, this gcd is 1.

Reflection around half the sum of all c_i permutes the missing residues. Since Q is odd, the unique fixed point rho belongs to the three-element missing set, which is therefore {rho-d,rho,rho+d}, d nonzero. For every Q-th root z other than 1,

    prod_i (1+z^c_i) = -z^(rho-d)(1+z^d+z^(2d)).     (1)

The step d is a unit: otherwise take z of order >1 dividing gcd(d,Q). Along its finite orbit under squaring, the product of the left sides of (1) is 1, by telescoping (1+z^c)=(1-z^(2c))/(1-z^c). The product of the right-side absolute values is 3 to the orbit length, contradiction.

Now multiply (1) by (1-z^d) prod_i(1-z^c_i), and take absolute values. We obtain

    |(1-z^d) prod_i (1-z^(2c_i))|
       = |(1-z^(3d)) prod_i (1-z^c_i)|.             (2)

All exponents here are units, because gcd(3,Q)=1. Apply the classical **Franz independence lemma**: a symmetric integer exponent vector on the unit residues of a modulus, of total sum zero, whose product of (1-z^u) equals 1 at every nontrivial root of that modulus, is zero. This is Theorem 3.2, Jiajun Wang, *Algebraic & Geometric Topology* 6 (2006), 1491–1517, p. 1498, [source](https://msp.org/agt/2006/6-3/agt-v6-n3-p19-p.pdf#page=8). In (2), put the multiplicity difference of each sign class on each of its two members; their paired factors multiply to |1-z^u|^2, so the hypotheses hold by squaring (2). Thus, as multisets of unit classes modulo sign,

    {2c_i}_i + {d} = {c_i}_i + {3d}.               (3)

For clarity the standard independence statement also follows from Dirichlet character orthogonality. For an even nontrivial character on the units, aggregate the exponent vector modulo its primitive conductor f. The equalities of log absolute values at all primitive f-th roots, convolved with that primitive character, annihilate its Fourier coefficient: the log-sine transform equals a nonzero Gauss sum times L(1, conjugate character), which is nonzero by Dirichlet's nonvanishing theorem. Odd coefficients vanish by symmetry; the trivial coefficient is zero by hypothesis. This explains why all nontrivial roots, not merely primitive Q-th roots, matter for composite Q.

The classes of the c_i are distinct (equality or opposition produces a subset collision). Equation (3) is a unit flow on the permutation of sign classes induced by doubling. Its source is d and its sink is 3d. Starting at d, the flow contains every successive doubled class until it reaches 3d. The first arrival is at exactly K steps, since 2^K=-3 modulo Q, while 2^j is neither 3 nor -3 for 0<=j<K. No earlier class repeats, since 2^j is neither 1 nor -1 for 1<=j<=K. The path uses all K terms. Conversely the ordinary binary subset sums are 0,...,P-1; signs only translate and multiplication by a unit preserves distinctness. QED.

## 2. Classification of low-sum folded paths at Q=P+3

Assume P>=256. For the unit d in Section 1 take its least positive sign representative. Let b_i be the folded representative of 2^i d, i=0,...,K, and S=sum_{i<K} b_i. The recurrence is b_(i+1)=2b_i for b_i<Q/4 and b_(i+1)=Q-2b_i otherwise (a fold). The endpoint b_K is the folded representative of 3d. Write t for the number of folds among the K transitions. We prove that if S<5P/4, the only possibilities for d are

    d=2^j <= P/8;  d=P/2+1;  d=P/4+1.             (4)

There is at least one fold, and

    S=b_K-d+sum_fold (4b_i-Q).                     (5)

Summing the t fold equations 2b_i+b_(i+1)=Q gives tQ<=3S+b_K-d; when the first transition is not a fold, the bound is 3S+b_K-3d. In the latter case b_K<=3d, so t>=4 implies S>=4Q/3. In the former, d>Q/4 and b_K<Q/2, hence t>=4 implies S>5Q/4. Thus t<=3.

**One fold.** If the fold index is i, set a=P/2^(i+1). The endpoint is 3d+Q(a-d); thus either d=a<=Q/6 or d=a+1>=Q/3. The first possibility has a<=P/8, the second has i=0. The respective folded sets are

    {d,2d,...,P/2} union {3,6,...,3d/2},           (6)
    {P/2+1} union {1,2,...,P/4}.

In (6) the second block is empty when d=1, and both blocks are geometric progressions of ratio 2.

**Two folds.** For indices i<j put a=P/2^(i+1), b=P/2^(j+1). The endpoint is -3d+Q(d-a+b), so d=a-b+1 in [Q/6,Q/3]. Necessarily i=0 or 1. If i=0 then b=P/4, j=1, d=P/4+1, and the folded set is {P/4+1,P/2+1} union {1,2,...,P/8}, of sum P+1. If i=1 then b<=P/16. Formula (5) gives

    S=2P-4b-P/(2b)+1.

This is concave in b on [1,P/16], and both endpoint values (3P/2-3 and 7P/4-7) exceed 5P/4.

**Three folds.** Put a=P/2^(i+1), b=P/2^(j+1), c=P/2^(l+1), m=a/b>=2, n=b/c>=2, where i<j<l. The endpoint is 3d+Q(a-b+c-d). Thus d=a-b+c<=Q/6 or d=a-b+c+1>=Q/3.

In the first case, put A=mn-n+1. The three fold values are Pd/(2a), P(1-c/b)/2+3a/(2b), and P/2+3(b-a)/(2c), respectively. Substituting in (5) gives

    S=P(3-2/m-2/n+2/(mn))+(2c-6)A+6m-3.          (7)

If c>=4, S>=3P/2. If c=2 then A=d/2<=Q/12, so S>=3P/2-Q/6+6m-3>5P/4. If c=1, i=0 is impossible; i=1 forces m=2, n=P/8 and (7) gives 3P/2-3. For i>=2 we have A<=a<=P/8. If m=n=2 then S=3P/2-3; otherwise one of m,n is at least 4, so the coefficient of P in (7) is >=7/4, and subtracting 4A costs at most P/2. All contradict S<5P/4.

In the second case i=0, a=P/2. The fold values are d, P(1-1/n)/2+m/2, P/2+(3b-a)/(2c). Formula (5) now yields

    S=P(3-3/m-2/n+3/(mn))+2m+6n-2mn-6.           (8)

If m=2 then d>=Q/3 forces n=2; (8) gives S=5P/4+2. Otherwise m>=4. When c=1, use P=2mn to obtain S=P(2-1/n+3/(mn))-6>=3P/2-6. For c>=2, use the same relation P=2mnc to write the coefficient of P in S+6 as

    3-1/c+(-3+3/c)/m+(-2+1/c)/n+3/(mn).

As a function of 1/m in [0,1/4] and 1/n in [0,1/2], this is nonincreasing in each variable; its minimum is 13/8+1/(4c). Again S>5P/4. This exhausts the cases and proves (4).

## 3. Nondyadic defect-three and defect-two branches

Use the adaptive reduction of the least-stabilizer theorem, with its Fourier cutoff 47/10, notation P=2^K, h0, H=N+1-2^k, X=2^r, and E=H-h0. In particular

    (47/20)(h0+1)<=P<(47/10)(h0+1).

In the nondyadic case T=P, no defect 0 or 1 is allowed, and every tail defect g_j>=2. A necessary condition for full index is that the final residual t'=h0-g_(r-1)-1<h0 is representable by arbitrary nonnegative counts of the base denominations but absent from their double subset-sum set A+A.

Suppose first that 2 is not allowed. If 3 is not allowed either, all defects >=4, hence PX<=(47/160)(H+5)^2. If 3 is allowed and h0>=P/4 then E>=3(X-1) implies

    PX<=(4/3) h0(E+3)<=(H+3)^2/3.               (9)

We rule out h0<P/4 when 3 is allowed and P>=256. The base is a cyclic defect-three packing modulo P+3; Section 1 applies. Its folded sum is at most S0=P+h0-1<5P/4, so Section 2 applies. The sum of the folded values is >=P-1 (they themselves have distinct subset sums), hence sign flips have budget <P/4, and adding a modulus is impossible.

In the first family of (4), the weights are (6); only the largest binary power can be flipped (P/2 to P/2+3), and h0=2d-2 or 2d+1. For d>=2, any representable t'<h0 is <=2d, so the d-block contributes at most two d's, and the other block contributes a multiple of 3 not exceeding 2d. The doubled binary multiples-of-three block covers every multiple of 3 from 0 to 6(d-1)>=2d. Thus every representable t' is in A+A. For d=1 all residuals t'<h0<=3 are covered by two copies of 1. The second and third families of (4) allow only the largest sign flip of cost 1, so h0<=2 or h0<=3 respectively; the small binary weights again cover every residual. All violate the necessary full-index condition. This proves (9) or the stronger all-defects-at-least-four bound when 2 is not allowed.

Now suppose 2 is allowed. The previous defect-two dichotomy modulo P+2=2m, m=P/2+1, excludes the one-odd case exactly as in the least-stabilizer theorem (the divided even sum is below (3m-9)/2). Otherwise m is present and the K-1 remaining weights give a cyclic defect-one packing modulo m. Their sum S_B=m+h0-3. In the folded orbit let t be the odd fold count, n=K-1>=7 the orbit length, v_i the fold values, and l_i the intervening ordinary doubling counts. Put alpha_i=2^(-l_i). Cyclically 2v_i+alpha_i v_(i+1)=m. Consequently

    S_fold=4 sum v_i-tm
          = tm/3+(4/3) sum (1-alpha_i)v_(i+1).

Since every v_i>m/4, if t=5 then n-5>=2 implies sum(1-alpha_i)>=3/4 (either a run of length >=2, or two positive runs). Thus S_fold>=23m/12. If t>=7 the simpler tm/3 bound is enough. Both exceed S_B, since h0<(20/47)P and S_B/m<1+40/47<23/12. So t=1 or 3.

For t=3 not having two zero runs, the 3/2 theorem proved

    S_fold/m >= (14-7p)/(8+p),  p=8/(m-1).

The exact right side times m is (7m-35)/4. Therefore

    h0 >= 3P/8-5.

The same lower bound, whenever it holds, implies

    PX<= (4/3)(h0+5)(E+2)<=(H+7)^2/3.            (10)

It remains only h0<3P/8-5. For t=3 with two zero runs, the earlier classification gives the entire chain 3,6,...,3P/16 and exceptions P/8+1,P/4-1. The minimum h0 is P/4-1; the flip budget is now <P/8-4. Every chain flip costs at least P/8+1 and the first exception's flip costs P/4-1; only the last exception may flip by 3. Thus exactly the predecessor's residue argument applies: reduce each exceptional count modulo 3 and use the doubled multiples-of-three binary chain. Every representable residual <h0 lies in A+A. Impossible.

For t=1 the ordinary binary orbit has weights 1,2,...,P/4; the flip budget <3P/8-5 excludes the third-largest flip (cost 3P/8+1) and smaller ones. Only the two largest can flip. Thus the same two signed-binary base families handled in Sections 3.1–3.2 of the least-stabilizer proof remain, with their proper-prefix certificates, large-defect estimates and compression argument unchanged: either PX<=16H or PX<=(H+4)^2/4 or PX<=(H+10)^2/8, all dominated by (H+30)^2/3. This concludes the large-P nondyadic case. For P<256, we have P<=128 and H+30>10P/47+2X+27. By AM-GM,

    (H+30)^2/3 > (8/3)X(10P/47+27) >= PX.

## 4. Dyadic: improved exact tail surcharge

Retain the dyadic notation from Section 4 of the least-stabilizer theorem. Let s be the least positive defect, g=g_0>=s>=4, p=gX/2, Delta=E-p, H=h0+p+Delta. The shortened nonpure core has a weights c_i=2^i a_i, a_i odd, last a_i>=3, P0=2^a<=h0. When T<h0+Delta the earlier quotient bound already gives TX<=H^2/8. Otherwise the high count quotient q=sum 2^j b_j<=X in every row, and its deficiency X-q is nonnegative.

Here is an exact improvement to the tail residual. Put alpha_j=g_j/2^(j+1), so E/X=sum alpha_j. Since e_j/2^j=sum_{i<j}alpha_i+2alpha_j,

    e_j/2^j-E/X = alpha_j-sum_{i>j}alpha_i.

The right side for j=0 is (p-Delta)/X, and for j>=1 is <=Delta/X. Hence for q<=X,

    e.b <= E+max(p-Delta,Delta).                   (11)

This replaces max(p,Delta) in the earlier unnormalized compression threshold. In particular, if Delta>=p/2, the cost is Delta, without any tail normalization. Retain the old first-pair normalization for g_1=0, r>=2, giving residual threshold Lc-h0+Delta+g/2+1 with an extra requirement g+1. For r=1, p=g so the p term in the unnormalized threshold has only linear cost. The previous mean-one binary compression and positive-relation lift then give

    TX < (4p/g) Z,

where Z is the max of 2P0, max_i(m_i c_i)+1, and Lc-h0+max(p-Delta,Delta)+1, or its above normalized replacement, with m_i admissible even core multipliers and Lc=sum(m_i-1)c_i. No part of the proof changes except inequality (11).

## 5. Improved core multiplier budgets for s>=5

Use the least-stabilizer automaton and conductor multipliers exactly as in the earlier proof. We prove the uniform sharper estimate

    (4/s)(Lc-h0) <= (4/3)h0+6.                    (12)

Let b>=2 be an entry-count threshold. Once the automaton has at least b entries, its smallest entry is <=s/b, so the chosen multiplier, being even, is <=M=2 floor(s/(2b)), provided M>=2. Any step before reaching b entries which does not increase their number uses an identical odd entry and multiplier 2. Hence at most b-1 positions exceed M. At each such exception the conductor choice gives (m_i-M)c_i<=h0, since (m_i-2)c_i<=sum_{j>i}2^j(a_j-1). The last multiplier is 2. With S=P0+h0-1 and c_last>=3P0/2, this gives

    Lc-h0 <= (M+b-3)h0+(2-M/2)P0-(M-1).         (13)

For s=5,6,7 use b=2, M=2; the earlier exact small-state lists give P0<=(h0+6)/2, so Lc-h0<=3h0/2+2, proving (12). For s=8 the automaton splits {8}->{4,4}->{2,2,2,2}->{1,...,1}; thus a<=3, P0<=8. If a=3, the first exception excess is <=h0, and the second is <=min(2delta_1+4,delta_2), where delta_i=2^i(a_i-1). Since delta_1+delta_2<=h0, this is <=2h0/3+4. Thus Lc-h0=P0-1+sum(m_i-2)c_i<=5h0/3+11. For a=2 the stronger h0+3 bound suffices. These prove (12). For s=9,10,11 use b=2,M=4 in (13), giving Lc-h0<=3h0-3. For s>=12 use b=3, M>=4 and M<=s/3 in (13); the P0 coefficient is nonpositive and Lc-h0<=s h0/3. This completes (12).

We also improve the max-product threshold:

    s=5:     max_i(m_i c_i)<=3h0/2+6,
    s=6,7,8: max_i(m_i c_i)<=2h0+12,
    s>=9:    max_i(m_i c_i)<=3h0.                 (14)

The s=5,6 bounds are the earlier exact small-state bounds. In general all nonlast products are <=2h0: the conductor estimate is 2c_i+sum_{j>i}delta_j<=2h0-sum_{j>i}delta_j+2^(i+1)<=2h0, because the last anomaly contributes >=P0 and i is nonlast. The last product is 2delta_last+P0<=2h0+P0. For s=8, P0<=8. For s=7 the earlier list consists of a string of 7's followed by a suffix of length <=3 (possibly empty). For a nonempty suffix and B=2^(length of initial string), the preceding 7's contribute 6(B-1) holes and P0<=8B. Therefore the last product is <=2h0+P0-12(B-1)<=2h0+12. If the suffix is empty, treat the last 7 as a suffix of length one; the same bound follows. For s>=9 use P0<=h0. This proves (14).

## 6. Final dyadic budgets

For s>=5, the 2P0 term times 4p/g is <=H^2/3+4H: use P0<=(h0+4)/2 for s=5 and P0<=h0 for s>=6. From (14), the max-product term is <=H^2/3+9H (the respective coefficients are at most 3/10, 1/3, and 1/3). The optional g+1 costs <=5H.

For the residual term write t=s/g<=1, A=4/3, B=4/s<=4/5. By (12) the core contribution is <=t A p h0+6p. If Delta>=p/2, or the first-pair normalization is used, the leading term is

    t A p h0 + t B p Delta <= A p(h0+Delta)<=H^2/3.

The omitted linear terms are at most 10H. If r=1, p=g and the p cost contributes 4p, giving the same leading coefficient with <=11H. Otherwise g_1>0, Delta<p/2 implies Delta>=sX/4=tp/2. With x=p/H, the leading expression from (11) divided by H^2 is at most

    t [ A x - (A-B+t(A+B)/2) x^2 ].

Its unrestricted maximum is t A^2/[4(A-B+t(A+B)/2)]. As A>B this increases in t, and at t=1 is at most A^2/[4(3A/2-B/2)]<=5/18<1/3. Additive terms are <=7H. Thus all s>=5 terms are <=H^2/3+11H.

For s=4 use the exact two-weight core u,2v (u<v odd), h0=u+2v-3, Lc-h0=2u+3<=2h0/3+3, max product=4v. The earlier compulsory odd-defect argument gives max-product contribution <=17H if g is odd (v<g), and <=H^2/4+4H otherwise (Delta>=2v-u). The 2P0 and g+1 terms cost <=8H and <=5H. If Delta>=p/2 or g_1=0 with normalization, the residual leading term is <=H^2/4; if r=1 the p charge is linear. Otherwise g_1>0, Delta<p/2, so Delta>=2p/g, impossible for g=4. For g>=5 the residual leading term is

    (4/g)p(2h0/3+p-Delta)
       <= (4/g) H^2 [ (2/3)x + (g-10)/(3g) x^2 ],

where 0<=x<=g/(g+2). The quadratic is increasing on this interval (its derivative at the right endpoint is positive even for g<10). Its maximum times 4/g is 4(g-2)/(g+2)^2<=1/4, the last inequality equivalent to (g-6)^2>=0. All linear terms cost <=8H. In particular every dyadic case satisfies

    TX <= H^2/3+17H <= (H+30)^2/3.

Combine with Section 3, the immediate-descent case 2^k<(47/10)(H+1), and the outside-squarefree case H>=2^(k-1) for k>=8. We get 2^k <= (H+30)^2/3 universally; integer rounding gives the stated result.

## 7. Next obstruction

The principal conceptual addition is exact cyclic defect-three classification via cyclotomic independence, including composite moduli, followed by a low-sum classification of folded paths with 1–3 folds. The defect-two budget also drops to coefficient 1/3 by the exact three-fold second minimum and five-fold lower bound. On the dyadic side the old tail residual estimate was unnecessarily charging p even after significant later defects; (11) removes that loss, and even-valued multiplier rounding gives substantially better core coefficients. The current asymptotic constant sqrt(3) is not known sharp. No matching excess construction, exact general N_k, or verified original-count increment is claimed.
