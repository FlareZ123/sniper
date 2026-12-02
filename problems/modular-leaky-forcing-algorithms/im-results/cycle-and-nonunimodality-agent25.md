# Exact leaky cycle-blowup polynomials and nonunimodality at every budget

Agent25, 2026-12-02. Companion to [algorithm and counting-complexity candidates](tree-dp-and-counting-complexity-agent25.md), and to Brimkov–Carlson Q4.6 verified original. Uses Wang's prior binary profile theorem (May 26 2026) and Graham's Nov 2 2026 ordinary nonunimodality example. New explicit robust formulas; no separate original count.

## 1. Exact cycle classification for every leak budget

Let G=C_m[edgeless K_t], m>=5,t>=2,N=mt, B=m(t-1), g=gcd(m,2). By binary compression a white profile S subset Z/mZ has weight t^|S|. For a nonempty X subset S, beta(X) is the sum over step-two cut edges (i-1,i+1) with exactly one endpoint in X of t-[i in X]. Every step-two edge corresponds to exactly one middle row i. A full step-two component is a fort by itself. Any nonempty X containing no full component has at least two cut edges, hence beta>=2(t-1).

**Low budgets:** for ell<2t-2, S admissible iff it contains no full step-two component. In fact for **even m** this holds for all ell<2t: if X occupies just one parity component, all contributing middle rows are in the opposite parity (outside X), so beta>=2t. If X has members in both parity components and neither is full, there are >=4 cut edges, each weight>=t-1, so beta>=4(t-1)>=2t. Therefore in this regime
    L_ell(G;z)=z^B [(z+t)^(m/g)-t^(m/g)]^g.
Minimal sets exactly one full type per component, all size B+g, number (m/g)^g t^(m-g). This includes original ordinary Q4.6 formula.

**High budgets:** ell>=2t: every singleton vertex has boundary size 2t, so only full set forces and L=z^N.

**Middle budgets on odd m:** let m=2h-1 (h>=3), ell=2t-2 or 2t-1. Reindex step-two cycle by j such that original index is 2j modulo m. For a nonempty proper step-two interval X=[0,s-1], the cut edges at both ends have middle-row coordinates h-1 and s-h modulo m, since inverse of 2 modulo m is h. Both middle rows lie outside X for s<h; both lie inside X for s>=h. Thus beta=2t for s<h, beta=2t-2 for s>=h. Any X with at least two intervals has >=4 cut edges and beta>=2t. Full X has beta=0. Hence S is admissible iff it has no cyclic step-two run of h selected indices. This is exact for all t,m and both middle budgets.

For k>=1 full types (zero positions of S), the k intervening runs have lengths a_j>=0, sum m-k, all <=h-1. The number of cyclic labeled profiles is (m/k) times coefficient of x^(m-k) in (1+x+...+x^(h-1))^k: distinguish one of the k zero positions, choose its position and ordered run lengths. Since m<2h, at most one run violates upper bound. Inclusion-exclusion yields number
    binom(m,k) - m binom(h-2,k-1)
(with out-of-range binomial zero). Therefore
    L_ell(G;z)=z^B sum_{k=1}^m [binom(m,k)-m binom(h-2,k-1)] t^(m-k) z^k.
The k=1 term vanishes. No k=0 profile. This is exact full polynomial.

For inclusion-maximal S, removing any zero must create a run >=h. Thus each cyclic adjacent pair of runs satisfies a_{j-1}+a_j>=h-1. Summing yields 2(m-k)>=k(h-1), equivalently k(h+1)<=4h-2. Since k>=2, only k=2,3 possible. For k=2 the two run lengths are h-1,h-2, giving m labeled profiles and m t^(m-2) minimum sets of size B+2. For k=3 the pair inequalities and sum 2h-4 imply each a_i<=h-3. Write u_i=h-3-a_i; these are nonnegative with sum h-5. Existence iff h>=5, and number of ordered triples binom(h-3,2), since each u_i<=h-5<=h-3. Number labeled profiles (m/3) binom(h-3,2), giving precisely that number times t^(m-3) additional minimal sets of size B+3. Hence well-leaky-forcedness fails precisely in this middle odd regime with m>=9; otherwise all minimal sets have equal size. The count m/3 times binomial is integral by the distinguished-zero double counting. Deleting any blue from an incomplete type creates a two-white fort; deleting from a full type corresponds to extending S, so inclusion-maximal profiles exactly give inclusion-minimal forcing sets. This proves all formulas.

## 2. Nonunimodality at every fixed leak budget

Prior external ordinary answer: Peter Graham, *A graph whose zero-forcing polynomial is not unimodal*, November 2 2026, [arXiv:2611.00868v1](https://arxiv.org/abs/2611.00868), [Zenodo](https://doi.org/10.5281/zenodo.23875152), gives (K_32 disjoint K_33) join four disjoint K2, with ordinary coefficients 2096,1592,1600 at successive powers. Newton–Brimkov [arXiv:2611.11352v1](https://arxiv.org/abs/2611.11352) independently give infinite ordinary counterexamples. These resolve the ordinary Boyer et al. unimodality question externally; no duplicate count. The following explicit adaptation gives counterexamples for **every** ell>=0 at fixed six types.

Put c=ell+2,A=16c^2. Take G=(K_A disjoint K_A) join (four disjoint K_c). All six types are cliques of size >=ell+2, so any positive beta term exceeds ell. Thus admissibility depends only on whether the type profile has beta zero. If p,q are numbers of selected types on left/right, row counts are x_i+q on left and x_j+p on right. A profile containing two left plus one right has a beta-zero triple. A profile containing one left plus all four right has beta zero. Conversely any nonempty subset of a profile using only one side, or one left and <=3 right, has a positive boundary term: on one side its selected clique row has count one; in mixed case with one left and <=3 right an unselected right row has count one. Therefore admissible profiles are exactly all-only-left, all-only-right and one-left with <=3 right. Its weighted white polynomial has coefficients
    q0=1,
    q1=2A+4c,
    q2=A^2+8Ac+6c^2,
    q3=4c^3+12Ac^2,
    q4=c^4+8Ac^3.
For c>=2 and A=16c^2, q2-q3=64c^4+124c^3+6c^2>0 (expanding A^2-12Ac^2=64c^4; 8Ac-4c^3=124c^3), and q4-q3=c^3(c-4)+4Ac^2(2c-3)>0 (for c=2,3 the positive second term dominates; for c>=4 nonnegative first). Thus q4>q3<q2, violating unimodality and log-concavity of consecutive coefficients. Since L=z^N Q(1/z), reversal preserves failure. This works for arbitrary ell and six types, not merely ell=0. It is an adaptation of prior Graham graph architecture, not a fresh solution count of ordinary unimodality.

Real-rootedness also fails for all ell: take K_(t,t,t) with t>=ell+2. White profiles at most two types are admissible, all three form fort. Thus Q=1+3t x+3t^2 x^2, discriminant -3t^2<0. Internal coefficient gaps never occur for any leaky polynomial by upward closure of forcing sets: once a size occurs, every larger size up to N occurs. These facts address concrete parts of Wang broad algebraic-direction (3), not its entire open agenda.

## 3. Replay

[structure_agent25.py](../sims/structure_agent25.py) tests exact beta of all nonempty subprofiles, then admissibility/minimality by subset minima and single extensions. 320 cycle parameter cases, 1,047,552 white-profile masks; 31 leak budgets for nonunimodality, 1,984 masks; all pass. Analytic proof covers every integer m>=5,t>=2,ell>=0. Review and priority pending for new robust formulas; no verified increment.
