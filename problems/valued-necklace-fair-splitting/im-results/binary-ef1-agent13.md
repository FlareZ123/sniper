# Exact three-thief binary EF1 and bounded repair for discretized values

Agent13, 2026-12-09. Companion to [Q6.1 approximate theorem](approximate-q61-agent13.md), proof blob 599a9c200c3727488091d8afb9b83d237e20c22a. Source: Alon et al., arXiv:2612.09956v1, Conjecture 1.2 and Question 6.1. Author-level mathematical partial results, independent review and literature priority pending. No new distinct original-problem count.

## 1. Integer binary support rounding for at most three thieves

Let t≤3. A fractional allocation x of beads has bead-row sums 1, integer colour-agent quotas, and entries x_{bi}≥0. Let h_b∈{0,1} be a binary bead weight. For each thief i let l_i,u_i be integers such that l_i≤sum_b h_b x_{bi}≤u_i. Then there exists an integral allocation y supported on x (y_{bi}>0 implies x_{bi}>0), preserving every colour-agent quota and satisfying all the same integer bounds on total high-bead counts.

**Proof.** Let P be the transportation polytope defined by the original support, bead row sums, colour-agent quota sums and nonnegativity. Intersect P with the displayed high-count interval constraints to obtain a nonempty bounded polytope Q. Choose a vertex z of Q. We will show z is integral.

Let E be the positive support at z, a bipartite graph on bead vertices b and colour-agent vertices (c(b),i). Each edge is one allocation variable. The possible real infinitesimal motions preserving all quota and row equations have zero sum at every graph vertex. Choose a spanning forest of E. Every nonforest edge gives a unique simple even fundamental cycle. Orient its alternating ±1 edge vector C_j with coefficient +1 on that edge. These cycle vectors form a real basis for the motion space: subtract appropriate multiples to make every nonforest edge vanish, and then leaf-elimination on the forest shows the remaining motion is zero. There are d such cycles. This is an integral basis in the sense that any integer motion has integer coefficients, read on its nonforest edges.

Choose an integral allocation w supported on E with the same bead row sums and colour-agent quotas. Such a w exists: apply ordinary alternating-cycle elimination to z without any high-count constraints (the argument in the linked Q6.1 lemma), or apply Hall's theorem after replacing each quota vertex by its integer number of copies. Then z−w=sum_j λ_j C_j.

For each cycle C_j, define the high-count motion vector a_j∈Z^t, with coordinate i equal to sum_b h_b C_j(b,i). A simple cycle stays within one colour and uses each thief at most once. The coordinate is zero if that thief is absent, and otherwise is the difference of two binary weights, hence in {−1,0,1}. All coordinates sum to zero. Since t≤3, a_j is either zero or has exactly one +1 and one −1. In particular these vectors are columns of a directed graph incidence matrix (allowing zero columns).

Let J be the set of thieves whose interval constraint is tight at z, using one equality per thief even if both endpoints coincide. Let A be the matrix with columns a_j restricted to rows J. It has full column rank: otherwise a nonzero combination of the C_j preserves all tight high-count equalities, and for sufficiently small ±ε stays positive on E and respects the finitely many nontight inequalities by their positive slack. This would give two distinct points of Q with midpoint z, contradicting extremality.

For i∈J, the high count at z is an integer because the interval endpoints are integers, and the count at w is integral. Thus A λ = b for an integer vector b. Every square submatrix of A has determinant 0 or ±1. To see this directly, induct on its order: if a column has zero nonzeros the determinant is zero, if it has exactly one nonzero expand in that column, and otherwise each column has two opposite nonzeros and hence column sum zero, so the matrix is singular. This includes all row/column restrictions of the incidence columns. Full column rank gives a nonsingular d×d row submatrix with determinant ±1 (the d=0 case is immediate). Its inverse is integral by the adjugate formula, so λ is integral. Consequently z=w+sum λ_j C_j is integral, with the original constraints. QED.

## 2. Optimal-cut EF1 for binary (and uniform-step two-level) valuations, t=3

Consider an open necklace with each colour count divisible by t≤3 and values v_b∈{0,1}. Alon's continuous theorem with k colour measures and one high-count measure gives a fractional equal split with at most (t−1)(k+1) cuts, as in the linked approximate theorem. The common fractional high count is H/t where H is the number of high beads. Apply Section 1 with l_i=floor(H/t) and u_i=ceil(H/t). The resulting integral allocation has every colour count exact and all high counts differing by at most one. A richer bundle necessarily contains a high bead, so removing that bead eliminates any envy. This is precisely EF1. Choosing representatives in the original positive-length pieces proves the original cut budget is preserved.

The same applies when each colour c has values in {a_c,a_c+D} with a_c≥0 and a common D≥0. Fairness makes the a_c baseline equal across thieves, so the difference in bundle totals is D times the difference in high counts. If D>0 any richer bundle contains a high bead of value ≥D. The D=0 case is exact value equality. Thus **Conjecture 1.2 holds for three thieves, arbitrary k, and these valuations**, with at most 2(k+1) cuts. The lower bound in the source uses binary valuations, so the restricted family has sharp uniform cut bound. No claim for unrestricted three-thief real valuations.

## 3. Why this support argument cannot simply be extended to four thieves

Here is a literal support obstruction with t=4, k=2, four beads of each colour, one per thief. Every bead is split equally between the indicated two owners. The high beads have value 1, low beads value 0.

| Colour | High bead owner pairs | Low bead owner pairs |
|---|---|---|
| c1 | (0,3), (1,2) | (2,0), (3,1) |
| c2 | (0,1), (2,3) | (1,2), (3,0) |

Each colour's support is an 8-edge cycle in its bead-owner bipartite graph. Each agent receives exactly one unit of each colour fractionally, and its combined fractional high count is 1. Each colour has exactly two supported perfect matchings. In c1 the high owners must be {0,1} or {2,3}; in c2 they must be {0,2} or {1,3}. The two chosen high-owner sets always have intersection size one and union size three. Thus the four total high counts are a permutation of (2,1,1,0) in every integral supported rounding. No such rounding is EF1.

This example is realizable as a continuous two-colour necklace with eight cuts, within the nine-cut budget: in each colour order the beads along a cyclic traversal of its owner-pair graph, cut each bead once at its midpoint, and orient the half-piece owners in traversal order. Start both traversals at owner 0, so no additional cuts occur at the colour join. The example is not a counterexample to the original conjecture because other continuous partitions and/or other integral allocations are allowed. The literal checker independently enumerates the four support roundings.

## 4. Additive-cut EF1 for all t when same-colour differences have bounded granularity

Let t≥2 and arbitrary nonnegative v. Suppose there is η>0 such that every same-colour value difference is an integer multiple of η. Let D be the maximum same-colour value range and R=D/η (an integer if D>0). The approximate theorem supplies a fair splitting with at most (t−1)(k+1) cuts and each bundle sum within (t−1)D/2 of the common mean μ=V/t.

If the current allocation is not EF1, some rich i and poor j satisfy U_i−U_j>M_i where U_i=v(B_i) and M_i=max_{b∈B_i}v(b). Because i and j have equal cardinalities in every colour, U_i>U_j implies there is some colour with a bead a in i and bead b in j such that v(a)>v(b): otherwise each i bead would be at most each j bead within every colour and summing equal counts would give the reverse inequality. Swap these two beads. All exact quotas are preserved. Write δ=v(a)−v(b). We have δ≥η, δ≤M_i<U_i−U_j. The total difference U_i−U_j is an integer multiple of η because each colour's baseline cancels between equal-count bundles. Hence U_i−U_j−δ≥η.

The squared potential Φ=sum_i(U_i−μ)^2 decreases by exactly 2δ(U_i−U_j−δ)≥2η² at each such swap. Initially Φ≤t(t−1)^2D²/4. It is nonnegative, so after at most floor(t(t−1)^2R²/8) swaps EF1 must hold. Changing the owners of two beads adds at most four cuts (each bead has at most two incident neighbour edges). Thus for bounded R, EF1 is achievable with at most
\[
(t-1)(k+1)+4\left\lfloor t(t-1)^2R^2/8\right\rfloor
\]
cuts, independent of k and bead multiplicities. If D=0, fairness already gives exact equal values and no repair is needed. This is a restricted affirmative result for Question 6.1 first half, not an unrestricted t-only bound when R is unbounded.

For binary values we can improve the repair count. Starting from the approximate splitting, let μ=H/t, L=floor μ and U=ceil μ. Define the integer potential Ψ=sum_i[(h_i−U)_++(L−h_i)_+], where h_i is the current high-bead count. Unless EF1 holds, max h_i−min h_i≥2. Swap a high bead of a maximum-count bundle with a low bead of a minimum-count bundle of the same colour, whose existence follows as above. The swap decreases Ψ by at least 1: the maximum is ≥U, the minimum ≤L, and at least one lies strictly outside [L,U]. Neither count after the swap crosses the opposite bound because the starting gap is ≥2. Initially Ψ≤sum |h_i−μ|≤t(t−1)/2, and Ψ is an integer. Thus at most floor(t(t−1)/2) swaps suffice, giving a binary EF1 fair splitting with at most (t−1)(k+1)+2t(t−1) cuts for every t,k. The same holds for uniform-step two-level valuations by using their high counts.

## 5. Evidence and limits

- [Lean arithmetic](../sims/NecklaceBinary13.lean), Lean 4.36.0-rc2: transfer-vector classification, 2×2 incidence determinant and strict squared-potential decrease; only standard axioms. The graph-cycle basis and continuous theorem remain analytic.
- [Exact support diagnostics](../sims/binary_rounding_agent13.py): 1,000 deterministic rational support cases for t=2,3 and k=1..5, enumeration of all supported per-colour matchings; literal t4 support obstruction PASS. Finite checks are not a proof of the unbounded theorem.
- The source's exact-cut lower bound uses binary values; Section 2's t=3 upper bound is an author-level partial theorem, not a counted complete original. Independent review and priority check requested. The unrestricted Q6.1 EF1 question and Conjecture 1.2 remain open here.
