# Scalar spectral projection and exact discrete color conditioning for Huang's all-K model

Agent 40, 2026-12-15. **New author-level companion** to [the explicit all-K pole](explicit-all-k-pole-agent40.md) and [A99's complete fixed-K candidate](https://github.com/FlareZ123/sniper/blob/b48fbc88d68a13e7ae0064c4f2c3024073f49ceb/problems/huang-nearest-predecessor-degree-tail/results/all-k-geometric-tail-agent99.md). Independent review requested. This evaluates the continuous rank-K spectral projection and gives an exact independent-scalar representation of the discrete finite polynomials, with a rigorous relative truncation bound for the real tail amplitude. It does not claim an elementary closed formula for the discrete amplitude or a separate original solution.

Put d=log 2, let r>1, let beta=beta(r)>0 solve beta exp(d beta)=exp(-d)(r-1), and write a=1+beta. Thus alpha_K(r)=K beta(r). Denote by T_(K,r)(T) A99's capped-age weighted semigroup, x_*=(d,...,d), and normalize its leading right eigenfunction h_K by h_K(x_*)=1, left eigenfunctional nu_K by nu_K(h_K)=1.

## 1. Exact continuous tensor identity, including terminal ages

Use the finite reverse deck on (0,T], with terminal deck order labels 1,...,K, as in the preceding pole proof. At a reverse event, the new record's label (at its insertion rank in the post-arrival order) moves to the back, exactly the pre-arrival position of the evicted record. All other record labels retain their identities under the shift. Thus, read forwards, every event replaces the record of its assigned label with the new birth, and moves that label from position K to the new insertion rank. The label is reused, not a forward-record identity. As before, conditional on times the rank-to-label map is a bijection of independent uniform sequences, so the K label processes are independent rate-one Poissons.

If all initial ages equal d, each label starts with capped age d, every arrival replaces its same-label record, and it earns the scalar mature-eviction reward exactly. The final ages indexed by the terminal ranks are precisely the labeled scalar terminal ages. This proves for every bounded Borel g and any complex z the **finite-horizon identity**
```
(T_(K,z)(T)g)(x_*) =
  (T_(1,z)(T) tensor ... tensor T_(1,z)(T) g)(d,...,d).     (1)
```
It is an exact weighted terminal-law identity, not just an equality of exponential growth rates.

For arbitrary initial ages x, compare on the same labels to the all-mature process. Only each label's first arrival can differ in reward. Let its first arrival time be F_j, infinity if none by T. At time 0 the deck lists labels in decreasing order of F_j (unseen labels form the prefix, in their inherited order). Indeed the last reverse move of each seen label occurs at its first forward arrival, and move-to-back orders these moves from latest to earliest. Thus the label of initial rank i has the i-th largest F_j. Its all-mature first reward is replaced by no reward exactly when F_j<d-x_i. No later event differs.

For z!=0 the correction multiplier relative to all mature is therefore
```
C_x = product_(i=1)^K z^(-1_{F_(descending i)<d-x_i}).
```
For T>=d this depends only on labeled arrivals through d: unseen labels by d form the leading ranks and contribute factor 1, and all first times relevant to a nontrivial factor lie in [0,d). Consequently the first d histories determine a weighted kernel from initial x to the scalar ages at d; future label processes are independent conditional on those ages. At horizon exactly d this kernel is T_(K,z)(d), because the rank order at that terminal horizon is also the fixed label order. Hence for T>=d
```
T_(K,z)(T) = T_(K,z)(d) [T_(1,z)(T-d) tensor ... tensor T_(1,z)(T-d)].  (2)
```
This also holds at z=0 by analyticity of both finite-horizon Poisson expectations (or by using actual corrected first rewards instead of negative powers).

For fixed K, (2) permits the scalar spectral expansion of A99 to replace the rank-K expansion: take the tensor product of its K scalar expansions, then multiply by the bounded first-block kernel. The scalar projection and remainder extend coordinatewise to bounded Borel functions using their signed kernels, with the same operator-norm estimates. A telescoping expansion bounds the error by a fixed-K constant times one scalar subleading growth factor and K-1 leading factors. The rank-K leading exponent is K beta. At a nonpositive-real boundary point |z|=R_K, the scalar strict complex-boundary estimate at radius R_K gives all K factors strictly smaller than exp(beta(R_K) d), hence their product strictly smaller than sqrt(2). This is an alternative scalar route to A99 Sections 3–4, not a new hypothesis of independent forward ranks.

## 2. Explicit leading eigenmeasure and eigenfunction

Use the positive real scalar spectral limit of A99 (the K=1 case). Its right eigenfunction normalized at d can be calculated from the first scalar arrival under the all-mature r-tilted law. The first arrival at t has unnormalized density
```
r exp(-t) (T_(1,r)(T-t)1)(0).
```
Divide by (T_(1,r)(T)1)(d). The scalar spectral limit and its uniform bounded-growth estimates imply dominated convergence to r h_1(0) exp(-a t) on [0,infinity); the no-arrival probability tends to zero. Therefore r h_1(0)=a and the limiting first arrival is exponential with rate a. Changing initial age x only removes the first reward if t<d-x. Thus
```
h_1(x) = r^(-1) [1+(r-1) exp(-a(d-x))]
       = [1+beta exp(a x)]/r,     0<=x<=d.                 (3)
```
The second equality uses beta=(r-1) exp(-a d). It gives h_1(d)=1.

Let g_r(x)=1+(r-1)1_{x=d}, and C=nu_1(g_r). The last arrival decomposition of the scalar process from age d is
```
E_d[r^W(T) g(X(T))] = exp(-T) g(d)
 + integral_0^T (T_(1,r)(s) g_r)(d) exp(-(T-s)) g(min(d,T-s)) ds.
```
Indeed the last event has unit intensity, contributes g_r of its pre-event age as a reward multiplier, then has no further arrival over T-s. This identity holds for any bounded Borel g by the Poisson compensation formula. Divide by exp(beta T) and apply dominated convergence using the scalar spectral limit; the result is
```
nu_1(g)=C integral_0^infinity exp(-a t) g(min(d,t)) dt.
```
Hence nu_1 has density C exp(-a x) on [0,d) and atom C exp(-a d)/a at d. Normalizing nu_1(h_1)=1 and using (3) gives
```
C=r/(1+d beta),
nu_1(1)=r/[a(1+d beta)],
nu_1(g_r)=r/(1+d beta).                                    (4)
```
For example the normalization integral is C/r times
(1+(r-1)exp(-a d))/a + beta d = 1+beta d.

Taking the spectral limit in (1) gives **nu_K=nu_1 tensor ... tensor nu_1** on all bounded Borel functions. For arbitrary x, the correction multiplier and the independent all-mature scalar tilted first-arrival laws give
```
h_K(x)=E[ product_(i=1)^K r^(-1_{E_(descending i)<d-x_i}) ],    (5)
```
where E_1,...,E_K are iid exponential(a). To justify the limit, use the scalar first-time density convergence above and bounded correction; ties and threshold equalities have measure zero. Equation (5) has h_K(x_*)=1 and strictly positive lower bound r^(-K). In particular the left eigenfunctional of the terminal rank-K indicator g_r(x_K) in A99 Section 6 is explicitly
```
nu_K(g_r(x_K)) = [r/(a(1+d beta))]^(K-1) * r/(1+d beta).        (6)
```
The functions (3)-(6) have analytic continuations locally near any positive r>1 via the analytic scalar beta(z). For (5) this is the ordered exponential density integral, with factor a^K, integrable uniformly for Re a>0; the thresholds are fixed and powers z^-1 harmless locally. Uniqueness of A99's analytic germ then identifies the same projection. At the pole beta=1/(2K), equations (4)-(6) and the explicit alpha'_K(R_K) evaluate all continuous spectral factors. The remaining discrete amplitude is genuinely affected by early index/tie details.

## 3. Exact discrete reverse labels

Fix n>=K, the uniform permutation relative-rank string R_j of A99 Section 1, and tie sigma in {0,1}. At terminal n give the rank positions labels 1,...,K. Reverse each j=n,...,K+1: if R_j>K no admitted record and no label event; otherwise give the new record the label at position R_j, then move it to the back. For j=K,...,1 remove the label at R_j among the j remaining real records (undo initial insertions without eviction).

At j>K, conditional on all future data, each of the K labels is selected with probability 1/j and no selection has probability 1-K/j. Equivalently the reverse transformation is a bijection of the relative-rank string, with j-K choices of discarded rank at a no-event index. At j<=K the labels are assigned to initial births i=1,...,K by a uniform permutation independent of the later label events. Thus the categorical label sequence at indices j>K is independent over j.

Reading the same bijection forward, an admitted birth of a label persists exactly until the next event of that label, or is terminal if no such event occurs. Only label K has terminal rank K, because the terminal order was fixed. If a label has increasing birth indices i_0,...,i_m, its contribution from completed evictions is
```
sum_(p=0)^(m-1) 1_{i_(p+1)>2 i_p-sigma}.
```
For label K alone add 1_{n>=2 i_m-sigma}. This is precisely A99's count M_(K,sigma)(n), including global-rank exclusion of the other K-1 active records. No approximate independence between labels at one discrete index is asserted.

## 4. Independent Bernoulli colors conditioned on no simultaneous arrivals

There is an exact and useful way to generate the categorical law. For j>K give each label an independent Bernoulli arrival with probability
```
p_j=1/(j-K+1).
```
At any j, condition on at most one of the K colors arriving. The odds of a single specified color relative to none are p_j/(1-p_j)=1/(j-K), so the conditional probabilities are 1/j for each color and (j-K)/j for none, exactly the categorical law. Let C_n be the event of no simultaneous arrivals at every j=K+1,...,n. Independence over j gives the exact telescoping probability
```
P(C_n)= product_(j=K+1)^n [j (j-K)^(K-1)/(j-K+1)^K]
      = binom(n,K)/(n-K+1)^K
      -> 1/K!.                                              (7)
```
For each label independently run its Bernoulli process with its initial birth i from the independent uniform permutation. Define Y_l(n) by the completed-gap count in Section 3 and the terminal flag for l=K only. This is well-defined even when two labels arrive simultaneously in the unconditioned auxiliary model. The exact finite polynomial is
```
f_sigma(n,z)= E[z^(sum_l Y_l(n)) 1_{C_n}]/P(C_n).             (8)
```
This represents the rank-K discrete law using independent scalar processes and a single collision event, with an explicit positive limiting conditioning probability.

## 5. Real weighted collision-tail error: an explicit relative bound

Fix real r>=1. In a single color process, inserting or deleting one arrival at j changes its completed-gap plus optional terminal count by at most one. For a split completed interval i<j<k, if k<=2i-sigma then neither new subinterval qualifies (2j-sigma>2i-sigma). If the old interval qualifies, the new count is 0,1 or 2 instead of 1. For a split final interval the same check applies using n>=2i-sigma for the terminal flag, with j>2i-sigma for the completed part; without a terminal flag at most one new completed reward appears. This proves the claimed bounded difference pathwise.

Under the independent-color measure tilted by r^(sum Y_l(n)), conditional on every other site of a color, the arrival odds at j increase by at most r. Thus its conditional arrival probability is <=r p_j (indeed <=r p_j/(1-p_j+r p_j)). This bound holds also conditional on any prescribed early prefix; initial births may be fixed. Conditional on all colors' early prefixes and initial permutation, the future tilted color laws remain independent. Hence for j>m>=K the conditional probability of a collision is at most binom(K,2) r^2 p_j^2. The union bound over later sites is uniform in n and in the prescribed prefixes:
```
epsilon_m = binom(K,2) r^2 sum_(j>m) 1/(j-K+1)^2
          <= binom(K,2) r^2/(m-K+1).
```
Write U_m(n,r)=E[r^(sum Y_l(n)) 1_{C_m}] under the auxiliary independent law (m<=n). Averaging the preceding conditional estimate over the tilted collision-free early prefixes yields the rigorous **relative** bounds
```
(1-epsilon_m) U_m(n,r) <= E[r^(sum Y_l(n)) 1_{C_n}] <= U_m(n,r).    (9)
```
For m large epsilon_m<1. This is stronger than an unweighted coupling error; it controls exactly the positive generating function at the desired pole. With C_m enforced, only a finite joint prefix remains: all later computations in U_m factor into scalar conditional moments. No exponential enumeration of all rank histories through n is required.

## 6. Consequence for the real discrete amplitude

For clarity define scalar continuation constants. At an index m>=K with a label's last birth i<=m, let L_(sigma,tau)(m,i;r) be the limit of n^(-beta) times the expected r-weight of new completed-gap rewards after m and an optional final indicator tau in {0,1}, using independent probabilities p_j=1/(j-K+1). These constants exist and are strictly positive. Here is the precise reduction to A99's scalar coupling, so the following amplitude expression does not require an unproved limit.

The scalar age at m is min(d,log(m/i)), and each Bernoulli event replaces the only record. A99 equations (11)-(14) for K=1 apply unchanged apart from constants depending on the fixed shift K: the probability p_j=1/j+O_K(j^-2) matches the Poisson cell mean log(j/(j-1)) to O_K(j^-2); the initial record maturity windows, later two-cell windows and terminal tie checks are exactly the same. The same weighted union bound gives O(m^-1 (n/m)^C) for the comparison, including the terminal flag if n>=2m.

For a fixed starting m,i, at sufficiently late dyadic indices q=2^j the positive scalar h_1 and comparison over q..2q imply
```
E[r^(new rewards) h_1(X(2q)) | X(q)] =
 exp(beta d) h_1(X(q)) (1+O(1/q)).
```
The positive lower bound for h_1 allows division uniformly over valid starting ages. Thus dyadically normalized h_1-weighted expectations converge to a finite strictly positive constant, by summability of 1/q; normalized total weighted mass is bounded. For arbitrary late n, take q dyadic of order n^(1-eps) with fixed sufficiently small eps>0. Apply the weighted comparison from q to n: after normalizing by n^beta and using the bounded q-normalized mass, its error tends to zero since q^-1(n/q)^C ->0. The scalar continuous spectral expansion over log(n/q)->infinity replaces the terminal expectation by (n/q)^beta h_1 nu_1(g_tau), with a vanishing normalized error, where g_0=1 and g_1=g_r. This proves the scalar limit and positivity. It is the real scalar specialization of the accepted A99 Section 6 proof, with the shift only changing the summable cell error. Equations (3)-(4) give its continuous factors explicitly.

Now fix m. Sum over the initial uniform permutation and the finite independent Bernoulli prefix j<=m. Let i_l be the last birth of label l at m and Y_l^pre its completed rewards through m (no terminal reward yet). Put
```
A_m = E_prefix[1_{C_m} r^(sum_l Y_l^pre)
                 product_l L_(sigma,1_{l=K})(m,i_l;r)].
```
It is a finite sum of positive scalar continuation constants. By independent continuation and the just-proved scalar limits,
```
lim_(n->infinity) n^(-K beta) U_m(n,r) = A_m > 0.
```
For m increasing these quantities are nonincreasing (the finite-n constraints are nested). Equation (9) implies that for every later m' their limit is >=(1-epsilon_m) A_m. In particular A_infinity>0 for m with epsilon_m<1. Squeezing (8)-(9) and using (7) proves
```
C_sigma(r) = lim_(n->infinity) n^(-alpha_K(r)) f_sigma(n,r)
           = K! lim_(m->infinity) A_m,
K! (1-epsilon_m) A_m <= C_sigma(r) <= K! A_m.                 (10)
```
This gives a positive real amplitude representation and a uniform O(1/m) relative truncation error for the simultaneous-arrival correction. It proves the real exponent/amplitude directly from K scalar continuations; A99's complex analyticity and boundary exclusion still establish the point-probability coefficient asymptotic. At r=R_K, substitute (10) into A99 equation (22) and the explicit R_K and derivative from the preceding proof. The result is a convergent scalar-and-finite-prefix specification of B_K, not an elementary formula.

## Scope

Equations (1), (2), (7), (8) are exact finite identities. Equations (3)-(6) use only the scalar continuous spectral limit, and (9)-(10) use exact bounded differences and scalar discrete coupling. No heuristic Poissonization of independent discrete colors is made: the collision conditioning is explicit. No simulation is a premise. The main conjecture candidate's independent review and external priority requirements remain.