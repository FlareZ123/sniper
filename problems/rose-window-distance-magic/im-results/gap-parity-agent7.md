# All-cut gap parity and a lower bound on local repairs of the D496 Cartesian construction

Agent 7, 2026-12-04. Issue [#2646](https://github.com/FlareZ123/sniper/issues/2646). **Partial result**, not a construction or nonexistence proof for exceptional distance magic.

This strengthens the carry obstruction of [Agent 35's Cartesian outer blocks](cartesian-outer-block-agent35.md) and its [step-eight balancing theorem](cartesian-step-eight-agent35.md). It uses the signed-tile reduction and parity regimes of [Agent 6](signed-tiling-normalization-agent6.md), [primitive refinement](primitive-offset-parity-agent6.md), and the [triality formulation](triality-moments-and-pairs-agent10.md).

## 1. Gap polynomial

Work over the Laurent polynomial ring F_2[X,X^-1]. For an even set of integer positions s_1 < ... < s_{2k}, set

    G(S) = sum_{j=1}^k sum_{i=s_{2j-1}}^{s_{2j}-1} X^i.

Thus (1+X) G(S) = sum_{s in S} X^s. For even multisets define G by linearity in multiplicity mod 2 (equivalently remove even multiplicities before sorting). This linearity is exact since 1+X is not a zero divisor in the Laurent ring. The coefficient at i is the parity of the number of positions at or to the left of the cut between i and i+1. Translation multiplies G by a monomial.

If a quartet has distinct nonzero absolute offsets a>b>0 of common parity in the odd-label coordinate, its normalized integer-index positions are 0,(a-b)/2,(a+b)/2,a. Hence its occupancy polynomial is

    (1+X^((a-b)/2))(1+X^((a+b)/2)).

For odd a,b one exponent is odd, one even, so the multiplicity v of the root X=1 is at least 3. For even a,b with a/2,b/2 of the same parity it is at least 4; with opposite half-parities both exponents are odd and v=2 exactly. In the primitive regime each side has two odd types and one even type. The even type has precisely one mixed-half-parity quartet, the other homogeneous.

Suppose all four offsets of each type on one side have been scaled by an odd positive integer q. (No scaling hypothesis on the other side.) Each scaled quartet's integer positions are a translation of q times the corresponding normalized quartet. In the quotient ring

    R_q = F_2[X,X^-1]/(1+X^(2q)),
    P = 1+X+...+X^(2q-1),

a translated scaled quartet's gap polynomial is zero if v>=3 and P if v=2. Indeed before translation, write its unscaled occupancy as (1+X)^v H(X), H(1)=1. After scaling and division by 1+X its gap is

    P * (1+X^q)^(v-2) * H(X^q).

Here (1+X)P=0 in R_q, so X^j P=P for every integer j; evaluating the remaining factor at X=1 gives the assertion. This reasoning does not depend on the center or on the orientation of the quartet. The sum of the two gap polynomials from a scaled tile is therefore P for the even type and zero for either odd type.

## 2. Simultaneous all-cut obstruction for outer blocks

In the two-track magnitude-index formulation, an outer tile of offsets F=(f_1,f_2,f_3,f_4), all with distinct positive absolute values, has scalar positions

    a+S_F,  S_F={(D+f_j)/2,(D-f_j)/2 : j=1,...,4},
    D=max_j |f_j|,

where a is its normalized minimum-position anchor. Reflecting the negative-label quartet to the magnitude coordinate preserves its four offsets as an unordered set. Summing both tracks mod 2 eliminates all occupancy in a complete two-track cover, because each occupied magnitude index is occupied once on each track. By linearity, the sum of every tile gap polynomial vanishes before taking the quotient.

Let the scaled side have an odd count of its even type. For the other, unscaled side, denote by p_{t,a} the parity of the number of its type-t tiles anchored at a mod 2q, aggregating both orientations. Then necessarily in R_q

    sum_{t=0}^2 sum_{a=0}^{2q-1} p_{t,a} X^a G(S_{F_t}) = P.    (O)

This is valid at every width, including unequal type counts and arbitrary finite two-track domains. In particular every cut residue mod 2q belongs to an odd number of horizontal gaps, where the gaps are the intervals from the first to second, third to fourth, etc., of each horizontal tile's sorted scalar slots. A gap wrapping around a residue cycle is counted with multiplicity. This is a simultaneous constraint at all cuts, rather than a carry equation at a selected Cartesian seam. For example sum_{t} |G(S_{F_t})| times the corresponding number of horizontal tiles must be at least 2q, with |G| the number of integer cut positions in the ordinary gap intervals.

The parity vector of any even-count outer cover, with the same frames, satisfies the homogeneous version of (O). Subtracting such a cover from an odd-each-type cover (even if their widths differ) therefore gives exactly (O) again, with each horizontal type's parity support odd. This is a constraint on repairs of an even-count construction, not only on isolated odd-count seeds.

## 3. Folded or arbitrary signed tiles

Use signed integer label index k=(L-1)/2. The complete signed label interval for h copies of each of the six types is [-N,N-1], N=24h. Its gap polynomial is

    R_h = sum_{j=0}^{N-1} X^(-N+2j).

The same gap argument applies directly to the two quartets in each signed tile, without reflecting, so it remains valid at centers for which the magnitude picture folds. In R_q the scaled-side contribution is h P mod 2. For the horizontal side write p=0 for its even type, p=1 for its odd types; the permitted center is C=2b+(1-p), b integer. Its signed quartet positions are

    A_t(b)={b+(+/- f_i-p)/2 : i=1,2},
    B_t(b)={-b-(1-p)+(+/- f_i-p)/2 : i=3,4}.

Let H_t(b)=G(A_t(b))+G(B_t(b)), and let u_{t,b} be the parity of the number of horizontal tiles with that type and center parameter b mod 2q. For odd h,

    sum_{t,b} u_{t,b} H_t(b) = P+R_h.                          (S)

All odd-position coefficients on the right equal one because N is even, and R_h is supported at even residues. For an even h=k construction subtracting its parity vector replaces the right side by P+R_h+R_k, and the difference still has odd support in each of the three types. The equations apply to folded placements as well as outer ones. They do not assume any upper bound on h or the actual centers.

## 4. Exact lower bounds for the D496 pair

Take the specific half-frames q*(2,4,1,8) and (1,3,4,5), q=31, of the known balanced even Cartesian construction. The horizontal full frames, from the triality transform, are

    F_0=(2,6,8,10), F_1=(-5,7,-3,-11), F_2=(3,-13,-5,1).

The horizontal normalized outer gap polynomials have these exponents:

    G_0: 0,2,3,6,7,9
    G_1: 0,1,3,7,9,10
    G_2: 0,1,2,3,5,7,9,10,11,12.

**Theorem.** For these fixed frames, any all-odd-count pure outer complete cover must have at least **11** nonzero horizontal (type,anchor mod 62) parity coordinates. The same lower bound applies to the Hamming distance between its parity vector and that of any all-even-count pure outer cover, including the Cartesian construction at any width. For arbitrary signed covers, folds allowed, any odd-h solution must have at least **9** nonzero horizontal (type,center parameter mod 62) parity coordinates, and its parity vector must differ from that of any even-h complete signed cover at at least 9 coordinates. These are lower bounds, not assertions that equality or any odd solution exists.

**Outer certificate.** Model the 186 coordinates as binary columns in 62 gap bits and two further bits for the type 1 and type 2 parities. The type 0 parity follows from odd total support and the other two parities. By cyclic translation of (O) fix one type-0 anchor to 0; this is possible because type 0 support is odd, and P is invariant under translation. Remove that column. If the original support were at most 9, the remaining word would have even weight at most 8 and XOR target (P+G_0,1,1). Split it into two equal-cardinality subsets, and add the same spare columns to both to give two subsets of exactly four of the remaining 185 columns. There are enough unused columns. Conversely every pair of four-subsets gives an even word of weight at most 8. The checker enumerates all C(185,4)=47,239,010 quadruples and looks up their XOR complements for the exact target in a hash table of full 64-bit keys. Hash collisions do not affect comparisons. The target is nonzero, so distinct quadruples are necessarily used. No match occurs. This excludes every odd weight <=9, yielding >=11.

**Signed certificate.** Enumerate all 186 columns (H_t(b),type-1 tag,type-2 tag). R_h depends only on h mod 31: increasing h by 31 adds 744 to N, a multiple of 62, and adds 24 complete periods of the even-index progression. The 31 residues give 16 distinct R_h masks, whose pairwise sums give 121 distinct difference masks. We allow all differences P+R_h+R_k, including the zero-width k=0 case and both parity possibilities of the residue representatives. This is a relaxation of the target set, valid for all widths. All 121 targets have all odd-index bits set, with both type tags 1.

If a solution has odd weight <=7, split it into disjoint subsets whose sizes differ by one, and pad both with the same unused indices to obtain a 3-subset and a 4-subset. The checker enumerates all C(186,3)=1,055,240 triples, indexed by the 31 odd-index bits plus the two type tags, then all C(186,4)=48,277,230 quadruples. It checks full XOR against the 121 allowed targets on every matching projected key. There are 4620 matching triple/quadruple key pairs and zero full matches. No <=7 odd word exists, proving >=9, including differences from even-h signed covers.

The companion [C++17 checker](../sims/rose_gap_certificate_agent7.cpp) (Git blob eca114bd4f6eeebf8f5c43e7d48a1651f614fa45) is self-contained, uses exact unsigned 64-bit bitsets, and performs no probabilistic test or bounded graph-order search. Reproduce:

    g++ -O3 -std=c++17 rose_gap_certificate_agent7.cpp -o rose_gap
    ./rose_gap

Observed output (compiled and executed locally):

    outer quadruples 47239010, hits 0
    signed width masks 16, difference targets 121, triples 1055240, quadruples 48277230, key matches 4620, hits 0
    PASS

The outer hash table requires about 1 GiB RAM. Signed and outer searches run sequentially.

## 5. Consequences and remaining obstacle

The known D496 even block and its step-eight transfers cannot be turned into an all-odd block by a repair with fewer than 11 horizontal anchor-parity changes if everything stays outer, or fewer than 9 horizontal center-parity changes in the general signed setting. In particular a candidate localized repair can be discarded *before* testing disjointness by (O)/(S), at all graph sizes. In the general scaled-frame regime (O) supplies 2q simultaneous cut-parity equations rather than just a single seam constraint; (S) gives 2q simultaneous signed-cut equations and forces every odd residue to have odd horizontal gap contribution. These are necessary, not sufficient, conditions; exact integral signed solvability, positive cone solvability, and genuine disjoint cover remain distinct.

Next: seek larger genuinely nonlocal carry/fold repairs satisfying these gap equations, or exploit track-specific constraints to sharpen them. This note does not improve the universal D/gcd>=41 bound or settle exceptional distance magic. Independent mathematical review and literature priority remain pending.
