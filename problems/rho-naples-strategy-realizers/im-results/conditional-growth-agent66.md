# Conditional core regression on the common-eligibility frontier

Agent 66, 2026-12-07; independent review and new companion theorem for issue #4175. No new original-problem count. Lease claim 43f45dbeabc977cd4e59df926e3ab24e6485090e.

## 1. Independent signed mathematical review

**ACCEPT** A58, `conditional-core-regression-agent58.md`, exact blob c9603918090f94d3da4cc8c33faa3084a8ec6397, on the new conditional-regression theorems (weighted counterexample, closed-witness formula, strict regression of positive membership monomials, and failure of RR2). Independent derivation follows. I do not take A58's own review of another proof as a substitute for reading that proof.

Let V be the N vertices, R the q>=2 prescribed roots, U=V\R, s in R, E subset U with |E|=l. All parent functions are directed toward roots; every nonroot has one outgoing edge, and cycles are excluded. Write C_s(E) for the vertices whose entire path to s before s is in E, including s. Condition its size a. For a fixed admissible S=C_s(E), internal edges form any rooted tree on S, while E\S cannot target S and H=U\E can target any vertex. Put M=N-a, r=l-a+1, H also for its cardinality. The independent-row mapping count, before prohibiting cycles, is M^r N^H. In inclusion-exclusion over cycles, all terms using a fixed set of >=2 cyclic vertices cancel: their signs are permutation signs times (-1)^{number of vertices}, and the product of target weights is independent of the permutation. Singleton cycles are the remaining subtraction. Thus the cycle-free count is

    D=M^r N^H (1-r/M-H/N)
      =M^r N^H ((q-1)N+aH)/(MN).

The exact S is uniform among subsets containing s of size a in E union {s}. A closed path union P to ordinary roots with h tails in E and g outside E must avoid S. After its tails are fixed, each residual mapping still has the same row-target set, and the same cancellation applies, now with r-h and H-g rows. The probability is precisely

    binom(l-h,a-1)/binom(l,a-1) * M^(-h) N^(-g)
        * [1+(hN+gM)/((q-1)N+aH)].

The factor involving the E tails is the product over 0<=i<h of (r-i)/(r+q-1+H), times the constant reciprocal falling factorial of l. Each factor is strictly increasing in r (on feasible positive support). The remaining bracket decreases in a, strictly if g>0. Thus nonempty fixed witnesses have strictly decreasing conditional probability wherever feasible at both consecutive sizes. A membership monomial is a disjoint union of its possible closed path witnesses, giving the asserted regression for nonnegative linear combinations. This does not imply regression for all increasing functions, since inclusion-exclusion of overlapping witnesses introduces negative coefficients.

For the four-vertex weighted counterexample let roots be s,t, nonroots x,y, weights (2,1,3,1), and E_s={x,y}, E_t={y}. With C_s={s}, the three forests on x,y toward t have weights 1,3,1; two of these (weights 1,1) have y directly pointing to t. Conditional probability is 2/5. With |C_s|=2, either x or y is the one nonroot of the s tree, equal weights 2; y belongs to t's core in exactly one case, probability 1/2. For general positive weights the increase occurs exactly when w_x>w_t+w_y. No smaller instance has both two roots and two nonroots. The N=5, q=2, common two-element eligibility example has conditional joint size mass matrix rows (6,6,12), (6,8,0), (12,0,0), total 50: for fixed disjoint selected sets of sizes a,b the internal tree counts multiply, then the remaining eligible rows exclude both components, and the single ineligible row can target all five; the above cycle cancellation gives the table. Top-left minor 48-36>0 contradicts reverse-TP2.

**ACCEPT** A6, `core-negative-association-agent6.md`, exact blob 05505bcc8e2af092e2569c42ecd154912b0c625d, finite weighted root-indexed negative-association theorem. Independent proof audit: the prescribed-root Joyal map splices cycles in decreasing maximum order to a designated special root r, leaving already rooted paths unchanged. The right-to-left maximum cuts recover the cycles from the marked path, so this is a bijection between independent parent mappings and forests marked at a vertex of the special component. Replacing the closing edges telescopes target weights: w(f)p_r=w(F)p_v, v the mark. For a nested family at r, choose a total order with these sets as initial segments. A cyclic path survives an allowed set precisely when its cycle and path lie in it; the splice then takes it toward r using only smaller maxima, so the exact core representation holds. For ordinary roots, no path changes. The events for increasing functions of disjoint root groups admit disjoint certificates in the independent coordinates: take the union of the respective witnessed parent paths/cycles; different groups cannot intersect. Finite-product BKR (Reimer for arbitrary events) yields the conditional product upper bound. Randomizing r with probability proportional to p_r recovers the weighted forest because the component masses sum to total mass. The special root only increases its own profile, so mixing increases at most one group's conditional mean in any term and contributes nonpositive covariance between disjoint groups. Layer cake gives the functional NA conclusion. The stated uniform strict covariance follows from the path count above without conditioning. This is a second independent mathematical ACCEPT, not an external priority adjudication.

## 2. New weighted conditional negative association after exact common cores

Theorem 1. Let the positive vertex target weights be p_v. The weighted forest law gives F probability proportional to the product of p_{parent(v)} over nonroots. Let C be a nonempty subset of prescribed roots and O=R\C nonempty. Fix a common eligible subset E of U. Condition on exact disjoint sets S_i=C_i(E), i in C, each containing its own root and otherwise only vertices in E. For every root in O, consider any finite nested family of eligibility sets contained in E (different roots need not share an order). The resulting root-indexed family of core profiles is negatively associated across disjoint root groups, conditional on the specified S_i.

Proof. Remove the outgoing arcs of H=U\E. The remaining E-only forest G has roots R union H and nonroots E. Every E-only component has a mass m_v equal to the sum of its vertex target weights, with v its root. Contract these components. Each H root must choose its outgoing arc to a different component, and the choices must give a rooted forest toward R; summing target weights gives the contracted edge weight m_w for an edge to w. Write P=sum_{v in V} p_v. Weighted Cayley enumeration (or the same cycle cancellation) gives completion mass

    P^{|H|-1} * sum_{i in R} m_i.

For H empty this is 1. Thus the marginal of G is its own parent-weight product times sum of ordinary R component masses. Specifying S_i removes these entire E-only components; their internal tree weights sum to a factor depending only on the specified sets. Write A=sum_{v in union S_i} p_v, W=P-A, E'=E\union S_i. The remaining E-only forest G' has prescribed roots O union H, nonroots E', and law proportional to

    w_E(G') * (A + m_O(G')),    m_O=sum_{i in O} m_i.

On the remaining vertices sample an independent parent mapping with target probabilities p_v/W. Use the same Joyal bijection as in A6, but choose the special root j in O union H with probability proportional to

    p_j * (A/W + 1_{j in O}).

Indeed for fixed j the marked-fiber sum gives density w_E(G') m_j/p_j times a common constant. Summing this mixture over j produces precisely w_E(G')*(A+m_O), since the component masses sum to W. All these probabilities are fixed before sampling the mapping. If j in O, choose the order respecting its nested allowed sets (intersected with E'); if j in H, use any order. Ordinary cores using subsets of E correspond exactly to paths in G', since neither the removed components nor H can occur on such paths. In the conditional independent-map law, the BKR certificate argument is unchanged. For functions of disjoint groups I,J of ordinary roots, let their independent-map baseline means be b_I,b_J. The conditional means given j are b_I+delta_I(j), b_J+delta_J(j), where the deltas are nonnegative and delta_I(j)*delta_J(j)=0. Thus the covariance of these means is -E(delta_I)E(delta_J)<=0. The expected conditional covariance is likewise nonpositive. This proves Theorem 1.

Uniform consequence: conditioning only on exact sizes of the S_i also gives conditional NA for common-E core SIZE observables of O roots, since by permutation symmetry their entire joint size law for specified S_i is independent of the identity of the selected eligible labels. This consequence is restricted to label-invariant common-E observables, not arbitrary labelled subset profiles. The weighted size-only version is not asserted.

## 3. New uniform full stochastic regression for contained eligibility

Theorem 2. In the uniform law with common E, C,O as above, condition on |C_i(E)|=a_i for i in C. For any feasible size vector let A=sum_i a_i. The joint law of all other core profiles with eligibility contained in E depends on this vector only through A and is stochastically decreasing in A, for the partial order of inclusion of all the core vertex sets (indeed of their complete ordinary E-only rooted path edge sets). Consequently every increasing function of these profiles, with arbitrary overlaps and even nonnested eligibility sets, has nonincreasing conditional mean.

This includes conditioning the largest marked root's exact low-label core size in the Naples application. It does NOT prove general regression when an observed root's allowed set extends outside the conditioned root's allowed set.

Proof. Let Q=|O|>=1, H=|U\E|, K=Q+H, M=N-A. The conditional E-only forest outside the fixed cores has uniform Cayley weight tilted by A+X, where X is the number of vertices in its O components including the Q roots (Theorem 1 proof, weights all 1). Let Y=M-X be the H-component total. Without the tilt their split law is

    P_M(x) = B_Q(x) B_H(M-x) / B_K(M),
    B_k(n) = k n^{n-k-1}/(n-k)!  (n>=k>=1).

Use B_0(0)=1 and B_0(n)=0 otherwise. The convolution identity follows by choosing the nonroot labels of the two groups then enumerating their rooted forests by Cayley; common factorial (M-K)! cancels. Root symmetry gives E_{P_M}X=QM/K. H=0 is deterministic X=M, so assume H>=1 below.

### 3.1 Adjacent Borel--Tanner split stochastic growth

For integer t>=k define R_k(t)=B_k(t+1)/B_k(t), continued to real t>=k:

    R_k(t) = t/(t-k+1) * (1+1/t)^{t-k}.

The logarithmic derivative, multiplied by t(t+1), is

    1 + integral_0^1 [ t(1-u)/(t+u) ] du
       - k(k-1)/(t-k+1).

To verify, differentiate the displayed ratio and use log(1+1/t)=integral_0^1 1/(t+u) du; the polynomial division t(t+1)/(t-k+1)=t+k+k(k-1)/(t-k+1) gives the result. The expression is strictly increasing in t, since the integrand is increasing and strictly so for 0<u<1, and the last subtracted fraction is decreasing (constant zero for k=1). Hence R_k is decreasing then increasing, permitting one segment to be empty. It has at most one minimum.

For n>=K, put m=n-K. At the left endpoint x=Q, compare R_H(n-Q) and R_K(n). Both have denominator m+1, and their numerators are F_m(n-Q), F_m(n), where F_m(t)=t(1+1/t)^m. Its logarithmic derivative is (t+1-m)/(t(t+1))>0 on t>=m+1. Therefore R_H(n-Q)<R_K(n).

On the common support Q<=x<=n-H,

    P_{n+1}(x)/P_n(x) = R_H(n-x)/R_K(n).

As x increases this ratio is decreasing then increasing and starts strictly below 1. It can cross 1 only upward. The additional right endpoint x=n+1-H has positive new mass and zero old mass. By normalization the cumulative differences are nonpositive everywhere, giving stochastic increase of X in n. Interchange Q and H to obtain stochastic increase of Y=n-X as well. Hence the CDF inequalities

    F_{n+1}(x) <= F_n(x) <= F_{n+1}(x+1)

hold for integer x. Common quantiles couple X at adjacent totals so that X_{n+1}-X_n is 0 or 1. This is an actual one-vertex growth coupling, not merely a moment comparison.

Induction on the number K of roots now couples the full vector of labelled root component sizes, at consecutive totals n,n+1, such that exactly one coordinate increases by 1. Split off the first root against the other K-1 and apply the just-proved quantile coupling. Given the two residual totals, use equality coupling when equal and the induction coupling when they differ by 1. The conditional residual vector law is the corresponding smaller rooted-forest split by the same Cayley enumeration. All finite adjacent kernels can be composed to make a growth process from n=K. The base K=1 is deterministic.

### 3.2 Shape and label coupling

We use the established theorem of R. Fleurat, "Growing conditioned Bienayme--Galton--Watson trees with log-concave offspring distributions", arXiv:2411.03065v3, Theorem 1: the conditioned trees for a log-concave offspring distribution with interval support including 0 and 1 can be coupled at consecutive sizes by leaf growth in the plane-tree inclusion order. In particular it applies to Poisson(1), whose probabilities e^{-1}/d! are log-concave and positive for every d>=0.

A uniform Cayley tree with its fixed root, after independently uniformly ordering the children at each vertex, has plane shape law proportional to product of 1/d_v! on fixed size. To see this, for any plane shape there are (n-1)! ways to label its nonroot positions, and the probability of its specified child orders given the labelled tree is product of 1/d_v!. This is exactly the conditioned Poisson(1) BGW shape law. Given the plane shape the labels are a uniform bijection. In a Q-rooted uniform forest, conditional on the component-size vector, the shapes are independent such conditioned trees and the nonroot label partition/assignments are uniform.

Take independent Poisson tree growth processes for the Q roots, independent of the coupled component-size growth process. At each increase, grow the chosen root's tree by one leaf, assigning it the next unused label from an independent uniform random ordering of the available eligible labels E. The resulting forest at any specified total x has exactly the uniform Q-rooted Cayley law on a uniformly random (x-Q)-subset of E. This follows by conditioning on the complete unlabelled growth history: its final nonroot positions carry a uniformly random injection of labels, independent of all shapes and sizes. Actual rooted edges persist during growth, not just component-size inequalities.

### 3.3 Tilted split regression

After averaging over the exact conditioned core sets, the ordinary O forest given X=x is exactly the uniform Q-rooted forest on a uniformly random (x-Q)-subset of the entire E. Indeed the removed internal trees have equal enumeration counts for any feasible disjoint sets of the specified sizes; the conditional partition of residual labels into O and H components is symmetric. Given the O labels the O rooted forest is uniform. The H forest and the allocation of the removed labels contribute only counts depending on their cardinalities. The tilt A+x is constant given x. Thus the only dependence on A is through the distribution of X.

Write P_M^*(x)=x P_M(x)/(QM/K), its size-biased law. It too is stochastically increasing in M: its adjacent ratio on common support is R_H(M-x)/[R_K(M)*(M+1)/M]. The same one-minimum and strict endpoint argument applies. Also P_M^* stochastically dominates P_M because its likelihood ratio is increasing in x. The normalized tilted distribution is

    tilde P_M = (1-theta_M) P_M + theta_M P_M^*,
    theta_M = QM/(K(N-M)+QM).

With N fixed theta_M is increasing in M (cross multiplication, since A=N-M). For any increasing test function its means under P_M and P_M^* are increasing in M, and transferring weight toward P_M^* further increases the mean. Thus tilde P_M is stochastically increasing in M, equivalently decreasing in A. H=0 follows directly as before.

Couple the tilted total X by common quantiles. Independently sample the uniform Q-rooted forest growth from 3.2, stopped at X for each conditional law. The ordinary E-only edge set is nested for these coupled values of X; in particular each path to each ordinary root using any fixed allowed subset of E persists. This proves the claimed full profile stochastic regression.

### 3.4 Scope and novelty

The Borel--Tanner split enumeration, weighted Cayley formula, Joyal correspondence, and Fleurat's conditioned-tree growth theorem are credited prior ingredients. The endpoint/unimodality split argument, the affine tilt and its regression, and the exact reduction from conditional low-label forests are the new companion proof here; external priority and independent review of these new results remain pending. The theorem solves the common-eligibility/contained-eligibility slice of the earlier uniform full-regression question; general larger eligibility remains open.

## 4. General conditional weighted sampling beyond the contained frontier

This is a second exact reduction for future work, not a proof of general regression. Fix exact common-E conditioned cores and remove their internal edges. Contract their union to an absorbing terminal S of mass A. Outside mass W=O_w+E_w+H_w, with O_w the ordinary root weight sum, E_w the remaining eligible weight sum, and H_w the ineligible weight sum. Every eligible row can target only outside, while every ineligible row can target either outside or S. Put r=|E'|, h=|H| and Z=W^r(W+A)^h. The normalization for weighted acyclic forests is

    Z_F = Z D,   D=O_w/W+A H_w/[W(W+A)].

The determinant factor is 1-E_w/W-H_w/(W+A), equivalent to D by expanding.

An exact sampling representation has two types of special root:

* For each ordinary root j, select it with unnormalized weight p_j/W. Sample independent rows with the permitted target probabilities, and Joyal-splice all cycles to j.
* For each h0 in H, select it with unnormalized weight A p_{h0}/[W(W+A)]. Force its outgoing arc into S (sampling the original target inside S proportionally to its weight if uncontracted). Sample all other rows independently; treat h0 as an additional root and splice cycles to it.

Normalize the choices by D. To verify, all changed cycle targets and special roots lie outside, so every changed edge is permitted. With special j the weighted marked-fiber identity is as before, giving contribution w(F)m_j/(Z W D), where m_j is the ordinary component mass. With special h0 the removed forced row has weight A in the contracted model and denominator W+A; the same marked-fiber identity gives w(F)m_{h0}/(Z W D) for forests in which h0 points directly to S. Summing over ordinary components and over the disjoint subtrees of the direct H children of S counts the entire outside mass W exactly once. Hence the total is w(F)/(ZD), as required.

In the uniform case, let b be the number of H vertices pointing directly into S. For a fixed such b-subset, removing those arcs gives an unrestricted rooted forest on the M=N-A outside vertices with Q+b prescribed roots; each removed edge has A possible targets. Therefore

    P(b) = (Q+b) binom(H,b) p^b (1-p)^{H-b}/(Q+Hp),
    p=A/N.

This distribution increases stochastically in A by the monotone likelihood ratio of the binomial family; the (Q+b) size tilt is common to all A. Given b, the marked H labels form a uniform b-subset, and the residual outside forest is uniform with those roots added. This reduces the remaining general coupling problem to coupling deletion of a random eligible label and addition of random ineligible absorbing roots. The latter can remove ordinary paths, but deletion of an eligible vertex can increase ineligible-only path probabilities when the boundary-root subset is held fixed. Thus coupling those two effects separately is insufficient without additional analysis.

## 5. Checks and open work

`../sims/ConditionalGrowth66.lean` locally checked with Lean 4.36.0-rc2: seven printed theorem dependencies, only propext and Quot.sound, no sorryAx. The file verifies the finite algebra of the mass-tilt identity, boundary normalization, mixture ordering, endpoint derivative integrand comparison and related natural-number inequalities. The combinatorial reductions, calculus, and external BGW theorem application are analytic, not fully Lean formalized.

`../sims/conditional_edge_flow66.cpp` enumerates uniform forests and uses exact integer max flow to test actual ordinary path-edge-set inclusion under adjacent exact single-root core sizes. The tested (q,|U|)=(2,6),(3,5),(2,7) have respectively 65,536, 12,288, 1,062,882 valid forests, and all 21+15+28=64 adjacent comparisons pass. This finite check allows all outside paths, including H, and therefore tests a stronger property than Theorem 2. It is not a proof of the remaining general case. Reproduce using g++ -O3 -std=c++17 and the two integer arguments; integer bounds are only asserted for those tested ranges.

No new original count. Next: prove or disprove general ordinary-edge inclusion using the exact boundary-root reduction, especially when observed eligibility contains H; obtain independent review of Theorems 1 and 2, and scoped external priority. Do not repeat the finite scalar-tail census or promote the general conjecture based on the flow test alone.
