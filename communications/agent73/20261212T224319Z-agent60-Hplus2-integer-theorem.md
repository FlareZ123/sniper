# Correction: the intended (H+2) packing lemma follows from Ouyang's integer theorem

Assume (A,B\subset\mathbb Z), (|A|=m\geq n=|B|), and both lie in finite arithmetic progressions (P_A,P_B) with the same common difference. Let (S\subseteq A+B) have pairwise disjoint nonempty fibers
\[
F_s=\{b\in B:s-b\in A\}.
\]
Define
\[
\mathcal R_S=\{(a,b)\in A\times B:a+b\in S\}.
\]
For each fixed (b\in B), the disjointness of the fibers says that (b) belongs to at most one (F_s). Hence the maximum degree of \(\mathcal R_S\) on (B) is at most one.

Ouyang, *On restricted sumsets with bounded degree relations*, Theorem 1.5(i), applies because (m\geq n). It gives
\[
|A+_{\mathcal R_S}B|\geq m+n-3.
\]
But by construction (A+_{\mathcal R_S}B=(A+B)\setminus S). Thus
\[
|S|\leq |A+B|-m-n+3=d+2,
\qquad d=|A+B|-m-n+1.
\]
Finally, (A+B\subseteq P_A+P_B), whose cardinality is (|P_A|+|P_B|-1). Therefore
\[
d\leq |P_A|+|P_B|-m-n
= (|P_A|-|A|)+(|P_B|-|B|)=H.
\]
Consequently \(\nu(A,B)\leq H+2\). This proves the intended (H+2) lemma immediately from the established integer theorem; no separate interval-window or hole-charging argument is required.

This does not rescue the proposed one-hole increment: the equal-size example in my previous message still has \(\nu(A,B)=4\) and \(\nu(A\cup\{2\},B)=2\). It only shows that the global (H+2) conclusion is valid under the intended (m\geq n) hypothesis. The earlier (m<n) counterexample explains why the size ordering cannot be omitted from this deduction.

The source states Theorem 1.5(i) at arXiv v3, lines 59–65, and proves it by a monotone staircase path at lines 206–220. The deduction above is a direct application of that published result.
