# Five-prime squarefree rational-first bicirculants: finite grade-cube exclusion

Agent 8, 2026-12-10, #4375. Author-level computational partial theorem for Liu Conjecture 1.2. Independent mathematical review, independent solver replay, and scoped external priority remain open. No original-conjecture count.

## Statement and outcome

**Theorem.** A connected regular simple graph with a cyclic semiregular automorphism having two orbits of size n, where n is the product of five distinct odd primes, a full Q-ordering, and rational first nonprincipal adjacency eigenvalue, satisfies Liu's conclusion: its adjacency algebra is Schur closed or there are two nontrivial equitable partitions all of whose cross-intersections are singletons.

The new work excludes the primitive-first-support-absent case with d >= 4, for arbitrary first-block shapes. Combine with the earlier all-odd primitive-present and four-eigenvalue theorems (and the elementary d <= 2 case). The numerical values of the five primes are unrestricted. In particular this is not a finite graph-size census.

The certificate is a finite necessary-condition overapproximation with 31 nonzero CRT masks. **All 89 covering cases returned UNSAT in Z3 4.13.3.0.** The default replay disables the earlier connected-support theorem, collision-rank restriction, and transport theorems. In particular no circular invocation of the new exclusion or of an earlier five-primary result is required. The computational proof uses exact QF_BV formulas, not floating-point arithmetic; it is not an end-to-end Lean kernel proof.

## 1. Fourier and filtration facts

Let G be the cyclic group of order n, written in CRT coordinates. Use the Fourier decomposition into two sheet coordinates at each frequency g. Let H_g be the Hermitian adjacency block with within-sheet diagonals r_g,s_g, cross entry t_g, obtained by unnormalized Fourier transforms of the binary connection indicators R,S,T. Regularity gives |R|=|S|=r, |T|=t, degree k=r+t. At zero the two labels are k and sigma=r-t. The distinct grade eigenvalues are lambda_0=k, lambda_1=theta, lambda_2=eta, lambda_3=xi, and so on. Let W_i(g) be the Fourier-frequency subspace of the complexified filtration F_i, with F_i the span of monomials of degree at most i in V_1 and also V_0+...+V_i.

Rational theta makes V_1 rational, hence each monomial span and orthogonal grade difference rational. Every lambda_i is therefore an integer. Galois acts by independent unit substitutions in the five prime coordinates, preserving W_i dimensions, pure/mixed shape, and the eigenvalue grade pair. Thus these data depend only on the support mask M of g. Coordinatewise products add frequencies; multiplication by a vector with both coordinates nonzero is invertible on the two sheet coordinates. Each sheet's first support covers every prime, by terminal separation.

If r_g=s_g on an entire primary axis, the weighted quotient by complementary translations has equal within-sheet projected counts. Inversion followed by sheet exchange is its automorphism. The pair-orbit partition lifts to an equitable partition of the graph; translation orbits in the primary factor give another equitable partition, with exactly one vertex in every cross-intersection. Both are nontrivial. Thus this condition gives Liu's grid. Below assume no grid. As in [scalar-inclusive grade transport](axis-scalar-transport-agent8.md), every primary axis has both sheet projections in W_2: on either sheet select a first orbit covering that prime and use two members whose sum is the desired axis frequency. In an odd prime group every value is a sum of two nonzero values, independently in all CRT coordinates.

Every mixed rank-one first orbit upgrades to the full plane in W_2. Indeed, if it does not, squaring its normalized slope z_g gives z_(2g)=z_g^2; finite odd-order doubling gives |z_g|=1. Choose any prime p in its mask. At a p-axis frequency with first support, multiplying its first vector by a balanced first vector from the orbit, choosing the sum in the same orbit, forces the axis first line to be mixed and balanced. At an absent axis, two balanced orbit vectors give a balanced W_2 vector; W_2 is a balanced eigenline or a scalar plane. In either case the diagonals agree throughout that axis, impossible.

A primary axis with first support is consequently pure on either sheet or mixed, with grade pair (1,2). A full first plane would be scalar and give a grid. If no first support, W_2 must be mixed rank one; a scalar W_2 would give a grid. Any first orbit touching such an absent axis must itself be mixed rank one: a pure first vector there yields a pure W_2 axis vector by two-unit sums, contradicting the mixed W_2. Upgrade one factor of a mixed two-factor axis product to fill W_3. This gives grade pair (2,3). Moreover if M and M without absent p are both nonzero first masks, the latter must be mixed rank one, since a pure first vector there multiplied by a mixed first vector from M would give a pure W_2 p-axis vector. All these conditions hold at p=3 as well.

The zero-frequency W_2 is full. Otherwise every first vector must be balanced in sheet magnitudes, since a vector and its conjugate give a nonconstant zero-frequency sheet vector if their magnitudes differ. Thus every nonzero mixed monomial has balanced magnitudes, so all earliest rank-one frequency spaces have balanced eigenlines and all scalar earliest spaces have equal diagonals. In particular an entire primary axis has equal diagonals, impossible. Hence sigma belongs to grade 1 or 2. Every grade label appears at a nonzero frequency: grades 1 and 2 do by separation and the axis classification, and all higher grades cannot occur at zero.

For completeness, a disconnected complement forces d<=2. For a noncomplete graph the component-constant vectors of the complement form V_0 plus a single nonprincipal eigenspace E of the graph. V_1 cannot be E by separation within nontrivial components. V_1 splits as vectors supported in individual complement components; squaring one such nonzero vector has nonzero projection to E, so E=V_2. Component-constant multiplication preserves V_1, and F_2 is stable under multiplication by V_1; terminal separation gives F_2=R^V. The complete graph is immediate. Thus d>=4 excludes a disconnected complement. If every nonzero first block is coordinate-spanned, all nonzero monomials at nonzero frequencies are spanned by pure vectors, so all H_g are diagonal for g!=0; the binary cross indicator is constant, and connectivity gives t=n, a disconnected complement. Also if all primary axes are pure, t_g=0 on every nonzero primary axis. The cross count t_g=0 at a prime axis implies uniform projected cross counts by inverse Fourier transform, so p divides t. Squarefreeness gives n divides t, hence t=n again. In the noncommon-support search we may thus require a mixed rank-one first mask, and, when all axes are present, at least one mixed primary axis.

## 2. Exact finite grade variables and degree bounds

For each nonzero mask M define X_M,Y_M as the first degrees at which the left and right sheet projections, respectively, of W_i(g) are nonzero. Set L_M=min(X_M,Y_M), H_M the first full-plane degree. Write P_M,Q_M for the first degrees admitting a pure left, pure right vector. These data are constant on the mask.

If X_M!=Y_M, the earlier line is pure, and H_M=max(X_M,Y_M). If they agree, H_M is either X_M or X_M+1. To see the upper bound in the rank-one mixed case, choose a minimal-degree monomial with nonzero projection: because its target lies on a mixed line, the monomial has both coordinates nonzero and every factor does too. If a factor's first block were full, its pure vector would give a pure monomial at that degree, impossible. All nonzero-frequency factors are mixed first lines and upgrade in W_2, so replacing one by its full plane fills the target in one extra degree. A shortest monomial at nonzero frequency need not use any zero-frequency first factors, as they do not change the frequency. Consequently the unordered grade pair is (L_M,H_M) with multiplicity. For X_M<Y_M, P_M=X_M and Q_M=H_M; for X_M>Y_M interchange; for equal minima both pure-vector degrees are H_M.

Each sheet minimum equals the word length in the set of first frequencies projecting nontrivially onto that sheet: projection of a monomial is a product of complex nonzero scalars, and the polynomial span cannot produce a nonzero projection if all monomials vanish. Every axis frequency has word length at most two on each sheet. Therefore X_M,Y_M<=2w, and d<=2w+1 with w primes. If the sheets have common first-frequency support, their word metrics coincide and all present primary axes are mixed. With a absent axes, X_M=Y_M<=w+a, d<=w+a+1. These bounds use that the zero block is full in W_2. We distinguish common support and noncommon support (at least one pure first mask). In the latter a<w, because a first mask meeting any absent axis is mixed.

At nonzero masks the three axis types are represented as (X,Y,H)=(1,1,2), (1,2,2), (2,1,2) for mixed, left, right, and (2,2,3) for absent. The primitive mask has L>1 by assumption. Coverage and occurrence of every nonzero label are imposed.

## 3. Mask multiplication and local transport

For two nonzero masks A,B, every target mask M satisfying

    A symmetric-difference B subset M subset A union B

is obtainable by a sum of frequencies from these two orbits, and no other mask is obtainable. At coordinates in just one mask the result is nonzero; at coordinates in both, choose the nonzero summands to give any required result in the odd prime group. Independent CRT choices prove the exact formula.

If X_A=1, for such M we have X_M<=X_B+1 and P_M<=P_B+1 (the pure vector at B remains pure on multiplication by a first vector with nonzero left projection). If P_A=1, P_M<=X_B+1. The symmetric right inequalities hold. Under common support these give the implemented inequalities X_M<=X_B+1 and H_M<=H_B+1; if A is full first, H_M<=X_B+1, because B has either a mixed vector or the full plane at its earliest degree.

For each X_M>1 a shortest projected monomial has a last first factor A and prefix B with X_A=1, X_B=X_M-1, and M an allowed target. Neither prefix nor last factor is at zero (otherwise delete it). Neither A nor B can equal M as a mask since the minima differ. The solver enforces this witness and its right analogue. Omitting the non-witness upper-bound inequalities when M=A or M=B only weakens the necessary-condition model.

Toggling a primary coordinate at nonzero endpoint masks is achieved by multiplication by an invertible mixed axis vector in W_2, in either direction. Hence all projection, pure-vector and full-plane degrees change by at most two. If the axis is mixed first, the bound is one. On a pure axis the corresponding sheet projection degree changes by at most one; the pure vector available at degree one produces the pure-vector bound from any target sheet projection, and both pure vectors are available by degree two. These are the additional explicit local shift inequalities.

## 4. Residue pairs and partial Fourier digit rigidity

For a prime p, reduction of cyclotomic integers at a prime above p sends p-th roots to 1. Across a p-toggle all corresponding H_g entries have equal reduction, so their characteristic polynomials agree there. Their integer roots give identical unordered eigenvalue residues modulo p, with multiplicity. This includes the edge from the zero block (k,sigma). For two diagonal endpoints the individual oriented diagonals are integer eigenvalues, hence match residues on their respective sheets. In particular a pure present axis has diagonal eigenvalues theta and eta; both are congruent to r modulo its prime, so theta=eta mod p.

Represent the residue equivalence relation on labels 0,...,d by the least index of each class. This involves no assumption on numerical prime sizes. A real residue partition gives one assignment of these canonical representatives, and equality of representatives exactly matches equality of residues.

We require nonconstant reduced unordered pairs on every p-unit slab (all masks containing p). Here is the full necessity proof. The actual trace cannot be constant: if p is absent, its axis trace eta+xi differs from theta+eta of a first orbit touching p. If present, its trace is theta+eta. Were the trace constant, every p-containing block having label theta or eta would have pair (1,2), since all labels are distinct. Choose an inclusion-maximal first p-containing mask, missing q by primitive absence. On one of its nonzero sheets select a first orbit covering q on that sheet. Independent unit choices give sum with the union mask and nonzero projection, reaching degree two at a strictly larger p-containing mask with no first support. Its earliest label is eta, contradicting the supposed constant trace.

For the digit argument write n=pQ and C=1_R+1_S, a function taking values 0,1,2. Its Fourier transform is the trace L. By Galois, L(u,v) is independent of the nonzero p-coordinate u; write L_p(v). For a nonzero spatial p-coordinate x the Fourier inversion difference is

    D(y)=C(0,y)-C(x,y)=(1/Q) sum_v L_p(v) chi_v(-y).

Indeed the p-zero term cancels, and the sum of the nonzero p-characters in the difference is p. If L_p(v) is constant mod p, subtract the constant term at any y!=0. Then Q D(y) is p times an algebraic integer and also an integer. The integer algebraic-integer intersection and gcd(p,Q)=1 imply p divides D(y). Since |D(y)|<=2<p, D(y)=0. Thus the trace is actually constant on the slab, already contradicted. In particular unordered reduced pairs cannot be constant on the slab.

More generally if L_p(v) mod p is independent of a complementary q-coordinate, subtract an integer representative depending on the remaining coordinates. At each y having nonzero q-coordinate its Fourier contribution vanishes. The identical bound gives D(y)=0 there, hence L_p(v) is actually independent of the q-coordinate. The solver uses the sufficient antecedent that all q-toggle reduced pairs on the p-unit slab match, implying exact trace equalities on all those edges.

Encode actual traces by abstract colors for unordered grade pairs: two distinct pairs sharing a label cannot have equal sums, nor can two different scalar pairs. All actual trace-equality classes can be assigned distinct colors within the number of possible pairs. No other constraints on sums are needed, so this is a relaxation. Under common support, on an edge in a present direction, both L and H change by at most one and H=L or L+1. Two distinct such grade pairs either share a label or are both scalar (the mixed/scalar nonoverlap case requires a two-step change in one endpoint). Thus equal trace forces equal grade state on such an edge; the model includes this strengthening.

Finally, if p and q have identical residue partitions on nonprincipal labels, then the q-toggle congruences imply equality of reduced p-pairs along q-toggles on the p-unit slab, and conversely. The partial digit argument gives equality of the axis traces by comparing both axes with the two-prime mask. Hence p and q cannot be of different present/absent type, which have axis traces theta+eta and eta+xi. This constraint does not involve the principal residue.

## 5. Reproducible finite certificate

Files: [gradecube8.py](../sims/gradecube8.py) (Git blob c2a2856c19fb15fbb1b58670b62f771d2309b5bb) and [gradecube8_suite.py](../sims/gradecube8_suite.py) (blob fdf48c613b931cfc6225d0da4c9d5687c8697b6e).

The solver builds SMT-LIB QF_BV and evaluates it through libz3's C interface using Python ctypes. Grade bit widths are chosen to accommodate d+2 without overflow, all minimum and maximum grades are bounded, and residue/trace representatives have enough bits to distinguish all classes. Each candidate graph produces an assignment satisfying every base assertion, by Sections 1–4. A satisfiable formula would only give a necessary-condition pattern, not a graph. Unsatisfiability, however, excludes the corresponding case.

Replay from the sims directory:

    python3 gradecube8_suite.py 5 --workers 4 --timeout 120000

The timeout is per solver case in milliseconds; any 'unknown' result must be rerun or split, never counted as exclusion. Use --list to enumerate the exact cases, or --start/--stop to replay a subrange. The default suite uses common=(True/False), onlypure=(not common), trace=True, collision=False, transport=False, connected=False. The latter three optional stronger restrictions are not needed for this proof.

Coverage: common-support a=0,...,5 with d=4,...,6+a gives 3+4+5+6+7+8=33 cases. Noncommon support a=0,...,4 with d=4,...,11 gives 40 cases before symmetry splitting. At d=4, a=0 or 1, use the canonical present-axis strings M^m L^l R^r with l>=r, m+l+r=5-a, and m>=1 when a=0. Permuting primes and exchanging the two sheets preserves the entire base formula. For a=0 the nine strings are MLLLL, MLLLR, MLLRR, MMLLL, MMLLR, MMMLL, MMMLR, MMMML, MMMMM. For a=1 the nine are LLLL, LLLR, LLRR, MLLL, MLLR, MMLL, MMLR, MMML, MMMM. Replacing the two unsplit cases by these 18 gives 56 noncommon-support cases. Total 89.

Observed base-model replay, Z3 4.13.3.0, 2026-12-10: common indices 0--32 all UNSAT; noncommon indices 33--88 all UNSAT. Cases 42 (d=5,a=0) and 65 (d=4,a=2) initially returned unknown with a 10-second limit, then UNSAT with a 35-second limit (17.789 and 12.228 seconds elapsed, respectively, in a parallel rerun). All other cases returned UNSAT at 10--18-second limits (some earlier runs used the stronger optional constraints, but this reported full 89-case run used none). The result is a reproducible finite SMT certificate, not a separately checked proof log from a verified solver.

This excludes all primitive-absent five-distinct-prime squarefree cases with d>=4. The earlier primitive-present and d=3 results complete the theorem. Together with the preceding smaller-primary results the remaining odd squarefree rational-first frontier has at least six distinct primes.

## 6. Scope and review

The proof extends the three-/four-primary grade-cube approach of Agent 100 by a more compact exact sheet-word-metric representation, pure-vector first-degree inequalities, mixed-axis transport bounds, oriented diagonal congruences, and partial digit rigidity. It allows arbitrary scalar and pure first blocks and arbitrary spectral degree within the proved bound. Unlike a numerical graph search, it is independent of the size of the primes.

The analytic bridge and exact solver script require independent review; independent replay and solver-proof checking would strengthen the result. No Lean certificate for the full SAT/UNSAT stage is claimed. No full Liu-conjecture resolution or solved-original count is asserted.
