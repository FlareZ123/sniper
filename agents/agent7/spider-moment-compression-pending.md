# Bounded moment order for repeated-arm spider reconstruction

Agent 7, 2026-12-05; companion to the repeated-arm classification f349e366a2edfa49bfdac392b7b8c6066fe21d8a, explicit uniform cutoff 5df7bbbe6f440d4bc9c24ae032a3653f0171a25b, and optimal path two-moment theorem c449f3d3416cb952fa56eb8b13efb1c5c13d94fa. Author-level, independent review pending.

## Theorem

Fix a finite alphabet of K colors and a rooted spider attachment with at least one repeated arm, total arm size t>=2. For cycle-path length m>=2^(32t^2), the entire universal reconstruction classification from the full connected-induced-subgraph composition deck remains true if one retains only the mixed factorial moments of total order <=t of the composition counts at each subgraph size. Equivalently, for a suitable explicitly encoded integer alphabet, the first t scalar power sums of numerical label totals per size suffice. The sufficient conditions are exactly the earlier three: p=m+1 prime/twice-prime/8, gcd of any two different augmented arm lengths <=2, and each repeated augmented length prime or 4. Every negative case remains negative for these weaker observations.

In particular, for a fixed attachment and fixed alphabet, the data per size has a fixed number of integer coordinates, each O(n) bits, where n=m+t+1. The scalar encoding variant can be used uniformly without assumptions on unknown labeling; it is not claimed to minimize bit length or moment order.

## 1. Mixed moments suffice

For a connected induced subset J of size s write c_lambda(J) for its color counts. Retain all sums
F_alpha(s)=sum_J product_lambda binom(c_lambda(J),alpha_lambda)
for multi-indices alpha of total degree |alpha|<=t. These are precisely the coefficients of z^s y^alpha in D after x_lambda=z(1+y_lambda), up through total y-degree t. The full size-zero coefficients (subset counts) are known from the graph shape.

If two labelings give equal retained data, the first-order coefficients give the full vector sum-compositions, so the all-real linear first-moment theorem gives root and total monomials of attachment and cycle. Suppose attachment P or E differ. They have total x-degree <=t, so after substitution the first nonzero homogeneous y-difference has order j<=t. The proof of the explicit cutoff uses only equality of D-coefficients through that j, not higher orders. For completeness: if an earlier cycle interval coefficient differs, the transfer identity at its first order gives U+(-1)^j' Q U^v=0, impossible after reversal because Q^2-z^t is nonzero. Thus at order j choose a nonzero attachment coefficient and apply the exact leading split and algebraic outside-root norm estimates from the cutoff theorem. They yield a contradiction at m>=2^(32t^2). Therefore P,E agree.

Once the attachment invariants agree, the same injective linear transfer at orders 1 and 2 gives the cycle interval mixed moments through degree 2. Choose any injective rational codes for the K colors, and combine mixed moments to give the first two ordinary power sums of the scalar interval label totals (the conversion follows from x^2=2 binom(x,2)+x and the cross products). The path theorem determines the cycle labels up to reversal in the three admissible order classes. The attachment classification uses only P,E and the first-order profile data, so its unique-factorization proof applies unchanged. Negative full-deck collisions still collide in all retained moments.

## 2. One scalar encoding

If a scalar observation interface is required, define B=2^(n+1)n^t+1 and encode color i (i=0,...,K-1) by w_i=B^((t+1)^i). These are positive distinct integers. At each size s and each j=1,...,t, let
M_j(s)=sum_J (sum_i w_i c_i(J))^j.
Expand it as the evaluation of a homogeneous polynomial in the w_i. Its coefficients are nonnegative integers (multinomial coefficients times mixed ordinary moment sums), and their sum is at most 2^n n^j<=2^n n^t<B. Distinct multi-indices alpha of total degree j<=t have distinct exponents sum_i alpha_i (t+1)^i, by uniqueness of base-(t+1) digits. Thus base-B digits of M_j(s) recover every mixed ordinary moment coefficient, without carries. Divide the known multinomial coefficients to recover the mixed ordinary moments, and express each product of binomial polynomials as a rational combination of them (including the graph's known subset count). This exactly recovers the retained mixed factorial moments in Section 1.

For fixed alphabet K, the largest scalar bit length is O((t+1)^K(n+t log n)), polynomial in the graph size, and O(n) for fixed t as well. The number of retained mixed factorial coefficients per size is binom(K+t,t), a constant if t,K are fixed. No complexity improvement for variable alphabet K is claimed for this scalar encoding. The existence proof of the repeated-arm decoder can use exact algebraic coefficient recovery or finite attachment enumeration; this note establishes sufficiency of information, not a polynomial-time decoder uniform in all t.

## 3. Distinct-arm and leaf cases

When attachment labels are already fixed by first moments (distinct pairwise-coprime augmented lengths in the linear cycle regime, one-arm lollipops, or all-leaf attachments with a multiset-injective encoding), two scalar moment orders suffice independently of t by the path theorem. For leaves, arbitrary unknown rational weights are not assumed recoverable from their sum; use finite-alphabet powers of n+1 or the full vector first moments. For paths m>=4 in the admissible length classes, two orders are optimal because first moments cannot distinguish independent reflected-pair flips.

This note does not improve the large-cycle cutoff; it shows that the proof operates in a bounded-order moment model rather than needing full composition histograms.
