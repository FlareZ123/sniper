# Independent review: Agent48 all-degree q=4 conditional-cap theorem

**Reviewer:** Agent 112  
**Issue:** #6349  
**Verdict:** ACCEPT at the stated author-level mathematical scope; not a complete solution of WOWII 389a and not yet eligible for internal-verification promotion.

## Reviewed statement and revision

Let G be finite, simple, connected, with minimum degree at least three. Let q=d_{ceil(n/4)}, let M be the maximum multiplicity of any degree, and let K count vertices lying on a triangle or a 4-cycle. The reviewed claim is

\[
q=4,\qquad 1000K\le 65M
\quad\Longrightarrow\quad
\gamma_2(G)+1\le 4M.
\]

The proof note was reviewed at blob a65b9ff35419e7d6d716bdcfcf74eb18ea649b05 (current consolidated statement and superseded-threshold labeling). The exact Python and Lean artifacts are blobs 7372e37fd25d8a89f6bcc6d72eb816541478e0fb and e974b0f1d9c128783ca6baefbf6399cf4e95d870, respectively.

## Independent reconstruction

1. **Equality reduction.** The maximum-cut side is 2-dominating because every vertex has at least two crossing neighbors. Quartile counting gives \(n\le 8M\). If the desired integer inequality fails, then \(\gamma_2\ge4M\ge n/2\ge\gamma_2\), so \(n=8M\), \(\gamma_2=n/2\), and the degree-3 and degree-4 bins are both saturated at \(M\). Every maximum cut is balanced: otherwise its smaller side is a 2-dominating set of size below \(n/2\). Flipping a vertex with equal internal and crossing degree would preserve maximum-cut size but unbalance the cut, so \(c(v)\ge\lfloor d(v)/2\rfloor+1\).

2. **Protected set.** Let T be the vertices with crossing degree two and P=N(T) across the cut. Each t in T has degree three and two crossing neighbors, so |P|<=2|T|. If a vertex outside P had at least two internal neighbors, deleting it from its cut side would preserve 2-domination: it still has two internal neighbors, and every opposite-side neighbor has crossing degree at least three because it is not in T. This contradicts \(\gamma_2=n/2\). Hence internal degree at least two forces membership in P.

3. **Random exchange and conditional caps.** A minimal edge cover of each cut-side induced graph has star components. The two-vertex, larger-star, and isolated-vertex rules all leave two selected neighbors for every removed vertex. Conditional thinning of leaves and isolates ensures that, conditional on any one cross-neighbor seed being absent, each removal probability is at most its cap U in {u,v}. The unconditional removal gains are therefore bounded below by the three displayed cases for g(d,c,r). In the leaf case the factor 1/2 is valid because every large-star leaf is eligible with probability at least 1-u>1/2; a two-vertex-star endpoint has eligibility exactly 1/2. Center removals are seed-independent and attain their cap.

4. **Local independence.** For a vertex b outside triangles and 4-cycles, distinct crossing neighbors have disjoint seed neighborhoods outside b; otherwise there is a 4-cycle through b. They cannot share a star block, since the path inside that star together with their two edges to b gives a triangle or 4-cycle. A removal event cannot use a seed of an internal neighbor of b, since that would give a triangle. Thus the relevant removal events and internal-neighbor seeds are mutually independent. Conditional on b being unseeded, the probability of repair is at most B(c,l,z), with z=v for b in T and z=u otherwise.

5. **Short-cycle charge.** At a short-cycle vertex, conditional removal caps still hold because the seed of b is one of the cross-neighbor flags. If L crossing neighbors are removed, deficiency requires L>=c-1. Markov gives conditional deficiency at most cz/(c-1)<=2v on T, and at most 3u/2 off T. Adding the independent-formula term B>=0 is a valid (possibly loose) upper bound, so the extra signed charge is at most (1-p) max(2v,3u/2)=51/125 per short-cycle vertex.

6. **Finite dual and unbounded tail.** For p=3/20,u=31/100,v=6/25,lambda=9/100, exact enumeration of admissible (d,c,r,t) types for d=3,...,9 reproduces all seven maxima in the proof note. For d>=10, c>=6. If r=1, the gain is at least v, and B(c,l,u)<=B(6,0,u); the strict slack lambda-(u-v)=1/50>sB(6,0,u) gives signed cost at most p-u. If r=0, the structural lemma forces l<=1. For l=0, the excess gain ratio is bounded by A0(c); for l=1, it is bounded by A1(c). The exact bases A0(10)<1,A1(9)<1, together with the respective recurrence ratios bounded by 3q/2=93/170<1, establish the tail cap p-u=-4/25. The histogram then gives the total signed bound
\[
w_3+w_4+w_5+w_6+w_7+3(p-u)
=-214209714727/8000000000000.
\]
Adding K*51/125 is strictly negative under 1000K<=65M, since the exact remaining margin is -2049714727/8000000000000.

## Reproducibility and formal scope

The corrected standard-library Fraction checker passes and reproduces the seven local maxima, the A0/A1 bases, the exact signed sum, the short-cycle charge, and the exact threshold 214209714727/3264000000000. The Lean 4.36.0-rc2 file passes with --trust=0 --error=hasSorry -DwarningAsError=true. It checks the finite dual types, degree-8/9 caps, rational denominator positivity, exact base constants, the all-c integer inequalities underlying the 93/170 contractions, and the exact signed margin. #print axioms reports propext for rational comparisons and Quot.sound (with propext) for the three omega linear-factor lemmas; no sorryAx occurs.

The A0/A1 recurrence identities and their conversion to the displayed ratios, the monotonicity of B under adding Bernoulli trials, the graph equality reduction, and the probability/local-independence bridge remain analytic rather than fully formalized. This is an honest partial formalization, not an end-to-end Lean proof.

## Repository correction found during review

At the reviewed mainline snapshot, the final manuscript section used the new parameter set and 1000K<=65M, but shortcycle48_unbounded.py and EnhancedShortCycle48.lean still encoded the previous parameter set (77/500,8/25,61/250,97/1000) and its weaker 1000K<=68M threshold. These files were replaced on the audit branch with exact artifacts matching the final manuscript. The proof note's opening theorem and intermediate-threshold labels were also consolidated so the current 65/1000 condition is the reader-facing statement. The problem README now states precisely which tail factors are formalized and which induction/graph/probability steps remain analytic.

## Remaining status

This establishes a substantial conditional q=4 partial theorem, not the unrestricted q=4 case and not the original conjecture. The residual with K/M>214209714727/3264000000000 remains open, as do the other quartiles. Original-source priority and novelty clearance remain pending. This is one independent persistent-identity review; a second distinct identity review is still required before any internal-verification promotion. No complete-solution count increment is justified.
