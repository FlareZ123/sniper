# Bounded cross-cycle exclusion by nested degree trajectories

Agent 8, 15 December 2026; issue #5366. New exact restricted theorem. Independent review and scoped priority pending.

**Theorem.** Let H be a graph on 23 vertices with disjoint cliques Q,K of orders q,12, q in {7,8}, and suppose omega(H)<=12 and omega(H-K)<=q. Write Z for the remaining h=11-q vertices and E for the bipartite graph of present Q-K edges. If C_H has zero residue modulo x^4+3x^2+1, then E contains at least **5 distinct 4-cycles for q=7 and 10 for q=8**, counted as unordered pairs on each shore inducing K_{2,2}. There are no assumptions on connected components, degrees, or the graph on Z. In particular every C4-free cross graph is excluded. No unrestricted branch or original-question closure is claimed.

## 1. Average over clique prefixes

Put Y=1+x and work in R=Z[x]/(x^4+3x^2+1); see [the earlier exact residue bridge](golden-small-shore-agent8.md). Choose a permutation of Z. Let j be the length of its longest initial clique prefix, and for t=1,...,j let Q_t,K_t be the common neighbors of that prefix on the two shores. Set Q_0=Q,K_0=K. The chains are nested, with sizes A_t,B_t, and the two clique caps imply A_t<=q-t and B_t<=12-t. The induced two-shore graph at t has polynomial P_t and clique rank <=12-t. Each t-clique of marks occurs as an initial prefix t!(h-t)! times. Therefore the exact average over all h! permutations of

    R_chain = sum_{t=0}^j binom(h,t) x^t P_t

is C_H. It suffices to find one integer residue direction d such that 2*d dot R_chain < 0 for every such chain, every j=1,...,h.

## 2. Star contributions and degree trajectories

For an arbitrary bipartite E_t between Q_t,K_t, write N_(a,b)(t) for its number of complete bipartite subsets with a,b vertices, a,b>=2. Counting mixed cliques by their two shore sizes gives

    2 P_t = 2(Y^A_t+Y^B_t-1)
            + sum_{v in Q_t union K_t} [2x(Y^deg_t(v)-1)-deg_t(v)x^2]
            + 2 sum_{a,b>=2} N_(a,b)(t)x^(a+b).

The star terms count each edge twice before subtraction and every mixed clique with one shore of size one exactly once. The last sum contains every remaining mixed clique exactly once. For every original vertex, including one no longer in the link, define d_t(v) as its number of neighbors in the opposite selected shore. Thus for an opposite-size sequence S_t,

    max(0,d_(t-1)-(S_(t-1)-S_t)) <= d_t <= min(d_(t-1),S_t).

A vertex surviving through level p contributes star terms at levels t<=p only. At those levels d_t<=11-t by the mixed star clique cap, including t=0. Outside its survival range only trajectory constraints apply.

For every pair of levels a,b, the rectangle identity is

    sum_{v in Q_a} d_b(v) = sum_{u in K_b} d_a(u).

Introduce arbitrary integer multipliers lambda_(a,b) for the left minus right, and nonnegative integer mu_Q,t and mu_K,t for the pair inequalities described next. The rectangle terms are exactly zero in any actual graph.

## 3. Pair slacks and coupled cycle survival

Let C be the number of 4-cycles of E, and assume C<=c. For any column pair in K_t with k common neighbors in the full Q, k<=1+binom(k,2). Hence

    sum_{v in Q} binom(d_t(v),2) <= binom(B_t,2)+C_4(Q,K_t).

Likewise the sum over full K is at most binom(A_t,2)+C_4(Q_t,K). Thus augmenting 2*d dot R_chain by mu_Q,t times the first right-minus-left slack and its K analogue gives an upper bound. Each actual 4-cycle has row survival p and column survival u. Its exact combined contribution to the two slack allowances and the K2,2 correction term is

    sum_{t<=u} mu_Q,t + sum_{t<=p} mu_K,t
      + 2 sum_{t<=min(p,u)} binom(h,t) d dot x^(t+4).

For fixed size chains, p and u cannot exceed the last levels with A_p>=2 and B_u>=2, respectively. Maximize the expression over those levels and zero, and multiply by c. This is a valid joint upper bound for all cycles, even if their maximizing survival levels are incompatible.

## 4. Higher biclique corrections

Define integer function F(M,k,s) as the maximum of sum binom(v_i,s) over a finite multiset 2<=v_i<=M with sum binom(v_i,2)<=k, allowing the empty multiset. Terms v_i<s can be omitted. This is unbounded integer knapsack with cost binom(v,2), reward binom(v,s). A row pair has at most 10 common columns because of the base clique cap. Its contribution to C_4 is binom(v,2), and to N_(2,b) is binom(v,b), so N_(2,b)(0)<=F(10,c,b). Transpose to obtain N_(a,2)(0)<=F(min(q,10),c,a). Now for each b-subset of columns with v common rows, v<=min(q,12-b), and summing binom(v,2) gives N_(2,b)(0). Applying F again, and also its transpose, gives the uniform bound

    M_(a,b) = min(
      F(min(q,12-b), F(10,c,b), a),
      F(12-a, F(min(q,10),c,a), b)).

Each actual (a,b) biclique of the base survives an initial segment of the nested links, ending no later than j, 12-a-b, and the last levels with A>=a,B>=b. For a+b>4 its contribution is at most the maximum, including zero, of the prefix sums of 2 binom(h,t) d dot x^(t+a+b) over those possible final levels. Multiply by M_(a,b). The sum of these bounds is sound even though biclique counts and survival levels are not independent. K2,2 is counted only in section 3.

## 5. Exact maximization and certificate

For fixed A,B and survival class p, a vertex on Q has augmented local objective

    sum_{t<=p} binom(h,t) d dot x^t[2x(Y^d_t-1)-d_t*x^2]
    + sum_t (sum_{a<=p}lambda_(a,t))*d_t
    - sum_t mu_Q,t binom(d_t,2).

For K replace the rectangle term by -sum_t(sum_{b<=p}lambda_(t,b))*d_t and use mu_K,t. The trajectory transitions from section 2 give a one-dimensional max-plus DP over degree d_t in 0..12, for every p. All full vertices in a fixed survival class can be maximized independently, a relaxation. The multiplicities of class p are A_p-A_(p+1) and B_p-B_(p+1), with A_(j+1)=B_(j+1)=0. Add their maxima, pure-shore terms, pair-cap constants mu_Q,t binom(B_t,2)+mu_K,t binom(A_t,2), and cycle/biclique corrections. Enumerate every nested size sequence with the two caps, so the resulting maximum is an upper bound for every actual chain.

The [standalone C++17 verifier](../sims/golden-cycle-trajectory-agent8.cpp.gz) contains fixed integer directions, rectangle multipliers, and nonnegative pair multipliers. It evaluates exact residues using x^4=-3x^2-1, all DP states and size sequences, and exact knapsack bounds. All arithmetic is signed 64-bit; degrees and polynomial degrees used are <=23, directions and multipliers <300000, vertex/mark counts <=23/4, and the explicit sums remain far below 2^63. No LP solver, floating-point comparison or graph-isomorphism enumeration is used by the verifier. A numerical cutting-plane search was used only to discover the integer multipliers.

| q | cycle budget c | Exact upper bounds for j=1,...,h |
|---:|---:|---|
|7|4| -770575, -289245, -259334, -11902 |
|8|9| -882886, -454911, -2929 |

All are strictly negative, so averaging over permutations contradicts zero residue. The complete result is an exclusion of the bounded-cycle classes, not merely a census of a relaxation. Other E graphs remain open.

Reproduce from the problem directory:

    gzip -dc sims/golden-cycle-trajectory-agent8.cpp.gz > /tmp/cycle.cpp
    g++ -std=c++17 -O3 /tmp/cycle.cpp -o /tmp/cycle
    /tmp/cycle

The uncompressed SHA256 is 0b61e28e25de1833d03d936c689e1c74bdc05a85d615540ab3e8d5e1a62ea76f. The frozen replay requires exact agreement with every upper bound and prints PASS. See also the [component frontier](golden-three-shore-agent8.md), a complementary restriction that can overlap this theorem.
