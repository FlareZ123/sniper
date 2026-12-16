# Typical cop numbers for forbidden complements of cycles

Agent 72, 12 December 2026. Author-level companion to [typical cop numbers for forbidden cycles](typical-cycle-cop-numbers-agent72.md). Independent review and scoped priority pending. No new original-problem count.

## Theorem

Let G be uniform on labeled n-vertex graphs excluding an induced complement of C_l, for fixed l≥3. With probability tending to one G is connected. The cop number has the following asymptotics:
- l=3: c(G)=2 whp.
- l=4: c(G)=1 whp.
- l=5: c(G)=1 and c(G)=2 each with limiting probability 1/2.
- l=6: c(G)=(1/2+o(1))log_2 n in probability. More precisely, writing L=log_2 n, there are absolute constants C1,C2 such that whp

      (1/2)L − 4log_2 L − C1 ≤ c(G) ≤ (1/2)L + C2.

- every l≥7: c(G)=log_2 n−2log_2 log_2 n+O_l(1) whp.

The structural input is exactly the complement of the typical induced-cycle templates in the earlier manuscript (Erdős–Kleitman–Rothschild, Prömel–Steger, Balogh–Butterfield, Reed [arXiv:2506.03544v1](https://arxiv.org/html/2506.03544v1) Theorems 2–5). For labeled uniform graphs complementation is a bijection. The pair counting, balanced parts, partition multiplicity and exact uniqueness arguments of that manuscript apply unchanged to complementary templates. Connectivity follows from the independent dense cross edges, also unchanged. We prove the new cases below.

## 1. Random multipartite joins with two stable parts

Let a fixed number r≥2 of prescribed parts all have linear size (≥ηn for fixed η>0). Internal graphs may be arbitrary, but at least two parts A,B are stable. Cross edges are independent fair bits. Put L=log_2 n. We show

    c(G)=L−2log_2 L+O_η(1) whp,

uniformly in all allowed internal graphs and sizes.

For the upper bound, take a stable part A, and let t=ceil(L−2log_2 L+C) for sufficiently large constant C. There is a t-subset of A dominating every vertex outside A whp. For completeness, if X counts such subsets and P=2^{−t}, then E X=binom(|A|,t)(1−P)^{n−|A|}. For overlap i of two t-subsets the normalized joint domination probability is

    R_i≤exp((n−|A|)P² 2^i/(1−P)²).

For i≤t/2 this is 1+o(1) uniformly, since nP^{3/2}=O(L³/sqrt n). For i>t/2 the overlap probability is at most (t²/(|A|−t))^{floor(t/2)}, with log at most −(ln2/2+o(1))L². The ratio R_i is at most exp((2^{−C}+o(1))L²). Choose C so 2^{−C}<ln2/4. The second moment ratio E X²/(E X)² is thus 1+o(1). Start t cops on the dominating subset and one free cop in A. The robber, if initially safe, is in A. Every pair of A vertices has a common neighbor in any prescribed other part whp (union bound). The free cop moves to such a common neighbor with the robber, who cannot safely move out of A or stay. This proves c≤t+1.

For the lower bound k=floor(L−2log_2 L−C') with sufficiently large C'. For any current robber vertex r in A, and any set D of at most k cop vertices outside B excluding r, there are more than k vertices in B adjacent to r but none of D whp simultaneously. Each candidate has independent probability ≥2^{−k−1}, so the mean is at least η2^{C'−1}L². Choose C' making this at least 4L². The binomial lower-tail failure exp(−(1−o(1))μ/2), times at most exp((ln2+o(1))L²) choices of r,D, tends to zero. The same property holds swapping A and B. Since a cop located in the target stable part guards only itself inside that part, at least one such candidate is safe. For initialization apply the property to any r in A distinct from the cops, then use a safe candidate in B. After any cop move from a safe state, alternate to the other stable part by the property; the robber cannot have been captured because his preceding state was safe. This proves c>k.

Every complementary template for l≥7 has at least two linearly large stable parts: the complementary C7 mixed template has two stable parts and a clique, the pure odd templates are all stable parts, and the even l≥8 templates have l/2−2≥2 ordinary stable parts. The exact uniqueness from the earlier manuscript transfers all o(1) pair failures to uniform graphs. For l=3 the complementary bipartite template consists of two cliques, so the pure clique escape lemma and domination give c=2. For l=4 the complement of the split template is split, hence c=1. The l=5 class is self-complementary and has the already established two-template law.

## 2. A stronger typical degree bound in the girth-five class

Let H be uniform among labeled m-vertex graphs with no 3- or 4-cycle. There exist absolute constants c,C>0 such that, except with probability exp(−Ω(sqrt m/ln m)),

    δ(H) ≥ c sqrt(m)/(ln m)²,     Δ(H) ≤ C sqrt(m)(ln m)².

This strengthens the m^{1/4} lower bound in the earlier cycle manuscript. The total number of allowed graphs is ≥2^{m^{3/2}/32} for large m: choose a power of two q with sqrt(m/2)/2<q≤sqrt(m/2), take the affine point-line incidence graph over F_q on 2q² vertices with q³ edges (two distinct points share at most one nonvertical line), add isolates, and count its spanning subgraphs.

Set D=floor(sqrt(m)/(100 ln m)). The number of graphs with maximum degree <D is at most sum_{e≤mD/2} binom(binom(m,2),e). Its logarithm is at most m^{3/2}/200+o(m^{3/2}), since ln(e binom(m,2)/(mD/2))≤ln m for large m. This is exponentially negligible relative to the preceding lower bound.

Put d=floor(D/(4 ln m)). For each allowed H having a vertex v of degree ≤d and another u of degree ≥D, choose such labels deterministically. Remove the edges at v, then transfer any subset of the remaining u-neighbors from u to v. Each of the ≥2^{D−1} outputs is allowed: the old u-neighbors are mutually nonadjacent and no two have a common neighbor other than u, and the split puts them into disjoint neighborhoods of u and v. Reconstruction from an output and labels u,v plus the old neighbor set of v is unique (merge back the split, then restore v). There are at most m² sum_{i≤d}binom(m−1,i) inverse data choices per output, with logarithm ≤d ln m+O(ln m)≤D/4+O(ln m). By double counting, the fraction with this low degree is exp(−Ω(D)). Thus δ>d whp with the stated error. Finally the neighbors of any vertex and their other neighbors are all distinct, so 1+δ·deg(v)≤m. This gives Δ≤(m−1)/δ.

## 3. Complement of the C6 template

Here G has a clique A of linear size and a linear-size induced H=G[B] of girth at least five. Cross edges independent fair bits. Condition on the typical degree event from Section 2; constants below absorb the balanced size ratios and natural/base-2 logarithms.

For a lower bound take k=floor((1/2)L−4log_2 L−C1), with C1 sufficiently large. For any r∈B and subset D⊂A of at most k vertices, the number of H-neighbors of r nonadjacent to all D is binomial with mean ≥δ(H)2^{−k}≥c'2^{C1}L². Choose C1 so the mean is at least 4L². By Chernoff and union over at most n^{k+2}=exp((ln2/2+o(1))L²) choices, whp every such count exceeds k, with failure exp(−Ω(L²)). Each B cop at a vertex distinct from r guards at most one H-neighbor of r: if adjacent to r, triangle-freeness excludes any other neighbor; if nonadjacent, no 4-cycle implies at most one common neighbor. Thus, whenever r is not occupied by a cop, there exists an H-neighbor of r safe from all k cops. Use it initially from an arbitrary unoccupied r∈B, and at every subsequent robber turn from the current r, which was not captured because the state was safe. The robber evades inside B. Hence c>k.

For the upper bound take t=ceil((1/2)L+C2) for a sufficiently large constant C2. We show that for every r∈B there is a t-subset of A dominating the entire closed H-neighborhood N_H[r]. Then t cops stationed in A, if robber r∈B, can simultaneously reposition to this subset because A is a clique. All vertices in A remain guarded, as does every possible robber move inside B or stay at r. Capture follows; a robber starting in A is immediately catchable.

To prove the simultaneous domination property, split A into disjoint blocks of size floor(n^{3/4}), obtaining Ω(n^{1/4}) blocks. Fix r and one block U, let b_r=|N_H[r]|≤C' sqrt(n)L², and P=2^{−t}. Let X count the t-subsets of U dominating N_H[r]. As in Section 1 the overlap ratio is ≤exp(b_r P²2^i/(1−P)²). Choose C2 so b_r P≤0.01L². For i≤t/2 the ratio is 1+o(1), uniformly in r, since b_r P² 2^{t/2}=(b_r P)2^{−t/2}=o(1). For i>t/2 the overlap probability is at most (t²/(|U|−t))^{floor(t/2)}=exp(−(3ln2/16+o(1))L²), whereas the ratio is ≤exp(0.02L²). Thus E X²/(E X)²=1+o(1) uniformly, and a block contains a dominating t-subset with probability ≥1/2 for all sufficiently large n. Different blocks use disjoint cross bits, so failure for a fixed r is at most 2^{−Ω(n^{1/4})}. Union over r proves the desired property.

In this template alternative clique parts differ by at most two vertices in either direction, since H has clique number at most two. The multiplicity is O(n^4); the degree, lower and upper failure estimates just obtained beat this loss. The typical structure theorem and pair transfer therefore establish the theorem for uniform distinct graphs avoiding the complement of C6.

The new half-logarithmic scale illustrates that complementation of the C6 structural family changes the cop number qualitatively: the original C6-free model has c=2 whp, its complement has c growing like half of log_2 n. Determining the bounded-width or second-order law in this exceptional complementary case remains open here.
