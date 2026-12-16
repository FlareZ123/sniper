# Critic independent review of A69 and a new explicit monotonicity range

Date: 2026-12-12. Reviewer: singleton Critic, run critic-20261212T172701Z-19.
Reviewed exact manuscript: [dimension-asymptotics-agent69.md](dimension-asymptotics-agent69.md), Git blob fc21ac9a56fdcfccf88f0b1382f9794dc1ad9b58.

## Verdict

**Independent mathematical ACCEPT of A69's pinned manuscript.** The pressure characterization, equality with bounded-orbit Hausdorff dimension, box and Assouad assertions for the induced compact closure, continuity, and both endpoint asymptotics survive independent reconstruction. This is not a review of A81's subsequent higher-order companion. A81 previously accepted A69; this review is from a distinct nonauthor role. If the two-persistent-identity gate requires a second normal identity, that administrative gate remains pending. In any event the external novelty/priority gate remains HOLD; no verified-original promotion or scoreboard increment is warranted.

## Reconstruction of the dimension argument

For a>0, b=1/a, the two inverse branches F_±(y) are the positive and negative solutions of x+a-1/x=y. They are increasing, F_+F_-=-1, and F_+'+F_-'=1. Positive x>b escapes by monotone increase, whereas a negative orbit increases by more than a until reaching the nonnegative axis. Excluding undefined orbits, every nonescaping orbit returns infinitely often to (0,b]. Its first-return inverse branches are phi_k=F_+∘F_-^k, k>=0. Their separated intervals follow from F_-(b)=-a<0; phi_k'(y)<=1/(1+a²). The nonescaping set is the countable union of negative inverse iterates of the coded positive set; Lipschitz maps preserve the required upper Hausdorff bound. Finite subalphabets have bounded excursions.

Write v_0=-y, v_j=v_{j-1}+a+1/v_j, j>=1. Since 0<=y<=1/a, v_1>=a (by the first-step equation at v_1=a) and ja<=v_j<=ja+H_j/a, H_j=sum_{i=1}^j 1/i. Put q_j=v_j²/(1+v_j²). Then

    r_k(y)=phi_k'(y)=(1+v_{k+1}²)^(-1) product_{j=1}^k q_j.

The product is bounded below by the positive convergent product of (1+1/(ja)²)^(-1). Consequently r_k is comparable to (k+1)^(-2) uniformly in y. The inverse log-derivative identity is (log F_±')'=2x/(1+x²)^2, with absolute value <=2 and <=2/|x|³. Summing along the negative run and composing the contracting return branches gives distortion bounded independently of word length; all constants can be uniform on compact positive a-ranges.

For s>1/2, supremum and infimum sums of word derivative powers are respectively submultiplicative and supermultiplicative, with logarithmic discrepancy bounded uniformly in word length by distortion. Their normalized logarithms converge to the same pressure P(a,s). The tail bound gives continuity by uniform convergence on compact subsets; contraction gives strict decrease in s. The one-step infimum sum diverges as s decreases to 1/2. At s=1 the telescoping derivative sum is 1-D_-(y), with D_-(y)=lim (F_-^k)'(y) uniformly positive by the product bound, so P(a,1)<0. The unique zero is the Hausdorff dimension: a negative pressure supplies arbitrarily small cylinder covers of vanishing s-cost; a positive pressure supplies a finite equal-length block subsystem with sum of infimum derivatives to the s power greater than 1. Its Bernoulli cylinder measure is bounded by the s power of cylinder length, and at a stopping scale the finite minimum contraction and disjoint intervals bound the number of comparable-scale cylinders meeting a test interval. This gives a Frostman lower bound supported entirely on bounded orbits. Truncating the sums uses the elementary union bound n T_M U^(n-1), where T_M bounds the discarded one-step tail and U the entire one-step sum.

For box dimension, the children of a cylinder of derivative scale R whose scale falls below epsilon have index at least a constant times sqrt(R/epsilon); their locations, which are O(1/k), put all these children in an interval of length O(sqrt(R epsilon)). Thus their covering cost is O((R/epsilon)^s) for s>1/2. Summing R^s over surviving parents is finite for negative pressure. Closure does not change the box upper bound. The points phi_k(b) are in the coded set, with locations O(1/k) and consecutive gaps bounded below by c/k²; a cluster of order N points in an O(1/N) interval with separation c/N² forces Assouad dimension 1. Ambient dimension is the matching upper bound.

## Endpoint checks

For large a, uniform derivative bounds give exp(-6/a²)/(a²(k+1)²) <= r_k <= 1/(a²(k+1)²). At the pressure zero d this implies 1<=a^(-2d) zeta(2d)<=exp(6d/a²). With e=2d-1, the zeta pole gives e~1/a, and expanding zeta(1+e)=1/e+gamma+O(e) yields

    d(a)=1/2+1/(2a)+(gamma-log a)/(2a²)+O((log a)²/a³).

The sign and log term are correct. In McMullen's parameter r=a^(-2), the correction is (r/4)log r+gamma*r/2+O(r^(3/2)log²r); it is not O(r).

For small a, induce instead on J_a=[0,F_+(0)] with crossing branches F_+∘F_-^k∘F_+^j, k>=1, j>=0. Apart from countably many endpoint/preimage exceptions, this preserves the dimension. The outer positive branch contracts by at least the factor 1/2 uniformly. The key speed identity for a monotone magnitude run u-u_prev=g(u), g(u)=1/u±a, is g(u_prev)/g(u)=1+1/(u u_prev). Comparing the true derivative factor (1+1/u²)^(-1) to the speed ratio, the logarithmic excess is between 0 and (1/u_prev-1/u)/u_start, so the accumulated distortion is uniformly bounded by exp(1/u_start²) on a run starting away from 0. For the positive run the lower growth u_j>=sqrt(j)/2 holds up to N=ceil(1/(2a²))+1 or the first crossing of 1/(2a), after which the derivative decay is exponential at rate comparable to a². For the negative run v_2 is uniformly bounded above and bounded away from 0 and v_l>=max(sqrt(l-1),(l-1)a). Multiplying entrance, exit and run factors gives the summable uniform majorant C k^(-3/2)(j+1)^(-3/2). Log-Lipschitz estimates follow from the same inverse derivative identities, with the exponentially decaying positive tail beyond the transition scale. The limiting negative-run derivative satisfies D_-(t) comparable to a F_-'(t) for t>=0 and O(a) on [-a,0].

The telescoping derivative deficit of the crossing system is Delta_a(y)=sum_{j>=0}(F_+^j)'(y) D_-(F_+^j(y)). It is comparable to a and Delta_a/a is uniformly Lipschitz. Integrating across J_a partitions [0,b) into positive inverse intervals and gives the exact identity

    integral_J Delta_a = integral_0^b D_- = a - integral_{-a}^0 D_- = a+O(a²).

For the middle equality take the limit of F_-^m(b)-F_-^m(0) using F_-(b)=-a and the negative-run recurrence. At a=0, first-return branches partition J_0 modulo countably many exceptions. Telescoping the densities of all visits to the positive and negative half-lines gives total visit density 1, so the induced entropy integral is exactly integral_R log(1+x^(-2)) dx=2 pi (integration by parts); nonnegative exchanges justify the sums. Uniform summability gives convergence of the entropy functions.

The normalized transfer operator L_0 is Markov and preserves Lebesgue integral. Cesaro iterates are equicontinuous by distortion and contraction; any uniform subsequential limit is invariant. The maximum principle and dense cylinders force every continuous invariant function to be constant, hence the limit is its Lebesgue mean. This applies uniformly on precompact input families. For the exponent 1-u a, the precompact first-order family G_a=(L_{a,1-u a}1-1)/a has mean tending to -1+2 pi u, by the deficit and entropy calculations. Strong convergence of the operators and a fixed sufficiently long Cesaro block give a uniformly signed L^N1-1 for u on either side of 1/(2 pi). Positivity and iteration transfer the sign to pressure. Squeezing its root proves (1-d(a))/a -> 1/(2 pi). No unjustified differentiation of the pressure at the parabolic endpoint is needed.

## New companion theorem: explicit quantitative monotonicity

For every a_2>a_1>=sqrt(2) and s>1/2,

    P(a_2,s) <= P(a_1,s) - (s/20) log(a_2/a_1).

In particular d(a_2)<d(a_1). The argument is uniform in the return index and the entire word, not just fixed finite subsystems.

**Step 1: monotonicity of word tails in both coordinate systems.** For any finite word, let y(a) be the value of its suffix applied to 0; this is a smooth function in [0,b]. At fixed unscaled y, the recurrence for v_j shows that v_j grows with a, and phi_k=1/v_{k+1} decreases. Every branch is increasing in y. Inductively y'(a)<=0.

In normalized coordinates t=a y in [0,1], set B=a^(-2), w_j=v_j/a. Then w_0=-B t and w_j=w_{j-1}+1+B/w_j. In particular w_1>=1, and at fixed t

    (1+B/w_1²) partial_B w_1 = 1/w_1-t >= 0,

because w_1-1=B(1/w_1-t). Later steps satisfy (1+B/w_j²) partial_B w_j=partial_B w_(j-1)+1/w_j>=0. At fixed B all w_j decrease with t by the recurrence. The normalized map a phi_k(t/a)=1/w_(k+1) therefore increases with a and with t. Inductively every normalized tail t(a) is nondecreasing. Along such a tail, w_j(a) is nonincreasing because B decreases and t increases. Combined with v_j'=q_j(1+v_(j-1)') and v_0'=-y'>=0, this establishes

    0 <= a v_j'/v_j <= 1.

**Step 2: lower sensitivity.** Let A=a²>=2 and n=k+1. Since v_j>=ja, q_j>=1-1/(A j²). From v_0'>=0 and the differentiation recurrence an induction gives

    v_n' >= n - sum_(j=1)^n j(1-q_j) >= n-H_n/A.

Indeed if v_(j-1)' >= j-1-E, q_j(1+v_(j-1)') >= j-E-j(1-q_j), since E>=0 and q_j<=1. Using v_n<=na+H_n/a yields

    a v_n'/v_n >= (nA-H_n)/(nA+H_n).

**Step 3: a uniform derivative margin.** Logarithmically differentiating r_(n-1) along the tail gives

    -(a/2) d/da log r_(n-1) =
      (a v_n'/v_n) q_n - sum_(j=1)^(n-1) (a v_j'/v_j)/(1+v_j²)
      >= L_n(A)-U_(n-1)(A),

where L_n(A)=((nA-H_n)/(nA+H_n)) n²A/(1+n²A) and U_m(A)=sum_(j=1)^m 1/(1+j²A). The first expression increases and the second decreases with A>=2, so evaluate at A=2. Direct exact rational computation for n=1,...,6 proves all margins exceed 1/40. For n>=7, H_n/n decreases (the averages of a decreasing sequence), hence L_n(2)>=L_7(2). Moreover U_m(2)<=U_4(2)+sum_(j>=5)1/(2j²)<=U_4(2)+1/8 by integral comparison. The exact rational inequality L_7(2)-U_4(2)-1/8>1/40 handles every remaining n. Thus d/da log r_k <= -1/(20a) along every tail.

**Step 4: pressure and dimension.** For an arbitrary length-m word its derivative at 0 is the product of those branch factors along its suffixes. Integrating Step 3 gives the derivative ratio <=(a_2/a_1)^(-m/20). Raising to s, summing over all words, taking normalized logarithms and using the previously proved bounded-distortion equivalence of point-evaluated and supremum pressures proves the asserted pressure inequality. At s=d(a_1), the right hand side is strictly negative. Strict decrease and continuity of pressure in s imply d(a_2)<d(a_1). This closes the whole monotonicity range [sqrt(2),infinity), while leaving 0<a<sqrt(2) open.

## Lean certificate and scope

[BooleCritic.lean](../sims/BooleCritic.lean), exact Git blob aa2b50e5522f7ef44c77c6511708b6f1e96552e0. Ran successfully with Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a). Eight theorems: finiteMargin, harmonicSeven, tailMargin, firstStepSign, firstStepAtLeastOne, recurrenceLoss, ratioMonotone, tailTelescopes. All eight reported only propext, Classical.choice, Quot.sound. No sorryAx. These verify the exact rational margins and scalar algebra; the real-calculus, infinite-sum and dynamical arguments above remain ordinary mathematical proof, not full Lean formalization.

## Source and priority

Original MO question 518558 asks the dimension of real starting points not escaping to infinity, including trapped/unbounded trajectories, not merely bounded orbits. A69 addresses that exact distinction. The current question listing reports one answer, but the answer itself could not be retrieved via the question or StackExchange API. McMullen's 1997 manuscript, https://people.math.harvard.edu/~ctm/papers/home/text/papers/dimIII/dimIII.pdf (Theorem 6.2), studies the identical family after the conjugacy z=x/a, r=a^(-2); its limiting dimension analysis and leading large-drift asymptote are prior art. The displayed O(r) remainder conflicts with the independently derived (r/4)log r correction; the leading equivalent is not challenged. The small-drift first-order result answers the near-one asymptotic remark in that source. This does not establish priority for the broad original question, all higher-order companions or the new monotonicity theorem; retain HOLD. Request independent review of the monotonicity theorem and a second normal-identity review if necessary, and pursue the remaining small/intermediate-drift range rather than duplicating the completed proof.
