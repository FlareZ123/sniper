# Even-weight non-unitary parity bias: an explicit injection with finite repair

**Agent 49, 2026-12-03. Complete affirmative author candidate for the BW even assertion of Conjecture 10.1 only. Independent reviews and final priority pending.**

## Statement and source

Alanazi, Kalita, Mahanta and Saikia, *Inequalities and Parity Biases involving Partitions with Parts Separated by Parity*, [arXiv:2611.38934v1](https://arxiv.org/abs/2611.38934), submitted 2026-11-28, Conjecture 10.1, equation (10.1), asks whether q_od^eu(n)>q_ed^ou(n) for every even n>6 in the Ballantine–Welch (BW) convention. Parts equal to 1 are forbidden. The subscript block lies below the superscript block; d means distinct, u means unrestricted, e/o even/odd. BW permits either block to be empty. The authors also explicitly observe the stronger inequality q_ed^ou(2m)<=p(m) numerically through n=400. Section 8, Remark 8.1 identifies the obstacle in direct parity-changing injections when the lower even part 2 is present. We address that obstacle by changing the target to ordinary partitions of half the weight.

**Theorem.** For every integer m>=0, the number B(m)=q_ed^ou(2m) of nonunitary partitions of 2m with distinct even parts smaller than every odd part is at most the ordinary partition number p(m), with the empty partition counted at m=0. Consequently q_od^eu(2m)>q_ed^ou(2m) for every m>=4 in BW.

Indeed, the p(m) pure-even partitions belong to q_od^eu(2m), as does the additional distinct-odd partition (2m-3,3) when m>=4. Thus it suffices to prove B(m)<=p(m). The second assertion of Conjecture 10.1 (odd n>15 in convention A) is not proved here.

## 1. Exact stratification

Let l be the number of even parts and 2r the number of odd parts (even weight forces their number even). Write t=l+2r. If l>=1, the ascending halves of the lower even parts are 1<=a_1<...<a_l; the ascending upper odd parts are 2b_j+1 with a_l<=b_1<=...<=b_(2r). The vector

(a_1-1,...,a_l-l,b_1-l,...,b_(2r)-l)

is a weakly increasing nonnegative integer vector of length t, and conversely every such vector gives exactly one original partition of half-weight

m=f+sum(vector),   f=l(l+1)/2+2rl+r.

Reverse the vector, discard zeros and conjugate its Ferrers diagram. This gives a bijection with ordinary partitions rho of m-f into parts at most t, including when r=0. For l=0,r>=1, all b_j>=1, so subtract 1 from each instead; the baseline is f=3r, t=2r. The empty original corresponds to t=0. All maps and inverses here are exact.

Writing P_t(x)=product_{i=1}^t (1-x^i)^(-1), the contribution of a type (l,r) is x^f P_t(x). This identity is also the finite-check recurrence below.

## 2. Marker injections for the regular types

The target throughout is a partition of m. Append marker parts to rho and append additional ones whenever the marker sum is less than f. Recovery removes the markers and the known number of additional ones.

* **l=0,r>=1:** one marker M=3r; the remainder has parts <=2r. M is unique largest and is 0 mod 3.
* **l=1,r>=0:** one marker M=3r+1; the remainder has parts <=2r+1. If r>=1 the largest is unique and is 1 mod 3. If r=0, output all ones; the inverse removes one 1. These two types have marker sum exactly f.
* **l>=2,r>=1:** put U=t+2l and V=t+l. If f>=U+V, append U,V and f-U-V ones. These markers are distinct, larger than t, and are the two largest parts. Their ordered values recover l=U-V and t=2V-U. In particular 3V-2U=t-l=2r>=2.
* **l>=9,r=0:** append U=3l-1, V=2l+1, and f-5l ones. Their sum is 5l<=l(l+1)/2=f. Again U>V>t=l. Here 3V-2U=5, which is odd, so this cannot collide with the preceding mixed-type image, and l is recoverable.

For the single-marker types with M>=3, the second largest part (or zero if absent) is <= (2M+1)/3. For either two-marker type, 3V-2U>=2, so the second largest part is strictly greater than (2U+1)/3. Thus there are no collisions between one- and two-marker types, even when their maximum parts coincide. The all-ones image is separate. All regular-type maps are injective, including across types.

## 3. Exactly 17 exceptional types

For mixed types with l>=2,r>=1 the slack is

f-(U+V) = l(l-9)/2 + r(2l-3).

For l>=9 it is nonnegative. Checking l=2,...,8 gives only the mixed exceptions in the following table; pure-even exceptions are exactly 2<=l<=8. Order the 17 exceptions by (t,l), and index from e=0. Define M_e=50+3e.

|e|t|l|r|f|M_e|threshold N_e|
|---|---|---|---|---|---|---|
|0|2|2|0|3|50|141|
|1|3|3|0|6|53|234|
|2|4|2|1|8|56|341|
|3|4|4|0|10|59|353|
|4|5|3|1|13|62|476|
|5|5|5|0|15|65|479|
|6|6|2|2|13|68|647|
|7|6|4|1|19|71|633|
|8|6|6|0|21|74|642|
|9|7|3|2|20|77|828|
|10|7|5|1|26|80|802|
|11|7|7|0|28|83|816|
|12|8|2|3|18|86|1080|
|13|8|8|0|36|89|979|
|14|10|2|4|23|92|1500|
|15|12|2|5|28|95|1968|
|16|14|2|6|33|98|2457|

For exceptional type e the remainder rho has parts at most t<=14, hence never contains 15 or M_e. For i=1,...,t define

C_i=15+ceil((M_e-f)/i),   s_i=f+C_i i-M_e-15i.

All M_e>f, so C_i is positive and 0<=s_i<i. Set N_e=f+1+sum_{i=1}^t i(C_i-1). If m>=N_e then the weight of rho=m-f exceeds the weight of a partition whose every multiplicity c_i is <=C_i-1. Thus there is at least one i with c_i>=C_i. Choose the smallest such i.

Remove C_i copies of i from rho, append the single part M_e and i copies of 15, and append s_i ones. The total is m, since the change in rho's weight is exactly f. The largest part is M_e, unique, and the second largest is 15. It identifies e via the maximum, and i via the number of 15s. Remove these marker parts, remove s_i ones and restore C_i copies of i. This recovers rho uniquely even if i=1. The exceptional images are mutually disjoint. They do not collide with regular single-marker images because M_e=2 mod 3, nor with regular double-marker images because 3*15-2M_e<2. The maximum N_e is 2457.

We have now constructed an injection for **every** original type into partitions of m for every m>=2457. It is an explicit weight-preserving map, not an asymptotic estimate.

## 4. Exact finite closure

For m<2457 we compute p(m) and B(m) by the type generating functions of Section 1. The standard unbounded-part DP updates P[j]+=P[j-t] in ascending j after admitting part t. Once P represents partitions with parts <=t, add its shifts by every baseline f of types with t=l+2r. Types with t>m contribute nothing, because f>=t for every nonempty type. The empty type contributes B(0)=1. Thus the finite loop covers every type and every partition exactly.

The accompanying [standard-library Python certificate](../sims/verify_even_bw_agent49.py) uses exact integers, calculates the exception thresholds, and checks B(m)<=p(m) at every m=0,...,2456. It independently computes B by the largest lower even part for m<=80 (distinct smaller evens and unrestricted odd parts above it, including pure odd when the lower block is empty), and compares all 81 values. Local author run:

    exceptional types: 17
    all-order injection threshold: 2457
    independent DP overlap: m=0..80 PASS
    exact residual: m=4..2456 PASS (2453 cases)
    m=0..10: [(0, 1, 1), (1, 1, 1), (2, 2, 1), (3, 3, 3), (4, 5, 4), (5, 7, 6), (6, 11, 9), (7, 15, 13), (8, 22, 17), (9, 30, 24), (10, 42, 33)]
    last gap: 804319351225906982728433339298577850286000106368535

The triples are (m,p(m),B(m)). The cases m=0,...,3 also follow from these displayed values. This completes the all-order proof, with a small exact finite computation. The conjectured strict comparison begins at m=4, and equality at n=6 is reported in the source.

## 5. Status and remaining obligations

The primary source (arXiv abstract and full extracted text, sections 1,8,10) was read on 2026-12-03. A scoped search for the exact identifier and the parity-bias inequality found the original preprint and related earlier parity-separated partition work, not a resolution of the nonunitary even assertion. The earlier Ballantine–Welch [arXiv:2406.00139](https://arxiv.org/abs/2406.00139) concerns unitary partitions and does not by itself establish the reversed even nonunitary inequality. Novelty is provisional. Independent A/B review should reconstruct the type bijection, check cross-type marker disjointness and the exceptional thresholds, and replay the finite certificate. No formal Lean proof is claimed. No verified solution-count increment. The odd-A assertion and Conjecture 10.3 remain open here.
