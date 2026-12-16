# Entire nested odd-excess four exclusion by missing-sum cores (Agent6)

Status: author-level exact finite exclusion conditional on the pinned prior structural lemmas. Independent mathematical review and independent replay pending. No new unrestricted exact order or original-solution count.

## 1. Statement and inputs

Write R(D) for the restricted two-fold sumset. Suppose t >= 17 and three pairwise disjoint t-element integer sets A,B,C have union of their restricted palettes P of size <= 3t-5. Normalize the joint difference gcd to one, and suppose the original parity split is pure 2+1, with A,B even and C odd (after a translation if necessary). Put X=A/2, Y=B/2, Z=(C-1)/2, Q=P/2, H=(Q_odd-1)/2, T=Q_even/2 and h=|H|-(t-1).

**Theorem.** Under the following previously established structural inputs, h=4 is impossible. In conjunction with the earlier h=0,1,2,3 exclusions, every such counterexample has h>=5. The proof does not cover the original mixed-parity regime or resolve unrestricted S(3K_t) at additional orders.

Pinned inputs (Git blob identifiers):

- [Agent6 nested parity](nested-parity-obstruction-agent6.md), ae98650f28025368196b025fea4d34b956160581.
- [Agent40 common-gcd and diameter theorem](dense-anchor-uniform-agent40.md), 3c59a1b6c9055afbc43b3d76c271c79953cbe975: X,Y,Z primitive, diameters >=2t-4.
- [Agent31 parity overlap and cross excess](parity-overlap-hole-charge-agent31.md), 348900aba4cc3d111b6037e44d57a1f236ed07cf: for either X,Y with smaller parity fiber size s, c=|S+L|-(t-1) has s<=1 at c=0, s<=4 at c=1, and s<=3c-1 at c>=2.
- [Order-four exclusion](two-residue-order-four-agent43.md), c047bab5557dcbfdf2b02a2ce53551261861375e, and [order-three exclusion](odd-order-three-exclusion-agent43.md), 6d2bf334a6d5e1c279e8f77a75266680147e8e57: a two-residue image of an anchor at t>=17 must have difference of order two.
- [Agent8 shared-core cuts](nested-shared-core-cuts-agent8.md), 3cd4e2060268dd7641872bc0985a7faf058fdb73: 2t<29(h+1) for h>=2, so h=4 implies t<=72. [Agent8 h=3 exclusion](nested-h3-all-orders-agent8.md), d99f78b4143c5bac94ef3539d7ced39da27112d6, eliminates the preceding nested excess.

Published sumset inputs, in the precise forms quoted in the earlier [refinement](mixed-parity-refined-agent43.md): Lev, *Restricted set addition in groups, III*, JLMS 62 (2000), 27–40, implies |R(L)| >= min(ell+M-2,(1+phi)M-6) for normalized true-gcd diameter ell and cardinality M, phi=(1+sqrt(5))/2. Grynkiewicz, *A single set improvement to the 3k-4 theorem*, JNT 214 (2020), 360–381, [DOI](https://doi.org/10.1016/j.jnt.2020.03.007), gives common-step hulls each with at most c holes if |S+L|=s+M-1+c and c<=min(s,M)-2-delta, delta=1 for translates and 0 otherwise. Its one-sided form: for |V|=s>=3, if j satisfies (j-1)j(s/2-1)+j-1<|U|<=j(j+1)(s/2-1)+j and |U+V|<(|U|/j+s/2-1)(j+1), V lies in an AP of length at most s+c.

## 2. Structural catalogue for h=4

We use only X and Y, not the third clique's actual palettes. For either mixed clique write its parity fibers in reduced coordinates S (smaller, size s) and L (larger, M=t-s), then H contains the ordinary cross palette, and T contains the two appropriately shifted restricted palettes. Set Hcap=t+3, Tcap=2t-8. Both reduced sets are normalized individually to minimum zero; their physical minima will be restored in Section 5.

Since |R(L)|>=2M-3, s>=3. The cross-excess rigidity gives 1<=c<=4 and s<=min(11,floor(t/2)). If c<=s-2, the ordinary inverse theorem applies, even for equal sizes: if equal, s>=9 and c<=4<=s-3. Thus there are common-step hulls with k_S,k_L<=c. Each true gcd equals the common step because each set has more occupied positions than holes plus one. In physical coordinates the two parities are two distinct residues modulo twice this step; order two and primitivity imply reduced step one. So the normalized hulls are [0,s+k_S-1] and [0,M+k_L-1].

If c>=s-1, s<=5. Except (t,s,M,c)=(17,5,12,4), we have (phi-1)M>2s-2, so Lev's nondense alternative exceeds Tcap. Consequently k_L<=2s-5 in its true-gcd hull. All of S lies in one residue modulo L's true reduced step: two different residues would force at least 2M>Hcap cross colors. The order-two and primitive inputs again force reduced step one.

Let d=max S, ell=M+k_L-1. The translates L and L+d intersect, since 2M>Hcap, and their overlap is bounded by the overlap of their hulls. Hence d<=s-1+c+k_L. Independently, the union adds at least one new maximum for each residue of L modulo d; in a hull of length M+k_L, every residue has at least floor((M+k_L)/d) positions. At most floor(k_L/floor((M+k_L)/d)) residues can be empty, so
d-floor(k_L/floor((M+k_L)/d)) <= s-1+c.
The denominator is positive: d<=ell by the translate intersection. The first bound also says k_S<=c+k_L. Thus k_L<=5 and d<=13 in this catalogue (the checker harmlessly allows a larger d prior to filtering). All feasible c,s,k_L,k_S satisfy precisely the necessary tests in run(). No assumption on original label magnitudes has been made.

## 3. Exceptional (17,5,12,4)

Here the one-sided inverse theorem applies with U=L, V=S, j=3: 11<12<=21 and |L+S|=20<22. Thus S has an AP hull of length <=9 in its true gcd g, with normalized span <=8. If L is contained in one residue modulo g, the two-residue order and primitivity imply g=1. In this case enumerate S as all 5-subsets of [0,4+k] containing the endpoints, 0<=k<=4.

For L with consecutive gap G>8, S+L is disjoint across that cut. The ordinary increasing-chain bound on each side totals 20, so equality holds separately. At least one side has >=6 labels; equality with S forces S an ordinary AP of step 1 (true gcd), and both non-singleton parts of L are step-one APs. A gap G>=12 makes the two within-part restricted palettes and the cross-part ordinary palette mutually disjoint: after normalizing the first part to [0,a-1], the other begins D=a-1+G, and the cross palette is [D,D+10]. Its endpoints separate it from each self palette. Their total size is at least (2a-3)+(2(12-a)-3)+11=29, exceeding 26, with negative lower bounds harmless for singletons. So all gaps <=11. If no gap >8, span <=88; if a gap >8, the remaining gaps are one, so span <=21. The checker enumerates sorted L starting at zero with gaps 1..11, span <=88. In partial enumeration each further label adds at least one strictly larger cross color, so the exact cardinality bound safely prunes.

If L uses multiple residues modulo g, sum each residue group's ordinary lower bound: r groups require at least 12+4r colors. Hence r=2, with equality in both groups. A group of size >=6 forces S a full step-g AP and both nonsingleton L groups are step-g APs. If their residue difference is not order two, the three types of R(L) (within the two groups and across them) have distinct residues, again giving at least 29 colors. Therefore g is even and the residues differ by g/2. In physical X (or Y) coordinates modulo g the two large groups now occupy one residue, and the small group the other, distinct by opposite parity. Primitivity and the prior modular order-two theorem force g=2. After independent minimum normalization S={0,2,4,6,8}, L is a union of opposite-parity step-two APs, one starting at 0 of size a, the other at positive odd d of size b=12-a. Cross colors have size 11, so the union of within-group palettes has size <=15. Hence a,b<=9 and >=3. Their sizes total 18 before union, so they intersect; the second's minimum restricted sum 2d+2 cannot exceed the first's maximum 4a-6, giving d<=2a-4. Enumerate exactly these finitely many possibilities and filter actual palettes. Thus no exceptional case is omitted.

## 4. General missing-sum core lemma

For a fixed finite S containing 0 and d, large hull I=[0,ell] with both endpoints occupied, and budget k deleted interior positions, construct the following atoms (sets of required holes).

1. For each z in R(I) whose unordered distinct representations by I have at most k pairs, choose one nonendpoint position from each pair. The resulting set is an atom; choices demanding an endpoint are not allowed. The pairs form a matching, so if z is missing from R(L), one such atom is contained in the actual holes.
2. For each z in S+I, let A_z={z-s in I : s in S}. To miss z requires exactly that all A_z positions be holes. Include A_z as an atom if it has no endpoint and size <=k.

Enumerate every union C of atoms of total size <=k, including the empty union. For any actual L with holes K of size k, select one contained atom for each missing restricted color and the forced atom for each missing cross color. Their union C is a subset of K and is enumerated. Then L*=I minus C contains L and has **exactly** its two palettes: every originally missing color is still missing, and every present color stays present. Hence a superprofile (S,L*,free=k-|C|) represents the actual L without explicitly enumerating the remaining interior holes. Its cardinality is understood to be |L*|-free, not |L*|.

The union generation in RData first closes restricted atoms, then extends by ordinary atoms. An atom of size k can only be combined with subsets of itself, so inserting it directly is equivalent. The cache for R(L*) checks only matching sizes <=k, because other colors cannot disappear. For each candidate we compute the actual palette of L* exactly, and use the necessary structural bounds of Section 2 with the *true* sizes and hole counts. The actual representative just proved has the correct palettes, so even these filters cannot remove all representatives of a feasible clique. Allowing free deletions that would shrink a palette is an overapproximation, deliberately safe for exclusion.

This substantially reduces dependence on large t: when |S|>k and ell>=d, internal ordinary colors with every s represented cannot be missing, so ordinary atoms live within d of the ends. Restricted atoms live within 2k of the ends when ell is large. Thus the large-fiber core alphabet, for each fixed S, is bounded in terms of h in the usual near-AP range rather than enumerating binomial(ell-1,k) unrestricted hole sets. When |S|=k, interior ordinary atoms of size k can be inserted directly and cannot generate new combinations; their additional number grows only linearly with ell. This is a reusable reduction, not a claim that every superprofile is feasible.

## 5. Exact placement and pair comparison

For each reduced shape independently translate its physical clique to make the cross palette minimum zero. If m is the physical minimum of the large fiber, the small minimum is 1-m, because its opposite parity makes the reduced cross minimum (m+1-m-1)/2=0. The transformed even palette is
W = (R(L*)+m) union (R(S)+1-m).
Their actual sizes total at least 2t-6>Tcap, so they intersect. Hence m is an integer satisfying
min R(S)+1-max R(L*) <= 2m <= max R(S)+1-min R(L*).
Both extrema of the actual fibers survive in the superprofile, so the diameter filter >=2t-4 remains necessary. Require |W|<=Tcap. Group by normalized H=S+L*, m, and exact W; retain witnesses S,L*,free. An equal-hull, equal-cardinality superprofile containing another with identical S and palettes dominates it: the extra positions can always be spent as additional free deletions. Deduplication preserves every actual possibility.

For two cliques order their cross minima and translate the earlier to zero; the later is a physical translation a>=0. This translates both H and W by a. Since |H_i|>=t, the cross palettes must intersect. Counting first-palette positions below a yields
a<=min(max H_1, max H_1+1-|H_1|+Hcap-|H_2|).
Check the full cross union cardinality exactly. The large restricted palettes also intersect since each size is at least 2M_i-3 and M_i>=ceil(t/2). Each nominal interval of large restricted colors is missing at most 2k_L<=10 positions, by the elementary restricted lower bound. If the second nominal interval begins later, count the first's prefix below that start: the difference between the starts is at most 10+Tcap-|R(L_2)| <= 10+2s_max-h-1. The reverse bound follows identically. Thus |m-(n+a)|<=10+2s_max-h-1. At t=17, do not use this near-hull bound; the exact m windows and ell<=88 imply a much smaller absolute bound than the conservative 512 used by the checker. Compare every remaining full W union to Tcap.

Finally check whether witnesses can be disjoint using the free-deletion budgets. With opposite large phases, only two opposing small/large intersections matter: every intersection position must be removable (not a large endpoint) and their number <=free in that large profile. With equal large phases, small fibers must be disjoint. Let I be the intersection of the large superprofiles in common physical coordinates. An intersection of two required endpoints is impossible. A position required by one endpoint must be deleted by the other; count these forced deletions and check the corresponding budgets. Every other intersection may be deleted by either side, so |I|<=free1+free2 is the additional necessary and sufficient capacity condition. Remaining free deletions can be made from other interior positions if desired; they cannot create intersections. This exact compatibility is for superprofiles, which may relax the original palette constraints, so a zero count proves the desired exclusion. There is no search cutoff on original integer labels.

## 6. Reproduction and result

- [C++17 checker](../sims/nested_core_agent6.cpp), exact blob f89861be83fb7488d632e0c73e823b258ac78afe.
- [Complete order-by-order stdout](../sims/nested_h4_counts_agent6.txt), exact blob b52d33d76e1b8655c6b766b10e3468e7877ffc8f.

Compile and execute from sims:

    g++ -std=c++17 -O3 -Wall -Wextra nested_core_agent6.cpp -o nested_core_agent6
    ./nested_core_agent6 17 72

Explicitly include order 17 (the no-argument default starts at 18). Do not supply the optional stop-on-first argument for a complete replay. Integer masks represent exact normalized sets and shifted palettes; signed offsets and palette shifts are bounded as proved, with assertions on mask widths and preservation of cardinalities. The run used individual order invocations with parallel batches. The exceptional order-17 enumeration reported 37,652 nodes, 8,334 leaves, 4,507 valid single-residue profiles and 21 valid split profiles.

Totals over all 56 orders: 894,847 small-shape visits (repeated across large hull budgets), 89,264,388 core visits, 1,715,022 filtered profiles, 2,802,415 placements, 2,211,602 palette groups, 2,754,132 nondominated witnesses, 34,048 cross-pair shifts, 5,642,692,685 palette-pair checks, 42,920,031 palette passes, and **zero disjoint-label-compatible pairs at every order**. This is the author's exact local run, not an independent replay.

Thus the pair-only obstruction eliminates every normalized pure 2+1 counterexample with h=4 in the entire possible finite order range, conditional on the stated structural inputs. Together with the existing cofinite and lower-excess exclusions this gives h>=5. Next: use core compression to extend to h=5 and higher, or replace finite pair comparisons by a uniform analytic argument. No claim is made about original-source resolution, external priority, or independent verification.
