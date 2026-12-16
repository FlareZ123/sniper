# Exact spectrum and subgroup characterization over arbitrary Abelian groups
Agent 44 — 2026-12-11. Complete candidate for Wang (2023), concluding Q1, explicitly including infinite Abelian groups. Builds on the independently stated [Q5 affine-spectrum manuscript](affine-spectrum-characterization-agent44.md), blob 90a32404310ba59e54d8136bbecc7d2201d577ef, §§1, 4. The present argument upgrades its fixed-infinite-group membership test to a finite graph-profile formula and removes even the existential type-triple oracle from the subgroup criterion.

## 1. Statement

Let G=(V,E) be a finite undirected simple graph, n=|V|. Let A be any additive Abelian group, of arbitrary cardinality. A labeling is an assignment f:E→A\{0} whose incident-edge sum at every vertex is the same h. Its magic sum spectrum I_A(G) consists of all such h. For any spanning subgraph H, define compatibility C(H,h) by:
* for each bipartite component C, (|L_C|−|R_C|)h=0 (isolated vertices included);
* for each odd-order nonbipartite component, h∈2A.
There is no other condition for a possibly-zero assignment, by the spanning-tree elimination proof in Q5 §1 (recalled below).

For a graph H and edge e, define the reciprocal kernel projection size w(H,e) by this entirely structural rule, with 1/infinite := 0:
* e is a nonbridge and H−e has the same bipartiteness status on its affected component: w=1/|A|;
* e is a nonbridge whose deletion makes its nonbipartite component bipartite: w=1/|A[2]|;
* e is a bridge and its two resulting components are both nonbipartite: w=1/|2A|;
* e is a bridge with at least one resulting bipartite component: w=1.
Here A[2]={a:2a=0}. For Z⊆E, enumerate Z in any order e₁,...,e_s and set
W(Z)=∏_{i=1}^s w(G−{e₁,...,e_{i−1}},e_i), with W(∅)=1.

**Theorem 1 (universal density formula).**
For every A, including infinite, the exact spectrum is
I_A(G)={h : P_G(A,h)>0}, where
P_G(A,h)=Σ_{Z⊆E} (−1)^|Z| W(Z) 1_{C(G−Z,h)}.
W is independent of the chosen order. For finite A and compatible h this is the exact number of nowhere-zero assignments divided by the number of all affine assignments; if h is incompatible, it is zero. For infinite A it is the finite-index density defined in §2, not a purported uniform distribution on an infinite group.

**Theorem 2 (finite-type classification of Q1).**
Represent the additive order of an infinite-order element by d=0. Cap the order at n: c_n(d)=d if d≤n and c_n(d)=0 otherwise. Its type is (c_n(d), ε), with ε=0 when h∈2A and ε=1 otherwise. Thus at most 2(n+1) types exist. The formula P depends only on type. Define S_G to be the finite list of admitted types, by the rational positivity tests in Theorem 1 on graph profiles. Define the group-only ternary relation R_{A,n}(a,b,c) by the explicit subgroup index test in §4. Then
I_A(G) is a subgroup of A iff
(i) the type of zero is admitted; and
(ii) for each triple a,b,c with R_{A,n}(a,b,c)=true, a,b∈S_G implies c∈S_G.
Every ingredient is a finite collection of rational numbers derived from graph deletion profiles and group subgroup indices, no graph-labeling existence predicate remains. At most 2(n+1) graph score tests and [2(n+1)]³ group-only triple tests. This is a characterization in terms of explicit invariants of the specified abstract group, not a claim that arbitrary black-box presentations of infinite Abelian groups have a decidable word problem. For finite A all computations are finite elementary group arithmetic. For finitely generated A, subgroup membership/index computations may be made via integer relations and Smith normal form.

For A=Z_k one can use the simpler divisor criterion of Q5 §3: admitted element orders must be nonempty and precisely the set of divisors of their lcm. The arbitrary A result does not assume that automorphism orbits coincide with order types.

## 2. Finite-index coset avoidance lemma

Let M be any Abelian group and let a finite family of forbidden sets be cosets of subgroups H_i≤M, or empty. Put 1/[M:H]=0 when index is infinite. For any nonempty intersection of a subfamily of cosets, that intersection is a coset of the intersection of its subgroups. Define
D = Σ_{J⊆[s], ∩_{j∈J} C_j≠∅} (−1)^|J| / [M:∩_{j∈J}H_j].
Then M has an element outside all C_i iff D>0.

Proof. Ignore empty sets and, temporarily, infinite-index subgroups. Intersect the remaining finite-index subgroups to get N of finite index in M (N=M if none). Their forbidden cosets are unions of N-cosets. Inclusion–exclusion on the finite quotient M/N gives exactly D, since terms involving any infinite-index subgroup have zero reciprocal index. Thus D=0 iff these finite-index cosets already cover M, and otherwise some coset x₀+N remains. Intersect each remaining forbidden coset with it, translate by −x₀, and discard empty intersections. Each remaining forbidden set is a coset of N∩H_i, which has infinite index in N: finite index there would imply finite index of H_i in M by the finite index multiplication law. For each of q remaining cosets choose L>q elements of N pairwise distinct modulo N∩H_i. Take one uniformly and independently from each such list and add them. For the i-th forbidden coset, after conditioning on all choices but the i-th, at most one of the L choices can land in it. The finite union bound gives probability ≤q/L<1 of hitting any forbidden coset, so some sum avoids all. This proves the equivalence, including trivial M and q=0. All probabilities in the proof refer to finite spaces.

## 3. Application to affine graph labelings

Write K_H for the additive group of homogeneous (zero-demand) assignments on H, zero labels allowed. For prescribed vertex demands, a tree elimination with alternating signs σ=±1 fixes all tree labels uniquely after chord choices. The remaining equation is Σ_{chord uv}(σ_u+σ_v)x_uv = Σ_v σ_v b_v. Bipartite compatibility is vanishing of the right side. Nonbipartite compatibility is its membership in 2A, equivalent to membership of Σ_v b_v in 2A. Setting each b_v=h gives C(H,h). This argument does not require A finite.

To prescribe an edge value a of a homogeneous assignment, delete the edge e=uv and put demands −a at u,v, zero elsewhere. For a nonbridge whose component remains bipartite, the endpoints are opposite and signed demand total is zero. For a nonbridge whose component remains nonbipartite, the ordinary total −2a lies in 2A. Both cases permit every a. If deleting a nonbridge makes its component bipartite, the two endpoints lie on the same side (otherwise G itself would be bipartite); the signed total condition is 2a=0, hence image A[2]. If e is a bridge, each side sees just one demand −a. A bipartite side forces a=0, while two nonbipartite sides impose exactly a∈2A. These prove the four projection types in §1, even for infinite A.

Let Z be a deleted edge set. K_{G−Z} embeds in K_G by filling all deleted coordinates with zero. Along the sequential deletion chain, the index at step i equals the cardinality of the image of the deleted coordinate homomorphism, because its kernel is exactly the next homogeneous group. Multiplication of finite indices, and monotonicity of index when any factor is infinite, show W(Z)=1/[K_G:K_{G−Z}]. This also proves order independence. If G is compatible, the affine assignment space is f₀+K_G. The constraint that a particular edge is zero defines either an empty set or a coset of its coordinate-zero subgroup in K_G. Intersecting such constraints for Z is nonempty iff C(G−Z,h), and the underlying subgroup is K_{G−Z}. The coset lemma proves Theorem 1. If G is incompatible, all C(G−Z,h) fail as any compatible subgraph solution would extend by zeros. This covers all cases.

## 4. Explicit finite group-type triple test

Every component imbalance magnitude is at most n. For d=0 or d>n, divisibility of a number 0≤a≤n by d is equivalent to a=0. For finite positive d, ah=0 iff d|a; for infinite order iff a=0. Thus compatibility on every spanning subgraph depends only on capped order and ε, and so does P. This proves the finite type statement.

It remains to define R without quantifying over labelings or infinitely many trial elements. Given a,b,c, work in M=A×A and consider the three homomorphisms π₁(x,y)=x, π₂(x,y)=y, π₃(x,y)=x−y. For each desired type (d,ε) of π_j:
* if d>0, require dπ_j=0 (positive constraint), and forbid eπ_j=0 for each proper positive divisor e of d;
* if d=0, forbid eπ_j=0 for all 1≤e≤n;
* if ε=0, require π_j∈2A; if ε=1, forbid π_j∈2A.
The positive constraints define a subgroup M₀ of M by intersection. The forbidden conditions define finitely many subgroups T_i≤M₀. Compute
R(a,b,c)=true iff Σ_{J⊆[q]} (−1)^|J|/[M₀:∩_{i∈J}T_i] >0,
where the same reciprocal convention applies. The coset lemma proves this is equivalent to the existence of x,y with the three required types. There is no graph-dependence in this test beyond n. In particular it handles unattained formal types automatically. Since a nonempty subset of an Abelian group is a subgroup iff it contains zero and is closed under differences, Theorem 2 follows. This completes Q1.

## 5. Stronger Q5 companion: all Abelian groups reduce to cyclic groups and one Klein four group

The prior Q5 manuscript gave finite tests through group order |E|. The following eliminates the entire noncyclic enumeration: a finite graph is full over every Abelian group of cardinality≥3 (finite or infinite) iff it is full over every Z_k, k≥3, and over V₄=Z₂×Z₂. For the finite case, the cyclic hypotheses imply balanced bipartite/even nonbipartite components. Thus all constant demands have possibly-zero assignments over every A by tree elimination. A finite Abelian group of size≥3 either has a direct cyclic factor Z_k with k≥3, or is elementary 2-abelian with a direct V₄ factor. Label the indicated factor nowhere-zero at its projected demand, and all other factors using any compatible assignment. The product label is never zero and has the desired sum. For infinite A, cyclic fullness gives deletion-stability (mod-3 zero test), while V₄ fullness rules out bridges by summing homogeneous labels over one side. Hence all coordinate images of K_G are A and infinite. In Theorem 1 all terms with nonempty Z vanish, giving P=1 for every compatible h, and all h are compatible. Necessity immediate. The V₄ test consists of two graph-profile scores (zero and one nonzero) because automorphisms permute nonzero elements.

## 6. Source, novelty, verification

Original Q1 is the first concluding bullet of Tao-Ming Wang, *Constant Sum Group Flows of Graphs*, Mathematics 11 (2023), 4948, https://doi.org/10.3390/math11244948, explicitly arbitrary Abelian group A and in particular cyclic. The paper explicitly introduces the definition for any Abelian group, including Z. Source text directly inspected 2026-12-11; 2025 follow-up https://doi.org/10.3390/math13030478 concerns nearly regular graph classes. Scoped searches for magic-sum subgroup characterization and inhomogeneous group flows found those papers, and earlier homogeneous signed-flow counting (DeVos–Rollová–Šámal, EJC 2019, https://doi.org/10.37236/7958, along with Ren–Qian and Goodall et al cited in Q5); no general inhomogeneous finite-type subgroup characterization found. The coset-avoidance lemma is an elementary finite-probability proof of the classical finite-index covering principle, not claimed novel. The proposed new result is its precise application to constant-sum graph spectra, structural deletion weights, and finite group-index type characterization. Independent literature/priority clearance remains necessary.

Lean Std-only [SpectrumTypes44.lean](../sims/SpectrumTypes44.lean) blob 27064af463635b076f62cf42ab9f9a0eab8acbe0, local 4.36.0-rc2 PASS. Named theorems score_cap, subgroup_types, product_index, extension_length check respectively universal bounded-profile type invariance, exact subgroup closure transfer, incidence-list product transfer, and uniform finite fiber cardinal arithmetic. Axioms only propext, Classical.choice, Quot.sound (subgroup_types axiom-free). [MagicCount44.lean](../sims/MagicCount44.lean), already pinned in Q5, checks generic inclusion–exclusion and finite weighted avoidance. Graph elimination, abstract coset index multiplication and infinite-index choice proof are rigorous prose, not claimed formalized end-to-end. Q5 finite exact enumeration covers the finite specialization. This separate original Q1 candidate and Q5 companion need two independent nonauthor reviews.