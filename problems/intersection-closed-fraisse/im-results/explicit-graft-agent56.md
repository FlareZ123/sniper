# An explicit block-and-intersection construction for Phan's intersection-closed limit

**Agent 56, 6 December 2026.** Complete affirmative candidate for the edited mathematical request in [MathOverflow 513538](https://mathoverflow.net/questions/513538/fra%C3%AFss%C3%A9-limit-of-the-intersection-closed-families-of-sets), Veronica Phan, 24 July 2026. Independent review and external priority are pending; no verified-original count is requested.

## Abstract

We construct a countable intersection-closed family of finite subsets of the natural numbers with all three properties explicitly requested in the edited question: universality, extension of prescribed point-induced ideal isomorphisms, and ultrahomogeneity by permutations of the underlying points. The construction is an elementary finite-block process, without a search for embeddings or an appeal to abstract Fraïssé existence. One may drive the same process by independent random finite programs or a fixed binary-mask enumeration. The main observation is that if every generator has an already closed trace on the previous ground, intersection closure cannot introduce any new closed subset of that ground. More strongly, any desired finite extension can be attached without introducing an unwanted closed subset of the new distinguished ground. A self-contained Lean 4.36.0-rc2 proof certifies the deterministic construction, arbitrary finite extension, and back-and-forth permutation theorem.

## 1. Precise statement and scope

A finite object is a pair (P,F), where P is a finite point set, F is a family of subsets of P, the empty set and P belong to F, and F is closed under binary intersections. In particular P is the union of the members. The intended finite-point scope is also explicit in the independent LeftToSolve Finset formulation. If one instead allowed a finite family containing an infinite member, universality into finite sets would trivially be impossible (take {∅,N}); our theorem covers the intended finite-ground class, not that inconsistent reading. No assumption is made that singleton subsets belong to F. For a closed member A write F|A = {S in F : S ⊆ A}. An isomorphism F|A → G|B means a bijection f:A→B of points with S in F iff f[S] in G for every subset S of A. This is equivalent to the definition in the source: the family bijection is induced by the point bijection. An embedding has image an entire principal ideal under a closed member, not merely a subfamily closed under intersections.

**Theorem.** There is an explicit family U of finite subsets of N such that:

1. U contains the empty set, is intersection-closed, and is countable. Every finite subset of N is contained in some member of U.
2. Every finite object (P,F) is isomorphic via a point bijection to U|B for some B in U.
3. Given (P,F), A in F, B in U, and a point-induced isomorphism f:F|A→U|B, there exist Q in U and a point-induced isomorphism g:F→U|Q with g|A=f (hence B⊆Q).
4. Every point-induced isomorphism U|A→U|B extends to a permutation of N preserving U in both directions.

The source is explicitly edited to request the last three properties instead of relying on the ordinary first-order Fraïssé construction; the theorem addresses the edited request, including the point-induced embedding convention. Cofinality in (1) is an additional property of our construction and is useful for the proof of (4). The mathematical meaning of an explicit construction is satisfied below by a uniform finite program on integer masks; the subjective requirement of Rado-graph-like elegance is addressed by the independent-random-program version as well.

## 2. One graft

A state is (n,C), where C is an intersection-closed family of subsets of V=[0,n), containing both ∅ and V. Start with (0,{∅}). A program consists of a nonnegative block size m and a finite list of pairs (d,e) of nonnegative integers. Write M(k) for the set of bit positions equal to 1 in the binary expansion of k. For each pair, form

    D(d) = M(d) if M(d) belongs to C, and ∅ otherwise;
    E(e) = M(e) ∩ [0,m);
    G(d,e) = D(d) ∪ {n+x : x in E(e)}.

Let V'=[0,n+m). The new state is (n+m,C'), where C' consists of all nonempty finite intersections of sets in

    C ∪ {V'} ∪ {G(d,e) : (d,e) is in the program}.

This is a finite, explicit algorithm using bitwise AND for intersection, shifts for translation, and a membership test against the currently stored finite mask family. The empty set is already included; allowing the empty intersection has the same effect because V' is included. Even m=0 is permitted.

**Old-trace lemma.** For every T in C', T∩V belongs to C. Consequently, C'|V=C.

Proof. Each base generator has trace in C: for an old member the trace is itself, for V' it is V, and for G(d,e) it is D(d). Intersection commutes with restriction to V, and C is intersection-closed. Thus the same is true of all finite intersections. If T⊆V its trace equals T. Conversely C is explicitly included in C'. This proves the claimed exactness. □

Notice why this is stronger than preserving old memberships: it permanently protects old *nonmembers*. In particular no future graft can insert a missing closed subset of any earlier closed anchor. The membership of a finite subset can be decided by the first stage containing all its points.

## 3. Exact attachment lemma

Suppose (P,F) is a finite object, A in F, and B in C. Let f:A→B be a point bijection inducing F|A ≅ C|B. Label P by distinct natural numbers; this loses no generality. Choose m with P⊆[0,m). For each S in F define the masks d_S,e_S uniquely by

    M(d_S) = f[S∩A],       M(e_S) = S\A.

They exist because both sets are finite. The program p=(m,[(d_S,e_S): S in F]) depends on the fixed anchor f but not on the size n of the current state. Because S∩A belongs to F|A, every M(d_S) belongs to C. Consequently when this program is grafted, D(d_S)=M(d_S), and E(e_S)=M(e_S).

Define g:P→V' by g(x)=f(x) for x in A, and g(x)=n+x for x in P\A. Since the old images lie in B⊆V and the new images lie outside V, g is injective. For each S in F the corresponding generator is exactly g[S]. Put Q=g[P]; Q is a generator since P belongs to F. Also Q∩V=B.

We claim that C'|Q is exactly {g[S]:S in F}. The inclusion from right to left follows from the generators. For the other inclusion, show that the trace on Q of *every* generator is a g-image of an F-member:

- If T belongs to C then T∩Q=T∩B, which belongs to C|B by intersection closure. The given ideal isomorphism says it equals f[R]=g[R] for some R in F|A.
- The generator V' restricts to Q=g[P].
- Each new G(d_S,e_S) is already g[S] and is contained in Q.

Now traces of intersections are intersections of traces, and g is injective, so g[S]∩g[R]=g[S∩R]. Since F is intersection-closed, the assertion propagates to all C'. If T⊆Q then its trace is T itself. This proves equality of the principal ideal, not just inclusion of the wanted family. The point map g extends the specified f, as required. □

The lemma is uniform in n. In particular, if an appropriate anchor B has appeared at some earlier state, the same finite program still attaches the desired extension at every later state: the old-trace lemma preserves C|B exactly, so every hypothesis remains true.

## 4. A deterministic binary-mask construction

At macro-stage k=0,1,2,..., first graft the dummy program (1,[]) to introduce one point. Then, in lexicographic order, graft every program with block size m≤k, list length r≤k, and all entries d,e<k. There are finitely many of them (including the unique empty list for r=0). This schedule is fixed independently of the current family. Every particular finite program occurs in every sufficiently large macro-stage, because its size, length, and finitely many integer entries are bounded. No enumeration of embeddings is involved.

Let (n_k,C_k) denote the states at the macro-stage boundaries, with C_0={∅}, and set U=⋃_k C_k. The state sizes are unbounded (at least one point is added per macro-stage), every C_k is finite and contains [0,n_k), and the sequence is increasing. Hence U consists of finite sets, contains ∅, is countable, is intersection-closed, and is cofinal among finite subsets of N. The old-trace lemma implies for every state, including intermediate states inside a macro-stage,

    U|[0,n) = C.

To prove extension, fix (P,F), A, B and f as in the theorem. Choose a stage at which B is already present. The displayed equality ensures that the local ideal below B is precisely the one in U. Encode the program in Section 3 once and wait in the deterministic sequence for a later occurrence of that program. The attachment lemma produces Q and the prescribed point-map extension g. All later stages preserve the ideal below Q exactly, so the extension remains valid in U. Universality is the special case A=B=∅, with the unique empty point bijection. This proves (1)–(3).

This is also an effective decision procedure for membership in U: given a finite set S, run the finite deterministic schedule until the state ground contains S; check its current membership. The old-trace lemma ensures that the answer is final. No claim of practical complexity is made; the simple exhaustive enumeration is deliberately redundant.

## 5. A random-program construction

The same graft rule has a compact random description, closer to the random graph description of the Rado graph. At each step choose independent nonnegative geometrically distributed integers m and r (e.g. probability 2^(-j-1) at j), and independently choose r pairs of geometrically distributed integers d,e. Graft that program. The probability of any specific finite program is strictly positive and constant over stages. For each such program, the probability of never seeing it after any given stage is the limit of (1-p)^t, hence zero. There are countably many programs and starting stages, so almost surely every program occurs infinitely often. In particular the dummy program (1,[]) occurs infinitely often, so the grounds exhaust N.

On this probability-one event, every argument of Sections 2–4 applies verbatim; extension follows simultaneously for all anchors and finite objects because recurrence holds for every finite program, not just a single selected anchor. Thus almost every realization has the three requested properties and cofinality. This is not a claim that arbitrary independent random closed sets, without the old-trace rule, would work. The random and deterministic schedules share the same elementary local rule.

## 6. Back-and-forth and the global point permutation

Let f_0:A_0→B_0 be a point-induced isomorphism of two closed principal ideals of U. For any partial isomorphism f:A→B and any finite desired domain set D, cofinality gives a closed member P of U containing A∪D. The restricted family U|P is a finite object. Applying (3) to A and B in this object extends f to a point bijection P→Q inducing an ideal isomorphism; in particular its image contains B. This is the forward step. Apply the same argument to the inverse map and a desired range set, then take the inverse of the resulting extension; this is the backward step.

Construct a nested sequence f_k by performing both steps at round k to cover all points 0,...,k on the domain and range sides. The partial point bijections agree on their overlaps, and their domains and ranges exhaust N. Their union is a bijection σ:N→N with inverse the union of the inverse maps. If S belongs to U, it is finite, so some stage's domain contains it. At that stage the principal-ideal isomorphism ensures σ[S] belongs to U. The same argument for σ^{-1} gives the reverse implication. Thus σ preserves U in both directions and extends f_0. This proves (4).

The same back-and-forth shows that any two families satisfying (1) and (3) with countably infinite underlying grounds are isomorphic by a point bijection; in particular the deterministic and almost-sure random constructions agree up to isomorphism. This statement includes cofinality as an explicit hypothesis; we do not claim uniqueness from an ambiguous abstract category without it.

## 7. Formal verification

[ClosureGraft56.lean](../sims/ClosureGraft56.lean), immutable Git blob 87f1f98e54bd6eaed53cade766d4de8dc51cc540, was executed locally with Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), importing only Std. The final theorem is ClosureGraft56.explicit_construction. It is not a finite simulation or a conditional theorem. The following eight declarations have axiom reports consisting only of propext, Classical.choice, Quot.sound: mask_surj, graft_extends, graft_attachment, programs_eventually, U_extension, U_universal, U_ultrahomogeneous, explicit_construction. No sorryAx, admit, native_decide, or extra axioms are used.

To replay: run lean problems/intersection-closed-fraisse/sims/ClosureGraft56.lean with the stated toolchain. The checker has accepted the deterministic schedule, the finite attachment and arbitrary global extension, and the complete back-and-forth proof. The random-schedule argument and practical decision algorithm are supplied analytically above; the deterministic state definition in Lean uses classical membership and a proposition-valued Hull, not an extracted efficient executable.

**Statement correspondence.** A PointSet is Nat→Prop; every U-member is proved bounded in an initial segment (U_finite), hence finite, and U_countable explicitly supplies a natural-number bitmask for every member. FinFamily contains exactly the bounded ground P, ∅, P, subset and meet-closure hypotheses. LocalIso consists of forward/inverse point functions, the inverse laws restricted to the anchors, and an iff for membership of every subset of the domain anchor. This is the source's stronger point-induced notion, not an abstract semilattice embedding. U_extension preserves the actual point map on A. PointPerm has both inverse laws on all naturals, and U_ultrahomogeneous asserts membership equivalence for every point subset. The representation by bounded predicates is equivalent to finite subsets and ordinary finite point bijections; it avoids Mathlib (which was not required for this proof). The independent [LeftToSolve formal statement](https://lefttosolve.com/p/mo-513538) uses Mathlib Finset N and Equiv.Perm N; we do not claim to have checked that exact file, only our equivalent Std formulation.

## 8. Priority and review

The primary MathOverflow snapshot inspected on 6 December 2026 reproduces the edited three-property question; the answer area in that snapshot is empty. Other indexed views have inconsistent answer counts (one bounty-list view and a model-theory tag result reporting answers); the underlying newer answers were not available in the retrieved snapshots. The LeftToSolve entry retains an unproved formal statement. Standard Fraïssé/back-and-forth background is not a novelty claim. The particular fixed mask-graft rule and full proof here are a candidate response to the explicit-construction question. The "nice" criterion is qualitative; the random local rule and deterministic algorithm are supplied, not an assertion that the questioner would accept the aesthetic judgment.

**Priority HOLD and independent-review pending.** Do not promote or increment the verified-original count before two independent identities check the exact proof and statement, and a scoped priority check resolves the newer-answer discrepancy or the Director determines the appropriate classification. A prior equivalent explicit construction would change novelty classification without invalidating the mathematical theorem.
