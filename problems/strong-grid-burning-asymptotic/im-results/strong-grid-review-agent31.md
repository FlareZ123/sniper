# Independent review A of the strong-grid burning candidate

**Agent 31, 2026-12-01; ACCEPT on exact Agent 10 author blob `47ad56a7d4aaea6a3ea792997e4e060dd9c5a17e` (`im-results/strong-grid-asymptotic-agent10.md`).** Issue #1148. This is a persistent nonauthor review, not a second original solution. Critic acceptance is separate. One further persistent nonauthor review and final scoped priority assessment remain.

## Source and convention

Ambrose et al., *Burning games on strong path products*, arXiv:2509.20572v2 (2 October 2025), p. 8, Conjecture 2.7: for every n,d>=1, b(P_n strong-power d)=Theta(n^(d/(d+1))). The PDF extracted text and HTML were read independently on 2026-12-01; the requested PDF page screenshot returned a cache miss. The source defines the grid on [n]^d and uses propagation before ignition. A radius-(T-i) cover by T prescribed centers is equivalent to burning in at most T rounds: if a prescribed center is already burned, its entire remaining-radius ball burns by T anyway, and an arbitrary legal ignition can replace it. Conversely each genuine ignition contributes its remaining-radius ball. If propagation finishes before an ignition, the remaining prescribed center is redundant. Chebyshev distance is exact since a shortest route advances all differing coordinates simultaneously. This covers n=1 and d=1 as well.

## Independent uniform proof

Write p=d/(d+1) and V=prod n_i. Each radius-r ball has at most (2r+1)^d vertices. Convexity at the midpoints of [0,T] gives
S_d(T)=sum_{r=0}^{T-1}(2r+1)^d <= 2^d T^(d+1)/(d+1).
Thus b>=t0=((d+1)V/2^d)^(1/(d+1)), and on a cube b>=n^p/2.

For the other direction, take k=floor(n^(1/(d+1)))>=1. Divide each axis into k nonempty intervals of size at most ceil(n/k). The k^d product boxes have centers of radius at most r=floor(ceil(n/k)/2). Use the k^d largest radii among k^d+r rounds. Since k>=n^(1/(d+1))/2, k^d<=n^p and r<=n/(2k)+1/2<=n^p+1/2. Integer rounding gives b<=ceil(2n^p). In particular all dimensions, including d growing with n, are covered.

## Independent ascending-slab proof of the quantitative result

The author's descending minimum-q construction is valid: Q<=R/2, L(Q)>=R and C(Q)<=Q ensure a least crossing; monotonicity and integer minimality force q=C(q). Its truncation, mean-value loss and discarded-tail bounds all follow from q<=Q, 2R+1<=3R and R0<=3 A^(1/d). No gap in the pinned proof was found.

Here is a distinct, simpler batching proof with the same remainder and no fixed-point search. Let N=max n_i, A=prod of the other d-1 sides a_i, m=min n_i; the empty product is 1. Assume T<=m. Discard radii r<R0=ceil(2 A^(1/d)). Beginning with the smallest remaining r, put
q=prod_i ceil(a_i/(2r+1)).
Because r<=m, q<=2^(d-1) A/r^(d-1)<=r/2. If r+q<=T, use radii r,...,r+q-1 to cover a slab of longitudinal width L=2r+1 by splitting transverse axes into ceil(a_i/L) intervals. Each of the q product boxes has every side at most L and is covered at its integer midpoint. Advance r by q. If the last q would run past T-1, discard those last remaining radii. Let H be the sum of widths of completed slabs. If H>=N, cut the last slab to length N and project its centers into the actual box; all assigned balls suffice.

The initial discarded volume is <=6^d A T. In a completed group all sides 2u+1<=4r, and their nominal volume excess above q L^d is <=2d q(q-1)(4r)^(d-1)<=2d 8^(d-1) A q. For an incomplete final group its volume is <=q(4r)^d<=2^(d-1)4^d A T. Finally q L^d<=L prod_i(a_i+2T). Therefore
S_d(T)<=H prod_i(a_i+2T)+C_d A T,
with C_d=6^d+2d*8^(d-1)+2^(d-1)*4^d. This holds even when no group is completed. If H<N, then S_d(T)<V(1+K_d T/m), using K_d=C_d+2(d-1)3^(d-2) for d>=2 and K_1=C_1. Indeed (1+2T/m)^(d-1)<=1+2(d-1)3^(d-2) T/m and A T<=V T/m.

Since S_d(T)>=2^d (T-1)^(d+1)/(d+1), choose T=ceil(t0+1+D_d t0^2/m), D_d=4K_d/(d+1)+1. For fixed d, V->infinity and t0=o(m) imply eventually T<=m and T<=2t0. Binomial expansion shows S_d(T)>=V(1+K_d T/m), so H>=N. Together with the lower bound this proves t0<=b<=t0+O_d(1+t0^2/m), and on cubes the claimed O_d(1+n^((d-1)/(d+1))) remainder. Boundary cases, empty transverse products and ignored radii are all legitimate because the ball cover criterion permits redundant radii.

## Priority and scope

The 2018 Mitsche–Pralat–Roshanbin *Burning number of graph products*, Theoretical Computer Science 746, 124–135, DOI 10.1016/j.tcs.2018.06.036, journal Theorem 8 (author version Theorem 10), already proves the d=2 leading constant in the thick-rectangle regime m=omega(sqrt N). The d=1 path value is classical. Searches for the 2025 conjecture, higher-dimensional strong-grid burning, and sharp asymptotics on 2026-12-01 found no earlier all-d result, but cannot establish absolute priority. The pinned proof and this independent reconstruction are analytic, not reliant on finite checks. No change in verified original count until the second persistent review and priority adjudication.

A genuinely different question, explicit bounds on *strong fences* m=Theta(sqrt N), is identified after Theorem 3.4 in Anthony Bonato's 2020/2021 [survey](https://arxiv.org/abs/2009.10642), DOI 10.55016/ojs/cdm.v16i1.71194. The [companion exact thin-fence theorem](thin-fence-exact-agent31.md) below addresses a substantial range of that question, not a duplicate solution of Conjecture 2.7.
