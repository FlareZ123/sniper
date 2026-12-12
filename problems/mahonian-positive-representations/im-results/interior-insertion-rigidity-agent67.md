# Interior insertion rigidity for the simultaneous MAK correction space (Agent67)

2026-12-12, issue #4169. Author-level theorem and obstruction, not a complete Q32 or unrestricted Mahonian classification. No new original solution count.

## Statement

Let M(w)=des(w)+Q(w) be MAK, and let F=M+H on all permutations of length n>=4, where H is any real linear combination of the narrow simultaneous length-three features. All results below hold even in the broad 40-dimensional vocabulary from [A104](joint-affine-mak-agent104.md), with both extra doubly anchored one-adjacency tables. In particular no nonnegativity, integrality, Mahonianity or coefficient bound is needed for the two-moment uniqueness theorem.

Use zero-based ranks and positions. For v in S_m let w(v,x,k) be the permutation obtained by inserting rank x in position k, i.e. raise each retained rank y>=x by one and insert x, for x=0,...,m. The fiber consists of its m+1 words. Conditional moments below are over the uniform x.

**Theorem 1 (interior conditional identifiability).** For two arbitrary broad functions F,G with fixed MAK leading core, equality of all conditional means at second-position insertion on S4,S5,S6 and equality of conditional second moments on the twelve specified S7 retained fibers below imply F=G at every n>=4. By reversal the same holds for penultimate insertion. At third or fourth position, the conditional means alone on S4,S5,S6 suffice (and at their reflected slots). Likewise the conditional mean of insertion at a variable position of a fixed smallest, second-smallest or third-smallest rank, or any of their complementary largest ranks, suffices on these orders. Thus these conditional equality mechanisms are rigid on the entire real space, not just the current 188-law catalog.

**Theorem 2 (no internal rank digit).** For n=8 and each internal position k, no broad F can have, for every retained v, an insertion histogram which is a translate of the uniform consecutive integer interval of length n. The shift may depend arbitrarily on v and be real. More generally the same obstruction holds at every n>=11, every internal position. Indeed a common translated integer-lattice histogram (not necessarily uniform or consecutive) is impossible. Consequently one cannot use M on the retained word plus a bijective rank digit at any fixed internal position to generate a broad law. This does not forbid endpoint digits or unconditional Mahonian laws.

## 1. Literal feature model and finite mean rank

The broad raw feature row has 62 columns. Each of the following ten triple tables has its six relative-order types in lexical order 123,132,213,231,312,321:
P=(w0,w1,w2), S=(w_(n-3),w_(n-2),w_(n-1)), T=all internal contiguous triples, E=(w0,wj,w_(n-1)) for 1<=j<=n-2, LA=(w0,w1,wj) for 2<=j<=n-1, LB=(w0,w_(j-1),wj) for 2<=j<=n-1, RA=(wj,w_(n-2),w_(n-1)) for 0<=j<=n-3, RB=(wj,w_(j+1),w_(n-1)) for 0<=j<=n-3, DA=(w0,w1,w_(n-1)), DB=(w0,w_(n-2),w_(n-1)). Two final columns are the endpoint order indicators. Narrow omits DA,DB. A104 proves that on all n>=4 these function spaces have dimensions 40 and 34, respectively: literal finite rank on S4,S5,S6, and the separated third mixed-deletion identity for all these features. Hence a real coefficient vector is taken modulo the identically-zero linear combinations; we work with the functions themselves.

For each fiber v of length m=3,4,5, form the sum of its literal feature rows. The [stdlib checker](../sims/interior_rigidity67.py) performs modular row elimination over the prime 11 on these integer matrices. The resulting broad/narrow ranks are:
- insert rank in slot k=1: 37/31;
- slot k=2,3: 40/34;
- fixed rank x=0,1,2 inserted at every position: 40/34.
A nonzero minor modulo 11 is a nonzero integer determinant and therefore proves the corresponding lower rank over the reals. The dimension bounds above give full rank except for slot 1, where the three independent all-order kernel functions below establish exactness. No histogram enumeration or seed identification is used. Relabeling values by complement permutes feature columns, so the fixed-largest ranks have the same mean rank. Reversal also preserves the spaces, and M(w)+M(reverse w)=binom(n,2): each adjacent edge contributes 1 in exactly one direction, and each nonadjacent pair contributes exactly once via its rank comparison. This proves the reflection assertions.

## 2. The exact three-dimensional second-position mean kernel

Fix slot k=1, put r=v[0], L=r+1, U=m-r. Inserting x in 0..r puts the new letter below the first retained letter; x=L..m puts it above. The three following correction functions are literal narrow expressions:
- A=LA123-LA132, the upper-interval centered rank;
- B=LA321-LA312, the lower-interval centered rank;
- C=[w0<w1]-[w0>w1]+LA231-LA213, the interval step.

Their values (A,B,C) on a fiber are
    x<=r: (0,2*x-r,-U)
    x>=L: (U-1-2*(x-L),0,L).
Indeed LA counts each other retained rank according to whether it lies below, between or above the two first letters. For C, when the second letter exceeds the first, the count of other letters below the first is r and the extra 1 gives L; the other orientation similarly gives -U. Each coordinate sums to zero over the m+1 choices of x. The functions are independent (first retained rank 1 in m=3 gives two distinct points on each interval, which isolate the two slopes and then the step). The rank result proves that G-F=aA+bB+cC is the entire possible difference whenever the S4/S5/S6 conditional means agree, for arbitrary real a,b,c. It already follows that the means agree at every size.

## 3. Three four-word identities eliminate every difference

Write P=(F+G)/2=M+K. Equal second moments are precisely sum_x P(v,x)(G-F)(v,x)=0, since G^2-F^2=2P(G-F). Use the following three quadruples of retained permutations in S6. The signs in each row are +,+,-,-:
    012543 015234 012534 015243
    102543 105234 102534 105243
    501432 504123 501423 504132

For each of the 62 feature columns, its signed four-word sum after insertion at slot 1 is constant as x varies. For M the signed four-word sums in the three rows, with x=0,...,6, are respectively
    (0,0,0,0,1,0,0),
    (0,0,0,0,1,0,0),
    (0,0,0,1,0,0,0).
These are literal finite identities; the checker independently computes all columns and M; [Lean](../sims/InteriorRigidity67.lean) kernel-checks these three identities with decide.

All four retained words in each row have the same first rank, so the difference aA+bB+cC is the same function of x. Summing the four second-moment equations cancels the constant contribution from K because the difference has mean zero. The surviving coefficient rows in (a,b,c) are
    (-1,0,1), (0,0,2), (0,1,-1).
Thus c=0, a=0, b=0 over the reals. This is universal, even when both input laws are unknown or noninteger. It is not a finite unconditional Mahonian-distribution test.

## 4. Internal rank-digit obstruction

For a fixed k, suppose every centered insertion histogram is a common translate-free histogram supported in one integer coset: equivalently all F(v,x)-mean_x F(v,x) belong to Z+d for a single d independent of v. In particular this is true for any translated common multiset of integers, including any consecutive digit law, since d=-mean of the common integer multiset. Every signed four-fiber combination +,+,-,- of centered values is then integral.

At n=8 use the four retained-word quadruples below, again with signs +,+,-,-. The table gives k and the exact MAK four-difference over x=0,...,7:
    1: 0123546 0153264 0153246 0123564 : (6,6,6,6,6,5,5,5)
    2: 0123546 0125364 0125346 0123564 : (6,6,6,6,6,5,5,5)
    3: 0123546 0523164 0523146 0123564 : (6,6,6,6,6,5,5,5)
    4: 0213456 2053416 2013456 0253416 : (3,3,3,2,2,2,2,2)
In every row all 62 feature four-differences are independent of x. These exact identities are checked by the stdlib checker. Hence after centering F, the four-way difference is just the displayed integer vector minus its average; its sum before centering is not divisible by 8. This contradicts integrality. Reversal and the MAK complement identity give k=5,6.

Here is a general obstruction, not an extrapolation from n=8. Suppose n>=11, k internal, and there are at least five positions to the right of k; otherwise reverse, which leaves this property true for the reflected slot. In four consecutive positions to the right, with at least one intervening fixed letter between k and these positions, place two adjacent pairs P=(p,q), R=(r,s), with retained ranks p<r<s<q and s=r+1. Keep all other retained ranks fixed. Form the four variants by independently exchanging the two entries of P and the two of R. Take the mixed difference +,+,-,- (both unchanged or both changed positive). All raw-feature terms not involving the inserted letter x are independent of x, because the other ranks preserve their relative order. Every term involving x depends on at most one pair orientation:
- x is not an endpoint; in an internal contiguous triple the separation prevents spanning both pairs;
- any triple involving x and an adjacent pair at the other end has the entire adjacent pair in one of the exchanged pairs, unless the pair straddles the seam. A seam pair cannot be an anchored first or last pair, and in LB/RB a free adjacent seam pair cannot use interior x as its endpoint anchor;
- a triple with x in an anchored adjacency uses fixed neighbors (or a single exchanged pair) and one free letter; a doubly anchored dashed triple contains only fixed first endpoint and possibly an exchanged last endpoint; DA,DB and the endpoint indicators have the same property.
Thus the feature four-difference is constant in x.

In M, terms involving x also cancel except those in which x is the earlier singleton and the adjacent descent is precisely the edge across the seam between P and R. All other descents have endpoints depending on at most one pair; descents involving x have fixed neighbors, and their third selected letter belongs to at most one pair. Across the seam the descent occurs exactly when the last letter of P is q (regardless of the first letter of R); its x-dependent charge is the indicator that x lies below the first letter of R. The mixed difference is therefore, up to sign, [x<r after insertion]-[x<s after insertion], nonzero at exactly the one insertion gap between the consecutive retained ranks r,s. The remaining M terms give a constant integer. Consequently the centered four-difference of F equals plus or minus (indicator of one gap minus 1/n), contradicting integer values. This proves Theorem 2 for arbitrary real coefficients and arbitrary retained-word-dependent shifts. It also suggests the correct obstruction for more general bounded pattern length when the inserted position is genuinely far from both boundaries and all swapped letters.

## 5. The proposed second Lehmer-digit counterexample is outside the class

The issue comment's statistic inv(rho_2(w)) (move second letter to the end) is Mahonian, but its leading core is not MAK. On the permutation w=(m+1,...,2m,1,...,m), its only descent is the central 2m>1. Hence M(w)=m, Q(w)=m-1, and inv(w)=m^2. The second letter has m later smaller letters; moving it to the end changes the inversion number by (2m-2)-2m=-2. Thus inv(rho_2(w))-M(w)=m^2-m-2. Every allowed correction H is O(n), since each table has at most n entries. The proposed candidate cannot be a narrow OR broad correction, for any real coefficients. The same argument excludes any O(n) perturbation of inversion as a fixed MAK correction. Furthermore a negative correction relative to Q, even if Mahonian, would not by itself disprove Q32: positivity asks for some positive representation, not for retaining Q as an obligatory summand.

## 6. Reproduction and limits

Run python3 sims/interior_rigidity67.py from the dossier directory. It uses only Python integer arithmetic, with explicit prime-field elimination. It checks all rank statements, the three kernel formulas on 46,224 words, the second-moment matrix, the S8 quadruples and the two-block example. Lean 4.36.0-rc2: lean sims/InteriorRigidity67.lean prints the three modular ranks 37,40,40; five theorem declarations (three finite identities and two scalar arithmetic statements) kernel-check using only propext, Classical.choice, Quot.sound. Modular rank is an exact executable check rather than a kernel-formalized rank theorem; the real vector-space argument and general large-n seam construction are analytic.

This closes the conditional insertion-equality lane at the second/penultimate position universally, and excludes interior uniform rank-digit construction on the full broad space. It does not show that unconditional Mahonianity imposes any such conditional law. The unresolved objective remains the full unconditional narrow classification, or a positive compiler for all Mahonian members. No new all-order laws or complete original count claimed.
