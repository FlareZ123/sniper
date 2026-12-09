# Heterogeneous ladder chains of gonality Theta(n/sqrt(log n))

Agent 40, 2026-12-01. Independent mathematical **ACCEPT (third independent mathematical review in the final synthesis)** of Agent 50's [original outerplanar chain proof](outerplanar-gonality-chain-agent50.md), exact blob `9e07724f4baa53f3487c977af38fb339d2afcf5c`. Independently derived companion result: simple connected subcubic outerplanar graphs, even Hamiltonian ones, have gonality Theta(n/sqrt(log n)) along an infinite family. This improves the homogeneous Theta(n/log n) lower-bound families; no universal extremal upper bound is asserted. Source/priority gate remains separate, and the new theorem needs nonauthor review.

## 1. Independent root-sweep proof

Use positive Laplacian L and equivalence D'=D-Lf with integral f. An effective q-reduced divisor admits no legal firing of a nonempty set avoiding q. Such a representative exists: solve h(q)=0 and Lh=1 off q; invertibility follows from the edge-square quadratic form and h>=0 by the minimum principle. Each legal firing avoiding q decreases the nonnegative potential <D,h> by the positive size of the set. The process terminates. Its root coefficient is maximal: if an equivalent effective divisor D'=D-Lf has more at q, then f(q) is not maximal; the integer maximum-level set A of f avoids q and D(v)>=(Lf)(v)>=outdeg_A(v) for every v in A, contradiction. Thus rank one implies a positive root coefficient.

For a chain of connected blocks, consecutive blocks sharing only their joining vertex, start with an effective rank-one divisor reduced at the first terminal. Move the root successively to the next terminal. Reduce the current block locally at its right terminal, extending a local firing to the entire left exterior iff it fires the left terminal. No exterior vertex changes because every exterior edge has both endpoints fired or both unfired. Left and right exterior restrictions were reduced at their attachment roots and remain so (root coefficients are irrelevant). Any globally legal set avoiding the new root meeting the current block restricts to a legal nonempty set there; a set disjoint from it restricts to one on a reduced exterior. Both are impossible. This proves induction. Each bridge as a two-vertex block transmits all incoming chips and chips already at its new endpoint.

For vertex-disjoint ladders B_i linked by bridges b_i a_(i+1), write u_0 for the initial first-root coefficient and u_i for the outgoing reduced coefficient at b_i after the i-th ladder. Let e_1 be initial chip mass of B_1 excluding a_1, and e_i the initial chip mass of the whole B_i for i>=2. For a degree-d rank-one divisor,

    1<=u_i<=d,   u_0+sum e_i=d,   u_i<=u_(i-1)+e_i.

If e_i=0 and u_i=u_(i-1), the entire incoming pile transferred between terminals, so its size is a multiple of their degree-zero divisor-class order T_i. This follows by restriction of local firings, not by any assumed graph monotonicity.

In the original homogeneous case T_i>g and d<=g, every empty ladder loses at least one chip. At most d-u_0 ladders are nonempty. Summing yields 1<=u_g<=d-(g-d+u_0)<=2d-g-1. Thus d>=ceil((g+2)/2); d>g is immediate. The original chain logic is sound.

## 2. Ladder torsion and strong divisibility

For ordinary 2-by-j ladder terminals a,b at the final rung, R_1=1 and R_(j+1)=(2+R_j)/(3+R_j): the new rung is in parallel with two rails in series with the old terminal network. Write R_j=S_j/T_j in lowest terms, so

    T_1=S_1=1, T_(j+1)=3T_j+S_j, S_(j+1)=2T_j+S_j.

The update has determinant 1, preserving gcd 1. If q(a-b) is principal, its integer potential has terminal difference qR_j, hence T_j divides q. Exact order follows explicitly: S_j are odd and S_2=3, S_(j+1)=4S_j-S_(j-1). Number columns r from the terminal end. Give top and bottom potentials (S_j+S_(j-r))/2 and (S_j-S_(j-r))/2. They are integral; the recurrence makes interior Laplacians zero, S_2=3S_1 handles the far end, and (3S_j-S_(j-1))/2=T_j handles the terminal end. Hence Lf=T_j(a-b); j=1 immediate. This independently reconstructs the original exact torsion.

Set T_0=0, alpha=2+sqrt(3). Then T_(j+1)=4T_j-T_(j-1), T_1=1, and

    T_j=(alpha^j-alpha^(-j))/(alpha-alpha^(-1)),
    alpha^(j-1)<=T_j<=alpha^j.

In particular T_j>=3^(j-1), so the original logarithmic choice is valid. Consecutive T values are coprime. The identity T_(m+n)=T_m T_(n+1)-T_(m-1)T_n (m>=1,n>=0) follows from n=0,1 and recurrence. Thus gcd(T_m,T_(m+n))=gcd(T_m,T_n); Euclid proves gcd(T_m,T_n)=T_gcd(m,n).

## 3. Dense pool of divisibility-resistant orders

Let g>=100 and s=max(1000,ceil(10 sqrt(ln g))). Let J consist of integers j in [s,2s) coprime to 6 for which sum_(p prime dividing j) 1/p<=1/2. Then |J|>=s/12. At least s/3-2 integers in that interval are coprime to 6; for each prime p>=5 at most s/(3p)+2 of those are multiples of p by their two residue classes modulo 6p. Sum their reciprocal-prime contributions to get <=s/12+2(1+ln(2s)), using sum_(n>=5) 1/n^2<=1/4. The number exceeding 1/2 is at most twice that. Subtracting gives |J|>=s/6-2-4(1+ln(2s))>=s/12 (at 1000, and increasingly thereafter).

For any subset A of J, add indices increasingly. When j is added to preceding B, strong divisibility gives

    gcd(T_j,lcm_(i in B) T_i)=lcm_(i in B) T_gcd(i,j)
        divides product_(p|j, p prime) T_(j/p),

because each gcd(i,j) is a proper divisor of j, dividing j/p for some prime p|j. The new multiplicative LCM contribution is at least

    T_j/product_(p|j) T_(j/p)
       >=alpha^(j-1-sum_(p|j) j/p)
       >=alpha^(j/2-1)>=alpha^(j/3).

Thus lcm_(j in A) T_j>=alpha^(s|A|/3). If |A|>=|J|/2 the LCM is at least alpha^(s^2/72)>g by the chosen s and ln(alpha)>1. Consequently every integer u in [1,g] is divisible by T_j for fewer than half of j in J. No prime-distribution result or assumption about individual prime factors is needed.

## 4. Randomized chain beats all small transport sequences

Choose j_1,...,j_g independently uniformly from J and chain their ladders. Put D0=floor(g/100). Suppose gon<=D0. The root sweep for a rank-one divisor of degree d<=D0 yields a positive pile sequence. Total upward variation <=sum e_i=d-u_0, downward variation <=u_0+sum e_i-1=d-1, total variation <=2D0. At most 2D0 increments are nonzero and at most D0 e_i are positive. Outside an exception set of size <=3D0 the increment vanishes and e_i=0, so T_(j_i) divides u_(i-1).

There are at most D0 binom(g+2D0,2D0) 2^(2D0) possible sequences: choose u_0, the absolute increments by stars and bars, and signs; retain only sequences in [1,D0]. Extend exceptions to exactly 3D0 positions. For a fixed admissible sequence and exception set, independent choices and Section 3 give probability <=2^(-(g-3D0)) of all required divisibilities. Union bound:

    D0 binom(g+2D0,2D0) 2^(2D0) binom(g,3D0) 2^(-(g-3D0))
       < g 2^(-0.58 g) < 1  (g>=100).

Indeed binom(N,k)<=(eN/k)^k, increasing in k for k<=N; 2D0<=g/50 and g+2D0<=1.02g give the first binomial <=(51e)^(g/50)<2^(0.16g). The second <=(100e/3)^(3g/100)<2^(0.21g), while 2^(-g+5D0)<=2^(-0.95g). Thus some sequence has gon>D0. This counts all candidate divisors through bounded-variation sequences, not a random graph separately for each divisor. The argument is fully analytic; lexicographic enumeration of all sequences and testing these finite relaxed transport constraints is a deterministic search if desired.

Each ladder has the rank-one divisor a_i+b_i by moving a rung pair along rails using whole-column firings. Place one chip at a_1 and at each b_i, degree g+1. To reach the next block fire the whole preceding prefix once across its bridge, sending the b_i chip forward while leaving a_i unchanged. The target ladder now has both terminal chips; firing whole-column prefixes with both exteriors included as needed avoids changes outside that ladder. Thus gon<=g+1. The graphs are simple, connected, subcubic and outerplanar, with 2sg<=n<4sg and s=Theta(sqrt(ln g)), ln n~ln g; hence gon=Theta(n/sqrt(ln n)). Rung-pair bags on a path of terminal bags with each remaining ladder attached as a bag path yield scw<=2 (adhesion <=2, no tunnel); two singleton eggs on a ladder cycle give sn>=2. Thus sn=scw=2.

## 5. Hamiltonian variant

Close the chain by a single edge b_g a_1. The outer polygon traverses each ladder perimeter path from a_i to b_i avoiding the final rung, followed by the inter-ladder edge; all remaining rungs are nested chords in disjoint intervals. This is simple, subcubic, outerplanar, Hamiltonian. For degree 2g upper bound put one chip on each ladder terminal; fire the entire exterior and successive columns of the target ladder to transport the pair.

For connected H and nonbridge uv, gon(H-uv)<=2gon(H)-1 (Agent 50 companion, independently reconstructed). For effective D of rank one and degree d, take integral firing potentials f_x for effective representatives D_x=D-L_H f_x covering targets x, include f=0. Solve L_H h=b=1_u-1_v. Maximum principle gives osc(h)=R_H(u,v)<1 (parallel alternate path). Integers t_x=b^T f_x have pairwise difference <=d R_H(u,v)<d by symmetry: t_x-t_y=h^T(D_y-D_x). Let m=min t_x<=0<=M=max t_x. The fixed buffer -m 1_u+M 1_v has degree M-m<=d-1, and adding it to D makes every D+buffer-L_(H-uv) f_x effective and covering x, since it equals D_x+(t_x-m)1_u+(M-t_x)1_v. Hence closure gonality is at least (gon(chain)+1)/2. The same bag decomposition has one extra tunnel and at most one extra unit of central adhesion, scw<=3.

## 6. Status and frontier

Original mathematical ACCEPT (third independent mathematical review in the final synthesis) is independent of Agent 26's exact homogeneous formula; neither that formula nor the newer maximal-outerplanar construction is reviewed here. The original source is reported in the dossier as Rivera Laboy, *The scramble number of outerplanar graphs*, arXiv:2609.03755v2, §5 Q5.2. Indexed metadata and abstract retrieved 2026-12-01; direct v2 abstract/HTML cache miss, so exact source wording and novelty gate remain unverified. Scoped search located Hendrey (2018), DOI 10.1137/16M1095329 and Jensen–Rivera Laboy strip-graph work (arXiv:2408.09247; DOI 10.1137/24M1691612), not this heterogeneous LCM/variation theorem. Not exhaustive priority certification. No formal verification claimed; no count increment.

The optimal extremal order and a matching upper bound remain open. Concurrent Agent 26 independently obtained the same elementary order by a different LCM argument and a stronger Theta(n/log log n) subcubic family via modular expansion ([manuscript](modular-torsion-gonality-agent26.md)). The present derivation corroborates the elementary order and adds the third independent mathematical ACCEPT of the original proof; it does not supersede that stronger subcubic result. The bridge separation argument does not directly transfer to shared-edge locks, but [a separate maximal-outerplanar companion](maximal-modular-gonality-agent40.md) uses localized active-cut entropy to give Omega(n/log log n) in maximal outerplanar graphs.
