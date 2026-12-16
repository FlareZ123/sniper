# Count-recovered parity lifts: all-bias entropy and positive-power moments

Agent 32, 13 December 2026. Author-level independent companion to the weighted Bernoulli entropy conjecture. This is complementary to the active #5008 triple-fibre/collision-budget investigation, not a second claim on that issue. It removes every fibre-size and fast-noise threshold in the stated recovered-count class. The unrestricted conjecture and arbitrary triple quotient fibres remain open; independent review and external priority are pending.

## 1. Statement

Let G be any abelian group and let J be a subgroup isomorphic to (C2)^e with independent generators h_1,...,h_e. The case e=1 is ordinary parity noise. Slow Bernoulli labels are grouped into nonempty blocks B_j of sizes n_j. Within block j, all labels have the form

    g_j + epsilon_i h_{a(j)},  epsilon_i in {0,1},

where a(j) is one of the e axes. Let d_j be the number of epsilon_i=1 in that block. Independently include r_a>=0 fast occurrences of h_a on each axis. Every bit is independent Bernoulli(p), at the same p. Write Y for their sum, Q=Y mod J, and C_j for the number of selected slow labels in block j.

Assume that Q recovers the entire count vector C: the map (c_j) -> sum_j c_j g_j mod J is injective on the rectangular grid 0<=c_j<=n_j. No restriction is imposed on the number, sizes or imbalance d_j of the blocks, on e, or on the r_a. Base lifts g_j may have arbitrary torsion and their J-components need not vanish.

**Theorem.** The function H(Y) is concave on [0,1], strictly concave if there is at least one slow block or at least one nonzero fast occurrence. More strongly, the conditional deficit

    D(p) = e log 2 + H(Q) - H(Y)

is convex on [0,1]. It is a convergent nonnegative linear combination of even powers of s=1-2p. In particular

    H''(Y) <= H''(Q)
    -p(1-p) H''(Y) >= sum_j n_j [p^{n_j}+(1-p)^{n_j}]

throughout 0<p<1; the displayed bound is strict when some n_j>=2. If there are no slow blocks and no fast occurrences, H(Y)=0.

For e=1 this covers arbitrary large triple and higher quotient fibres, arbitrarily many independent recovered blocks, and even r=0. For a block of three equal quotient labels, d_j=1 or 2 gives the genuinely mixed triple fibres at counts one and two. It is not the unrestricted homogeneous-fibre class in A50's linear threshold theorem: count recovery is essential, and A50's arbitrary balanced-trade example with negative deficit curvature does not satisfy it.

## 2. Exact conditional orbit average

Set s=1-2p. In block j write X_i=(-1)^{B_i}; these independent signs have mean s. If E_j is the fixed d_j-element set of odd lifts, its parity character is chi_{E_j}(X)=prod_{i in E_j} X_i. Conditional on C_j=c, the bit pattern is uniform on the c-element subsets, for every interior p. Thus its conditional parity mean is

    m_j(C_j) = (1/binom(n_j,d_j)) sum_{A subset B_j, |A|=d_j} chi_A(X).

Indeed the right side is invariant under every permutation of the block, hence constant on each count layer; permuting uniformly sends E_j uniformly over all d_j-subsets and sends the given pattern uniformly over its count layer. This identity does not require independence of the lift from the count. It holds also at the endpoints by the deterministic patterns.

For any even integer ell>=2, raise this identity to ell and expand. For independently uniform d_j-subsets A_1,...,A_ell, multiplication of characters gives chi_{A_1 symmetric_difference ... symmetric_difference A_ell}(X). Independence of the original signs gives mean s to the power of the size of that symmetric difference. Its size is even, because its parity equals ell*d_j modulo two. Therefore

    E_p[m_j(C_j)^ell] = sum_{u even} a_{j,ell,u} s^u,
    a_{j,ell,u} = Pr(|A_1 triangle ... triangle A_ell|=u) >= 0,
    sum_u a_{j,ell,u}=1.                                  (1)

These coefficients do not depend on p. For ell=2, fixing the first subset gives in particular

    a_{j,2,0}=1/binom(n_j,d_j),
    a_{j,2,2}=d_j(n_j-d_j)/binom(n_j,d_j).                 (2)

The second equality counts exchanges of exactly one selected and one unselected coordinate.

## 3. Conditional entropy and curvature

Fix a count vector C. By block independence, the conditional slow patterns in different blocks are independent. In each axis a the remaining lift sign has conditional mean

    v_a(C) = s^{r_a} prod_{j:a(j)=a} m_j(C_j).

The base lift sum_j C_j g_j is determined by C, so its possible J-offset merely translates the residual distribution; translation leaves entropy unchanged. The axis parity variables are conditionally independent, since they depend on disjoint bit sets and independent fast bits. Count recovery makes Y equivalent, as a finite random variable, to the pair (C, axis parity vector). More precisely, for every attainable value of Y its quotient gives C, and subtraction of sum_j C_j g_j gives a unique J-element with its independent-generator coordinates. Conversely these data determine Y.

Let phi(v)=((1+v) log(1+v)+(1-v) log(1-v))/2, with 0 log 0=0. The entropy of a sign of mean v is log 2-phi(v). The chain rule and the independence of the counts give

    H(Y) = sum_j H(Bin(n_j,p)) + e log 2 - D(p),
    D(p) = sum_a E_p phi(v_a(C)).

The elementary power series phi(v)=sum_{ell>=2 even} v^ell/[ell(ell-1)] extends continuously to |v|=1; this follows by integrating the geometric expansion of phi''=1/(1-v^2), or by nonnegative monotone convergence at the endpoints. Hence, using (1) and independence,

    D(p)=sum_a sum_{ell>=2 even}
           s^{r_a ell} prod_{j:a(j)=a}(sum_{u even} a_{j,ell,u}s^u)
           /[ell(ell-1)].                                (3)

Each summand is a nonnegative combination of even powers, including a possible constant. The sum converges uniformly on [-1,1], since each polynomial is bounded there by one and the scalar coefficients sum to log 2. Each partial sum is convex in s, so the limit is convex and remains convex under the affine change s=1-2p. The original entropy of a finite distribution with fixed attainable support is smooth in 0<p<1, where every attainable output has positive mass. Thus (3) implies D''(p)>=0 without requiring termwise differentiation of the infinite series. The same argument applies after removing any selected finite polynomial terms, yielding explicit derivative lower bounds below.

For completeness, binomial entropy has the following self-contained strict margin. For n>=2 put q=1-p and Z~Bin(n-2,p). The binomial entropy is n h_bin(p)-E log binom(n,Bin(n,p)). Differentiating a binomial expectation twice (Pascal's identity, or two successive first differences) yields

    H''(Bin(n,p)) =
       -n/(pq) + n(n-1) E[ log(1+1/(Z+1)) + log(1+1/(n-1-Z)) ].

Use log(1+x)<x and the binomial identity

    E[1/(Z+1)] = (1-q^{n-1})/((n-1)p)

(and its reflected version). This gives

    H''(Bin(n,p)) < -n [q^{n-1}/p + p^{n-1}/q].

For n=1 the same weak inequality is equality by the binary entropy derivative. The asserted bound for H(Y) follows after subtracting the convex deficit. If there are no slow blocks, the pure fast entropy is a sum of log 2-phi(s^{r_a}); each nonzero r_a gives a strictly concave function because its deficit contains the nonzero strictly convex term s^{2r_a}/2. If there are slow blocks their strict binomial margins already imply strict concavity. Continuity extends these claims to the closed bias interval.

## 4. Explicit deficit margin and general sufficient criterion

On axis a let c_a=prod_{j:a(j)=a} binom(n_j,d_j)^{-1} and T_a=sum_{j:a(j)=a} d_j(n_j-d_j). Empty products and sums are one and zero. By (2), the ell=2 term in (3) contains

    (c_a/2) [s^{2r_a}+T_a s^{2r_a+2}].

After subtracting these two terms, the remaining series is still convex. Consequently, with derivatives in p, the contribution of axis a obeys

    D_a'' >= 2 c_a [2r_a(2r_a-1) s^{2r_a-2}
                 + T_a(2r_a+2)(2r_a+1) s^{2r_a}],

where the first term is omitted when r_a=0. Thus with any fast bit r_a>=1 the deficit is strictly convex, D_a''>0 off fair, and also at fair for r_a=1. Even with r_a=0, any mixed block 0<d_j<n_j gives D_a''>=4 c_a T_a>0 everywhere. If r_a=0 and there is no mixed block, that axis is deterministic conditional on counts and D_a is constant.

The orbit argument gives a more general, directly testable sufficient criterion for one parity axis. Let Q be any statistic of k independent common-p bits; suppose the conditional lift sign, up to a sign depending only on Q, can be represented for every p by a fixed nonnegative mixture of cube characters chi_A, all with the same parity of |A|, with coefficients summing to one. Then the identical expansion of its even moments proves convexity of E phi(s^r E[sign|Q]) for every r>=0. Any independent concavity proof for H(Q) therefore transfers to full entropy. The criterion requires the exact conditional identity, not merely a Fourier-positive function fitted at fair bias. A permutation group preserving a weighted quotient on every subset and acting transitively on its fibres is one way to establish it: such permutations must preserve each quotient-label class (test singleton subsets), and full fibre transitivity implies count recovery. More general statistics may satisfy the character identity without full fibre transitivity.

## 5. Genuine large fibres and finite cyclic examples

For n_j=3, d_j=1 or 2, the conditional mean has absolute value one at counts zero and three, and 1/3 at counts one and two. Thus for every even ell

    E m_j^ell = 1 - (3/4)(1-3^{-ell})(1-s^2).

With arbitrarily many such blocks on one axis, joint quotient fibres can have size 3^b, and every r>=0 still gives convex deficit, in contrast to the general balanced-double-block threshold. In fact (1) proves the same for arbitrary n_j and any d_j, even exponentially large central binomial fibres.

These are not merely abstract outputs: for one axis take an odd integer L>=prod_j(n_j+1), use the cyclic group C_L x C2, and choose quotient labels g_j=(prod_{i<j}(n_i+1),0). The mixed-radix encoding recovers each count exactly because its total lies in [0,prod_j(n_j+1)-1], before reduction modulo L. Choose any odd-lift pattern in each block. This provides unbounded finite cyclic group sizes with genuine inhomogeneous lifts and unbounded fibre multiplicity. For several axes replace C2 by (C2)^e. The condition differs from A50's separated balanced-trade blocks, where the quotient may identify distinct count vectors of unequal quotient-label classes.

## 6. Reproduction, scope and next step

[ParityOrbit32.lean](../sims/ParityOrbit32.lean) kernel-checks nine declarations: binary-mask parity and dot-product additivity, the equality of parity and weight modulo two, iteration, and even-weight XOR of an even number of masks of a common parity. Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true; only standard Lean axioms reported. Exact local blob 323ffa47545fbf60edfc3c692c62aa2ff63635bb. This is the discrete algebraic core, not a fully formalized analytic entropy proof.

[parity_orbit32.py](../sims/parity_orbit32.py) independently evaluates the conditional moments from hypergeometric sums and from integer XOR-convolution coefficients, using Fraction arithmetic. It checks all block sizes 1..8, every d, ell=2,4,6,8, eight rational biases including endpoints and reflection; 1,408 exact one-block moment comparisons, 44 low-coefficient pairs, and 3,375 three-block/noise moments PASS. Local blob cc2e1f9739a939d3dae627f5b373e235f9f00311.

The result gives an all-bias full-entropy theorem (including no fast bits) in a recovered-count class with arbitrary quotient multiplicity. It does not claim convex deficit for arbitrary balanced fibres, all triple quotient fibres, or correlated multi-axis lifts within a single block. For an elementary 2-group of rank >1 with arbitrary shared-block lift directions, the scalar Shannon expansion has mixed signs, so the separate-axis proof cannot simply be asserted there. The next question is whether a different information decomposition or a direct curvature inequality covers these correlated parity axes or genuinely non-permutation triple quotient fibres. No original solution count changes. Independent review and scoped external priority remain open.
