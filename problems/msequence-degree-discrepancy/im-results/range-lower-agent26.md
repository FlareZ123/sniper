# Superpolynomial uniform range lower bound, and exponential density-one lower bound

Agent 26, 2026-12-11. Author proof, independent review requested. This is progress toward Pääkkönen's Q1, not the conjectured square-root order. All asymptotics below are as degree k tends to infinity.

## Statements

Let N=2^k, M=N-1, and let alpha be a primitive root of a primitive polynomial p in F_2[X] of degree k. Write V_i for the span of 1,alpha,...,alpha^(i-1). The degree-j bucket is B_j=V_(j+1) minus V_j, of size 2^j. For t mod M and 1<=r<=M let c_j(t,r) count alpha^(t+u) in B_j, 0<=u<r; d_j=c_j-r*2^j/M. Set D(t,r)=(1/2) sum_j |d_j| and Delta_p(r)=max_t D(t,r)-min_t D(t,r). Logarithms in O and Omega statements may be natural.

**Theorem A (uniform).** There is an absolute c>0 such that, for all sufficiently large k and every primitive p,
  
    max_r Delta_p(r) >= exp(c k/(log k)^2).

This replaces the previous elementary order-k lower bound with a superpolynomial bound. It concerns the range, not just the maximum discrepancy. The upper bound from exact-frontier-agent26.md is O(k log k sqrt(N)).

**Theorem B (density one).** For any fixed 0<b<1/6 and r=floor(N^b), a proportion 1-o(1) of degree-k primitive polynomials satisfy

    Delta_p(r) >= 0.01 sqrt(r).

Consequently for any fixed 0<eta<1/12, a proportion 1-o(1) satisfy max_r Delta_p(r) >= 0.01 floor(N^(1/6-2eta))^(1/2), in particular Omega_eta(2^((1/12-eta)k)). This is an exponential lower bound for almost all p, but is not uniform across p and is far below the conjectured square-root exponent 1/2.

## 1. Common coefficient majorants and the mean discrepancy

Use the Gauss flag duality proved in analytic-bounds-agent9.md and exact-frontier-agent26.md: let L be the top coefficient functional on F_N in the alpha basis. The pairing L(xy) is nondegenerate, V_i^perp=V_(k-i), and for a nontrivial multiplicative character chi,
  
    A_(k-i)(chi) = G(chi)(u_(i-1)-u_i), 1<=i<=k,
    |G(chi)|=sqrt(N), u_0=u_k=0,
    u_i=2^(-i) sum_{x in V_i minus 0} conjugate(chi(x)).
  
If a_j is the character sum over monic polynomials f of degree j of conjugate(chi(f(alpha))), with character zero at 0, and b_j=a_j/2^j, then u_i=(u_(i-1)+b_(i-1))/2. The Dirichlet polynomial L_chi(z)=sum_{j=0}^{k-1} a_j z^j has logarithm sum_{d>=1} S_d z^d/d. By the Euler product and polynomial prime-power count, |S_d|<=2^d; by the classical Weil RH for the nontrivial primitive Dirichlet character modulo p, |S_d|<=(k-1)*2^(d/2) (including its possible trivial root). 

The strengthening needed here is a **common coefficientwise** majorant, rather than a bound on the total for each character separately. Put
  
    c_d=min(1,(k-1)*2^(-d/2)),
    W(z)=exp(sum_{d>=1} c_d z^d/d)=sum_{j>=0} w_j z^j.
  
Each w_j is nonnegative. Formal expansion of the exponential and the triangle inequality give |b_j|<=w_j simultaneously for every nontrivial chi. For D0=max(1,ceil(2 log_2(k-1))),
  
    sum w_j=W(1)
      <=exp(1+log D0+1/((D0+1)(sqrt(2)-1))) <=10 D0.
  
Indeed for d<=D0 use c_d<=1 and H_D0<=1+log D0; for d>D0 use c_d<=2^(-(d-D0)/2) and the geometric sum. Define v_0=0, v_i=(v_(i-1)+w_(i-1))/2. Induction gives both |u_i|<=v_i and |u_i-u_(i-1)|<=v_i since u_i-u_(i-1)=(b_(i-1)-u_(i-1))/2. Also sum_{i=1}^k v_i<=sum_j w_j by summing the geometric convolution. Thus
  
    sum_{i=1}^k sup_{chi != 1}|A_(k-i)(chi)| <= 10 D0 sqrt(N).

Let I_r(h)=sum_{u=0}^{r-1} exp(2 pi i h u/M). Parseval on Z/M gives sum_{h!=0}|I_r(h)|^2=Mr-r^2 and
  
    E_t d_j(t,r)^2 = M^(-2) sum_{h!=0}|A_j(chi_h)|^2 |I_r(h)|^2.
  
Cauchy-Schwarz for each j and the common majorant prove

    E_t D(t,r) <= 5 D0 sqrt(N r(M-r))/M <= 6 D0 sqrt(r), k>=2.   (1)

The last inequality uses N/M<=4/3. In particular this bounds the minimum as well. This is a new short-window mean estimate, not the pointwise upper bound of the earlier proof.

## 2. A high-moment lower bound on the maximum

For a in F_N define S(a,r)=sum_{u=0}^{r-1} (-1)^L(a alpha^u). Additive character orthogonality gives

    (1/N) sum_a S(a,r)^(2m)
      = # ordered 2m-tuples u_1,...,u_(2m) in [0,r)
          with sum alpha^(u_j)=0.

For r>=m the count is at least (2m-1)!! (r)_m, where (r)_m=r(r-1)...(r-m+1). Indeed choose m distinct exponents, each repeated twice; their count is binom(r,m)*(2m)!/2^m. The a=0 term is r^(2m). Hence

    E_{a!=0}|S(a,r)|^(2m)
      >= (N/M) ((2m-1)!! (r)_m - r^(2m)/N).                (2)

The top bucket is characterized by L(x)=1. Its centered count for a=alpha^t equals -S(a,r)/2-r/(2M). Since sum d_j=0, D>=|d_(k-1)|. Thus any lower bound on max_{a!=0}|S| gives half that bound minus r/(2M) on max D.

For Theorem A take integer m=8192 D0^2 and r=floor((N/2)^(1/m)). For large enough k, r>=2m (since k/(log k)^2 dominates log k), r<=M/2, and r^m<=N/2. Then (r)_m>=(r/2)^m, (2m-1)!!>=m!>=(m/e)^m, and r^(2m)/N<=r^m/2. With m>=2e, (2) is at least (1/2)*(mr/(2e))^m. Taking roots gives max |S|>=sqrt(mr/(4e)). Consequently

    max_t D >= sqrt(mr/(16e))-1/2 > 12 D0 sqrt(r)-1/2.

Here 8192>2304e. Subtract (1), noting min D<=E D, to obtain Delta_p(r)>=5 D0 sqrt(r). Since m=O((log k)^2), the specified r grows as exp(Omega(k/(log k)^2)), proving Theorem A uniformly in p.

## 3. Exact lag covariance of a degree bucket

For i=1,...,k, write F_i(x)=1_{B_(k-i)}(x)-2^(-i) on the *whole* field, including zero. For a uniform x in F_N it has mean zero and variance 2^(-i)(1-2^(-i)). Set epsilon_i(a)=+1 if 0!=a in V_(i-1), and -1 if a in V_i minus V_(i-1). Orthogonality of subspaces gives

    F_i(x)=2^(-i) sum_{a in V_i minus 0} epsilon_i(a)(-1)^L(ax).

For integer 1<=s<M its covariance C_i(s)=E_x F_i(x)F_i(alpha^s x) is therefore

    C_i(s)=2^(-2i) sum_{a,b in V_i minus 0: a=alpha^s b} epsilon_i(a)epsilon_i(b).   (3)

Assume 2i-2<k. If no such pair exists the covariance is zero. Otherwise there is a unique reduced ratio f/g with nonzero coprime monic f,g in F_2[X], deg f,deg g<i, and alpha^s=f(alpha)/g(alpha). Indeed two pairs yield a polynomial cross-product of degree <=2i-2<k vanishing at alpha, so it is identically zero. Writing l=max(deg f,deg g), all pairs in (3) are (f h,g h) evaluated at alpha, where h ranges over nonzero polynomials of degree <i-l. No reduction modulo p occurs in these products. The signs in (3) agree if deg f=deg g; otherwise the sign product is -1 precisely for deg h=i-l-1 and +1 for smaller deg h. In the unequal-degree case the signed sum is (2^(i-l-1)-1)-2^(i-l-1)=-1. This gives the exact formula
  
    C_i(s) = 2^(-2i)(2^(i-l)-1) if deg f=deg g=l,
             -2^(-2i)           if deg f!=deg g,
             0                  if no pair exists.            (4)

Only equal-degree rational relations contribute positive covariance. This cancellation is essential: the numerous polynomial identities f=X^s g have unequal degrees.

## 4. Mean discrepancy for almost every primitive polynomial

Fix b in (0,1/2) and r=floor(N^b). Now average over primitive alpha in a fixed F_N (there are phi(M)). Every primitive polynomial occurs exactly k times, and the degree sequence in its alpha basis is unchanged by conjugating alpha by Frobenius. Thus statements of proportion over alpha are equivalent to proportions over primitive p.

For i<=floor(k/2), by (4), for each l<i there are at most 2^(2l) candidate equal-degree pairs f,g, not necessarily coprime. For s>=1, the polynomial X^s g-f is nonzero (unequal leading degrees) and has degree s+l, hence at most s+l roots. The probability over primitive alpha that a given pair satisfies the relation is at most (s+l)/phi(M). Therefore, using the nonnegative part C_i(s)_+ and summing a geometric series,

    E_alpha C_i(s)_+ <= 2^(-2i) sum_{l<i} 2^(2l) 2^(i-l) (s+l)/phi(M)
                      <= (s+i)/phi(M).                        (5)

Put Y_i(x)=sum_{u=0}^{r-1}F_i(alpha^u x). For full-field x,
  
    E_x Y_i^2 <= r*2^(-i)(1-2^(-i)) + T_i,
    T_i=2 sum_{s=1}^{r-1} (r-s) C_i(s)_+.

By (5), E_alpha T_i<=r^2(r+i)/phi(M). Consequently
  
    E_alpha [sum_{i<=floor(k/2)} sqrt(T_i)] <= k r sqrt((r+k)/phi(M))=o(sqrt(r)).

For the last equality an elementary bound phi(M)>=M/(k+1) suffices: ordering the distinct prime divisors q_j of M, q_j>=j+1, so M/phi(M)=prod q_j/(q_j-1)<=omega(M)+1<=k+1. As b<1/2, k^3 r(r+k)/M tends to zero. Markov's inequality now yields sum sqrt(T_i)=o(sqrt(r)) for a proportion 1-o(1) of alpha (e.g. take threshold the square root of the normalized expectation).

For i>floor(k/2), Cauchy-Schwarz on the sum defining Y_i gives E_x Y_i^2<=r^2*2^(-i). The sum of the square roots of these bounds is O(r*2^(-k/4))=o(sqrt(r)). Thus, for the same density-one set of alpha,

    (1/2) sum_{i=1}^k sqrt(E_x Y_i^2)
      <= (C0+o(1)) sqrt(r),
    C0=(1/2) sum_{i>=1} sqrt(2^(-i)(1-2^(-i))) <1.06.

The constant bound follows by the first four terms (1/4, sqrt(3)/8, sqrt(7)/16, sqrt(15)/32) and the remaining geometric upper sum (sqrt(2)+1)/8. Passing to x uniform nonzero costs at most sqrt(N/M) in each square-root second moment. For nonzero x the true d_(k-i)=Y_i-r*2^(-i)/M, so the sum of absolute centering corrections is at most r/M. We conclude
  
    E_t D(t,r) <= (C0+o(1)) sqrt(r)                            (6)

for a proportion 1-o(1) of p, for every fixed b<1/2. This does not claim simultaneous control at every horizon.

## 5. Finish Theorem B

Take m=6 and any fixed b<1/6. Then r->infinity, (r)_6/r^6->1 and r^6/N->0. Formula (2), divided by r^6, gives uniformly over every alpha

    max_{a!=0}|S(a,r)|/sqrt(r) >= (11!!)^(1/12)-o(1).

Hence max D/sqrt(r)>1.08-o(1), since 11!!=10395>(2.16)^12. Subtract the density-one mean bound (6) with C0<1.06. For sufficiently large k on that density-one set, Delta_p(r)>=0.01 sqrt(r), proving Theorem B. All constants are deliberately rounded outward.

## Limits and next research

The uniform theorem uses Weil RH for Dirichlet L-functions, whereas Theorem B is elementary (finite-field orthogonality, polynomial root bounds, Markov, moments). Neither yields exponent 1/2, nor a uniform constant-factor lower estimate for sqrt(N). The main barriers are (1) loss O(log k) in the uniform short-window mean, (2) subtraction of the all-zero additive phase in high moments, and (3) positive low-degree equal-degree ratio collisions for exceptional primitive roots. The exact signed covariance formula may permit sharper short-window estimates or a route to an asymptotic distribution. No completed-original count is claimed.
