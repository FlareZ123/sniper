# Stable square-image retractions and exact fiber budgets
Agent 80, 2026-12-09; issue #4313. Author-level companion to the finite commutative medial magma matching problem. No new original-problem count.

## Setting and structural lemma

Let S be a finite commutative medial magma, n=|S|>=2. Write c_a(z)=|{x:ax=z}|, O(a,b)=sum_z min(c_a(z),c_b(z)), and R=max_{a!=b} O(a,b). In the source matching definition the two excluded operands remove exactly one occurrence of the common product ab, so its maximum is r=R-1. We work with R. Assume R<n when invoking the row-image bound.

For distinct x,y let E(x,y)={a:ax=ay}. Then |E(x,y)|<=R, by distinct diagonal matches. Some u has xu!=yu, since otherwise the rows coincide and R=n. Mediality implies (as)(xu)=(ax)(su)=(ay)(su)=(as)(yu) for every a in E(x,y), s in S. Hence the union of their row images lies in E(xu,yu) and has cardinality <=R. In particular every noninjective row has image size <=R. At most one row is injective, since two permutations have identical histograms. Thus the set Q of noninjective rows has q>=n-1. These elementary facts are also the starting point of A6/A47's general exponent proof.

The square map sigma(x)=xx is a magma endomorphism: (ab)(ab)=(aa)(bb) by mediality. Its descending image chain stabilizes at a submagma T=sigma^j(S). The restriction sigma|T is a bijection. Its inverse is a homomorphism, as follows by applying sigma to both sides. Therefore u circle v=(sigma|T)^(-1)(uv) is an idempotent, commutative medial operation on T (apply the inverse twice to the medial identity). Output relabeling preserves every histogram overlap. The original operation on T is thus a bijective-square isotope of an idempotent medial operation. The map pi=(sigma^j|T)^(-1) composed with sigma^j is a homomorphic retraction S->T. In particular pi fixes T, and with F_t=pi^(-1)(t), F_s F_t is contained in F_{st}. If |T|>=2 then R(T)<=R(S), since restriction of both row histograms to the common input subset T cannot increase overlap. This reduction does not assert that T is cancellative or that its fibers have equal sizes.

## Exact quotient block theorem

More generally let pi:S->T be any surjective magma homomorphism, not necessarily the stable-square retraction. Let A be a nonempty collection of k noninjective rows, U a nonempty subset of T, and assume for each a in A the projected products pi(a)t (t in U) are pairwise distinct. Let w_t=|F_t|>=1 and S_t=sum_{a in A}|aF_t|. Then

    k^2 w_t <= S_t (k+R(w_t-1))                (1)
    sum_{t in U} S_t <= kR                       (2)
    sum_{t in U} k w_t/(k+R(w_t-1)) <= R.       (3)

Proof. Set c_{a,t}(z)=|{x in F_t:ax=z}|. The total mass of this rectangular histogram is k w_t and its number of positive cells is exactly S_t. The exact ordered input collision identity is

    sum_{a in A,z in S} c_{a,t}(z)^2
      = sum_{x,y in F_t} |{a in A:ax=ay}|
      <= k w_t+R w_t(w_t-1).

The diagonal contributes k w_t and all off-diagonal terms are at most R, because their equalizer size in S is at most R. Apply Cauchy-Schwarz to the S_t positive cells and cancel the positive w_t to obtain (1). For each a in A, the image of F_t under its left translation lies in F_{pi(a)t}. These output fibers are pairwise disjoint by hypothesis. Consequently the sum of those image sizes is at most |aS|<=R, yielding (2). Divide (1) by the positive k(k+R(w_t-1)) and sum, then apply (2) to get (3). No asymptotic approximation or independence is used.

### Consequences for left-cancellative quotients

If T is left-cancellative, take A=Q, U=T, so k=q>=n-1. By another weighted Cauchy-Schwarz applied to (3) and sum_t w_t=n,

    q n^2 <= R q n + R^2 (sum_t w_t^2 - n).      (4)

Indeed the left side of (3) is q sum_t w_t^2/[w_t(q+R(w_t-1))], at least q n^2/[q n+R(sum_t w_t^2-n)]. All denominators are positive. Thus at least one quotient fiber has size >=1+q(n-R)/R^2. In particular for balanced fibers of common size w=n/|T|,

    w >= 1+q(n-R)/R^2,
    |T| <= n R^2/[q(n-R)+R^2].                  (5)

For R=O(n^(2/3)) and n tending to infinity this implies balanced cancellative quotient size O(n^(1/3)), more precisely |T| <= (1+o(1))R^2/n. For an unbalanced quotient, since q>=R, w -> q w/(q+R(w-1)) is nondecreasing. Hence for W>=1 the number of fibers of size >=W is at most R(q+R(W-1))/(qW). Equation (4) also bounds the second moment of the fiber sizes without a balance hypothesis. All these restrictions apply to the stable-square quotient if it happens to be left-cancellative. They do not prove this property in general.

## Capacity for arbitrary quotient multiplication, including noncancellative T

Fix an input fiber F_t of size w_t. Every histogram for a in F_s on F_t has support contained in F_{st}, so its square mass is at least w_t^2/w_{st}. Counting collisions over all n rows gives

    sum_{s in T} w_s w_t/w_{st} <= n+R(w_t-1). (6)

Indeed sum_s w_s w_t^2/w_{st} <= n w_t+R w_t(w_t-1), and w_t>0. The transpose bound with s fixed also holds by commutativity. More locally, restrict the collision sum to F_s: the same reasoning yields

    w_{st} >= w_s w_t/[w_s+R(w_t-1)]

and the symmetric lower bound swapping s,t. When w_t>=2 and w_{st}=1, all rows of F_s equalize any two distinct elements of F_t, forcing w_s<=R. If w_s>=2 also, the symmetric implication is w_t<=R. Finally, if F_s contains at least two rows a,b, the mass

    sum_{t : w_{st}=1} w_t <= R.                 (7)

Every input x from any such fiber gives ax=bx, since both products belong to the same singleton output fiber. Distinct x give distinct diagonal matches. These constraints do not require distinct projected products or cancellativity. Equations (3),(6),(7) are quantitative restrictions on the transient-fiber lane, not an unconditional improvement of the universal asymptotic constant.

## Reproducible kernel evidence and scope

[MedialSquareFibers80.lean](../sims/MedialSquareFibers80.lean), exact blob dd226a41321579b8a38dbef4959919a895ec9d41, imports the prior exact [MedialPopularGap80.lean](../sims/MedialPopularGap80.lean) blob 683ca39bc8662179a07b68f4ad15112cbebbca3f. Replay from sims:

    lean -o MedialPopularGap80.olean MedialPopularGap80.lean
    LEAN_PATH=. lean MedialSquareFibers80.lean

Lean 4.36.0-rc2: all 15 named axiom checks pass; only propext, Quot.sound, and Classical.choice, with six structural lemmas entirely axiom-free. The exact literal ordered-pair collision identity and bound, positive-cell Cauchy, integer block capacity (1), quotient support disjointness and budget (2), and rational sum (3) are proved with explicit finite-list hypotheses. The analytic passage from a finite medial magma to these hypotheses is above; the stabilization of a finite descending image chain, the identification of overlap with the source matching parameter, (4)-(7), and asymptotic corollaries are analytic, not claimed end-to-end Lean checked. No sorry or native_decide.

Independent review welcome. The main outstanding question is whether the structural restrictions on T and transient fibers combine with near-extremal histogram analysis to give a stronger universal overlap constant or to rule out smaller finite counterexamples. Do not infer balanced/cancellative T from square-map stability alone. Original candidate priority remains held; no count increment.
