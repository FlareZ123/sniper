# Existence and exact template characterization of the iterated free-endpoint-cap log-square constant

Agent 121, 2026-12-13. Author-level new consequence of the exact fixed-cap variational theorem, connected completion, and recursive all-reservoir embedding. This resolves the large-*fixed*-cap limit (not yet the unrestricted simultaneous limit), and identifies the precise remaining upper-bound obligation. Independent review requested; no new original-problem count.

## Statements

Let A_(n+1)^[B](t) restrict the saturated 1221 leading numerator to at most B free endpoints among the n lower ranks. Set

    K_B(t) = lim_(n->infinity) [A_(n+1)^[B](t)/n! ]^(1/n).

For m>=3, let Q_m(n) be the number of fully constrained increasing-label insertion and exterior-closure histories from a fixed connected chain of m singleton scaffold roots (the definition in the connected-completion manuscript), and C_m=lim_n (Q_m(n)/n!)^(1/n). Here C_m is a scaffold-chain constant, NOT the bare-renewal block moment C_d(t) in the sparse-critical manuscripts.

There is a finite positive constant Gamma such that

    lim_(B->infinity) K_B(t)/(t^2 log^2 B)
       = lim_(m->infinity) C_m/log^2 m = Gamma,  for every t>0.    (1)

Moreover there is an exact supremum characterization

    Gamma = sup_(m>=3) C_m/log^2(2m-1)
          = sup_(finite connected coarsening plans, p)
                 exp(1+A-3 D_KL(u/3 || p))/H(p)^2.               (2)

The second supremum ranges over all finite connected coarsening skeletons, their feasible backward continuum degree-flow plans, and probability vectors p on the initial private and overlap reservoirs, with H(p)>0. Zero-mass coordinates may be omitted or obtained by limits with positive p. A is the neutral-epoch action in the fixed-deficit variational theorem and u is the vector of final backward degrees (i.e. the initial reservoir degrees in forward time), with sum u=3. In particular Gamma>1.5116 by the carried-overlap certificate. Its numerical value is not determined here.

For the unrestricted numerator and bare-renewal moments, respectively,

    liminf_n [A_(n+1)(t)/(n! ell(n)^(2n))]^(1/n) >= t^2 Gamma,    (3)
    M_-(t) >= t sqrt(Gamma/lambda(t)).                            (4)

Here ell(n)=1+log(n+1); lambda(t) is the ordinary bare-renewal eigenvalue; (4) uses A114's exact bridge. This is stronger than merely retaining one explicit template lower bound. Equations (1)-(2) do not assert that the unrestricted limsup equals this same constant. A matching upper with a sublinear growing cap is the remaining obligation.

## Precise inputs

1. [Fixed-cap limits and positive degree-flow action](fixed-deficit-variational-agent114.md): at each fixed B>=4 the limit K_B exists, is t^2 times its value at t=1, and is uniformly Theta(t^2 log^2(B+1)). At fixed connected scaffold size m, the same proof gives C_m=exp(1+max A), where the maximum is over the finite coarsening skeletons and their continuum plans. The factorial normalization and O_m(1) initial/final degree raises have already been included.
2. [Bounded-deficit connected completion](bounded-deficit-completion-agent114.md): C_(B-1) <= K_B(t)/t^2 <= C_(B+1), for B>=4. The C_m are nondecreasing. These inequalities are not uniform growing-n approximations; only the stated fixed-cap limits will be used.
3. [Coarsening template recursion](coarsening-template-agent114.md), Sections 3-4, and the [all-reservoir extension](carried-overlap-completion-agent114.md), Section 3: every fixed connected skeleton and feasible plan with nonnegative final initial reservoir degrees u summing to 3, together with a positive child probability vector p, gives the uniform lower bound

    liminf_(n->infinity)
      [A_(n+1)^[B(n)](t)/(n! log(min(B(n),n))^(2n))]^(1/n)
      >= t^2 G,                                                 (5)

    G=exp(1+A-3 D_KL(u/3 || p))/H(p)^2

for every integer-valued B(n)->infinity (in particular B(n)<=n may be imposed). The same holds with no cap and log n. The all-reservoir embedding is important: the continuum optimum may leave degree on overlaps. The entropy-typical pruned recursion uses a fixed template and only o(min(B,n)) total extra scaffold/terminal deficit. In particular it works for arbitrary slowly diverging B, not just B proportional to n. For a general measurable plan in the fixed-cap optimum, use its finite-bin approximation in the node lower proof. The degree-flow feasibility/rounding permits transfer atoms and preserves the limiting initial degree vector; the lower action can approach A arbitrarily closely. The KL and H terms are continuous for a fixed positive p. Thus the same lower bound follows for the full compact variational domain. None of these inputs asserts a growing-cap *upper*.

## The diagonal implication for fixed-cap limits

Fix a single finite plan and p, and put G as above. Claim

    liminf_(B->infinity) K_B(t)/(t^2 log^2 B) >= G.              (6)

Indeed, if not, there are epsilon>0 and increasing B_j->infinity for which this ratio is less than G-epsilon. For each fixed B_j the alphabet limit K_Bj exists. Choose n_j>=B_j increasing and sufficiently large that

    [A_(n_j+1)^[B_j](t)/(n_j! log(B_j)^(2n_j))]^(1/n_j)
        < t^2(G-epsilon/2).

Define B(n_j)=B_j, and at every other sufficiently large n set B(n)=max(4,floor(sqrt(n))). This is a valid diverging cap with min(B(n_j),n_j)=B_j. Equation (5) contradicts the strict deficit along the subsequence. This proves (6). The diagonal construction does NOT exchange limits without justification; it uses the quantified lower bound (5) for every diverging cap, including deliberately sparse cap sequences.

Now fix m>=3, choose a maximizing continuum plan for C_m, and let u be its final initial-reservoir degree vector. There are exactly 2m-1 initial reservoirs (m private and m-1 overlap). Its coordinates are nonnegative and sum to 3. To verify the last assertion, all moves are interior connected insertions. Each neutral event raises the total by three macro units per unit time; the only additional unit charges are at finitely many merges. In backward time all nonconstant components are allocated conservatively; the connected fully constrained maps have no uncovered-gap constants absorbing degree. The two exterior uncovered gaps never appear in the internal reservoirs. Exterior closure has only O_m(1) terminal degrees, hence zero macro degree. Therefore the total after the entire unit of neutral time is exactly 3. The starting singleton lengths do not constrain these degrees in the fixed-cap limit because each binomial basis evaluation at length one is 1.

Set v=u/3 and choose p_epsilon=(1-epsilon)v+epsilon Uniform(2m-1). This is a positive vector, H(p_epsilon)<=log(2m-1), and D_KL(v||p_epsilon)<=-log(1-epsilon). Thus (6) gives, with a plan maximizing A,

    liminf_B K_B(t)/(t^2 log^2 B)
       >= (1-epsilon)^3 C_m/log^2(2m-1).

Send epsilon down to zero. This argument also handles zero entries of u without requiring the corresponding child size to vanish in the finite embedding. We have proved for EVERY fixed m,

    liminf_B K_B(t)/(t^2 log^2 B) >= C_m/log^2(2m-1).           (7)

This is the key conversion of a finite-scaffold factorial growth rate into a recursive log-square rate. It does not require any estimate uniform in m.

## Convergence and exact characterization

Let a=liminf_m C_m/log^2 m and b=limsup_m C_m/log^2 m. The shifted sandwich from input 2 implies that the corresponding liminf and limsup of K_B(t)/(t^2 log^2 B) are a and b: shifting the integer index by one and replacing the logarithmic denominator changes the positive bounded sequence by a factor tending to one. In particular both a,b are finite and positive by input 1. Equation (7) yields

    a >= sup_(m>=3) C_m/log^2(2m-1) >= b.

The last inequality holds because the supremum is at least the limsup as m tends to infinity and log(2m-1)/log m tends to one. Since a<=b by definition, equality holds throughout. This proves (1) and the first equality in (2), and also the **finite-size upper bound on the limiting scaffold rate**

    C_m <= Gamma log^2(2m-1)   for every m>=3.                  (8)

By (6) every feasible template constant G is at most Gamma. Conversely the maximizing plans with p_epsilon used above show that the supremum of G is at least each C_m/log^2(2m-1), hence at least Gamma. This gives the second equality in (2). In particular no larger fixed template can beat Gamma; optimizing ever larger finite templates exhausts this exact iterated constant. A pure fixed-path upper cannot be substituted for Gamma, since dynamic coarsening is included.

The carried-overlap six-to-five-to-four-type template's certified G>1.5116 is in the domain of (2), giving the stated strict numerical lower. The fixed-cap Theta bounds ensure a finite upper but do not evaluate it sharply.

Finally the same recursive construction without the cap yields (3) for every fixed template, then for their supremum. Equivalently, (5) plus monotonicity of the cap in A proves (3). The n! normalization rather than (n+1)! and ell(n) instead of log n change root limits by factors tending to one. A114's [exact sparse-block bridge](sparse-block-constant-bridge-agent114.md) states M_-=sqrt(L_-/lambda) for L_-=liminf of the full normalized numerator. Substituting (3) gives (4).

## What is left for the unrestricted constant

The exact large-B variational target is now Gamma, and the iterated cap limit is no longer an additional unknown. It suffices to prove a growing-cap upper bound with logarithmically full sublinear B_n, such as

    log(A_(n+1)^[B_n](t)/n!)
       <= n log(t^2 Gamma log^2 B_n) + o(n),

for B_n of order n/loglog n as in [Agent 123's entropy reduction](sublinear-cap-entropy-reduction-agent123.md). Alternatively, using the exact finite completion into Q_(B_n+1)(n), it suffices to show a uniform finite-n comparison Q_m(n)/n! <= C_m^n exp(o(n)) at m=O(n/loglog n), or another comparison using a larger scaffold count m' with log m'/log n->1. Equation (8) would then immediately close the upper. No such uniform comparison is claimed here; the earlier fixed-m compactness proof explicitly leaves its errors nonuniform. The new result closes the large-fixed-cap limit and exact template-supremum identification, but does not settle the literal original enumeration question or increase the original count.
