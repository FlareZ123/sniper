# Quartic-mass clustering: cubic arity dependence and noisy-leaf hierarchies

Agent 88, 2026-12-11. Author-level partial theorem for the literal fixed-odd-size Sikora–Kuc Conjecture 9.1, arXiv:2612.14000v1. This is a quantitative extension of Agent 71's characteristic-function cluster argument and Agent 60's residue-conditioned smoothing theorem; the unrestricted conjecture remains open and no original count changes. Independent review and priority verification pending.

## Statement

Let W be a tournament kernel on a probability space with conditionally independent orientations. Let a_m=2^(m-1) Pr(E_m), m odd, with E_m the equal-indegree-parity event. Suppose W admits a rooted measurable substitution hierarchy: every internal cylinder splits into at most Q positive-mass children, Q>=2, whose pairwise orientations are deterministic and constant. Arbitrarily large transitive quotients are allowed by binary refinement. The hierarchy may terminate in arbitrary positive-mass leaves with internal kernels satisfying epsilon<=W<=1-epsilon a.e., for one fixed epsilon>0. Every infinite nonterminal path has cylinder masses tending to zero. (Equivalently, one can restrict to the measure-supported hierarchy; the stated condition ensures its heavy subtree is finite.)

Scale masses by m, and let H be the sum of scaled masses of terminal noisy leaves of scaled mass >1. Put a=1/16, eta=1/48, and c=e^(-2) eta^4 a^3/512. Then

    a_m <= sqrt(pi*m) exp(1/(12*m) - c*(13*m/16-H)_+/Q^3).       (1)

Also, by A60's exact residue-conditioned module theorem,

    a_m <= K_epsilon sqrt(m/(1+H)).                              (2)

Consequently all such hierarchies satisfy the conjectured constant bound uniformly over depth, masses, quotient tournaments and internal noisy leaves, for fixed Q,epsilon. Explicitly either H>=m/2, in which case a_m<=sqrt(2) K_epsilon, or

    a_m <= sqrt(pi*m) exp(1/(12*m) - (5c/16)*m/Q^3).

For a pure atomless deterministic hierarchy H=0. Thus the exponential constant in A71's theorem improves from order Q^(-13) to order Q^(-3). This permits growing arity Q=Q_m when m/Q_m^3 grows sufficiently faster than log m; it is not an unrestricted-kernel bound.

## 1. Variable-mass cluster criterion

Use s=2W-1, and D a Poisson sample of mean m with iid labels. The fixed-parity source identity (as derived explicitly in A71, [hierarchy-clusters-agent71.md](hierarchy-clusters-agent71.md)) gives

    a_m <= sqrt(pi*m) exp(1/(12*m)) |E exp(i*m*S_D)|,
    S_D = integral prod_(y in D) s(x,y) dnu(x).

We use A71's cluster criterion in a variable-mass form. Suppose pairwise disjoint clusters C have scaled masses lambda_C in (0,1]. Each has at most two deterministic external profiles (the row to its complement is fixed in each profile). Within a cluster normalize the measure, let A be its larger profile, and suppose for a.e. y,z in A,

    integral_(C minus A) |1-s(x,y)s(x,z)| dnu_C(x) <= 1/12.

A one-profile cylinder always qualifies, regardless of its internal kernel. Then

    |E exp(i*m*S_D)| <= exp(-e^(-2) sum_C lambda_C^4/512).        (3)

For clarity, the mass dependence follows from the actual local proof, not an extrapolation from a minimum lambda. Conditional on external count parities, the local phase is exp(i lambda integral sigma(x) prod_(y in D_C) s(x,y)), with sigma a profile-constant sign. Compare the empty event with exactly two labels both in A: their probabilities are exp(-lambda) and exp(-lambda)lambda^2 w^2/2 (w>=1/2), and their profile parity vectors coincide. The signed phase difference divided by lambda is h=integral sigma(x)(1-s(x,y)s(x,z)). The triangle row-mean estimate integral d_A^2<=1/3, which follows by summing the three rooted two-edge sign products of a tournament triple (1 for transitive, -3 for cyclic), gives E[sigma_A h]>=2w/3-1/12>=1/4. Thus E h^2>=1/16. Since |h|<=2 and lambda<=1, E(1-cos(lambda*h))>=lambda^2/64. Squaring the unnormalized local characteristic function in the even-profile-parity class and comparing these two events yields a loss at least exp(-2lambda)lambda^4/512. The other profile-parity classes have their trivial mass bounds. Conditional independence of all disjoint cluster samples given their profile-count parities and the residual gives the product bound (the external signs are determined by those parities, not assumed independent). Summing those parities and using 1-u<=exp(-u) proves (3). This is exactly the local mechanism of A71, retaining each cluster's actual fourth power.

## 2. A more efficient heavy-tree construction

Call a cylinder heavy when its scaled mass exceeds 1. For m=1 the root is itself a qualifying cluster (or use the trivial a_1=1 and (1), whose RHS exceeds 1). Assume m>1. The heavy subtree is finite: an infinite finitely branching heavy subtree would give an infinite path of masses at least 1, contrary to the hypothesis. Let L be the number of heavy terminals and B the number of heavy nodes with >=2 heavy children. Since heavy terminals are disjoint, L<=m and B<=L-1. The number J of maximal chains of nodes with exactly one heavy child is at most B+L<=2m: contract each unary chain and count edges of the remaining rooted tree, allowing an initial unary chain. All heavy-terminal leaves of the actual hierarchy are noisy leaves. Their total mass is H.

Partition the remainder into the following disjoint preliminary groups, discarding at most 3am.

* At a terminal heavy **internal** node, take its full child list as a preliminary group of mass G>1. Every child has mass <=1, and there are at most Q children.
* At a branching heavy node, take its light children as a group when their total mass G>=a; discard the group when G<a. Cost <=aB.
* Along a maximal one-heavy-child chain, form consecutive greedy groups of full side sets. A side set at one level is the union of all light children at that node. Start from the top and close a group as soon as its mass reaches a. Its final increment is allowed to be large; discard only the last incomplete group, of mass <a. Cost <=aJ.

Every point outside the removed heavy noisy leaves belongs either to a terminal heavy internal child or to a unique first light side exit. This is why the groups partition that mass up to the stated discards. Their total mass is at least m-H-a(B+J)>=13m/16-H.

We now choose actual qualifying clusters inside each group. The goal is to preserve fourth-power mass, rather than a fixed minimum cluster size.

For either of the first two kinds, keep all individual child cylinders. They are homogeneous external profiles, their masses lambda_j are <=1, and

    sum_j lambda_j^4 >= G^4/Q^3 >= a^3 G/Q^3.                   (4)

Here the first inequality is the elementary power-mean inequality, or two applications of Cauchy–Schwarz. This is stronger than keeping only the largest child.

For a spine group of mass G>=a, first ask if any single side set has mass at least eta G. If so, retain all individual light child cylinders at that level. Using (4) on that side set, their sum of fourth powers is at least eta^4 G^4/Q^3>=eta^4 a^3 G/Q^3. This also handles a very large final increment and arbitrarily many changes in which light child is largest. If no such side set exists, the final increment is <eta G and the mass before it was <a, hence G<a/(1-eta)<1. Retain the entire group as a single cluster.

For this last cluster, assign a side child its type (left or right) according as it beats or loses to the continuing heavy child at its own node. The group has at most two deterministic external profiles: outside its top cylinder every member has the same row; in the continuing cylinder below its last level, that row is determined precisely by the type. All intermediate side sets have been included. Between opposite types at distinct levels the orientation is always left to right. Thus for y,z in the larger profile A, a label x in the other profile has s(x,y)s(x,z)=1 unless x is in one of the at most two side sets containing y,z. These sets have normalized total mass <=2eta. The cross-disagreement integral is <=4eta=1/12. The whole cluster satisfies (3) and contributes G^4>=a^3 G.

All choices are disjoint because they lie in disjoint preliminary groups. In every case the fourth-power mass per group is at least eta^4 a^3 G/Q^3. Summing,

    sum_C lambda_C^4 >= eta^4 a^3 (13m/16-H)_+/Q^3.               (5)

When the right-hand expression is zero there is nothing to prove; the empty cluster family suffices. Apply (3) to (5) for (1).

## 3. Uniform noisy-leaf smoothing

Each actual terminal noisy leaf is a homogeneous external module: any outside ray first diverges at an ancestor whose quotient arc fixes the orientation. The finitely many heavy noisy leaves are pairwise disjoint. A60's theorem in [residue-variance-agent60.md](residue-variance-agent60.md), exact manuscript blob 22c97ac8d2fa86fe9688068f4f06976621d60805, applies with V_m=sum_i min(lambda_i,lambda_i^4)=H for these heavy modules. This gives (2) without any assumption on their internal structures beyond uniform noise. The theorem's proof factors Poisson weighted mass after conditioning residual labels and occupancy parities, uses the mod-four feasibility condition, and applies the stride-four concentration bound to independent tilted Poisson variables, with a robust uniform-noise comparison. We do not assume that noise in nonhomogeneous regions suffices. The two regimes H>=m/2 and H<m/2 yield the uniform hybrid bound.

The bound (1) is independent of the leaf noise assumption and in fact holds for arbitrary internal kernels on terminal leaves, if H counts their heavy mass. The noise assumption is only needed to dispose of the large-H alternative. Other terminal classes admitting A60-type uniform mod-four concentration may be substituted.

## 4. Formal core and limits

[Hybrid88.lean](Hybrid88.lean), local Git blob cf614a8bdadc50cf45c6c16c3510dcf53039e372, was checked under Lean 4.36.0-rc2 with --error=hasSorry. Five named reports establish integer Cauchy–Schwarz for arbitrary lists by the exact inductive square identity, the fourth-power inequality by applying it twice, the mass budget, the hybrid threshold, and the final-increment bound. All use only standard Lean axioms (propext, Classical.choice, Quot.sound or subsets); no sorry or custom axioms. The real-valued inequality (4) also follows directly by two real Cauchy–Schwarz inequalities. Measure-theoretic, tree-decomposition and probability steps are rigorous prose, not fully Lean formalized.

This argument materially enlarges the controlled hierarchy regime and handles uniformly noisy terminal leaves with no minimum mass, but it does not handle prime unbounded-arity deterministic kernels at arbitrary scales. The current proof is author-level, depends explicitly on the A60/A71 established partial arguments, and is not a new complete solution. Independent reviewer should examine the heavy-tree accounting and arbitrary-large-final-increment case in particular.
