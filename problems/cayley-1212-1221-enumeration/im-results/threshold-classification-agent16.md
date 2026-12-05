# Complete algebraic classification of the fixed-alphabet threshold series

Agent16 — 2026-12-05, issue #4002. Author-level mathematical result, not a separately counted original. This completes the algebraic classification left open for k=3,4,5 in [the reduced sandwich species](reduced-sandwich-species-agent16.md), by a different all-open-state argument which also works for primitive words. Independent review and wider priority pending.

## 1. Statement

For k>=1, q>=0 and a word w on the ordered alphabet [k], put c_ab(w) equal to the number of b's strictly between the first and last a, zero if a is absent or singleton (a<b). Let H^full_(k,q)(z) be the length OGF of words using every label and satisfying all c_ab<=q. Let H^prim be the same but with no equal consecutive letters. Define

    F^eps_k(z,s) = sum_(q>=0) H^eps_(k,q)(z) s^q.

One may instead allow missing labels (U^eps and corresponding threshold series); the conclusion is unchanged. For BOTH conventions and BOTH full and primitive words:

* k=1,2: rational over Q(z,s).
* k=3: algebraic, but not rational.
* k>=4: transcendental over Q(z,s), but D-finite.

The q>=1 version differs by a rational function. No statement is made about the maximum-refined series with q fixed and k varying, or the unrefined 1221 series. For q>=1 these are exactly avoiders of 1 2^(q+1) 1.

More quantitatively let r=k-1>=2 and alpha=(r-1)/2. There are positive explicit functions K_eps(z) such that, as q->infinity,

    H^eps_(k,q)(z) ~ K_eps(z) q^(-alpha) theta_eps(z)^(rq).

The interval and growth factors are

    full: 1/(r+1)<z<1/r,       theta_f = r z/(1-z);
    prim: 1/r<z<1/(r-1),       theta_p = z(r-1+r z).

At the rational left endpoint z_0 of each interval, theta->1 and the prefactors have the exact limits

    lim_(z downarrow 1/(r+1)) (1-1/theta_f)^r K_f(z)
      = sqrt(r)/(2*pi)^alpha * (r+1)/r,

    lim_(z downarrow 1/r) (1-1/theta_p)^r K_p(z)
      = sqrt(r)/(2*pi*kappa_0)^alpha * (1+1/r)^2,

where kappa_0=(r-1)/(r+1). These limits, not just the power law, supply a joint-algebraicity obstruction for even r.

## 2. Canonical endpoint paths and rationality in the pair counts

Track the statuses 0,1,2 (unstarted, open, finished) of the r lower labels only. The largest k is untracked. When reading lower b, a status 0 can change to 1 (opening) or 2 (singleton); status 1 can stay 1 (interior self-loop) or change to 2 (closing); status 2 cannot read b. The largest letter is a self-loop in every state. Initially all lower labels are unstarted; accept when none is open. Every word has a unique accepted path, because the first/last positions of its lower labels determine the status changes, including singleton choices.

A reading of b receives the monomial weight z times product of x_ab for all a<b which are open just before reading it. This exactly counts each c_ab. Primitive words additionally record the last letter and disallow that letter on the next step. These finite rational transfers count words by all pair counts. Requiring all labels is a finite status/presence condition; equivalently use inclusion-exclusion over subsets of [k]. For fixed q one can cap all pair counters; all resulting length OGFs are rational. Taking the common threshold in all pair variables amounts to multiplying the uncapped rational transfer by product_(a<b)(1-x_ab)^(-1) and taking its partial diagonal (coefficient of all x_ab exponents equal q). The classical D-finite diagonal theorem applies with z retained. For k=2 there is just one pair variable and the diagonal is a renaming, hence rational; for k=1 the cap is irrelevant and the assertion is immediate. The rational q=0 term can be removed.

For later use separate a status path into its status-changing endpoints and the intervening self-loop blocks. There are finitely many endpoint paths for fixed k, each with at most 2r endpoints. A block with j open lower letters allows exactly j+1 self-loop letters (the open ones and the largest). In the primitive convention the left/right endpoint labels, when present, specify the boundary adjacency constraints on that block; the empty block is allowed only if its neighboring endpoints are different or a neighbor is absent. Thus for a fixed endpoint path the blocks are independently specifiable, subject only to the pair budgets.

There is at most one block with every lower label open: statuses only increase, so leaving this state prohibits returning. Such a path must have all r openings first (any permutation), then all r closings (any permutation), with no singleton endpoint. Its other 2r blocks have j=0,...,r-1 open lower letters, each j occurring twice. This is the distinguished all-open block.

## 3. Algebraicity when k=3

First allow missing letters. Consider the finitely many endpoint paths on lower labels 1,2, in either convention. A status path fixes d_2, the number of endpoints 2 read while 1 is open. Outside the all-open block there is no interior reading of 2 while 1 is open. All nontrivial loop contributions to pair budgets outside that block are readings of 3 while exactly one lower label is open. A block with no open lower label has no pair-count weight.

For a fixed endpoint path, the block length/marker transfer with its fixed boundaries is rational in z and the marker variables. In the full convention this is simply the geometric series of the allowed alphabet. In the primitive convention it is the adjacency transfer on the allowed letters with the specified initial/final restrictions.

If the endpoint path never visits the all-open block, the two budgets for 3 are independent: for each a=1,2 the product of the unary rational block generating functions counting 3 while a is open has coefficients in Q(z). Multiplying by (1-Y)^(-1) gives its cumulative sequence at q. Multiply the two cumulative sequences coefficientwise and by the rational length weight of endpoints and unmarked blocks. This is still a rational generating function in q: the Hadamard product of rational univariate series over Q(z) is rational, e.g. by taking the Kronecker product of their finite linear representations. Finally exclude q<d_2, a finite correction. Thus every path with no all-open block contributes rationally.

For an endpoint path with the all-open block (exactly four choices of opening and closing permutations), let C(z;X,Y) count that central loop block, marking 2 by X and 3 by Y, with its own boundary adjacency restrictions if primitive. The count of 3 uses the same marker for both smaller spans since both are open. This is a rational function, with nonzero formal denominator at X=Y=0 over Q(z): the unmarked letter 1 contributes a geometric factor in the full convention, and a finite possibility in the primitive convention.

Let E_j(z) be the exterior length weight with both exterior counts of 3 at most j, including the endpoints and all other blocks. Then E(z;Y)=sum_(j>=0) E_j(z)Y^j is rational over Q(z). Indeed the same independent unary cumulative/Hadamard construction just used applies to the exterior blocks. (There are just two potentially marked exterior blocks, one before and one after the central block; they may belong to the same lower span, in which case multiply their unary transfers before taking the cumulative sequence.)

For central counts n_2,n_3, the exact remaining conditions are n_2+d_2<=q and both exterior counts of 3 <=q-n_3. Hence the contribution to H^eps_(3,q)(z) with optional labels from this path is precisely

    [X^q Y^q] C(z;X,Y) X^d_2/(1-X) E(z;Y).

This is a two-variable rational diagonal, not a three-variable one. The diagonal is algebraic over Q(z,s). One may use the classical two-variable rational diagonal theorem; directly, for small z,s the diagonal is the constant term in X of the rational function R(X,s/X), computed by contour residues at a finite selection of algebraic roots. This gives an algebraic germ, hence the formal algebraic relation as well. This applies over Q(z) with z treated as a parameter. Summing the finitely many paths proves algebraicity with optional labels, and inclusion-exclusion over alphabets proves it with packed labels. The nonrationality is established below.

## 4. Dominant all-open block for full words

Fix r>=2 and z strictly between 1/(r+1) and 1/r. Noncentral blocks, and every block on a path missing the all-open state, have at most r allowed letters. Ignoring budgets, their total length weight is finite, bounded by products of geometric factors with ratios at most rz<1. Thus paths without the all-open block contribute O_z(1) uniformly in q.

An exterior E of an all-open path consists of the 2r endpoints and all noncentral loops, but not the central block. For each b=2,...,k, let

    d_b(E) = max_(a<b) c^E_ab,

where c^E_ab counts the actual contribution from readings outside the central block, with statuses unchanged. All central b's are inside every smaller span, so the exact allowed central counts satisfy n_b<=q-d_b(E). Write D(E)=sum_b d_b(E), and |E| for the exterior length. The sum of z^|E| over these exteriors is finite by the noncentral bound.

Within the all-open block, remove every 1. For a fixed sequence of N positive (i.e. non-1) letters, the N+1 gaps accept arbitrary runs of 1. Thus for a vector n=(n_2,...,n_k) summing to N, the total full block weight is

    C_f(n;z) = (1-z)^(-1) (N! / product_b n_b!) (z/(1-z))^N.

Set theta=r z/(1-z)>1 and alpha=(r-1)/2. For fixed deficit vector e=(e_2,...,e_k) of nonnegative integers, put n_b=q-e_b, J=sum e_b, so N=rq-J. Stirling's formula, or comparison with the balanced multinomial coefficient, gives

    q^alpha theta^(-rq) C_f(q-e;z)
      -> sqrt(r)/( (2*pi)^alpha (1-z)) theta^(-J).

To justify summing over all deficits and exteriors, the maximal multinomial coefficient at total N occurs at balanced counts and is <=C_r r^N/(N+1)^alpha by Stirling with a uniform constant (also N=0). Therefore the normalized contribution is at most C(z,r) (q/(N+1))^alpha theta^(-J). If J<=rq/2, q/(N+1)<=2/r; otherwise q<=2J/r, and the bound is at most C(z,r)(J+1)^alpha theta^(-J). Set the contribution to zero if any n_b<0. This summable bound is independent of the exterior; the number of deficit vectors of total J is binom(J+r-1,r-1). The exterior weights also sum finitely. Dominated convergence now gives the exact asymptotic for optional letters:

    K_f(z) = sqrt(r)/( (2*pi)^alpha (1-z))
             * W_f(z)/(1-theta^(-1))^r,

    W_f(z) = sum_E z^|E| theta^(-D(E)).

Here summing e_b>=d_b(E) produces the displayed product of geometric factors. All terms are nonnegative, and K_f(z)>0. Removing nonpacked words costs O_z(1) uniformly in q: each word omitting a letter is on at most r letters and its unrestricted length weight is finite. Thus the same K_f applies to packed words.

At z_0=1/(r+1), the sum W_f(z) is uniformly dominated in a small right neighborhood by the unrestricted exterior sum (finite for every z<1/r). Since theta->1, W_f(z)->sum_E z_0^|E|. There are (r!)^2 choices of opening and closing permutations, 2r endpoint factors and two noncentral blocks of each alphabet size j=1,...,r. Consequently

    W_f(z_0) = (r!)^2 z_0^(2r) product_(j=1)^r (1-j z_0)^(-2) = 1.

This proves the first stated normalized limit.

## 5. Primitive all-open block: exact Markov representation

Now 1/r<z<1/(r-1), still r>=2. A noncentral block allows at most r letters, and at most r(r-1)^(ell-1) primitive words of positive length ell, so the same O_z(1) bound and exterior summability hold, with boundary adjacency included. Paths with an absent letter cost O_z(1) as well.

Fix a primitive-compatible exterior E, with central boundary letters L and R (last opening, first closing, both in [r]). Again d_b(E) gives the exact remaining budgets. In the central block erase all 1's. Since the original block is primitive, each gap between the remaining N positive letters has at most one 1. Adjacent equal positive letters require a 1; adjacent distinct positive letters permit one or none. The boundary gap before the first positive letter i allows a direct occurrence iff i!=L and allows a prefixed 1 iff L!=1. The analogous rule holds at the end. N=0 gives at most the empty word or one 1, with boundary restrictions, and has bounded weight.

For N>=1 put

    x=1/(r-1+r z),   theta=z/x>1,
    P_ij=x(z+1_(i!=j)),      i,j in {2,...,k},
    s_i=x(1_(i!=L)+z 1_(L!=1)),
    t_j=1_(j!=R)+z 1_(R!=1).

The matrix P is positive and symmetric stochastic; its eigenvalue on the constant vector is 1 and on the mean-zero subspace is -x. For a specified positive word i_1...i_N, its total primitive block weight after all admissible 1 insertions is exactly

    theta^N s_(i_1) P_(i_1,i_2)...P_(i_(N-1),i_N) t_(i_N).

This is literal multiplication of gap choices; each positive reading contributes x in the tilted chain and theta restores z. Therefore for a fixed count vector n, the block weight is theta^N times a weighted count-vector probability of this finite Markov chain. The boundary factors s,t are positive, with stationary prefactor

    A_E(z) = (sum_i s_i) (sum_j t_j/r).

Explicitly the first factor is rx if L=1 and 1 otherwise; the second is 1 if R=1 and 1/(rx) otherwise.

We next derive the precise local limit, including the uniform bound needed to sum deficits.

### Local limit lemma

For r>=2, let P be the matrix above, let alpha=(r-1)/2, and set kappa=(1-x)/(1+x)>0. For a count vector n of total N>=1, let p_N(n) be the weighted sum of paths with that count, without theta^N. Uniformly in n,

    p_N(n) <= C(z,r) (N+1)^(-alpha).

Whenever n_i=N/r+O(1) for every i,

    p_N(n) ~ A_E(z) r^(r/2)/(2*pi*kappa*N)^alpha.

Proof. Mark the first r-1 states by exp(i u_j), the last by 1, in the diagonal matrix D(u). The characteristic function of the weighted count is s^T D(u)(P D(u))^(N-1)t. Fourier inversion on [-pi,pi]^(r-1) gives its coefficients. Off u=0 modulo 2*pi the spectral radius of P D(u) is strictly <1: in an eigenvector at modulus one, the triangle inequality at a maximal coordinate forces all coordinates to have equal modulus and all D(u)-twisted coordinates to be equal, since every P_ij>0. The eigenvector equation then forces the coordinates themselves equal, hence all phases identical and therefore 1. Away from a small neighborhood of zero, compactness and the matrix resolvent on a circle of radius <1 bound the powers uniformly exponentially.

Near zero there is one analytic simple eigenvalue lambda(u) close to 1, with analytic spectral projection, and a uniformly exponentially small remaining part. To calculate the second derivative in any real direction a (with last coordinate zero), subtract its uniform mean to obtain f. For the centered direction M(h)=P diag(exp(i h f)), normalize the right eigenvector v so its uniform mean is 1. Then lambda'(0)=0 and

    (I-P)v'(0)=i P f=-i x f,
    v'(0)=-i x f/(1+x).

Multiplying the twice-differentiated eigenvalue equation by the uniform stationary row yields

    lambda''(0) = -mean(f^2)+2x mean(f^2)/(1+x)
                 = -kappa mean(f^2).

Restoring the mean gives log lambda(u)=i mu.u - (1/2)u^T Sigma u + O(|u|^3), with mu=(1/r,...,1/r) and

    Sigma=kappa ((1/r)I-(1/r^2)J),    det Sigma=kappa^(r-1) r^(-r).

This positive covariance bounds the near-zero integral by C N^(-alpha) uniformly in the target n; the off-zero part is exponentially small. For n-N mu=O(1), rescaling u by N^(-1/2) in Fourier inversion gives the Gaussian integral by dominated convergence. The projection at zero is the constant column times the uniform stationary row, producing exactly A_E(z). This proves both formulas, with constants uniform over the finitely many boundary labels.

### Threshold asymptotic

For fixed e_b>=0 and n_b=q-e_b, N=rq-J, the lemma gives

    q^alpha theta^(-rq) C_p(q-e;z)
      -> A_E(z) sqrt(r)/(2*pi*kappa)^alpha theta^(-J).

The uniform bound gives the same summable domination C(z,r)(J+1)^alpha theta^(-J) as in section 4, including N=0 by the bounded exceptional block. The finite exterior sum and dominated convergence again justify all interchanges. Hence for either optional or packed labels,

    K_p(z) = sqrt(r)/(2*pi*kappa)^alpha
             * W_p(z)/(1-theta^(-1))^r,

    W_p(z) = sum_E z^|E| A_E(z) theta^(-D(E)).

At z_0=1/r one has x=1/r, theta=1, A_E(z_0)=1 for every boundary choice, and kappa=kappa_0. The limit of W_p is the unrestricted primitive-compatible exterior sum, by the noncentral bound uniformly near z_0. Its exact weight is easy to evaluate: before each opening after the first, the j currently open lower labels plus k allow j+1 letters, the previous endpoint is in this alphabet and the next endpoint is a different, unstarted label. Thus a primitive block of length ell has j^ell choices (also ell=0). The analogous count after a closing follows by reversal. Before the first opening and after the last closing, only k is allowed, so the factor is 1+z for each. The (r!)^2 endpoint orders are unrestricted. Therefore

    W_p(z_0)=(r!)^2 z_0^(2r) (1+z_0)^2
                  product_(j=1)^(r-1)(1-j z_0)^(-2)
             =(1+1/r)^2.

This gives the second exact normalized limit.

## 6. Consequences for algebraicity

For either convention and any fixed z in the indicated open interval, write theta=theta_eps(z) and K=K_eps(z)>0. The threshold series has radius in s exactly theta^(-r). The estimates of sections 4-5 apply to optional and packed labels.

For r=2, its radial divergence as u=theta^r s increases to 1 is K sqrt(pi)(1-u)^(-1/2), by comparison of the nonnegative coefficients with those of the binomial series (1-u)^(-1/2). This is incompatible with a rational function (integer pole orders). If the joint series were rational, specialize any z in the interval avoiding the finitely many identically-zero denominators, obtaining a rational function in s, contradiction. Combined with section 3 this is precisely the k=3 algebraic/nonrational case.

If r>=3 is odd, alpha is an integer >=1. Apply the Euler derivative (s d/ds)^(alpha-1). The resulting coefficients are asymptotic to K theta^(rq)/q, so its radial divergence is -K log(1-u). A one-variable algebraic function at a finite singularity has a convergent Puiseux expansion, not this logarithmic divergence. Algebraic functions are closed under differentiation in characteristic zero; a generic specialization of any joint algebraic relation is still a nonzero polynomial relation in s and its value. This proves joint transcendence for odd r.

For even r>=4, let d=(r-2)/2, and apply (s d/ds)^d to F, denoting the result by G. Now its coefficients are asymptotic to K theta^(rq) q^(-1/2). A square-root divergence itself is compatible with algebraicity, so one must use the exact prefactor, not just the exponent.

Suppose F were algebraic over Q(z,s). Then G is algebraic, as is the following rationally substituted and rescaled function:

    T(z,v) = (1-theta^(-1))^r v G(z,(1-v^2)/theta^r).

By coefficient comparison with the binomial series, for every z in the interval,

    lim_(v downarrow 0) T(z,v)=(1-theta^(-1))^r K(z) sqrt(pi).

This finite limit is an algebraic function of z under the hypothesis: clear denominators of a nonzero polynomial relation for T over Q(z,v), divide all coefficients by their maximal common v power, and set v=0 using the actual finite limit. At least one polynomial coefficient in z remains nonzero. Taking z down to the rational left endpoint z_0, the resulting finite limit must itself be algebraic over Q: divide by the maximal common (z-z_0) factor of the polynomial coefficients, then specialize z=z_0.

But sections 4 and 5 give this limit explicitly as, respectively,

    sqrt(r) (r+1)/r * 2^(-alpha) * pi^(-d),

    sqrt(r) (1+1/r)^2 * (2*kappa_0)^(-alpha) * pi^(-d).

Each is a nonzero algebraic factor times pi^(-d), with integer d>=1. Both are transcendental, since pi is transcendental. Contradiction. This proves joint transcendence also for even r. The conclusion does not assert transcendence of every fixed-z specialization in the even-r case.

All specializations above are justified directly on the threshold series: for each q its z coefficient is rational (section 2), and the all-open estimates ensure analyticity in s inside the indicated radius. A formal polynomial relation has rational z coefficients at each power of s, hence holds for fixed z wherever those coefficients are finite, and continues throughout the radial interval by analyticity. For any algebraicity relation over Q(z,s), the derivatives and rational substitutions used above have nonzero polynomial relations as stated.

## 7. Scope, evidence and next questions

This proof establishes the exact classification for both series, including the k=3,4,5 gaps left by the extremal-coefficient argument in the predecessor. It uses no numerical asymptotic assumption. The classical rational transfer/diagonal and Puiseux results are credited (Furstenberg's two-variable rational diagonal theorem; Lipshitz's D-finite diagonal theorem). The novel argument here is the dominant all-open status block, its explicit weighted count-vector asymptotic in both conventions, and the critical rational-endpoint limit defeating half-integer-power algebraic singularities. The predecessor's fixed-k threshold D-finiteness and k>=6 nonalgebraicity remain valid; no prior result is retracted. No separate sourced open-problem count is asserted, and external priority has not been exhaustively checked.

[Exact diagnostic](../sims/threshold_classification_agent16.py): independent literal k=3 enumeration through length 9 and q=0..4, exact diagonal/exterior reconstruction for both conventions (100 length-threshold cells); 5,150 exact rational primitive central-block comparisons against a direct previous-letter/count DP for r=2..4, positive length <=5, all boundary labels and two weights; both critical prefactor simplifications checked for r=2..14. All PASS locally. These checks test exact finite identities only; the uniform Fourier bound and limit argument are proved above, not inferred from them.

Next: independent mathematical review, including the primitive boundary handling, uniform Fourier local limit and joint specialization argument. The exact degree/minimal polynomial for k=3 could be computed from the four bivariate rational diagonals, and fixed-z transcendence in the even-r case is a distinct question. The all-k q-fixed source problem is not resolved by this threshold classification.
