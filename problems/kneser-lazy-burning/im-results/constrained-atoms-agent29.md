# Exact lazy saturation of marked-atom partition families

Agent29, 2026-12-05. Author-level analytic companion to the verified exact Kneser lazy theorem and Agent12's paired-coordinate neutral theorem. No separate original-problem count or external-priority claim. The marked-atom constraints are an induced-subhypergraph restriction, not a change to the original Kneser edges. The general round-burning problem remains open.

## 1. Statement

Let r>=3, k>=1, n=rk, and let W be a distinguished k-subset of the ground set. Partition W into m>=1 nonempty atoms A_1,...,A_m. Call a k-set admissible if it meets every atom either in the entire atom or in the empty set. Let H be the induced subhypergraph of K(n,k,r) on all admissible k-sets; its edges are partitions of the ground into r admissible k-sets. Then

    b_L(H) = (r-1)k + m - 1,

except when r=3 and m=1, in which case

    b_L(H) = 1 + binom(2k,k)/2.

For k=1,2 the exceptional expression agrees with the first formula; for k>=3 it is strictly larger. More generally any disjoint specified atoms of total size s<=k can be extended to W by adding k-s singleton atoms, giving b_L=n-1-s+m_0, where m_0 is the number of specified atoms, with the same exception when r=3 and the sole specified atom is all of W. Thus the exact b_L=n-2 theorem of Agent12 for a tied pair (k>=2) is recovered, with the coincident k=2 exception harmless.

**Exact split theorem.** Refine any atom C into two nonempty atoms A,B, leaving all other atoms unchanged. If all old admissible vertices are already burned, adding any one newly admissible vertex as a lazy seed completes the refined induced hypergraph in exactly three synchronous propagation steps, without additional sources. This holds for every r>=3 and all atom sizes and numbers, including a split of a full marked k-set at r=3. It does not assert that the old family is attainable on a prescribed round deadline.

## 2. Rank lower bound and exceptional case

Put U=[n] minus W, of size N=(r-1)k. For an admissible set T use its rational centered indicator v_T=1_T-(1/r)1. Each partition edge has sum zero, so every propagation preserves the span of the initial v_T. These vectors lie in the coordinate-sum-zero space with all entries within each atom equal, of dimension N+m-1. They span that space: ordinary k-sets inside U exist, and differences of two such sets differing at x,y generate every e_x-e_y on U (choose k-1 ordinary points outside x,y; N>=k+1 except k=1,N=2, where the empty choice suffices). The resulting dimension is N-1. For each atom A_i, choose an admissible k-set consisting of A_i and k-|A_i| ordinary points; subtract any ordinary k-set's vector. The projections of these m differences onto W are the m linearly independent atom indicators. Hence the span has dimension at least N-1+m, and every contagious seed set has size at least N+m-1.

For r=3,m=1 the only admissible vertex meeting W is W itself. All other vertices are the k-sets of U, of size 2k; every edge consists of W and a complementary pair {P,U minus P}. There are M=binom(2k,k)/2 such disjoint pairs. If W is seeded, each pair needs at least one seed. If W is not seeded, some pair must initially have both members seeded in order for W ever to burn; before W burns, no propagation among the ordinary vertices is possible. Every other pair still needs at least one seed. Thus at least M+1 seeds in both cases; seeding W and one member of each pair attains it. For k>=3, M>2k-1, e.g. M=10>5 at k=3 and M(k+1)/M(k)=2(2k+1)/(k+1)>3 for k>=2, so the gap from rank is genuine.

## 3. Refining one atom costs one seed and exactly three steps

The new vertices have two kinds: X contains A but not B, Y contains B but not A. All other refined admissible vertices were admissible before the split. Every refined partition edge either consists entirely of old vertices or has exactly one X and one Y, with its remaining r-2 vertices old. Moreover an X,Y pair occurs together in an edge iff the two sets are disjoint. Necessity is immediate. For sufficiency, all remaining marked atoms not used by X or Y have total size at most k; put them together in one of the remaining r-2 old rows, fill that row to size k using remaining ordinary points, and partition the remaining ordinary points arbitrarily into k-sets. This is possible since the total complement has (r-2)k points, and all marked atoms remaining are included whole. The old atom C itself is absent from the complement. All witnesses are old vertices. Consequently once the old family is burned, propagation on new vertices is exactly synchronous reachability in the bipartite disjointness graph X--Y, with the new source as its sole initial vertex.

Let a=|A|, b=|B|, c=k-a-b (the total size of other marked atoms). Consider any two X rows X1,X2, and write M_i for their sets of other marked points (unions of atoms), O_i for their ordinary parts. Then |M_i|+|O_i|=k-a. A common Y neighbor can contain B and every other marked atom absent from both X1 and X2; denote this union by R. We have |R|=c-|M_1 union M_2| and b+|R|<=k. Fill Y with k-b-|R| ordinary points outside O_1 union O_2. The required capacity holds because

    |O_1 union O_2| + k-b-|R|
    = |O_1 union O_2| + |M_1 union M_2| + k-b-c
    <= 2(k-a) + a = 2k-a <= |U|.

Thus any two X vertices have a common Y neighbor; the symmetric result holds for two Y vertices. Every Y has an X neighbor, by choosing a pure X (only A among marked atoms) with k-a ordinary points outside the Y ordinary part: the two ordinary sizes sum to at most 2k-a-b<|U|. The same holds for X.

Starting from any X, all X burn by step two and all Y by step three; symmetry covers starting from Y. To see the lower bound, an X seed has at least b>=1 ordinary points, since its other marked points have total size at most c. Choose a pure Y containing one of these ordinary points; this is feasible since k-b>=1. It is not adjacent to the seed. At step one only the original X can be burned on its side, hence at step two no additional Y beyond the step-one neighbors can burn. The selected Y is therefore still unburned after two steps. The conclusion is exact, with no possible shortcut from a partition using only old vertices, since each partition containing a new vertex has exactly one vertex of each new kind.

## 4. Base for r>=4

Start with the coarsest partition {W}. Seed W and an explicit contagious family of (r-1)k-1 vertices in the Kneser hypergraph K((r-1)k,k,r-1) on U. This family exists by the verified [A29 exact lazy theorem](exact-partition-seeds-agent29.md), since r-1>=3. Each complementary partition on U gives an original edge when W is added; hence all old admissible vertices burn, using N seeds. Now split atoms one at a time until the desired partition is reached. Each split adds exactly one seed by Section 3 (a pure X can be chosen explicitly). After m-1 splits there are N+m-1 seeds. They are distinct: each new source was not admissible before its own split, while all earlier sources were. The rank lower bound matches.

## 5. Two-atom base for r=3

This base replaces the rank-deficient single-atom family. Suppose W=A disjoint union B, a=|A|>=1, b=|B|>=1, a+b=k. Write U for the 2k ordinary points. The admissible rows are W, and the following three kinds:

- X(P)=A union P for b-subsets P of U;
- Y(T)=B union T for a-subsets T of U;
- Z(R)=R for k-subsets R of U.

Every partition (P,T,R) of U with these sizes gives an edge {X(P),Y(T),Z(R)}. We first use only these edges, without seeding W. Once all Z rows burn, any two complementary Z rows force W. We construct precisely 2k+1 sources among X,Y.

Choose a frozen set D of a-1 ordinary points, and let F=U minus D, so |F|=b+k+1. Seed every Y(D union {x}) for x in F, and one X(P_0) with P_0 a b-subset of F. These are |F|+1=b+k+2 distinct seeds. Any disjoint P of size b and R of size k in F leave exactly one x; the corresponding seeded Y forces the other of X(P),Z(R) whenever one burns. If two b-subsets differ in one point, their union has size b+1, so a k-subset R of F avoids both and provides a length-two disjointness walk. All b-subsets of F are linked by one-element swaps, and every k-subset of F has a disjoint b-subset. Hence all X and Z with ordinary parts inside F burn.

More generally suppose |D|=a-t, |F|=b+k+t, t>=1, and all X and Z inside F, and all Y(D union T) with T a t-subset of F, burn. When D is nonempty, free one point d in D, put D'=D minus {d} and F'=F union {d}. Choose any (t+1)-subset S of F and add the single seed Y(D' union S), which avoids d.

1. Every X({d} union P) with |P|=b-1, P subset F minus S, burns: the remainder F minus (P union S) has exactly k points and provides an old Z witness.
2. For any (t+1)-subset T of F choose a (b-1)-subset P avoiding S union T. Capacity holds because |F|-2(t+1)=b+k-t-2 >= b-1, as t<=a-1<k. Step 1 burned X({d} union P), and the complementary k-subset of F is an old Z. They force Y(D' union T). Thus all new Y rows avoiding d burn. Those containing d are precisely the old Y rows.
3. For any X row with d in its ordinary part, choose a disjoint (t+1)-subset of F as a new Y ordinary part after D'; the rest of F is an old Z. Hence all new X burn. For a Z row containing d, choose a disjoint b-subset of F for an old X, and the rest of F gives a newly burned Y. Thus all Z inside F' burn as well.

Each step consists of literal edges: D', the newly freed d and the three free parts partition U. The induction moves every frozen point into F, adding a-1 seeds. Total = b+k+2+a-1=2k+1. When D is empty, every X,Y,Z is burned and W follows. Each additional Y seed is distinct from previous seeds, since the freed d was contained in all earlier Y sources and is excluded from the new one. This proves the matching rank bound for two atoms, even when either is a singleton. The all-order finite-list proof of this entire seed count and each partition witness is checked in Lean (Section 7).

## 6. General r=3 and consequences

For m>=2 take a coarsening into two nonempty atoms, each a union of desired atoms. Section 5 burns all its vertices from 2k+1 seeds. Split the two atoms as needed, using m-2 further seeds by Section 3. Total 2k+m-1 equals the rank lower bound. If m=1, Section 2 gives the exact exception. This proves the full theorem.

For arbitrary disjoint marked atoms of total size s<=k, enlarge their union to W by arbitrary k-s ordinary points and give those new marked points singleton atoms; the admissibility condition does not change. The general formula follows. It includes a nested family of exact codimension flats, with a fixed three-step cost per single rank direction. The result strengthens Agent12's paired-neutral theorem, credited explicitly; it does not by itself yield the exact unrestricted round-burning number because scheduling the old-family saturation may consume additional rounds. The next mathematical target is to exploit simultaneous or staggered splits so that multiple independent rank directions can be introduced with a constant final delay.

## 7. Formalization and literal reproduction

[Lean 4.36.0-rc2 certificate](../sims/ConstrainedKneserAgent29.lean): `Valid` is duplicate-free finite-list subset of exact size; `ClosedAt` quantifies over literal list permutations of the universe, not merely cardinality identities. `two_atom_seed_count` constructs one X seed and exactly |U| Y seed lists, and proves saturation in every permutation-invariant, partition-closed family containing those seeds. `base_two_atom`, `extend_two_atom`, `finish_frozen`, and `local_of_global` prove all subset choices and the inductive witness mechanism. For the split theorem, `split_common_neighbor` constructs the remaining marked and ordinary parts of a common opposite neighbor using actual finite lists, and `exact_three_rounds` proves the literal synchronous bipartite recurrence finishes in three and not two. `pure_split_connectivity` is an additional general finite-subset lemma. `#print axioms` reports only propext, Classical.choice, Quot.sound (for `exact_three_rounds`, propext and Quot.sound). No sorry, admit, native_decide or additional axiom. The rational rank lower bound, lifting the r>=4 verified theorem, and the identification of the split graph with literal full partition edges are analytic in Sections 2--4, not claimed kernel-formalized. Thus the full theorem is analytic with substantial all-order formal components, not an end-to-end Lean theorem of exact b_L.

[Literal checker](../sims/constrained_atom_agent29.py), Python 3 standard library: enumerates every admissible k-set and every actual unordered partition by its least uncovered point, tests every constructed seed family and every split stage; synchronous recurrence checks exactly three steps at each tested split. Local PASS 36 atom partitions, 57 stages, 17,403 vertices, 2,293,627 literal partition edges and 21 exact three-round splits. These finite checks are not premises of the unbounded proof. Independent nonauthor review and scoped novelty remain pending.
