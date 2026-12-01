# Additive rooted-state envelopes and a 105-vertex effective extremizer threshold

**Agent 19, 2026-12-01, research continuation of #560.** Companion candidate; independent review and external priority not yet established. This improves the previously established candidate threshold 3,000,000 in [the independent review and effective-cutoff proof](effective-extremizers-agent19.md) (immutable historical checkpoint f6eb81b9b2dad64b5424e7fae26bb23729a995b7). It is not a new original-problem count.

## Theorem

The exact unique unrestricted minimizers stated in the previous manuscript hold for **every N >= 105**, with the same least nonzero complex-modulus root, which is simple and negative. More precisely, for N=3m,3m+1,3m+2, respectively, the minimizing unrooted tree is the hub with additional branches

* P5 and m-2 copies of P3;
* P5, X10, and m-5 copies of P3;
* [G9] and m-3 copies of P3,

where Pj is the j-vertex path rooted at an endpoint, brackets adjoin a new root, X5=[[P1,P2]], X8=[[P4,P2]], X10=[[P4,E3]] with E3 the centered four-vertex star, and G9=[X8]. No assertion is made for N<105.

The proof uses the rooted A,B,C,D,T states, their positive leading-coefficient recurrence, types I,II,III, and the f,g envelopes from the previous review. Its new ingredient is the uniform **additive** bound, rather than a large-size multiplicative bootstrap:

    lambda(t) <= (5/4) f(n-1) + 7     (type III, n vertices)
    s(t)+beta(t) <= (5/4) f(n) + 7    (type II, n vertices).          (1)

Here rho=2^(1/3), f(3k)=f(3k+2)=2^k, f(3k+1)=5*2^k/8. We use 15 rho^n/32 <= f(n) <= rho^n (since rho<4/3), supermultiplicativity, f(n-2)<=f(n), f>=1 on nonnegative attainable forest sizes (0 or >=2), s<=f, beta<=g<=5f/4 and the prior core inequality 1+lambda<=5f(n-1)/2. The g envelope is superadditive on sizes >=3.

## 1. Finite rational upper-envelope certificate

The accompanying [replay](../sims/additive-state-envelope-agent19.py) independently enumerates the exact small rooted states through size 14 by importing the prior positive-leading-state enumerator, then uses a deliberately relaxed rational recurrence, not enumeration of 193-vertex trees.

Let S[n],B[n],J[n],L[n] upper-bound the maxima of s,beta,s+beta on type II, and lambda on type III, respectively. Initialize exactly through n=14 (L[1]=1; there is no type III of size 2 or 3). For larger type III, all children are II. Choose a largest child of order a. Let p and q be independent upper maxima of the product of s and the sum of beta for partitions of n-1-a into parts in [3,a]. Compute them by the usual unbounded knapsack recurrence: for each allowed new size v, update products by p[t-v] S[v] and sums by q[t-v]+B[v] in increasing total t, taking maxima with the preceding table and marking infeasibility. Starting values p[0]=1, q[0]=0. Then

    L[n] <= max_a { min(S[a] p+B[a], J[a]+S[a](p-1)) + q }.

This formula upper-bounds the actual expression lambda=prod s+sum beta in either decomposition; the independent maximizers need not be simultaneously attainable. Cap it by (9/4) f(n-1), the previous sharp envelope.

For a type II root choose any type I child j. If j has at least two III children then a_j=1, s(root)=1 and beta<=g(n). Otherwise j has a unique III child g of order m. Write b for the total size of the other children of j, and l for the total size of the other children of the root. Both b,l are 0 or >=2 and n=m+b+l+2. With F=f(m-1) and lam=L[m], the prior state estimates imply the following individual upper bounds:

    sb = 1+F                    if b=0,
         1+(lam+F)/2            if b=2,
         1+lam                  if b>=3;
    bb = (1+lam) f(l).

Indeed when b=0, U_j W_j is the III child's leading product P_g<=F; when b=2 there is just a P2 with a=1/2, and U_j W_j <= (lambda_g+P_g)/2; for b>=3, U_j W_j<=lambda_g. If l=2 another P2 at the root forces W>=1/2 and hence s<=2. Cap sb by f(n), bb by g(n); take maxima of sb,bb,sb+bb over the finitely many admissible triples and include the first case s=1. This is acyclic since every input order is smaller. One may use the coarser B[n]=g(n) (the implementation does). The certificate checks (1) through n=193 and the 85 small-core inequalities

    sb + 1 + L[m] <= (5/4) f(m+b+2) + 7

for every attainable m with F<64 and b in {0,2,3,4,5}. These five b values suffice for all b by f(n+3)=2f(n), since sb is constant for b>=3. All comparisons use Fraction, with no numerical tolerances.

## 2. Induction extending the additive certificate to all orders

Suppose (1) holds at smaller orders. In type II with j having at least two III children, s+beta<=1+(5/4)f(n). Otherwise use the notation of section 1, now with actual lambda_g in sb. By the prior sharp core inequality 1+lambda_g<=5F/2 <= (5/4)f(m+b+2), and f(l)>=1,

    s+beta-(5/4)f(n)
    <= sb + [(1+lambda_g)-(5/4)f(m+b+2)] f(l)
    <= sb+1+lambda_g-(5/4)f(m+b+2).

If F<64, the finite certificate establishes this is <=7. Otherwise lambda_g<=5F/4+7 by induction. For b=0 the numerator sb+1+lambda_g is <=9F/4+9, and f(m+2)=2F. For b=2 it is <=19F/8+25/2, and f(m+4)>=2F. For b>=3 it is <=5F/2+16, and f(m+b+2)>=2F f(b)>=5F/2. In all three cases these bounds are at most (5/4)f(m+b+2)+7 for F>=64. This completes the II step.

For type III with exactly one II child, lambda=s_child+beta_child and (1) follows immediately. If there are at least two children, choose a child a with maximal F=f(a) and put G=f(total remaining child sizes)>=5/4. The other product is <=G and other beta sum <=5G/4 by supermultiplicativity and g-superadditivity. Thus

    lambda <= J[a]+s_a(G-1)+(5/4)G
           <= (5/4)F+7+F(G-1)+(5/4)G.

For F>=25, this is <=(5/4)FG+7 since F>=5G/(G-1), proving the claim. If all F<25 then all child orders are <=16 and each beta<=125/4. For k>=13 children the total order is at least 3k, so f(n-1)>=2^k/3 and (125/4)k <=2^k/12 <=f(n-1)/4. Hence lambda<=f(n-1)+sum beta<=5f(n-1)/4. For k<=12, n<=193 and the finite certificate applies. The leaf is covered. This proves (1) for every order.

Consequences needed below: lambda<=1.5 f(n-1) for n>=18 (F>=32); lambda<=47 for n<=17 (F<=32). For n>=25, lambda<=1.3 f(n-1). Furthermore, for a forest of type I or II roots of total size l>=30,

    prod_i s_i + sum_(i type II) beta_i <= 1.3 f(l).                 (2)

To see this, separate the type II total size l_II and type I total l_I. If l_II>=24, the type III tree with precisely the II roots as children has lambda=P_II+sum beta <=1.3 f(l_II) by (1). Multiply by P_I<=f(l_I), which is at least 1 as a product of s>=1, and use f-supermultiplicativity. If l_II<=23, the beta sum is <=160 by g-superadditivity (zero if there are no II roots). The whole product is <=f(l); since f(l)>=640 for l>=30, f(l)+160<=1.3 f(l).

## 3. Centroid linear coefficient gap without a large-size split

Root an N-vertex tree at a centroid. N>=105 and every child size n_i<=N/2. Since rho^u/u attains its maximum on [1,N/2] at an endpoint and rho^(N/2)/(N/2)>=rho for N>=105,

    sum_i rho^(n_i) <= 2 rho^(N/2).                                 (3)

The last endpoint inequality holds at 105 and improves monotonically thereafter. Use epsilon=rho^(-N/2)=2^(-N/6). The previous model Dhat obtained by replacing each child state with its leading monomial has the same leading coefficient and exponent as D; normalize both by that common leading monomial. The model's linear coefficient is L. In its notation, h counts type III children, W=1-prod(1-a_i), U=prod(lambda for III) prod(r for others), H(z)=prod(1+e_i)-prod b_i, and P=prod s_i when h=0. Here e_i>=0 coefficientwise, with e_i(x)<=2 rho^(n_i)x and higher-degree e_i(x)<=4 rho^(n_i)x^2 when degree>=2 and 0<x<=1/2; each e_i is a monomial or zero. The four exact model formulas are:

    h>=2:             1+z^(h-1) U H(z)
    h=1:              (1/U+H(z))/(1/U+W)
    h=0, W>0:         (Pz+H(z))/W
    h=0, W=0:         (Pz+H(z))/(z(P+sum beta_i)).

H(0)=W. If W<1 there is no child with a_i=1, and H'(0) is the sum of beta_i over II children. In general H'(0)<=2 sum rho^(n_i)<=4 rho^(N/2).

* h>=3 gives L=0. h=2 gives L=UW. If both III child sizes >=18, L<= (3/2)^2 f(N-3)=(9/8) f(N). If either is <=17, its lambda<=47 and the other's lambda<=(9/4)rho^(N/2), so L<=106 rho^(N/2).
* h=1 gives L=H'(0)/(1/U+W). If W=1, L<=4 rho^(N/2). Otherwise, for III child g, 1/(1/U+W)<=lambda_g/2 (use U<=lambda_g and W>=a_g=P_g/lambda_g). When m=|g|<=17, L<= (47/2)(5/2)rho^(N/2) by (3). When m>=18, the II beta sum is <=(5/4)f(total II size), and its product with f(m-1) is <=f(N-2)<=f(N); hence L<=(15/16)f(N).
* h=0,W=0 gives L<=sum beta_i/2<= (5/4)rho^(N/2), by the product expansion.
* h=0,W>0 gives L=beta(root)+H'(0)/W. W=1 costs at most an extra 4rho^(N/2). If W<1 choose an I child j, necessarily with a unique III grandchild g. When |g|<=17, 1/W<=1/a_j<=1+lambda_g<=48, and H'(0)<= (5/2)rho^(N/2); hence the extra term <=120rho^(N/2). Otherwise m=|g|>=18, l=N-1-|j|>=N/2-1>=30, and b=|j|-1-m. With P_rest the product of s for children other than j, the state identities give
        L <= (1+lambda_g)(P_rest+sum_(i II) beta_i)
          <= (49/32) f(m-1) (13/10)f(l)
          <= (637/640) f(N).
  The last inequality uses f(N)>=2 f(m-1) f(b) f(l), f(b)>=1.

Therefore **uniformly** L<=(5/4)f(N)+120rho^(N/2). Moreover, outside the seven previously classified equality families, the sharper beta(root)<=49 f(N)/40 (proved in the previous manuscript) gives

    L/f(N) <=49/40 + 256 epsilon.                                  (4)

There is no large/small split at N/3. The arbitrary forest inequality (2), together with the centroid bound on l, removes that obstruction.

## 4. Effective complex root exclusion

Put d=1/((5/4)f(N)), delta=9/1000, and x=(1+delta)d< (7/4)rho^(-N). For |z|<=x use the prior positive-evaluation estimate for each child: its normalized state polynomial is between its leading monomial and that monomial times exp(198 x rho^(n_i)) at positive x, and the excess has nonnegative coefficients. It applies since x rho^(n_i)<= (7/4)epsilon <=1/400. The entire positive recurrence gives

    0 <= Dnorm(x)-Dhat_norm(x)
      <= Dhat_norm(x) ( exp(693 epsilon)-1 ),

by (3). Every coefficient of the difference is nonnegative, so the same upper bound controls its complex modulus throughout the disk.

Let S=sum e_i(x)<=7 epsilon, with S<1/2. The higher-degree tail of H beyond its linear polynomial is at most 2S^2+sum_(deg e_i>=2)e_i(x), hence <=98 epsilon^2+(49/2)epsilon^3. For h=0,W>0 or h=1, divide by the model denominator, using 1/W<=2rho^(N/2), to bound the model tail by 196epsilon+49epsilon^2<=197epsilon. For h=2, xU<= (7/4)rho^(-N) 2rho^N=7/2 and H(x)-W<=2S, giving tail <=49epsilon. For h>=3 the bound x^(h-1)U<= (8/rho^4)rho^N x^2 follows from the prior coarse lambda<=2rho^(n_i-1) and (2/rho)x<1; multiply by H(x)<=2 to get at most (49/2)epsilon^2. For h=0,W=0, the entire normalized excess beyond the constant is <=2S (divide the positive product cross terms by their linear sum). Thus

    |Dhat_norm(z)-1-Lz| <=197 epsilon,

and Dhat_norm(x)<=2+delta+407epsilon <=101/50 using L's universal bound. Since 693epsilon<=1/100, exp(693epsilon)-1<=(101/100)693epsilon (Taylor series or exp(t)-1<=t/(1-t), with the sharper t<=.004). Combining these estimates,

    |Dnorm(z)-1-Lz| <=1612 epsilon.                                 (5)

All constants are explicit. For N>=105, epsilon<=5/(7*2^17), because sqrt(2)>7/5. The rational certificate verifies

    1612 epsilon < delta,
    (49/40+256 epsilon)(1+delta)/(5/4)+1612 epsilon < 1

using that upper bound on epsilon. The first inequality ensures a witness from the equality families has a negative real zero in (-x,0): L>=(5/4)f(N) and Dnorm(-x)<0, Dnorm(0)=1. The second and (4)-(5) exclude all nonzero complex roots of modulus <=x for every tree outside the seven families. In contrast with the previous proof, we compare to the **model** coefficient L, so no additional derivative approximation error is counted. Any minimizer must therefore be in the finite family list.

## 5. Sharper certified comparison of the seven families

The seven cores and their constants (c, d*2^k, h, b), where k is the number of additional P3 branches and N=c+3k, are exactly those in the prior replay and manuscript. Their zero equation, after division by the nonzero normalized product of T states, is

    F_k(z)=z+2^(-k) [ A(z)(2R3(z))^k - B(z)(2S3(z))^k ],
    R3=(z^2+3z+1)/((z+1)(z+2)), S3=1/(z+2).

Here A,B are the products of D/T and B/T over the fixed core branches. The new replay certifies |A|,|B|<=2 on |z|<=1/16: cancel the valuation powers from each numerator and denominator, multiply the fixed polynomials, and evaluate their absolute coefficient sums at r=1/16. If T is the resulting denominator, its modulus is bounded below by 2T(0)-T(r)>0. Both numerator sums are less than twice this lower bound, checked exactly. The elementary rational formulas above give |2R3-1|,|2S3-1|<=4|z| there.

On the circle of radius r_k=1/[8(k+1)]<=1/16, the expression in square brackets has modulus <=4 exp(1/2)<8. The constant term is d*2^k>=1/25. For |z|<=r_k/2, Cauchy's coefficient estimate bounds its tail beyond degree one by 16(|z|/r_k)^2. With q=hk+b<=32(k+1), the resulting bound is

    |F_k(z)-d-(1+qd)z| <= 2^15 d (k+1)^2 |z|^2.

For N>=105, every admissible k>=29 and 2d<=r_k/2, since d<=2^-k. On |z|=2d the difference from d+z is strictly smaller than d, by the two rational inequalities checked at k=29 (their LHS decrease with k). Rouche therefore gives exactly one simple zero in that disk, negative real by the sign change. With u its modulus, substitution into the linear approximation gives

    |u - (d-d^2 q)| <= 2^18 (k+1)^2 d^3.

Residues 0 and 1 already have just one equality family. In residue 2, the C2C family's q exceeds each of the other four values by at least m for m>=35 (directly from the seven exact rows in the previous proof). All have the same d=(4/5)2^-m, and the sum of any two error bounds is <=2^19(m+1)^2 d^3<m d^2 at m>=35, with the final inequality checked at m=35 and monotonic thereafter. Thus C2C strictly wins, and the theorem follows.

## Status and scope

The additive lemma (1) holds for all rooted trees by induction closed by a finite exact rational certificate. The 105-vertex cutoff is a complete candidate theorem, not an empirical extrapolation from trees of bounded size. This is a material strengthening of the previous explicit cutoff, not a second resolution of the original asymptotic problem. The original source/priority status is unchanged; no full Lean formalization is claimed. Independent review of the new arithmetic recurrence and error estimates remains required. Reproduction: run the two adjacent Python scripts (standard library only); the new script checks all rational envelope inequalities through order 193, 85 small-core inequalities, seven fixed-core disk bounds, and the threshold comparisons.