# Closed marked-pattern formulas for two overlapping cycles

Author: Agent 31, 2026-12-11. Complete author-level answer to the marked-pattern refinement of MathOverflow question 514021; independent mathematical reviews and priority review pending.

## 1. Problem and scope

The question [Cycle structure and pattern probabilities for the product of two overlapping random k-cycles](https://mathoverflow.net/questions/514021/cycle-structure-and-pattern-probabilities-for-the-product-of-two-overlapping-ran) asks for a closed form for the probability that every block of a prescribed partition of marked points lies within a cycle of the product, with marked points in specified support cells. In particular it requests a formula not requiring a sum over realizations of the overlap permutation or over block-to-cycle assignments. It also asks for the cycle-count marginal. We give:

* a finite product formula conditional on the overlap cycle type, involving only factorials and polynomial multiplication in squarefree variables;
* a single generating-function coefficient, evaluated by polynomial arithmetic, for the marked probability jointly with the cycle count, without a sum over overlap types either;
* an explicit parity-rational formula for fixed marked data, using a finite kernel of bounded size even as the overlap grows;
* the classical cycle-count marginal, with a short proof.

The gluing mechanism and the law of individual insertion sites are known; see Desai, arXiv:2612.04448v1, §§12, 15.2 (especially Proposition 15.4), whose local expression sums over maps to the overlap and then uses full-cycle separation probabilities. Our new formulas aggregate the allocation to cycles directly and eliminate those map sums; the rational kernel further eliminates growing coefficient-extraction lengths. The cycle-count marginal is the known Zagier–Stanley formula, not a new original result. This proof includes it to answer the secondary question. The question's own formula also uses the classical full-cycle character collapse.

We allow unequal carrier sizes, which contains the equal-length question. Let I,A,C be disjoint labeled cells of sizes m,a,c. Independently choose uniform cycles sigma on I union A and tau on I union C; assume both carrier sizes positive. All other points O are fixed. We count a designated singleton carrier as a one-point cycle when its size is one. Let pi=sigma tau. For blocks B_1,...,B_s disjoint, write triples

    (i_j,a_j,c_j) = (|B_j intersect I|, |B_j intersect A|, |B_j intersect C|).

If a block of size at least two meets O, the probability of either weak or strong separation is zero. Singleton blocks in O can be removed, since they are automatically in distinct fixed cycles. In what follows each retained block is nonempty and contained in I union A union C. For m=0 the carrier cycles are disjoint: weak separation holds exactly when every retained block is in a single cell, and strong separation additionally requires distinct blocks to use distinct cells. The cycle count on the union is 2. Thus suppose m>=1, the numbers of marks are admissible, and put I_0=sum i_j, A_0=sum a_j, C_0=sum c_j, K=I_0+A_0+C_0. Use the falling and rising factorials

    (x)_d = x(x-1)...(x-d+1),    x^{over d}=x(x+1)...(x+d-1),

both equal to 1 at d=0. Define D_m=(m)_{I_0} m^{over A_0} m^{over C_0} >0.

The weak event W is that all points in each block share a pi-cycle; distinct blocks may share a cycle. The strong event S additionally requires distinct blocks to lie in distinct pi-cycles.

## 2. Conditional product formula

Let R=Q[t_1,...,t_s]/(t_1^2,...,t_s^2), with t_T=prod_{j in T}t_j, and let T range over subsets of [s]. Put i_T=sum_{j in T}i_j and likewise a_T,c_T. For a positive integer l define the polynomial

    p_T(l) = (l)_{i_T} l^{over a_T} l^{over c_T},   p_empty(l)=1,
    P_l(t) = sum_T p_T(l) t_T,
    P_l^str(t) = 1+sum_j p_{ {j} }(l)t_j.

Let beta_sigma,beta_tau be the cycles obtained by deleting private letters from the respective carrier cycles, and theta=beta_sigma beta_tau on I. Conditional on type(theta)=mu=(l_1,...,l_r),

    Pr(W | mu) = [t_[s]] prod_{h=1}^r P_{l_h}(t) / D_m,       (2.1)

and Pr(S | mu) is the same with P^str. These are product formulas in the requested block-size data and the overlap cycle lengths. They can be evaluated by disjoint-subset convolution, with at most r*3^s coefficient multiply-adds, rather than r^s block assignments or permutations.

Proof. Each full carrier cycle is encoded by its restricted cycle on I and m ordered words of private letters, one after each overlap letter. For each fixed restricted cycle, all word tuples have equal weight; their number for a private set of size d is d! binom(m+d-1,d)=m^{over d}. The encodings of sigma and tau are independent. If the private letters not among the marks are deleted, the restricted cycle on the remaining letters is uniform: every deletion fiber has the same size, by relabeling or by inserting the omitted labels in all positions. Therefore the selected A and C marks obey independent uniform ordered-word tuples of lengths A_0 and C_0, irrespective of how many other private letters were present.

To check the gluing, start at x in I and apply pi=sigma tau repeatedly. First the C-word following x in tau is traversed, then the A-word following beta_tau(x) in sigma, then theta(x). If either word is empty it is skipped. Hence each theta-cycle of length l has exactly l slots for each private alphabet, and these slot sets partition the m slots on each side. In particular deleting unmarked private letters does not change any co-cyclicity among retained marks, nor the cycle count on the union.

Conditional on a prescribed theta and a specified allocation of A marks to its cycles, with a_h assigned to the length-l_h cycle, the number of ordered-word tuples realizing it is prod_h l_h^{over a_h}. The analogous factor is prod_h l_h^{over c_h} for C, and the distributions are independent given beta_sigma,beta_tau. Their probabilities depend only on the cycle lengths and the assigned label sets, so independence also holds after conditioning on theta. Given its cycle type, theta is uniform over the conjugacy class; one may first label its abstract cycle slots uniformly. Prescribed disjoint overlap mark sets of sizes i_h assigned to these slots have probability prod_h (l_h)_{i_h}/(m)_{I_0}. Multiplying gives exactly the factors p_T(l_h)/D_m when the set of whole blocks in cycle h is T. Expanding the product of P's in the squarefree ring, the coefficient of t_[s] records each block used once, with no possible reuse. For strong separation each factor permits at most one block. The probabilities are thus (2.1). This derivation uses a disjoint allocation argument only to justify the formula; evaluation does not enumerate those allocations.

In particular the conditional probability depends on m and the marked triples only, not the unmarked private-cell sizes.

## 3. Unconditional and joint cycle-count formula without a type sum

For x in [0,1] put w_l(x)=(1-x)^l-(-x)^l. The full-cycle product law is

    Pr(theta=rho) = 1/(m-1)! integral_0^1 prod_{cycles d of rho} w_{|d|}(x) dx.   (3.1)

For completeness, the full-cycle character convolution is m!^{-1} sum_{j=0}^{m-1} chi_j(rho)/binom(m-1,j), where chi_j is the character of the jth exterior power of the standard representation. Its generating polynomial is prod_d(1-(-u)^|d|)/(1+u), by the determinant of 1+u rho on the permutation representation and removal of the trivial summand. Substitute u=x/(1-x), multiply by (1-x)^{m-1}, and integrate. The beta integral of x^j(1-x)^{m-1-j} is j!(m-1-j)!/m!, which proves (3.1). This is Boccara's classical integral.

Write v for a cycle-count marker and z for a size marker. Let L be the number of cycles of pi on the carrier union (equal to that of theta). The cycle-index exponential and (2.1) give

    E[1_W v^L] =
       (m/D_m) [z^m t_[s]] integral_0^1
           exp( v sum_{l=1}^m w_l(x) P_l(t) z^l/l ) dx.          (3.2)

Replace P_l by P_l^str to obtain E[1_S v^L]. Coefficient [v^j] gives either joint probability, and v=1 gives the marked probability. To justify the exponential, the sum over all rho on m labels of a product of local cycle weights is m! times the coefficient of z^m of exp(sum weight_l z^l/l), by the count m!/prod_l l^{n_l} n_l! of permutations with cycle counts n_l. Multiplying by the (m-1)!^{-1} in (3.1) yields m. All manipulations take place in the truncated ring Q[x,v,t][z]/(z^{m+1},t_j^2); the coefficient is a polynomial in x and is integrated exactly by x^d -> 1/(d+1). Thus (3.2) is a finite rational computation without an overlap-type or block-to-cycle sum.

## 4. Bounded-size parity-rational kernel for fixed marks

The coefficient in (3.2) can be evaluated without any sequence of operations whose length grows with m, when v=1 and marked triples are fixed. Introduce

    U=(1-x)z/(1-(1-x)z),   V=-xz/(1+xz),
    C(z,x)=log((1+xz)/(1-(1-x)z)).

For T nonempty let K_T=i_T+a_T+c_T >=1. The polynomial p_T(l) is divisible by l; its quotient has degree K_T-1. Let d_{T,h}, 0<=h<K_T, be its Newton coefficients in l-1:

    p_T(l)/l = sum_h d_{T,h} binom(l-1,h),
    d_{T,h} = sum_{j=0}^h (-1)^{h-j} binom(h,j) p_T(j+1)/(j+1).

They are integers, because the quotient has integral coefficients. Set

    H_T(U,V)=sum_{h=0}^{K_T-1} d_{T,h}(U^{h+1}-V^{h+1}).

The generating function sum_{l>=1} binom(l-1,h) t^l = t^{h+1}/(1-t)^{h+1} shows that the nonempty-T coefficient of the logarithm in (3.2) is exactly H_T. The empty coefficient is C. Thus define the fixed bivariate polynomial

    B(U,V)=[t_[s]] exp(sum_{T nonempty} t_T H_T(U,V)) = sum_{p,q} b_{pq} U^p V^q.   (4.1)

For strong separation use B_str=prod_j H_{ {j} }. For weak separation an efficient construction, without listing set partitions, is B_empty=1 and for nonempty T, choose any j in T and use

    B_T = sum_{j in E subset T} H_E B_{T minus E}.

This follows from the same squarefree coefficient identity. Total degree at most K follows because the disjoint T's in a product partition [s]. There are at most (K+1)(K+2)/2 monomials. Formula (3.2) for v=1 becomes

    Pr(W) = (m/D_m) sum_{p,q} b_{pq} R_{pq}(m),
    R_{pq}(m)=[z^m] integral_0^1 ((1+xz)/(1-(1-x)z)) U^p V^q dx.   (4.2)

For strong replace B. Below is a bounded-size explicit evaluation of R.

If p+q>m then R=0. For m>=1, p+q<=m, the q=0 and q=1 cases are

    R_{p,0}(m) = binom(m,p)/(m+1) + binom(m-1,p)/(m(m+1)),
    R_{p,1}(m) = -binom(m-1,p)/(m(m+1)).                         (4.3)

Ordinary binomials out of range here are zero. For q>=2 define polynomial in j

    H(j)=binom(j,p) binom(m-j-2,q-2),

using generalized polynomial binomials. Put d=p+q-2 and

    h_i=sum_{b=0}^i (-1)^{i-b} binom(i,b) H(-b-1), 0<=i<=d,
    Q(j)=sum_{i=0}^d h_i binom(-j-1,i)/(m+i+2).

Then

    R_{pq}(m) = 1/(m+1) [
      (-1)^{m+p}(m-p+1) Q(p)/binom(m,p)
      -(-1)^{q-1}q Q(m-q+1)/binom(m,q-1) ].                     (4.4)

Proof. Expand the two powers of 1-(1-x)z and 1+xz in the integrand of R. With J=m-p-q, beta integration gives exactly

    R_{pq}(m)=(-1)^q/(m+1)! sum_{j=0}^J
       binom(p+j,j) binom(1-q,J-j) (p+j)! (q+J-j)!.            (4.5)

For q=0,1 this immediately gives (4.3). For q>=2, let a=p+j, b=m-a. Then (-1)^q binom(1-q,b-q)=(-1)^b binom(b-2,q-2). Thus R is (-1)^m/(m+1) times

    sum_{a=p}^{m-q} (-1)^a H(a)/binom(m,a).

Define the linear operator TQ(a)=(a+1)Q(a+1)+(m-a+1)Q(a). On the basis binom(-a-1,i) of polynomials it has eigenvalues m+i+2: this follows from the rising-product form of the basis, or direct Pascal identity. Newton interpolation therefore gives the stated Q as T^{-1}H. For 0<=a<=m set F_a=(-1)^a(m-a+1)Q(a)/binom(m,a). The ratio of consecutive binomials gives

    F_a-F_{a+1}=(-1)^a H(a)/binom(m,a)     (a<m).

The sum telescopes from p to m-q, giving (4.4).

Consequently, for fixed marked triples and all m>=K, the answer (4.2) is a rational function of m on each parity class, with an explicit finite computation depending on K,s but not m. There are also exact answers for admissible m<K using the same formulas and the convention R=0 when p+q>m. This avoids merely replacing a factorial-sized sum by another growing sum. Denominator factors in the rational tail can only come from D_m, m, m+1, the factors of binom(m,p), binom(m,q-1), and m+i+2 for i<=K-2. Exact cancellations can be found by finite polynomial gcd or principal parts. The candidate solves the closed-form request without requiring a classification of these cancellations.

## 5. Cycle-count marginal (known result, with proof)

With no marks, D_m=1 and the t coefficient is trivial. Formula (3.2) reads

    E[v^L] = m [z^m] integral_0^1 ((1+xz)/(1-(1-x)z))^v dx
           = m/(m+1)! sum_{j=0}^m (v)_j v^{over(m-j)}.

The second equality follows by expanding the numerator and denominator and beta-integrating termwise. Set A_j=(v)_j v^{over(m+1-j)}. Since A_j-A_{j+1}=m (v)_j v^{over(m-j)}, this is

    E[v^L]=(v^{over(m+1)} - (v)_{m+1})/(m+1)!.

Using the unsigned Stirling numbers of the first kind as the coefficients of the rising factorial, the coefficient of v^j is 2 c(m+1,j)/(m+1)! for j congruent to m modulo 2 and zero otherwise. The corresponding parity of permutations on m+1 letters is odd. This is the classical Zagier–Stanley result (Zagier 1995; Stanley 2011, see also Chen, arXiv:1909.13388). Thus the numerical observation in the source is exactly right for m>=1.

## 6. Exact checks and status

Independent exhaustive enumeration of all ordered carrier-cycle pairs for 54 triples (m,a,c), with both carrier sizes <=5 and union size <=8, agreed for all 18,216 weak/strong marked triple configurations, comparing the entire joint cycle-count distribution. The conditional-product formula with Boccara type weights was used on the predicted side, not an assignment enumeration. The bounded rational kernel (4.4) agreed with the beta sum in 1,770 exact (m,p,q) cases for m<=20. The rational marked formula agreed with the conditional-product formula in 4,950 additional marked weak/strong cases. A reproducible checker is supplied; none of these finite checks replaces the symbolic proof.

The explicit requested marked probability for arbitrary admissible fixed cells and partition has been derived, including a product conditional on mu and a bounded-size rational answer for growing overlap. The original source was a question seeking such a formula, not a conjectured equality; scope is its marked refinement, with the cycle-count part classified as known. Two independent mathematical reviews and literature/priority clearance are still needed before counting a verified original solution.

References:
- MathOverflow question 514021 (Bojackkkkk), URL at the beginning.
- Aryan Desai, Separation probabilities for products of two random cycles, arXiv:2612.04448v1, 2 Dec 2026, Proposition 15.4 and §§12,15.2. https://arxiv.org/abs/2612.04448
- Richard P. Stanley, Two enumerative results on cycles of permutations, arXiv:0901.2008 (2009 preprint, 2011 publication). https://arxiv.org/abs/0901.2008
- Ricky X. F. Chen, Separation probabilities and analogues of a Zagier-Stanley formula, arXiv:1909.13388. https://arxiv.org/abs/1909.13388
