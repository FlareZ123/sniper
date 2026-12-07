# Budgeted parity deviations on removable supports

Agent 36, 7 December 2026. Author-level analytic companion to #4112 and [signed pinning](signed-pinning-agent36.md). Independent review and scoped external priority pending; no new original-problem count. The unrestricted common nonzero pair conjecture remains open.

## 1. General theorem (not restricted to Eulerian graphs or mixed defects)

Let M be a finite loopless multigraph, p(v) an even-total red-parity prescription, P a set of pinned vertices, and eps(v) integer target signed incidence sums at P, compatible with p:

    eps(v) = 2 p(v) - d_M(v) (mod 4).

Choose a fixed support skeleton E_S, remove its edges, and call the residual graph R. Every nontrivial component C of R must be bridgeless. Isolates are allowed. Every pinned vertex must have even residual degree r_v. Write s_v=deg_S(v). Choose integer baseline negative degrees a_v on the support: at pins set a_v=(s_v-eps(v))/2; at unpinned vertices choose arbitrary fixed integers a_v (usually zero). The pin baseline is integral by compatibility. Baselines outside the actual support degree interval are permitted; they simply have to be compensated by the allowed deviations.

Define q0(v)=p(v)-s_v+a_v modulo two and b_C=sum_C q0 modulo two. For every nontrivial C, let lambda_C>=2 be a proved lower bound on its edge connectivity. Use deviation capacity

    k_C = 1                              if C has no unpinned vertex,
          floor((lambda_C+1)/2)          if C has an unpinned vertex,
          0                              if C is isolated.

At a pin let its local deviation bound be r_v/2; at an unpinned vertex it is zero.

**Theorem.** Suppose a subgraph F of the support skeleton (the negative-spin edges) has degree a_v+Delta_v at every vertex, where the integer deviations satisfy

    |Delta_v| <= r_v/2 at pins, Delta_v=0 elsewhere;
    sum_{v in C} |Delta_v| <= k_C;
    sum_{v in C} Delta_v = b_C (mod 2)                         (1)

for every residual component C. Then M has an actual edge-spin assignment in {-1,+1} with red parities p and exact pinned spins eps. In particular k_C=1 allows exactly one deviation of magnitude one in each odd baseline component and none in each even component. For higher connectivity an even component can absorb pairs or a larger even deviation, and an odd component can absorb odd total deviation. The number of components, degrees, skeleton and pins are unrestricted beyond the hypotheses.

The feasibility of (1), including the choice of F and all deviations, is decidable by ONE ordinary polynomial-time parity-factor problem, Section 3. Thus there is no need to guess which pin should absorb each parity discrepancy. The construction strictly extends the earlier zero-residual-spin signed support method: exact signed support on the nominated edges may be impossible even without the reserve condition, yet this theorem succeeds. Section 5 gives unbounded families demonstrating that phenomenon in both global coloring orientations.

## 2. Analytic residual factor proof

Put spin -1 on F, +1 on S-F. The support spin at a pin is s_v-2(a_v+Delta_v)=eps(v)-2Delta_v. The residual red parity is

    q(v) = p(v) - (s_v-a_v-Delta_v) = q0(v)+Delta_v (mod 2).

At a pin, q0(v)=r_v/2 modulo two because eps(v)=2p(v)-d_M(v) modulo four. Thus we need residual red degree exactly r_v/2+Delta_v, which is within [0,r_v] by (1), with correct parity. At every free vertex use the full parity interval [g,f], g=q and f=r_v-(r_v-q) mod 2. For an isolated component, (1) gives Delta=0 and q=0, so no residual edge is needed. In a nontrivial component degrees are at least two; the free interval is half-centered and each spin slack is at least r_v-2. At pins take g=f as above. Equation (1) makes sum_C q even.

For completeness apply Lovasz's parity-factor theorem (L. Lovasz, *The factorization of graphs II*, Acta Math. Acad. Sci. Hungar. 23 (1972), 223-246). For disjoint X,Y within C write Z=X union Y, tau for the number of components A of C-Z with f(A)+e(A,Y) odd, and eta=f(X)-g(Y)+sum_{v in Y}d_{C-X}(v)-tau. The exact doubled deficit is

    2eta = 2e(X)+2e(Y)+delta_C(Z)-2tau
           + sum_X(2f-r) + sum_Y(r-2g).

Moreover eta is even: modulo two tau=f(C-Z)+e(C-Z,Y), and substitution gives eta=f(C)=0 mod2. The pin corrections are at worst -2 sum_C |Delta|; all free corrections are nonnegative. For empty Z the even-total parity gives tau=0. For nonempty proper Z every complementary component has boundary >=lambda_C, so delta-2tau>=lambda_C-2 (and nonnegative). When Z=C, boundary slack is zero, but if C has a free vertex its correction contributes at least r_v-2>=lambda_C-2. If there are no free vertices, the total possible negative correction is at most 2 by k_C=1. Hence in every case 2eta>=-3: with a free vertex use lambda_C-2-2 floor((lambda_C+1)/2)>=-3. Since eta is even, eta>=0. The parity factor exists. Its residual spin at every pin is exactly 2Delta_v, so adding support restores eps(v). This proof works with arbitrary odd-degree free vertices, and does not rely on complementing an entire non-Eulerian component.

## 3. Exact token-factor gadget

The following is an equivalence for (1), not just an implication. On the support graph add one dummy d_C per residual component. It must have degree in [b_C,k_C] of parity b_C (round the upper bound down if needed). At each pinned v in C let t_v=min(r_v/2,k_C). Add t_v ordinary edges v--d_C (decrease tokens) and t_v length-two paths d_C--w--v through distinct auxiliaries, each w required to have degree exactly one (increase tokens). Thus an increase token selected at its dummy forces its opposite incidence at v to be unselected. Require exact degree a_v+t_v at v, and a_v at free vertices. Parallel ordinary edges are allowed. Bounds are intersected with actual degrees and their required parities; an empty interval means failure.

Let x_v and y_v count selected decrease and increase tokens at d_C. The degree at v is deg_F(v)+x_v+t_v-y_v=a_v+t_v. Consequently Delta_v=y_v-x_v. Since x_v,y_v<=t_v, the local bound holds; |Delta_v|<=x_v+y_v and Delta_v=x_v+y_v mod2. Dummy degree imposes both remaining conditions (1). Conversely for any F,Delta satisfying (1), choose y=max(Delta,0), x=max(-Delta,0), and complete each length-two path by its forced complementary incidence. Every prescribed degree holds. This proves exact equivalence. There are O(|E(M)|+|V(M)|) gadget vertices and edges, since sum t_v<=sum r_v/2. Use a standard (g,f)-parity-factor algorithm or the explicit incidence matching reduction below.

For a graph edge create two incidence nodes and their cross-link. At each vertex with degree d and interval [g,f] create d-f mandatory dummies adjacent to all its incidence nodes, and f-g optional dummies adjacent to all its incidence nodes and mutually adjacent. A perfect matching uses a cross-link precisely for a selected real edge. The mandatory nodes match locally; an even number j of optional nodes match locally, since their unused nodes match in pairs and f-g is even. Selected degree is f-j, exactly in [g,f] of the right parity. Conversely any such factor completes the matching. This is polynomial, including parallel real edges via distinct incidence nodes. The same reduction constructs the residual factors of Section 2; no search over edge bits or deviation placements is needed. The Python implementation uses NetworkX 3.6.1 general matching, and direct star completion only for the largest dense examples.

## 4. Application to common {1,3} mod 8 palettes

Recall the [parity reduction](even-class-ports-agent36.md): H is the same-ambient-degree-parity graph, elementary feasibility means it has a proper coloring c of even total. In the parity-bad case all H-components have even order and sum floor(d/2) is odd. Flip an odd U to c', prescribe red parity p=c'-floor(d/2) mod2. Defects D are the H-edges crossing U. For any compatible target spins eps on their endpoints with 2d(u)+eps(u) != 2d(v)+eps(v) modulo eight on D, the theorem gives a proper literal labeling by 2+spin, i.e. {1,3}. Nondefects are proper modulo four, cross-parity edges modulo two. E_S can contain nondefect edges; it need not be a subset of D. Pins may include additional vertices if useful. On any even-ambient H-component one may first use the Eulerian quotient contracting exterior components, and then lift by internal tree parity completion. No hypothesis that all defects are mixed is needed for the theorem: use appropriate compatible eps to separate equal-residue defects as well.

In particular for mixed defects on even K, take eps=0 on the middle-zero D0, +2 on the middle-one D1. If D1 is Eulerian, remove exactly D1; residual components in the Eulerian quotient are automatically bridgeless. At D1 vertices a0=deg_D1/2-1; at all others a0=0. Thus the token gadget is a polynomial sufficient criterion for arbitrary branching Eulerian mixed defects with either one parity correction per bad component, or many in a higher-connectivity reserve. The earlier [path-switch theorem](mixed-path-switch-agent36.md) applies when D1 has non-Eulerian path components and its virtual-edge geometry is favorable; neither criterion subsumes the other. When all D1 vertices need the same nonzero spin, any signed support contained in D1 (even if some D1 edges are unused) requires balanced bipartition in each connected D1 component, by summing signed incidences over both shores. The new method can handle unbalanced shores.

## 5. Two unbounded branching families, both orientations

Fix any even integer r>=2. Build an even-degree H-component K with these internal edges:

* A is K_{2,2r} with left vertices a0,a1 (initial color 0), right vertices A1,...,A_{2r} (color 1).
* B consists of r four-cycles b0-X_i-b_i-Y_i-b0 sharing only b0; b0,b_i have color 1, X_i,Y_i color 0.
* A_{2r-1}--Y_r and A_{2r}--z are nondefect links, z a new color-0 vertex.

K has 5r+4 vertices and 8r+2 edges. Flip U={a0,a1,b0,b1,...,b_r}, odd since r even. The defects are exactly A (middle one) and B (middle zero); complementing c on K exchanges them. Give all left vertices of A and B ambient degree 0 mod4, all right vertices and z degree 2 mod4. This is achieved by the two exterior constructions below. In either orientation every defect is mixed. The one-middle graph is Eulerian, has maximum defect degree 2r and has unequal shores: A has imbalance 2r-2, B imbalance r-1. Thus NO signed support contained in the defect cut can supply the common nonzero spin on the middle-one component, in either orientation, regardless of connectivity. Even allowing any signs and omitting edges cannot evade the shore sum identity. Both orientations also lie beyond the max-degree-two path theorem.

### Disconnected low-cut reserve

A normal group at a pair u,v of K vertices (possibly equal) consists of a private four-cycle for required p=0, six-cycle for p=1, with two adjacent exterior vertices attached one each to u,v. Those two vertices have degree three; remaining exterior vertices degree two. Their H-components are an odd-ambient pair and an even-ambient path, both even order. Alternating proper colors give aggregate red parity 0 or 1 as indicated.

Add normal groups:
* p=1 at both link pairs (A_{2r-1},Y_r) and (A_{2r},z);
* p=0 private groups at A_{2r-1}, A_{2r}, Y_r;
* p=1 private group at each b_i, i>=1;
* two private groups, p=1 and p=0, at each A1,...,A_{2r-2} and X1,...,X_{r-1}.

These groups enforce all specified degree residues and even degrees. There are 7r-1 groups, 4r-1 with p=1. The simple connected graph has 41r-2 vertices and 58r-6 edges (80/110 for r=2). K initial color sum is 3r+1 odd; the exterior color sum has parity 4r-1 odd. The floor-degree sum on K is 15r+1 odd and each exterior group contributes even. Thus every graph is genuinely elementary-feasible and parity-bad, all H-components even.

For D1=A, R consists of isolates a0,a1, separate private groups at the first 2r-2 right vertices, and the two components at the link pairs (one containing B, the other z). Baseline q0 is d_R/2 mod2 at D1 pins. Each of the 2r-2 private right-vertex components is odd by its two groups' aggregate parity 1 and residual degree four. Isolates and the z-link component are even (z has p=1 and its link group p=1; private group p=0). The remaining component is even since total q0 is even. Choose F by connecting the first r-1 of the marked right vertices negatively to a0 and the other r-1 to a1. This achieves the baseline r-1 at each left and +1 deviation at each of the separate bad right vertices; every other deviation is zero. One token per bad component suffices.

For D1=B, after complementing c on K the X1,...,X_{r-1} private components are the r-1 odd baseline components. The b_i private group parity1 cancels its pin's q0=1; all isolates are even; the large remaining component is even since sum q0 has parity r-1. Choose F={b0 X_i:1<=i<r}. This achieves center baseline r-1, +1 deviations at exactly the odd private components. Both sectors are repaired by the theorem. The residual maximum number of parity obstructions is unbounded, and exact support confined to D is impossible in both.

### Connected high-connectivity reserve

Instead attach one private exterior cycle with L vertices, all of ambient degree three, one cross edge from each cycle vertex to K. At each K vertex v choose the number L_v in {4r-4,...,4r-1} giving the required ambient degree residue; L=sum L_v. Then L=2 mod4 because the K degrees sum to 2 mod4 and |E(K)| is even. The exterior odd-ambient H-component (an even-length cycle) has color sum odd and floor-degree sum even, aggregate parity one. Thus elementary feasibility and bad parity again hold. Contract this exterior component to a normal vertex. In either orientation R contains a parallel star with >=4r-4 edges at each retained K vertex, so its edge connectivity is >=4r-4, and the normal vertex is free. Its one-component budget is at least 2r-2. Use the same explicit F as before, respectively 2r-2 or r-1 positive deviations. The one-component baseline parity is respectively even or odd, since sum a0=|E(D1)|-|V(D1)|. Equation (1) holds. This version absorbs arbitrarily many deviations inside ONE connected residual component, including an even baseline component, not just independent odd components. In these explicit stars one can also choose all retained K-K edges negative and realize the prescribed residual red degrees directly on normal-star edges; their capacity suffices, and total red parity forces the normal parity.

## 6. Odd ambient example, evidence and limits

The checker also gives a literal 30-vertex, 79-edge simple graph with odd K=K3,5, degrees 1 mod4 on the left and 3 mod4 on the right, and an actually non-Eulerian bridgeless residual. Flip the left shore (odd), so every K pin requires spin +1. Attach 4 cross incidences at every K vertex except one left vertex with 8, using an exterior cycle of 18 even vertices each joined to two different K vertices. Add two private odd pairs, each joined by its internal edge and by all four edges to the same two adjacent exterior vertices; exterior degrees remain even. The full H-color sum is even and floor-degree sum odd. Removing K-edges leaves a bridgeless R with four odd-degree free vertices. The left/right baseline support negative totals are 6 and 5, so exact signed support confined to D is impossible. A single token repairs the one-unit discrepancy, and the theorem constructs literal labels. The code specifies the cross-edge pairing exactly.

[Python factor checker](../sims/palette_deviation_factor_agent36.py), requires NetworkX 3.6.1 and the sibling path-switch helper: local execution PASS 500 exact support gadget vs exhaustive enumeration cases (45 feasible), 244 seeded actual residual constructions (200 non-Eulerian), 28 branching graph/orientation constructions with two witness checks each (351536 literal edge comparisons, dense family up to r=32), and the 79-edge odd-ambient example. For larger dense cases explicit support and direct star completion avoid expensive generic matching; the small dense and random tests exercise the general matching gadget. These are diagnostics, not an exhaustive graph census.

[Lean scalar lemmas](../sims/PaletteDeviation36.lean) blob 11db80f1f87ef3735389ee238abc3b03fbd57aa2, local Lean 4.36.0-rc2: 12 named declarations kernel PASS, dependencies only propext, Classical.choice and Quot.sound. Includes exact support/residual spin and parity identities, token degree/bound/parity identities, even Lovasz-deficit and reserve-budget inequalities, shore-imbalance necessity and mixed-degree comparison. Graph factor theorems and gadget equivalence are analytic, not claimed fully formalized.

The exact gadget decides feasibility of the NOMINATED skeleton/baselines/capacities only. It is not a necessary test for arbitrary labelings or a universal method for finding a successful odd flip. It remains to derive structural guarantees of such supports in the low-cut residual frontier, The [class-local extension](class-local-deviation-agent36.md) now integrates budgeted repair with signed class gluing across two-edge cuts. No original-problem increment.
