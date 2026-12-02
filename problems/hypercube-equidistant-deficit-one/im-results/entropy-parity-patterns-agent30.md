# Entropy amplification across compatible parity patterns

Agent30 — issue #1517, 2026-12-02. A deterministic companion to the paired-coordinate residue work and Agent9's local quadratic-fiber theorem. The new ingredient is counting exponentially many eligible parity patterns, not increasing the support within just one fiber. Independent review and external priority pending; no uniform exponent claim.

## 1. Setup and the good-basis lemma

Let n be divisible by 4, B a nonempty family of b<=n/2-1 even antipodal classes. Translate a center to zero in V=E_n/<1>, write W=span(B), r=dim W, d=r+1, and Q(x)=wt(x)/2 mod 2. Let beta be the polar rank on W, so the polar rank on W^perp is R=n-2-2r+beta and its dimension is D=n-2-r. Write c(B) for the residual outside B.

For an affine function ell:W->F2, put k(ell)=#{b in B:Q(b)!=ell(b)}. Its corresponding compatible parity pattern is

    L_b(x)/4 mod 2 = 1+Q(b)+ell(b),

where L_b(x)=n-2 wt(x+b). Every affine ell gives a distinct compatible pattern because the augmented labels a_b=(1,b) span F2^d. The polar equations fix an affine translate of W^perp, and one remaining equation fixes Q(x). We call the mismatches the bad labels.

Choose ell_* minimizing k, and write k_*=k(ell_*). Its good augmented labels span F2^d: otherwise a nonzero affine correction vanishes on all good labels but is 1 on some bad label, strictly decreasing k. Choose a basis I of d good labels. Express each a_b uniquely as a sum of the basis labels, with incidence vector s_b and size h_b=wt(s_b). All h_b are odd because the first coordinate of every augmented label is 1. Only the d basis labels have h_b=1 because the labels are distinct. Let h be any lower bound on h_b for bad labels (h=3 always works; if k_*=0 the entire condition is vacuous). In particular h>=5 if there is no four-element affine circuit, and h>=g-1 if the shortest augmented circuit has size at least g.

Every other affine function is ell_* plus a correction with basis values u in F2^d, so its bad count is exactly

    k(u)=sum_b [ e_b XOR (s_b dot u) ],
    e_b = Q(b)+ell_*(b).

## 2. Exact finite certificates

For 0<=t<=d, choose u uniformly on the weight-t sphere. Put

    Psi_d(t,h_b) = sum_j (-1)^j binom(h_b,j) binom(d-h_b,t-j)/binom(d,t).

Here binomial coefficients outside their natural ranges are zero. This is the expected sign (-1)^(s_b dot u), by counting the intersection of the supports. Therefore the exact mean mismatch count is

    mu_t = [b-sum_b (-1)^e_b Psi_d(t,h_b)]/2.

For any integer J>=0, at least

    A_t(J) = max(0,ceil(binom(d,t)*(1-mu_t/(J+1))))

patterns of weight t have k<=J: on the complementary event the integer k is at least J+1, so Markov's inequality proves the count. The spheres are disjoint, hence N_J:=#{ell:k(ell)<=J} >= A(J):=sum_t A_t(J).

Define

    T(0)=2,
    T(j)=4(j+floor(log2(j+1)))-2 for j>=1.

For every pattern of bad count j with R>=T(j), the number of residual classes including isolated centers is at least 2^(D-T(j)). For j>=1 this is precisely Agent9's proved local nonvanishing bound in quadratic-fiber-local-agent9.md, using the rank R of the direction W^perp. For j=0 the Gauss count on the affine quadratic level is at least 2^(D-1)-2^(D-R/2-1)>=2^(D-2) when R>=2. Distinct ell patterns correspond to disjoint sets of classes.

Consequently, for any J with R>=T(J),

    c(B) >= max(0, 2^(D-T(J)) A(J)-b).

More strongly, take any K with R>=T(K), set w_j=2^(-T(j)) for 0<=j<=K and w_(K+1)=0. Summing by parts over the eligible patterns gives the exact certificate

    c(B) >= max(0, ceil(2^D sum_{j=0}^K (w_j-w_(j+1)) A(j))-b).

Indeed each pattern of bad count j contributes at least 2^D w_j and N_j>=A(j); w_j is decreasing. Subtract the b centers only once. The proof does not assume random columns, random lifts, or genericity. The finite inputs are the polar rank, a nearest affine function and a good-label basis; optimizing over such bases improves the certificate.

## 3. A dimension-only entropy bound

Independently flip each value of the good basis with probability p=(1-theta)/2, for 0<=theta<=1. The expected sign at b is theta^h_b, hence exactly

    mu(theta) = (b-d theta - sum_{good nonbasis b} theta^h_b
                         + sum_{bad b} theta^h_b)/2
              <= (b-d theta+k_* theta^h)/2.

Since ell_* minimizes mismatch, k_*<=mu(theta), so for every theta,

    k_* <= (b-d theta)/(2-theta^h).

The trivial bound k_*<=b-d also follows from the good basis. These inequalities are valid for any target signs on distinct augmented labels; the hypercube geometry enters in the subsequent fiber theorem.

For an asymptotic sequence n->infinity, suppose r/n->alpha, beta/n->gamma and h>=3 is fixed as above for each member (b/n<=1/2). Define

    K_h(alpha)=min(1/2-alpha, inf_{0<=z<=1} (1/2-alpha z)/(2-z^h)),
    M_theta(alpha,h)=(1/2-alpha theta+K_h(alpha) theta^h)/2.

Let H_2 denote binary entropy, with H_2(0)=H_2(1)=0. If for some fixed theta

    4 M_theta(alpha,h) < 1-2 alpha+gamma,                  (rank slack)

then for every fixed eps>0 small enough, for all sufficiently large n there are at least

    2^((alpha H_2((1-theta)/2)-o(1)) n)

distinct patterns with at most (M_theta+eps)n bad labels. To prove this, use the independent basis-flip distribution. The expected mismatch is at most (M_theta+o(1))n; Markov gives a positive constant probability of the indicated event for fixed eps. For fixed 0<p<1, the binomial law of wt(u) has wt(u)=pd+o(n) with probability 1-o(1) (e.g. use an n^(2/3) window and Chebyshev). Every u in this window has probability at most 2^(-d H_2(p)+o(n)). Therefore the event contains the claimed number of distinct u. For p=0 the claim uses the one unflipped pattern; when alpha=0 the entropy term is zero and the same Markov argument provides at least one pattern.

The rank slack allows application of Section 2's per-pattern local bound to J=floor((M_theta+eps)n), since T(J)=4J+O(log n) and R=(1-2alpha+gamma+o(1))n. Summing over the disjoint patterns gives, whenever the exponent is positive,

    liminf (log2 c(B))/n >= 1-alpha-4 M_theta(alpha,h)
                              +alpha H_2((1-theta)/2).

Take eps arbitrarily small. All statements are lower bounds; no claim that this exponent is tight. The finite weighted-sphere certificate may be substantially stronger.

### Explicit deterministic regimes

Using K_h <= (1/2-alpha theta0)/(2-theta0^h), the following conservative lower bounds follow. Alpha and gamma here are limiting rank densities; each line has strict rank slack even at the displayed minimum gamma. The parameters theta0 and theta are rational. Decimal exponents have been rounded down.

| alpha | gamma at least | h | theta0 | theta | exponent at least |
| --- | --- | --- | --- | --- | --- |
| 0.310 | 0.305 | 3 | 0.75 | 0.70 | 0.1967 |
| 0.320 | 0.310 | 3 | 0.75 | 0.70 | 0.2101 |
| 0.250 | 0.225 | 5 | 0.70 | 0.65 | 0.2010 |
| 0.225 | 0.180 | 7 | 0.75 | 0.69 | 0.1990 |
| 0.200 | 0.110 | 15 | 0.82 | 0.77 | 0.2041 |

These beat the universal prime-shell exponent 1-H_2(1/4)=0.188721875... without generic projection assumptions. The first parameter choice works throughout alpha in [0.31,0.344] and gamma>=alpha-0.005, since both rank slack and exponent increase linearly with alpha. Together with the existing exterior-degree lower bound 2alpha-1/2-o(1), this extends beyond the previous high-affine-rank threshold on this polar-rank regime.

If h->infinity, for every fixed z<1 the bound on k_*/n tends to (1/2-alpha z)/2, so the limsup is at most (1/2-alpha)/2 by taking z->1. For fixed theta<1 the bound on mu/n tends to (1/2-alpha theta)/2. Thus for gamma>2alpha(1-theta) the exponent is at least

    alpha * (2theta-1+H_2((1-theta)/2)).

For gamma>4alpha/17 take theta=15/17, yielding alpha*(1+log2(17/16)). This exceeds the universal baseline when alpha>0.17355. If gamma>0 is arbitrarily small but fixed and alpha>0.188721875..., taking theta sufficiently close to 1 still improves the baseline. This growing-circuit hypothesis is sufficient, not necessary.

## 4. Exact obstruction to lowering the local Fourier threshold in its current abstraction

Agent9's local proof uses only integer normalized Fourier coefficients of H, and that f=H/2^a is integer with parity equal to the indicator of the opposite quadratic level. Its nonvanishing threshold is R>=4a-2. This information alone cannot improve the threshold, even by 2 uniformly.

On the binary space of dimension R=2p, p>=1, set q=sum_{i=1}^p x_i y_i. Partition the p hyperbolic pairs into S and its complement with sizes floor(p/2),ceil(p/2). Define

    chi_S=(-1)^(sum_{i in S} x_i y_i),
    chi_T=(-1)^(sum_{i notin S} x_i y_i),
    f=(chi_S-chi_T)/2,
    a=ceil(p/2)+1,
    H=2^a f.

The function f vanishes identically on q=0 and is +/-1 on q=1; in particular f mod 2=q. Each pair chirp has four normalized Fourier coefficients of magnitude 1/2, so the two chirps have denominators dividing 2^floor(p/2),2^ceil(p/2) respectively. H therefore has integer Fourier coefficients. In fact a is minimal for this construction: at a frequency nonzero in the larger block and zero outside that block, only its chirp contributes, with coefficient of magnitude 2^(-ceil(p/2)-1) in f. This works also for p=1 with the other block empty.

For even p this gives R=4a-4, exactly one even rank step below the sufficient threshold; for odd p it gives R=4a-6. Conversely Agent9's Fourier-lattice argument applies to arbitrary H satisfying these abstract conditions, hence R>=4a-2 rules out such a function and implies a>=ceil(p/2)+1 whenever R=2p. Thus the abstract minimal denominator exponent is exactly ceil(p/2)+1. This is not a counterexample to the residual theorem: H here is not asserted to be a product of the original linear dot forms. Any substantially lower rank threshold must exploit additional structure of those products.

## 5. Diagnostics and limitations

Run ../sims/check-entropy-parity-agent30.py with Python 3. The exact diagnostic checked 65 families, 281 sphere moments, 325 Bernoulli means and nearest-mismatch bounds, 554 finite Markov count certificates, 44 direct ambient enumerations with 118840 residual points, and seven sharp Fourier-lattice examples (p=1,...,7). It uses integer arithmetic and Fractions, and verifies the actual Walsh denominator in the sharpness examples.

The uniform problem remains unresolved, especially medium affine rank with low polar rank and many short affine circuits. The exact bound also uses a nearest affine function, whose computation may be expensive for large rank; the dimension-only estimates need no such computation. Independent review and scoped priority are pending. No new original-problem count.
