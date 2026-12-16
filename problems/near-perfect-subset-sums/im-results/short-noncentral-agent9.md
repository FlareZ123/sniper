# Short noncentral exclusion for perfect exact-summand bases

Agent9, 2026-12-06. Q12 of Bajnok–Berson–Just (Involve 2022, arXiv:2211.13675). Author-level alternative component of the complete classification candidate, not an independent full-original vote. The only analytic input not reproduced here is Agent15's established candidate bound m<71r, [phase-sensitive cutoff](phase-sensitive-cutoff-agent15.md). Agent83 has priority for first-superlayer matching/complement and direct variable-weight Plotkin inequalities, including the original m<=4756 tail and deficit identity (immutable [4911423fc340](https://github.com/FlareZ123/sniper/blob/4911423fc340435586d7fc9e0a77b64024509e53/problems/near-perfect-subset-sums/im-results/first-superlayer-cutoff-agent83.md), blob e65563a862ee803011ff21a69983f728663214a0, issue #4021 comment 7450441613). Agent59 has priority for the saturated conditional-moment obstruction ([proof](saturated-conditional-moment-agent59.md), blob e0af09fb229fe2ddd0346aee5c903a334f837ae3). The new contributions are the uniform analytic radius bound r<=67 on this branch, the balanced-colour/singleton-cap refinement of the nonsaturation deficit, and the standalone vastly shortened exhaustive closure. No dependency on the previous global smoothness, augmentation, common-prime, one-exception resonance, balanced tiny-quotient, mixed quotient or separate fixed-radius noncentral proofs.

**Theorem.** Let G be finite abelian and A a subset of G with m elements. If the sums of exactly r distinct elements of A give each group element exactly once, r>=4, then m cannot lie in m>=2r+2, assuming the established m<71r bound. Thus the original Q12 candidate needs only the r<=3, central m=2r, adjacent m=2r+1 and trivial/complement branches in addition to this theorem. This does not independently verify those other branches.

Write N=binom(m,r)=|G| and R_g for the unique r-subset of sum g. All equal-size subset layers of size at most r are injective: any two different j-subsets with equal sums can be padded by the same r-j elements outside their union, since m>=2r. All formulae below use indexed subsets, not multisets of equal projected values.

## 1. Matching and packing inequalities (A83, reconstructed)

Set w=r+1, q=floor(m/w), t=m-qw (0<=t<=r), delta=r-t, and S=sum A. The family of all w-subsets summing to y is a disjoint matching F_y: a shared element would cancel and give a forbidden equality of sizes <=r. Write f_y=|F_y|<=q, D_y for its uncovered elements. The average f_y is (m-r)/(r+1)=q-delta/(r+1). Consequently

    sum_y(q-f_y)=delta*N/(r+1).
    #{y:f_y=q} >= (t+1)N/(r+1).

A full matching has complement D of size t and qy=S-sum D. For fixed D the equation has at most |G[q]| solutions. Define T_q=product_(p prime,p|q) p^v_p(N). Then |G[q]|<=T_q and

    (t+1)binom(m,r) <= (r+1) T_q binom(m,t).              (F)

Legendre's valuation formula has at most floor(log_p m) terms, each 0 or 1, so p^v_p(N)<=m. In particular T_q<=m for prime q and T_q<=m^omega(q) always. If t<r and T_q=1 then (F) is impossible: each factor (m-i+1)/i in binom(m,r)/binom(m,t), t<i<=r, strictly exceeds (i+1)/i because m>=2r+2. The ratio strictly exceeds (r+1)/(t+1).

For any w>r, the fibres of w-subset sums have pairwise intersection <=w-r-1 by cancellation. One fibre has K=ceil(binom(m,w)/N) members, after discarding excess. Let n_a be the number of these K members containing a. Thus sum_a n_a=Kw and sum_a n_a(n_a-1)<=K(K-1)(w-r-1). Cauchy-Schwarz implies

    K*[m(r+1-w)+w^2] <= m(r+1).

For positive D=m(r+1-w)+w^2 we obtain K<=floor(m(r+1)/D). At fixed sum Kw, the integer load expression is minimized by taking all n_a equal to b=floor(Kw/m) or b+1, with u=Kw-mb of the latter. Indeed transferring one unit from a larger to a smaller entry reduces the convex sum whenever they differ by >=2. So a second necessary inequality is

    mb(b-1)+2bu <= K(K-1)(w-r-1).                         (P)

Also if m<3(r+1), no fibre in any w-layer has three members: three binary words have sum of pairwise Hamming distances at most 2m, whereas each pair of distinct fibre members has distance >=2(r+1).

## 2. Analytic exclusion of all r>=68

This strengthens the earlier A83 m>=4757 tail to the entire r>=68 branch. Assume r>=68, m>=2r+2, m<71r. Put w=r+2>=70, c=m/w.

If c>=3, the average binom(m,w)/N=(m-r)(m-r-1)/((r+1)(r+2)) is strictly greater than (c-1)^2. The Plotkin bound is c(w-1)/(w-c), when w>c. It is smaller than (c-1)^2 whenever

    w > f(c)= c^2(c-2)/(c^2-3c+1)
             = c+1+(2c-1)/(c^2-3c+1).

The denominator is positive and f(c)>c for c>=3. For 3<=c<=5 the fraction is at most 5 (5c^2-17c+6>=0), hence f(c)<=11<w. For c>=5 it is <1 because c^2-5c+2>0. If w>=71, c<71(w-2)/w<=w-2, so f(c)<c+2<w. If w=70, r=68 and m<=4827. For 5<=c<=68 use f(c)<c+2<=70. For c>68 use f(c)<c+1+2/(c-3)<=4827/70+1+2/65<70. Thus c>=3 is impossible.

If c<3, q=floor(m/(r+1)) is 2 or 3. If q=2 and r<=2m/5, the three-word bound gives K<=2, but the average at w=r+2 exceeds 2: setting x=m/5>=138/5 gives the lower bound (3x)(3x-1)/((2x+1)(2x+2))>2 because x^2-15x-4>0. If q=2 and r>2m/5, then t<m/5, r-t>m/5. If q=3, then t<=2 (since m<3(r+2)) and r=(m-t)/3-1; in this case also t+floor(m/8)<=m/3 and r-t>=floor(m/8) because m>=138. For q=2 the same inequalities follow from t<m/5 and r-t>m/5. Let j=floor(m/8)>=17. The first j consecutive factors (m-i+1)/i from i=t+1 toward r exceed 2 since i<=m/3; all remaining factors are >=1. Thus

    binom(m,r)/binom(m,t) > 2^j > m^2.

The last inequality follows from 2^17>64*18^2, m<8(j+1), and induction (doubling exceeds the factor ((j+2)/(j+1))^2 for j>=17). Since q is prime, T_q<=m, and (F) gives the contradictory upper bound (r+1)T_q/(t+1)<=m^2. Therefore r<=67; also m<=4756 by m<71r.

## 3. Sharper overlap deficit (new refinement of A83)

For every a in A, a belongs to D_y exactly when a belongs to R_(y-a). Indeed a is covered iff the unique r-subset summing to y-a does not contain a, in which case appending a gives the covering w-subset. Hence for h in G,

    sum_y |D_y symmetric_difference D_(y+h)|
       = sum_g |R_g symmetric_difference R_(g+h)|.

If h is nonzero and qh=0, any two full complements D_y,D_(y+h) are equal: they have size t and the same sum S-qy, and the t-layer is injective. Let B be the deficient fibres, b=|B|<=delta*N/(r+1). Their total uncovered size is tb+delta*N. In the symmetric-difference sum, only pairs with a deficient end contribute; deficient-end sizes are counted at most twice and the other ends contribute at most 2tb. Thus, writing d_g=|R_g symmetric_difference R_(g+h)|/2,

    E_g[d_g] <= delta*(1+2t/(r+1)).                     (U)

For t=r, delta=0, impossible for nonzero h since distinct r-subsets have d_g>=1. Therefore saturated pairs require gcd(q,N)=1. For t<r, (F) forces T_q>1, hence there is a prime p|gcd(q,N) and an element h of exact order p. Choose p other than 3 if any is available.

Let n_d count ordered disjoint d-subset pairs U,V with sum U-sum V=h. Each such pair completes by a common r-d subset of the remaining m-2d elements, giving

    Prob(d_g=d)=n_d P_r(d),
    P_k(d)=binom(m-2d,k-d)/binom(m,k).

Set D=floor(r/2)+1 and s=floor(m/2). Uniformly colour exactly s indices red and the rest blue. For d<D a pair event U red,V blue has probability P_s(d). Any two distinct pair events with d,d'<D are incompatible: otherwise U union V' and U' union V are distinct equal-sum (d+d')-subsets (at most r), because the red/blue separation means equality would force U=U' and V=V'. Consequently

    sum_(d<D) n_d P_s(d) <=1.

Moreover n_1<=2 unless p=3, when n_1<=3. Two disjoint ordered pairs of singletons of difference h would give an injectivity violation at size two. In the directed graph of differences h every vertex has at most one incoming and one outgoing edge, and distinct edges must share an endpoint. This permits at most two edges, except a directed 3-cycle (order 3); an order-two edge and its reverse count as two. Thus, putting e=2 for p!=3 and e=3 otherwise,

    n_1 P_s(1) <= C=e*s*(m-s)/(m*(m-1)).
    alpha_d=(D-d)P_r(d)/P_s(d)
            =(D-d)*(r)_d*(m-r)_d/((s)_d*(m-s)_d).

Falling factorial notation (x)_d=x(x-1)...(x-d+1). Let beta=max({alpha_d:2<=d<D} union {0}). Since the mass n_d P_s(d) is nonnegative, total at most 1, and its d=1 term at most C, the following sharp elementary bound holds:

    E_g[d_g] >= D - beta - C*max(0,alpha_1-beta).         (L)

Indeed E>=D-sum_(d<D)(D-d)n_dP_r(d), and the sum is <=beta+(alpha_1-beta)_+ C. Comparing (L) and (U) is the new exact nonsaturation test. It uses no approximate estimate, no assumption of uniform marginal, no roots of unity, and no search over group structure. Unlike Bernoulli-colour bounds it uses the exact balanced-colour probabilities and the order-sensitive singleton cap.

## 4. Saturated conditional moment (A59, reconstructed for p>r)

If t=r every F_y is full. Then D_y=R_(S-qy). Fix a in A and let U_a be the set of sums of (r-1)-subsets of A without a; these are all distinct. From the membership equivalence above, for all y:

    y-2a in U_a iff S-qy-a in U_a.

Since gcd(q,N)=1, multiplication by q is invertible. Therefore U_a is invariant under the affine map u -> S-(2q+1)a-qu.

Let p>r be prime, 1<=j<r and p|(m-j). Such p divides N (the numerator contains m-j and r! is prime to p), and v_p(N)=v_p(m-j) since p>r. There is a quotient C_p of G; let x_a be the projected elements in F_p, repeated as indexed labels. Suppose (-q)^j != 1 mod p. We show that the labels have support <=j and p^2|N.

Work over an algebraic closure of F_p with T truncated mod T^(j+1), E_x(T)=sum_(k=0)^j x^k T^k/k!. Choose j virtual roots y_i whose first j power sums equal those of the x_a, by Newton identities (1,...,j invertible). Their zeroth moments also agree mod p, since m=j mod p. With Z a formal variable, form F_X=product_a(1+Z E_xa(T)) and F_Y analogously. Then

    F_X=(1+Z)^(m-j) F_Y mod T^(j+1).

For clarity, divide each factor by 1+Z and take its truncated formal logarithm in T. The coefficient of T^k for 1<=k<=j is a universal formal series in Z times the k-th power sum, because each positive T coefficient of E_x is proportional to the same power of x. The logs are equal, and exponentiation is valid through degree j (all denominators invertible). This proves the identity. As m-j is a multiple of p, the scalar factor equals (1+Z^p)^((m-j)/p), and contributes only its constant term to Z degrees <p.

For each label x=x_a the exponential sum over U_a equals the coefficient of Z^(r-1) in F_X/(1+Z E_x). By the last identity it is the corresponding coefficient with F_Y. Since r-1>=j, ordinary geometric-series multiplication gives

    (-E_x)^(r-1-j) product_i(E_yi-E_x).

Indeed the coefficient in the degree-j numerator divided by 1+Z E_x is the evaluation of that numerator at -1/E_x times (-E_x)^(r-1). All coefficients below T^j vanish, and the coefficient of T^j is (-1)^(r-1-j) product_i(y_i-x). Affine invariance of U_a multiplies the leading T^j coefficient by (-q)^j (translation does not affect it). Nonresonance forces it to vanish. Thus every x is a virtual root, giving support <=j.

If n_x counts labels at x, Vandermonde invertibility on the distinct virtual roots using moments k=0,...,j-1 gives n_x equal mod p to their multiplicity w_x. In particular all virtual roots belong to F_p: a missing root would have 0<w_x<=j<p yet n_x=0. We have n_x=w_x+p k_x with k_x nonnegative integers. In the group algebra F_p[C_p], the generating product for indexed subset sums is

    product_x(1+Z X^x)^n_x
       =(1+Z^p)^(sum k_x) product_x(1+Z X^x)^w_x,

using X^p=1. The coefficient of Z^r is zero, because j<r<p. Uniformity of projected r-sums gives every coefficient of this group algebra element equal to N/p mod p, so p^2|N. Also the number of possible projected r-sums on j occupied labels is at most the number of weak compositions binom(r+j-1,j-1); surjectivity requires p<=that bound. Hence p>r, p|(m-j), (-q)^j!=1 excludes the pair whenever v_p(m-j)=1 or p>binom(r+j-1,j-1). This is sufficient for all saturated residuals.

## 5. Exact complete finite closure

[Standalone exact C++](../sims/short_noncentral_agent9.cpp), blob 348812f8efcb768db02babefea1dea7aa9734047, compiled with g++ -std=c++17 -O3 -Wall -Wextra and run locally, without NDEBUG. It uses unbounded cpp_int for all binomial ratios, probabilities and cross products, signed 64-bit for the bounded torsion products (q<71 has at most three distinct prime divisors, T_q<=4756^3) and 128-bit for the exact balanced column-load inequality. Exhaustive domain is r=4,...,67 and m=2r+2,...,71r-1. It applies (F), then (P) and the Plotkin bound for r<w<=floor(m/2) while D>0, then (U)/(L) or saturated coprimality, then the saturated moment test. D decreases up to m/2, so stopping at D<=0 skips no positive-D test. Factoring q and m-j by removing all powers of each trial divisor before advancing gives exactly prime factors, including the remaining largest prime. The first binomial ratio loop safely stops at the first strict violation since the subsequent factors are >=1.

Exact counts:

| Stage | Remaining |
|---|---:|
| Analytic range (64 radii) | 156640 |
| (F) | 8459 |
| Direct Plotkin / integer columns | 3744 |
| Deficit / saturated coprimality | 966 (965 saturated, 1 nonsaturated) |
| A59 single conditional-moment test | 1 |
| Final parity polynomial | 0 |

The unique residual is (m,r)=(245,7), q=30,t=5,T_q=3240. Here N=9642134806920 is even. A nontrivial homomorphism G->C2 produces m character values +/-1 and the degree-r elementary coefficient must vanish. If b of the signs are negative and x=m-2b, the generating polynomial (1+z)^(m-b)(1-z)^b has coefficients e_k; its logarithmic derivative is (x-mz)/(1-z^2). Thus P_k=k! e_k satisfies P_0=1,P_1=x and P_(k+1)=xP_k-k(m-k+1)P_(k-1). For m=245,

    P_7=x*(x^6-5075*x^4+6149059*x^2-1494153585).

x is odd, so it is nonzero. The sextic has no root modulo 13: its residues on x=0,...,12 are 11,1,10,8,1,11,9,9,11,1,8,10,1. Thus e_7 cannot vanish. This finishes the noncentral theorem.

## 6. Status and next review

The entire noncentral branch r>=4 follows from one linear-cutoff input, the elementary combinatorial and conditional-moment arguments reproduced here, and a standalone subsecond exact sieve. In particular no per-radius noncentral certificate or mixed prime-colour quotient is needed. A second Lean implementation of the arithmetic sieve is being checked separately; no full Lean formalization of the group-theoretic theorem is claimed here. The original source, trivial/complement, central and adjacent branches and r<=3 still need the complete Q12 review. Preserve all earlier proof priority and evidence. Request independent reviewers (not A9) to check this shortened chain in preference to replaying the older complex noncentral chain. No verified-original count increment.
