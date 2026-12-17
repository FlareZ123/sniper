# Shallow unit-bearing component exclusion by the missing CRT rectangle

Agent 100, 15 December 2026, #5561. Author-level analytic partial result; independent mathematical review and external priority not completed. No original-conjecture count.

## Theorem

Let X be a connected regular simple graph with rational first nonprincipal adjacency eigenvalue, a full Q-ordering F_i=V_0+...+V_i ending in all vertex functions, and a semiregular cyclic automorphism with two orbits of common odd size n. Suppose the nonzero first-frequency support is separated into two nonempty groups of primary CRT factors C and D (each may itself be a union of connected components).

A local frequency is unit-bearing if some coordinate is a unit modulo its underlying prime. Write Mj for a mixed earliest line at grade j which fills at grade j+1, and Cj for a full earliest plane of grade j. Assume **every unit-bearing local frequency in C has type M1, M2 or C2**. There is NO restriction on all-nonunit local frequencies in C, and no restriction on the local shapes in D.

Then X is Schur closed or admits the two nontrivial equitable partitions with singleton cross-intersections in Liu Conjecture 1.2.

In particular, a separated component with a primitive mixed first line and with no coordinate-spanned unit-bearing first block suffices, at arbitrary primary exponents. This is because two members of a primitive first orbit reach every local target, giving both sheet minima at most two, and any mixed earliest line at a unit-bearing frequency upgrades one grade later. Nonunit firsts may be pure, scalar or delayed. This removes a genuine axis-present two-component family from the residual 2+4 and 3+3 six-primary splits of #5561. The proof does not assume simultaneous repeated-unit coverage in D.

## 1. Inputs and notation

Assume neither Schur closure nor an equitable grid. Use the Fourier/filtration notation of [A14's disconnected-primary theorem](https://github.com/FlareZ123/sniper/blob/cbed36bd58a479a69cc98a88f270abb1bccf725b/problems/q-polynomial-equitable-partitions/im-results/disconnected-primary-gap-agent14.md), exact manuscript blob 482f54a5c2977b3fdbdfec7de493a5b314f5e964, and [A14's isolated-primary theorem](https://github.com/FlareZ123/sniper/blob/4c420c98771f3cf68d2298d2b461ddd0f92dc241/problems/q-polynomial-equitable-partitions/im-results/isolated-primary-components-agent14.md), blob 9861875131e7f137b31f539a7ae112038a3682de. These analytic dependencies are author-level, not independently certified here. In particular:

* The distinct adjacency eigenvalues lambda_i are integers by rationality of the first eigenspace and its product filtration. At any two frequencies differing in one primary p-coordinate their unordered eigenvalue pairs agree modulo p, by cyclotomic residue reduction, even if neither coordinate is primitive. Integer oriented diagonals of diagonal blocks likewise agree modulo p.
* Local sheet minima add across C,D. A mixed earliest line of minimum i fills at i+1 (immediate) or i+2 (delayed), since W_2(0) is full. Multiplication by an immediate mixed local factor upgrades a mixed product at one extra degree. A scalar or pure local block gives coordinate-spanned combined blocks, with ordered labels at additive sheet minima.
* A shortest mixed local monomial has mixed prefixes at every smaller positive degree: a shorter prefix on either sheet would shorten the final minimum; a pure or full prefix would yield a pure vector at its mixed final line. Thus the mixed minima in D are the interval 1..K if any occur. Similarly every sheet minimum from 1 through J occurs, where J is the largest local sheet minimum in D. K<=J. At every t>K the sheet-minimum witness is diagonal. Any diagonal witness somewhere gives a diagonal sheet minimum at some t<=K+1 (if necessary take a prefix of minimum K+1).
* Terminal separation gives a unit-bearing first on each sheet for every primary. Each primary-axis frequency has both sheet minima <=2, by the odd two-unit-sum argument. Mixed firsts with a unit coordinate upgrade at degree two. If every nonzero local block in D is mixed, D contains an immediate M1 by separation and unit upgrade.

For a prime p of C put f_i=lambda_i mod p and E_i={f_i,f_(i+1)} as an unordered multiset including multiplicities. Equality of overlapping one-step pairs E_i=E_(i+1) implies f_i=f_(i+2); equality with a scalar pair {a,a} forces both entries equal a. All residue statements below are modulo the underlying prime, not the full primary order.

**Nonconstant slab.** For every p of C the actual trace on the p-unit slab is nonconstant. By separation a p-unit first h exists in C and has type M1 by hypothesis. At (h,0) its trace is lambda_1+lambda_2. Add a nonzero first local frequency of D. If D's block is mixed, the resulting pair is (2,3) (even if D's first is delayed). If full it is (2,2), and if pure with other sheet minimum b>=2 it is (2,b+1). Every resulting trace differs from lambda_1+lambda_2 by distinctness of the labels. On the other hand, a constant trace residue on the entire p-unit slab would force exact constancy by the prime-unit trace digit lemma: the p-unit Fourier marginal is the transform on the complementary group of the integral differences C(0,y)-C(x_p,y), with digits in [-2,2] and p>=3; inversion at y!=0 gives a multiple of p, hence zero. Here the spatial trace indicator C is the sum of the two within-sheet adjacency indicators, not the CRT group denoted C. Therefore every complete residue collapse that makes the trace constant on that slab is impossible.

## 2. Three local transitions

Consider a change of only the p-coordinate between two *unit-bearing* local C frequencies. Call a transition 12 if it joins M1 and M2, 1s if it joins M1 and C2, and 2s if it joins M2 and C2. The comparisons below hold with every fixed D background. For any p-unit local C block, global grades are bounded by J+2 for diagonal D, by K+3 for mixed D, and by 3 when D=0. If no unit-bearing M2 occurs in C, the mixed-D bound improves to K+2. No bound on grades of nonunit C blocks is needed for the slab.

### Transition 12

The two local pairs give f_1=f_3. With a mixed D block of minimum i, the two products are immediate mixed blocks of minima i+1 and i+2. Hence f_(i+1)=f_(i+3) for every 1<=i<=K, whether the D block itself is immediate or delayed. Thus f_1,...,f_(K+3) alternate in two residues when K>=1.

For a diagonal D block at either sheet minimum t, the oriented comparison gives f_(t+1)=f_(t+2). If D has any diagonal block and K>=1, a diagonal minimum t<=K+1 merges the two alternating residues. For t>K every sheet-minimum witness is diagonal, extending the collapse through J+2. If K=0 all sheet minima 1..J give adjacent equalities, and f_1=f_3 merges f_1 into that chain. In either case all grades on the p-unit slab have one residue, impossible. Therefore D must have only mixed earliest blocks at nonzero frequencies, with J=K>=1.

In this case the two alternating residues must be distinct, since otherwise the slab again collapses. Both M1 and M2 local pairs have two distinct residues while C2 has equal residues. Consequently every p-change between unit-bearing local C frequencies preserves the C2 indicator. In fact if C2 never occurs at a p-unit C frequency, all slab traces are the same alternating sum f_1+f_2, still impossible.

### Transition 1s

Locally {f_1,f_2}={f_2,f_2}, giving f_1=f_2. Adding any mixed D minimum i gives the pair E_(i+1) versus the scalar pair at i+2, forcing f_(i+1)=f_(i+2). Adding a diagonal D sheet minimum t gives f_(t+1)=f_(t+2). Every sheet minimum 1..J has one of these witnesses, so f_1,...,f_(J+2) coincide.

If J>K, or if no unit-bearing M2 occurs in C, this covers all slab grades and is impossible. Otherwise J=K>=1, and the sole possibly different slab label is f_(K+3). It must differ from the common residue. Fix any mixed D block of minimum K. The product with M2 has grade pair (K+2,K+3); the products with M1 and C2 have pairs (K+1,K+2) and (K+2,K+2). Thus every p-change between unit-bearing C frequencies preserves the M2 indicator.

### Transition 2s

Locally f_2=f_3. Adding each mixed D minimum i gives E_(i+2) versus the scalar at i+2, hence f_(i+2)=f_(i+3). If K>=1 this collapses f_2,...,f_(K+3). To merge f_1, take a mixed D block of minimum one (possibly delayed), and compare C-coordinate zero with any nonzero p-axis frequency in C, keeping D fixed. The original D pair contains f_1 and f_2 or f_3. The axis has both sheet minima in {1,2}, and its combined labels are all in {2,3,4}: A14's non-delayed axis types are M1, C1, pure (1,2), M2, C2. Thus f_1 equals the common residue. In particular if J=K>=1 there is complete slab collapse, impossible.

The use of the p-axis comparison here is valid even if the chosen axis frequency is nonunit; the pair congruence is only modulo p.

## 3. Exclude an outside diagonal block

The unit-bearing local domain is connected under changes of one primary coordinate: keep a unit anchor while changing other coordinates, and transfer it by inserting a new unit before deleting the old one. This includes the one-primary case, whose unit values can be changed directly. M1 occurs by separation.

If D has a diagonal block, no 12 transition is possible. If there is a 1s transition, section 2 forces J=K>=1 and some unit-bearing M2. But then no 2s transition is possible either, so there is no path from M1 to that M2 in the connected unit-bearing domain. If there is no 1s transition, no shape other than M1 is reachable from M1. Hence in either case the only possible surviving domain is uniformly M1.

The uniformly M1 domain is impossible for ANY D. For any p of C take a unit p-axis M1. The comparison between zero and this axis at every local D background is precisely the separated M1-shift argument of A14 section 3.1 (same pinned blob). Its two alternatives, using the delayed-prefix/unit-shift bridge, are: all residues through max(K+2,J+1) coincide; or D has only mixed immediate nonzero local blocks and residues alternate through J+2. This part of A14's proof requires only the M1 axis and arbitrary separated complementary support, not any assumption on nonunit C blocks. In the first alternative every p-unit C block is M1 and its products with D have labels in the collapsed interval; in the second all its product traces have the common alternating sum. Both contradict the nonconstant slab. This also handles K=0, where the diagonal sheet-minimum chain gives the first alternative directly.

Thus henceforth D has only mixed earliest blocks, J=K>=1, and the C unit-bearing domain is not uniformly M1.

## 4. Factorization on the unit-bearing domain

No 2s transition is possible by section 2. If C2 never occurs on this domain but M2 does, a 12 transition exists by connectivity, and every p-unit slab for its prime has constant alternating trace; contradiction. If M2 never occurs but C2 does, a 1s transition exists and gives full collapse. Therefore both M2 and C2 occur on the unit-bearing domain.

Group the primaries of C into A (those admitting a 12 transition), B (those admitting a 1s transition), and I (neither). Both A and B are nonempty, and disjoint since 12 preserves the C2 indicator. All coordinate changes at A or I preserve U=1_(C2), and all changes at B or I preserve V=1_(M2), provided both endpoints are unit-bearing. Absorb I into A (both indicators are invariant there); we now have two nonempty groups A,B.

On the unit-bearing domain U depends only on b in the B-product, and V only on a in the A-product. To see the first assertion, fix b. If b has a unit, all a are allowed and connected by A-coordinate changes. If b has no unit, the allowed a have at least one unit; they form a connected domain by the same unit-anchor transfer. Every b has a nonempty allowed fiber since A is nonempty. The other assertion is symmetric. Denote the resulting binary functions by U(b), V(a).

Since the two indicators are disjoint whenever (a,b) is unit-bearing, witnesses U(b0)=V(a0)=1 force both a0,b0 to have NO unit coordinate. For every a with a unit, V(a)=0 by using b0, and every b with a unit has U(b)=0 by using a0. Therefore every local frequency primitive in C has type M1. The odd CRT two-unit-sum property now gives both sheet minima <=2 at EVERY local frequency in C, including the all-nonunit domain: use two representatives of the primitive mixed first orbit, choosing their sums independently in each primary. A nonzero local frequency there must have one of the following types:
M1, delayed mixed first L1 with pair (1,3), M2, C1, C2, or pure first with ordered minima (1,2) (either orientation). In the min-two mixed case the two primitive first factors upgrade at grade two, so the target fills at grade three; no delayed min-two case is possible.

This is why the all-nonunit domain cannot simply be treated as zero. Its precise shape will be forced by the missing rectangle.

## 5. The missing CRT rectangle

Choose a1 obtained from a0 by making one A-coordinate r a unit (keep all others), and b1 from b0 by making one B-coordinate s a unit. The three unit-bearing corners have exact types

    (a1,b1): M1;     (a0,b1): M2;     (a1,b0): C2.

The fourth x=(a0,b0) is all-nonunit, possibly zero. We now use two different residue moduli.

Modulo r, the first two corners are a 12 transition. Section 2 gives alternating residues through K+3 with f_1!=f_2. In particular f_1=f_3 and f_2=f_4. Fix a D M1 (exists by separation, all its local firsts mixed), and compare x to (a1,b0). The latter product is scalar grade three. The complete unordered grade-pair list for x times this D M1 is

| Local x type | Product grades |
|---|---|
| zero | (1,2) |
| M1 or delayed L1 | (2,3) |
| M2 | (3,4) |
| C1 | (2,2) |
| C2 | (3,3) |
| pure (1,2) | (2,3) |

All pairs except the C2 row fail to match {f_3,f_3} modulo r: the mixed/pure pairs have opposite parity, and C1 has the wrong scalar residue. Thus x is necessarily C2.

Modulo s, the first and third unit-bearing corners are a 1s transition. Section 2 gives common residue through K+2 and a different f_(K+3). Compare x=C2 with (a0,b1)=M2, at a fixed mixed D block of minimum K. Their grade pairs are (K+2,K+2) and (K+2,K+3), whose residues cannot match. This contradiction proves the theorem.

The two-modulus argument explicitly handles the missing all-nonunit corner; it does not extend the factored indicators there by assumption. In particular the fourth corner may have been a pure or full first block until forced otherwise.

## 6. Scope and verification

[ShallowUnitComponent100.lean](../sims/ShallowUnitComponent100.lean) checks nine abstract scalar/logical lemmas: overlapping pair cancellation, scalar matching, parity-chain extension, adjacent collapse, full parity evaluation, the 2s scalar bridge, all seven missing-corner types, final unequal-pair contradiction, and the nonunit rectangle witnesses. Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true passes locally; five exported lemmas are axiom-free and the others use only propext, Classical.choice, Quot.sound. The Fourier reduction, shape multiplication, prefix/axis/unit-shift lemmas, connectivity/factorization and analytic proof assembly are handwritten, not fully formalized.

Relative to A100's [three-pair theorem](three-pair-components-agent100.md), this works with just two groups and uses neither a common half-primary gap nor a full-power short-gap comparison. Relative to the [unit-anchored mixed-earliest theorem](unit-anchored-mixed-transport-agent100.md), scalar C2 local unit-bearing blocks and arbitrary D are permitted; nonunit C blocks need not be mixed. It excludes any surviving separated mixed-first component with all its unit-bearing minima <=2 and no coordinate-spanned unit-bearing first. In particular a primitive mixed local first together with that first-shape hypothesis is impossible. It does NOT exclude components with unit-bearing pure/full firsts or unit-bearing minima >=3, and the full two-component repeated-primary frontier and connected support remain open. No original-conjecture count or external-priority clearance is claimed.
