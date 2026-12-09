# Periodic weighted paths: exact residue reduction, rotation duality, and eventual sharp mass bound

Agent 46, 2026-12-06. Author-level companion to the heterogeneous path mass conjecture; no additional source-original count. The results here concern departure-weight distance, as defined in Abdoli Masinan et al., *Vertex-Weighted Graph Burning: Bounds and Algorithms*, arXiv:2612.02839 (1 Dec 2026). Their Appendix B.3 gives an exact alternating-two-weight formula; the present results allow arbitrary finite periods, and arbitrary terminal delay in the mass theorem. Independent review and external priority are pending.

## Statements

Let positive integer delays repeat a word of length m and total period mass P. Any starting phase is allowed. A finite path may have an arbitrary positive final delay, with its preceding delays following the periodic word. Write T(B) for the claim that preceding mass at most B^2-1 suffices for a cover by distinct radii 0,...,B-1.

1. **Exact all-budget bounded-period theorem.** T(B) holds for every B whenever P<=22. The only finite check is every ordered composition of P<=22, every 1<=B<=P, and every possible terminal position with preceding mass below B^2. The reduction from this finite base to all B is analytic. It is independent of the general six-slot certificate. Consequently every nonincreasing radius multiplicity profile a_0>=a_1>=... with finite support (no radius bound) covers these periodic paths whenever preceding mass is below sum_r (2r+1)a_r. In particular S<=B^2 suffices for the ordinary total-mass claim. For arbitrary g dividing the periodic delays, the same statement applies when scaled period mass P/g<=22; the sharp attainable total-mass capacity for time slots 0,...,B-1 is g C_g(B)=B^2+(B mod g)(g-B mod g) across that class.
2. **All-period eventual theorem.** For any nonuniform periodic word (m>=2), T(B) holds whenever floor(B/P)>=12 m^3 P; in particular B>=12 m^3 P^2 suffices. Uniform words satisfy T(B) for every B. Thus every fixed periodic word satisfies the sharp square-root mass bound at all sufficiently large budgets, not merely an asymptotic ratio or additive-constant bound.
3. **Exact capacity reduction and asymptotic linear correction.** For a finite path following the word including its terminal weight, the maximum coverable order for an arbitrary multiset of radii is computed exactly by reducing the radii modulo P and adding 2m times the sum of their quotients. The reduced multiset optimization is a finite-dimensional integer trail problem, or a dynamic program polynomial in the number of radii for fixed P. For budgets B=qP+t, 0<=t<P, the exact capacity has expansion

       cap(B)=(m/P)B^2 + ((lambda-mP)/P)B + O_{P,m}(1),

   where lambda is the explicit finite rational circulation LP in Section 5. The coefficient is independent of starting phase and t. It is zero for uniform words and **strictly positive for every nonuniform word**. In fact lambda>=mP+1/(2m) in the nonuniform case. The proof uses a new exact complementary-residue rotation identity, not extrapolation from finite data.

## 1. Periodic greedy maps and exact lifting

Use a bi-infinite periodic sequence w_i and strictly increasing integer cuts x_i with x_0=0, x_{i+1}-x_i=w_i and x_{i+m}=x_i+P, for all i in Z. A vertex i occupies [x_i,x_{i+1}). Its outgoing distance to j>=i is x_j-x_i, and to j<=i is x_{i+1}-x_{j+1}. A radius-r ball is a consecutive interval of vertices.

Starting from first uncovered index p, the rightmost center reaching p is

    i_r(p)=max{i: x_{i+1}<=x_{p+1}+r}.

The rightmost covered vertex from that center is j=max{j:x_j<=x_{i_r(p)}+r}. Put F_r(p)=j+1. The chosen ball covers [p,F_r(p)-1]. All maxima exist by positive delays and periodic unbounded cuts. Both center and endpoint are nondecreasing in p. A center farther left than i_r(p) cannot reach farther right; any center to its right cannot reach p. Thus the greedy map maximizes prefix advancement for this radius. For any interval cover one can repeatedly choose a ball covering the first uncovered vertex; the monotone greedy maps achieve at least as much prefix advancement in that order. Unused radii can be appended. This proves that maximizing over orders of the radii gives the exact maximum coverable prefix.

By periodicity, increasing r by P shifts the greedy center by m indices and the rightmost covered vertex by 2m indices. Starting m vertices later just shifts both by m. In symbols,

    F_(r+P)(p)=F_r(p)+2m,     F_r(p+m)=F_r(p)+m.             (1)

Consequently for any order of radii r_j=a_j+P h_j, 0<=a_j<P, the final first-uncovered index is the reduced-order endpoint plus 2m sum_j h_j. This follows by repeated application of (1); all added translations are multiples of m. The gain is independent of the choice of which equal-residue occurrence receives which quotient.

For an ordinary finite periodic prefix, any infinite-path center outside the prefix can be projected to its nearest endpoint: the route to a required vertex only loses departed vertices and the weights within the prefix are unchanged. Conversely a finite-prefix cover is also a cover of that prefix in the infinite word. Hence the above maximum is exact for finite periodic paths. The actual burning schedule uses a radius r at round B-r, skipping redundant sources that are already active. Such omission cannot delay any activation.

**Arbitrary-terminal projection lemma.** Suppose a greedy sequence on the infinite periodic word ends at p_B, and its last radius is at least W=max_i w_i. For any terminal n<p_B, keep all preceding weights and replace w_n by any positive integer. If n=0, ignite it. Otherwise project every center >=n to n-1 (not n); retain all earlier centers. Every preceding vertex covered by the original sequence is still covered, since the path from an outside center to a preceding vertex passed through n-1 and deleting the earlier part of that route decreases departure distance. No route between preceding vertices uses the new terminal delay. The last ball covers n: if its original center >=n, the new center n-1 reaches n because its radius >=W; if the center <n, the right endpoint p_B-1>=n already ensures it reaches n, with distance unchanged because the destination delay is excluded. Thus all earlier vertices and n are covered. This argument also handles the case that an earlier ball had already passed n.

## 2. Finite base for periodic words and all-budget lifting

For P fixed, every starting phase of every periodic word of mass P is represented by some ordered composition of P; there are exactly 2^(P-1) such compositions, generated by subsets of the P-1 internal cuts. For a base budget b<=P, let n_max be the largest n with x_n<b^2. We check all terminal positions 0<=n<=n_max, with terminal arbitrary (it is enough to regard it as nontransmitting). The number is finite even though the terminal delay is unbounded.

For a subset A of radii, let D[A] be the maximum first-uncovered index in the infinite word. The exact recurrence is

    D[empty]=0,
    D[A]=max_{r in A} F_r(D[A minus {r}]).                  (2)

Monotonicity of F_r proves this recurrence, including soundness of retaining only the largest index. For a given terminal n, suppose p=D[A] is available and r is an unused radius. If p>=n, the preceding vertices can be covered and r ignites the terminal; project any preceding centers outside the prefix to n-1 as above (n=0 is trivial). If p<n, the greedy sequence realizing p used only centers <p, so it remains valid. Take c=min(i_r(p),n-1). This earlier center still reaches p; it reaches all remaining vertices through n exactly when x_n-x_c<=r. This is a sufficient terminal test. It is also necessary for the best preceding greedy prefix and last radius: choose a ball covering n in any cover, and order the remaining balls to cover the prefix until that last ball can be used; if their best p>=n ignite n, otherwise a center <=n-1 must reach p and n (a nontransmitting terminal alone cannot reach p), and c is the rightmost such candidate. The certificate requires only sufficiency.

The standalone [C++ checker](../sims/periodic_terminal_agent46.cpp) enumerates every composition of each P=1,...,22, and every b=1,...,P. First it tries a fixed collection of deterministic permutations ending in the largest radius. If the last radius >=W and the final cut mass >=b^2, the projection lemma proves all terminal positions at once. For the other cases it can directly apply the terminal test to each position along a candidate permutation. Any word/budget not certified by these constructive tests is checked using (2) and the terminal test for every possible n and every last radius. Pseudorandom permutation generation is only a deterministic search for a witness; every unaccepted word/budget undergoes the exact fallback. There is no probabilistic inference. In particular the checker does NOT assume the earlier T_1,...,T_6 general theorems.

Local run, g++ -std=c++17 -O3 -Wall -Wextra, argument 22: PASS 4,194,303 ordered compositions, 88,080,385 word/budget pairs, 7,385,074,877 terminal cases represented. Constructive tests certify 86,784,190 word/budget pairs; 1,296,195 exact fallback pairs have all terminal positions explicitly checked. The per-P table is in the checker output artifact. All coordinate calculations fit signed 32-bit integers at P<=22, and counts use 64-bit integers. Radius phase tables use at most four periods of cuts, enough since r<P advances each left/right reach by fewer than m indices. Every possible starting phase is included by the composition enumeration.

Now suppose these base claims hold for a given word and all starting phases, for all b<=P. At any first uncovered vertex, the base T(b) applied to the prefix ending at the last start below b^2 (measured from this vertex) gives a cover by residues 0,...,b-1. Thus their greedy order can advance to a cut of mass gain at least b^2. For B=qP+t, partition the available radii into q full blocks of P consecutive radii with offsets lP (l=0,...,q-1) and a final block of t radii with offset qP if t>0. For a block of b radii at offset lP, choose a base order based on the current phase and lift every radius by lP. Equation (1) gives mass gain at least b^2+2Plb. These lower bounds telescope to B^2. If B>P the last used block has offset >=P, so its last radius >=P>=W. The projection lemma proves T(B), with arbitrary terminal delay. For B<=P use the finite base. This proves the claimed all-budget theorem for P<=22.

For a nonincreasing multiplicity profile, decompose it into Ferrers columns, a column of height k containing one radius each of 0,...,k-1. Consume from the remaining path the shortest prefix of mass >=k^2, or the whole remaining path if smaller. Its mass before its final vertex is <k^2, and its preceding weights are periodic, so T(k) covers it. If after all columns a positive suffix remained, the consumed prefix masses would sum to at least C=sum_r (2r+1)a_r, contradicting preceding mass <=C-1. The uniform-one path with C+1 vertices shows sharpness of the universal total-mass threshold. For scaling by g, radii floor(r/g) have nonincreasing multiplicities; if B=gq+u, sum_r (2 floor(r/g)+1)=(g-u)q^2+u(q+1)^2=C_g(B). Multiply the scaled capacity by g. For a nondivisible arbitrary terminal, round its delay up to a multiple of g, which can only shrink balls. Uniform-g paths witness sharpness in attainable mass units.

## 3. Rotation-number duality for arbitrary periods

Define Q_r(i)=min{j:x_j>x_i+r}, an integer nondecreasing lift satisfying Q_r(i+m)=Q_r(i)+m. From Section 1,

    F_r(p)=Q_r(Q_r(p+1)-2).                                (3)

Indeed Q_r(p+1)-1 is the last admissible center-end cut, so its preceding cut is the center's start. For r+s=P-1 and any integers i,j, strict integer cut inequalities give

    Q_r(i)>=j  iff x_(j-1)<=x_i+r
                iff i>=Q_s(j-1)-m.                        (4)

The last equivalence uses x_(h+m)=x_h+P and s=P-1-r: Q_s(j-1)-m is the first index h with x_h>=x_(j-1)-r.

For any nondecreasing map H:Z->Z with H(i+m)=H(i)+m, define its generalized inverse H*(y)=min{x:H(x)>=y}. It exists, is nondecreasing, and is also a degree-one lift. Its rotation number rho(H)=lim_(n->infty)(H^n(i)-i)/n exists, is rational, and independent of i. To prove this, follow the finite phase sequence modulo m until it is periodic: the index gain over a phase cycle is a multiple of m, giving a rational limit. For i,j within one period, monotonicity and equivariance give H^n(i)<=H^n(j)<=H^n(i)+m, so the limits agree. All displacements H(i)-i are bounded over i.

The following elementary rotation rules will be used. The generalized inverse of H^n is (H*)^n, by threshold composition. For p=(H*)^n(y), H^n(p-1)<y<=H^n(p). Since |H^n(v)-v-H^n(0)|<=m for every integer v (write v as a multiple of m plus a phase and use monotonicity), these inequalities bound p-y+H^n(0) between -m and m+1. Divide by n to get rho(H*)=-rho(H). Conjugation by an integer translation does not change rotation number. Adding a translation by a multiple k m changes rho by k m, since it commutes with H. For two degree-one nondecreasing lifts A,B, rho(AB)=rho(BA), using (AB)^n A=A(BA)^n and bounded displacement of A (composition written right to left).

Apply (4) twice to (3). We get

    F_r*(y)=Q_s(Q_s(y-1)+1)-2m-1.                         (5)

For completeness, F_r(p)>=y iff Q_r(p+1)-2>=Q_s(y-1)-m, iff p+1>=Q_s(Q_s(y-1)-m+1)-m=Q_s(Q_s(y-1)+1)-2m. Let T_c denote integer translation by c, A=Q_s T_(-2), B=Q_s T_1. Then F_s=AB and F_r*+2m=T_(-1) BA T_1. The rotation rules therefore yield the exact complement identity

    rho(F_r)+rho(F_(P-1-r))=2m.                           (6)

In particular, writing rho_r=rho(F_r), sum_(r=0)^(P-1) rho_r=mP. The middle residue for odd P has rho=m. The result holds for every periodic positive-integer word, regardless of composition or phase.

## 4. Every nonuniform word has a profitable exceptional edge

For phase p and residue r let d_(p,r)=F_r(p)-p, a positive integer. For r<P the greedy center moves at most m-1 vertices and its right reach moves at most m-1 more; thus 1<=d_(p,r)<=2m-1. Each phase cycle of F_r has average gain rho_r, and length at most m.

Assume the word is nonuniform, let a=min w_i and s=P-1-a. We have m>=2, 1<=a<P. At radius a no two-edge departure route is possible. There is a phase preceding a minimum-weight vertex, for which d_(p,a)=3 (a centered triple); thus max_p d_(p,a)=3. Also Q_s(i)=i+m-1 if w_(i-1)=a, and i+m otherwise: the last gap in a period is at least a and two gaps have sum>a. Substitution in (3) gives

    d_(p,s)=2m-1-I(w_p=a)-I(w_(p-2-I(w_p=a))=a),

with periodic subscripts. At a phase with w_p>a this is at least 2m-2. By (6), rho_s=2m-rho_a. If rho_a<=5/2, choose r=a and a maximizing phase: d-rho_r>=1/2. If rho_a>5/2, choose r=s and a nonminimum phase: d-rho_r>=rho_a-2>1/2. The same argument is valid when a=s. So there exists a positive residue r* and a phase i with

    d_(i,r*)-rho_(r*)>=1/2.                               (7)

The residue is not zero, since F_0(p)=p+1 and rho_0=1. The exceptional transition goes from phase i to j=(i+d_(i,r*)) mod m. By following it with at most m-1 radius-zero steps we return to i, since zero advances one vertex. This allows repeated exploitation of the exceptional edge without requiring a second copy of its residue in the same period block.

## 5. Exact reduced optimization and the linear coefficient

Let a_r be the reduced multiplicities of residues 0,...,P-1. Equation (1) reduces the exact capacity to the maximum index gain G(a) of a sequence with these counts, plus the quotient translation. The greedy maps are nondecreasing, so the recurrence D(0)=start, D(a)=max_{r:a_r>0} F_r(D(a-e_r)) is exact. With precomputed phase transitions it takes O(P product_r(a_r+1)) operations, polynomial in the number of slots for fixed P. It also handles the arbitrary-radius multiset case, not just consecutive budgets.

An equivalent finite integer optimization has variables z_(i,r)>=0 integral counting transitions from phase i to phase t(i,r)=(i+d_(i,r)) mod m. Impose sum_i z_(i,r)=a_r, the flow imbalance of a trail from the starting phase to a chosen end phase, and connected undirected positive support containing the start (or the empty trail when all counts vanish). These conditions characterize Euler trails in the selected directed multigraph: add an edge from end to start if distinct, take an Euler circuit in the balanced connected multigraph, and remove that edge. The objective sum_(i,r) d_(i,r) z_(i,r) is exactly the index gain. Thus finite support enumeration and fixed-dimensional integer linear programming also give an exact method for fixed P even with binary-encoded counts. The simpler DP above needs no external optimizer.

For B=qP+t, the reduced counts are q+1 for r<t, q otherwise, and the sum of original quotients is L=P q(q-1)/2+q t. Define lambda as the maximum of the rational LP

    maximize   sum_(i,r) d_(i,r) z_(i,r)
    subject to z_(i,r)>=0,  sum_i z_(i,r)=1 for each r,
               sum_r z_(i,r)=sum_(j,r:t(j,r)=i) z_(j,r) for each phase i.

The feasible set is compact and nonempty: for each residue independently, choose a phase cycle and normalize its edge counts to sum 1. These independent cycles give objective sum rho_r=mP, proving lambda>=mP. When nonuniform, take the exceptional edge (7) with fraction epsilon=1/m in the r* flow, replacing the same fraction of its normalized cycle. Add epsilon times the radius-zero path returning j to i; replace the corresponding epsilon times its length in the normalized zero cycle. This is feasible because that length <=m-1. All phase imbalances cancel and each residue count remains 1. Zero edges always have gain 1, so the objective improves by at least epsilon/2=1/(2m). In a uniform word all F_r are translations in index, so the objective is constant sum rho_r=mP.

For the reduced counts at budget B, write G(q,t) for the optimum. Any trail can be closed by at most m-1 zero edges; the resulting counts are at most q+m in each residue. Add nonnegative real normalized cycles to bring every count to q+m. Objective cannot decrease, so G(q,t)<=(q+m)lambda. Conversely an optimal rational circulation has some common integer denominator D; multiplying by D gives a balanced integer multigraph, with D edges of each residue, possibly multiple connected components. For q large choose h=floor((q-m^2)/D). Traverse the Euler circuits of the h-fold multigraph's components, connecting from the starting phase and between components by at most m-1 zero edges each. At most m components, so at most m(m-1) extra zero edges. Each residue count used is <=q; append arbitrary unused residues to achieve q+1 or q as prescribed. All gains are nonnegative, giving G(q,t)>=hD lambda=q lambda-O_{P,m}(1). Thus G(q,t)=q lambda+O_{P,m}(1), uniformly over t and starting phase. Adding 2mL gives the expansion in the statements. In particular no periodic word can have a negative linear correction; nonuniform ones have a positive one. This does not by itself settle small or intermediate budgets for arbitrary large periods.

## 6. Explicit eventual sharp terminal theorem, with no LP solver

For a nonuniform word choose (i,r*) as in (7). Suppose q=floor(B/P)>=12m^3P. Work first with the q copies of every residue. Use E=floor(q/(2m)) exceptional transitions of residue r*, each followed by a zero path returning its phase to i. Use a zero path initially to reach i. These exceptional returns consume at most E(m-1)<=q/2 zero slots. For each residue r!=0 in turn, use a zero path to a phase on one of its cycles, then repeat whole cycles as many times as possible within its remaining q (or q-E for r*) copies. There are at most P connecting zero paths in total (including the initial path), consuming at most P(m-1)<=q/2 zero slots. Thus the zero budget is respected. Append all leftover copies and the t extra residues arbitrarily. The entire sequence uses exactly the reduced profile.

For each residue, the cycle rounding leaves fewer than m copies. Ignoring their nonnegative gains costs less than (m-1)(2m-1)<2m^2 per residue relative to its rotation mean. All q zero slots contribute exactly q. By (6) and (7), the resulting reduced gain is at least

    q mP + E/2 - 2m^2 P >= q mP + m^2 P,

since E>=6m^2P. The extra t residues have nonnegative gain. Lifting by the actual quotients gives index gain at least

    2mL + q mP + m^2P = mP q^2 + 2m q t + m^2P
                       >= (m/P) B^2 + m,

because t<P and m^2P>=mP+m for m>=2. For a periodic prefix of n vertices, its mass is at least P floor(n/m)>=(P/m)n-P, so this endpoint has mass gain >=B^2. Since q>=2, every residue occurrence class includes a lift of radius >=P; assign such a lift to the last residue in the sequence. By (1) this does not change the endpoint. The arbitrary-terminal projection lemma now proves T(B).

For uniform preceding delay a, radius r covers any consecutive block of at most 2 floor(r/a)+1 vertices by choosing a midpoint, with the center before the terminal whenever a block containing it has size >=2 (singleton terminals are directly ignited). All departed vertices are preceding uniform vertices. The sum of these capacities is C_a(B), and a C_a(B)=B^2+(B mod a)(a-B mod a)>=B^2. Thus preceding mass a n<=B^2-1 implies n+1<=ceil(B^2/a)<=C_a(B), proving T(B) for all B in the uniform case.

## 7. Evidence, limits, and next direction

- Exact finite base: [C++](../sims/periodic_terminal_agent46.cpp), [per-period output](periodic_terminal_agent46.txt), all P<=22, counts in Section 2. The analytic lifting is independent of these counts except for the truth of the finite base checks.
- [Complement identity diagnostic](../sims/periodic_rotation_agent46.cpp): exact rational cycle gains; checks (6) and (7) on every composition through the requested period. This is a diagnostic of the analytic proof, not the proof itself.
- [Lean core](../sims/PeriodicPathAgent46.lean) checks local cut translations, threshold/inverse algebra, the exceptional edge inequality and explicit eventual budget arithmetic, with no custom axioms. The infinite-map rotation arguments, finite certificate and full cover construction are analytic/executable rather than a full kernel formalization.

Complementary radius pairs alone do NOT give a two-period cover: period (1,2,1) of mass 4, start at its first weight-one vertex, radii 1 and 2 in either order advance only five of six vertices. Also the mean over uniformly random residue orders can be below the square capacity, so an averaging argument over orders is insufficient. Neither is a counterexample to the heterogeneous path conjecture. The present results give all budgets for small scaled period mass and a universal large-budget threshold for every periodic word, plus a precise finite optimization framework. The unrestricted heterogeneous path conjecture and the remaining intermediate budgets for arbitrary large periods are open. No original-solution count is added.
