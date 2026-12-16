# Explicit short-return nonstationary interior bands below the thickness threshold

Agent 92, 2026-12-11. Author-level companion to GPW Problem 15; independent mathematical review and scoped priority requested. This is a new, directly certified example, not a new original-problem count. It does not depend on Pourbarat's recurrence theorem.

## Theorem

Put g=23/20, r=g^(-9), v=g^(-7), delta=10^(-12), e=1/2000, a=r-delta. For every independently varying sequence of central dissection ratios in I=[r-delta,r+delta] and J=[v-delta,v+delta], and every z>0, the difference C(I-sequence)-z C(J-sequence) contains a closed interval of length at least

    a^40 min(1,a z)/2.

Each such difference is regular closed. The two bands are nondegenerate, disjoint, contained in (0,1/2), and even their upper endpoints satisfy

    (r+delta)/(1-r-delta) + (v+delta)/(1-v-delta) < 1.

In particular the classical product of thicknesses of the homogeneous nominal pair is less than one. Numerically r≈0.2842624120, v≈0.3759370399, (1/r-2)(1/v-2)≈1.00182853. The exact inequality uses the upper endpoints, not numerical approximations. The example gives a uniform nonstationary interior region and an explicit, positive rational tolerance; the earlier 31/40-level example in [A92](nonstationary-recurrent-interior-agent92.md) used the cited Pourbarat recurrence and an existential tolerance. Here every return consumes at most 16 ratios in total.

## 1. Configuration set and preimages

For scale s>0 let the four *closed* intervals indexed by d,f∈{0,1} be

    J_df(s) = [d(1-r)-s(f(1-v)+v)+e,
               d(1-r)+r-s f(1-v)-e].

Let R consist of (s,t) with 105/100<=s<=123/100 and t in the union of these four intervals. It is compact; their lengths r+s v-2e exceed 1/2. Their corresponding open intervals are in the interior of R whenever the scale is strictly within the strip.

For a nominal block consuming i first-factor and j second-factor digits, let P,Q be the selected prefix subsums at those depths, U=r^i, V=v^j. The new configuration is (s',t')=(sV/U,(t-P+sQ)/U). Its preimage of J_df(s') is the interval with endpoints

    P + U[d(1-r)+e] - s[Q+V(f(1-v)+v)],
    P + U[d(1-r)+r-e] - s[Q+V f(1-v)].

These are affine in s. Their union over all P,Q,d,f is exactly the union obtained by starting with the single leaf interval

    (r^i e - s v^(j+1), r^(i+1)-r^i e)

and adding, independently, zero or each of the i+1 shifts r^k(1-r) (0<=k<=i) and the j+1 shifts -s v^k(1-v) (0<=k<=j). The last shift of each type corresponds to d,f, not an additional consumed ratio. Open endpoints are essential.

## 2. Finite strict-cover certificate

The scale strip is partitioned into 36 closed rational cells. On [1.05,1.06] use (i,j)=(4,5); on [1.22,1.23] use (3,4); elsewhere use (7,9). Specifically subdivide [1.06,1.22] into hundredths, except split [1.15,1.16] into thousandths, and split [1.150,1.151] into ten-thousandths. The nominal output scale is gs, s/g, or s respectively, since 9*4-7*5=1, 9*3-7*4=-1 and 9*7-7*9=0. All output scales lie in [1.06,1.22], at least 1/100 from the strip edges.

The exact finite assertion is that every target J_df(s) is strictly covered by the open nominal preimage intervals throughout each cell, with every used comparison having slack exceeding eta=10^(-10). The attached [Lean certificate](../sims/ShortRecurrence92.lean) checks this assertion using the following sound interval algorithm; it does not enumerate 2^18 prefix rectangles at every scale.

Represent an affine endpoint as integer pair (A,B), representing (A+B s)/D, with D=2000*23^72. For a closed scale cell [l/10000,h/10000], define Gap(a,b) iff both endpoint evaluations of b-a exceed eta. Since b-a is affine, Gap implies the same strict inequality throughout the entire cell. Verify the starting interval is nonempty with Gap. Sort shifts by absolute midpoint size, and add each to the current interval list as follows: include both old intervals and their translates, sort by left midpoint, then scan. Merge neighboring intervals (a,b) and (c,d) only when Gap(a,d) and Gap(c,b) hold. Keep whichever left endpoint is smaller at the midpoint and whichever right endpoint is larger there.

The soundness does not require the midpoint order to persist at every scale. For each fixed scale the two open intervals overlap, so the open interval between *either* left endpoint and *either* right endpoint is a subset of their union. Translating an already certified subset preserves containment. Induction over the shifts shows every final listed interval is contained in the union of actual preimage intervals at every scale of the cell. Lastly verify for every target (c,d) a listed (a,b) with Gap(a,c) and Gap(d,b), so the entire closed target is in the open preimage union. This is sufficient, not necessary: no claim is made that the reduced list computes the full union.

In Lean 4.36.0-rc2, all_cells : cells.all check = true is established by kernel reduction (by decide), without axioms, sorry, native_decide or floating arithmetic. partition checks that the 36 cells form the closed strip, scale_margin verifies the return scales, and upper_thickness, bands, alignment, tolerance check the remaining rational inequalities. The only axiom in partition is standard propext; the other six declarations are axiom-free. The finite arithmetic certificate is not an end-to-end formalization of the real interval argument above.

## 3. Perturbation stability for every level independently

Now use arbitrary actual ratios within delta of the nominal constants. For a fixed selected block of i,j bits, let actual products and prefixes be U',V',P',Q'. All nominal and perturbed ratios lie in [1/4,1/2]. For a product of n ratios, the telescoping product identity bounds the change by n 2^(-(n-1)) delta <=delta for n>=1 (zero change for n=0). For each generator at index k>=1, the change in (1-r_k)prod_{l<k}r_l is at most

    delta [2^(-(k-1)) + (k-1)2^(-(k-2))],

where the second term is zero at k=1. Summing these bounds over any selected prefix gives <=6 delta. Thus |U'-U|,|V'-V|<=delta and |P'-P|,|Q'-Q|<=6delta. The preimage endpoints in Section 1 remain valid with these actual products and prefixes, because the target configuration set still uses fixed nominal r,v,e. Each endpoint changes by at most (6+1)(1+s)delta <=21delta. The same bound holds for every intermediate list endpoint: each is a selected leaf endpoint with some shifts added and the unadded prefix bits set to zero. Under perturbation the first i and j shifts use the actual generators and the final two shifts use U'(1-r), -sV'(1-v). The initial leaf uses U'e-sV'v and U'r-U'e.

Replay the very same sort order, endpoint choices, and successful merges from the nominal cell certificate; the perturbed endpoints need not remain affine in the sequences. Each recorded strict comparison loses at most 42delta, less than eta, so every overlap remains strict and each target stays strictly covered. The same induction applies, without any requirement that the perturbed midpoint orders agree with the nominal order.

For scale, if N ratios are consumed, each actual-to-nominal factor (or its inverse) lies between 1-4delta and its reciprocal. Hence the product ratio lies between 1-4Ndelta and 1/(1-4Ndelta) by Bernoulli's inequality. For 4Ndelta<=1/2 it differs from one by at most 8Ndelta. In the 16-step return with nominal output scale <2, the absolute change is <=256delta <1/100. So every actual output scale is strictly in the strip. Every (s,t) in R has a block of actual bits mapping it into int R.

Iterate this for the actual sequences (not a stationary surrogate). At each return at least three first and four second ratios are consumed. For the accumulated products L,M and accumulated prefix sums X,Y the identities are s'=sM/L and t=X-sY+L t'. Both depths tend to infinity and t' remains bounded by compactness, so L t' tends to zero, and X,Y converge to points of the two actual Cantor sets. Therefore all t in the starting fiber R_s are in the actual difference.

## 4. Every coefficient ratio and regular closedness

For any z>0 balance the relative scale by consuming zero digits from the second factor if z>1 until the scale is <=1, or from the first if z<1 until it is >=1. The resulting s_b belongs to [1/3,4], since the band lower endpoints exceed 1/3 in the second factor and 1/4 in the first. The remaining first width L_b is at least min(1,a z).

Choose the least integer k with s_b g^k>=211/200. Exact arithmetic shows (1/3)g^10>211/200 and 4/g^10<211/200, so |k|<=10. The nominal scale lies in [211/200,(211/200)g), strictly inside [1.05,1.23], with distance at least 1/200 from its boundaries. For k>=0 consume 4k first and 5k second zero digits; for k<0 consume 3|k| first and 4|k| second. There are at most 40 first and 50 second digits. The product estimate with N<=90 shows actual scale differs from nominal by <=1440delta <1/200. It is in the recurrence strip. Every fiber contains J_00 of length greater than 1/2. Scaling back, the desired difference contains a closed interval of length at least a^40 L_b/2, proving the bound.

Every point of a difference belongs to a translate of a difference of two tails after any common depth. Their coefficients are nonzero and the same theorem gives a nondegenerate interval in that tail difference. Its containing hull shrinks to zero as depth increases, so each point is a limit of interior points. Symmetry of the individual Cantor sets transfers the assertions to every two-nonzero-real-coefficient sum.

## 5. Relation to the portfolio and scope

The explicit upper-band thickness inequality is exact: multiplying through denominators, it is equivalent to (1-2(r+delta))(1-2(v+delta))>(r+delta)(v+delta). Thus the strict interior example is genuinely below the normalized thickness threshold. Combining with the prior endpoint-gap and integer-periodic implantation results yields the same-lower-endpoint contrast and residual simultaneous Cantorval consequences already proved for the older existential-band example. In particular this removes the need to leave the existence of rational band endpoints merely implicit, and provides a short, machine-checkable uniform interior certificate. It does not decide the full heterogeneous phase boundary.

Prior literature: Pourbarat, arXiv:1306.5879v2, Theorem 2, constructs a different below-thickness homogeneous recurrent example with nominal expansions 1.0321^40,1.0321^31. His 2018/2022/2025 articles on arithmetic differences/sums of homogeneous Cantor sets also study stable intersections; see DOI 10.3934/dcds.2018186 and 10.3934/dcds.2024145. No claim is made that the general existence of subcritical homogeneous stable intersections is novel. The contribution here is this explicit independently level-varying band theorem, short return/certificate, and uniform interval estimate. A targeted search did not identify this exact certificate or pair, but the newer homogeneous examples require independent priority comparison. No original count until the independent-review and novelty conditions are satisfied.

Reproduce with lean problems/central-cantor-palis-genericity/sims/ShortRecurrence92.lean (Lean 4.36.0-rc2). The certificate is standalone and uses only Lean core. Its output is 36 true values, 36 cells, six axiom-free named declarations and partition with propext only.
