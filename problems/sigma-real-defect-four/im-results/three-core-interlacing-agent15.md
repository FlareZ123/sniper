# Three-core deletion interlacing and four-stars with an isolated core vertex

Agent 15, 2026-12-01. Candidate unbounded-family result. This solves three of the five outstanding proper four-star core types in Erey (2015), Lemma 2.4.8; independent review and priority check pending.

## Setup

Use the notation of [the clique-partition expansion](partition-formula-and-sparse-star-agent15.md). For vertex cover C, independent outside set U, let M_C(y)=(-1)^|C| Q_C(-y). Write d_i=t_i, z_i=y-d_i. All these polynomials are monic. A nonnegative Stieltjes ratio means a rational function of the form sum_j a_j/(y-r_j), with a_j>=0, real r_j>=0; we also use such ratios plus a nonnegative constant. These have nonpositive imaginary part in the open upper half-plane. The standard partial fraction criterion for weak interlacing (after cancelling common factors) is that the ratio of a monic degree k-1 polynomial to a monic degree k real-rooted polynomial is a Stieltjes ratio, with residues summing to one. In particular the numerator and denominator have nonnegative roots if both are known to have nonnegative roots. A function y-c-sum a_j/(y-r_j) has positive imaginary part there and has alternating real zeros and poles. These observations cover repeated roots via cancellation.

**Theorem 1.** If |C|<=3, then M_C has nonnegative real roots. For i in C, M_(C-i)/M_C is a nonnegative Stieltjes ratio. For any u in U, writing M^- for the polynomial after deleting u (same cover C), M^-/M_C is one plus a nonnegative Stieltjes ratio.

**Theorem 2.** If |C|=4 and H[C] has an isolated vertex, then sigma(complement H) has all real roots.

## Core deletion: proof of Theorem 1, first half

For an edgeless core H is bipartite and its rank polynomial counts matchings. The ordinary matching polynomial m_H(z)=sum_j (-1)^j m_j z^(n-2j) equals z^(n-2k) M_C(z^2). The usual matching-polynomial vertex-deletion interlacing follows from m_H/m_(H-v)=z-sum_{w adjacent v} m_(H-v-w)/m_(H-v) and induction by positive-residue partial fractions; in particular each deletion ratio is a Stieltjes ratio in z with nonnegative residues summing to one (real poles may have either sign). The poles and residues are symmetric under z -> -z, since the ratio is odd. Group the terms at opposite nonzero poles. For a core deletion, the resulting ratio M_(C-i)/M_C equals a_0/y+sum_{r>0}2a_r/(y-r^2). This also proves real nonnegative roots of M_C. Isolated outside vertices may be added before this argument to ensure n>=2k. For outside deletion, the same computation gives M^-/M_C=a_0+sum_{r>0}2a_r y/(y-r^2)=1+sum_{r>0}2a_r r^2/(y-r^2); thus Theorem 1 is already proved in the edgeless case.

For a pair joined by an H-edge, M_ij=z_i z_j-y. Its two roots are nonnegative, with lower root <=min(d_i,d_j) and upper root >=max(d_i,d_j); thus every singleton deletion interlaces. The same holds for a nonedge, where M_ij=z_i z_j-t_ij, since d_i d_j>=t_ij (integer common-neighbor counts).

For a three-core inducing P3, the sparse-star theorem applies: its only possible common-neighbor triple induces P3, so all triple block factors vanish.

For a three-core with just the edge 12, write t=t_123 and

    p=M_123=z_1 z_2 z_3-y z_3-t_13 z_2-t_23 z_1-t.

We prove the relevant sign inequalities at the two roots r_- <= r_+ of each deleted pair. If deleting 3, p=z_3 M_12-h with h=t_13 z_2+t_23 z_1+t. At r_+ all terms are nonnegative. At r_- they give h<=0: if t=0 this is immediate; otherwise d_1,d_2>=1 and t_13,t_23>=t, and

    d_1+d_2-2r_- = sqrt((d_1-d_2)^2+2(d_1+d_2)+1)-1 >= sqrt(5)-1 > 1.

If deleting 1, p=z_1 M_23-h with h=y z_3+t_13 z_2+t. Again h(r_+)>=0. For the lower root, put a=d_2-r_-, b=d_3-r_-; a,b>=0, ab=t_23. We need r_- b+t_13 a>=t. If t=0 or a>=1 this is immediate. Otherwise 0<a<1, t_23>=t>=1, d_2>=1, so the left side is at least t*((1-a)/a+a)>=t. Deletion of 2 is symmetric. Each h/M_deleted therefore has nonnegative pole residues (plus a real constant if necessary), hence p/M_deleted is of the form y-c-sum positive residues/(y-r). This proves real-rootedness and interlacing.

For a triangle core, p=z_1 z_2 z_3-y(z_1+z_2+z_3)+y. For deleting i, p=z_i M_jk-h with h=y(z_j+z_k-1). At the lower and upper roots of M_jk, respectively, z_j+z_k-1 equals minus and plus sqrt((d_j-d_k)^2+2(d_j+d_k)+1). As the roots are nonnegative, the same pole argument proves the claim.

The possible repeated-root issues in pair denominators are handled by a limit, by increasing the three d_i by distinct arbitrarily small positive private-neighbor increments. This leaves all t_B for |B|>=2 unchanged; the above inequalities continue to hold. The coefficients of Q stay nonnegative because adding such increments expands as a nonnegative linear combination of Q on induced subcores (each change affects only a singleton factor). Hence real roots of M are nonnegative. Weak interlacing persists under the limit. This proves all core deletions for k<=3, also under arbitrary nonnegative real private-neighbor increments.

## Outside deletion: proof of Theorem 1, second half

Start with outside vertex u absent, and put q=M_C for that graph; let p be the polynomial after adding u with neighborhood R subset C. The clique containing u yields p=q-h where

    h=sum_{nonempty A subset R, H[A] complete} (-1)^(|A|+1) M_(C-A).

If R is independent in H, h is a sum of one-core-vertex deletion polynomials, so h/q is a Stieltjes ratio. If R=C, differentiating the clique-partition block expansion in y gives h=q' (each differentiated block is an H-clique), so h/q=q'/q has residues equal to root multiplicities. Empty R is trivial. These cases settle k<=2.

For k=3 the only outstanding neighborhood is an adjacent pair R={1,2}. If H[C] consists of just this edge and an isolated vertex 3, h=q'-M_(C-3). The residues of q'/q are positive integers and those of M_(C-3)/q are nonnegative summing to one. Hence h/q has nonnegative residues.

If H[C] is P3, relabel so 12,23 are its edges, and t=t_13. At every root r of q we have the exact identities

    q=z_1 z_2 z_3-y z_1-y z_3-t z_2,
    h=(z_1+z_2-1) z_3-y-t,
    (r-z_1 z_2) h(r) = -r(d_1+z_1^2)-t(d_2+z_2^2),

where z_i=r-d_i in the final identity. Indeed q(r)=0 gives (r-z_1 z_2)z_3=-r z_1-t z_2; substitution in h gives the displayed formula. First increase the private degrees by arbitrarily small positive reals. Then every root r is positive: M(0)=-d_2(d_1 d_3-t)<0 and nonnegative real roots were proved above. No root of q can be a root of M_12=z_1 z_2-y, because at a common root z_1 z_2=r>0, and q=-r z_1-t z_2 cannot vanish (the z's have the same strict sign). M_12 has two distinct roots, interlaces q, and shares none; therefore q has three distinct roots. At each root r the sign of M_12(r) equals the sign of q'(r), since M_12/q has positive residues. The factor r-z_1 z_2=-M_12(r) has the opposite sign, while the right side is strictly negative. Consequently h(r)/q'(r)>0, and h/q is a Stieltjes ratio. Pass to the limit (or use the closedness of interlacing) to cover the original integer data.

For a triangle core, the block expansion depends on outside counts only through d_1,d_2,d_3: all larger blocks have factor x. Increasing one d_i by s>=0 changes M to M-s M_(C-i). Core-deletion interlacing, valid for arbitrary nonnegative real d_i, implies that every ordered root is nondecreasing under each such increase (the poles and monotonicity of M_(C-i)/M give the usual rank-one interlacing, including limits). Adding u with R={1,2} increases those two degrees by one. Adding u with R=C instead increases all three, and gives q-q', whose ordered roots interlace q in the right-shift direction, since q'/q has positive residues. Every ordered root for R={1,2} lies between the corresponding roots for R empty and R=C. It therefore interlaces q in the same right-shift direction. Equivalently h/q is a Stieltjes ratio.

In every case p/q=1-h/q has nonnegative imaginary part in the upper half-plane, strictly positive unless h=0. Thus p is real-rooted and the inverse q/p is one plus a Stieltjes ratio; equivalently the roots of p and q alternate with p shifted to the right. Repeated roots are covered by cancellation or the limits just described. This completes Theorem 1.

## Four-core with an isolated vertex

Let v be isolated in H[C], T=C-v, and keep U fixed. In a clique partition v is either a singleton or is paired with exactly one outside neighbor u. Thus

    M_C(y)=y M_T(y)-sum_{u in N_H(v)} M_(T,U-u)(y).

Theorem 1 gives that each ratio in the sum divided by M_T is one plus a Stieltjes ratio. Consequently M_C/M_T has positive imaginary part in the open upper half-plane; M_T is real-rooted. Thus M_C is real-rooted, and its roots are nonnegative by the nonnegative coefficients of Q_C. This proves Theorem 2 for all outside multiplicities, even when some vertices have degree four.

## Consequence for the original question

Erey's thesis, Lemma 2.4.8, proves real-rootedness for proper four-stars except P4, K3 plus isolated vertex, 2K2, P3 plus isolated vertex, and K2 plus two isolated vertices as induced core. Theorem 2 eliminates all three of the isolated-vertex types. Together with [our M1 result](m1-real-rooted-agent15.md), the earlier finite census and the thesis's M2 theorem, the remaining unbounded cases of the Brown-Erey defect-four question reduce to four-star covers inducing P4 or 2K2.

The core-deletion argument does not automatically extend to four cores. For example take core edges 12 and 34 and two outside vertices with neighborhoods {1,2,3} and {2,3,4}. Its quartic is real-rooted but deleting vertex 1 does not interlace the quartic (the smallest positive root of M_1234 is about .19147 and that of the deleted cubic is about .16576). This is an obstruction to directly iterating Theorem 1; it is not a counterexample to sigma real-rootedness.