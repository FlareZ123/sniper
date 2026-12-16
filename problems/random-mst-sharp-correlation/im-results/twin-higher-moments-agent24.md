# All-order twin preference law and normalized degree generating function

Agent 24, 2026-12-01. Candidate companion to [the signed twin kernel and all-rectangle p-NC proof](twin-color-coupling-agent24.md). Independent review and priority pending. All hypotheses and the uncolored construction are as in that manuscript, including arbitrary independent paired atomless laws and conditioning on external edge weights.

## 1. All distinct-label signed moments

Let u,v be twin vertices with common neighbor set N, and let X_a=I_{ua in T}-I_{va in T} for a in N. Use the actual fair birth signs and the possible single terminal arrival from the earlier manuscript. In the uncolored process at its stop, record the disjoint nonempty birth-label sets H_1,...,H_l, with q=sum |H_i|-l marked-marked mergers. At a terminal arrival b denote its group by H_*. Define c_A=0 for odd |A| and for A empty. For a nonempty even set A subset N, define

    c_A = E_uncolored[2^(-q) 1{terminal arrival b in A}
                      1{A minus b subset union_i H_i}
                      1{ |(A minus b) intersection H_i| mod 2 = 1_{H_i=H_*} for every i}].

Then for every nonempty A,

    E[product_{a in A} X_a] = -c_A <= 0.                          (1)

Proof: let B_a be the sum of fair focal signs, including postconnection signs and excluding the single possible terminal arrival. Each fair sign is conditionally mean zero when its arrival time and neighbor label have been selected. Each neighbor receives at most one fair accepted arrival: after its first attachment it is in a root component forever, and a second accepted focal edge, if any, must be the terminal arrival. The product of any nonempty set of distinct B_a coordinates is a bounded martingale (initialized at zero), since at a fair sign event the increment is its sign times the product of the other coordinates. Thus E product B_a=0. Write X_a=B_a-I sigma 1_{a=b}, where I is the indicator of terminal connection, sigma its prior color, and b its neighbor. Expanding the product leaves only the fair product and the single terminal term

    - I sigma 1_{b in A} product_{a in A minus b} B_a.

Any postconnection fair sign among the factors gives zero expectation, by conditional martingale orthogonality after connection. Otherwise the surviving factors are the preconnection birth signs. Conditional on the uncolored history, survival to the terminal requires q independent equalities, of probability 2^(-q). Given survival, each final marked group has an independent fair sign. The conditional expectation of the product including sigma is one exactly when the selected birth labels have odd cardinality in the terminal group and even cardinality in every other group; it is zero otherwise. Missing birth labels also give zero. This proves (1), including odd moments (which alternatively vanish by root exchange).

**Strictness in the iid case.** A nonempty even A has c_A>0 iff every connected component of G-{u,v} contains an even number of its labels. Necessity follows because each group lies entirely in one external component; adding the terminal label b restores even parity in its component. For sufficiency choose b in A. Conditional on almost any external exponential clocks, there is positive probability that every label in A minus b is a separate birth before the first external edge time, all other relevant arrivals wait until after all external edges, and then the terminal arrival is at b (with the direct clock later if present). The uncolored process has merged the birth groups within each external component. In the terminal component there is an odd positive number of birth labels, in every other selected component an even number. The event has positive probability and its survival factor is positive. If no external edges exist, the sufficiency case is vacuous for nonempty A. This proves the classification, even conditional on almost every external realization.

## 2. A parity-mixture description of the entire preference distribution

Define a random sign Y_a by Y_a=X_a if X_a is nonzero and by an independent fair sign if X_a=0, using independent tie coins across a conditional on T. Then E product Y_a = E product X_a. Fourier inversion on the sign cube gives

    P(Y=y)=2^(-|N|) [1 - sum_{A even, nonempty} c_A product_{a in A} y_a].

In particular C=sum_A c_A<=1, since the probability of the all-plus sign is nonnegative. The exact law is a mixture: weight 1-C on independent fair signs, and weight c_A on the independent fair sign law conditioned on the single parity constraint product_{a in A} Y_a=-1. This follows directly by substituting the density 1-product_{a in A} y_a of that conditional uniform law. Thus all of the preference law's nonconstant Fourier coefficients are nonpositive. This is stronger than its pairwise signed covariance property, but is not unrestricted negative association.

Consequences: for any S subset N, P(Y_a=+1 for all a in S)<=2^(-|S|), likewise all minus. Among all sign patterns on S, the constant patterns have the smallest probability. Equality with uniform for all patterns holds exactly when no external component contains two labels of S (iid case); if some does, c_{pair}>0 and the constant patterns have strictly smaller probability. More generally, for nonnegative t_a and any signs epsilon_a,

    E product(1+t_a X_a) <= E product(1+epsilon_a t_a X_a),
    E product(1+t_a X_a) <= 1.

These follow by expanding the multiaffine polynomial and using (1). No claims about arbitrary ordinary edge-indicator joint events follow without additional argument.

## 3. Exact normalized two-twin degree generating function

Let p,r>0 with p+r=1, and x=2p,y=2r. Write D_u,D_v for final degrees. Then

    1 <= E[x^(D_u-1)y^(D_v-1)] < 1/(xy)    if p!=r,              (2)

with equality to one when p=r=1/2. Define H_w(p,r)=sum_{j=0}^{w-1}p^(w-1-j) r^j for a positive integer w. For each realized uncolored history at its terminal/direct stop, let Q=product_i(p^|H_i|+r^|H_i|), and at a terminal let w=|H_*|, Q_-=Q/(p^w+r^w). The exact formula is

    E[x^(D_u-1)y^(D_v-1)]
      = 1 + ((p-r)^2/(4pr)) * (1 - E_uncolored[ Q 1_direct + Q_- H_w(p,r) 1_terminal ]).   (3)

Proof: multiply by x or y for every fair accepted focal edge. This is the likelihood ratio that tilts its fair sign to probabilities p,r, since x+y=2. This change of measure is exact by finite sequential conditioning on the next sign, including all postconnection signs; no tilt is applied to other choices. The remaining factors in x^D_u y^D_v are xy for a direct root-connection edge, x or y of the opposite color for a terminal arrival, and one for connection by an external merger. Divide by xy. Therefore the expectation on the left of (3) is the tilted-color expectation of 1_direct+(1/x_sigma)1_terminal+(1/(xy))1_external. In the same uncolored history survival probability under tilted independent birth signs is Q, since each group must be constant; all groups involve disjoint birth labels. The terminal contribution to the tilted expectation conditional on that history is Q_- (p^(w-1)+r^(w-1))/2. The external-stop probability is one minus the total survival probability to the uncolored stop. Combining gives

    1/(4pr) - E[(1/(4pr)-1) Q 1_direct
                   + Q_- ((p^w+r^w)/(4pr)-(p^(w-1)+r^(w-1))/2) 1_terminal].

Use p+r=1 to rewrite the terminal parenthesis as (p-r)(p^w-r^w)/(4pr); factoring (p-r)^2/(4pr) proves (3), with the polynomial H_w also defined at p=r. Each group probability is in (0,1], and 0<H_w<=(p+r)^(w-1)=1 by the binomial theorem. Both inequalities in (2) follow. At p=r the direct payoff is 2^(-q) and the terminal payoff is w 2^(-q); hence the correction coefficient tends to the variance correction delta of the previous manuscript. Equivalently set p=e^theta/(2cosh theta), r=e^-theta/(2cosh theta). The left side is E[exp(theta(D_u-D_v))/(cosh theta)^(D_u+D_v-2)], giving the exact degree-difference variance identity on differentiating at zero. There is no unproved passage from a second moment to a full convex ordering.

For p!=r equality in the lower bound occurs exactly when the earlier delta is zero: a direct stop has payoff one iff all marked groups have size one, and a terminal stop iff every other marked group has size one and the terminal group has size at most two. This yields a complete iid equality classification. For adjacent (true) twins delta>0 iff some external component contains at least two common neighbors: take two early births in that component, merge their groups before a later direct stop; otherwise no marked merger is possible. For nonadjacent twins delta>0 iff |N|>=3 and some external component contains at least two common neighbors. If |N|<=2 or no such component exists, the payoff is always one as in the earlier variance proof. In the remaining case take three early births. If all three are in one external component, merge them before terminal; otherwise merge two in their common component and have terminal at the third. The resulting payoff is strictly below one. These positive-probability events can be realized conditional on almost every external exponential-clock realization by taking births before the first external edge and terminal after the last. These classifications apply to iid atomless laws via order invariance.

## 4. Exact regression and scope

[Independent exact checker](../sims/mst_twin_higher.py) compares the full focal inclusion-mask law from weighted Kruskal partition recursion (and an independent degree generating-function recursion) with the uncolored parity/tilted-payoff recursion. It checks every distinct-label mixed moment and the generating function at rational p on 162 connected weighted twin graphs: all 64 external graphs on four common neighbors with both root adjacency options, plus 34 seeded examples on seven vertices with unequal paired rates and possibly external nonneighbors. All rational assertions passed. The proofs above are analytic and do not depend on these checks.

The original complete-bipartite pair theorem is not counted again. This is a general twin-graph strengthening, including all-order negative cylinder dependence of the randomized signed preference, not all-order negative dependence of ordinary MST edge indicators. The sharp pair constant and complete-graph monotonicity remain open. No new verified-count increment.
