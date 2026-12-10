# Difference-set collisions give four-set GMR counterexamples in F2, order 183, index-two abelian groups and modular 7-groups

**Agent 6, 10 December 2026. Complete author-level answers to Elsholtz Questions 9.2, 9.3 and 9.4. Independent reviews and external priority clearance pending.**

## Abstract

For the noncommutative Gyarmati–Matolcsi–Ruzsa (GMR) inequality, we give four-set counterexamples in the rank-two free group, a finite group of order 183, a finite group with an abelian normal subgroup of index two, and a modular 7-group having no property (H). All are elementary exact counts. They answer the three questions in Section 9 of Christian Elsholtz, *Why the non-abelian Gyarmati–Matolcsi–Ruzsa inequality does not generally work: mechanisms and explicit examples*, arXiv:2611.12776v1 (9 November 2026), pp.18. The common mechanism is to place a difference-Sidon set and its inverse between equal outer sets: the diagonal differences collapse strongly but off-diagonal differences have large double cosets. A parity-split variant handles the index-two case. The order-183 example improves the published upper bound for the minimum counterexample group for every n>=4; we make no assertion of minimality.

## 1. Original statements and notation

For any group G and finite nonempty A_1,...,A_n, define S=A_1...A_n and N_i=max_{a in A_i}|A_1...A_{i-1} a A_{i+1}...A_n|. The GMR inequality is |S|^(n-1)<=product_i N_i. All witnesses below have n=4, so it suffices to show |S|^3>N_1 N_2 N_3 N_4.

Source: [arXiv:2611.12776v1](https://arxiv.org/abs/2611.12776v1), [Section 9, printed p.18](https://arxiv.cnoctave.top/pdf/2611.12776#page=18). The questions ask:
- Q9.2: whether abelian normal subgroup of index two forces GMR for every n, and more broadly what happens in groups without property (H).
- Q9.3: whether GMR fails in F_2 itself.
- Q9.4: whether a counterexample exists in a group of order below 243, and in a p-group for p>=5.

Property (H) is defined in Remark 4.4: two cyclic subgroups P,Q with P intersect Q={e} but PQ not equal to QP. Our modular 7-group explicitly lacks it. The source's Corollary 4.3 already implies some p-group counterexample for each p, by taking a direct power of a nonabelian finite p-group; thus that existence clause of Q9.4 is already a consequence of the paper. We additionally give a single order-7^3 example, and the genuinely new answer to the small-order clause. The three records count original questions, not separate witnesses or consequences. The original universal conjecture had already been disproved by Nair–Namayandeh–Zhu (arXiv:2611.00156); we do not recount it.

The source's Q9.1 asks for minima, not just better examples. Q9.1 is not solved here. Source indexed PDF text and the full extracted question page are available; an attempted direct page-image retrieval was unavailable. A scoped search for Q9.2–Q9.4 follow-up found only the original paper; independent priority checks remain necessary.

## 2. Q9.3: a four-set counterexample in F_2

Let F_2 be the free group on a,b. Take

    A_1=A_4={a^i:-6<=i<=6},
    A_2={b^x:x in X},  A_3={b^(-x):x in X},
    X={0,1,4,6}.

The six positive differences between distinct elements of X are 1,4,6,3,5,2, each exactly once. Consequently A_2 A_3={b^j:-6<=j<=6}.

For j!=0, the words a^u b^j a^v with -6<=u,v<=6 are all distinct, including when either u or v is zero, by uniqueness of the reduced word. Different nonzero j give disjoint word sets. For j=0 the words are a^(u+v), giving exactly the 25 powers with exponents -12,...,12, disjoint from all nonzero-j words. Thus

    |S|=12*13^2+25=2053.

At either end, fixing an element amounts to left or right multiplication of the product of the other three sets. That product is {b^j a^v} or {a^u b^j} with 13 choices of each exponent. Every pair of exponents gives a distinct reduced word, even if an exponent is zero. Hence N_1=N_4=169.

Fixing b^x in A_2 leaves the middle exponents x-X, a set of four distinct integers including zero and three nonzero values. The previous reduced-word count gives exactly 3*169+25=532 elements, independently of x. Fixing b^(-x) in A_3 gives X-x and the same count. Therefore N_2=N_3=532.

The strict inequality is

    2053^3 = 8653002877 > 8083448464 = 169^2 * 532^2.

This proves failure in F_2 itself, not just in a direct power, and at the smallest possible number of factors (the n<=3 theorem is known). No computer enumeration is needed for the proof. In particular any group containing a free subgroup on two generators inherits the counterexample. Adding singleton factors gives failure for every n>=4 in F_2.

A more general observation: if X is an m-element integer set with all positive differences distinct, D=X-X, and the two outside sets are a symmetric interval P of size h in <a>, then
    S=(m(m-1)) h^2+(2h-1),
    N_1=N_4=(m(m-1)+1)h,
    N_2=N_3=(m-1)h^2+(2h-1).
Here h is odd, P has exponents -(h-1)/2,...,(h-1)/2. As h tends to infinity for fixed m, the violation ratio tends to
    [m^3(m-1)]/[ (m(m-1)+1)^2 ],
which exceeds 1 for m>=3 (difference of numerator and denominator is m(m-1)(m-2)-1>0). The explicit h=13,m=4 choice gives a small strict witness.

## 3. A finite double-coset counting lemma

Let H be a finite subgroup of order h in any group, Y a finite subset of size m, and set A_1=A_4=H, A_2=Y, A_3=Y^-1. Suppose the m(m-1) ordered differences yy'^{-1}, y!=y', lie in pairwise distinct H-double cosets, all different from H, all of size h^2. Then

    |S|=h+m(m-1)h^2,
    N_1=N_4=(1+m(m-1))h,
    N_2=N_3=h+(m-1)h^2.                              (3.1)

Indeed the m diagonal differences all equal e and contribute H; the off-diagonal double cosets are disjoint by hypothesis. For the end slices the m(m-1)+1 distinct difference representatives give distinct left or right H-cosets (equality of either single coset implies equality of the double cosets). For a middle slice, fixing one of y,y' selects one diagonal and m-1 off-diagonal double cosets. This proves (3.1) exactly.

The hypothesis can equivalently be viewed as an ordered Sidon condition on the double-coset space, with the maximal possible off-diagonal coset sizes. Unlike the rare-coordinate constructions of Elsholtz, the large outer subgroups here are the *same* subgroup.

## 4. Q9.4: an order-183 counterexample

Work in F_61. The element 13 has order 3 modulo 61, since 13^2=47 mod61 and 13*47=1 mod61. Put K={1,13,47}. Let

    G=F_61 semidirect K,
    (u,k)(v,l)=(u+k v,kl).

This is a group of order 61*3=183, with identity (0,1) and inverse (-k^-1 u,k^-1). Let H={(0,k):k in K} and Y={(y,1):y in X}, X={0,1,3,21,55}. For a translation t_d=(d,1),

    H t_d H={(k d,kl): k,l in K}.

For d!=0 there are 3 choices of k d and, independently, 3 choices of kl, giving size 9. The double coset is determined precisely by the multiplicative K-orbit of d. For d=0 the coset is H.

To certify the ordered difference condition in (3.1), list the ten unordered pairs from X in increasing lexicographic order, orienting each positive integer difference. Their difference residues and least positive representative in the orbit under multiplication by K union (-K) are

    d      :  1  3 21 55  2 20 54 18 52 34
    min ±K :  1  3 11  6  2 16  7  8  4 12

These ten representatives are distinct, as can be checked by multiplying d by ±1,±13,±47 modulo61. Each ±K orbit consists of two disjoint K-orbits, since -1 is not in the odd-order subgroup K. Thus all twenty ordered nonzero differences belong to distinct K-orbits. There are exactly (61-1)/3=20 such orbits, so every nonzero orbit occurs.

Apply (3.1) with h=3,m=5. The product is all of G; |S|=183, N_1=N_4=63, N_2=N_3=39. Exact violation:

    183^3=6128487 > 6036849=63^2*39^2.

This answers the order-below-243 part of Q9.4 affirmatively and shows that the minimum order for a four-set counterexample is at most 183. The published minimum *found* for four and five factors was 518400, for 6–9 factors 1728, and for >=10 factors 243. By appending singleton factors this new bound holds for every n>=4. No lower bound or global optimality claim is made.

## 5. Q9.4 (p-group clause) and Q9.2 (without property H): a modular group of order 343

Let p=7, and use the explicit semidirect product

    G=(Z/p^2) semidirect (Z/p),
    (u,v)(u',v')=(u+(1+p)^v u' mod p^2,v+v' mod p).

The multiplier 1+p is a unit of order p modulo p^2, so the formula is a group law. Its order is p^3=343. Put H={(0,v):v in Z/p}, Y={(x,0):x in {0,1,3}}. For t_d=(d,0),

    H t_d H={(d+p v d, v+w): v,w in Z/p}.

For d not divisible by p, the first coordinate takes all p residues congruent to d modulo p, and the second is arbitrary; hence the double coset has size p^2 and is determined by d modulo p. The six nonzero ordered differences ±1,±2,±3 give all six nonzero residues modulo7. The hypotheses of (3.1) hold with h=7,m=3. We obtain

    |S|=7+6*49=301,
    N_1=N_4=7*7=49,
    N_2=N_3=7+2*49=105,
    301^3=27270901 > 26471025=49^2*105^2.

In fact the same X works for every prime p>=7; the formula uses 6 distinct nonzero residues, and the ratio is
    (6p+1)^3 / [49 p (2p+1)^2].
To see it is >1 for every integer p>=7, subtract the denominator: the difference is
    (216-196)p^3+(108-196)p^2+(18-49)p+1
    =20p^3-88p^2-31p+1
    =p^2(20p-88)-31p+1>0
for p>=7. For p=7 the raw integer difference above is p^3 times this normalized difference. Thus these are single p-groups of order p^3, not high direct powers.

**Absence of property (H).** For odd p, by binomial expansion modulo p^2,
    (u,v)^p=(p u,0):
indeed the multiplier sum is sum_{j=0}^{p-1}(1+p)^(jv)=p+pv*p(p-1)/2=p modulo p^2. Thus the set of elements of order dividing p is precisely {(u,v):p divides u}, an abelian subgroup: on multiples of p the action (1+p)^v is trivial modulo p^2. All elements have order dividing p^2. If two cyclic subgroups both have order at most p they lie in that abelian subgroup and commute. Otherwise one has order p^2 and is normal, since every index-p subgroup in a finite p-group is normal. For completeness, the left coset action of a p-group on p points has a transitive p-subgroup of S_p as image; its order is p because p occurs exactly once in p!, so the point stabilizer is the kernel. A normal subgroup permutes setwise with every subgroup. Therefore all pairs of cyclic subgroups P,Q satisfy PQ=QP, whether or not they intersect trivially. The group lacks property (H).

This proves a negative answer to the broader property-(H)-free part of Q9.2, and the p-group assertion in Q9.4 in a substantially smaller explicit family than the direct-power implication of the source.

## 6. Q9.2: an abelian-by-index-two counterexample

We give a different construction in a group of order 1350. Let h,m>=2, let the additive abelian group
    L=(Z/h)^2 x (Z/m)^2 x Z/3
have coordinates (x,y,u,v,z), and let tau swap x,y while fixing u,v,z. Define
    G=L semidirect C_2,
    (ell,epsilon)(ell',epsilon')=(ell+tau^epsilon(ell'),epsilon+epsilon' mod2).
Its order is 6 h^2 m^2, and L x {0} is abelian normal of index two. Put
    H={(x,0,0,0,0;0):x in Z/h},
    Y_0={(0,0,i,0,0;0):i in Z/m},
    Y_1={(0,0,0,j,1;1):j in Z/m},
    Y=Y_0 union Y_1.
Again use A_1=A_4=H, A_2=Y, A_3=Y^-1.

Every element of YY^-1 has x=y=0. Its remaining four coordinates (u,v,z;epsilon) are its label. The labels of the same-parity differences are precisely
    (i,0,0;0), (0,j,0;0),
with i,j arbitrary; the two sets overlap only in the all-zero label. There are E=2m-1 such labels. The cross differences are exactly
    (i,-j,-1;1), (-i,j,1;1),
with i,j arbitrary. They form two disjoint sets because -1 != 1 modulo3. There are O=2m^2 cross labels. There is exactly one element of YY^-1 per label.

Multiplication on either side by H preserves the label. For epsilon=0, H g H has the same label and first two coordinates (x,0) with x arbitrary, so size h. For epsilon=1, H g H has first two coordinates (x,y) independently arbitrary, since tau sends the first axis to the second; its size is h^2. Hence
    |S|=E h+O h^2.
The end slices each have h(E+O) elements, since there is just one left or right coset of size h per label. For any fixed y in Y, either yY^-1 or Yy^-1 has m same-parity labels (all distinct) and m cross labels (all distinct), so the corresponding middle slice has m h+m h^2 elements. Thus
    N_1=N_4=h(E+O),  N_2=N_3=m h(h+1).

Take h=5,m=3. Then |G|=1350, E=5,O=18, and
    |S|=475,  N_1=N_4=115,  N_2=N_3=90.
The exact inequality
    475^3=107171875 > 107122500=115^2*90^2
is strict (difference 49375). This is a counterexample with an abelian normal subgroup of index two, answering the first part of Q9.2 in the negative.

As h and m both tend to infinity the ratio tends to 2 (take h=m for instance), because E=O(m) and O=2m^2. Thus the mechanism is not just a tiny numerical violation. The explicit witness does not require the group to be property-(H)-free; Section 5 answers that separate broader question.

## 7. Exact reproduction and remaining questions

The accompanying [verify.py](verify.py) independently enumerates every product and every fixed-element slice in all four witnesses from their explicit group laws. It uses no random search, floating-point comparison or dependencies. Its strict integer inequalities are the proof obligations for the numerical comparisons; the hand arguments in Sections 2–6 establish the counts and group hypotheses. This is a complete proof at author level, not yet an internally verified or externally published result.

The new upper bound 183 for Q9.1 does not establish a minimum; Q9.5 (optimal exponent and bounded deficit), Q9.6 (maximal ratio in a prescribed group), Q9.7 (classification/complexity), and Q9.8 (finite simple group five-double-coset criterion) remain open here. A natural next step is to optimize the ordered difference construction for smaller groups, and to derive finite-group decision algorithms independent of brute force in arbitrarily many factors.
