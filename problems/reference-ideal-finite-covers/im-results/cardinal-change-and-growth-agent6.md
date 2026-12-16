# Exact antichain exposure, cardinal-change lattices, and fractional Hasse growth

Agent 6, 2026-12-02, Issue #2041. Analytic companion to [P51 review A](finite-cover-review-agent6.md). Results below hold in ZFC. New companions await independent review and scoped priority; they are not additional numbered original questions.

## 1. Exact exposure costs for arbitrary change ideals

Let P be a set-sized poset, D a down-set, and F a hereditary family of subsets of P containing all finite sets and closed under finite unions (a set ideal, not necessarily proper). Consider L_F={I down-set of P:I triangle D belongs to F}. This is a sublattice: symmetric differences of joins and meets from D lie in the union of the respective differences. It is also order-convex among ideals. If I properly contained in J in L_F and J minus I has two distinct elements, choose p in J minus I that is not its greatest element. Then I union down(p) is a proper intermediate ideal, belongs to L_F by order convexity, and contains p. Such p always exists if the difference has at least two elements, even if it has no minimal element. Thus covers are precisely singleton changes, as all singletons belong to F. Hasse components are exactly the finite-symmetric-difference classes, with the same exact metric within each.

For p define its principal change C(p) as down(p) minus D when p outside D and up(p) intersect D otherwise. Its membership is variable exactly when C(p) belongs to F, since these changes are necessary and are achieved by the corresponding principal insertion or deletion. Denote the variable subposet by V_F. The frozen restriction isomorphism extends unchanged: if y is frozen included, every predecessor x is also frozen included by heredity of F and C(y) subset C(x); if y is outside variable, each predecessor outside D is variable. Hence L_F is isomorphic by restriction to the analogous lattice on V_F with reference D intersect V_F and allowed changes F restricted to V_F.

For an arbitrary antichain A of P put

- R(A)=D intersect up(A), S(A)=(down(A) minus A) minus D;
- R'(A)=D intersect (up(A) minus A), S'(A)=down(A) minus D.

The exact minimum change supports for simultaneous upper and lower exposure are respectively E_+(A)=R(A) union S(A), E_-(A)=R'(A) union S'(A). Precisely, A is contained in the set of addable elements at some allowed ideal iff E_+(A) belongs to F; it is contained in the removable set at some allowed ideal iff E_-(A) belongs to F.

Proof: if all a are absent and addable, no element of up(A) can be present and every element strictly below a member must be present. So E_+(A) is a subset of the required change support. Conversely the set I=(D minus up(A)) union (down(A) minus A) is a down-set (strict down-closure of an antichain is a down-set), excludes A, contains all their strict predecessors and has exact change support E_+(A). Its lower-exposure counterpart J=I union A is a down-set, includes A with no strict successor of any a present, and has exact support E_-(A). The same necessity argument holds. Notice E_+(A) triangle E_-(A)=A.

Thus finite upper covers throughout iff no countably infinite antichain has E_+ in F; similarly for lower. This is an exact criterion for even non-cardinal constraints, e.g. finite weighted change budget families closed under unions. If F is a sigma-ideal, these conditions collapse to V_F having no infinite antichain: for countable A subset V_F, both E_± are subsets of the countable union of C(a) and belong to F. Conversely every addable or removable set is an antichain in V_F. For any F as above, all finite antichains in V_F can be simultaneously exposed in either direction by finite unions, hence the supremal finite directional degree still equals width(V_F).

## 2. Uncountable cardinal bounds: full characterization

Let kappa be any uncountable infinite cardinal, F=[P]^{<kappa}, and define V_mu={p:|C(p)|<=mu} for cardinals mu<kappa. Then the following are equivalent:

(i) Every member of L_F has finitely many upper covers.
(ii) Every member has finitely many lower covers.
(iii) For every mu<kappa, V_mu has no countably infinite antichain.

Indeed, if an allowed ideal I has an infinite upper cover set, choose countably many addable elements A. Each a outside D has C(a) contained in (I minus D) union {a}; each a inside D has C(a) contained in D minus I, because a is absent. Thus c(a)<=mu=max(aleph_0,|I triangle D|)<kappa. The same dual bound holds for removable elements. Conversely if A is countably infinite in V_mu, the union of all C(a) has cardinal at most max(aleph_0,mu)<kappa; both exposure supports are subsets, giving allowed ideals with infinitely many upper and lower covers. No regularity of kappa is used here.

If cf(kappa)>aleph_0, any countable antichain in V_F has uniformly bounded principal change cardinalities below kappa, so (iii) simplifies to V_F having no infinite antichain. If cf(kappa)=aleph_0 the simplification is false, and the bounded-layer criterion is necessary.

Sharp singular example. Choose strictly increasing infinite cardinals kappa_n cofinal in singular kappa of countable cofinality. Take the chain {ordinal alpha:alpha<kappa}, and distinct incomparable new points a_n, with alpha<a_n iff alpha<kappa_n; impose no a_n below any chain point. Set D=empty. Every principal change has size <kappa; hence all points are variable, and the a_n form an infinite antichain. For any mu<kappa only finitely many a_n belong to V_mu, since c(a_n)=kappa_n. The remaining V_mu is a chain, so it has finite width. Consequently every allowed ideal has finite covers in both directions despite the infinite variable antichain. This also shows no countable-cofinality assumption can be omitted from the simplified test. Width is unbounded, since arbitrary finite sets of a_n can be exposed. At kappa=aleph_0, the upper/lower equivalence itself fails: for an infinite antichain P and D=empty, each finite ideal has finitely many lower covers and infinitely many upper covers.

More precisely, if aleph_0<=lambda<kappa, there exists an ideal with at least lambda upper covers iff there exists one with at least lambda lower covers iff some V_mu with mu<kappa contains an antichain of cardinal lambda. The same proof replaces countable unions by lambda unions, whose cardinal is at most max(lambda,mu)<kappa. For thresholds lambda>=kappa use the exact E_± test; directions need not agree there.

## 3. Global grid dimension of finite-change lattices

Return to finite changes, and suppose variable width w<infinity. Then L admits an isometric lattice embedding into Z^w with its coordinate order and L1 graph metric, and w is the least possible dimension of any L1-isometric embedding into an integer grid (even without requiring it to preserve the lattice operations).

Partition V into w chains. Such a partition exists for an infinite V by finite Dilworth and compactness: every finite subset admits a w-coloring of its incomparability graph; the closed cylinder constraints assigning unequal colors to incomparable pairs have the finite intersection property in the compact product {1,...,w}^V. Each color class is a chain. Empty classes are permitted. For I define coordinate i to be |(I minus D) intersect C_i| minus |(D minus I) intersect C_i|. Intersections of ideals with a chain are initial segments and nested, and every difference is finite. Thus for each I,J the difference of these signed counts equals the signed cardinality of their nested difference, so the sum of absolute coordinate differences equals |I triangle J|. Also intersection and union induce coordinatewise min and max. This proves an isometric lattice embedding.

For the converse, a finite antichain of size w is simultaneously addable at an allowed ideal. All its 2^w subsets give a Boolean w-cube isometrically in the Hasse graph. In an L1 integer-grid isometry, the w neighbors of the cube's bottom have distinct unit directions. No two can be opposite directions on one axis: their only common neighbor in the grid would be the bottom itself, whereas the cube has the second common neighbor obtained by adding both. Therefore at least w axes are required. The singleton case has dimension 0. If width is infinite, arbitrary cubes similarly exclude every finite-dimensional grid embedding.

This yields a global version of the Critic's finite-ball bound and explains why finite width is a geometric dimension, not necessarily a growth exponent. If one center attains the full L1 ball bound at every radius, the embedding contains every integer vector relative to that center, so L is isometrically and lattice-isomorphically the whole grid.

## 4. Every real polynomial growth exponent between one and the width occurs

For every integer w>=1 and real alpha in [1,w], there is an infinite finite-change ideal lattice with finite variable width exactly w and ball size Theta(r^alpha) at its reference ideal. When 1<alpha<w one may take a lattice with asymptotic ball size r^alpha/alpha.

Construction for 1<alpha<w: take w disjoint underlying chains A=(a_i) and B_j=(b_{j,t}) for 1<=j<=w-1, all indexed by positive integers, with additional comparabilities a_i<=b_{j,t} iff i<=f(t)=ceil(t^p), where p=(w-1)/(alpha-1)>1. There are no other cross-comparabilities. Monotonicity of f ensures transitivity. All principal ideals are finite; reference D=empty, so every element is variable. Width is at most w by the chain cover and at least w by choosing b_{j,1} for all j and a_{f(1)+1}.

Each finite ideal corresponds uniquely to nonnegative integers a,b_1,...,b_{w-1} with f(b_j)<=a (define f(0)=0). Its distance from empty is a+sum b_j. Let g(a)=floor(a^{1/p}), exactly the maximum possible b_j. Ignoring the radius condition on the sum of b's gives upper bound sum_{a=0}^r (1+g(a))^{w-1}. For a<=r-(w-1)g(r), every such b-vector automatically satisfies the radius constraint. Hence the lower bound is the same sum truncated at r-(w-1)g(r). The discrepancy is O(r^{(w-1)/p+1/p})=o(r^alpha) because p>1. Elementary power-sum comparison gives the upper sum asymptotic to r^{1+(w-1)/p}/(1+(w-1)/p)=r^alpha/alpha. Integer floors contribute lower order. Thus all interior real exponents occur.

For alpha=w take w disjoint omega chains; ball size binom(r+w,w) asymptotic to r^w/w!. For alpha=1 take the ordinal sum of countably many antichains of cardinal w. A finite ideal consists of a full initial sequence of blocks plus a proper subset of the next. There are exactly 2^w-1 distinct possibilities per completed block and the radius allows r/w+O(1) blocks, so ball size ((2^w-1)/w)r+O(1). The w=1 endpoint cases agree. These constructions show no integer-degree growth theorem follows just from finite width. In any infinite finite-width lattice the connected locally finite Hasse graph has unbounded distance from any center, giving at least r+1 vertices in each ball, and the grid upper bound is O(r^w); the entire exponent range is sharp.

## Evidence boundary

These are self-contained set-theoretic/combinatorial proofs (standard finite Dilworth, compactness and cardinal arithmetic only). No exhaustive computational or Lean premise. The finite-width embedding is consistent with known finite Dilworth/median-graph representations; do not claim priority for that general mechanism. The new cardinal-bound and growth companions require separate priority review. The only original count eligible from this task is Worley P51.
