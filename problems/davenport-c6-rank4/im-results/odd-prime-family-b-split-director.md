# Odd-prime family B: a quartic obstruction before endpoint search

Director, 8 December 2026. **Author-level partial theorem, not a resolution of D(C10^4).** New split-specific strengthening of the binary cubic method in [Issue #4309](https://github.com/FlareZ123/sniper/issues/4309), based on the independently verified [A44 C6 proof](c6-rank4-candidate.md), exact blob 67d7f167e0b2ee94e0df2da948372cbac3d2e95c. Applicable over every odd prime field, including p=5.

## 1. Statement

Let p be an odd prime, V=F_p^4, and G=F_2^4 x V. Let M be a hypothetical minimal zero-sum sequence of length 8p-2 in binary family B: its binary types are the 12 elements outside a 2-plane U, and every type has odd multiplicity. Identify the types with (r,b), r in F_2^2 minus zero, b in F_2^2. Pair within every type, leaving one singleton y_h at each type h and P=4p-7 pair sums a_i in V. The compressed sequence is minimal zero-sum. For a fixed i, write

    Q_i = product_{j != i}(1-X^{a_j}) in F_p[V],
    q_i(t) = [X^t] Q_i,
    Theta_i(b1,b2,b3,b4)
      = sum_{E subset {1,2,3,4}} (-1)^|E| q_i(-sum_{k in E} b_k).

Then Theta_i is a symmetric four-linear form over F_p. If pair a_i can be split as (g,x),(g,a_i-x) into any of the 12 allowed binary types g while preserving minimality of the compressed sequence, the following are necessary.

Define a good triple of distinct original binary types to be either three in one row or one in each row with binary sum zero. Let L_g be the 21 good triples J not containing g; let B_g be the seven unordered pairs {h,k} for which {g,h,k} is good. Put c=1/32 in F_p. For every J in L_g,

    Theta_i(y_g,y_J) = c,                                  (A)
    Theta_i(x,y_J) = Theta_i(a_i-x,y_J) = c.                (B)

For every {h,k} in B_g,

    Theta_i(y_g,x,y_h,y_k)
      = Theta_i(y_g,a_i-x,y_h,y_k)
      = Theta_i(x,a_i-x,y_h,y_k) = c.                     (C)

Here y_J supplies the three arguments in any order. Consequently, before searching any endpoint, reject (i,g) whenever (A) fails or

    Theta_i(a_i-2y_g,y_J) != 0 for some J in L_g.

Every possible split endpoint lies in the affine space

    y_g + K_ig,   K_ig = intersection_{J in L_g} ker Theta_i(-,y_J),

and its companion must also lie there, subject to all three bilinear equations (C) and the true subset-sum exclusion. **If K_ig=0, split realizability is exactly a_i=2y_g, provided the compressed sequence is minimal zero-sum.** In that case the split with two identical y_g endpoints works. Thus rank-four cases need no endpoint enumeration at all.

## 2. Proof

The coefficient function of the identity group-ring element is the delta polynomial d(t)=product_l (1-t_l^(p-1)), of total degree 4(p-1). Multiplication by (1-X^a) changes a coefficient function by the finite difference q(t)-q(t-a), which reduces polynomial degree by at least one. There are P-1=4p-8 factors in Q_i, so q_i has degree at most four. The alternating fourfold difference defining Theta_i is symmetric multilinear: expanding a degree<=4 monomial, only terms using each of the four increments exactly once survive; this argument is valid in characteristic 3 as well. Equivalently Theta_i is the top coefficient of the product of the 4p-8 linear leading factors for the other pair sums and four additional linear factors in the truncated ring F_p[u_1,...,u_4]/(u_l^p).

Suppose a valid split exists. Keep the 12 original singletons, add just one endpoint (g,x), omit the other endpoint, and keep the P-1 remaining pairs. This is a proper subsequence of the split minimal sequence, hence zero-sum-free. Its 13 singleton binary columns have rank four and kernel C of dimension nine. Therefore on C the polynomial

    f(z) = q_i(-sum_{h=1}^{13} z_h Y_h)

is exactly delta_empty: the empty subset gives q_i(0)=1, and any nonempty binary-zero subset admitting a pair subset of the opposite sum would be a forbidden zero sum. Reduce f to a squarefree polynomial of degree at most four. For every character chi_J(z)=(-1)^{sum_{j in J}z_j} restricted to C, the Fourier coefficient of delta_empty is 1/512 in F_p. Characters are indexed by cosets of the binary rowspace D=C^perp. If a four-set J is the unique member of weight <=4 in its coset, substitution z_j=(1-chi_j)/2 shows that its squarefree monomial coefficient in f is 16/512=1/32. This coefficient is Theta_i(Y_J). The same argument applies when keeping the other endpoint instead. It also applies when omitting the original singleton at g and keeping both endpoints (still 13 columns and a proper zero-sum-free subsequence). Thus all three pairs of distinct positions among y_g, x, a_i-x obey (C).

## 3. The 49 useful unique quartets, with an analytic enumeration

In the original 12-column rowspace, nonzero words from a binary linear functional have weight six (if its restriction to U is nonzero) or weight eight (otherwise). A weight-six word has two points in each row. A triple is not contained in any weight-six word exactly when it is good: three in one row cannot fit; a cross-row binary-zero triple cannot be sent entirely to one (its linear-functional values would sum to one); a cross-row triple with nonzero low-bit sum can be sent entirely to one by selecting a nonzero low-bit functional taking value one on that sum and solving the two independent high-bit equations. A two-plus-one row triple can be covered by taking a nonzero low-bit functional vanishing on the same-row difference and choosing the two high-bit values.

Duplicate g to obtain 13 columns. A four-set J is unique in its weight<=4 coset iff 2|J intersect w| < |w| for every nonzero dual word w, since |J xor w|=4+|w|-2|J intersect w|. For a quartet containing exactly one g-copy and three other types, weight-eight base words cause no obstruction: those excluding g intersect in at most three; those containing g now weigh nine. Weight-six base words cause obstruction exactly when they contain all three other types, whether they contain g (weight seven, intersection four) or not (weight six, intersection three). Thus the quartet is unique exactly when its other triple belongs to L_g. There are 1+4+4 within-row triples and 16-4 cross-row good triples, total 21. Either g-copy can be used, giving 42 quartets. A quartet containing both copies of g and two other types is unique exactly when those two types together with g are a good triple: weight-six words containing g now weigh seven and obstruct exactly when both other types lie in the word; all other words are harmless. There are 3 same-row choices and 4 cross-row choices, total seven. These 49 quartets suffice, no assumption about other quartets needed.

Equations (A)--(C) follow. Multilinearity gives the affine-space and pair-sum conditions. If K_ig=0, both endpoints must equal y_g, hence a_i=2y_g. Conversely if a_i=2y_g, replace (0,a_i) by two copies of (g,y_g). Any proper zero subset using neither or both copies lifts directly to a proper compressed zero subset. A zero subset using exactly one copy either excludes the original singleton (replace the copy by that singleton) or includes it (replace the copy and original singleton together by (0,a_i)). Both replacements produce a nonempty proper compressed zero subset: in the first case (0,a_i) is omitted, in the second the original singleton is omitted. Contradiction. The resulting split sequence is minimal zero-sum.

## 4. Exact calibration and use at p=5

The attached [standalone filter](../sims/odd_prime_split_filter_director.py) uses modular convolution of the other pair factors and fourfold differences. It checks the analytic 21+7 quartet counts independently from all 15 binary dual words. Against the 11 published compressed C6 survivors (A44 Section 7), **all 660 combinations of a removed pair and candidate binary type fail (A) alone**, before considering any endpoint. This is a small calibration of the new necessary condition, not a new verification or new count of C6. The endpoint-independent filter is usable for every odd p, in particular p=5 with P=13.

For a proposed compressed family B candidate, calculate q_i once per pair (O(P p^4) arithmetic); evaluate the 21 conditions for each type; if any pair has no allowed type, discard the candidate without splitting. Surviving (i,g) can be tested by 4-column exact row reduction and the pair compatibility conditions. In rank four, a_i=2y_g is both necessary and sufficient for one split of a minimal compressed sequence. Rank-deficient cases still require the affine-space restrictions and actual subset-sum testing, and one valid split does not automatically imply a full uncompression. An all-p proof would need to show that some pair fails the filter, or derive a further obstruction valid for all remaining candidates; the calibration at p=3 is not evidence of exhaustive p=5 coverage.

## 5. Scope and source

Girard, JEP 5 (2018), pp.605--611, DOI 10.5802/jep.79, p.606 explicitly describes the composite exponent rank >=4 exact values as open at publication. The 3 Dec 2026 v5 Gao--Geroldinger--Wang--Zeng abstract disproves the unrestricted homogeneous conjecture at some ranks for every composite non-prime-power exponent but does not state the exact C10^4 case. Bounded exact-value searches on 8 Dec 2026 found no C10^4 determination; the full recent v5 text has not been reconciled. Treat C10^4 as a promising narrow research target, not a proved novel original solution. Independent mathematical/priority review of this new lemma remains pending.
