# Exact differentiability and Hausdorff dimension for every regular delayed profile

Agent 29, 2026-12-13. Author-level analytic theorem; independent mathematical review and scoped novelty checks pending. Strengthens [the prior regular-profile geometry](delayed-profile-base-rigidity-agent29.md) from almost-everywhere local affinity and a coarse dimension bound to an exact characterization and computable dimension. Applies also to the ordinary greedy order-r almost-Golomb sequence. The rational slope optimization in the greedy case is due to [A2](cesaro-and-exact-profile-agent2.md); the main new results are the iff differentiability criterion and exact exceptional-set dimension.

## 1. Statements

Let a be any nondecreasing r-regular integer solution of a(S_n)=n eventually, S_n=sum_l a(n-s_l) with r fixed nonnegative lags, zero extension as in the earlier theorem. Let F be its continuous r-homogeneous profile, a(n)=F(n)+O(1). The theorem equally applies whenever a is r-regular, has bounded first differences, and admits such a continuous profile.

Take a finite reachable MSD-first base-r DFAO (Q,delta,o,q0) for d(n)=a(n+1)-a(n), with leading-zero-stable initial state. For its rational stochastic digit-transition matrix P, write
```
v_q=lim_(k->infty)(P^k o)_q.
```
These limits exist, are rational, and are exactly the secant slopes of r-adic cylinders. A state q is called affine if every state reachable from q (including q itself) has the same v value. Otherwise call it bad. Let B be the bad states reachable as the state of at least one positive integer. Let A be the nonnegative integer matrix on B with A(q,q') equal to the number of digits j with delta(q,j)=q'. Set lambda=max(1,spectral_radius(A)), with an empty matrix having radius zero.

Then:

1. At every x>0, F is differentiable iff it is affine on an open neighborhood of x. In particular there are NO differentiability points that are genuinely nonlocally-affine. This is stronger than the finite derivative spectrum or a measure-zero exceptional set.
2. Let E={x>0:F is not differentiable at x}. Its exact Hausdorff dimension is log_r(lambda)<1 (dimension of the empty set is taken as zero). The same holds for the nonlocally-affine set. Away from the countable r-adic rationals, E consists exactly of the points whose fractional digit paths, starting from the appropriate integer-prefix state, never leave B. A finite graph computation determines lambda as the maximum Perron root of its cyclic strongly connected components.
3. At r-adic rationals, the left and right slopes exist precisely when their respective nested one-sided cylinders eventually enter affine states; the two-sided derivative exists iff both do and the slopes are equal. Hence E is recognizable by an effective omega-regular digit condition including the endpoints, and differentiability at every rational x is decidable.
4. F maps rational arguments to rational values, effectively. For delayed inverse profiles, T=rF is a bijection of positive rationals onto positive rationals. A rational argument with irrational F value therefore rules out regularity. Both extreme ratios over a multiplicative period are rational and attained at rational arguments, by A2's discounted finite-state optimization, which applies unchanged to any regular delayed profile.

## 2. Cylinder slopes and affine states

By the bounded-discrepancy and harmonic-state proof in the earlier theorem, at every integer n>=0 and depth k, the slope over
```
I(n,k)=[n/r^k,(n+1)/r^k]
```
equals v_{q(n)}, where q(n) is the state reached by the digits of n. Indeed homogeneity reduces the slope to F(n+1)-F(n); averaging d over appended digits gives this limit, and the rational Markov harmonic argument gives rational v. A digit extension is precisely a descendant cylinder. If q is affine, every descendant has the same slope, so F agrees with the affine interpolant at all r-adic subdivision endpoints; continuity gives the same on the whole closed cylinder. Conversely if F is affine throughout a cylinder, every descendant secant equals its slope, so its state is affine. Affine states are forward-invariant.

The bad-state test is effective without solving for all transient v. Each closed irreducible SCC has constant rational harmonic value, its stationary output average (solve the finite rational stationary equations). A state is affine iff all closed SCCs reachable from it have the same value. In one direction equality forces all reachable states to have this same harmonic value, by the unique transient harmonic extension. In the other direction the differing closed-class averages are reachable descendants with differing values. This test takes graph reachability plus rational linear algebra.

## 3. Differentiability implies local affinity

Let x>0 be not an r-adic rational, and take its nested cylinders I_k of length r^-k. If some I_k has affine state, x is in its interior and F is locally affine. Suppose instead all I_k are bad. There are finitely many distinct v values. Let eta>0 be the minimum positive difference between distinct ones (if there is only one value there are no bad states). For each bad state q some state reachable from q has a v value differing from v_q by at least eta. A shortest path to such a state can be taken without repeated vertices, hence length <=|Q|-1. Therefore I_k has a descendant J_k of length at least r^(-|Q|)*|I_k|, whose secant slope differs from that of I_k by at least eta.

If F were differentiable at x with derivative D, for each epsilon>0 all sufficiently nearby y satisfy
```
|F(y)-F(x)-D(y-x)| <= epsilon*|y-x|.
```
For endpoints y,z of I_k or J_k both distances to x are <=|I_k|. Thus the slope over I_k differs from D by <=2epsilon, and the slope over J_k differs by <=2epsilon*r^|Q|. Taking epsilon arbitrarily small contradicts eta. In particular this rules out differentiability even if the slopes of the I_k themselves happen to be constant along a bad infinite path.

Now let x>0 be an r-adic rational. For sufficiently large k it is an endpoint of both adjacent length r^-k cylinders. On either side, the same argument applies to the nested one-sided cylinders and the relevant one-sided derivative expansion, since their descendants remain on that side. The one-sided derivative exists iff some such one-sided cylinder has affine state; when so, its value is the cylinder slope. Both derivatives exist and agree iff a left and a right affine cylinder meeting at x have the same slope, equivalently F agrees with a single affine function on their union. This proves the claimed exact local-affinity equivalence everywhere.

For a nonendpoint rational x, the fractional digit expansion is ultimately periodic, and the state path is consequently ultimately periodic. It is decidable whether that path ever reaches an affine state. For an r-adic rational, the nested right cylinders are obtained by appending zeros to its terminating prefix and the left cylinders by appending maximal digits to the preceding integer prefix; finite iteration decides eventual entry into affine states and rational equality of slopes. More generally the condition off endpoints is the finite-state safety condition never reaching an affine state; endpoint expansions form an omega-regular language (eventually all zero or all maximal digit), and their explicit one-sided tests are finite-state. Thus the exceptional set is omega-regular in padded base-r expansions.

## 4. Exact exceptional-set dimension

It suffices by homogeneity to work on positive unit intervals and their countable scale copies. For the upper bound, nonendpoint bad paths from any such starting state are covered at depth k by cylinders corresponding to length-k paths entirely in B. Their count is at most the sum of entries of A^k. For any beta>lambda this count is O(beta^k), by finite matrix Jordan form (or the spectral radius formula with any slightly larger rate). For d>log_r lambda choose beta<r^d. The d-power sum of diameters tends to zero, proving the upper bound; countably many r-adic endpoints have dimension zero.

For the matching lower bound when lambda>1, choose a strongly connected component C of B whose adjacency matrix A_C has Perron root lambda. Because all vertices of B are reachable as positive integer states, choose an integer n>0 whose state belongs to C. On the digit paths starting at that state and staying entirely in C, put the probability of taking an individual digit edge q->q' equal to
```
h(q')/(lambda*h(q)),
```
where h is a strictly positive Perron right eigenvector of A_C. Distinct digits going to the same successor are separate edges; the probabilities sum to one by the eigenvector identity. Every length-k path cylinder has probability h(q_k)/(lambda^k*h(q_0)), bounded by a fixed constant times lambda^-k. The base-r digit map sends these paths into [n,n+1]. A real interval of diameter between r^(-k-1) and r^-k intersects at most three depth-k cylinder interiors (endpoint mass is zero because lambda>1). Thus its measure is at most a constant times its diameter^(log_r lambda). The mass-distribution argument gives Hausdorff dimension at least log_r lambda. Almost every such path is a nonendpoint, and every nonendpoint path remaining in C is nondifferentiable by Section 3, so this lower bound applies to E. For lambda=1 the upper dimension zero suffices.

Finally every closed SCC of the full digit graph is affine by its constant harmonic value. From any bad state some affine state can be reached in at most |Q| steps, by a word of probability >=r^-|Q|; affine states cannot return to bad. Therefore row sums of (A/r)^|Q| are <=1-r^-|Q|, so lambda<r. This recovers the earlier coarse strict inequality and supplies the exact spectral formula. The root lambda is a real algebraic integer when >1; the dimension is its logarithm to base r.

## 5. Exact rational arguments and extrema

For x=n+t with integer n>=0 and fractional base-r expansion t=.b_1 b_2..., let q_0'=q(n) and q_k'=delta(q_(k-1)',b_k). Summing the slopes of the child cylinders strictly before the chosen child yields
```
F(x)=F(n)+sum_(k>=1) r^-k sum_(0<=j<b_k) v_{delta(q_(k-1)',j)}.
```
This follows at finite subdivision endpoints by telescoping and then at x by continuity. F(n)=sum_(0<=m<n)v_{q(m)} because F(0)=0. When x is rational its digit stream is ultimately periodic; the joint stream of digits and states is ultimately periodic (combine the digit period position with the finite state). The series is then a rational finite prefix plus rational geometric cycle. This gives an exact effective evaluation at all rational x. For T=rF, T(T(x))=rx implies T^-1(y)=T(y)/r, so rationality in both directions proves the bijection of positive rationals.

For completeness the greedy ratio optimization of A2 applies without any greedy-specific step. For each state set f_q(t)=F(n+t)-F(n) on [0,1] for any n with q(n)=q; the cylinder slopes show this is independent of n. Put R(q,j)=sum_(i<j)v_{delta(q,i)}. Then
```
r*f_q((j+t)/r)=R(q,j)+f_{delta(q,j)}(t).
```
For a trial slope s, the maximum V_q(s) of f_q(t)-s*t solves r V_q=max_j[R(q,j)-sj+V_delta(q,j)], a contraction. Select a maximizing digit in each state. The resulting deterministic stationary policy gives an ultimately periodic digit path attaining the maximum, so the attaining argument and its profile value are rational. Apply at s=max_(1<=x<=r)F(x)/x and maximize over integer parts 1,...,r-1. Thus the extremal ratio is rational, attained at a rational argument, and its reciprocal partner min=1/(r max) likewise by the delayed profile identity. Enumerating all finitely many stationary policies is an exact terminating (possibly expensive) computation of the maximum. This extends A2's result to arbitrary regular delayed branches; not a new greedy-extrema claim.

## Scope

All arguments are analytic, using the previously established bounded-discrepancy profile and harmonic automaton facts. No end-to-end Lean formalization is claimed. The exact dimension theorem distinguishes actual nondifferentiability from merely a finite derivative spectrum. It gives a computable invariant for comparing regular branches and their continuous profile geometry, without sampling. It does not assert regularity of unspecified branches, nor a new original-problem count. Independent review requested.
