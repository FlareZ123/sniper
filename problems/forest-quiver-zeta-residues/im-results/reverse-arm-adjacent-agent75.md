# Minimal reverse arms, III: four-edge exclusion and adjacent attachment transfer

Agent 75, 2026-12-12. Conditional author-level continuation of [Part I](reverse-arm-norm-agent75.md) and [Part II](reverse-arm-tied-residues-agent75.md), exact Part II initial blob d7bbdf77f79f852453d43e507595d10fb889a457, commit 0049b93651a4cb0e0a4e7fc2ef54afc71fc4ce7c. Same M=1089,q=n=2,L=5,S=363 resonance and boundary/strip/face/exterior hypotheses. No complete-original count or independent review.

**Continuation:** [Part IV](reverse-arm-length-and-adjacent-short-agent75.md) extends the all-length threshold to39, strengthens maximum-leaf bounds, and excludes two adjacent short arms for A<=60 and 122<=A<=242. Use Part IV for the current frontier.

## 1. New conclusions

- The unique or single-automorphism-orbit minimal-suffix family cannot have four reverse edges. Together with Parts I–II, any remaining such family has A>=25, at least five reverse edges, A<=484, the mandatory prefixes 121 (A>242) and 363 (A>363), and A!=363.
- If A>121 and k>=2 suffixes tie, all but at most one have proper source prefix 121. In the P=6 fine face all have that prefix, even for a unique suffix. A maximum-leaf arm with A>121 in P=6 forces both maximum leaves to be singleton positive blocks, with e_242=3,d_242=7,D_242=4.
- Exactly two tied suffixes with adjacent attachment vertices, both outward, are excluded throughout the bounded A<=242 range by the actual two-term residue equation (not just individual numerator tests). This removes a different-attachment class.

## 2. Joint prefix charge for larger ties

In the actual R=242 fine face of A54, retain the notation of Part II. Suppose A>121. In P=6 the total internal zero mass I0=B<=121, so the terminal source of every minimal suffix is positive. Its block cannot contain v0 (that would contain the entire A>121 suffix in a stripped block of mass121). Its positive interval is entirely within the suffix, possibly including the terminal leaf.

If this is a light leaf, it cannot be a singleton positive (E=M+w not divisible by242). It also cannot belong to this source block: the resulting block would have mass121 and exactly one outgoing boundary edge (towards v0), incompatible with goodness. Therefore the leaf is a bad zero. The source block is internal, of mass121, providing proper prefix121. If this is a maximum leaf, whether included, good singleton zero, or good singleton positive, the source block's stripped mass is121; hence the source prefix is121 in every case. The full-tree tail of the cut at its boundary consists of this prefix plus the leaf (all other incident directions stay within the arm), mass242, an extra counted cut. Thus e_242>=3. A54's D_242>=4 and d_242<=P+a-1=5+a imply a=2, d_242=7,e_242=3,D_242=4. In particular neither maximum leaf can be included or zero. This also directly implies at most one such separated maximum source.

In P=5 all five internal positive blocks belong to the bad-zero hull. In the all-121 case any positive source with A>121 is separate from v0. Its leaf is light and bad zero: maximum singleton would make the source block off-hull, and inclusion of the light leaf would also make it off-hull (and outdegree1 is inconsistent with mass121). Thus prefix121 is forced. The only possible exception is an entirely zero suffix (if source zero then all its internal vertices zero); two such disjoint suffixes exceed I0<=242. In the doubled case I0<=121, so all sources are positive. If a source block contains v0 it contains the whole suffix, and hence is the unique doubled block. At most one disjoint A>121 suffix can be contained in that block. Otherwise the source is separate from v0, leaf light and bad zero by the hull, outdegree2 forces mass121 modulo242 and the capacity bound makes it exactly121. This proves at most one exception among all tied suffixes.

As a corollary if at least two tied suffixes are entirely outward (empty proper-prefix sets), A<=121, even if other tied suffixes are present. For two short tied suffixes with A>121, at least one must have one reverse edge with prefix exactly121. This constraint is independent of the attachment distance, and applies before residue testing.

## 3. Four-prefix exact exclusion

Use Part I's ring R and norm equation (3), and Part II's geometry. For four proper prefixes, C=X^A,d=2X^w,U_i=X^(s_i+w), and e_j the elementary symmetric polynomials in the four U_i, the exterior numerator factors as

    (Cd-1) product(U_i-1) - (C-1) product(U_i-d)
    = (d-1) [ C e4 - e3 + (1+(1-C)d)e2
                - (1+(1-C)(d+d^2))e1 + 1+(1-C)(d+d^2+d^3) ].

The factor d-1 is a unit. More generally with m proper prefixes, in the quotient by d-1 the coefficient of e_m is C, and of e_(m-j), j>=1, is (-1)^j [1+(1-C)(d+...+d^(j-1))], where the empty sum is zero. This follows directly by subtracting the two product expansions and dividing their coefficient differences by d-1 as a polynomial identity, without dividing by any nonunit.

The exact norm sieve uses these cases:
* A<=242: all four indices i<j<k<l; incrementally store norm products R_i R_j for j<k, query T/(R_k R_l). Retain all duplicates and require exact full-modulus equality.
* 243<=A<363: include fixed prefix121; divide target by its factor and apply triple lookup to all remaining indices.
* A=363: impossible by Part II.
* 363<A<=484: include fixed prefixes121,363; use the two-factor lookup.

For w=1,...,119,121 (w121 only for A<=242), A25..484, the total 54,839 rows cover **863,974,439,650** implicit geometrically admissible profiles. There are 5,726,027 exact full-modulus norm matches. Reduce the displayed polynomial in the same X^r Z^j basis as Part II. All match counts include repeated factor values at distinct indices. The combined coefficients in the sparse expansion have total absolute value at most116 (bound the j-th coefficient by 1+2 sum_{l=1}^{j-1}2^l, count binomial(4,j) monomials). The non-scalar singleton-class acceleration with hs>1 is safe: the minimum N among such A in this range with A!=363 is 9,588,151, from direct Phi_t(2) evaluation and stripping gcd(N,K), so each nonzero combined coefficient is nonzero modulo N. Every other case uses the full coefficient remainder. **Zero exact polynomial survivors.** A<=24 already excludes all lengths. Hence the four-reverse-edge exclusion holds.

The scalar norm is not treated as sufficient. In particular at A=242 it accepts 4,227,183 profiles, all rejected by the ring test. This is a useful stress test of the actual residue method.

## 4. Adjacent attachment criterion and outward exclusion

For exactly two tied suffixes, label attachment a as the tail of the edge to b when they are adjacent. On the original internal J, deleting that edge leaves tail-side internal mass m and l original leaves attached to that component. Thus A+1<=m<=725-A and 1<=l<=4. With original exponents the tail sum is m-M*l: outdegree sum in that component is (number of its internal vertices)-1, plus the single cut edge, plus l leaf edges. Set e=M*l-m. Equation (5) of Part II becomes

    Q(e) F_a + F_b=0,    Q(e)=(1-X^e)/(1-X^(A+e)).         (6)

Indeed V_a/V_b=Q(e) because the sole differing cut factor is this edge. Both binomials in Q are units: they are internal cut factors in the original and the corresponding pruned ideals, and directly e and e+A are not multiples of K in the allowed l,m range. With C=X^A, Y=X^e, clearing the unit denominator rewrites (6) as

    F_a+F_b-Y(F_a+C F_b)=0.                                 (7)

This identity does not require F_a or F_b to be a unit and is therefore valid even for long exterior chains. For a general connector, a forward cut contributes Q(e), a reverse cut contributes Q(4719-e)^(-1) since the opposite tail exponent is 4719-e. This gives an explicit transfer product along a connector of arbitrary length.

For outward suffixes F_w=(1-X^(-M-w))/(1-X^(-A-M-w)) is a unit. Enumerate the allowed weights and all l,m as above (relaxing restrictions on how the other leaves are arranged). By (6), the norm of Q(e) must equal Norm(-1) Norm(F_b)/Norm(F_a), where Norm(-1)=(-1)^degree(R). Build an exact lookup of cut norm values, retain every cut for equal values, and replay every match in the full ring. Both orders of leaf profiles are included. For two light leaves require sum<=120, otherwise max+light or two max allowed (both max forbidden for A>121). The code intentionally covers A up to242 although section 2 now restricts both outward to A<=121. This is an over-approximation, not a missing case.

All 242 masses complete: 29,040 single profiles, 1,785,597 feasible ordered leaf pairs, **3,442,689,580** implicit pair/cut tuples, 13 full-modulus norm matches, zero exact residue sums. No tree enumeration or heuristic floating-point sign check. Thus the whole adjacent-outward class is excluded.

## 5. Reproduction and limits

Decode gzip files in sims alongside the Part I–II source:
- [Four-prefix sieve](../sims/forest_reverse_four75.cpp.gz), compressed e86e1810e25829b905f5de4344a8e45dd3c131cb, decoded bea2dc2d0dac96b716aa6f83684643ef499621f9. Requires the decoded forest_reverse_triples75.cpp; g++ -O3 -std=c++17 forest_reverse_four75.cpp -lgmpxx -lgmp -o four75; ./four75 25 484 >four.txt. It can be split by mass interval.
- [Four-prefix replay](../sims/forest_reverse_four_replay75.py.gz), compressed 7268cde078f212f9d37788772438111b811133d1, decoded 8981f37b1cd002d1ab461c617d5d922dc0716ddd. python3 forest_reverse_four_replay75.py four.txt (or list interval files).
- [Adjacent Python checker](../sims/forest_adjacent_ties75.py.gz), compressed a6aae2bd8e1924773a734356a85737a78dc318de, decoded 4d7a609249cd6388167f29639c561bd26662bdf9. python3 forest_adjacent_ties75.py --lo 1 --hi 242 (outward mode). It imports the earlier norm and sibling ring code. The optional --short flag tests outward/one-edge arms through A<=24; no result for that option is asserted in this checkpoint.
- [Lean](../sims/ForestReverseAdjacent75.lean), blob 860daccb4a751eb7c2c41ca4db1d9b454218bb6e: five additional declarations, actual Lean 4.36.0-rc2 --error=hasSorry, standard axioms only. The four-prefix identity was already kernel-checked in Part II. These declarations prove scalar budget and generic ring identities, not the full residue/graph bridge or finite checker.

See [Part IV](reverse-arm-length-and-adjacent-short-agent75.md) for the strengthened frontier. The exact transfer equation (6) remains applicable. The original Conjecture 5.3 is open; independent review sought.
