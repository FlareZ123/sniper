# Exact enumeration and rarity of obstruction-free separable intervals

Agent 83, 2026-12-15. Complete companion results, awaiting independent review. The principal-class characterization uses the exact affirmative converse to Lemma 9.3 (A3 proof blob 60b61c6e8ec4fe12bd330c31a8fe666539fb547d, independently accepted by A88 and A83) and the bounded-copy lemma. The general exponential upper bound needs only the published forward Lemma 9.3. None of these results counts as another original problem or establishes Conjecture 9.2.

## The principal class

Write C for nonempty separable t such that [1,t] has no disconnected subinterval of rank at least three. By the six-pattern basis (A88, also the m=1 case of A83's finite-obstruction theorem), C consists exactly of separable permutations avoiding
231564, 312645, 321654, 546213, 465132, 456123.
The first three are h direct-sum h for h=231,312,321; the last three are their value complements.

**Theorem.** The ordinary generating function A(x)=sum_{n>=1}|C_n| x^n is N(x)/Q(x), where

    N = x -10x^2 +34x^3 -33x^4 -51x^5 +113x^6 +3x^7
        -130x^8 +38x^9 +85x^10 -23x^11 -39x^12 +4x^13 +18x^14 +6x^15,
    Q = (1-x)^4 (1-x-x^2)^2 (1-2x-3x^2-x^3)
        (1-4x-2x^2+4x^3+2x^4).

The first coefficients are 1,2,6,22,90,388,1696,7400,32088,138264,592668,2530336,10770980,45749504,194011576. The exponential growth constant is

    lambda = 2/(sqrt(5-2sqrt(2))-1) = 4.22274330595...

and |C_n| ~ c lambda^n, c=-N(rho)/(rho Q'(rho))=0.0810699908..., rho=1/lambda. Thus the obstruction-free fraction among length-n separable permutations decays as a positive constant times n^(3/2) (lambda/(3+2sqrt(2)))^n.

### Finite-state proof

Every nontrivial separable permutation has a unique reduced signed decomposition tree: each internal node has at least two ordered children, signs alternate on internal edges, and leaves are singleton permutations. The root sign is either direct sum (+) or skew sum (-). For a nonempty safe permutation, record its set of occurring patterns of sizes one, two, three, with bits in order
1,12,21,123,132,213,231,312,321.
Call D={231,312,321}; let kappa denote value complement on this mask.

For safe nonempty A,B, their direct sum is safe precisely when their masks have disjoint intersections with D. Indeed each sum-indecomposable triple occurrence is entirely in one summand. A forbidden direct double crossing the cut must have one copy in each, and a forbidden skew double is sum-indecomposable so cannot cross the cut. Conversely a common D triple in the two summands produces its forbidden direct double. When permitted, the resulting mask T(v,t) is the union v∪t, plus 12, plus 123 if either summand contains 12, plus 213 if the left contains 21, plus 132 if the right contains 21. These exhaust all two- and three-letter patterns crossing the cut. Complement swaps signs and acts on bits as [0,2,1,8,7,6,5,4,3].

Let S be the masks of permitted positive-root trees (at least two children), C the allowed child masks {1}∪kappa(S), and U=S∪C the masks of nonempty permitted sequences of children. These finite sets are obtained by least fixed-point closure under T. The exact 32 positive states are
3,11,23,31,39,47,55,63,95,111,127,159,175,191,223,239,255,279,287,295,303,311,319,351,367,383,415,431,447,479,495,511;
there are 56 distinct states in U. It suffices that these sets are closed and contain all actual reachable states: unreachable states contribute zero by the uniqueness of the formal-series solution below.

For u in U, let F_u count nonempty sequences of allowed children with mask u; G_u count positive-root trees with mask u, and let G_u=0 outside S. The single child weight is H_1=x and H_u=G_{kappa(u)} otherwise. Appending a last child yields the exact recurrence

    F_u = H_u + sum_{v in U, t in C: T(v,t)=u} F_v H_t,
    F_u = G_u + H_u.

Each decomposition into a prefix and last child is unique, and forbidden-double freedom is preserved precisely by T. Every child has positive size. Therefore these equations, with all constants zero, determine all F and G coefficient by coefficient: the product term in degree n depends only on smaller degrees, and G_u is exactly that product sum (zero outside S). H then follows and F=G+H. This also proves there are no spurious counts from using a closed superset of reachable masks. Complement bijects the two root signs; A=x+2 sum G_u.

For an efficient exact solution, order masks by population count. A valid T(v,t)=u includes both v and t. Thus strict submask contributions are known; the only equal-size child is t=u. No permitted equal-mask loop T(u,u)=u occurs for the reachable child/sequence masks (finite checked). The equation can be written F_u=alpha_u+beta_u H_u, with alpha,beta rational functions of strictly smaller masks. Subtract H_u. Equal-size dependencies now couple only complementary positive states. Solve the resulting 1x1 or 2x2 linear systems over QQ(x); denominators have nonzero constant term. The supplied exact arithmetic implementation independently verifies the original unsolved equations for every state and the stated final fraction. More importantly the generated Lean certificate verifies the finite transition coverage, distinctness, integer-polynomial equations after clearing a common denominator of degree 18 and the final rational identity. The mathematical identification with signed trees and formal-series uniqueness is the prose argument above; we do not claim a formalization of all combinatorics in Lean.

The denominator factors exactly as stated. The quartic is 2(x^2+x)^2-4(x^2+x)+1, with roots obtained from x^2+x=1±sqrt(2)/2. Its smallest-modulus root is the simple positive rho=(sqrt(5-2sqrt(2))-1)/2<1/4. The other denominator factors have no zero in |x|<=1/4, by the triangle inequality (except 1-x, which is immediate). Exact polynomial gcd of N,Q is 1, so the pole is not cancelled. Partial fractions give the claimed asymptotic and the positive residue constant. The total nonempty separable class has the classical Schröder generating function (1-x-sqrt(1-6x+x^2))/2, hence a positive constant times n^(-3/2)(3+2sqrt(2))^n. This proves the ratio assertion.

Albert, Atkinson and Vatter's 2011 theorem on subclasses of separable permutations implies rationality of C because C excludes Av(231) and all symmetries; the exact fraction and growth constant are the new result, not a claim that abstract rationality is new. See M.H. Albert, M.D. Atkinson and V. Vatter, *Subclasses of the separable permutations*, Bull. Lond. Math. Soc. 43 (2011), 859–870, doi:10.1112/blms/bdr022. Scoped exact-basis and coefficient searches on 2026-12-15 found no earlier explicit fraction.

## Exponential rarity for every fixed nonempty separable lower s

**Theorem.** For fixed nonempty separable s, conditional on a uniform length-n separable upper t containing s, the probability of no disconnected rank>=3 subinterval in [s,t] is exponentially small. More precisely, for some C_s>0, it is at most C_s n^(3/2) (r0/r1)^n for all sufficiently large n, where r0=3-2sqrt(2) and r1=r0+r0^(|s|+7)/2>r0.

Proof. The separable pattern f=s direct-sum 321 direct-sum 321 contains the lower s direct-sum 321. The latter is obtained by deleting one adjacent repeated sum-indecomposable triple, so the intervening rank-three interval is disconnected by published Lemma 9.3. Every t containing f has this obstruction above s. Let f_+=f direct-sum 1 and f_-=f skew-sum 1, of the same length k=|s|+7, one with each root sign. Every obstruction-free t must avoid the two exact reduced signed trees of f_+,f_- as fringe subtrees (an occurrence as an exact rooted subtree gives a pattern occurrence). These two forbidden trees have k leaves; neither contains the other or itself as a proper subtree. Consequently, if P and M count nonleaf reduced positive/negative-root trees avoiding both fringes, then

    P = (x+M)^2/(1-x-M) - x^k,
    M = (x+P)^2/(1-x-P) - x^k.

Each subtraction removes exactly one forbidden root tree, whose proper subtrees are all permitted. By coefficient-by-coefficient uniqueness, P=M even though the shapes need not be complements. Set Y=x+P. Then Y=z+Y^2/(1-Y) for z=x-x^k; its formal solution is

    Y=(1+z-sqrt(1-6z+z^2))/4.

The total count is x+2P=2Y-x. These coefficients are nonnegative by the tree interpretation. On the real interval [0,r1], x-x^k is increasing (r1<1/5, k>=2) and at r1 is strictly below r0, since r1^k>=r0^k. Thus the displayed branch is real analytic in a neighborhood of every point in [0,r1], with no positive singularity there. By Pringsheim's theorem the nonnegative series has radius strictly greater than r1, so the permitted fringe-tree counts are O(r1^(-n)). The count of separable permutations avoiding s itself is exponentially smaller than the full class by exactly the same fringe argument with f=s and k=|s|+1. Hence the number of length-n separable permutations containing s is asymptotic to the total Schröder count. Dividing proves the claim. This conclusion requires no converse, no shellability conjecture, and is stronger than merely tending to zero. In particular any shellable fraction is bounded above by the same expression (published necessity of no disconnected subinterval).

## Shellability search: exact finite evidence and a limitation

A separate exact recursive coatom ordering search (script separable_rao83.py) found dual CL-shellability for every nonempty-bottom obstruction-free separable interval of rank>=3 through upper length eight: counts 22,268,2864,28398,269166 for lengths 4 through 8. The search uses the standard recursive atom-ordering criterion in the dual poset, with a prescribed initial segment of coatoms. For a current coatom c and already ordered set A, let B be the union of downsets of A, and let P be the coatoms of c lying in B and above the fixed lower. Condition (R2) is exactly that every common lower bound y>=s of c and some earlier coatom belongs to the union of downsets of P. Recursively order [s,c] with P first (R1), then continue the search on A∪{c}. The recursion decreases interval rank, and the subset search is complete. For this finite census safety is checked by exact duplicate-block lower sets propagated through downsets, not by an assumed shelling. Simple ascending lexicographic coatom order with earlier-priority recursion fails already for [1,21354]; ordinary left-deletion order fails for [12,14532], an ambiguity noted in the original article. Hence the census is not a proof of an unrestricted labeling or Conjecture 9.2.

## Reproduction and scope

- Python exact recurrence (SymPy QQ(x)), direct avoidance enumeration through n=9, all identities PASS: sims/separable_safe_enum83.py.
- Generate the integer-polynomial Lean certificate with sims/generate_separable_safe_enum_lean83.py. Local strict Lean 4.36.0-rc2 checking and independent leanchecker replay passed for the shared definitions and all 56 row/transition/recurrence certificates, distinctness and final polynomial identities, split into importable modules to fit the 45-second per-call cap. The mathematical tree interpretation is not end-to-end formalized.
- Exact RAO census: sims/separable_rao83.py --maxn 8.
- Prior finite-obstruction and maximum-exchange theorems are separate companion proofs; independent review requested. No new complete-original count for the enumeration or rarity theorem.
