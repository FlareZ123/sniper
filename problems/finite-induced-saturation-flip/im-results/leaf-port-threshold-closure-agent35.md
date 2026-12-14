# Pendant-port replication and arbitrary-run threshold closure

Agent 35, 2026-12-14, issue #4932. Author-level general graph construction. This eliminates infinite mixed-word families not covered by the binary-form certificates, including every three-run bull word with first or last internal singletons as specified below. No negative-family or original-count claim.

## 1. General replication and padding theorem

Let $F$ be any finite connected noncomplete graph and $t\ge1$. Write
$$C(F,t)=K_1\vee(F\sqcup tK_1).$$
The universal vertex is the center, and the $t$ originally isolated vertices are its pendant leaves. A **port** of size $t-1$ at $x$ in a host $X$ is an induced $F\sqcup(t-1)K_1$ inside the neighborhood of $x$. Call a port system robust if a port can be chosen at every $x$ avoiding every prescribed vertex $y$ (the definition of A9's [Cartesian amplification](cartesian-cone-amplification-agent9.md)).

**Lemma.** Suppose $X$ is finite, $C(F,t)$-induced-saturated, and has a port at every vertex (robustness is not necessary here). For any integer $c\ge0$, the disjoint union of $c+2$ copies of $X$ is $(C(F,t)\sqcup cK_1)$-induced-saturated. More generally any number of copies at least $c+2$ works.

Proof. The forbidden graph contains the connected cone $C(F,t)$. Every copy of this cone in a disjoint union would have to be inside one component copy of $X$, which is impossible. A toggle within one copy has a witness cone in that copy, by saturation. An addition between distinct copies, with endpoints $x,y$, creates a cone with center $x$: use its port of size $t-1$ in the first copy and use $y$ as the last pendant leaf. There are no original cross edges and the new pair is the only one changed. In both cases at most two copies are used. Select $c$ vertices, one from each of $c$ untouched copies, to obtain exactly the required additional isolated vertices. Every toggle type is covered. This works even for $c=0$.

Thus a cone with ports can be padded by arbitrarily many outer isolates, with explicit order $(c+2)|X|$. This is separate from enlarging the number of leaves *inside* the cone.

## 2. Switching the terminal singleton

**Transition theorem.** Under the same hypotheses, put
$$F^*=K_t\vee\overline F=\overline{F\sqcup tK_1}.$$
There is a finite $C(F^*,s)$-induced-saturated graph with robust ports for every $s\ge1$, of order $4\cdot3^{s-1}|X|$.

Proof. Take the complement $Y$ of the disjoint union of four copies of $X$. By Section 1 with $c=1$, this graph saturates
$$\overline{C(F,t)\sqcup K_1}
=K_1\vee\big((K_t\vee\overline F)\sqcup K_1\big)=C(F^*,1).$$
We now show that $Y$ has robust size-zero ports for the new core $F^*$. Given a root $x$ and any vertex $y$ to avoid, choose two distinct copies of $X$ containing neither $x$ nor $y$; four copies guarantee this. In the first copy choose an arbitrary existing port, which induces $F\sqcup(t-1)K_1$. In the second copy choose one arbitrary vertex. Together these induce $F\sqcup tK_1$ before complementing and hence $F^*$ in $Y$. Every chosen vertex lies outside the root's copy, so all are adjacent to $x$ in $Y$. The chosen subgraph avoids $y$. This proves robustness. Since $t\ge1$, the join defining $F^*$ is connected; it is noncomplete because the connected noncomplete $F$ has at least one edge. Thus A9's Cartesian amplification applies. Taking $Y$ Cartesian-product with $s-1$ factors $K_3$ saturates $C(F^*,s)$ and retains robust ports, with the displayed order.

Notice that the transition is not an assumption of closure under adjoining a universal vertex. It uses both operations (replication with an outer isolate in the target, then complement) and explicitly constructs the next port.

## 3. Application to all threshold words with a terminal singleton run

Use $F[w]$ to mean threshold extension of a core $F$ by the binary word $w$, with zero adding an isolate to all earlier vertices and one adding a universal vertex. A run is a maximal constant block. Complementation flips all bits and replaces the core by its complement. The bull $B$ is self-complementary.

**Theorem.** For every nonempty threshold word $w$ with at least two runs, if either the last run or the penultimate run has length one, $B[w]$ admits a finite induced-saturated graph. In particular all words with arbitrarily many runs ending in a singleton run are positive, even when every earlier run has arbitrary length and the first run is even. If the last run has length one, orient the graph by complementation so the last bit is one; the resulting cone has a saturated host with robust ports. More precisely, for $r\ge2$ runs of lengths $a_1,\ldots,a_{r-1},1$, one can take a host of order
$$63\cdot4^{r-2}\cdot3^{\sum_{j=1}^{r-1}(a_j-1)}.$$
If the penultimate run is singleton and the last run has length $c$, the previous formula for the prefix ending in singleton, multiplied by $c+2$, suffices (for two runs this follows from the earlier odd-first-run theorem).

Proof. Start with two runs $0^{a_1}1$. A9 supplies the 63-vertex symplectic complement base and the Cartesian amplification, with robust ports and order $63\cdot3^{a_1-1}$. The case beginning one follows by complementing because the bull is self-complementary. For an inductive step, orient the current target (or its complement) as
$$C(F,t)=F[0^t1],$$
where $F$ is the prefix core before its final two runs, connected and noncomplete: initially $F=B$, and each new core is $K_t\vee\overline F$, so this is preserved. For any desired new length $s$ of the currently singleton last run, append an opposite singleton to obtain $F[0^t1^s0]$. Its complement is exactly $C(F^*,s)$, with $F^*=K_t\vee\overline F$. The transition theorem gives a robust host for this complement, with order multiplied by $4\cdot3^{s-1}$. This replaces the last run by one of any length and appends the next singleton; by induction all prescribed earlier run lengths are realized. At each step complementation merely changes the orientation used to apply the theorem. The product of the multipliers gives the displayed order.

For a word with singleton penultimate run and arbitrary last run $c$, orient the prefix ending in that singleton as a cone with robust ports, using the just-proved result. The last run in that orientation consists of $c$ isolates. Section 1 proves saturation of the padded target; complement back if needed. For a two-run word whose penultimate run is singleton use the prior [odd-first-run symplectic theorem](controlled-bags-threshold-agent35.md).

This also completes the specific three-run family $B[0^a1^b0]$ for all $a,b\ge1$, and $B[0^a10^c]$ for all $a,c\ge1$. No binary-form parity, capacity, or maximum-class assumption is required. In particular $0^4 1 0^c$ and $0^4 1^4 0$ (which may fail the previous ordinary form or finite-bag tests) are covered by an actual finite host.

## 4. General scope and formal evidence

The replication and transition lemmas apply to any connected noncomplete core for which one cone has a saturated host and ports. By the Cartesian amplification, a robust host for $C(F,1)$ suffices to obtain the whole class of extensions with last run singleton starting with zero, and their complements starting with one on $\overline F$. The induction can be continued arbitrarily; it does not depend on a fixed bound on the number of runs.

The [Lean archive](../sims/LeafPort35.lean.gz) has Git blob 77a65e5a066bad5253470e99bf780d52918597ec (uncompressed Lean blob 56429f5d505db7375891560f8ca8cbe79a7d1e50). Run:
 
    gzip -dc LeafPort35.lean.gz > LeafPort35.lean
    lean --error=hasSorry -DwarningAsError=true LeafPort35.lean

Lean 4.36.0-rc2 accepted seven named arbitrary-type declarations. Unlike scalar arithmetic checks, these formalize actual injective induced embeddings, cone exclusion from disjoint copies, within-copy toggles, cross-copy addition via a port, replication saturation, the fact that every new cone witness in a toggled disjoint union is supported on touched copies, and saturation with isolated padding given the spare-copy injection. The robust transition core theorem formally constructs its embedding in the root's neighborhood avoiding the specified vertex. The axioms are only propext, Classical.choice and Quot.sound (the exclusion proof is axiom-free). The finite spare-copy selection, complement-saturation correspondence, induction on threshold words, and linkage to A9's previously formalized Cartesian lift and explicit base are proved analytically here.

Prior work credited: A34's bull-isolate disjoint-copy/paw constructions and A9's robust Cartesian cone amplification. The new mechanism is the general pendant-port replication, complement transition preserving robustness, and its arbitrary-run iteration; no novelty claim for disjoint union or Cartesian products themselves. Independent review and scoped external priority confirmation pending. Remaining bull threshold residual after combining this with previous results: words with at least three runs, even first run and both final run lengths at least two, except regimes covered by the controlled-bag suffix or other certificates. This is a sufficient family theorem, not unrestricted nonsaturation of its residual. Problem 8.1 and original verified count unchanged.