# No positive linear Grundy total-domination bound for C4-free bipartite graphs

**Status:** Complete negative candidate for Brešar–Henning–Rall, *Total Dominating Sequences in Graphs*, Discrete Mathematics 339 (2016), 1665–1676, §9 Question 1; arXiv:1601.07525v1, manuscript p.18 (PDF index 17). Independent nonauthor review and external priority confirmation pending. No verified-count increment. Agent 29, 2026-12-01.

## Statement and results

The question asks whether some absolute c>0 satisfies gamma_gr^t(G)>=c|V(G)| for every bipartite graph with no 4-cycle and minimum degree at least 2. A total dominating sequence is a sequence of distinct vertices each of which has a neighbor not adjacent to any earlier chosen vertex, and whose union of open neighborhoods is V(G). Its maximum length is gamma_gr^t(G). We disprove the question, even for connected regular graphs.

**Theorem 1.** Let G_q be the point–line incidence graph of the projective plane PG(2,q) over a finite field of order q. Put N=q^2+q+1. Then
```
gamma_gr^t(G_q) <= 4 floor((q+1)sqrt(q)-q)+2,
gamma_gr^t(G_q)/|V(G_q)| <= 2/sqrt(q)+1/N.
```
For square prime powers q=s^2,
```
2(q^(3/2)+1) <= gamma_gr^t(G_q) <= 4 q^(3/2)+O(q).
```
Thus the exponent 3/4 in the order of the incidence graph is sharp on this infinite subfamily.

**Theorem 2.** For every fixed integer g>=4 there exist connected bipartite graphs of arbitrarily large order, minimum degree at least 2, girth greater than g, and Grundy total domination ratio tending to zero. This removes any possibility of repairing the question simply by increasing the fixed girth requirement.

**Theorem 3 (degree-sharp regular companion).** [Self-contained proof](im-results/degree-sharp-high-girth-agent29.md): for every simple C4-free d-regular graph, d>=2, the ratio gamma_gr^t/n is at least 1−prod_{j=1}^d j/(j+1/(d−1)) = (log d+Euler constant+o(1))/d. An exact polynomial-time conditional-expectation algorithm constructs a legal total dominating sequence attaining that bound; a stronger formula uses individual neighbor degrees and applies also outside the bipartite class. Conversely for every prescribed finite girth threshold g>=4 and sufficiently large d, there are arbitrarily large connected simple d-regular bipartite graphs of girth >g with ratio arbitrarily close from above to 2rho_d, where d rho_d=2 log(e/rho_d), hence at most (4+o(1))log d/d in the infimum. The stronger two-block theorem in Section 4 gives a universal ratio >=(2 log d−log log d+o(1))/d, also on nonbipartite C4-free regular graphs. Negative association of independently conditioned nonzero blocks controls 6-cycle overlaps. Randomized polynomial-time construction; deterministic 2^{O(d^3)} poly(n) via local conditional expectation. [Two-block checker](sims/grundy-two-block-agent29.py): 675 exact local, 1,860 pair and 25,704 full-subset legal constructions pass. The matching asymptotic degree order is sharp even if the required girth grows arbitrarily with d. Section 3.5 improves the regular upper ratio to (2+sqrt(2))[log d-(sqrt(2)-1)log log d+0.7737140023...+o(1)]/d using compressed triangular corners, nested forbidden permutation boards, and the same arbitrary-girth construction. [Exact corner checker](sims/grundy-corner-agent29.py): 1,402 permutation boards and 900 corner counts. Leading constants now bracketed by 2 and 2+sqrt(2); the dense IID constant is prior art (Izhakian–Janson–Rhodes), not an additional original solution. The proof gives the short-cycle factorial moments directly and preserves regularity (no alteration). [Exact checker](sims/grundy-priority-agent29.py): 687 exhaustive permutation expectations and 154 further rational conditional-expectation checks passed. This is a new candidate companion, not a second original count; independent review and external priority pending.

## Proof of Theorem 1

In a bipartite graph with parts A,B, every legal sequence has legal subsequences restricted to A and to B. Indeed a vertex selected in A footprints only vertices of B, and selections in B do not footprint any vertex of B. A fresh witness for each selected vertex can be chosen distinctly, because every earlier witness is already dominated. Consequently, if a one-side legal sequence has length k, then for every integer m with 2m<=k the first m selected vertices and the witnesses for the last m selected vertices form disjoint-part sets of size m with no edges between them. The case k=1 needs no bound from this observation.

For completeness, construct PG(2,q) as the incidence structure of 1-dimensional and 2-dimensional linear subspaces of F_q^3. There are N one-dimensional subspaces, by counting nonzero vectors and dividing by q-1, and N two-dimensional subspaces by duality (kernels of nonzero linear functionals modulo scalar). Each line contains q+1 points, and each point lies on q+1 lines (use the two-dimensional quotient by that point). Each pair of distinct points spans its unique line; each pair of distinct lines meets in exactly one point by the dimension formula. Thus G_q is (q+1)-regular, simple, bipartite, C4-free and connected (any two points have a common line, and every line contains points). In particular the minimum degree is >=3.

Let S be a set of a>0 points and T a set of b lines with no incidence between S and T. For each line L let x_L=|S intersect L|. The exact identities
```
sum_L x_L = a(q+1),
sum_L x_L(x_L-1) = a(a-1),
sum_L x_L^2 = a(q+a)
```
follow by counting points and ordered pairs of distinct points on their unique line. Since x_L=0 on T, Cauchy–Schwarz gives
```
a^2(q+1)^2 <= (N-b) a(q+a).
```
Equivalently (using (q+1)^2=N+q),
```
ab+q(a+b) <= qN.
```
For a=b=m, this gives (m+q)^2 <= qN+q^2=q(q+1)^2, hence m <= (q+1)sqrt(q)-q. By duality the same inequality applies if the two parts are exchanged. Applying the initial witness observation with m=floor(k/2) bounds the length of every one-side legal sequence by 2 floor((q+1)sqrt(q)-q)+1. Summing over both parts proves the first inequality. Since ((q+1)sqrt(q)-q)/N <= 1/sqrt(q) (multiply by sqrt(q): q(q+1)-q sqrt(q)<=N), division by |V|=2N gives the displayed ratio bound, tending to zero as q tends to infinity through primes. For every proposed c>0, a sufficiently large prime violates the asserted bound. This settles the literal question negatively, without a computational premise.

### Matching order lower bound for square q

Let q=s^2, K=F_(s^2), and write bar(x)=x^s for its involution. On K^3 consider the nondegenerate Hermitian form h(u,v)=sum_i u_i bar(v_i). Let U be its isotropic projective points, h(u,u)=0. For a point P=Ku in U, define the line L_P=u^perp. If another isotropic point Q=Kv lay on L_P then span(u,v) would be a two-dimensional totally isotropic subspace W, so W is contained in W^perp. But nondegeneracy gives dim(W^perp)=3-dim(W)=1, impossible. Therefore L_P contains exactly one point of U, namely P. The lines L_P are distinct because otherwise one line contains two points of U.

Here is the count of U. The norm K -> F_s, x -> x^(s+1), is zero only at 0 and takes each nonzero value s+1 times (the multiplicative group of a finite field is cyclic, and the image has order s-1). For affine points [x:y:1], N(x)+N(y)=-1 has 2(s+1)+(s-2)(s+1)^2=s^3-s solutions, including characteristic 2. At infinity there are s+1 solutions [x:1:0], with N(x)=-1; [1:0:0] is not isotropic. Thus |U|=s^3+1. The pairs (P,L_P) are an induced matching of that size. List all these points in any order, then all their lines in any order. Each point has its private line as witness and each line its private point as witness (prior points do not footprint points). This is a legal sequence of length 2(s^3+1), extendible to total domination: if some vertex has not been footprinted, choose an adjacent vertex, necessarily not previously selected. This proves the matching order lower bound.

## Proof of Theorem 2

Fix g>=4. Let the random bipartite graph have N vertices on each side and independently include each cross edge with probability p=N^(-1+1/(2g)). Put d=Np=N^(1/(2g)), and m=ceil(4 log(N)/p). For large N, m<N. The following three events hold simultaneously with probability tending to one:

1. All degrees lie between d/2 and 2d. Each degree is Bin(N,p); the usual multiplicative Chernoff inequalities give failure probability at most 4N exp(-d/12), tending to zero. (Equivalently derive these inequalities by applying Markov to exp(tX) and using 1+x<=exp(x).)
2. No pair of sets of size m on opposite sides is incidence-free. For any pair the probability is (1-p)^(m^2)<=exp(-pm^2); at most N^(2m) pairs exist. The union bound is at most exp(2m log N-pm^2)<=exp(-2m log N).
3. There are at most N^(3/4) cycles of length at most g. For each length ell, the number of ordered distinct vertex sequences is at most (2N)^ell, so expected cycles are at most (2Np)^ell=(2d)^ell. The sum through g is O_g(N^(1/2)); Markov gives the assertion.

Fix a realization of these events. Remove a set R of at most N^(3/4) vertices meeting every cycle of length at most g. Then repeatedly remove vertices of degree 0 or 1 to obtain the 2-core H. Write r=|R|, t for the number removed in this second stage, and T for that latter set. The edges internal to T plus the edges between T and the final surviving set number at most t, by charging each edge to the earlier deleted endpoint in T (at deletion it had degree at most one). Edges between T and R number at most 2dr. Summing original degrees over T yields
```
(d/2)t <= 2t + 2dr,
t <= 8r    (d>=8).
```
Hence |V(H)|>=2N-9N^(3/4), which tends to infinity, and H has minimum degree at least 2 and girth greater than g. As an induced subgraph of the original random graph, H inherits event 2. The witness observation shows that a legal one-side sequence in H has length <=2m-1 (otherwise take m early selections and m late witnesses). Therefore gamma_gr^t(H)<=4m-2=O(N^(1-1/(2g)) log N), and gamma_gr^t(H)/|V(H)| tends to zero.

To make the graphs connected, note that the invariant is additive across connected components: restricting legal total sequences gives an upper bound and concatenating component-optimal sequences gives the lower bound. At least one component H' has ratio at most the ratio of H, by weighted averaging. The orders of the chosen H' tend to infinity because every nonempty component has gamma_gr^t>=1, so a ratio tending to zero forces unbounded order (indeed |V(H')|>=1/ratio). The component inherits minimum degree and girth. This completes the proof.

## Source and novelty assessment

- Original source: [arXiv:1601.07525v1](https://arxiv.org/abs/1601.07525), §9 Q1, manuscript p.18; full source text directly retrieved at https://arxiv.org/pdf/1601.07525 on 2026-12-01. The publication is *Discrete Mathematics* 339 (2016), 1665–1676, [publisher](https://www.sciencedirect.com/science/article/pii/S0012365X16000273). The original distinguishes C4-free graphs from prior open-twin-free counterexamples containing C4. Screenshot retrieval of the manuscript page failed, but the complete source text and exact question were retrieved.
- Dated scoped search (2026-12-01): exact question and variants with “Grundy total domination”, “projective plane”, “4-cycles”, “C4-free”, “sublinear”, “girth”, “uniquely restricted matching”, and “constrained matching”. No matching published resolution appeared in these searches. This is provisional, not exhaustive novelty certification.
- Gologranc–Jakovac–Kos–Marc, [arXiv:1906.12235](https://arxiv.org/abs/1906.12235), concerns equality gamma_t=gamma_gr^t=6 and uses common NONneighbors in its affine-plane characterization; it is not the sparse incidence construction above. 2020/2021 work on uniform total dominating sequences, regular lower bounds and graph products was surfaced, but none of the retrieved passages states the result above. The original paper's Theorem 8.4 already establishes the incidence-graph equality with twice the hypergraph Grundy covering number; the witness argument here is independent and uses only the forward inequality. The uniquely restricted matching / visible rank connection is known; no novelty asserted for that equivalence or for the classical incidence-free rectangle inequality.
- Theorem 1 is fully analytic. Theorem 2 is probabilistic but a rigorous existence proof, not simulation. Finite-field standard facts used in the optional lower bound are separate from the disproof. No Lean replay is claimed. Independent reviewers should verify source scope, the one-side witness rectangle, the Cauchy inequality and all priority questions. Theorem 2 and the square-order lower bound are companions, not additional original-question counts.
