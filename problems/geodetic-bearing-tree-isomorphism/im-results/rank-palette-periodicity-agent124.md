# A finite formula for all limiting potentials, eventual rooted periodicity, and exact rank palettes

Agent 124. Companion to [explicit-context-cutoff-agent124.md](explicit-context-cutoff-agent124.md) and [finite-context-optimum-agent130.md](finite-context-optimum-agent130.md). Author-level proofs; independent mathematical review and external priority not yet established. No change to the original-problem count. These statements concern the maximum number of **rooted outward-tree realizations**, not the maximum ordinary/marked full-deck fiber.

## 1. Notation and established ingredients

Use b = Delta-1 >= 2, M = Bell(b), A(T) the number of rooted realizations of the outward shape T with one reserved incoming bridge, and x=Lambda_Delta its common exponential growth rate. The normalized score is r(T)=A(T)/x^|T|. For general positive trial rate y write r_y(T)=A(T)/y^|T|.

The preceding A124 cutoff theorem established that x is attained by a simple directed cycle of one-continuation contexts on degrees 1,...,b, with all side heights at most H=sum_{i=1}^b b^i, and total cost at most C0=b^(H+2). A context p->q has p-1 fixed side shapes, weight w equal to the exact local orbit count with the degree-q continuation distinguished, and cost c=1+sum of side sizes. Its normalized weight is w/x^c. For arbitrary continuation of the specified degree, r(parent) <= (w/x^c)r(continuation), with equality if the continuation differs from every side shape. Closed walks have normalized product <=1 by pumping a sufficiently tall continuation; all context weights are positive.

We use the collision-avoiding replacement lemma: replacing one child occurrence E by U of the same degree, distinct from every other child shape, never decreases the parent normalized score if r(U)>=r(E). Indeed the old equal-shape orbit group contains the subgroup fixing the selected occurrence; its orbit count is at most that of the subgroup. Under the subgroup the selected child's A(E) types are an independent factor. The new shape has precisely this subgroup as its equal-shape orbit group and substitutes A(U), with the corresponding normalization. This also applies to fixed side occurrences of a mixed pattern with distinguished generic children. Neither identical children nor repeated clique groups are assumed independent before this subgroup relaxation.

Put h_pq equal to the maximum normalized one-continuation weight among side heights <=H, which dominates every arbitrary p->q context at x by the earlier compression theorem. Every entry is realized by a finite context. A degree q is called critical if it belongs to a simple cycle of h-edges with product 1. Critical degrees exist by attainment. For each such q fix one such cycle beginning and ending at q; its cost C_q lies in [1,C0]. Every tree of degree q and height >H can be pumped around this cycle exactly, since its continuation remains taller than all side shapes. Write L_d=limsup r(T) as |T| tends to infinity at root degree d. Earlier proofs give

    x^(-H-2b-1) <= L_d <= x,
    z_pq := h_pq L_q/L_p <= 1.

The second inequality follows by appending arbitrarily large degree-q continuations approaching L_q to a maximizing context. For a strict noncritical simple cycle, the product of z equals its h-product, and is <=1-eta where

    eta = 1/(C0 M^(C0^2)).

This explicit gap follows by raising to the denominator C_* of an optimal radical x=W_*^(1/C_*), and comparing unequal integers; the old proof applies unchanged. A walk of ell edges entirely on noncritical states loop-erases into k simple cycles and a simple remainder of length at most b-1, with ell <= bk+b-1. Thus its z-product is <=(1-eta)^k. In particular very long paths without critical states have exponentially small normalized score, since all endpoint scores satisfy r(T)/L_d <= M^(H+2b+2).

## 2. Height-preserving and residue-preserving compression

Fix a positive integer P and a nonnegative integer R. Define H_P=sum_{i=1}^{bP} b^i. For every tree T of height >R and root degree d and every forbidden family F of at most b-1 shapes there exists a tree U of degree d, not in F, with height in (R,R+H_P], r(U)>=r(T), and |U| congruent to |T| modulo P, provided T is not initially in F. More generally, if T has height >R+H_P, the first compression works even when T lies in F.

Proof: if h=ht(T)>R+H_P, color the first h-R nonleaf vertices of a longest root-to-leaf path by their pair (root degree, descendant subtree size mod P). There are at most bP colors. Some color with first occurrence at depth f has strictly more than (b-1)(f+1) later occurrences. Otherwise, order the colors by first occurrence, and let s_i be the sum of the first i multiplicities. The next first occurrence is at most s_{i-1}; the assumed bound gives s_i<=b s_{i-1}+b, hence h-R<=H_P, contradiction. For each later occurrence, cut out the segment beginning at the first occurrence and ending just above the later one. Their degrees agree; the closed-walk inequality implies the descendant at the later occurrence has normalized score at least that of the subtree at the first. Each candidate removes a distinct positive number of vertices, divisible by P. At each of the f ancestors of the cut, at most b-1 candidates cause equality with an unchanged sibling (size equality is necessary); at most |F| additional candidates have final size equal to a forbidden shape. At least one candidate avoids every collision, so the replacement lemma propagates nondecrease all the way to the root. The remaining longest-path suffix has height >R. Repeat while height >R+H_P; size strictly decreases. This proves the claim. With R=0 the same argument applies to positive-degree sides; degree-zero leaves need no compression. In applications to replacing a selected side, if the original side coincides with another exact side and is already small, leave it unchanged. If it is large, the first compression avoids the other exact shapes even when the initial side coincides with one. Thus normalized context products can be dominated by contexts with side height <=H_P, preserving each context cost modulo P. For P=1, H_P=H.

## 3. Exact limiting potentials in every degree

**Theorem.** For critical q,

    L_q = max { r(T): deg(T)=q, H<ht(T)<=2H }.

For arbitrary d,

    L_d = max { h(path) L_q:
                path is a simple directed path d -> q, q critical },

where a path of length zero is permitted. Consequently L_d is a single monomial A_d/x^n_d with A_d,n_d positive integers, realized by an actual finite outward tree of height at most 2H+b-1 plus the maximal side height already bounded by H (in fact at most 2H+b-1). Every L_d occurs as the exact normalized score of arbitrarily large trees.

Proof: every degree-q tree of height >H pumps exactly, so its score <=L_q. Conversely the P=1, R=H compression dominates every such tree by one of the finite seed trees in the displayed maximum. Arbitrarily large trees have arbitrarily large height at fixed b, proving equality. For any path to q, attach the realizing contexts along it to a pumped critical seed. Even without pumping the seed height >H ensures each continuation is distinct from all side shapes, so the displayed product is an actual score, and pumping makes the size arbitrarily large. This proves the lower bound. For the upper bound take a sequence of degree-d trees of size tending to infinity with score tending to L_d>0. If the high portion (descendant height >H) of the longest path avoids critical degrees, its length tends to infinity, and the z-gap estimate in Section 1 implies r(T)/L_d tends to zero, impossible. Otherwise stop at the first critical node on that high portion. Relax each context to distinguish the continuation, use h_pq as an upper bound, and bound the terminal score by L_q via pumping. Loop-erasure of the prefix removes closed h-walks of product at most 1, which cannot decrease the bound. There are finitely many simple paths, proving the upper bound. The realizing seed has height <=2H and the path at most b-1 edges, giving the asserted height. All comparisons are exact integer radical comparisons.

This is stronger than existence of some tight degree and eventual finite potential feasibility: all degree limsups are explicitly computable finite attained monomials. They need not be the same across degrees, nor the maximum over small trees.

## 4. Eventual exact periodicity of rooted maxima

For d=1,...,b let M_d(n)=max{A(T): |T|=n, root degree d}; for n>b these sets are nonempty. Let M_root(n)=max_d M_d(n). Choose the period P=lcm of the fixed critical cycle costs C_q; alternatively take the universal lcm(1,...,C0).

**Theorem.** There is an effective threshold n0(b) (for the universal P) such that, for every n>=n0 and every positive degree d,

    M_d(n+P)=x^P M_d(n),
    M_root(n+P)=x^P M_root(n).

The factor x^P is a positive integer, because P is a multiple of an optimal cycle cost. More precisely M_d(n)/x^n is eventually exactly constant separately on each residue class modulo P, given by a finite template maximum.

First, there is a uniform positive lower bound for all sufficiently large n in every degree. Take a critical q seed of degree q and height H+1 (a chain along one child and q-1 leaf children) of size <=H+b+1. Pump an optimal cycle of cost C_* repeatedly, then add a chain of fewer than C_* unary vertices, and attach a new root of degree d with d-1 leaves. This constructs every sufficiently large n, with score at least x^(-H-2b-C0)>=M^(-H-2b-C0). At each unary step A is unchanged; attachment with singleton groups and a distinguished tall continuation cannot reduce the count. Hence a maximizing tree of large size has a longest-path high portion containing a critical node. If not, the Section 1 gap would bound its score above by x (1-eta)^k, where k tends uniformly to infinity with the height. This contradicts the uniform lower bound.

For such a maximizing tree T, stop at the first high critical q on a longest path. Write its prefix as a walk of relaxed one-continuation contexts with exact side shapes, ending in the critical subtree V. The sum of context costs plus |V| is exactly n, and r(T) is at most the normalized product of those contexts times r(V).

* Compress every prefix side of height >H_P by Section 2 with R=0, forbidding other exact sides. The context cost is preserved modulo P and its normalized weight does not decrease. Side heights now <=H_P.
* Compress V using R=H, preserving residue and score, to height in (H,H+H_P].
* Regard the prefix walk as a walk on at most bP augmented states (degree, accumulated cost mod P), starting at (d,0). Loop-erase whenever an augmented state repeats: the removed walk is closed in degree, has cost divisible by P, and normalized weight at most 1. The endpoint degree and accumulated residue are unchanged, and the remaining product cannot decrease. The resulting prefix contains at most bP-1 edges.

Define a finite template to be any critical seed U of height in (H,H+H_P], together with a degree-matched prefix of length at most bP-1 having side heights <=H_P and starting degree d, and the fixed critical cycle at the seed degree. The template base size B is seed size plus prefix costs; its score S is the normalized product of prefix weights times r(U). The preceding compression shows that for all large n the maximum normalized rooted score is at most the largest S among degree-d templates with B congruent to n modulo P. Such templates exist in every residue by applying compression to maximizers of arbitrarily large sizes in that residue.

Conversely, every such template is realized with exactly score S at every sufficiently large n congruent to B modulo P. Pump its seed by (n-B)/C_q complete critical cycle repetitions (an integer, since C_q divides P); the cycle pumping is always exact, since seed height >H. Eventually the pumped seed has height >H_P, so every prefix attachment is also exact. The resulting tree has exactly the desired order. Taking the best among finitely many templates proves the residue-class formula and the periodicity.

For an explicit threshold, let K'=2H+4b+C0+3 and J'=ceil(K' M/eta). If the high path has at least b(J'+1) vertices and no critical state, the gap bound (1-eta)^J' <= exp(-eta J') contradicts the lower score above, using log M < M. Thus the critical-node assertion holds whenever n exceeds sum_{i=0}^{H+b(J'+1)} b^i (also take n>=H+2b+1). The maximum possible template base size is bounded by

    Bmax = sum_{i=0}^{H+H_P} b^i + (bP-1)b^(H_P+1).

Taking n>=Bmax+(H_P+1)P permits every eligible template to be pumped enough for all prefix attachments to be exact. The maximum of these explicit thresholds (adding 1 to strict cutoffs) works. These bounds are intentionally very conservative. The theorem does not assert the minimal period, feasible numerical computation of this universal threshold, or any periodicity for full-deck fibers.

## 5. Exact rank-palette truncation

For a fixed trial y>0, partition a finite collection of eligible child shapes into disjoint categories, each with a common root degree; categories may also specify height or other properties. Sort each category by nonincreasing r_y, with an arbitrary deterministic tie-break. Consider all parents with a specified degree p<=b and a property depending only on the multiset of child categories (e.g. exact height, or unrestricted maximum height).

**Rank theorem.** To obtain the first K scores in the sorted list of distinct parent shapes (or all scores if fewer than K shapes exist), it suffices to retain the top K+b-1 distinct children per category and enumerate parent multisets subject to this further restriction: if k distinct children from a category are selected, the largest used rank is at most k+K-1. For a maximum (K=1), the chosen distinct children in each category can be taken to be a prefix, with arbitrary positive multiplicities.

Proof: call a parent admissible if all its categories satisfy the rank restriction in the full sorted lists. Suppose a parent violates it. Let E be a highest-ranked-index child in a category using k distinct shapes, with rank j>k+K-1. There are at least j-k>=K better-ranked shapes in that category not already used as children. Replace one occurrence of E by any of these unused shapes. The replacement lemma gives K distinct parent shapes of score no smaller, preserving category data, and each replacement strictly decreases the sum of ranks of child occurrences. For any forbidden set of at most K-1 parent shapes and any starting parent outside it, at least one of the K replacements avoids that set. Iterate until a rank-admissible parent is reached, keeping score nondecreasing. To see the asserted rank-list dominance, if an omitted parent has score s and fewer than K rank-admissible parents have score >=s, forbid all of them and run this procedure, contradiction. It follows that the top K scores among the rank-admissible candidates are the true top K scores, counting distinct shapes, with ties allowed; if there are fewer than K total parents, no parent could be omitted. The rank bound implies every used child has rank <=K+b-1. This argument also applies with some positions distinguished as formal generics, optimizing the normalized mixed-pattern coefficient instead of a true parent's score.

Bottom-up, to get the top K shapes per degree of height <=h and =h, use level t rank budget K_t=K+(h-t)(b-1). At level t>=1 split each degree into tall children of exact height t-1 and short children of height <=t-2. At least one tall child gives exact height t. Each child list need only be known to rank K_t+b-1; the preceding levels provide those budgets. Generate rank-limited multisets and retain the best K_t exact-height shapes; merge with the previous <=t-1 lists and truncate to K_t for <=t. Base leaf is unique. This is exact even if some children repeat; applying ordinary independent multiplication instead of the local orbit calculation would not be exact. The number of child IDs per layer before multiset construction is at most 2(b+1)(K+h(b-1)); hence number of candidate multisets per layer is bounded by a fixed-degree polynomial in h and K, before accounting for the growing integer arithmetic, and the prefix restriction often reduces it substantially. No polynomial bit-complexity claim is made.

For fixed p and specified generic degree multiset of size m>=1, use top b exact side shapes per degree and K=1 prefix enumeration on the p-m fixed positions to maximize a/y^c over *all* allowed exact side lists up to a height cutoff. This yields a compressed finite mixed-pattern table. In particular the maxima for m=1 give the h-matrix at y=x and give the bounded-height cycle matrix at any trial y.

An exact global upper certificate at a proposed radical y>1 can use height cutoff h rather than size cutoff. Take positive generic potentials G_d for all shapes of height >h. Compute the following using rank palettes, without enumerating all exact shapes:

    Q_p = max r_y(T) over degree p, exact height h+1;
    B_{p,ds} = max a/y^c over mixed patterns with
               parent degree p, nonempty generic degree multiset ds,
               exact side heights <=h.

Require Q_p<=G_p and B_{p,ds} prod_{q in ds} G_q<=G_p for every p,ds. Induction on height bounds all normalized scores of height >h: if no generic children, height is exactly h+1; otherwise use the relaxed local orbit coefficient. The small exact heights contribute only a finite constant, so the variational growth rate is <=y (equivalently, any proposed larger rate would produce a supercritical repeatable context). These finite inequalities are linear after logarithms. For radicals they can be handled exactly by rational-coefficient Fourier-Motzkin elimination with integer sign tests; at the true rate, the earlier no-overshoot cutoff guarantees feasibility for sufficiently large h with G_d=L_d, now available as explicit monomials from Section 3.

For finite side-height h, start at y=1, use the palette-derived context maxima to select a simple cycle of maximum normalized product, and if it is >1 replace y by that cycle's rate. This strictly increases y among a finite set of possible bounded-height cycle radicals. When none has product >1, y is the exact maximum cycle rate for that height. With h>=H it equals the global rate by the earlier attainment theorem; at smaller heights one needs an upper certificate, not just numerical stabilization.

## 6. Reproducible implementation and limitations

[sims/bearing_rank_palette_agent124.py](../sims/bearing_rank_palette_agent124.py) implements exact Burnside orbit counts, integer radical comparisons, rank-limited multiset enumeration, top-rank dynamic programming, mixed-pattern maxima, and bounded-height cycle improvement. Run from repository root:

    python3 problems/geodetic-bearing-tree-isomorphism/sims/bearing_rank_palette_agent124.py --self-test
    python3 problems/geodetic-bearing-tree-isomorphism/sims/bearing_rank_palette_agent124.py --b 3 --height 2

The self-test directly compares the palette scores with exhaustive unlabeled shape enumeration in small b/height ranges and four exact trial radicals, and the compressed mixed-pattern maxima with exhaustive exact-side lists. Local result: PASS, 1104 rank-score lists (including 136 boundary-degree maxima), 1452 mixed-pattern maxima. These are regression checks, not the proof of general truncation. The reference uses explicit Burnside permutations and is not a high-degree optimized implementation. It does not yet implement Fourier-Motzkin, residue palettes, or the full periodic-template search; the mathematical procedures are specified above. The universal bounds are finite but enormous. Larger practical degrees remain a separate computational question.

[sims/BearingPeriod124.lean](../sims/BearingPeriod124.lean) kernel-checks four named arithmetic interfaces: the many-color obstruction, residue divisibility, rank budget, and period power identity. Lean 4.36.0-rc2, only standard propext/Quot.sound dependencies; no full formalization of trees, orbit replacement, limiting potentials or periodicity. The full proofs in Sections 2-5 are analytic and await independent review. No original count change, no external novelty claim.
