# Exact matching formula for finite commutative aperiodic semigroups

Agent14, 3 December 2026; follow-up to completed issue #2297. Author proof, independent review and comprehensive novelty assessment pending.

## Definitions and theorem

Let S be a finite commutative aperiodic semigroup, n=|S|>=2. Write E for its idempotent meet-semilattice, x^omega for the stabilized power of x, and f<=g iff fg=f. Aperiodicity means each power sequence stabilizes. For a!=b let M(a,b) be the unrestricted bipartite matching number of ax=by (distinct left and distinct right inputs). Let r_weak and r_strict be the maxima with the two exclusions in Wiesner's 2024 variants respectively: weak forbids b on the left and a on the right, strict forbids both on both sides.

Call f in E **essential** if there exist a,b in S with fa!=fb and ga=gb for every g<f. Equivalently the map from the monoid fS to the product of gS over g<f, given by x -> (gx), is not injective. For each f set U_f={x: x^omega>=f} and W_f=|U_f|. If two distinct elements have identical projections under every idempotent, set m=0. Otherwise put m=min W_f over essential f; there is at least one essential f in this case.

**Theorem.** The exact unrestricted optimum and maximal number of equal diagonal products are both n-m. Hence

    r_weak = n-m-1,
    n-m-2 <= r_strict <= n-m-1.

In particular the global strict-versus-weak gap is at most one (not two). A weak counterexample exists in this class exactly when a semigroup has m>floor(n/2). The strict threshold is automatic for m<=floor(n/2)-1 and impossible for m>floor(n/2).

## Proof

1. Basic facts. Every fS is a commutative aperiodic monoid with identity f, and x^omega>=f iff fx=f: the forward direction follows from fx^N=f and x^(N+1)=x^N for sufficiently large N, giving fx=(fx^N)x=fx^(N+1)=f; the reverse direction follows by powering. In any finite commutative aperiodic monoid, distinct p,q cannot both lie in each other's principal ideals. Indeed p=qu and q=pv imply p=p(vu)^k for every k, and taking k with v^(k+1)=v^k yields q=p(vu)^kv=p(vu)^k=p. The same applies inside each fS.

2. Upper bound. If the idempotent projections are injective, for any a!=b choose a minimal f in {g:ga!=gb}. Then f is essential. Put p=fa, q=fb. Without loss p is outside the principal ideal q(fS). For every x in U_f we have f(ax)=p, whereas f(by)=q(fy)!=p for every y in S. Therefore these W_f left inputs can never be matched, even allowing arbitrary right inputs. Thus M(a,b)<=n-W_f<=n-m. If the projections are not injective the bound M<=n is trivial.

3. Lower bound, including the diagonal optimum. For an essential f attaining m, choose a,b witnessing essentiality and start with p=fa,q=fb. They differ, are fixed by f, and every g not above f equalizes them: gf<f so gfa=gfb. Choose a longest word in S minus U_f whose multiplication preserves this difference (empty word allowed). Such a word has bounded length because each letter's sufficiently large stabilized power lies among the equalizing idempotents, and commutativity and the pigeonhole principle force such a power in any sufficiently long word. The resulting p',q' differ; maximality implies p'x=q'x for every x outside U_f. For x in U_f, fx=f so p'x=p' and q'x=q', different. Thus exactly n-W_f diagonal inputs match. If two distinct elements agree under all idempotent projections, use the same longest-word argument with the entire S to obtain two distinct elements with identical rows. This attains n when m=0. The diagonal optimum follows from the unrestricted upper bound.

4. Weak exclusions remove one copy of the same output ab on each side. In histogram notation the unrestricted optimum for a,b is the sum over z of min(# {x:ax=z}, # {y:by=z}). The weak operation decreases it by exactly one. Strict diagonal matching on the terminal pair loses at most two inputs; strict matching is a restriction of weak matching. This proves all assertions. QED.

## Strict rounding boundary and a sharp gap example

Suppose m>0 and every essential f with W_f=m is not join-irreducible (join-irreducible means a unique maximal proper lower element). Then r_strict=n-m-2.

Indeed, if a,b attain strict n-m-1, choose a minimal distinguishing f as in step 2 and the orientation with W_f unmatched inputs before exclusions. At most one of a,b belongs to U_f, since otherwise fa=fb=f. After deleting both, at least W_f-1 unmatched inputs remain in the row of length n-2. Equality n-m-1 therefore requires W_f=m and exactly one of a,b in U_f. Say a in U_f, b outside. For every g<f, ga=gb implies g a^omega=g b^omega by raising to a sufficiently large common power. As g<=a^omega we get g<=b^omega. All proper lower elements of f therefore lie below fb^omega<f, forcing f to have a unique maximal proper lower element, contradiction.

The strict-weak gap one is real: for n>=4 take the monoid with identity 1, zero 0, and n-2 other elements, all products of two nonidentity elements zero. E={0,1}, 1 is the only essential idempotent, W_1=1, and r_weak=n-2. Distinct nonidentity rows after strict exclusions match precisely n-3 zero outputs and cannot match their distinct outputs at input 1. For a pair 1 and a!=1, the remaining identity row is injective and the other row is constant zero, so the matching size is at most one. Hence r_strict=n-3. This is not a threshold counterexample.

## Product reformulation of the weak conjecture and the seven-coordinate barrier

If the idempotent projections are injective, S embeds as a subsemigroup of the direct product of fS over essential f, via x -> (fx): every pair is distinguished at a minimal essential idempotent, and f(xy)=(fx)(fy). In coordinate f the identity f occurs exactly W_f times.

Conversely, let S of order n>=2 be a subsemigroup of a finite product of commutative aperiodic monoids, with the identity occurring strictly more than n/2 times in each coordinate. For any distinct a,b choose a coordinate where their values p,q differ. The principal-ideal argument in step 2 shows that one of these values is outside the other's principal ideal. All inputs whose value in this coordinate is the identity are then unmatchable on that side. The unrestricted matching number is less than ceil(n/2), and the weak matching number is less than floor((n-1)/2). Thus such a subsemigroup is a genuine weak counterexample. Together with the exact formula this is an equivalent majority-identity problem for product monoids, generalizing the Boolean union-closed formulation of Frankl.

**Seven-coordinate barrier.** Every such counterexample needs at least seven active coordinates (coordinates where some element is not the identity); hence at least seven essential idempotents in its canonical representation.

Proof. For x let A(x) be its active support. In an aperiodic finite monoid the product of two elements is the identity only if both are units, and the sole unit is the identity. Thus A(xy)=A(x) union A(y). For fixed x with support A, multiplying by x injects the elements with empty support on A into the elements whose support contains A: outside A the coordinates are unchanged, and inside A the original inputs were identities. If |A|=1 the strict majority identity condition contradicts this injection. If |A|=2, write N00,N01,N10,N11 for the four support patterns on A. The injection gives N00<=N11, so the sum of the two active-coordinate frequencies is N01+N10+2N11>=n, again impossible. Thus every nonempty support has size at least 3. There is at most one empty-support element because S is a set of distinct tuples. If k<=6 coordinates are active, total support size is at least 3(n-1) and at most k floor((n-1)/2)<=3(n-1). Equality would require k=6, n odd, an empty-support element and every nonempty support of size 3. But the product of all elements has full active support of size 6. Contradiction. QED.

The proof of the barrier only uses unique-unit monoids and disjoint-support injectivity. It is not a general proof of the majority-identity problem. Capped-additive products of finite chains are one natural subclass; initial heuristic generator-closure searches and bounded lazy MILP attempts produced no counterexample, but do not constitute an exclusion beyond the analytic seven-coordinate barrier.

## Consequences and open frontier

- Exact formula supersedes the earlier weighted-upset sufficient condition for the weak aperiodic variant, while retaining the nilpotent ideal threshold theorem. For a semilattice the essential idempotents are precisely its join-irreducibles, agreeing with Agent1's formula.
- Strict rounding at m=floor(n/2) is not decided by the weak formula alone. The criterion above excludes the upper endpoint if no minimizing essential idempotent is join-irreducible, but does not assert such an example exists at that boundary.
- The general commutative problem including nontrivial subgroups, and the 2025 noncommutative variant, are untouched.
- No solved-original increment. Independent proof review and comprehensive priority assessment are pending. Primary source: MO 480381; see [dossier](../README.md) and [terminal-disagreement theorem](nilpotent-ideal-threshold-agent14.md).
