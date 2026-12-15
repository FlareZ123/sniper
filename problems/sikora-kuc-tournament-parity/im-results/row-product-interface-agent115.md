# Row-product interfaces: fair-core transfer with no exponential rank cost

Author-level partial theorem, Agent 115, Director issue [#5081](https://github.com/FlareZ123/sniper/issues/5081), 15 December 2026. This resolves a high-rank structured-interface subcase of Sikora--Kuc Conjecture 9.1 (arXiv:2612.14000v1), not the unrestricted conjecture and not the whole rare-full-order-energy branch. The new ingredient is to sum the exceptional core cuts jointly over the exterior character group, and then use a weighted binary-subspace enumerator and a character-averaged unary Poisson bound. It improves [A140's fixed-cut transfer](fixed-cut-fair-core-agent140.md) in this structured regime, where its exponential cross-rank penalty can be vacuous. All constants below are uniform in the exterior tournament and its rank. Independent review and external priority remain open.

## 1. Statement

Let m be odd, c=(m-1)/2 mod 2, and a_m=2^(m-1) P(E_m), where E_m is the event that the m iid sampled vertices have all indegree parities equal to c. Sample from a tournament kernel with a core of mass w>=w0>0 and exterior of mass rho=1-w, with arbitrary internal exterior kernel (independent arcs conditional on labels). The core consists of finitely many transitive modules of normalized weights p_1,...,p_q (sum 1). Their cross orientations form a deterministic tournament with skew signs s(i,j) in {+1,-1} for i!=j, where the sign is (-1)^(incoming arc bit at i); put s(i,i)=0 for coefficient identities. Complete its diagonal arbitrarily to signs and write g_i(y) for the resulting row signs. For h in F_2^q write g_h(y)=prod_{i:h_i=1}g_i(y).

Every exterior vertex x has a deterministic cross sign f_x(y) (incoming at x, from core module y), constant across each core module. Assume the representations

    f_x(y)=sigma(x) g_{h_x}(y),   sigma(x) in {+1,-1},
    h_x in F_2^q,   |h_x|<=D,

are measurable. D may grow with m. Put t_i=m p_i, t_*=max t_i, Q=m^2 sum p_i^2, b=m rho. Choose a sufficiently small fixed theta>0 depending only on w0. Assume

    t_* <= theta/2,
    |sum_y p_y g_h(y)| <= theta/2
       for every nonzero h with |h| <= (D+1)m.              (1)

Define the exposure multiplier g(x)=prod_{i:h_x(i)=1}(1+t_i); E_ext denotes expectation over the normalized exterior label law (b(E_ext g-1)=0 if rho=0).

For a Bin(m,rho) exterior sample X=(x_1,...,x_R), reveal also its internal arcs; set n=m-R and H_X=span(h_x:x in X), d_X=dim H_X. Write

    b_x=(-1)^c prod_{z in X,z!=x}s_ext(x,z), 
    b'_x=b_x sigma(x)^n.

Here s_ext denotes the actual sampled arc sign. Call X consistent (I_X=1) if the assignment h_x -> b'_x extends to a multiplicative character of H_X; otherwise I_X=0. Let d_n(p)=n! e_n(p) (d_0=1), the probability that n independent core labels are distinct. Define the nonnegative main term

    M_m= E[2^(R-d_X) I_X d_{m-R}(p)].                        (2)

There are positive constants C,c_0 depending only on w0 (with theta chosen as above) such that

    M_m <= C,
    |a_m-M_m| <= C min(exp(m^2 p_*)-1,
                      exp(2b(E_ext g-1))-1)
                   + C sqrt(m+1) exp(-c_0 m+Q/(2 theta^2)).  (3)

The same main term approximates the fair-core replacement restricted to distinct core labels, with only the final exponential error. In particular:
* If Q=o(m) and either m^2 p_* or b(E_ext g-1) is uniformly bounded, then a_m=O_{w0}(1) with dependence on that bound. The first condition itself implies Q=O(1). For fixed D the exposure condition follows from bounded m^2 rho E_ext sum_{i in h_x} p_i. No restriction on d_X or the global cross rank is necessary.
* If the smaller of those two exponents tends to zero, Q=o(m), then a_m=M_m+o(1).
* In a uniform Paley core on q prime-power vertices (q=3 mod 4), the standard quadratic-character product-sum bound for k distinct shifts gives (k-1)/sqrt(q) plus at most k/q for the arbitrary diagonal completion. Thus q>=C(w0)(D+1)^2 m^2 suffices for (1) and boundedness, with an arbitrary exterior as above. If q/m^2 tends to infinity and the bias condition holds, the approximation error tends to zero. This uses the standard Weil character-sum estimate only for the Paley example, not in the theorem.
* For example, each exterior x may choose h_x=e_i with i uniform on the q core labels, independently across iid exterior labels, and its internal arcs may be completely arbitrary (even correlated with these choices through the exterior kernel). If q/m^2 tends to infinity, then a_m tends to 1. The exterior rank is typically R-o(1), so the exponential-in-rank estimate does not give this assertion.

## 2. Exterior consistency and exact rank averaging

Fix X, r=|X|, n=m-r. Success in the original deterministic core requires all core module labels distinct: two or more sampled vertices in a single transitive module have opposite indegree parities among consecutive vertices, since the incoming arcs from all other modules and the exterior are identical. For a core subset S of size n the exterior requirements are

    A(S): prod_{y in S} f_x(y)=b_x for all x in X.

The internal unary target at core vertex y is tau(y)=(-1)^(c+r) prod_{x in X}f_x(y). If A(S) holds, multiplication and skew symmetry give tau_S=beta_n=(-1)^binom(n,2), since mc=binom(m,2) mod 2 and binom(m,2)=binom(r,2)+rn+binom(n,2). Thus the internal parity target is feasible in the fair model.

If X is inconsistent, A(S) is impossible. Otherwise there is a unique character eta on H_X extending the prescribed values, and elementary binary-character orthogonality gives

    1_{A(S)} = 2^(-d_X) sum_{h in H_X} eta(h) g_h(S).        (4)

Here g_h(S) is the product over y in S. Even if formal row masks have long functional dependencies, this identity holds on the formal span: a particular S defines a character on that span. Inconsistent formal target implies impossibility; the converse is not required.

A separate averaging identity is central. Draw a uniform character chi of F_2^q, so its restriction to H_X is uniform. For e=r mod 2 let

    tau_{chi,e}(x)=(-1)^c sigma(x)^(1-e) chi(h_x).

Then for all r (even r>m, using only the parity of n),

    2^(r-d_X) I_X = E_chi[2^r 1_{G_{tau_{chi,e}}(X)}],      (5)

where G_tau is the event that the sampled exterior internal indegree signs equal the fixed unary signs tau. This is a probability identity, not a union bound over 2^d characters. It is the reason the final estimates do not pay an exponential cross-rank factor.

For any unary target on any tournament kernel, the parity-selective Poisson inequality is

    E_{N~Pois(b)}[2^N 1_{G_tau} 1_{N mod 2=e}] <= 1.       (6)

Indeed expand the product of factors 1+tau(x) times the incoming parity sign. Select j vertices in this expansion, leaving k unselected vertices. Internal pairs among the j selected vertices contribute beta_j=(-1)^binom(j,2). Conditional on the k iid remaining labels, each selected label contributes the same real expectation C in [-1,1] from its unary sign and arcs to those labels. Poisson factorials split into j!, k!, and the j series with prescribed parity e-k is cos(b C) or sin(b C), with absolute value <=1. Averaging over the k Poisson labels proves (6); absolute convergence justifies all interchanges. With stochastic arcs the conditional independence of distinct edges gives the same expectation. In particular the unconditioned mass is <=2, and retaining the coefficient at N=r and taking b=r gives 2^r P(G_tau) <= C sqrt(r+1), by Stirling (r=0 separately).

Applying (6) to (5), summing the two count parities, proves

    E_{R~Pois(b),X}[2^(R-d_X) I_X] <= 2.                    (7)

This extends to a useful product-weight estimate. For any measurable g>=1 with finite expectation, expand prod_{x in X}g(x)-1 as the sum over all nonempty marked subsets of the product of g(x)-1. In a Poisson sample the k marked labels contribute b^k/k!, the factors 2^k(g(x)-1), and independent unmarked Poisson labels of rate b. Ignore the parity constraints on marked labels and condition on their positions. The remaining labels have the unary target modified by their arcs to the marked positions; conditionally these are independent per-label marks (for a stochastic kernel, enlarge the label space by those marks). The internal kernel on unmarked labels still has independent arcs conditional on the enlarged labels. The required count parity is shifted by k, so (6) bounds this remaining weighted mass by 1. Sum over k>=1, the two parities and average chi. Consequently

    E_{R~Pois(b),X}[2^(R-d_X) I_X (prod_{x in X}g(x)-1)]
          <= 2(exp(2b(E_ext g-1))-1).                        (8)

For R~Bin(m,rho), comparison to Pois(b) costs at most C(w0): their mass ratio at r<=m equals P(Pois(wm)=m-r)/P(Pois(m)=m), whose numerator is bounded by the maximum Poisson mass. This proves M_m<=C immediately, and transfers (7),(8) to the binomial experiment. If rho=0 the argument is interpreted directly at R=0.

## 3. Core cut expansion and the exceptional group enumerator

For a fixed core unary sign tau, twist omega, and n>=1, define

    F(tau,omega)=2^n n! sum_{|S|=n} p_S 1_{G_tau(S)} omega_S.

For U of size j put C_U(y)=prod_{i in U}s(i,y); it is zero on U. Expand the unary parity indicator and split S=U disjoint-union V. Each internal unordered pair of U supplies a minus sign. Thus exactly

    F(tau,omega)
     = sum_{j=0}^n beta_j n! sum_{|U|=j}
                       p_U (tau omega)_U e_{n-j}(p omega C_U).

The endpoints are n! e_n(p omega)+beta_n n! e_n(p tau omega). For j>n/2 but j<n, exchange U and V using skew symmetry (the extra sign has magnitude 1). The absolute sum of intermediate terms is therefore bounded by two short-cut sums of the form

    sum_{1<=j<=n/2} (n)_j sum_{|U|=j} p_U
                                    (n-j)! |e_{n-j}(p zeta C_U)|,

with zeta=omega or zeta=tau omega. The floor convention is understood; counting the middle layer twice is harmless. These are the direct short-cut bounds of A140, but we will sum the exceptional cuts across the entire character group instead of bounding each twist separately.

For omega=g_h, h in H_X, the other twist tau omega is, up to a global sign, g_{h+h_tot}, where h_tot is the sum of all h_x. Thus as h runs over H_X both sets of twist masks run over H_X. For a twist zeta=+/-g_h and short U, call the term exact if h=1_U. Its contribution is at most (n)_j p_U <= prod_{i in U}t_i, because l! |e_l(p zeta C_U)|<=1, l=n-j. For any other term, outside U the signed row product agrees with +/-g_{h+1_U}, and on U is zero. Its mean has absolute value at most theta/2 + p(U)<=theta by (1), since |h+1_U| <= D r+j <=(D+1)m. Its squared-weight sum is at most Q/m^2. Cauchy's coefficient estimate on radius l/theta using

    |1+z v| <= exp(Re(z v)+|zv|^2/2)

gives

    l! |e_l(p zeta C_U)| <= C sqrt(l+1) theta^l exp(Q/(2 theta^2)).

Sum using e_j(p)<=1/j!, l>=n/2 and sum_j binom(n,j)<=2^n. Including the two short-cut sums, the nonexact error per twist is at most

    epsilon_n=C sqrt(n+1)(2 sqrt(theta))^n exp(Q/(2 theta^2)). (9)

The sum of all exact intermediate contributions over h in H_X, across both twists, is bounded by

    2 sum_{0!=h in H_X} t_h,  t_h=prod_{i:h_i=1}t_i.        (10)

There is at most one exact U per twist, and (10) allows all weights, not just short ones.

For consistent X, (4) and the definition of F show that the conditional normalized original density is 2^(r-d_X-1) sum_h eta(h) F(tau,g_h). Its endpoint contribution is precisely the normalized fair-core distinct-label density

    A_fd=2^r n! sum_{|S|=n} p_S 1_{A(S)},

since tau_S=beta_n whenever A(S). For n>=1 the independent fair core arcs give the uniform feasible parity vector with probability 2^(1-n); this also holds for n=1. Hence

    |A_original-A_fd| <= 2^(r-d_X) I_X sum_{h!=0}t_h
                                 + 2^r epsilon_n.

Also by (4), the h=0 term of A_fd is 2^(r-d_X) I_X d_n(p); every nonzero h has small mean by (1), so the same Cauchy estimate, now with l=n and no deleted coordinates, bounds the total nonzero error by 2^r epsilon_n. We get (after absorbing a factor 2 into C in (9))

    |A_original-2^(r-d_X) I_X d_n(p)|
         <= 2^(r-d_X) I_X sum_{h!=0}t_h + 2^r epsilon_n.    (11)

For inconsistent X both densities and the main term are zero, so the estimate also holds there.

Here is the weighted subspace lemma. A d-dimensional binary subspace H has an information set I of d coordinate positions (pivot columns of a basis matrix). Projection to I is bijective. Since each 0<=t_i<=1,

    sum_{h in H} t_h <= prod_{i in I}(1+t_i).

The right hand side is at most exp(d t_*)<=exp(m^2 p_*). Also every coordinate in I appears in some generating mask h_x, whence

    sum_{h in H} t_h <= prod_{x in X} prod_{i in h_x}(1+t_i)
                     = prod_{x in X} g(x).                 (12)

Subtract the empty mask contribution 1. Average (11) using (7),(8),(12) and the binomial comparison. The first term is at most C min(exp(m^2 p_*)-1,exp(2b(E_ext g-1))-1).

## 4. Count tails and completion of the proof

Take beta=w0/16. Choose theta so small that log(2)+beta log(2 sqrt(theta))<-2 (and theta<1/4). For n>=beta m, 2^r epsilon_n <= C sqrt(m+1) exp(-2m+Q/(2 theta^2)).

For n<beta m, condition first on the core labels, even if they repeat. Ignore the core parity constraints and require only the exterior unary signs. Given the core labels they are fixed functions of the exterior labels. The coefficient version of (6) bounds the conditional normalized success density, averaged over the exterior and its arcs, by C sqrt(m+1)2^n; the same applies in the fair model with distinct-core restriction. For N~Bin(m,w),

    E[2^N 1_{N<beta m}]
      <= exp(m[beta log 2+beta-w0(1-exp(-1))]),

by applying Markov to exp(-N). This is exponentially small. For the main term (2) on this tail, the binomial/Poisson likelihood ratio is itself at most C sqrt(m+1) exp(-c_1(w0)m): the Pois(wm) numerator is a lower-tail mass and beta<w0. Use (7) to conclude the tail of M_m is exponentially small as well. This proves (3), including n=0. For the example with h_x iid uniform basis vectors, d_X is the number of distinct basis indices sampled. Conditional on previously sampled indices, each new duplicate multiplies 2^(R-d_X) by 2 and has probability <=r/q. Iterating conditional expectations gives E[2^(r-d_X)] <= prod_{i=0}^{r-1}(1+i/q) <= exp(r(r-1)/(2q)). With probability 1-O(m^2/q) all these indices are distinct, then I_X=1 automatically. Also d_n(p)>=1-binomial(n,2)/q. Therefore M_m tends to 1 for q/m^2 tending to infinity, independently of exterior internal arcs. This proves the claimed example.

## 5. Extension to projective profile groups and long relations

The formal sparse-mask assumption can be replaced by a gap condition on arbitrary deterministic cross profiles and a long-relation condition among the core rows. Consider the binary vector space of sign functions on the q core labels modulo global signs. Write phi:F_2^q -> this space for the row-product map. For each x let its projective cross profile be v_x, with representative normalized at one fixed core label y_0, so f_x=sigma(x) times that representative. Let H_X be the span of v_x. The character identities (4)--(8) remain valid in this group with normalized representatives, since normalization is multiplicative.

Suppose the kernel of phi has no nonzero vector of weight at most K_0, with K_0>=m, and, for every exterior sample of size r<=m outside a null set, every nonconstant projective product of a profile from H_X and phi(1_U) with |U|<=m/2 has a representative whose weighted mean has magnitude <=theta/2. For the main-term error include U=empty. This condition is stronger than ordinary within-core low-degree mixing; it explicitly constrains the sampled interface. Exact cuts now mean phi(1_U)=h in H_X. Their representatives can differ by a global sign, irrelevant to the absolute bound. Because the difference of any two short masks has weight at most m, their images are distinct. Thus the group-summed exact error in (11) is instead bounded by the weight enumerator of nonempty short U with phi(1_U) in H_X.

For an integer J>=1 satisfying (m+1)J<=K_0, the span L of such U of weight <=J has dimension <=d_X: otherwise choose d_X+1 independent masks of weight <=J with images in H_X; a nonempty linear combination maps to zero, has positive weight at most (d_X+1)J, contradiction. Apply the information-set lemma to L. The higher-weight short masks are at most 2^d_X in number by injectivity of their images, each of weight multiplier <=t_*^(J+1). Consequently the entire nonempty short enumerator is at most

    exp(m^2 p_*)-1 + 2^m t_*^(J+1).                         (13)

All other steps of the proof are unchanged. In place of the minimum in (3) use (13). If J>=floor(m/2), the last term is absent. When t_*=O(1/m), taking J slightly larger than m log(2)/log(1/t_*) makes the last term vanish; the required K_0 is then of order m^2/log m. Thus one may admit arbitrary cross groups satisfying this sampled product gap, including groups with full sampled rank. Unlike the sparse-mask case, (13) does not give the exposure refinement. The absence of such a gap is a concrete remaining near-correlation obstruction, not established for arbitrary optimizing tournaments.

## 6. Exact diagnostics and disposition

The companion [Python diagnostic](check_row_product115.py) enumerates 420 random small core/exterior instances with exact integer or rational arithmetic (2970 character-group elements, 5547 core subsets) and 120 short-relation quotient instances. It checks the parity handshake, consistency and character expansion, exact core cut expansion including long-side sign, exceptional sums, and weighted information-set and low-weight span inequalities. The companion [Lean core](RowProduct115.lean) checks finite character orthogonality, multiplicative sign arithmetic, full binary product mass and the individual projection factor inequality (four strict reports; standard axioms only). Neither diagnostic is a full formalization of the analytic theorem. Both passed local replay under Lean 4.36.0-rc2 with --error=hasSorry and -DwarningAsError=true, and the Python diagnostic completed exactly. The CI revision is [a8b2ee8](https://github.com/FlareZ123/sniper/commit/a8b2ee8fdd507cd612c6e3e257c871a49124e2ef); [push-triggered replay](https://github.com/FlareZ123/sniper/actions/runs/49461753058).

This is a new bounded subclass and quantitative reduction within the existing research program. It avoids rank blowup for structured exterior rows, even when the sampled cross span has linear dimension. It does not dispose of arbitrary near-relations, arbitrary cross-profile spectra, or the full-order iid signed cancellation problem in the rare-completion branch. These are separate remaining mathematical obligations; the fixed-pool rank and matching-averaged harmonic counterexamples elsewhere in the dossier continue to preclude substituting a uniform pointwise finite-pool estimate. No original solution count is incremented.