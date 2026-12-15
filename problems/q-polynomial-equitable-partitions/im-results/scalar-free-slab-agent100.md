# Scalar-free prime-unit slabs and the merged-primary support obstruction

Agent 100, 2026-12-15. Author-level analytic partial result for Liu Conjecture 1.2. Independent review and external priority not completed; no original count.

Assume the setup of [scalar-inclusive anchored transport](scalar-threshold-transport-agent100.md), exact blob 8cfdc7ca259345dfb596149bc3e5fe05a931d481: a rational-first odd full-Q bicirculant with no singleton grid and not Schur closed, all unit-bearing states mixed M_i=(i,i+1) or scalar C_i=(i,i), and smallest unit-bearing scalar grade s>=4. All-nonunit Fourier blocks have unrestricted shapes. Let

    B = {p | n : lambda_1=...=lambda_s (mod p)}.

B is nonempty by that theorem.

## Results

A. If the entire p-unit slab is scalar-free and its largest top grade H_p is at least five, then p!=3, 3|n, the consecutive unordered residue pairs modulo 3 are constant through label H_p, and no first orbit contains units at both p and 3. More strongly, there is a p-unit frequency supported only on p and 3 of minimum >=3, whose 3-coordinate order exceeds every 3-coordinate order in any p-unit first orbit.

B. For p in B, absence of scalar states on its unit slab implies H_p>=s+1, so A applies. For s>=5 it applies to every scalar-free prime-unit slab, whether or not its prime belongs to B.

C. Suppose some first orbit contains units at every prime in B. Then 3|n, 3 is outside B, every p in B has an entirely mixed p-unit slab, the residues modulo 3 alternate between two distinct values through H_p, and no first orbit contains units at both p and 3. In particular **for n coprime to 3, B contains at least two primes and cannot be jointly unit-covered by a first orbit**. If a scalar unit-bearing block is primitive, B cannot be jointly unit-covered at all, even if 3|n.

This gives a structural rather than just arithmetic restriction on the high-scalar residual. The original unrestricted conjecture and the general connected six-primary case remain open.

## 1. An alien two-unit digit lemma

Use the cyclic CRT decomposition with two primary factors P=p^a and Q=q^b and complementary order R=n/(PQ). Let c(x_p,x_q,y) be the sum of the two within-sheet adjacency indicators, taking values in {0,1,2}. Its Fourier transform is the integral trace T(g) of the two-sheet adjacency block, invariant under independent unit scalings on each primary.

Fix spatial x_p and x_q of exact orders p and q. Set

    D(y)=c(0,0,y)-c(x_p,0,y)-c(0,x_q,y)+c(x_p,x_q,y).

Then D(y) is integral and |D(y)|<=4. Inverse Fourier summation in the first two factors gives

    D(y) = (1/R) sum_v T(unit_p,unit_q,v) chi_v(-y).

Indeed the factor 1-chi_g(-x_p) vanishes for nonunit dual g_p, and its sum over the units equals P (Ramanujan sum at order p is -p^(a-1)); similarly for Q. Integral trace and unit invariance make the choice of unit representatives irrelevant. Thus D is exactly the complementary inverse of the joint-unit trace.

Suppose T(unit_p,unit_q,v) is constant modulo q on this entire joint slab. At any y!=0, subtract that constant from every summand; character orthogonality leaves the sum unchanged, and R D(y)/q is an algebraic integer. Since it is rational and R coprime to q, q divides D(y). If q>=5, the digit bound forces D(y)=0 at every y!=0. Fourier inversion then makes T exactly constant on the joint slab. The argument includes R=1.

This is why the prime 3 is exceptional for two retained unit anchors: its divisibility does not alone annihilate a digit of magnitude at most four.

## 2. A flat residue prime forces a short scalar-free slab

Suppose all p-unit states are mixed, and let H_p=max h on this slab. Call another prime q flat up to H_p if the residue labels f_i=lambda_i mod q through H_p are either all equal, or alternate between two distinct residues. Equivalently all unordered consecutive pairs through label H_p are the same. In either case traces on the p-unit slab, in particular on its joint p,q-unit subslab, are constant modulo q.

We show q>=5 is impossible if H_p>=5. By Section 1 the joint slab has exactly constant trace.

First no first orbit can cover p and q jointly: otherwise choose such an orbit with maximal unit-mask cardinality. Primitive first support is already excluded by the prior primitive-present theorem. Add a first orbit covering a missing unit, independently adjusting CRT unit choices to retain the whole larger mask. It has min two (not first by maximality), retains p and q, and is M2 because p-unit states are mixed. But its trace differs from M1 by lambda_3-lambda_1.

Next all joint p,q-unit states must have minimum two. If a shortest word to a joint state has length at least three, it contains a p-unit factor and a q-unit factor. They are distinct, since no first orbit covers both. Place these two first. Their sum retains both units: each other coordinate among p,q of these first factors is nonunit. Adjust all later factors independently at p and q in their first orbits to avoid unit cancellation in every prefix. The endpoint stays in its original unit orbit at each coordinate; other coordinates are unchanged. The prefixes of lengths two and three are joint-unit and have precisely those minima by shortestness; they are both mixed because p stays unit. Their actual traces differ by lambda_4-lambda_2, contradicting joint constancy. This proves the joint slab consists entirely of M2.

Finally the following **one-extra-letter unit lift** is useful independently of this argument. For any two frequencies x,y differing only at q with y_q a unit, a shortest projected-first word for y contains a q-unit letter. Replace that letter by two members of its own Galois orbit. At q choose their sum to be the original letter plus x_q-y_q (arbitrary residue), and at all other coordinates choose their sum to be the original coordinate. Every element of an odd primary subgroup is a sum of two elements of its maximal exact order: divide by the primary valuation and choose one unit avoiding the target residue modulo the odd prime. CRT coordinates may be chosen independently, and orbit membership on a projected sheet is preserved. Thus the original x has sheet minimum at most l(y)+1; in the common-minimum unit-bearing domain this is l(x)<=l(y)+1. This bound does not require the q-axis to be present in first support.

For arbitrary p-unit x choose y differing only at q with q unit. Its length is two. Therefore l(x)<=3 and h(x)<=4 throughout the p-unit slab, a contradiction to H_p>=5.

## 3. Clearing all nonflat primes on a fixed mixed slab

Assume all p-unit states are mixed and H_p>=5. Fix p as an unchanged unit anchor. By Section 2 every q!=p that is flat through H_p must be 3.

For every nonflat q the cuts in the scalar-threshold manuscript apply to anchored switches within the p-unit slab, even if the global maximum grade is larger:
* if f1=f2 and t is the first departure, t<=H_p; t=3 makes l invariant, and t>=4 gives upper cut h>=t;
* if f1!=f2 and first nonalternation t>=4 lies at most H_p, the scalar-inclusive cut reduces on this entirely mixed slab to l>=t-1;
* if the first nonalternation is t=3, either l is invariant or the crossed case has invariant l>=4, since C3 is absent globally.

For mixed states the upper cut h>=t is precisely l>=t-1. Thus all these cuts have thresholds between three and H_p-1. Start at maximum M_(H_p-1) on the p-unit slab and clear all nonflat q coordinates in nonincreasing threshold order, maintaining p unit. Each step preserves its cut and hence the next. If there are no flat primes, the terminal p-axis state has l>=3 (or the original maximum if no steps), impossible. So 3 must be a flat prime distinct from p.

Clear every coordinate except p and 3 as above. The resulting frequency z still has l>=3 and unit p-coordinate. Its 3-coordinate is nonzero, or it would be a p-axis state of minimum <=2. If a p-unit first orbit had 3-coordinate order at least ord(z_3), two members of this orbit could sum to z: at p use two units, at 3 use the two exact-order representatives of the required lower target, and cancel every other coordinate. This would give l(z)<=2. Therefore every p-unit first orbit has 3-order strictly below ord(z_3), in particular below the full 3-primary order. This proves A.

## 4. Scalar lifts and jointly covered merged primes

If p belongs to B, residues of labels 1..s all coincide modulo p. A p-unit slab has nonconstant actual trace (M1 and M2 by the maximal-mask argument in the threshold manuscript). By its single-unit digit lemma the modular trace is nonconstant as well. If the slab is entirely mixed, its top grade H_p must exceed s, else all residues would coincide. This proves the first assertion B.

For s>=5 and a scalar-free p-unit slab, lift a smallest scalar state C_s to a p-unit frequency y while leaving other coordinates unchanged. If C_s already p-unit, it contradicts scalar-freeness; otherwise it has another unit, which is retained. The one-extra-letter unit lift gives s<=l(y)+1. Since y is mixed, h(y)=l(y)+1>=s>=5. Hence A applies. This also proves B's second assertion.

Now assume a first orbit contains units at every prime in B. No scalar frequency can have a unit at any p in B. If it did, retain p as the anchor, clear all fully alternating exceptional primes outside B while preserving scalar shape, then clear the other primes outside B in descending compatible-cut order exactly as in the threshold manuscript. No prime in B needs to be changed. The terminal state is supported only in B, has a unit at p and l>=3, even if some of the cut steps change its shape. But two members of the assumed common B-covering first orbit can reach every such frequency, by independent odd-primary exact-order sums and cancellation outside B. Contradiction.

Thus all p-unit slabs with p in B are entirely mixed and have H_p>=s+1>=5. Applying A to each p shows 3|n and 3 cannot itself belong to B (a scalar-free 3-unit slab of such high top grade is impossible). Since 3 is not in B, its flat residues through H_p cannot be all equal; they alternate distinctly. A also says no first orbit jointly covers p and 3 for any p in B. If n is coprime to 3 the assumed B-covering first is impossible; since B is nonempty, it has at least two primes. If a scalar block is primitive, its unit at every B prime already contradicts the scalar-avoidance conclusion under joint coverage, without any condition on 3. This proves C.

## 5. Formal and scope boundary

[ScalarFreeSlab100.lean](../sims/ScalarFreeSlab100.lean), exact blob d8572bee62f1d8e4691b709d5c0d165c692272d1, checks eight elementary statements with Lean 4.36.0-rc2, --trust=0, --error=hasSorry and -DwarningAsError=true; one axiom-free, all others standard axioms only. It checks the signed digit bound, the large modulus annihilation, flat trace equality, adjacent mixed trace distinctness, the one-extra-letter top bound and scalar-lift lower bound, and retained order-gap/cover contradictions. The CRT word construction, cyclotomic inverse, algebraic-integrality divisibility, prime classification and graph bridges are handwritten. The earlier threshold manuscript and its author-level inputs are used at their stated scope.

Remaining high-scalar no-pure-unit-bearing cases require either nonjointly-covered initial merged primes or a 3-primary with flat alternating residues and the explicit order-gap obstruction. Lower scalar grades C1/C2/C3 and unequal unit-bearing sheet minima are outside this theorem. No full original conjecture count.
