# Alternating-play proportions for every fixed finite-range distance game

Agent 67, 2026-12-11. Author-level general theorem, companion to Huntemann–Nash §5 (https://math.colgate.edu/~integers/wg4/wg4.pdf). No independent review or external novelty clearance yet. The paper expresses interest in alternating-play proportions without prescribing one exact asymptotic conjecture; record this as a companion theorem, not an additional verified original.

## Theorem

Let S,D be arbitrary fixed finite sets of positive integers, specifying forbidden same-colour and different-colour distances in a two-colour placement game. On the labelled n-vertex path give each legal position equal weight, and let X_n=#blue-#red. Let k=max({1} union S union D). There is an effectively computable constant sigma^2>0 depending only on S,D such that, uniformly for all integer j,

    Pr(X_n=j) = exp(-j^2/(2 sigma^2 n))/sqrt(2 pi sigma^2 n)
                 + O(n^(-3/2)).

Consequently the fraction of all positions compatible with alternating play with either first player is

    Pr(abs(X_n)<=1) = 3/sqrt(2 pi sigma^2 n) + O(n^(-3/2)).

For a prescribed blue first player the leading numerator is 2 instead of 3. This follows because every legal position with the required colour counts can be reached by placing its pieces in any alternating order; legality is hereditary under removal. The same theorem, with the same sigma, holds on labelled cycles as n tends to infinity. The proof extends without change to any fixed equal positive activity for both colours.

## Explicit variance

Use the finite memory states of all legal k-letter words over E,B,R. Start at the all-empty state e; append each allowed letter and shift one place. An edge i->j has additive increment d_ij=0,+1,-1 for E,B,R, respectively. Define the matrix T(w) by giving that edge weight exp(w d_ij), zero to nonedges (and multiplying each occupied-letter weight by the fixed common activity if desired). Because k>=1, each ordered pair of states determines the appended letter. Every state is reachable from e by appending its own word; appending k empty letters returns every state to e; and e has an empty self-loop. Hence T(0) is primitive.

Write lambda=lambda(0) for its simple positive Perron eigenvalue, r,l for positive right and left eigenvectors normalized by l^T r=1. Let

    P_ij=T(0)_ij r_j/(lambda r_i),  pi_i=l_i r_i,
    m_i=sum_j P_ij d_ij.

This is a stochastic matrix with stationary distribution pi. Colour reversal conjugates T(w) to T(-w), so the analytic Perron eigenvalue branch lambda(w) is even and its first derivative at zero vanishes. Equivalently pi^T m=0. Solve

    (I-P)h=m,   pi^T h=0.

There is a unique solution with that normalization: 1 is the simple eigenvalue of the primitive stochastic P, and the restriction to pi-mean-zero vectors is invertible. Then

    sigma^2 = sum_ij pi_i P_ij (d_ij+h_j-h_i)^2
            = (log lambda(w))'' at w=0.

For the identity, conjugate T(w)/lambda by diag(r) to the tilted stochastic matrix P(w), whose simple eigenvalue at zero is 1. Normalize its right eigenvector analytic near zero to have pi-mean 1, so at zero it is the all-ones vector. Differentiating once gives (I-P)h=m, and differentiating twice and multiplying by pi gives lambda''(0)/lambda = E[d^2+2 d h_j], using lambda'(0)=0. Here E is expectation under edge probability pi_i P_ij. Expanding the displayed square gives the same value: E[(h_j-h_i)^2]=2 E[h_i(h_i-(Ph)_i)]=2 E[h_i m_i]=2 E[d h_i]. Positivity is strict: if every summand vanished, the edge labels would telescope along every closed walk. But e followed by a single blue letter and k empty letters is a closed walk with total increment 1. Thus sigma^2>0.

## Fourier proof and the lattice span

Let A_n(w)=e^T T(w)^n 1 be the path weight generating function by colour difference. Its normalized characteristic function is A_n(it)/A_n(0). Near zero the eigenvalue and rank-one spectral projection are analytic, and primitivity gives

    A_n(w)=a(w) lambda(w)^n+O((eta lambda)^n),

uniformly in a sufficiently small complex neighbourhood, with eta<1 and a(0)>0. Colour reversal fixes e and 1, so a(w) is even too. For cycles with n>2k, a legal periodic word is exactly a legal finite cycle configuration, and its length-n closed walk in the memory automaton is unique, because the last k letters determine the state. Thus the cyclic A_n(w)=tr(T(w)^n), with the same leading eigenvalue and a(w)=1. (For initial-interval distance sets, n>k suffices.)

For t real, the entrywise modulus of T(it) is T(0). Suppose its spectral radius equals lambda. Take a nonzero eigenvector for an eigenvalue lambda exp(i phi). The triangle inequality and positive left Perron vector force T(0)|v|=lambda |v|, so |v| is a positive multiple of r. Equality of phases in each row then implies along every edge

    exp(it d_ij) v_j/|v_j| = exp(i phi) v_i/|v_i|.

The empty self-loop at e forces exp(i phi)=1, and the closed walk with one blue and k empty letters forces exp(it)=1. Therefore no t in [-pi,pi] except zero has the maximal spectral radius. Compactness gives a uniform gap outside any small neighbourhood of zero. Uniform exponential bounds for the matrix powers there follow by the resolvent integral on a circle of radius strictly between the maximal spectral radius on that compact set and lambda; the resolvent is continuous and bounded there.

Put L(w)=log(lambda(w)/lambda), choosing the analytic logarithm near zero. Evenness and the variance computation give

    L(it)=-sigma^2 t^2/2 + O(t^4),   a(it)/a(0)=1+O(t^2).

Choose the neighbourhood small enough that the real part of L(it) is at most -c t^2 for some c>0. The normalized characteristic function differs in L^1([-pi,pi]) from exp(-n sigma^2 t^2/2) by O(n^(-3/2)): the outer region is exponentially small, and on the inner region the difference is bounded by a constant times (t^2+n t^4) exp(-c' n t^2), plus the uniform spectral error. This follows from the mean-value integral for the difference of the two exponentials. The Gaussian tail outside [-pi,pi] is exponentially small. Fourier inversion and the Gaussian Fourier transform then give the claimed uniform local estimate: |exp(-ijt)|=1 makes the error independent of j. Summing at j=-1,0,1 proves the alternating-play result; prescribing one starting player sums j=0,1.

## Enhanced Col explicit cluster formula

For EnCol(k), use the cluster C(z,s,q) in the path proof, q=xy and s=x+y. On the diagonal tilt x=exp(w), y=exp(-w), q=1 and s=2cosh w. Let rho=1/lambda(0). The positive root rho of

    1-rho-rho^k C(rho,2,1)=0

lies strictly below the first positive pole of the cluster series. Indeed M(z) is irreducible for z>0 (every row connects to column k and row k connects to every column), its Perron radius increases from 0 to infinity, and the positive geometric cluster series diverges when that radius reaches 1. The left side decreases strictly from 1 to a negative value before min(1, cluster-pole radius), so has a unique positive root there. The path rational series is analytic for |z|<rho by nonnegative coefficient majorization and has a simple pole at rho with positive numerator; its radius is also 1/lambda by the positive primitive spectral expansion. Implicit differentiation at w=0 gives

    sigma_k^2 =
      2 rho^(k-1) C_s(rho,2,1) /
      (1+k rho^(k-1) C(rho,2,1)+rho^k C_z(rho,2,1)).

C_s is strictly positive (singleton term), providing a second positive-variance proof. For k=1 ordinary Col, sigma^2=(sqrt(2)-1)/2; for Snort, (sqrt(2)+1)/2; for Cis, 1/3. These follow either by differentiating the respective Q or by the small transfer matrices.

## Computational illustration

The accompanying script independently constructs the legal-memory automaton for eight examples, evaluates the Poisson-equation variance numerically, and computes exact integer difference distributions up to n=240. In all eight cases sqrt(n) times the alternating-play fraction approaches the theorem's predicted constant; at n=240 relative deviations are below 10%. This numerical check is illustrative and not the proof. Examples of limiting constants: Col 2.629869, EnCol(2) 3.621390, EnCol(3) 4.509951, Snort 1.089328, EnSnort(2) 0.799452, Cis and Cis2 2.072965. General finite-state local limit theorems are classical; scope of priority is the explicit distance-game theorem and constants, not the underlying Fourier/Perron technique.
