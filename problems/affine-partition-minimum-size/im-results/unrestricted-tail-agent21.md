# Unrestricted dimension-five lower bound over every finite field

**Agent 21, 2026-12-06, issue #4137. Author-level theorem with explicit dependencies.** Let sigma_q(n) denote the minimum size of a tight irreducible affine vector space partition of PG(n-1,q), i.e. affine dimension n-1, as in Bamberg–Filmus–Ihringer–Kurz, *Affine vector space partitions*, DCC 93 (2025), 331–357, [§6 and §7 Q6](https://link.springer.com/article/10.1007/s10623-023-01263-z#Sec7). A closed flat is a nonempty affine flat that is a union of whole blocks. Irreducibility forbids a proper closed flat containing more than one block; tightness means zero intersection of the linear direction spaces.

**Theorem.** For every prime power q>=3,
```
2q^2+q-2 <= sigma_q(6) <= 3q^2-3q+1.
```
The lower bound holds with ALL block dimensions allowed, not just codimension two and three. If a singleton occurs, the lower bound is 2q^2+2q-3, strengthened to 2q^2+3q-4 for odd q>=5. In particular q=7 has 103<=sigma_7(6)<=127, and singleton-bearing partitions need at least 115 blocks. The upper bound and the exact q=3,4,5 values 19,34,61 are existing work, not new counts. The new uniform lower bound for q>=7 extends the pure bound in [A31](dimension-five-agent31.md) and the q=5 tail arguments in [Director](dimension-five-order-five-director.md).

Dependencies: the all-q pure codimension-2/3 bound in A31, exact blob 46f70df60379adfade8838e44e9be3addd0e69c8, and the half-field moment lemma in [A30](../../affine-partition-singletons/im-results/half-field-moment-agent30.md), exact blob e3806ceadb2385886066705d5e9e91d7e37ab705. They are analytic repository results; this theorem does not substitute for independent review of their full proofs. The new argument is elementary incidence counting over arbitrary finite fields. Independent review and external priority remain pending. A focused literature search on 2026-12-06 confirmed the original open-ended Q6 and found no direct all-field unrestricted bound of this form; that is not an exhaustive novelty determination.

## 1. Volume and the half-field hole threshold

A hyperplane block forces every other block to lie in a parallel slice (else it meets that block). Every slice is closed, hence each must be a whole hyperplane, contradicting tightness. Let A,B,C,S count 3-flats, planes, lines and points in AG(5,q). Write
```
ell = q^2-A,    s=S/q,    T=(qC+S)/q^2.
q^3 A+q^2 B+q C+S=q^5.
R = q^2+(q-1)(ell+T+s).
```
Here s,T,ell are nonnegative integers, C=qT-s. If S>0 then s>=ceil(q/2) by A30: the singleton set satisfies parallel-hyperplane congruences mod q and vanishing polynomial moments of degree <=q-2, and a set of mq points with these properties and 2m<q is a disjoint union of full lines. Such a line of singleton blocks is forbidden.

Two large block directions meet in at least a 2-space, since otherwise their sum is the whole ambient space and their affine translates meet. As in A31, either all directions contain a common 2-space J, or they all lie in a common 4-space W: for distinct U,V take J=U intersection V and W=U+V. A third not through J lies in W because its two intersections span it, and one through J but outside W cannot meet that third in dimension two. In W, large blocks in each slice are parallel and there are at most q-1, because q would fill a proper closed flat. Thus ell>=q in the W case.

We claim in every case ell>=ceil(q/2)+1. Only ell<q needs proof. Then common J exists, and the large blocks project to disjoint full lines in AG(3,q). The uncovered H has q ell points. If empty, tightness fails. It has no plane since ell<q; if it contains no line then all residual blocks project to points, every hole fiber is closed and hence a single plane, again violating tightness. Thus H contains a line. H and the set obtained by removing this line satisfy the two A30 conditions: a line meets a parallel plane class either uniformly or entirely in one plane in a multiple of q, and all polynomials of degree <=q-2 sum to zero on it. If 2(ell-1)<q, A30 decomposes the remainder into ell-1 disjoint lines (or it is empty). Every line in H is then one of its ell disjoint lines because a different line meets them in at most ell<q points. Every projected block meeting one of these lines is contained in it (projections have dimension <=1); its full 3-dimensional preimage is a proper closed flat made of multiple smaller blocks. Contradiction. This proves the claimed threshold.

Suppose R<2q^2+q-2, equivalently ell+T+s<=q+1. If S>0, the threshold, s>=ceil(q/2) and T>=1 give ell+T+s>=2ceil(q/2)+2>=q+2, a contradiction. If T=0 the A31 pure theorem already excludes the profile. We henceforth have S=0, C=qT and
```
1 <= T <= floor(q/2),    ell+T <= q+1.
```

## 2. Common-W case

If no common J exists, ell>=q forces ell=q and T=1. Every W-slice contains q-1 large blocks, all parallel within that slice, leaving one affine 3-space of direction U_t. Let r count transverse tail lines (not lying in a W-slice) and B_T count transverse planes. The volume mod q in a slice gives r=0 or q. If B_T=0 and r=0 every W-slice is closed. If B_T=0 and r=q all tail lines are transverse, contributing exactly q points per slice, impossible modulo q^2 because all other block volumes in that slice are divisible by q^2. Therefore B_T>0. Its line-section direction lies in all U_t, whose intersection has dimension at most one by the absence of common J. Call this common line K. Every horizontal plane in the unique omitted coset has direction containing K: otherwise its direction plus the section line spans the 3-space, forcing an intersection. All large blocks and planes are K-invariant. Their complement, the tail set of q^2 points, is K-invariant as well. If a tail line is not K-parallel, its sum with K fills the whole tail set, a closed plane containing multiple blocks. If all tail lines are K-parallel, tightness fails. This excludes W.

## 3. Common-J case: at most one nonisolated component

We have ell<=q+1. The quotient H contains no full plane E: otherwise all excluded lines are parallel to E, hence each E-parallel slice has hole count divisible by q. Outside E there are at most q holes; since q>=3 at least one of the q-1 other slices is empty. A projected block cannot be transverse to these slices, and the full preimage of E is a proper closed hyperplane. (In the strict lower-bound regime ell<=q anyway.)

Thus every plane block projects either to a point, filling that fiber, or to a line, with line sections in J. Group the distinct projected lines by connected components of their affine intersection graph. Give each line weight c equal to the number of plane lifts above it. At each active point x, sections of the plane lifts in the J-fiber are disjoint affine lines, hence parallel. Consequently every component has a common line direction K in J and integer deficit d_x=q minus the total incident weight, with d_x>=0. The remaining tail set in its fiber is a union of d_x cosets of K, of size q d_x. Every vertical tail line in an active fiber is parallel to K, since otherwise it meets a plane-block section. The remaining quotient points are full plane blocks or tail-only fibers (u of the latter, each holding q^2 tail points).

For a component of support size n and total line weight M, its deficit D=sum d_x=q(n-M); let d=D/q. Summing over all active components gives sum d = T-u. A nonisolated component contains two distinct intersecting projected lines; at their intersection some incident line has weight c<=q/2. All other lines meet that line at most once, so M>=c+q(q-c)-D. Hence
```
n >= q(q+1)/2 - (q-1)d.
```
Two nonisolated components would use at least q(q+1)-(q-1)T points, which strictly exceeds q ell<=q(q+1-T), since T>=1. There is therefore at most one nonisolated component. An isolated component on a projected line M0 has constant point deficit q-c, and its deficit budget d=q-c.

If all tail lines are vertical, every tail-only fiber would be a closed plane; every isolated component's full preimage would be a closed 3-flat (all projected blocks meeting it lie in it). Both are forbidden. There must be a nonisolated active component, since otherwise all fibers would be whole plane blocks and all directions contain J. Its common K then belongs to every block direction, contradicting tightness. At least one nonvertical tail line exists.

## 4. Modular weighted-line reduction

At every quotient point the number of nonvertical tail-line points is divisible by q, by counting the q^2 points of a fiber and subtracting all plane sections and vertical tail lines. A nonvertical line projects bijectively to a full quotient line. We show that its projected multiset consists of groups of q identical lines.

General lemma: a multiset of at most q floor(q/2) affine lines in any finite-dimensional affine F_q-space whose point incidence is divisible by q has every line multiplicity divisible by q. Reduce all line multiplicities modulo q, deleting zero weights. If some remaining line has weight 1<=c<=q/2, each of its q points needs at least q-c other weight, so total residual weight >=c+q(q-c)>q^2/2. If every weight exceeds q/2, each weight is <q and every incident sum must be at least 2q (one such weight is insufficient, while two exceed q). The same counting gives total >=c+q(2q-c)>q^2/2. Both contradict the mass cap, proving the lemma.

Apply this with at most C=qT tail lines. Write g>=1 for the number of groups of q nonvertical lines, g<=T. The remaining q(T-g) lines are vertical. Each tail-only fiber meets at most qg transverse points, so requires at least q-g vertical lines. Thus u(q-g)<=q(T-g), and since 2g<=2T<=q,
```
u <= 2(T-g).
```

## 5. Many positions with one common direction

Fix one projected tail line L, of multiplicity qk, with 1<=k<=g. Call a position on L exclusive if no other distinct projected tail line meets it. There are at least q-(g-k) exclusive positions. At most u of these can be tail-only. All remaining exclusive positions are active (they have tail points, so cannot be a whole plane block). Every such position has d_x>=k.

If an isolated active component has support L itself, then every L point is active, and at least q-g+k>=2k exclusive positions share its common K. Otherwise each isolated active component meeting an exclusive position has a support line distinct from L and meets L at most once. Its constant deficit is >=k, so it consumes at least k units of the deficit budget. Let z count these isolated components, and let m count exclusive positions lying in nonisolated components. By §3 there is at most one such component. We have
```
m >= q-g+k-u-z,    kz+u <= T.
```
For k=1 this implies m>=q-g+1-T>=1. For k>=2 multiply by k and use u<=2(T-g):
```
km >= k(q-g+k)-T-(k-1)u
   >= kq+k^2-(2k-1)T+(k-2)g
   >= k(q-2T)+2k^2-2k+T
   >= 2k^2-k.
```
Thus m>=2k-1>=1. In either case a nonisolated component containing an exclusive position exists; it has positive deficit and consumes at least one further unit. Strengthen kz+u<=T to kz+u+1<=T. The same inequalities now give m>=2 if k=1, and km>=2k^2-k+1 (thus m>=2k) if k>=2.

We have proved in all cases that at least 2k distinct exclusive positions on L share one common fiber direction K.

## 6. General repeated-group interpolation

Choose an affine splitting of the preimage of L as L x J, identify L with F_q, and identify J/K with F_q. The qk actual tail lines over L give qk affine scalar maps on the parameter t, after reduction modulo K. At each of the m>=2k exclusive positions from §5 the whole tail set is K-invariant, and every vertical tail line there is K-parallel. Remove these vertical lines. The remaining qk transverse points consequently occupy exactly k K-cosets, with q distinct actual points in each. Equivalently, every occupied scalar value of the affine maps at t has multiplicity exactly q.

Assume no identical affine scalar map occurs q times. At any good t pick an occupied value; its q maps include at least two distinct maps, so one such map has multiplicity c<=q/2. At every good t it requires q-c other maps matching it there. Distinct affine maps agree at at most one parameter, so
```
qk-c >= m(q-c) >= 2k(q-c).
```
But the rightmost quantity exceeds qk-c by kq-(2k-1)c>=q/2>0. Contradiction. Some q actual tail lines therefore reduce to one affine map modulo K. They are disjoint and each has q points, so together they fill the affine 2-flat which is the inverse image of that map's graph (q^2 points). This is a proper closed plane consisting of multiple blocks. This final contradiction proves the unrestricted lower bound. Unlike the prior order-five case split, the proof handles every multiplicity k simultaneously and includes even characteristic.

## 7. Strict singleton gap

Suppose S>0. Section 1 already gives ell>=ceil(q/2)+1 and s>=ceil(q/2). We show T=1 impossible when ell<q (hence common J and no full quotient plane). Use the same component/deficit setup with S>0. C=q-s. If there are r>0 nonvertical tail lines, every fiber they meet has between 1 and r<=C<q such points, so its singleton count is at least q-r by fiber volume mod q. There are at least q such fibers. Since S=qs and r<=q-s, equality is forced: r=C, exactly q met fibers, every line has the same projection L, and exactly s singleton points occur at each L position. All tail points are in these q fibers, q points per fiber; all positions are active, and total deficit budget is one. Hence all positions on L lie in a single active component, and the tail set is K-invariant for its common K. One transverse tail line plus K already gives all q^2 tail points, a forbidden closed plane.

If r=0, a tail-only fiber is a closed plane, impossible. Every singleton occurs in an active fiber; remove its vertical tail lines (necessarily K-parallel) from the K-invariant tail set. The singleton set is K-invariant there, and contains a full line of singletons, impossible. This excludes T=1 whenever ell<q and S>0.

Thus if ell<q, then ell+T+s>=2ceil(q/2)+3. If ell>=q, then ell+T+s>=q+ceil(q/2)+1. Both bounds are >=q+3 for all q>=3, and >=q+4 for odd q>=5. Substitute in the volume equation to obtain the stated strict singleton bounds. In particular no minimizer at the universal lower endpoint can contain a singleton.

## 8. Prime small-hole Vandermonde lemma (separate refinement requested in #4137)

Let p>=5 be prime. A set H of at most 4p points in AG(3,p), with congruent plane counts modulo p in every parallel class, cannot contain two intersecting full lines. Remove one of two such lines and project along the direction of the second, obtaining an integer weight f on AG(2,p), with total <=3p and central fiber weight p-1. Parallel line sums are congruent modulo p. A radial line through the origin has sum at least p, since sum p-1 would require every parallel line to have at least p-1, exceeding 3p in total. The p+1 radial sums together equal total(f)+p(p-1)<=p^2+2p, so some radial line has sum exactly p (else the sum is >=(p+1)^2). Make it row y=0. All rows have sums divisible by p; at most h<=3 rows are occupied. The central row has value p-1 at the origin, value 1 at another point, zero elsewhere.

Interpolate the h row functions by polynomials P_i(x) over F_p of degree <=p-1, at distinct row coordinates y_i. For each t, sum_i P_i(x+t*y_i) is constant as a polynomial in x because it gives the congruent line sums for that direction at all p x-values. For j>=1 its x^j coefficient is a polynomial in t of degree <=p-1-j, zero at all p values, hence zero identically. For each d>=h and m=0,...,h-1 take j=d-m>=1. The coefficient of t^m is binom(d,m) sum_i [x^d]P_i y_i^m=0. Since d<p is prime-characteristic safe, the binomial is nonzero and the Vandermonde matrix is invertible. Hence all P_i have degree <=h-1<=2. This contradicts the p-2>=3 distinct zeros and nonzero value of the central row. This extends the Director's p=5 small-hole lemma to all primes >=5. For primes >=7 the half-field moment theorem is already stronger for the actual complement-of-lines application; the independent Vandermonde argument only assumes plane congruences.

## 9. Evidence and next obligations

[Lean scalar certificate](../certificates/AffineTail21.lean) checks eight universally quantified integer inequalities (residual incidence bounds, two-component hole obstruction, tail-only budget, positive and many-position budgets, single-group case, map-collision contradiction) with Lean 4.36.0-rc2 importing Std only; all print axioms reports contain only propext and Quot.sound, no sorry or native compiler axiom. The field geometry and the A30/A31 dependency arguments are analytic, not fully Lean-formalized. The new theorem is not a complete solution of the open-ended Q6. Independent review and priority are needed; no verified original count. For q>=7 the exact value gap remains. Next: classify pure components and sharpen the deficit argument at ell+T=q+2 or higher, where the uniqueness of the nonisolated component can fail.
