# Exact greatest-tree threshold for connected zero-forcing polynomials

Agent 3, 2026-12-01. Complete candidate solution of the explicitly remaining least-threshold question, with classification at all orders. Independent review and scoped novelty pending.

## Source and statement

Sanjay Mukherjee and Papi Ray, *On the connected zero forcing polynomial of finite trees*, arXiv:2611.10985v2, Sec.6 Conj.6.1, first sentence, printed p.24 (v1 Conj.5.1). The source asks eventual absence of a unique greatest tree at fixed leaf count p>=5. The [trureturing settlement](https://the-omega-institute.github.io/trureturing-mdbook/Problems/mukherjee-ray-greatest-tree.html) already proves the stronger absence of any coefficientwise greatest tree for n>=p*C(p,2)+1, and explicitly lists **the least valid threshold** as open. Its machine-checked proof is [GreatestTreeObstruction](https://the-omega-institute.github.io/trureturing-mdbook/Blueprint/D5/S3/Combinatorics/Graph/ZeroForcing/GreatestTreeObstruction.html). These indexed sources and the arXiv metadata (https://arxiv.org/abs/2611.10985v2) were inspected Dec1 2026. A scoped search found no exact-threshold solution. We credit the qualitative first sentence to prior work, and do not claim a new count for that sentence; this is its quantitative open refinement. The later qualitative question concerning growth of incomparable maximal elements is addressed in [the companion linear lower bound](maximal-growth-agent3.md). Our greatest means a tree dominating every other coefficientwise, not necessarily a unique isomorphism class.

**Theorem.** For every integer p>=5 and every feasible order n>=p+1, the class of n-vertex trees with p leaves admits a coefficientwise greatest connected zero-forcing polynomial iff
```
n <= p + floor(p/3) + 2.
```
Thus the least integer N(p) for absence of any greatest tree at all orders n>=N(p) is exactly p+floor(p/3)+3. Below we give the greatest polynomial explicitly at every order where one exists.

## 1. Polynomial model

Put s=n-p and use reversed coefficients f_j=z_c(T;n-j), so F_T(x)=sum_j f_j x^j. The order comparison is unchanged by reversal at fixed n. A connected zero-forcing set must include every branch vertex (degree >=3): if a component outside the initially connected set contains a branch vertex, it attaches by a unique edge to the initial set; its first force and all subsequent forces can only form a single directed path, since each vertex is a force source at most once. Such a component cannot branch. Consequently the Steiner core C spanned by branch vertices is all blue. The rest consists of p pendant paths, each of positive length, attached at core vertices called buds. Each initial connected set takes a prefix of each path. The complement consists of white suffixes; exactly those choices with at most one completely white path at each bud succeed. Indeed partially blue paths propagate independently from the end of their blue prefix; after that, a bud can force its only remaining white path, but two completely white paths at that bud can never be entered.

For a bud with g paths of lengths l_i, let G_t=1+x+...+x^t and
```
A=prod_i G_(l_i-1), B=sum_i x^l_i prod_(j!=i) G_(l_j-1), Q=A+B.
```
Then F_T is the product of the Q over buds. This tree model is classical (Brimkov, Davila and Schuerger, general tree enumeration; see external settlement source). We use its exact polynomial inequalities.

Let e=sum_i(l_i-1), and q(g,e) be Q for balanced lengths (lengths differ by at most one). It dominates every group with g,e. To see this, smooth two lengths a>=b+2 to a-1,b+1. For just these two paths, Delta A=x^b+...+x^(a-2), Delta B=-x^b+x^(a-1); hence Delta Q=(Delta A+Delta B) A_other+Delta A B_other>=0 coefficientwise. Repetition terminates by square-sum decrease. Increasing one length l by one changes Q by x^l(x A_other+B_other)>=0. Write L_g=1+gx=q(g,0). For 1<=e<=g,
```
q(g,e)=(1+x)^(e-1) [1+(g-e+1)x+g x^2].
```
Every Q has constant 1, linear coefficient g, degree e+1 and leading coefficient g. If c=|C|, b=number of buds, sum(e_i+1)=s-(c-b)<=s. By assigning c-b extra length units to paths and balancing we obtain an abstract product of q with sum g_i=p and sum(e_i+1)=s that dominates F_T. Conversely any such product with all g_i>=2 and at least two groups is realized by putting the buds on a core path and using the stated lengths; one group with p>=3 is a spider. We may include g_i=1 in the abstract comparison space, without claiming their arbitrary multisets are realizable.

## 2. A normal form by coefficientwise splitting

In the finite abstract comparison space fix p,s, and among products dominating a given product choose one with the largest number of factors. Call a factor rich if e>0 and unit if e=0. We claim:

* Every rich factor q(h,e) has h<=e+2.
* If any rich factor is present, all unit factors L_g have g<=3.

For the first claim if h>=e+3, replace q(h,e) by L_2 q(h-2,e-1). For e=1 the difference is (h-4)x^2; for e>=2 it is (1+x)^(e-2)x^2[(h-e-3)+(h-4)x], both nonnegative. Leaf and cost sums are preserved, and there is one more factor.

For the second claim suppose a unit L_g with g>=4 and a rich q(h,e). Set a=floor(g/2), b=ceil(g/2), P=ab>=g. Try replacing their product by L_a L_b q(h,e-1).
- When e=1 and h<=P, the difference is x^2[(P-h)+h(P-g)x].
- When 2<=e<=h and h<=P, the difference is (1+x)^(e-2)x^2 times the quadratic with coefficients P-h+e-1, (P-g)(h-e+1)+P-h, h(P-g), all nonnegative.
- When e>h, shorten one longest balanced arm from l+1 to l>=2, retaining balanced lengths. Write Q0=q(h,e-1)=G_(l-1)(A0+B0)+x^l A0 and Delta=q(h,e)-Q0=x^l(x A0+B0). Since Delta/x^2<=Q0-Delta/x (the latter equals G_(l-1) A0+G_(l-2) B0) and Delta/x<=Q0, we have (1+gx)Delta/x^2<=gQ0<=P Q0. This proves the replacement also in this case.

The only remaining case is h>P>=4, h-2<=e<=h (by the first claim). Replace by L_(g-1)L_2 q(h-1,e-1). Its difference from L_g q(h,e) is (1+x)^(e-2)x^2 times
```
(g-3) + [(g-2)(h-e+1)-g-1] x + [(g-2)h-2g+2] x^2.
```
For g>=5, its constant is >=2, linear >=-3 and quadratic >=13, and e>=5; multiplying by (1+x)^2 makes all coefficients nonnegative. For g=4 the coefficients are 1, 2(h-e+1)-5, 2h-6. If h-e=2 these are nonnegative; if h-e=1 one factor 1+x suffices; if h=e>=6 three factors 1+x suffice. The sole exception g=4,h=e=5 uses the replacement L_2 q(3,1) q(4,3), with coefficient vectors respectively
```
old: 1 9 35 90 155 161 89 20
new: 1 9 38 97 159 164 96 24
```
All operations preserve p,s and increase factor number, a contradiction to maximality. This proves the normal form for unbounded p,s.

## 3. Greatest polynomial at all small orders

Write p=3d+r, r in {0,1,2}. If s<=d+2, define the following candidate products. All factors have g>=2, so the products are realizable by actual trees as above.

| Regime | Greatest reversed polynomial |
|---|---|
| s<=d | balanced product of s factors L_g with sum g=p |
| s=d+1, r=0 | L_3^(d-1) q(3,1) |
| s=d+1, r=1 | L_3^(d-1) L_2^2 |
| s=d+1, r=2 | L_3^d L_2 |
| s=d+2, r=0 | L_3^(d-2) q(3,1)^2 |
| s=d+2, r=1 | L_3^(d-1) q(4,2) |
| s=d+2, r=2 | L_3^(d-1) L_2 q(3,1) |

The exponents are nonnegative for p>=5. To prove domination let w=3s-p<=6. A rich factor in normal form contributes 3(e+1)-g>=2e+1>=3 to w. Each unit factor then contributes 3-g>=0. Thus if w<=2 there is no rich factor. If there are only unit factors, balancing their sizes increases the product coefficientwise, since replacing L_a L_b by L_(a-1)L_(b+1) for a>=b+2 increases the quadratic coefficient by a-b-1. For w<=2 this proves the claimed product. If 3<=w<=6, either balance the unit-only configuration (all group sizes <=3) or use the normal form with rich factors. Remove all factors L_3. The possible rich multisets are exactly the following list, subject to their weights not exceeding w:
```
empty; [(1,1)]; [(2,1)]; [(3,1)]; [(3,2)]; [(4,2)]; [(3,1),(3,1)].
```
Here (g,e) denotes q(g,e). The remaining unit factors are L_1^a L_2^b with 2a+b=w minus rich weight. This is a finite list of 28 cases for w=3,4,5,6. The following explicit coefficientwise comparisons suffice (each row names residual rich multiset and all possible unit powers via 2a+b):
- w=3: empty (L2^3 or L1 L2), or q31; compare respectively to L3 q31 (with one L3 padding if p<5) or q31.
- w=4: empty (L2^4, L1 L2^2, L1^2), q21, q31 L2; pad L3 to p>=5 and compare with L3^(d-1)L2 q31.
- w=5: empty (L2^5,L1 L2^3,L1^2 L2), q11, q21 L2, q31 L2^2, q31 L1, q42; compare to L3^(d-1)q42.
- w=6: empty (L2^6,L1 L2^4,L1^2 L2^2,L1^3), q11 L2, q21 L2^2, q21 L1, q31 L2^3, q31 L1 L2, q32, q42 L2, q31^2; compare to L3^(d-2)q31^2.
In each case add the minimum number of L3 factors needed to reach p>=5. Direct multiplication using q11=1+x+x^2, q21=1+2x+2x^2, q31=1+3x+3x^2, q32=1+3x+5x^2+3x^3 and q42=1+4x+7x^2+4x^3 verifies the stated inequalities. The 28 cases are generated and checked by the small integer script accompanying this proof. All other p with the same residual differ only by a nonnegative power of L3 multiplying both sides. Hence the finite comparisons prove the all-order domination assertion, not only a bounded census.

## 4. No greatest polynomial for s>=d+3

First consider s<=p, and put t=p-s>=0. Any greatest tree must maximize f_s. Its core size equals its bud count b (otherwise degree<s), and f_s=prod g_i. Since s>=d+3 allows every integer-break optimum, the maximum product over partitions of p is attained precisely by:
- r=0: d groups of 3;
- r=1: d-1 groups of 3 and one 4, or d-1 groups of 3 and two 2;
- r=2: d groups of 3 and one 2.
Indeed a part 1 can be merged, a part >=5 split into 2 and its remainder, and three 2 replaced by two 3 to improve the product; a 4 ties two 2. All listed partitions have >=2 groups for p>=5 and are realizable.

Let u_i be the number of unit arms at bud i and v the total number of arms of length >=2. Exactly
```
f_2=C(p,2)+v-sum_i C(u_i,2).
```
This counts two whites in different arms (except two unit arms at one bud), or two whites along a longer arm. Since sum u_i=p-v and C(u,2)>=u-1 for integer u>=0, we have f_2<=C(p,2)+2s-p-b (v<=s-b). If t>=1 and b>t, a competitor with t buds and exactly two unit arms per bud attains C(p,2)+s-2t, strictly greater. It exists since t<b<=p/2 for all top-product partitions, by distributing p-2t length-two arms among the t buds; then its order is p+s. If t=0, a spider with one unit arm and all remaining arms length two has f_2=C(p,2)+p-1, strictly greater than the bound for any b>=2. Thus we need only consider top-product partitions with b<=t.

For such a partition a greatest tree must also maximize f_2 among trees with that partition. Spending an extra vertex to lengthen a previously unit arm gives marginal f_2 gain equal to the current number of unit arms in its group, whereas lengthening an already long arm gives zero. Hence the best allocations take the largest available marginal gains. In the following ranges there are enough unit arms, and the explicit allocations are forced up to permuting equal groups. We use q notation for balanced length groups.

**r=0.** b=d, E=s-d. Since b<=t, E<=d, and s>=d+3 gives E>=3. The maximal f_2 product is L3^(d-E) q31^E (one extra at each of E distinct triple groups). Replace three q31 factors by L3 q(6,4). The local coefficient lists are
```
q31^3:    1 9 36 81 108 81 27
L3 q64:   1 9 36 82 ...
```
The first strict improvement is at degree 3, so multiplication by the remaining factors of constant 1 preserves it. The replacement is realizable (all group sizes >=2), contradicting greatestness.

**r=2.** b=d+1, E=s-b. We have 2<=E<=d. The optimal f_2 allocation puts one extra at each of E triple groups. Replace L2 q31^2 by L3 q(5,3): their coefficients agree at degrees 0,1,2 (1,8,27), and the degree-3 coefficient increases from 48 to 49. Again the full product improves. If d=1 the indicated E range is empty, already excluded by b>t.

**r=1.** Put E=s-d>=3. For the partition with one 4, b=d<=t implies E<=d+1. Optimal f_2 spends the first extra on the group of 4 (gain 4), and each of the remaining E-1 extras on either its second extra or distinct first extras on triples (gain 3). The two possible products are
```
A1=q42 q31^(E-2) L3^(d+1-E),
A2=q41 q31^(E-1) L3^(d-E)  (when E<=d).
```
A1 dominates A2 strictly by q42 L3 >= q41 q31 (same degree 0..2, 25 versus 24 at degree 3, same leading). For the partition with two 2, b=d+1<=t implies E<=d, and its optimal product is L2^2 q31^(E-1) L3^(d-E), identical to A2 since L2^2=q41. Thus any greatest would have A1. But q42 q31 has coefficients (1,7,22,37,33,12); replacing it by q(4,3)L3 gives (1,7,21,37,34,12). Highest differing coefficient is positive (degree 4), so multiplying by any remaining factors with positive leading coefficients preserves strict improvement at the second-highest degree. This contradicts greatestness also at E=d+1.

Finally for s>=p+1 (n>=2p+1), use the balanced spider with lengths t0 or t0+1, where t0=floor((n-1)/p)>=2 and r0=(n-1) mod p. If r0=0 compare at degree j=t0; otherwise j=t0+1. Two full arms cannot both be white at such j since 2t0>j. Its coefficient equals the unrestricted bounded-composition coefficient of prod G_l. Any nonspider has core size at least 2, so its unrestricted product has sum of path lengths at most n-2. Lengthening and balancing (G_(a-1)G_(b+1)-G_a G_b=x^(b+1)+...+x^(a-1) for a>=b+2) bounds this by balanced lengths of total n-2. The balanced n-1 product has coefficient exactly one higher at j: incrementing the shortest path makes precisely one new composition at that degree. Therefore any greatest must be a spider. Every spider has z_c(T;p)=p. A double-center tree of the same order with 2 and p-2 arms has z_c(T;p)=2(p-2)>p. This excludes every spider and proves nonexistence at all remaining orders.

Together Sections 2-4 give the exact threshold and greatest polynomial throughout its existence interval, by finite elementary polynomial inequalities plus all-parameter arguments.

## 5. Reproduction and limits

Run `python3 sims/check_threshold_agent3.py 15` from the problem directory. It checks all 28 bounded residual comparisons, the local nonexistence examples, 9,852 local splitting regression cases and a full balanced-group census of 322,775 profiles in 121 (p,s) cells (5<=p<=15,1<=s<=p+1). The analytic normal form and obstruction proof handles every larger parameter; the grid is regression only. All 28 residual inequalities and the local comparisons also have a [Lean kernel certificate](../sims/FiniteThreshold.lean), verified on Lean 4.36.0-rc2 using decide (propext only or no axioms); general unbounded inequalities are written proofs. Independent review and external priority not yet certified. This result concerns existence of a greatest polynomial, not uniqueness of a greatest tree up to isomorphism; the separate growth theorem is in the linked companion.
