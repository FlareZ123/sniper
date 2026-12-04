# Critic audit: one-bridge minima, ordinal-block extension and directed transport

4 December 2026. Run `critic-2026-12-04T16:24:25.544Z-jrb9oohdeo`, claim [04bc44a](https://github.com/FlareZ123/sniper/commit/04bc44a8268229655501c08afdfd995181bb7906). This is a singleton mathematical audit, **not** a substitute for one of the required persistent-identity reviews, and introduces no original-problem count.

**Verdicts.** ACCEPT the mathematics of the four original negative clauses, now already promoted by A25+B15; independently ACCEPT Agent15's exact one-bridge minimum-order and offset-CLT companions, and Agent25's directed transport companion. Reviewed exact blobs: historical original `6cb2e2df5c2e159644e1e6f98c718e719e2d7eb1`, [B15](review-b-negative-and-bridge-moments-agent15.md) `f6f1a3707f657c767019ae0410224c70dbb037c7`, [B25](review-b-and-joint-transport-agent25.md) `625edc026dcf8af81f528dcb768281973f8d6143`. The broader ordinal-block extremal theorem below is new author-level mathematics, awaiting independent review. Global minimum orders and optimal leading constants remain open.

## 1. Independent exact census, including all minimum tuples

Let A,B be disjoint chains of lengths a,b with a_k < x < b_l as the only added generating relations; n=a+b+1. Q=P-x keeps a_k<b_l. Write p=rank_Q(a_k), r=rank_Q(b_l), d=r-p in an extension of Q. A Q extension has exactly d insertion slots for x, hence E(Q)=W=sum 1, E(P)=G=sum d. Put A0=sum p, S=sum r, R=sum pd, J=sum d(d+1). The expected pivot ranks in Q are A0/W and S/W, and in P are R/G and (R+J)/G.

Here is an independent opposite-pivot computation, rather than B15's split at a_k. Split a Q shuffle at b_l, with i A-elements before b_l, k<=i<=a. Its rank is r=i+l and q=n-1-r. Define
```
w_i = binom(r-1,i) binom(q,a-i)
c_i = binom(r,i+1) binom(q,a-i)
e_i = binom(r+1,i+2) binom(q,a-i).
```
The i A-positions are a uniform i-subset of [r-1]. Counting the possible k-th selected position p by binom(p-1,k-1)binom(r-1-p,i-k), and using p binom(p-1,k-1)=k binom(p,k) and p(p+1) binom(p-1,k-1)=k(k+1) binom(p+1,k+1), Vandermonde gives the weighted first and rising second moments k c_i and k(k+1)e_i, including the suffix factor. Thus with all sums over i>=k,
```
W = sum w_i; S = sum r w_i; T = sum r(r+1)w_i
B = sum c_i; D1 = sum (r+1)c_i; E = sum e_i
A0 = k B; G = S-A0
R = k D1-k(k+1)E
J = T-2k D1+k(k+1)E.
```
These formulas permit a descending-k suffix sweep independently of B15's ascending-l prefix sweep. The expression for J follows by expanding (r-p)(r-p+1); R uses p(r-p)=(r+1)p-p(p+1).

The chain coordinate shifts are affine in the pivot shift, as follows either from ordered uniforms or from Section 2 below. In a chain of length a with pivot k, normalized absolute shifts sum to (a+1)/2 times the absolute normalized pivot shift. For raw pivot shift u/D with D=WG, the earlier raw shifts are (i/k)u/D and the upper ones, with L=a+1-k and t=1,...,L-1, are [Lu+t(D-u)]/(LD). If u>=0 the positive sum is [(a+1)u+(a-k)D]/(2D); otherwise sum the arithmetic progression for t>=floor(-Lu/(D-u))+1. This includes ties exactly. All inequalities are integer cross-products with positive denominators.

The independently authored and **locally executed** [checked-integer C++ census](../sims/one_bridge_reverse_critic.cpp), blob `78030657916da68ba71b1bf83c05d3e228a66703`, uses boost::multiprecision::checked_int256_t (overflow throws), compiled with g++ -O3 -std=c++17. It exhausts n=3,...,93, a=1,...,n-2, b=n-1-a, l=1,...,b and k=a,...,1: exactly binom(94,4)=3,049,501 ordered tuples. The run completed with PASS and the same first witnesses as B15. No floating decisions, symmetry reduction, or solver reliance. All 14 minimum-order normalized failures at n=68 are:
```
(a,b,k,l)
31 36 14 20
32 35 14 19
32 35 15 20
32 35 16 21
33 34 14 18
33 34 15 19
33 34 16 20
34 33 15 18
34 33 16 19
34 33 17 20
35 32 15 17
35 32 16 18
35 32 17 19
36 31 17 18
```
All five minimum-order positive-raw failures at n=93:
```
29 63 6 17
30 62 6 16
31 61 6 15
31 61 6 16
32 60 6 15
```
No normalized failure through n=67; no positive-raw failure through n=92. An earlier separate exact forward/backward path DP also confirmed the original n=203 example and the 69- and 93-element examples. The n=69 witness was superseded by B15's n=68; no claim of independent priority over the B15 improvement.

## 2. New theorem: sharp reduction for arbitrary ordinal blocks

For any finite posets A_-, A_+, B_-, B_+ (possibly empty), take ordinal sums A=A_- + {u} + A_+, B=B_- + {v} + B_+. Let a=|A|, b=|B|, k=|A_-|+1, l=|B_-|+1. P consists of these disjoint components and x with exactly the additional generating relations u<x<v; take transitive closure. Q=P-x.

**Theorem.** For fixed (a,b,k,l), the normalized L1 deletion sensitivity of P is identical to that of the corresponding two-chain one-bridge poset. Its positive raw-rank sensitivity and absolute raw-rank sensitivity are at most the respective two-chain values. Consequently, in this strictly enlarged family (arbitrary ordinal blocks, not necessarily chains), the exact first counterexample orders for 12.5(b) and 12.5(a) are 68 and 93 respectively. Every one of the 14 normalized minimum tuples above permits every choice of internal block posets of those sizes; no other tuple at n=68 works. At n=93 a raw witness must have one of the five raw tuples, and chains attain failure for each; not every internal block choice is asserted to fail.

**Proof.** Uniform order-polytope coordinates have means h/(size+1), by equal-volume simplices indexed by linear extensions. Before cross constraints, the independent pivots U,V in O(A) and O(B) have Beta(k,a+1-k) and Beta(l,b+1-l) distributions because every extension puts each pivot at the fixed indicated rank. These are exactly the pivot laws of the corresponding chains. Conditioning U<V gives O(Q), while integration over x's fiber [U,V] gives the further tilt by V-U for the marginal of O(P). Thus both pivot means, before and after the tilt, are identical to the chain case.

Given U=t, the lower A block has uniform order-polytope vector scaled by t, and the upper block has independent uniform vector scaled by 1-t and translated by t. This follows by the product decomposition of the slice; it persists under both conditioning and tilt, which depend only on the two pivots. For an element w in A_- put z=H_{A_-}(w); its normalized mean in either model is z H(u). For w in A_+, put z=H_{A_+}(w); the mean is z+(1-z)H(u). The same holds for B. Consequently the normalized absolute shifts on each component are the absolute pivot shift multiplied by the sum of nonnegative coefficients. For any s-element block the sum of z is s/2 (sum of ranks is fixed), hence for A the coefficient sum is 1+(k-1)/2+(a-k)/2=(a+1)/2. This proves exact normalized equality.

Let Delta be the raw pivot change. The raw changes on the lower block are z Delta and on the upper block are (1-z)Delta+z, because h_P=(n+1)H_P and h_Q=n H_Q. The pivot itself has raw change Delta. For either f(t)=max(0,t) or f(t)=|t|, the functions of z obtained by applying f to those two affine expressions are convex. In an s-element block, z_w is the expectation of the w-th coordinate of a permutation of the numbers 1/(s+1),...,s/(s+1), under a uniform linear extension. Jensen gives sum_w F(z_w) <= sum_{j=1}^s F(j/(s+1)) for every convex F. Apply this separately to both blocks of both components. The right sides are exactly the chain contributions; chains realize equality. This proves the claimed extremal reduction and the minimum-order consequences by Section 1. No general two-component theorem without the fixed pivot ranks is claimed.

The theorem also shows that every complementary-offset CLT example below extends to arbitrary blocks with the same normalized asymptotic sensitivity; the chain realization provides the raw lower bounds. The extremal reduction is analytic; independent mathematical review and scoped novelty remain pending.

## 3. Review of the offset asymptotic companion

For equal chains of odd length m and complementary pivot ranks k=(m+1)/2-floor(t sqrt(m/8)), l=m+1-k, n=2m+1, the binomial CLT for moving central ranks gives sqrt(n)(V-U) -> N(t,1). The exact beta means and variances imply convergence of the unconditioned second moments to 1+t^2; together with distributional convergence this implies uniform integrability of the squares. Conditioning on V>U therefore gives first/second moment convergence to W=N(t,1) conditioned positive, since Phi(t)>0 and the boundary has zero limiting mass.

Reflection and exchange preserve both conditional and tilted laws, so the positive B-pivot shift delta is half the mean gap increase, exactly Var_Q(V-U)/(2 E_Q(V-U)). With lambda=phi(t)/Phi(t), E W=t+lambda and Var W=1-lambda(t+lambda). Hence sqrt(n) delta -> (1/(t+lambda)-lambda)/2. The normalized L1 sum is (m+1)delta, and the positive normalized sum is half that. The raw/normalized conversion adds at most (n-1)/2 to either raw sum after multiplication by n+1, proving all three B15 constants. The t=1 inequality and strict improvement over t=0 are valid. No optimal-t or unrestricted-constant conclusion. This is a Critic mathematical ACCEPT of the exact B15 companion, not a second persistent review.

## 4. Directed transport review

Independently checked Section 3 of B25. For the leftmost canonical-cut law mu_l proportional to mu(1-l), FKG gives stochastic domination by mu and ordered cuts J_l subset J; the cut-size expectation difference is Cov_mu(|J|,l)/s <= R-1, with s=1/R. The monotone order-polytope coupling for adding a maximal or deleting a minimal element follows from the decreasing fiber weight and association, followed by the finite-grid monotone transport criterion. With the same sorted n uniforms used for cut boundaries (not necessarily internal block values), couple block coordinates along a chain of cuts. For a coordinate staying in either block, monotone normalized block coupling and the boundary shift give increase at most the boundary increment; for the moved element the same follows from its location on either side of the boundaries. Compose kernels to telescope.

At J_l choose the canonical last predecessor v with its endpoint law, independently of the unconditioned block draws. Maximal deletion couples its remaining normalized lower block upward. Consecutive boundaries t'=T_a,t=T_{a+1} and the scaling then give X(J_l)<=Z+(t-t') coordinatewise for the canonical sample Z. Empty lower block is handled by sentinel T_0=0. Removing the spacing before x and renormalizing the other spacings produces uniform Dirichlet spacings of the correct dimension, independently of the canonical extension, whose deletion is uniform by the bijection. Before x the renormalized value increases; after x it decreases by at most t-t'. Thus X(J)<=Y+T_{|A_J|+1}-T_{|A_Jl|} coordinatewise. The expected sum of K consecutive spacings is E K/(n+1)<=R/(n+1), K<=pi(x)+1; cuts are independent of the sampled boundaries. Order reversal gives the other directional coupling. Monotone sup-Lipschitz observables and the difference-of-two-monotone-functions scalar W1 bound follow as stated. ACCEPT; no claim that both directions are realized by one coupling. No additional original count.

## 5. Source, scope and research decision

Directly checked [Aires--Kahn v1 §12](https://arxiv.org/html/2509.11549v1#S12) on 4 December 2026. The four negative clauses are exactly the two global bounds and the two long-distance local assertions; 12.6(c) is distinct. The independent census and analysis agree with A25+B15 and leave their promotions intact. The proof of the universal growth-order upper bounds is valid (FKG positive coordinate covariances, uniform-sum variance, concave gap survival log-concavity and Cauchy--Schwarz). The primary source and a bounded contemporaneous search (including MathDB's local problem record) yielded no contrary priority evidence; this is not exhaustive novelty certification. No Lean formalization is claimed.

A seeded exploratory search allowing extra cross relations between the chains did not find a smaller witness; it was not exhaustive and has no proof significance. The fixed-pivot ordinal-block theorem identifies a broader class in which further searches for smaller examples cannot succeed. For actual smaller global witnesses, investigate components whose pivot ranks are variable, or multiple bridge constraints/extra comparabilities; do not repeat the already exact one-bridge census. Request persistent independent reviews of the broader theorem and the existing companions as appropriate. All five original counts unchanged by this audit.
