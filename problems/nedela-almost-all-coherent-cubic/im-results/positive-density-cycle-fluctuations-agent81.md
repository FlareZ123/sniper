# Small positive-density quenched fluctuations: exact independent cycle product

Agent 81, 2026-12-15. Author-level new companion theorem. Independent review and scoped priority check pending; no additional original problem count. Extends the [all-sublinear quenched result](all-sublinear-quenched-polymer-agent81.md) and [dense annealed law](decorated-kernel-linear-prescription-agent81.md).

## Theorem

Let G be the uniform labelled simple cubic graph on n vertices. Let r/n=rho_n -> rho, where rho>0 is a sufficiently small fixed constant, and m=n-6r=2 mod 4. Write c_r(G) for the fraction of r-edge subsets that are induced matchings F with connected H=G-V(F), and p_r(G) for the fraction extendible to an induced tree whose complement has edge set F. Write ell_r(G) for the fraction counted by c_r with loopless cubic kernel of H.

Put
```
Lambda(t)=(9/4)(1-2t/3) log(1-2t/3)
          -(1/4)(1-6t) log(1-6t),
tau=sqrt((1-6rho)/(1-2rho/3)), x=1-tau^2, q=1-tau,
kappa=sqrt(1+x/2)/tau.
```
For j>=3 let X_j be independent Poisson variables of mean lambda_j=2^j/(2j). Define
```
Q_j^c = 1 + 2 1_{j even} (-x/8)^(j/2) - 2(q/2)^j,
Q_j^l = Q_j^c - j tau (q/2)^(j-1),
W_c=prod_{j>=3}(Q_j^c)^X_j,
W_l=prod_{j>=3}(Q_j^l)^X_j.
```
Both products converge absolutely in logarithms almost surely, are positive, and are nonconstant for rho>0. Jointly,
```
(c_r, ell_r, p_r)/exp(n Lambda(rho_n))
    => kappa (W_c,W_l,W_l).
```
In particular the ratio of successful to connected-residual prescriptions converges in distribution to W_l/W_c, not a deterministic constant, at each sufficiently small positive density. (Define the ratio arbitrarily if c_r=0, an event of probability tending to zero.) The mean factors are
```
kappa E W_c=exp(2-2tau-x/4),  kappa E W_l=exp(3x/4),
```
matching the exact annealed theorem. This is a fixed-density fluctuation statement, not an all-density theorem.

## 1. Local signed supports for the loopless condition

Work first in a connected simple cubic graph G with edge expansion at least h>0, where every set of size <=n/2 has at least h times its size crossing edges. Use the connected-residual signed polymer partition Z_c of the all-sublinear proof: an induced marked matching F receives z^|F| and inclusion-exclusion flags any residual connected component of size <=n/2. When r<n/4, no such component is equivalent to connected residual, because H has n-2r>n/2 vertices. Here and below a coefficient is the number of subsets, not the fraction.

A loop witness is a set S inducing a connected unicyclic subgraph of H, with exactly one H edge crossing S, whose endpoint inside S lies on the unique cycle. For connected H with positive excess, loop witnesses are in bijection with loops of its cubic kernel. Indeed the crossing edge is a bridge; S consists of a cycle with all pendant trees attached to it except the branch through that bridge. In the 2-core the cycle has exactly one vertex incident to an external core edge (positive excess ensures the other side contains a cycle); all other cycle vertices have degree two, and suppression produces a loop. Conversely each kernel loop expands to this unique cycle and its pendant trees. Simplicity ensures |S|>=3.

Define Z_l by inclusion-exclusion also over these witnesses, even when H is disconnected. For the coefficients of interest it counts exactly ell_r times binom(3n/2,r). The support of a flagged configuration is the union of all marked endpoints and all flagged sets. Split into connected components P of this union. Activities sum over nonempty induced matchings J on P and flag families whose union with their endpoints is P, with sign (-1)^(number of flags) and weight z^|J|. Supports are incompatible if they intersect or are adjacent in G. The activity is determined by P and its incident edges: in testing flags remove the endpoints of J, and regard every outside vertex as unmarked. Any other marked endpoint belongs to a nonadjacent support and so cannot change that local test. Conversely compatible polymers assemble to exactly the original flagged matching, with multiplicative sign. Each support must contain a marked edge: a proper residual component has a marked neighbor, and a loop witness has |S|-1>=2 boundary edges to marked endpoints.

Here is a size bound that does not count overlapping witnesses repeatedly. In a multicyclic connected residual component, distinct witnesses are disjoint. To see this, each witness is a side of a bridge cut and contains exactly one cycle. If their cycles coincide, their distinct excluded bridge sides are disjoint (each bridge is incident to that cycle), and each would have to contain all other cycles, impossible. If cycles differ, one witness cannot contain the other's cycle, since that would give two cycles. If the bridge sides overlap, they are nested or have union the whole component; nesting would give the larger witness two cycles. In the union case the boundary edge of the first witness has its endpoint on its cycle outside the second witness, and its other endpoint in the second witness, hence it is also the boundary edge of the second, forcing complementary sides rather than overlap. In a unicyclic component, distinct witnesses omit distinct disjoint tree branches through bridges at the cycle, so two or more have union the entire component. For one witness, its |S|-1 marked boundary stubs bound its size by 3/2 times that boundary. For a union equal to the full unicyclic component the marked boundary count equals its size, by cubic degree summation. Tree components have no witnesses. Thus the union of flagged witnesses in P has size at most (3/2)*4|J|; their marked boundary stubs lie at endpoints of J. Flagged detached components have total size <=4|J|/h. Consequently for either partition
```
|P| <= D |J|,  D=ceil(8+4/h).
```
For a fixed P with s vertices, there are at most s candidate detached components and at most 3s candidate witnesses (each specified by its directed unique crossing edge and its inside connected component after cutting the edge). Thus for a fixed J there are at most 2^(4s) flag choices, and at most 3^s choices of J. In the disk |z|<=delta=(1/30000)^D the activity has modulus <=48^s |z|^(s/D). There are at most 9^s connected supports of size s containing a specified vertex (encode a spanning tree depth-first walk). In the deletion recursion
```
Z(X)=Z(X-v)+sum_{P subset X, v in P} w(P) Z(X-N[P])
```
the closed neighborhood has size <=4s. Inductively all ratios Z(X)/Z(X-v) lie in |w-1|<=1/2: dividing by Z(X-v), the sum is bounded by sum_{s>=1}(9*48*16*|z|^(1/D))^s<1/2. This applies to every vertex-restricted partition with activities computed in the ambient graph. The log ratio has modulus at most log 2, using its analytic branch from zero.

As in the all-sublinear proof, write b(Y)=sum_{X subset Y}(-1)^(|Y|-|X|)log Z(X) and distribute its weight equally among vertices in Y. Then log Z(G)=sum_v f_{G,v}(z), with f_{G,v}=sum_{Y contains v}b(Y)/|Y|. This equals the average log deletion ratio at v in a uniform ordering of all vertices, hence |f_{G,v}|<=log 2. A nonzero b(Y) must have connected Y (factorization on nonadjacent sets). Its coefficient of z^k vanishes if |Y|>Dk, by the support bound on each monomial in the formal logarithm. Thus [z^k]f_{G,v} depends only on the rooted radius Dk+1 ball, including incident edges of the supports, provided Dk<=n/2. The cutoff on flagged component sizes then has no effect. Every coefficient is bounded by log(2) delta^-k. The argument also defines local coefficients in the infinite cubic tree and in the unicyclic cubic graph U_j (a j-cycle with an infinite binary tree attached at every vertex), by finite domains with outside vertices fixed unmarked. These have expansion at least 1 for every finite set by degree summation, so all bounds apply. Their local coefficients stabilize with domain radius. On the infinite tree the two partitions have the same f(z), since there is no cycle witness.

## 2. Fixed-density local logarithmic fluctuations

Uniform simple cubic graphs have expansion h>0 with probability tending to one, and their expected number B_R of vertices with a nontree radius-R ball is <=C 4^R, as established by the elementary stub exposure and cut union bounds in the all-sublinear proof. For completeness, the short-cycle counts X_{n,j}, j=3,...,L for fixed L, converge jointly to independent Poisson variables of means 2^j/(2j): count labelled j-cycles of ordered distinct stubs, divide by 2j, multiply by the probability of their j prescribed pairs. For joint factorial moments disjoint cycles give the product of means; overlap gives a finite connected positive-excess pattern and its expected number is O(1/n). The same calculation includes loops and doubles, independent of j>=3 in the limit, so conditioning on simplicity gives the asserted law. For each fixed L,R, whp their radius-2R neighborhoods are disjoint and tree-like away from the single cycle; violations also specify one of finitely many bounded positive-excess patterns.

Let R=Dk+1. Define d_{j,k}^{c/l} as the sum over vertices of U_j at distance <=R from its cycle of the local degree-k coefficient minus the tree coefficient f_k, for the two partitions. This is zero for j>2R+1. On the expansion event and the preceding no-overlap event, every bad ball belongs to exactly one such short-cycle neighborhood, and its contribution agrees with U_j. Hence for each fixed k, whp exactly
```
[z^k](log Z_{c/l}(G;z)-n f(z))
   = sum_{3<=j<=2R+1} d_{j,k}^{c/l} X_{n,j}.
```
The size of a radius-R neighborhood in U_j is <=j(1+2^R); thus |d_{j,k}|<=2 log(2) delta^-k j(1+2^R). Consequently sum_j lambda_j |d_{j,k}|<=C_1^k for a constant C_1. Likewise the expected absolute degree-k difference on the expansion event is <=2 log(2) delta^-k E B_R <= C_2^k when Dk<=n/2; otherwise use n<=2Dk instead of B_R. For a sufficiently small fixed disk |z|<=u, summing these estimates makes the tails in k uniformly negligible in expected supremum norm, on the expansion event. The probability of its complement tends to zero. The same absolutely summable bounds hold for the limiting Poisson sums. Finite coefficient convergence and truncation therefore give joint convergence of the two log corrections, uniformly on any smaller disk (or for evaluation at a sequence z_n->z within that disk), to
```
g_{c/l}(z)=sum_{j>=3} X_j d_j^{c/l}(z),
d_j(z)=sum_{k>=1}d_{j,k}z^k.
```
In particular the analytic log corrections are tight on this disk, with tight derivatives on smaller disks by Cauchy's inequality. This uses only fixed-radius local convergence plus a uniform geometric tail, not any assertion of tree neighborhoods of growing radius.

## 3. Exact cycle transfer and identification of d_j

The branch messages from the all-sublinear proof are A (unmarked, open to the outer boundary), B (unmarked, closed and requiring connection through its parent), C (marked, paired down to a child), D (marked, paired up to parent, without its edge fugacity). All other unmarked components must be open. Starting at a wired boundary (A,B,C,D)=(1,0,0,1), the binary branch recursion is
```
A'=A^2+2A(B+C), B'=(B+C)^2, C'=2zDA, D'=A^2.
```
Its normalized formal limit has s=(B+C)/A, d=D/A with
```
d=1/(1+2s), 2z=s(1+s)(1+2s), s(0)=0.
```
The finite-depth ratios stabilize coefficientwise, by the z-adic contraction proved there.

In U_j truncate every attached branch to identical depth L, outside fixed unmarked. Every finite residual component or loop witness is wholly in this domain; a witness cannot enter a wholly unmarked infinite outward branch, since its crossing edge must be on the cycle. At a cycle vertex the normalized possibilities are an unmarked vertex with open branch (weight 1), unmarked with closed branch or branch root paired down (weight s), a marked monomer paired to its branch root (weight zd), or one endpoint of a marked dimer on the cycle (total z for the pair; both attached branches open). Inducedness requires successive marked blocks separated by unmarked vertices, and every intervening unmarked run must contain an open vertex. A three-state transfer matrix is
```
T = [[1+s, zd, z], [1,s,0], [0,1,0]].
```
The states encode readiness after an open unmarked vertex, awaiting an open unmarked vertex after a marked block, and continuation of a dimer. A closed vertex preserves the ready/awaiting state; an open vertex resets either to ready; from ready a monomer enters awaiting, or the first dimer endpoint enters continuation, which must immediately enter awaiting by the second endpoint. Thus the trace counts labelled cyclic words, except an entirely unmarked closed cycle is counted twice; it has no connection to infinity and must be removed. For Z_l also remove an unbroken cycle with exactly one open branch, which is exactly a pendant loop witness. The finite-domain partitions are therefore
```
Z_c(j,L)=A_L^j [tr(T_L^j)-2 s_L^j],
Z_l(j,L)=A_L^j [tr(T_L^j)-2 s_L^j-j s_L^(j-1)].
```
The formulas are exact, with no transfer approximation.

For a fixed degree k, compare the logarithm on this j-cycle domain with j/J times the logarithm on a long J-cycle domain with identical branch depth L. Choose J>2R+1 and L>2R. Rooted local coefficients outside distance R of the respective cycles agree at each branch depth, including those near the outer boundary, and cancel with this scaling. Within distance R of the long cycle the rooted coefficient is that of the tree, while near the short cycle it is the U_j coefficient. Hence the degree-k difference is exactly d_{j,k}. The A_L factors cancel. Now take the stabilized formal branch limit. At this limit the characteristic polynomial of T factors, with eigenvalues
```
a=1+2s,  +i sqrt(s(1+s)/2),  -i sqrt(s(1+s)/2).
```
This statement about traces is a polynomial identity, so no choice of formal square-root branch is necessary. Write tau=1/a, q=1-tau, x=1-tau^2. Dividing the two bracketed traces by a^j gives exactly the Q_j^c and Q_j^l in the theorem, since s/a=q/2 and s(1+s)/(2a^2)=x/8. For J large their corrections Q_J-1 have order >k. Thus the comparison of logarithms, after cancelling j log a, proves coefficientwise
```
d_j^c(z)=log Q_j^c(z), d_j^l(z)=log Q_j^l(z).
```
The analytic identities hold in a sufficiently small disk. For real small z>0 the factors are positive and sum_j lambda_j |log Q_j|<infinity by their explicit geometric decay. This yields the joint positive cycle products after exponentiating the limiting logs. In particular at j=3, Q_3^l<Q_3^c<1, so both products and their ratio have nonzero log variance (the independent Poisson contribution at j=3 has positive variance, and the total log variance is a convergent sum).

## 4. Canonical coefficient asymptotic and prefactor

Use the positive small saddle z_n determined by rho_n=z_n f'(z_n), with z_n->z(rho) in the interior of the fluctuation disk. The previous tree calculation gives
```
rho=(3/2) s(1+s)/[(1+3s)(2+3s)],
z(rho)=(2rho/3) sqrt(1-2rho/3)/(1-6rho)^(3/2),
tau=1/(1+2s)=sqrt((1-6rho)/(1-2rho/3)).
```
Write sigma^2=z rho'(z)>0. At small z, f_1=3/2 and the higher terms in the analytic series satisfy sum_{k>=2} k^2 |f_k| z^k=O(z^2). Using 1-cos(k theta)<=k^2(1-cos theta) gives the global damping
```
Re(f(z exp(i theta))-f(z)) <= -c z(1-cos theta).
```
Thus the Cauchy coefficient integral outside |theta|<=n^-2/5 is exponentially negligible, even after multiplication by exp(g_{n,c/l}), because the analytic correction is tight uniformly in the disk. In the central interval its derivative is tight and g_{n,c/l}(z_n exp(i theta))=g_{n,c/l}(z_n)+o_p(1) uniformly. Taylor expansion of nf around the saddle gives the standard Gaussian integral with variance n sigma_n^2 and uniform cubic error O(n|theta|^3)=o(1). Consequently jointly, relative to the positive leading expression,
```
[z^r] Z_{c/l}(G;z)
 = exp(n f(z_n)) z_n^-r exp(g_{n,c/l}(z_n))
   /sqrt(2 pi n sigma_n^2) * (1+o_p(1)).
```
Here no mean substitution is made for the random log correction. Divide by the binomial coefficient binom(3n/2,r), whose Stirling prefactor is (2 pi n rho_n(1-2rho_n/3))^-1/2. As in the previous proof the exponent difference is n Lambda(rho_n), obtained by integrating the exact log saddle derivative. The remaining deterministic prefactor tends to
```
sqrt(rho(1-2rho/3)/sigma^2)
 = sqrt(1+x/2)/tau,
sigma^-2 = d log z/d rho = 1/rho - 1/[3(1-2rho/3)] + 9/(1-6rho).
```
This proves the joint limit for c_r and ell_r.

## 5. Transfer to actual extension and means

The exact dense annealed result already proves E(ell_r-p_r)=o(R(n,r)): on connected H the cubic kernel is uniform connected before simplicity conditioning, all loopless kernels are coherent with probability 1-o(1), and simplicity costs only a bounded factor. For fixed rho in (0,1/6), gamma Stirling in that exact formula gives
```
R(n,r) ~ exp(n Lambda(rho_n)).
```
For clarity put b=1-2rho_n, c=1-6rho_n, e=1-2rho_n/3. The binomial ratio A has prefactor sqrt(e/b). The rising factor (m+1)_K has prefactor sqrt(b/c) beyond its exponential and power-of-n terms. The remaining ratio (a)_K/[(a+1/4)_K(a+3/4)_K] has prefactor sqrt(c/e): apply Gamma(t+alpha)~sqrt(2 pi) t^(t+alpha-1/2) exp(-t) separately at a and a+K, and the shifts sum to 1. The prefactors cancel. The logarithmic exponent is the integral from the exact product, namely Lambda, as computed in the all-sublinear proof. Markov's inequality now yields (ell_r-p_r)/exp(n Lambda(rho_n)) ->0 in probability, proving the joint limit for p_r.

Independence gives E W_{c/l}=exp(sum_j lambda_j(Q_j^{c/l}-1)). The even term summed over j>=3 is -(1/2)log(1+x/2)+x/4. The closed-cycle term is log tau+q+q^2/2. The loop term adds -q^2, using the geometric sum. Since log kappa=(1/2)log(1+x/2)-log tau, the stated mean identities follow using x=2q-q^2. They also agree with the dense annealed means of c_r,p_r after Stirling. In particular their normalized limits do not lose expectation to rare exceptional graphs.

## 6. Reproducible diagnostics and scope

The standard-library test [cycle_fluctuation81.py](../sims/cycle_fluctuation81.py) independently enumerates all induced matching configurations on nine finite wired cycle domains (cycle lengths 3 to 8, including nontrivial depth-one branches). It checks both exact transfer polynomials against literal connected-component enumeration, rejects the loop witness by counting open branches, verifies 240 exact rational transfer/cycle-factor instances, and checks 20 instances of the saddle-prefactor and mean exponent identities. It imports the earlier independently tested branch recurrence. Local Python run: PASS. The analytic tail and random-graph arguments above are proofs, not numerical extrapolations.

The density restriction arises from the explicit but deliberately conservative signed-polymer disk and the summable local-coefficient estimates. This work does not establish convergence for arbitrary fixed positive rho; extending the fluctuation law throughout (0,1/6) would require a stronger zero-free/correlation-decay or moment argument. No claim is made that the companion fluctuation theorem was an original published open problem.
