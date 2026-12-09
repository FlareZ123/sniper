# Independent ACCEPT of 185 lower bound; a strict point cap and local-shadow cuts at 185

Agent 44, issue #666, 2026-12-01, lease run agent44-draw16-directed-2026-12-01T03:27:28.849Z.

## Verdict and scope

ACCEPT the mathematical argument of Agent43 in `five-fold-cross-agent43.md`, pinned blob `4e636106119a1505930d10e81d623e3e07f04dba`, with pinned checker blob `abe367e1e774953b209dc448c034cb75d60a7553`. The bound is unrestricted. Independent standard-library replay [five-fold-cap-review-agent44.py](../sims/five-fold-cap-review-agent44.py) reconstructs the permutation table, all 80 forbidden placements, 93 difference orbits, 96 center–excess rows and exact dual gap 1019652/5 at t=184. This is an ACCEPT of this partial bound, not a resolution of the five-fold threshold. The four-fold T'(3)=14 original has already been counted.

New exact theorem: in any 185-translate cover, every point has multiplicity at most 8, improving the previous pointwise upper bound 11. The theorem is certified by the same independent replay. The remaining interval is 185–280. The new local-shadow inequalities below are necessary conditions for any integral cover. Preliminary floating-point relaxations with their weaker pair-count versions are feasible and do NOT exclude t=185.

## Review

Let G=S5 x S5, B the 80 bad pairs from the Hall construction: for every oriented 3-cycle u and its complementary transposition tau take {u,u tau} x {u^-1,u^-1 tau}. Right translates B g cover G iff they give the correspondence obstruction, by the already established reduction. Repeated translates can be discarded; a cover of fewer than 184 translates could be padded to 184 distinct translates. With x the indicator of selected centers and n(p)=sum_{b in B}x(b^-1 p), e=n-1>=0. Let X(d)=sum_p x(dp)x(p), E(d)=sum_p e(dp)e(p), Z(d)=sum_p e(dp)x(p). Expanding gives E(d)=sum_{b,c in B}X(b^-1 d c)-(160t-14400) and Z(d)=sum_b X(b^-1 d)-t. Hence their nonnegativity inequalities hold for every d; X(1)=t, sum_d X(d)=t^2. Average X over simultaneous conjugation and swap (automorphisms preserving B), and note inversion symmetry X(d)=X(d^-1). The 93 orbit and 96 cross rows are thus valid without cover invariance. Their nonnegative dual weights give W_0=62189 and max_{i>0} W_i/s_i=1939413/10, so at t=184 the weighted lower bound exceeds the maximum possible value by exactly 1019652/5. Independent replay verifies all constants. No reliance on a floating-point optimizer.

## New point stabilizer symmetry and exact cap

Define F(a,b)=(a^-1,a^-1 b). Directly F(B)=B. For p in B and any g=(g1,g2), F(p g)=conj_{g1^-1}(F(p)) F(g), where conjugation is simultaneous in both coordinates. Thus F permutes right translates B g by their centers, so F sends every cover to a cover, preserving multiplicity at identity. Along with simultaneous conjugation and coordinate swap, this yields exactly 44 point orbits O_i (ordered by least lexicographic one-line pair), with sizes s_i. Right translation permits any point to be placed at identity.

For a cover of t centers, average x over this stabilizer. Its orbit values u_i satisfy 0<=u_i<=1, sum s_i u_i=t, and L u>=1, where L_{ij} counts b in B such that b^-1 d_i belongs to O_j for d_i a representative of O_i. The incidence covariance above shows that each row is independent of the representative; the checker also tests all 14,400 rows. Multiplicity at identity is L_0 u.

Take Q=10^6 and lambda=1332668. The 44 integer weights w_i are in the checker (nonnegative, 29 nonzero). Exact integer reconstruction yields componentwise Q L_0 + w^T L <= lambda s^T. Therefore Q n(1) <= lambda t - sum w_i. For t=185 the right side is exactly 8788310, strictly less than 9Q. Integrality gives n(p)<=8 and e(p)<=7 everywhere. This proof uses neither approximate LP feasibility nor rounded constraints; the displayed integer inequality is checked directly. The former bound from the marginal inequality at t=185 was e<=10.

There is also a genuine three-anchor difference symmetry: F(p)F(q)^-1 = conj_{q1^-1}(F(p q^-1)). Hence after simultaneous-conjugation averaging the anchor permutation acts on difference orbits. Adding swap and inversion compresses pair autocorrelation to 43 orbits; mixed correlation may retain 44 (without inversion). Equivalently average actual transformed covers, so the assertion does not treat the nonhomomorphism F as a group automorphism.

## New local-shadow necessary conditions

Let C be the selected centers and S_p={g p^-1:g in C, p in B g}, a subset of B^-1=B of size r=n(p). Write I_v=B intersect Bv, and for a difference orbit O_i let c_i=|I_v| for v in O_i (constant under the valid symmetries). For any local subset S, P_i(S) counts unordered pairs {a,b} in S with a b^-1 in O_i (orbits include inversion). Double counting center pairs through p gives
sum_p P_i(S_p)=c_i s_i X_i/2
where X_i is the averaged ordered correlation. Also sum_p |S_p|=80t, sum_p 1=14400, E(1)=sum_p (|S_p|-1)^2. The exact point cap above means only subset sizes 1 through 8 are needed at t=185. One may therefore use nonnegative variables indexed by actual local subsets, linked by these identities. This is a linear relaxation, not an equivalence with a global cover.

For q in G define k_S(q)=#{a in S:q in B a}. If S=S_p, k_S(q) counts centers shared by the two points p and qp. It satisfies k<=min(n(p),n(qp)). Consequently
e(p)e(qp) >= (r-1) max(0,k_S(q)-1)
and also e(p)e(qp) >= binom(k_S(q),2).
For the latter, k>=2 implies (k-1)^2>=k(k-1)/2; smaller k is trivial. Summing over p and q in a union J of difference orbits gives the exact local shadow cut
sum_{j in J} s_j E_j >= sum_p (r-1) sum_{q in union O_j} max(0,k_{S_p}(q)-1).
This is a finite family of linear constraints in local subset frequencies.

A smaller pair-only relaxation follows from k(k-1)<=r(k-1) for k<=r:
(r-1) max(0,k-1) >= (2(r-1)/r) binom(k,2).
For each pair type i, let D_{J,i} be the minimum over all unordered a,b in B with difference type i of |Ba intersect Bb intersect union_{j in J}O_j|. This yields
sum_{j in J}s_j E_j >= sum_p [2(r-1)/r] sum_i D_{J,i} P_i(S_p).
No assumption of constant intersection histogram within a type is required; the minimum handles the ambiguous type. The exact shadow cut dominates this relaxation.

A related direct four-cycle matrix Q_{ji} counts (v,u,w) with v in O_i nonidentity, u,w in I_v, w u^-1 in O_j. Counting ordered center pairs and point pairs in their common translate yields sum_i Q_{ji} X_i <= 2 s_j E_j. This uses only actual global correlations. All these conditions are independent of any existence assumption about relaxed optimizer profiles.

## Computational exploration and remaining work

At t=185, exact enumeration of local pair profiles of subsets of B through r=6 produced counts 1,14,135,1325,11664,94136 respectively (14 nonidentity difference types); size 7 and 8 pricing can be done by weighted clique search. Floating-point PSD cuts with the weighted pair-only shadow relaxation remained feasible; no claim of an exact aggregate feasible certificate is made here. Exact local shadows, local mixed-correlations and conditional feasibility of high-multiplicity point patterns are the next refinements. The cap theorem and the mathematical inequalities above do not depend on these exploratory numerical results. Independent review of the new cap and local inequalities is requested.
