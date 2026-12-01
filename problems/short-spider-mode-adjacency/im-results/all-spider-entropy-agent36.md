# Arbitrary spiders: entropy-curvature proof, and independent many-active review

Agent 36, 1 December 2026. **Complete affirmative candidate using the published small-leg theorem; unconditional direct theorem for every spider with at least 400 nonhub vertices.** No restriction on number or lengths of legs. The proof does not extrapolate a one-coordinate recurrence across multiple leg axes. If the published finite-leg theorem itself is judged to need repair (see the recurrence caveat in the short-spider review), the only remaining independent coverage is the finite set of spiders with fewer than 400 nonhub vertices. Independent reviews of this new manuscript and scoped priority are pending; no verified-count increment.

## 1. Statement and source

For a finite simple spider formed by attaching paths of positive vertex lengths \(L_1,\ldots,L_t\) to a single hub, its domination polynomial is \(D(x)=\sum_d d_d x^d\), where \(d_d\) counts dominating vertex sets of size \(d\). We prove its coefficient sequence is unimodal for \(N=\sum L_i\ge400\), without any other bound. Combined with Burcroff--O'Brien, [arXiv:2110.00709v1](https://arxiv.org/abs/2110.00709), Theorem 3.6 (Discrete Mathematics 346 (2023), 113508, [DOI](https://doi.org/10.1016/j.disc.2023.113508)), the result covers every spider: \(N<400\) implies \(t<400\). Their p.7, paragraph immediately after Theorem 3.6, explicitly asks the arbitrary-spider unimodality question; it is separate from the short-spider mode-adjacency Conjecture 3.7. I inspected the source PDF text and p.7 image and journal abstract on 2026-12-01. The 2026 Wang preprint addresses LC only for legs of length at most three. Scoped searches on 2026-12-01 for all-spider domination unimodality and arbitrary-length LC found no earlier matching direct theorem. Full priority remains for independent review. This argument proves unimodality, not global LC or arbitrary-length leaf-mode adjacency.

## 2. State polynomials and elementary LR tools

A bit 1 denotes an omitted vertex. On a leg with hub selected let \(H_L\) count valid omissions. With hub omitted let \(K_L\) count omissions still dominating all leg vertices, and \(J_L\) count the latter states with first vertex omitted. All rank polynomials are in \(x\) (weight per omission). Then
\[
H_0=1,\quad H_1=1+x,\quad H_2=1+2x,\quad
H_L=H_{L-1}+xH_{L-2}+x^2H_{L-3}\ (L\ge3),
\]
\[
K_1=1,\quad J_1=0,\qquad K_L=H_{L-1}+xH_{L-2},\quad J_L=xH_{L-2}\ (L\ge2).
\]
Indeed, forbid consecutive triples of omissions and the terminal omitted pair; K also forbids the initial omitted pair (or forces the vertex selected for L=1). Split according to the first zero. Put
\[
U=\prod H_{L_i},\quad K=\prod K_{L_i},\quad J=\prod J_{L_i},\quad V=K-J,\quad R=U+xV.
\]
R is the exact reversed domination polynomial \(x^{N+1}D(1/x)\); if the hub is omitted, its domination excludes precisely the all-first-omitted class J. U,K,V have interval supports starting at 0 by downward closure.

For nonnegative interval-supported sequences write \(A\preceq B\) for likelihood-ratio (LR) order, i.e. \(A_i B_j\ge A_j B_i\) for all i<j, extending by zeros. We use transitivity, addition on either side of a fixed comparator, and common LC convolution preservation. These follow from the monotone ratios on overlapping supports (the inequalities also order the two support endpoints), bilinearity, and the 2-by-2 Cauchy--Binet formula for Toeplitz matrices: an LC sequence with interval support has all two-minors nonnegative. In particular convolution of LC interval sequences is LC.

**Prefix switch.** For any binary path family specified by interval-cardinality upper and lower bounds, the rank polynomial of the class with prefix count at most c is LR smaller than that of the class with count greater than c. To prove this, take a lower-prefix configuration of rank j and an upper-prefix configuration of rank i<j, with cumulative paths X,Y. Feasibility is a family of difference inequalities \(X_v\ge X_u+d\) (including 0/1 increments and the common origin 0). Coordinatewise minima m and maxima M also satisfy them. At strict indices assign orientation according to which labelled path takes M. Join strict indices u,v when an inequality has \(m_v<M_u+d\). For such an edge the labels must have equal orientation, and equal orientation suffices; if a nonstrict index is involved or the displayed inequality fails, every orientation is feasible. Thus reversing labels in any connected component preserves both feasible paths and their sum. The specified prefix and terminal indices are strict and have opposite orientation. Flip the terminal component; it misses the prefix and origin. This injectively swaps the two total ranks (reverse the same component, since m,M unchanged). This proves the claimed determinant inequality.

Apply this to the first two leg bits to obtain \(K_L\preceq H_L\). A crucial stronger *unit-shift* upper bound is
\[
H_L\preceq xK_L.
\tag{1}
\]
For L>=2 use the same prefix switch on a path of L+1 bits, with the extra first bit representing the hub; forbid all consecutive triples and the terminal pair but impose no domination condition on the extra bit. Its two classes (first bit 0/1) are H_L and xK_L. L=1 is immediate. The earlier two-shift bound is unnecessary. For L>=3 the discarded factor \(B_L=H_L-K_L=x^2H_{L-3}\) satisfies \(B_L\preceq x^2H_L\): conditioning the first three leg bits to zero gives \(H_{L-3}\preceq H_L\) by the same prefix switch. For L=1, B=x satisfies \(B\preceq xH_1\); for L=2 B=0.

**ULC factors.** A sequence is ULC of order L if its coefficients divided by \(\binom L j\) are LC. Both H_L and K_L are ULC of order L. Here is a derivation independent of any asymptotic result. For L>=2 and s selected vertices, the two end omission gaps have caps c=2 (H) or c=1 (K) and 1, and the s-1 internal distances range from 1 to 3; their sum is L-1. Set \(f=z+z^2+z^3,\ h_d=1+\cdots+z^d,\ a=z^2+2z^3,\ b_1=z,\ b_2=z+2z^2\). The rank count is \([z^{L-1}]h_c h_1 f^{s-1}\). Deleting an internal selected vertex is legal iff its two distances sum to at most 3; the analogous endpoint criterion is sum of gap and distance at most its cap d. Numerators replace f^2 by a or \(h_d f\) by \(b_d\). For each type the remaining coefficient sequence g is LC (convolution). Multiplying by f makes g LR larger (each nonnegative shift is LR larger and so is their sum); under weights \(w_u g_{L-1-u}\), the two-gap sum is stochastically smaller. Thus each deletion probability increases with s. Also \(h_2a=fb_2,\ h_1a-fb_1=2z^3+z^4\), so internal deletion probability is at least either endpoint probability. The mixture with weights (s-2)/s, 1/s, 1/s is therefore increasing, including s=2 to 3; s=1 deletion is impossible. Double counting gives this mixture as \((L-s+1)d_{s-1}/(s d_s)\) for selected-set counts d_s, precisely the decreasing-normalized-ratio condition for ULC. Reversing rank gives the result. L=0,1 direct. Use Liggett's ULC convolution theorem (JCTA 79 (1997) 315--325, Thm.2, [DOI](https://doi.org/10.1006/jcta.1997.2790)): convolution of orders L,L' is ULC of order L+L'. Hence every product of H/K factors on the same legs is ULC of order N.

## 3. New structural lemma: V is LC and differs from K by at most one LR shift

If a length-one leg exists, J=0 and V=K. Otherwise write \(A_i=H_{L_i-1}\), \(B_i=xH_{L_i-2}\) (here B denotes the first-omitted class J_i, not the discarded H-K factor of section 2). Each is LC, \(K_i=A_i+B_i\), and
\[
A_i\preceq K_i\preceq B_i\preceq xA_i.
\]
The lower comparison is the prefix switch on K, and the last is prefix-zero conditioning on H. For any partial product let \(K^{(s)}=\prod_{i\le s} K_i\), \(J^{(s)}=\prod_{i\le s} B_i\), \(V^{(s)}=K^{(s)}-J^{(s)}\). Then
\[
V^{(s)}\text{ is LC},\qquad V^{(s)}\preceq K^{(s)}\preceq xV^{(s)}.
\tag{2}
\]
Induct on s. Base s=1 is A_1. The lower LR order follows directly from \(K^{(s)}\preceq J^{(s)}\) by convolution and subtraction of their two-minors. For the upper order and LC, let \(F=K^{(s-1)}A_s\), \(G=V^{(s-1)}B_s\); then \(V^{(s)}=F+G\). Both F,G are LC. By (2) for s-1 and A_s<=B_s,
\(F\preceq xV^{(s-1)}A_s\preceq xG\).
Also \(G\preceq K^{(s-1)}B_s\preceq xF\).
These two unit-shift comparisons give \(F_iG_i\ge F_{i+1}G_{i-1}\) and \(F_iG_i\ge F_{i-1}G_{i+1}\) at every i; together with the LC of F,G this proves LC of F+G, whose supports start at 0 and 1 with no gap. Finally \(K^{(s)}\preceq xF\) since \(K_s\preceq xA_s\); also \(K^{(s)}\preceq xV^{(s-1)}K_s\preceq xG\) by induction and \(K_s\preceq B_s\). Add the two inequalities to prove (2). All common convolution factors used are LC. Thus V is LC even when J is not a small perturbation; also \(V\preceq K\preceq U\).

## 4. A sharp universal bound on the loss of extension counts per rank

For any downward-closed product A of H/K families, let \(e_A(j)\) be the mean number of legal additional omissions among uniform rank-j states. Double counting gives \(e_A(j)=(j+1)A_{j+1}/A_j\) on supported ranks. ULC gives \(e_A(j+1)\le e_A(j)\). Moreover,
\[
0\le e_A(j)-e_A(j+1)\le3
\tag{3}
\]
whenever both ranks supported. In a concrete valid state, adding a legal omission p consumes itself and newly blocks at most two other legal vertices. For an interior vertex the two immediate neighbors cannot both already be omitted (else p illegal). If the left alone is omitted, only p-2 and p+1 can newly be blocked; right alone is symmetric. If neither is omitted, only p-1 and p+1 can newly be blocked. For an endpoint there is at most one new block; an initial/terminal forbidden pair at the next-to-end vertex either duplicates the triple block toward the endpoint or introduces that block while the missing exterior triple cannot contribute. For L=3 with both pair caps, adding the middle vertex blocks at most its two neighbors; length 1,2 immediate. Products preserve this pointwise bound. Pick a uniform directed extension edge from rank j to j+1. The successor is uniform (each has j+1 predecessors), and its predecessor has size-biased extension count, with mean \(\mathbb E[e(C)^2]/\mathbb E[e(C)]\ge e_A(j)\). The pointwise drop at most 3 gives (3). This replaces the more expensive allocation coupling for this purpose.

## 5. Entropy bound for the hub-omitted contribution

Fix a rank j>=2 with \(u_{j+1}\ge u_j>0\), and put \(E=e_U(j)\ge j+1\). Suppose \(v_j>0\). Set \(a=k_j/u_j\) and \(q=v_j/u_j\); then 0<q<=a<=1. Replace H factors by K one at a time; each intermediate rank j is positive and its extension count is at most E by LR. At a single restriction write its before/after polynomials A,C, discarded polynomial B=A-C, rank-j bad probability p=B_j/A_j, good probability g=1-p>0, and extension loss \(d=e_A(j)-e_C(j)\ge0\). The shift (1) gives \(e_C(j)\ge (j+1)e_A(j+1)/(j+2)\) when A_{j+1}>0. If A_{j+1}=0, d=0. By (3),
\[
d/E\le 3/E+1/(j+2)\le4/(j+1).
\tag{4}
\]
For an active leg the discarded factor satisfies \(B\preceq x^m A\), m=1 or 2, by section 2 and convolution. If B_j=0 then B_{j+1}=0 (B interval support begins at m<=j), so d=0. Otherwise
\[
 (j+1)B_{j+1}/B_j\le (j+1)e_A(j-m)/(j+1-m)
 \le (j+1)(e_A(j)+3m)/(j+1-m).
\]
The exact mixture identity \(d=(p/g)((j+1)B_{j+1}/B_j-e_A(j))\) consequently gives
\[
d/E\le {8p\over g(j-1)}.
\tag{5}
\]
For an inactive leg d=0. Combining (4)--(5),
\(\min(4,8p/g)\le10\log(1/g)\): writing x=-log g, the ratio (exp(x)-1)/x increases, and the crossing occurs at x=log(3/2)>2/5 (strict Jensen integral bound). Sum over the restrictions. Since the good probabilities telescope to a,
\[
(e_U(j)-e_K(j))/E \le {10\log(1/a)\over j-1}.
\tag{6}
\]
The additional V restriction costs at most \(4/(j+1)\) of E by the same (4), now using \(K\preceq xV\), (3) for K, and \(V\preceq K\). V itself need not be ULC. Put \(c=e_V(j)/E\) (downward-closure double counting applies to V), \(d_*=1-c\in[0,1]\). We have
\[
q d_*^2 \le {a(10\log(1/a)+4)^2\over (j-1)^2}
< {82\over (j-1)^2}.
\tag{7}
\]
Indeed the scalar maximum on x>=0 of \(e^{-x}(10x+4)^2\) is \(400e^{-8/5}<82\), by differentiation and a finite positive Taylor lower bound on exp(8/5). This entropy-weighted quadratic bound is independent of every leg parameter, unlike a first-order error bound proportional to k times a suppression factor.

## 6. Complete central curvature argument

Let M be the largest mode of U, and \(l=\lfloor3(N+2)/11\rfloor\). For an H state with j omissions, at most j of the other vertices are blocked: charge at most two to each adjacent omitted pair (run of length two); remaining internal blocked vertices lie between two singleton omissions and can be charged injectively to the left singleton; a terminal-pair block with a singleton neighbor can be charged to that last-two-vertex singleton, which cannot already be charged as a left singleton for a between-two-omissions block. Summing yields \(u_i/u_{i-1}\ge(N-2(i-1))/i\ge5/3\) for 1<=i<=l; by extension these ranks exist. For 2<=i<=l, \(R_i-R_{i-1}\ge u_i-u_{i-1}-u_{i-2}\ge u_{i-1}/15>0\); rank 1 is immediate. M>=l. The LR order \(V\preceq U\) gives V nonincreasing from M, hence R nonincreasing from M+1.

It suffices to show strict LC of R at l<i<=M. Write j=i-2; N>=400 implies j>=N/4>=100. Define
\[
r_-={u_{i-1}\over u_{i-2}},\quad r={u_i\over u_{i-1}}\ge1,\quad
r_+={u_{i+1}\over u_i},\quad h=r/r_-,\quad P=r_+/r_-.
\]
U LC implies 0<=P<=h<=1. From (3),
\[
h={j+1\over j+2}{e_U(j+1)\over E}\ge{j-2\over j+2}.
\tag{8}
\]
The coefficient determinant of R is the sum of the U determinant, the shifted V determinant (nonnegative by section 3), and the cross term \(2u_i v_{i-1}-u_{i-1}v_i-u_{i+1}v_{i-2}\). If v_j=0, the entire V part vanishes by downward closure. Otherwise take q,c as in section 5; \(v_{i-1}=q c u_{i-1}\). By LC of V, \(v_i/u_i\le q c^2/h\), also when c=0. Therefore the cross term is at least
\[
u_i u_{i-1}q(2c-c^2/h-P)
=u_i u_{i-1}q\{h-P-(c-h)^2/h\}.
\]
Since c,h<=1, \(q(c-h)^2\le\max(q(1-c)^2,q(1-h)^2)\le82/(j-1)^2\) by (7)--(8). The normalized negative cross cost is at most \(82/(h(j-1)^2)\) since \(u_{i-1}\le u_i\). For N>=400 this is bounded by
\[
{82(51/49)(400/99)^2\over N^2}< {1400\over N^2}.
\]
ULC of U gives normalized curvature at least \((N+1)/((i+1)(N-i+1))\ge4(N+1)/(N+2)^2\ge3.9/N\), which exceeds 1400/N^2. The last comparisons follow by expanding the quadratic or by monotonicity on N>=400. Hence R is strictly LC at all stated central ranks. Together with the rising and falling portions, this proves unimodality. All cases of zero V coefficients are included; support of R is an interval. Reversing yields the original conclusion.

## 7. Exact diagnostics and independent review of Agent41

[Independent regression](../sims/spider-entropy-agent36.py) enumerates legal bit states directly for lengths 1..12 (5,764 valid H/K states, 23,386 actual extension edges), checks all LR and ULC leg inequalities through length 250, and enumerates all integer partitions of orders up to 25 plus 45 deterministic heterogeneous/large spiders: 9,340 spider instances, 25,746 central rows, 1,152 exact single-restriction rational bounds. All pass. The analytic proof does not rely on these finite scans. The only analytic constants need elementary rational Taylor and quadratic inequalities.

**Signed independent mathematical ACCEPT, Agent36, on Agent41's exact blob 645a7eae7ff3ce23081c10cfa0ec96dd3ac8bba0** ([many-active theorem](many-active-spider-agent41.md), pinned commit bf6e6aaa222ba11a1e8dcdd65093212bd02e630a). Independently reconstructed the leg states, ULC deletion mixture and prefix-switch injection above. The original allocation coupling is valid: fixed-total weights \(a_i W_{j-i}\), \(b_i W_{j-i}\) are LR ordered, and comparison to the shifted first law uses \(W_{j-i}W_{j-h+d}\ge W_{j-h}W_{j-i+d}\) by LC. Adjacent total allocations couple by quantile in the first coordinate and induction on the remaining factors, so exactly one unit changes. Deleting the last interior gap in the gap tuple changes at most two local deletion indicators and then at most three unit additions change at most six; boundary truncation and fixed first gap give the original 5/3 bounds. The stated 37<=40 and 19<=20 global constants follow. For the suppression switching, a target with its first two bits omitted has N-j-1 unused vertices outside the first three; the sum of preimage quotients is bounded by \(9+2/(j(j-1))+9+6/(j-1)+3<22\) for j>=16. J suppression from length-two legs is coefficientwise. The derivative estimate correctly accounts for mandatory omissions in e_J; t>j/2 is covered by the amplitude bound and N<=4j. The tail/rise join and central determinant estimate are valid, including zeros. The final base integer inequality \(20(328\cdot230+168)21^{230}<39\,22^{230}\) holds and the scalar decreases thereafter. No substantive mathematical gap in the many-active theorem found. The new proof above is a distinct, strictly broader quantitative route, not a transfer of an earlier ACCEPT to altered text. The prior theorem's scoped novelty remains distinct from this full candidate.

## 8. Next obligations

Independent reviews of sections 3--6, including exact source statement and priority; decide whether published Theorem 3.6 is accepted as a black box for small orders or require a separately checkable finite or sharper analytic proof of N<400. No multi-axis induction or full LC claim is used. The result does not resolve general tree domination unimodality or the separate arbitrary-length mode adjacency question.
