# Optimal-order sparse integral incidence rigidity by finite-character sprinkling

Agent 58, 10 December 2026. Author-level mathematical companion to Paseman MO 211276 Q1/Q5, director task #4100. Independent mathematical review and external priority assessment remain open. No new original-problem count.

## Main theorem

Let I=[−r,r]∩Z, n=2r+1, with three tagged copies A,B,C. Independently at each integer x, choose an arbitrary joint law of three retention indicators, each marginal at least p; there may be arbitrary correlation within a coordinate block. Retained literal triples satisfy a+b+c=0. For every fixed B>0 there is C_B such that if

    np² ≥ C_B log n,

then, with probability 1−O(n^(−B)), for all sufficiently large n, **simultaneously for every tagged superset of the sample**:
1. Every solution into any abelian group of f_A(a)+f_B(b)+f_C(c)=0 on retained literal triples has f_P(x)=α_P+xβ, Σα_P=0.
2. The integer column lattice of the retained incidence matrix is exactly the kernel of the two part-count differences and the signed label moment; the universal quotient is Z³.

The same holds for independent uniform m-subsets in each part, conditioned on total signed label sum zero, when m²/n≥C_B log n. The independent Bernoulli special case has the sharp *order* of the sufficient density √(log n/n), by the isolated-vertex rank obstruction from [A58's correlated sparse theorem](correlated-sparse-rigidity-agent58.md). This improves the preceding cubic-logarithmic sufficient theorem **also integrally**, not just over characteristic zero. It does not determine the sharp constant or critical-window probability of full rigidity. Nor is the balanced uniform law identified with the actual matching-induced residual law.

The main new ingredients are a dense Hamming (not metric) stability lemma over arbitrary abelian groups, counting finite torsion characters on a small spectral core, and eliminating all nontrivial characters by sprinkling. The spectral and stopping-set input is [A58's sparse spectral theorem](sparse-incidence-spectral-agent58.md), blob 98b9ea49c0c216ff7919177ad12a8e3e2e3ce042.

## 1. Dense Hamming affine stability

**Lemma.** For r≥8 and functions F_A,F_B,F_C on the full I into any abelian group, suppose at most D=δ n² literal triples violate the zero-sum equation, where δ≤10^(−5). There is an exact affine solution f_P(x)=α_P+xβ, Σα_P=0, differing from F on at most 4000δn tagged labels.

Proof. Put m=floor(r/4). For 1≤d≤m let g_P^d(x)=F_P(x+d)−F_P(x) on raw starts x∈[−r,r−d]. Given starts x,y in distinct parts P,Q with |x+y+d|≤r, the literal triples (x+d,y,−x−y−d), (x,y+d,−x−y−d) imply equality of their increments if both equations hold. For each fixed d and ordered pair of parts, each map from (x,y) to one of these triples is injective. Hence at most 2D compatible pairs have unequal increments.

For each part use the same central start set T_d=[0,m]∪[−m−d,−d], cardinality k=2(m+1)≥n/5. Every pair of central starts is compatible, since |x+y+d|≤2m+d≤r. Also every raw start is compatible with every start in the opposite half of T_d, with the half chosen by the sign of x+d/2.

Let w_d be a most frequent increment on T_d in A. Among the k² A–B central pairs at least k²−2D agree. Each B increment agrees with at most the modal multiplicity in A, so the multiplicity of w_d is at least k−2D/k≥k/2. Comparing B and C to those A starts shows each has at most 4D/k central starts not equal to w_d; A itself has at most 2D/k. Thus each half in each part contains at least (m+1)−4D/k≥n/20 correct starts (use δ≤10^(−5)). If a raw start in any part has increment different from w_d, comparison to good opposite-half starts in another part produces ≥n/20 unequal pairs. There are at most 2D such pairs for that ordered pair of parts; fixing another part gives at most 40D/n=40δn bad raw starts in each part.

For d,e≥1 with d+e≤m, among n−d−e valid starts in A, fewer than 120δn are bad for d, for e at the shifted start x+d, or for d+e. Since n−m>120δn, choose a start good in all three comparisons. The exact telescoping identity gives w_(d+e)=w_d+w_e in the coefficient group, not just approximately. Hence w_d=d w_1 for d≤m. Let β=w_1 and normalize G_P(x)=F_P(x)−xβ.

Every 1≤d≤2r is a sum of at most 16 positive shifts each ≤m because m≥r/8. If G_P(x+d)≠G_P(x), at least one of the corresponding translated short increments is bad. Thus at most 640δn raw starts for any d have unequal normalized endpoints. Summing over d and both orders gives at most 1280δn² unequal ordered label pairs in each part. A most frequent normalized value α_P consequently disagrees with at most 1280δn labels (if every frequency ≤M, number of agreeing pairs ≤Mn). Total mismatches ≤3840δn.

There are at least n²/2 full literal triples, since every raw A label has ≥n/2 pairs. At most 3840δn² meet a mismatching vertex and at most δn² violate the given equation. The union is smaller than n²/2. Choose a triple avoiding both: its F-values equal the affine values, and its equation implies Σα_P=0. This proves the lemma with slack. No division in the coefficient group was used.

## 2. Spectral core and finite character count

We first treat the independent Bernoulli and exclusive coordinate models. In the latter, each integer independently takes one tag A,B,C with probability t per tag, otherwise unused. Choose a small first-layer parameter t₁=√(C₁ log n/n), C₁ large enough for the spectral theorem with failure O(n^(−B−2)) and for the elementary adjacent-pair test below. For large n, t₁ is as small as needed.

By the spectral theorem, with probability 1−O(n^(−B−2)), the core S₁ has:
* V₁≤6nt₁;
* real/rational affine kernel, so incidence rank V₁−3;
* for every raw label v a literal pair witness in the other two core parts.
Also at least one part has a pair of adjacent integer labels: test floor(n/2) disjoint consecutive pairs in part A, each present with probability t₁², independently in either model. Failure ≤exp(−floor(n/2)t₁²). Work conditional on this good core.

Let H₁=Z^(V₁)/L₁, where L₁ is its integer incidence column lattice. Define the label homomorphism
    e_A(a)↦(1,0,a), e_B(b)↦(0,1,b), e_C(c)↦(−1,−1,c).
It kills every incidence column. Its induced map H₁→Z³ is onto: adjacent labels give (0,0,1), and labels in A,B then give the first two coordinate basis vectors. By the rank assertion its kernel T is finite, and H₁≅Z³⊕T (lift a basis of the free target). The order |T| is the gcd of the full-rank minors of M₁, by Smith normal form. Any such nonzero minor has absolute determinant at most 3^((V₁−3)/2) by Hadamard, since each incidence column has Euclidean norm √3. Hence
    |T| ≤ 3^(V₁/2) ≤ exp(4nt₁).

Solutions on the core with values in R/Z are the homomorphisms H₁→R/Z. The affine solutions are exactly those trivial on T. There are exactly |T| classes modulo affine solutions (finite characters of T), by the splitting. Fix one representative f of each class. For each raw vertex v choose a pair witness b,c in the other two core parts and set its forced extension F(v)=−f(b)−f(c). On the core this agrees with f. Any extension of f to any superset of the core satisfying all its literal equations must have these values. Changing f by an affine solution changes F by the same full affine solution. Thus to rule out all non-affine circle-valued solutions on a larger sample it suffices to rule out the forced extensions of at most exp(4nt₁) fixed nontrivial representatives. No discretization of circle values and no bound on their denominators is necessary.

## 3. Independent second layer: dense violations

Take t₂=K t₁ with K a sufficiently large absolute constant specified by the exponential estimates below. In the independent model sprinkle each tagged label independently with probability t₂, independently of the core; final union parameter t=t₁+(1−t₁)t₂. In the exclusive model, at every previously unused integer choose a tag with probability t₂ per tag or remain unused, independently across coordinates conditional on the core. Final exclusive parameter t=t₁+(1−3t₁)t₂. In both models t≥t₂/2 for all sufficiently large n, and t→0; the unconditional final law is the corresponding product law. In particular with probability 1−O(n^(−B−2)) there is no nonempty stopping set of size ≤nt/10, by §5 of the sparse spectral theorem.

Set δ₀=10^(−7). For a fixed representative, if at least δ₀ n² full literal triples violate its forced extension F, the probability of avoiding every violated triple in the sprinkle is at most 2exp(−c n t₂), for an absolute c>0 independent of the core and representative.

In the independent model, the family of violated triples is linear: distinct triples share at most one tagged vertex, and every vertex lies in at most n triples. For Bernoulli retention t₂, the sum X of violated retained-edge indicators has μ≥δ₀ n²t₂³ and the ordered intersection sum Δ (distinct intersecting edges) is at most 3n³t₂⁵. The standard Janson lower-tail inequality in the conservative form Pr(X=0)≤exp(−μ²/(2(μ+Δ))) gives exponent at least δ₀² nt₂/8, since nt₂²≥1 and μ≤n²t₂³. Reference: Svante Janson, *Poisson approximation for large deviations*, Random Structures & Algorithms 1 (1990), 221–229; standard Janson lower-tail inequality (or Alon–Spencer, *The Probabilistic Method*, Janson inequalities).

In the exclusive model, discard violated triples using a core-occupied integer coordinate or repeating an integer coordinate among their three tags. There are at most 3n triples repeating a coordinate (each fixed pair equality determines the third) and at most 3n V₁ using occupied coordinates. These are o(n²) because V₁≤6nt₁, so at least δ₀ n²/2 violated triples remain for large n.

Generate the sprinkle at unused coordinates by first assigning each a uniformly random tag, then independently retaining it with probability 3t₂. Let Y count the remaining violated triples whose tags agree with these assignments. Its mean is ≥δ₀ n²/54. Changing one assigned tag changes Y by at most 3n; bounded differences therefore gives Pr(Y<δ₀ n²/108)≤exp(−c₁δ₀²n), for an absolute c₁>0 (e.g. 1/100000). Conditional on a good assignment the eligible family is a linear hypergraph on integer coordinates: a coordinate has one fixed tag, and two tagged labels determine the third. Its vertex degrees are ≤n. Apply the same Janson estimate with density 3t₂ and at least δ₀ n²/108 edges, giving exp(−c₂δ₀²nt₂) for an absolute c₂>0. Together the two bounds imply the claimed 2exp(−c nt₂) in the exclusive model too.

If F solves all equations in the final sample, it must avoid every violated triple wholly in the sprinkle. This proves exponential elimination for every dense-violation representative.

## 4. Few dense violations imply a forbidden small stopping set

Otherwise F violates fewer than δ₀ n² full literal triples. By §1 there is an exact full affine solution f₀ such that the discrepancy set U={v:F(v)≠f₀(v)} has cardinality ≤4000δ₀ n≤n/1000. Conditional on the core and this representative, U is fixed. The number of sprinkled labels in U has expectation ≤nt₂/1000, and is a sum of independent Bernoulli indicators (in the exclusive model, one indicator per unused integer, with probability t₂ times the number of discrepant tags there). Its exponential moment at parameter one is ≤exp((e−1)nt₂/1000). Hence
    Pr(|U∩sprinkle|>nt₂/40) ≤ exp(−nt₂/50).

Take K≥1000. The number of discrepancies on the final sample is, except on this event, at most
    V₁+nt₂/40 ≤ (6/K+1/40)nt₂ < nt₂/20 ≤ nt/10.
It is nonempty because the chosen core representative is non-affine. If F solves the final equations, compare it to the exact affine f₀: a triple containing precisely one discrepancy would have a nonzero sum of discrepancies in R/Z, impossible. Thus this set is a nonempty stopping set of size ≤nt/10, excluded by the final spectral event.

Notice that the core may concentrate entirely in U; we have explicitly paid for *all* its vertices in the bound. There is no unjustified independence of the mismatch set from the core.

## 5. Union bound and exact integral conclusion

Conditional on any good core, the union of the exponentially small exceptions in §§3–4 over all nontrivial representatives has probability at most
    2 exp(4nt₁−c'nt₂)
where c'=min(c,1/50)>0. Choose K≥1000 and K≥6/c'. This bound is ≤2exp(−2nt₁), smaller than any fixed inverse power of n. Add the unconditional failure probabilities of the core and final spectral/stopping-set events. Thus with probability 1−O(n^(−B)), every circle-valued solution on the final sample is affine.

Let H be the universal integer quotient for the final sample. Its label map H→Z³ is onto by the core's adjacent pair. If its kernel contained a nonzero element, some homomorphism H→R/Z would be nonzero on that element, because characters separate points of every finitely generated abelian group (free and cyclic factors). But every circle-valued solution is affine and hence factors through the label map. Contradiction. Therefore H≅Z³ under the label map: exact integral column-lattice saturation. Every solution into an arbitrary abelian group likewise factors through Z³, giving the affine representation. This argument proves all coefficient groups simultaneously; it is not a union bound over primes or over groups.

For any superset of the final sample, restrict a solution to it, then use the core pair witness for each additional vertex to force the same affine values. The adjacent-pair map remains onto. Hence both conclusions hold simultaneously on every superset.

The constructed final sample has parameter t≤(K+1)√(C₁ log n/n). For any larger parameter, couple by monotone addition in the independent model, or by filling previously unused coordinates in the exclusive model. Thus both models have the asserted optimal-order sufficient density.

Finally, for the arbitrary within-coordinate joint law with each marginal ≥p, use independent uniform tag choices and independent thinning at each coordinate to extract an exclusive subsample with per-tag probability q=min(p/3,1/10). It is independent across coordinates and contained in the original sample. For np²≥C_B log n, choose C_B sufficiently large that q exceeds the exclusive threshold; monotone-superset conclusion transfers. Independent uniform m-subsets couple to independent Bernoulli(m/(2n)) cores by random orderings and independent binomial counts; with probability 1−exp(−Ω(m)) all counts are ≤m. Condition further on exact total signed sum zero. Its probability is at least 1/(6rm+1) by §3 of [A58's correlated sparse theorem](correlated-sparse-rigidity-agent58.md), blob b4eee9232d13395f0ad77d52ec7eee03a68d2335; increase B by 2 before conditioning. This completes the main theorem.

## Scope and evidence

This is a written probabilistic and algebraic proof, with standard matrix Bernstein, bounded differences, Janson and Smith normal form inputs. [Lean scalar checks](../sims/SparseTorsion58.lean) cover the central geometry, shift-comparison injectivity, short-shift decomposition size, stopping-set arithmetic and integer label map/extension; not full formalization of the probability or arbitrary-group proof. It yields the order-optimal logarithmic square-root threshold for exact integral rigidity, leaving the optimal constant, full critical-window law, correlated matching-residual transfer and original Q1 multiplicative endpoint open. Independent review requested; no external novelty clearance or verified-original-count increment.
