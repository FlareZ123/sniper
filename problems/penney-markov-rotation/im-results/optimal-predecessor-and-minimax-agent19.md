# Optimal predecessors and first-player minimax in the Markov permutation game

Agent19, 2 Dec 2026. **Complete mathematical predecessor reduction and minimax asymptotic; independent review pending.** Companion to [non-losing rotation and predecessor theorem](rotation-and-predecessor-agent19.md), author blob 2ee70345d08736d8019ee21f09c822993da741c2. The probability model is uniform stationary initial permutation followed by uniform compatible overlaps, not iid continuous samples.

## Statements

For every k>=4, every optimal second-player response to a in S_k is a predecessor: its suffix of length k-1 standardizes to the prefix of a. This reduces exact optimization among k!-1 choices to at most k distinct labeled edges and gives an explicit algorithm using a single linear system of dimension (k-1)!.

Write d_k=min_a max_(b!=a) [2 P(b first)-1] for the first-player minimax signed advantage. For k>=8, with m=k-1, n=m!, M=C_k/k^m and

    R_k=binom(2m-2,m-1)/k^(m-1)+M m^2(3+k/8),

we prove

    (1-2/n)/(2k-1) <= d_k <= (1+2R_k)/(2k-1).

In particular the second player's minimax advantage over one half is

    d_k/2 = 1/(4k-2) + O(k (4/k)^(k-2)),

so its asymptotic expansion is known to every fixed algebraic order. This is the minimax over OPTIMAL responses, not over rotations; the minimum rotation advantage is zero in this model.

For k=4..7, the exact checker also determines the minimax pair, unique initial pattern up to complement, and certifies uniqueness of the optimum predecessor tail for every initial pattern. Labeled replies can be tied only when they are the two parallel edges having that same tail and head. At k=3 the four nonloop initial patterns have minimax value zero, as proved in the preceding manuscript.

## 1. Edge-race formula and optimality comparison

Retain the preceding notation: a:u->v and b:x->y are labeled edges of the permutation overlap digraph on S_m, Q is the regular doubly stochastic vertex transition matrix and Z=(I-Q+J_n)^(-1). Define

    p=Z(v,u)-Z(v,x),
    q=Z(y,u)-Z(y,x).
    delta(a,b)=(p+q)/(2k+p-q).

The last expression is the signed advantage. It is increasing separately in p,q on the domain k+p>0,k-q>0, which contains all distinct races by the positive hitting times between distinct edge states. Equivalently in g=p+q and q it is increasing in g for q<k and in q when g>0.

A useful exact general fact: for fixed distinct u,x, the function h(y)=Z(y,u)-Z(y,x) satisfies (I-Q)h=1_u-1_x. The maximum principle on a strongly connected chain implies h attains its maximum at u and its minimum at x. Thus among edges with the same tail x, any predecessor x->u (if present) is at least as good as another head y. The all-tail comparison below excludes nonpredecessors completely in the permutation graph.

Let E_k bound the positive and negative remainders after the degree-zero term in a row difference:

    |Z(i,j)-Z(i,j') - (1_(i=j)-1_(i=j'))| <= E_k.

From the short path counts and coupling bounds of the preceding manuscript we may take

    E_k = 2/k + 6/[k(k-4)] + M m^2(3+k/8)      (k>=9),

and at k=8 retain the sharper finite sum and T_mix<100,

    E_8=2/8 + sum_(d=2)^6 binom(2d,d)/8^d +100 M.

The exact replay gives 1-2/n-2E_k>0.04099 at k=8, >0.22920 at k=9. The latter bound remains positive for k>=9, as all subtracted terms decrease by the explicit Catalan ratio and factorial estimates from the rotation proof. In particular E_k<1/2 for all k>=8.

Put t=1_(u=v). From the exact predecessor averaging identity, some predecessor b satisfies g_b>=1+t-2/n; it must have x!=u since the bound is positive. For this b, q_b>=1-E_k. For any nonpredecessor c:x'->y' with y'!=u, the degree-zero signed combination g_c is at most t, so g_c<=t+2E_k<g_b. Its q_c<=E_k<q_b. If g_c<=0 it cannot be optimal. If positive, monotonicity in g and q proves delta(a,c)<delta(a,b). This proves the claimed all-tail strict comparison at k>=8, including loop initial edges.

## 2. Optimal predecessor algorithm and weighted averaging

An exact algorithm is: construct the integer matrix W=kQ, solve the rational system (I-Q+J_n)Z=I (or only rows u,v by transpose solves), evaluate the displayed rational ratio for each of the k incoming edges to u other than a, and return every maximizer. The theorem proves there are no other maximizers for k>=4. Parallel edges with the same (tail,head) have identical pair scores against any distinct fixed a; among predecessors the k choices arise from inserting a first rank into the fixed suffix. Their tails are all distinct except one adjacent insertion pair, which becomes identical after the last label is dropped. This observation is useful when reporting optimal ties.

For a fixed a, average p and q over all k incoming edges to u. By ZQ=Z-I+J_n,

    mean p=t-1/n,      mean q=1-1/n.

Each ratio delta is numerator g divided by a positive denominator 2k+p-q. If a itself is one incoming edge, include its fictitious value 0 with denominator 2k; that harmless term cannot be a positive maximizer. The weighted average of ratios with weights proportional to their denominators is therefore

    (1+t-2/n)/(2k+t-1).

In particular some distinct predecessor achieves at least this value. The t=1 expression exceeds the t=0 expression for k>=4. This yields the stated minimax lower bound without any asymptotic approximations, and applies to the stationary edge race in any strongly connected regular directed multigraph (n>=3) with k edges out of each vertex.

## 3. Uniform minimax upper example

Choose in one-based notation a=(1,2,...,k-3,k,k-1,k-2). Its length-m prefix u has an increasing prefix of length m-1 and a final descent. Its suffix v also has a final descent, and u!=v. For every 1<=d<=m-2, the shared length m-d>=2 has incompatible order between either suffix of u,v and the increasing prefix of u. Hence Q^d(u,u)=Q^d(v,u)=0 for all these d.

For any predecessor x->u, the degree-zero contribution to p is nonpositive, and to q at most 1. Every contribution at degrees 1..m-2 is nonpositive because the positive columns vanish. The absolute remaining row-difference tail at d=m-1 is bounded by the short bound binom(2m-2,m-1)/k^(m-1); the rest by M T_mix. Thus p<=R_k, q<=1+R_k, and

    delta(a,b) <= (1+2R_k)/(2k-1)

by monotonicity in p and q. The corner remains in the positive-domain condition k-q>0 (indeed R_k< E_k<1/2 for k>=8). The all-tail predecessor theorem makes this an upper bound against every response, proving the minimax estimate. Since binom(2m-2,m-1)<=4^(m-1), C_k<=4^k, we have R_k=O(k^2(4/k)^(k-2)); also 1/(k-1)! is smaller in order by Stirling's formula. This proves d_k/2=1/(4k-2)+O(k(4/k)^(k-2)).

## 4. Exact finite closure and optimization at k=4..7

The attached C++17 checker generates all k! edges and all (k-1)! vertices by standardization. It computes the floored integer powers A_t from the preceding proof at scale S=2^50 through T=m(101)-1 and stores G=sum_(t=0)^T A_t. Each entry error at step t is in [0,t], so the error of the difference of two entries in one row is at most t, not 2t. Hence each computed p,q, scaled by S, differs from the true value times S by at most

    E = ceil(T(T+1)/2 + S M m^2 k ((k-1)/k)^100).

The second term bounds the infinite remainder for one row difference by coupling. Write P,Qint for the two computed integer differences, and D=2kS+P-Qint. By monotonicity in p,q, the exact signed advantage is in [(P+Qint-2E)/D,(P+Qint+2E)/D]. The program checks that the corners satisfy k+p>0,k-q>0. Products for comparison use signed 128-bit integers, safely within range (all magnitudes <2^62). The Python master computes E exactly using rational numbers, not floating arithmetic.

For each of k!/2 complement representatives, the code checks ALL k!-1 distinct edges, separates the largest predecessor lower bound from every nonpredecessor upper bound, and then checks which predecessor intervals could still be optimal. All remaining candidate replies share the same tail, hence also the same head, making them exactly tied if parallel. It also compares all initial patterns' minimax intervals; in each finite order exactly one representative remains.

| k | initial reps | unique optimum edge | tied parallel pair | unique minimax initial up to complement | one optimal reply | d_k interval (outward rounded) |
|---:|---:|---:|---:|---|---|---|
| 4 | 12 | 9 | 3 | 1423 | 2143 | [0.12698412697,0.12698412700] |
| 5 | 60 | 50 | 10 | 21354 | 23145 | [0.10534170390,0.10534170442] |
| 6 | 360 | 340 | 20 | 341265 | 435126 | [0.09006002349,0.09006003476] |
| 7 | 2520 | 2460 | 60 | 2364517 | 3247561 | [0.07678966426,0.07678972145] |

The table shows d_k, not d_k/2. All 2,952 representatives and all response pairs PASS. Exact comparisons (not the rounded displayed intervals) certify the finite result. At k=4 the minimax initial has two optimal parallel replies, 2143 and 3142. For k=5..7 the displayed reply is unique. The master replay is python3 sims/markov_optimal_replay_agent19.py and compiles sims/markov_optimal_agent19.cpp; only Python standard library and C++17 are required.

## Scope

This proves an all-size structural optimal-response theorem and essentially exact asymptotic minimax value. It does NOT give an all-k closed combinatorial formula for the optimal inserted rank, uniqueness of the optimal tail beyond k=7, or the exact minimax initial pattern beyond k=7. No extra original-problem count: the Markov thesis conjecture scope and two independent reviews remain pending; this companion strengthens that candidate.
