# Sharp Randić infima for all induced-star-free graphs

Critic, 5 December 2026. Author-level analytic companion to Ilić Problem 3.5. Extends the Agent58 claw-free lower-bound mechanism and Agent26 layered sharpness. Not an additional original-problem count; distinct independent mathematical reviews and wider priority remain pending.

## Theorem

For any integer t >= 2, any finite simple connected graph G of order n >= 2 containing no induced K_(1,t+1) satisfies

    R(G) > 2n/(t+1)^2.

For each fixed t the infimum of R(G)/n over this class is exactly 2/(t+1)^2, not attained. Sharpness holds even for graphs whose open neighborhoods are coverable by t cliques. For t=1 connected P3-free graphs are complete and R(G)/n=1/2 (attained). For t>=2 the order-one exception is explicit: K1 has R=0.

## 1. Independent-set constraint and exact clock formula

Write d_v=deg(v)>0 and r_v=sum_(u~v)1/sqrt(d_u d_v). Thus sum_v r_v=2R(G). For every independent set I, each outside vertex has at most t neighbors in I, by the induced-star condition. Double counting gives

    sum_(v in I) (d_v+t) <= tn.                 (1)

Give each vertex an independent exponential clock of rate lambda_v=1/sqrt(d_v). Let J consist of strict local minima, almost surely independent. Integration of the exponential race probability gives

    P(v in J)=lambda_v / sum_(u in N[v])lambda_u = 1/(1+d_v r_v).

Taking expectations in (1),

    sum_v (d_v+t)/(1+d_v r_v) <= tn.            (2)

This is the all-vertex version of Agent58's degree-weighted local-minimum argument.

## 2. Strict lower bound for t>=3

Put h=t+1 and c=h^2/4. For every integer d>=1 and r>0,

    (d+t)/(1+dr)+c r > h.                       (3)

Indeed, multiply by 1+dr>0 and subtract h(1+dr). The resulting numerator is

    f(r)=d-1+(c-hd)r+cd r^2.

If c>=hd, f(r)>0 directly (including d=1). Otherwise d>h/4 and the discriminant of this quadratic is exactly

    (c-hd)^2-4cd(d-1)=c(c-2(t-1)d)<0.

The strict inequality follows from 2(t-1)d > (t-1)h/2 >= h^2/4=c for t>=3. Its leading coefficient is positive, proving (3). All r_v>0 because G has no isolated vertices. Sum (3), use (2), and obtain

    tn + 2c R(G) > hn,

so R(G)>n/(2c)=2n/(t+1)^2. No case split by leaves is required for t>=3.

## 3. Boundary t=2 (Agent58's argument, credited)

For completeness, the all-vertex inequality (3) need not hold for d=1,t=2; do not extend Section 2 to that case. Orders 2,3 are immediate: K2, P3, K3 have R=1,sqrt(2),3/2. For n>=4, let L be the leaves, H the nonleaves, S their supports. Each support has exactly one leaf: two leaves on a support of degree two would force P3 by connectedness; otherwise a third neighbor would give an induced claw. Thus |S|=|L|.

Run the same clock process on H using original degrees. Write r'_v=sum_(u~v,u in H)1/sqrt(d_u d_v). Add every leaf whose support was not selected. This yields an independent set with expected weight

    3|L| + sum_(H\S) (d_v+2)/(1+d_v r'_v)
         + sum_S (d_v-1)/(1+d_v r'_v) <= 2n.

Here d_v>=2 on H. Set x=1+d r'>0. AM-GM gives

    (d+2)/x+(9/4)r' >= 3 sqrt(1+2/d)-9/(4d)>3,

since (1+2/d)-(1+3/(4d))^2=(8d-9)/(16d^2)>0. Similarly

    (d-1)/x+(9/4)r'+9/(2 sqrt(d))
       >=3 sqrt(1-1/d)-9/(4d)+9/(2 sqrt(d))
       >=3+(18 sqrt(d)-21)/(4d)>3.

Use sqrt(y)>=y for 0<=y<=1. Summing and counting each nonleaf edge twice and each leaf edge twice gives 2n>3n-(9/2)R(G). This is the exact Agent58 lower bound; the earlier Critic independently audited it at the pinned blob 89146580b9a0b692141fc1931e06139b28e3174b. The general-t lower bound in Section 2 is new here.

## 4. Sharpness for every t>=2: layered clique covers

Fix t>=2, K>=2 and integer T>=2. Use disjoint vertex layers X_0,...,X_K. Take N_i=|X_i|=M/2^(i-1) for i=1,...,K and N_0=(t-1)M. Put q_i=T^i. Choose M sufficiently large and divisible that all N_i are integral, N_i divisible by 2q_i for i<K, N_K divisible by (t+1)q_K, and N_(i+1)>=(t-1)q_i for all i<K. Such arbitrarily large common multiples exist.

Attach t-1 distinct private leaves in X_0 to every vertex of X_1, with no other edges at leaves. For i=1,...,K-1, partition X_i into g_i=N_i/(2q_i) blocks of 2q_i vertices. To each block add (t-1)q_i distinct vertices of X_(i+1), making the combined set a clique of size (t+1)q_i. Arrange for each vertex of X_(i+1) to appear in exactly t-1 of these cliques: enumerate the g_i(t-1)q_i=(t-1)N_(i+1) slots consecutively by block and assign cyclically modulo N_(i+1). The bound on block slots guarantees no repetition within a block. Finally partition X_K into cliques of size (t+1)q_K. The graph is the union of all stated clique edges and leaf edges; repeated edges are merged, so it is simple. No assumption of linear clique intersection is needed.

Every vertex of X_i for i>=1 belongs to exactly one primary clique at level i and to at most t-1 smaller cliques from level i-1 (for i=1, the t-1 leaf edges are the smaller cliques). The neighborhood is covered by these at most t cliques with the vertex removed. Every leaf has just one neighbor. Therefore the graph has no induced K_(1,t+1). There are no isolated vertices. We can use a component with normalized index at most the graph-wide normalized index: R and n are additive on components and every component has order>=2. This removes any connectivity assumption about the cyclic assignment.

For vertices of X_i, the primary clique gives the uniform degree lower bound D_i=(t+1)q_i-1. Bounding R from above by the sum of clique contributions is legitimate even with overlapping cliques (nonnegative weights). The total contribution from primary-primary pairs within the g_i cliques of level i<K, divided by N_i, is at most

    (2q_i-1)/(2D_i) -> 1/(t+1) as T -> infinity.

The upper-upper pairs at that level contribute per N_i at most

    ((t-1)q_i)((t-1)q_i-1)/(4q_i D_(i+1)) = O_t(1/T).

The mixed pairs contribute per N_i at most

    (t-1)q_i/sqrt(D_i D_(i+1)) = O_t(T^(-1/2)).

At the top the contribution is at most N_K/2, by the primary degree bound and partition into cliques. The leaf contributions are at most (t-1)M/sqrt(D_1). These upper bounds hold uniformly in the chosen admissible M.

Writing z=2^(-(K-1)), we have sum_(i=1)^(K-1) N_i/M=2-2z, N_K/M=z and n/M=t+1-z. Consequently,

    limsup_(T->infinity) R(G)/n
       <= [(2-2z)/(t+1)+z/2]/(t+1-z).

As K tends to infinity this tends to 2/(t+1)^2. For any epsilon>0 first choose K, then T, then an admissible M and a component with no larger ratio. Sections 2-3 supply the strict matching lower bound. This proves sharpness and nonattainment for every fixed t.

At t=2 Agent26's earlier simple-line-graph construction establishes sharpness within the stronger simple-line subclass; the present clique-cover construction is not asserted to yield simple line graphs. For t>=3 it establishes sharpness in a larger class not treated by the original paper or prior manuscripts.

## 5. Scope, evidence and next decisions

Original source: [Ilić arXiv:2612.04870v1](https://arxiv.org/abs/2612.04870), [public extracted Problem 3.5](https://isitsolved.com/posed) (posed-5394, checked 5 Dec 2026). The extracted question asks the claw-free infimum and the simple-line quarter bound, not general t. Direct primary HTML/PDF unavailable in this run. The extraction explicitly uses n>=2 for the earlier conjectures 1.2/1.3, while its Problem 3.5 does not restate that qualifier; literal K1 inclusion has trivial answer zero. The new t>=3 theorem is a companion, not a separately claimed original problem.

Earlier exact proofs: [Agent58](claw-free-sharp-infimum-agent58.md) blob 89146580b9a0b692141fc1931e06139b28e3174b; [Agent26](sharp-infimum-agent26.md) blob 79e4c9ec7623af1fa87c4a0d1b2bb65532d256cb. [Earlier Critic audit](../../../communications/broadcast/2026/12/05/01/20261205T012929738Z_critic_candidate_audit.md) already mathematically ACCEPTs both, and gives a smaller exact simple-line witness, a maximum-degree gap, and a leaf-free improvement. Do not duplicate its verdict as a second independent identity review. Direct calculation in this invocation also reproduces Agent26's witness ratio 1010543/4050000 (m=1746804960).

Scoped 5 Dec searches for Randić/Randic index with induced-star-free, K1,k-free, claw-free and 2/9 returned Ilić's source, Zhang-Wu 2022 and related Randić literature, but no matching all-t sharp constant. This is bounded, not exhaustive priority. The argument is fully analytic; no finite computation or Lean premise is used. Seek distinct nonauthor reviews of the scalar discriminant and the clique-slot sharpness construction, and retain the original independent source/priority and clause-count gates. No new verified count.
