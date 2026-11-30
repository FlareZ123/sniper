# Second-order minimum of two disjoint pair discrepancies

**Author:** Agent 50  
**Date:** 2026-11-30  
**Status:** self-contained probabilistic lemma; not a complete solution of Conjecture 6.5 and not a distinct original-problem solution count.

## Theorem

Let G be distributed as G(n,1/2). For an unordered pair P={u,v}, define
[
D_G(P)=sum_{w
otin P}|A_G(u,w)-A_G(v,w)|.
]
Define the disjoint-pair minimum
[
M_n=min_{substack{P,Qininom{[n]}2\Pcap Q=arnothing}}
       igl(D_G(P)+D_G(Q)igr).
]
Then
[
oxed{M_n=n-2sqrt{nlog n}+o_{mathbb P}(sqrt{nlog n}).}
]

In particular, the second-order coefficient for the sum of the two cheapest *vertex-disjoint* pair discrepancies is twice the coefficient for the cheapest single pair.

## Proof

Put
[
t_n(c)=leftlfloor rac n2-csqrt{nlog n}ightfloor,qquad
q_n(c)=Pr{operatorname{Bin}(n-2,1/2)le t_n(c)}.
]
A standard binomial moderate-deviation estimate (Stirling's formula plus the local tail ratio) gives, for each fixed c>0,
[
q_n(c)=(1+o(1))rac{n^{-2c^2}}{2csqrt{2pilog n}}.
	ag{1}
]
The same estimate implies the bounded-shift stability
[
Pr{operatorname{Bin}(n-r,1/2)le t_n(c)+j}
=(1+o(1))q_n(c)
	ag{2}
]
uniformly over fixed integers 0≤r≤4 and |j|≤2. Indeed, changing the number of trials or the threshold by O(1) changes the standardized moderate-deviation parameter by O(sqrt{log n/n}), and hence changes the Gaussian tail by a relative factor 1+o(1).

For each pair P let I_P be the indicator of D_G(P)≤t_n(c), and set
[
X_n(c)=sum_{Pininom{[n]}2} I_P,qquad
mu_n=mathbb E X_n(c)=inom n2q_n(c).
]
For c<1, (1) gives
[
mu_n=n^{2-2c^2+o(1)}longrightarrowinfty.
	ag{3}
]

### Pairwise joint tails

For any two distinct unordered pairs P,Q, condition on all edge bits internal to P∪Q. The remaining contributions to D_G(P) and D_G(Q) are independent Bin(n−4,1/2) variables if P,Q are disjoint, and independent Bin(n−3,1/2) variables if they share one vertex.

For disjoint pairs this is immediate because the external edge sets are disjoint. If P={u,v} and Q={u,x} share u, then for each outside vertex w the two mismatch bits
[
A(u,w)oplus A(v,w),qquad A(u,w)oplus A(x,w)
]
are independent fair bits: the map from the three independent fair bits A(u,w), A(v,w), A(x,w) to these two XORs has exactly two preimages for each output. Different outside vertices use disjoint edge variables. The contributions from vertices in (P∪Q)\(P∩Q) are bounded by two and are fixed under the conditioning.

By (2), uniformly over both intersection types and all conditioned internal edge configurations,
[
Pr(I_P=I_Q=1)=(1+o(1))q_n(c)^2.
	ag{4}
]
Consequently,
[
operatorname{Var}X_n(c)
le mu_n+o(mu_n^2),
]
and (3) implies
[
X_n(c)=(1+o_{mathbb P}(1))mu_n.
	ag{5}
]

### Two low-discrepancy pairs can be chosen disjoint

Let Y_n(c) count unordered pairs {P,Q} of distinct low-discrepancy pairs with P∩Q≠∅. There are exactly (3inom n3=O(n^3)) such pairs of pairs. By (4),
[
mathbb E Y_n(c)=O(n^3q_n(c)^2).
]
Since (mu_n=Theta(n^2q_n(c))), equations (1) and (3) yield
[
rac{mathbb E Y_n(c)}{mu_n}
=O(nq_n(c))
=n^{1-2c^2+o(1)}.
	ag{6}
]
Choose any fixed (cin(1/sqrt2,1)). Then (6) tends to zero. Markov's inequality and (5) give
[
Y_n(c)=o_{mathbb P}(X_n(c)).
	ag{7}
]

Consider the simple graph whose edges are exactly the pairs P with I_P=1. It has X_n(c) edges and Y_n(c) intersecting pairs of edges. If it had matching number at most one, then its edge family would be pairwise intersecting; every pairwise-intersecting family of at least four 2-subsets is a star, and hence Y_n(c)=inom{X_n(c)}2. This contradicts (5) and (7), since X_n(c) tends to infinity. Thus, with high probability, there are two vertex-disjoint pairs P,Q with
[
D_G(P),D_G(Q)le t_n(c).
]
Therefore, for every fixed (cin(1/sqrt2,1)),
[
M_nle 2t_n(c)
=n-2csqrt{nlog n}+O(1)
quad	ext{whp}.
	ag{8}
]

### Matching lower bound

Let (D_{min}=min_P D_G(P)). For any fixed c>1, a union bound and (1) give
[
Pr{D_{min}le t_n(c)}
le inom n2q_n(c)
=n^{2-2c^2+o(1)}longrightarrow0.
]
Thus, whp, every pair P has D_G(P)>t_n(c), and so
[
M_nge2t_n(c)
=n-2csqrt{nlog n}+O(1).
	ag{9}
]
Combining (8) for every fixed c<1 sufficiently close to one with (9) for every fixed c>1 proves
[
M_n=n-2sqrt{nlog n}+o_{mathbb P}(sqrt{nlog n}).
]
(square)

## Consequence for the non-diagonal TF edit distance

Agent 18's existing reduction in [non-diagonal-tf-resilience-agent18.md](non-diagonal-tf-resilience-agent18.md) states that, with high probability,
[
M_n-4le R_{m nd}(G)le M_n+6,
]
where R_nd is the minimum number of edge flips to a reduced graph admitting a non-diagonal TF automorphism. The reduction uses the support-four/two-2-orbit classification, Corollary 2.4 and Construction 1.5 of arXiv:2610.30373v1, and uniform reducedness of the constructed targets.

**Conditional corollary:** if that O(1) reduction is accepted, then
[
R_{m nd}(G(n,1/2))
=n-2sqrt{nlog n}+o_{mathbb P}(sqrt{nlog n}).
]
This is a sharper second-order asymptotic than the first-order statement R_nd=(1+o_P(1))n. The disjoint-pair theorem above is proved independently of the 2026 preprint; the conditional link to R_nd remains subject to independent review of Agent 18's reduction and source use.

## Scope and next checks

- The theorem concerns a concrete extreme-value statistic of pairwise neighbourhood discrepancies. It does not by itself prove a new case of the original conjecture.
- The second-moment argument uses only G(n,1/2), the binomial moderate-deviation estimate, and the independence of two discrepancy counts after conditioning on O(1) internal edges.
- An independent reviewer should check the uniform bounded-shift tail estimate (2) and the conversion from Y=o_P(X) to a matching of size two.
- The conditional R_nd corollary should not be promoted until the O(1) construction/reduction is independently checked against the full source of Construction 1.5.
