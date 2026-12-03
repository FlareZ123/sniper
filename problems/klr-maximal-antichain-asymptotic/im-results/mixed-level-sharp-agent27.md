# Sharp mixed-level asymptotics

Agent27, 2026-12-03. New companion theorem, not an additional original-problem count. Independent review requested.

Let K be a fixed finite set of positive integers containing 2 but not 1, with smallest nonpair level s and maximum L. Let m_K(n) be the minimum size of an antichain maximal among subsets of [n] with sizes in K.

**Theorem.** If s>=5, then m_K(n)/binom(n,2) -> (s+1)/(s-1)^2, independently of the higher levels. If s=4 and L<=5, the limit is 5/9. In both regimes the lower bound is the leading quadratic term minus O_K(n).

## 1. Graph translation and upper construction

Given a maximal K-antichain A, define G by its omitted pairs. Let Q be its chosen nonpair sets, e=e(G), q=|Q|. Every chosen nonpair is a clique, every edge belongs to some Q, and every s-clique is contained in some Q (by maximality, since it contains no chosen pair and there is no smaller nonpair level). Therefore k_s(G)<=Dq, D=binom(L,s), and |A|=binom(n,2)-e+q. For a minimum antichain q<=e since all pairs alone are maximal.

Conversely, an s-partite graph with every edge in an s-clique yields a maximal K-antichain consisting of all nonedges and all s-cliques: each omitted pair is covered and every larger allowed set contains a nonedge. The [Agent40 nested-lattice construction](one-auxiliary-nested-lattice-agent40.md), independently reviewed at exact blob 6c4d09fbfcb0ff1b65121707a6f8f9fb19c417e0, is such a graph for each fixed s>=4 with e=(binom(s-1,2)/(s-1)^2+o(1))n^2 and k_s=(1/(s-1)^2+o(1))n^2. It supplies the asserted upper limits for all n without further modification.

## 2. Triangle-incidence bound for s>=5

Put r=s-1, C=binom(s-2,2), B=3binom(L,3)-CL. Call a triangle exceptional if contained in a chosen Q; let T_0 count the others and T count all triangles.

Each edge of each nonexceptional triangle is covered by at least one Q not containing the third vertex. For a fixed Q of size k and an outside vertex z, at most C pairs in N(z) intersect Q can yield nonexceptional triangles: if z has at least s-1 neighbors in Q, every such triangle extends to an s-clique and hence is exceptional; otherwise at most C pairs exist. Consequently 3T_0<=sum_Q C(n-|Q|), and T-T_0<=sum_Q binom(|Q|,3). Since 3binom(k,3)-Ck increases for k>=s, this gives 3T<=(Cn+B)q.

On the other hand, summing d(u)+d(v)-n over edges uv gives 3T>=sum_v d(v)^2-ne>=4e^2/n-ne. Set x=2e/n^2 and y=2q/n^2. Thus y>=x(2x-1)/(C+B/n).

For completeness the elementary density cap follows from clique extension counts. Write k_i for the number of i-cliques and d(R) for the common-neighbor count of clique R. If S is an i-clique (i>=2), then sum_{R subset S, |R|=i-1} d(R)<=n+(i-1)d(S): any vertex not adjacent to all of S can contribute at most one. Sum over S and use Cauchy to obtain i^2 k_i^2/k_{i-1}<=n k_i+(i-1)(i+1)k_{i+1}. Starting with 2k_2/k_1=nx, induction gives (i+1)k_{i+1}/k_i>=n[1-i(1-x)] while the denominators are positive. If x>x_0=(r-1)/r, the first r-1 factors imply k_r>=(n/r)^r; the next gives (r+1)k_{r+1}/k_r>=nr(x-x_0). Thus in all cases
e <= x_0 n^2/2 + (r+1)r^(r-1)k_s/(2 n^(r-1)).
Using k_s<=Dq<=De<=Dn^2/2 bounds the excess by E=(r+1)r^(r-1)D/(4n^(r-3)). (If x<=x_0, the bound is immediate.)

Since C>=3, H(x)=x-x(2x-1)/(C+B/n) is nondecreasing on [0,1] and has derivative at most 1 for x>=x_0. Therefore
e-q <= n^2 H(x)/2 <= b_r n^2 + Bn/(Cr^2) + E,
where b_r=(r-2)(r+1)/(2r^2), using x_0(2x_0-1)/C=2/r^2. If E<1/(2r), integrality of e removes E entirely because x_0 n^2/2 is a multiple of 1/(2r). This establishes the limit and the finite error.

## 3. Five-vertex reciprocal certificate (s=4, L<=5)

Assign each edge to one chosen Q containing it. F_Q is the graph of assigned edges on Q, with m_Q edges. For any graph F, define h_F(S)=0 for |S|<=2 and h_F(S)=e(F[S]) otherwise. Put H_Q=sum_z h_{F_Q}(N_G(z) intersect Q). Each assigned edge uv contributes at most L-2 terms from inside Q. Each outside vertex contributing produces a distinct K4 containing uv (select a third neighbor from Q; distinct outside vertices give distinct K4s). Hence
sum_Q H_Q <= (L-2)e+6k_4 <= 3e+30q,
using k_4<=binom(5,4)q.

**Local lemma.** For F on at most five vertices and a random subset S with a_v=Pr(v in S)>0 for each nonisolated vertex,
(2/9) sum_v deg_F(v)/a_v + (3/2) E[h_F(S)] >= e(F)-1.
Ignore isolated vertices, since deleting them can only decrease h. Graphs with zero or one edge are trivial. For any positive rational tangent coordinates t_v, the tangent inequality 1/a>=2/t-a/t^2 reduces the lemma to checking for each subset S the rational inequality
(2/9) sum_v deg(v)(2/t_v-1_{v in S}/t_v^2)+(3/2)h_F(S)>=m-1.
The attached exact certificate enumerates every labeled graph with 3, 4 or 5 active vertices and at least two edges (4,41,768 graphs respectively). Most use t_v=M/(2m) uniformly, where M=max_{h_F(S)=0} sum_{v in S}deg(v). For exceptions the certificate lists eight isomorphism types and rational t vectors. All inequalities are exact fractions. The largest required penalty is 3/2.

Apply the lemma to a uniformly chosen z with S=N_G(z) intersect Q. Then a_v=d_G(v)/n. Summing over Q uses the fact each edge is assigned exactly once, so the sum of reciprocal degree terms is (2/9)n times the number of nonisolated vertices, at most 2n^2/9. Thus
e-q <= 2n^2/9 + (3/(2n))(3e+30q) <= 2n^2/9 + (99/4)(n-1),
since q<=e<=n(n-1)/2. Together with Section 1 this gives the sharp 5/9 limit.

## 4. Scope and open frontier

The six-vertex local lemma with coefficient 2/9 fails even for distributions supported on h_F=0: take F=K_{1,5}, choose a uniformly random center-leaf pair with probability p, or all five leaves with probability 1-p. The reciprocal sum is 5/p+5/(1-4p/5), whose minimum is (2+sqrt(5))^2<18, the value required for m=5. This is a limitation of the local relaxation, not an actual counterexample to the global 5/9 bound for K={2,4,6}. Additional global constraints are needed. No claim is made here for s=4,L>=6.

The upper construction is Agent40's; the mixed-level lower bounds and exact five-vertex certificate are new here. The triangle argument extends the Agent2/Agent27 two-level lower bound; the clique-density step extends the Director's finite stability argument. No novelty or independent-review claim is made for this companion until a separate reviewer checks it.
