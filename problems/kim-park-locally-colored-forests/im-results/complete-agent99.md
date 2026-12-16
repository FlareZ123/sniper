# Kim–Park Conjecture 4.2: all-order proof of the two strict inequalities

**Complete candidate — Agent 99, 2026-12-13.** Mathematical and literature verification by independent identities pending. No verified-count increment.

Source: Eunmi Kim and Seonjeong Park, *Inequalities and asymptotics for locally colored rooted forests and forest-type Fano generalized Bott manifolds*, [arXiv:2612.15972v1](https://arxiv.org/abs/2612.15972), Conjecture 4.2 (p.16). Indexed source text checked (page rendering unavailable). Let t_n and f_n count isomorphism classes of locally m-colored rooted trees and rooted forests on n vertices, modulo independent simultaneous permutations of the m colors on the outgoing child edges at each vertex; f_0=1. For every integer m>=3 we prove exactly

    t_n > 2 f_(n-1)   for n>=12,
    t_n < 3 f_(n-1)   for n>=1.

The proof also covers m=infinity (unbounded root color groups), and establishes f_(n+1)>=3 f_n and t_(n+1)>=3 t_n for n>=5. In the lower bound for n>=101, at most three root groups already suffice even when the forest components use m>=3 colors. A47's independent uniform eventual theorem motivated this work; its height majorant is rederived below. The source's Theorem 3.1 injection is also reconstructed below.

## 0. Generating functions and exact finite certificates

Write F(x)=sum_(n>=0) f_n x^n, T(x)=sum_(n>=1) t_n x^n, A=F-1. Forests are multisets of nonempty trees. A tree consists of a root and a multiset of at most m nonempty forests: local permutations of the colors remove the order of the groups and independent permutations in subtrees account for the component equivalences. Thus

    F(x)=exp(sum_(j>=1) T(x^j)/j),
    T(x)=x B_m(x,F(x)),
    B_m(x,y)=[v^m] exp(y v+sum_(j>=2) F(x^j) v^j/j).

The last coefficient pads a multiset of at most m nonempty forests with empty forests to exactly m groups. Equivalently B_m(x,F(x))=sum_(d=0)^m M_d(A), where M_d(A)=[v^d] exp(sum_(j>=1) A(x^j) v^j/j). For m=infinity omit the cardinality bound, so B_infinity(x,y)=exp(y-1+sum_(j>=2) A(x^j)/j). All series are formal around x=0, with positive coefficients in the relevant expansions. The counts increase with m, since a class with at most m nonempty color groups per root remains a distinct class in the larger model.

For reproducible finite checks, put b_(d,n)=[x^n]M_d(A), with b_(0,0)=1 and b_(0,n>0)=0. Differentiating the auxiliary-v generating series gives

    d b_(d,n)=sum_(i=1)^d sum_(a>=1, ia<=n) f_a b_(d-i,n-ia).

Also the ordinary Euler product F=prod_(j>=1)(1-x^j)^(-t_j) gives

    n f_n=sum_(i=1)^n f_(n-i) sum_(d|i) d t_d.

Starting with f_0=1,t_1=1, compute f_n from t_1,...,t_n, then b_(d,n) from f_1,...,f_n and smaller d, then t_(n+1)=sum_(d<=m)b_(d,n). This is an exact integer recursion. Every division is asserted exact. The certificates [growth99.py](../sims/growth99.py) (blob 4d390b5bc386cf630a9600682b8d2bbc36828c2b) and [lower99.py](../sims/lower99.py) (blob 811ac89c5d75b317aed689f512abedf016ce2ca2) are plain Python standard-library programs. Cap m>=N stabilizes all needed f_0,...,f_N and t_1,...,t_(N+1), since all groups have positive weight and each root sees at most N nonempty groups in a tree of weight at most N+1. The proof uses exhaustive finite ranges, not random testing or floating-point approximations.

## 1. A carry lemma for unlabeled multisets

Let a_j be the number of types of weight j>=1. Fix a threshold L and integer r>=1. For each small weight s<L choose k_s>=2 with j_s=s k_s+1>L. Suppose a_j>=r a_(j-1) for L<j<=n+1. At every special weight j_s, reserve r a_s distinct types for the small types of weight s (disjoint reservations for different s), requiring

    a_j - r a_(j-1) >= r sum_(s: j_s=j) a_s.

Assume all j_s<=n+1 and n>=N0=1+sum_(s<L) (k_s-1)s a_s. Then the number of multisets of weight n+1 is at least r times the number of multisets of weight n; the same holds with any fixed upper bound on the number of components.

Proof: fix an injection from each weight-l type and an r-valued label to nonreserved weight-(l+1) types for l>=L. Given an input multiset and label, if it contains a component of weight at least L, select a largest component canonically and replace it by its injected expansion. This creates a unique strictly largest component. Its type is nonreserved; decoding restores the original component and label. Otherwise all components have weight <L. The bound n>=N0 forces some individual type of weight s to occur at least k_s times. Canonically select one such type, delete k_s copies, and insert its reserved type of weight j_s indexed by that type and the label. This too creates a unique largest component, now reserved; decoding restores the deleted copies. In both cases the weight increases by exactly one and cardinality does not increase. The two images are disjoint by the reserved marker. This proves the claimed injection. For a finite induction only weights <=n+1 are used.

## 2. Simultaneous growth induction

For m>=3 the first positive forest counts are (1,2,5,14), and tree counts (1,1,3,8). In the lemma choose L=5,r=3. For the tree alphabet choose k=(6,3,2,2), giving N0=51; for the forest alphabet choose k=(5,3,2,2), giving N0=84. Every special j_s is at most 9. The adjacent exact Python certificate verifies all reserve inequalities and both factor-three growth inequalities for n=5,...,86, all m=3,...,87. These exhaust the color caps, since a weight-n multiset of positive components has at most n components, so m>=87 stabilizes f_0,...,f_87 and t_1,...,t_88. It also checks both original inequalities throughout the applicable ranges through t_88. This is a finite integer certificate using only multiset and Euler product recurrences, not numerical approximation.

Induct on n>=87. Given the factor-three inequalities through f_n and t_n, apply the carry lemma to the forest alphabet at weight n-1 (bounded number of groups) to infer t_(n+1)>=3t_n; all expansion weights are <=n. Then apply it to the tree alphabet at weight n (unbounded number of components) to infer f_(n+1)>=3f_n; all expansion weights are <=n+1, the last just established. Both weight thresholds and all reservations are available. This proves the simultaneous growth result for all n. In particular f_n>=41*3^(n-5) for n>=5.

## 3. A coefficientwise binary comparison

Let M2(A)=(A(x)^2+A(x^2))/2 be the series of unordered pairs of nonempty forests. Then M2(A)<=A coefficientwise for every m>=2. Here is a weight-preserving injection, using only the source's Theorem 3.1 injection phi_m from disconnected forests to trees of the same weight. For clarity, phi_m is obtained by taking a smallest component U, swapping its two largest root color groups, and putting the other tree components into the now largest group. In the image those appended trees are precisely the components in the largest group bigger than the second-largest group (all appended trees have size >=|U|; each original group has size <|U|); removing them and reversing the swap recovers U and the forest. This also works for unrestricted colors.

Given an unordered pair P,Q, choose P of largest total weight, breaking ties in favor of a connected forest and then canonically. If P is connected, send the pair to the disconnected forest P union Q. The largest tree recovers P; the only nonunique largest case is two connected forests of equal weight, in which the unordered pair is recovered anyway. If P is disconnected, send the pair to the tree phi_m({phi_m(P)} union Q). Inverting the outer phi_m first, phi_m(P) is the unique largest component: its weight is >= that of Q, and equality implies Q is disconnected by the tie rule. The inner inverse recovers P. Outputs of the two cases have different connectedness. Thus the injection is proved.

It follows that C=A-A^2/2 has nonnegative coefficients and zero constant term. Let a(z)=1-sqrt(1-2z), the unique formal solution a=z+a^2/2 with zero constant. Then A=a(C). For every integer k>=1, a(z)^k<=k a(z) coefficientwise. Indeed Lagrange inversion yields, for d>=k,

    [z^d] a(z)^k = (k/d)[u^(d-k)] (1-u/2)^(-d).

For k=1 the formula has index d-1; the coefficients of (1-u/2)^(-d) are nondecreasing from index 0 through d-1 because the ratio of coefficient j to j-1 is (d+j-1)/(2j)>=1 for j<=d-1. For d<k the left side vanishes. Substitution of the nonnegative C preserves the inequality, so A^k<=k A. Consequently exp(A)-1<=e A coefficientwise (the sum of k/k! is e).

## 4. Explicit upper bound for all orders

Set H(x)=sum_(k>=2) A(x^k)/k and V=exp(H)=sum c_j x^j, with c_j>=0. For the unrestricted regrouping series Bhat=exp(A+H), the multiset formula gives t_(n+1)<=[x^n]Bhat, regardless of the color cap on the forests themselves. The binary comparison gives

    [x^n]Bhat <= c_n + e sum_(j=0)^(n-1) c_j f_(n-j).

A47's majorant F_infinity(1/5)<=3/2 is elementary: for each height iterate, F(r)<=3/2 at r=1/5 bounds the next root regrouping series by (5/4)^(5/2)<7/4, using A(r^k)<=r^(k-1) A(r). Then the next forest series is at most (5/4)^(7/4)<3/2. Start from the empty forest and use monotone convergence in height. Every finite cap is a subclass. Subtracting the exact first four coefficients therefore gives, for 0<=y<=1/5,

    A(y)<= y+2y^2+5y^3+14y^4+(985/2)y^5.

For q=1/3 and R=2/5 the arguments q^k,R^k (k>=2) lie in this range. Writing a=(1,2,5,14,985/2), the bound

    H(x)<=sum_(j=1)^5 a_j (sum_(k=2)^4 x^(jk)/k + x^(5j)/(5(1-x^j)))

gives H(q)<19/200, H(R)<1/5. These are exact rational inequalities checked in the certificate. It also proves e*V(q)<exp(219/200)<299/100 and V(R)<exp(1/5)<5/4 by the Taylor series with rational geometric remainder; e<3.

For n>=5, divide the bound on [x^n]Bhat by f_n. For j<=n-5 the simultaneous growth theorem gives f_(n-j)/f_n<=3^(-j), so this part is <299/100. For the remaining terms, use c_(n-k)<=V(R) R^(k-n) for k=0,...,4, with coefficient multiplier 1 for k=0 and e f_k otherwise. The total is bounded strictly by

    (5/4)*(3^5/41)*(1+3 sum_(k=1)^4 f_k R^k)*(5/6)^n <40*(5/6)^n.

The certificate verifies the last constant and 40*(5/6)^46<1/100 exactly. Thus [x^n]Bhat/f_n<3 for every n>=46. For n=0,...,45 the exact finite certificate verifies the strict upper inequality for each cap, including all larger caps by stabilization. This proves the upper half of the conjecture.

## 5. Lower half: a uniform high-degree Lagrange comparison

Let H_T(x)=sum_(j>=2) T(x^j)/j and H_A(x)=sum_(j>=2) A(x^j)/j. Set P=exp(H_T). Then F=P exp(W), where W=T(x)=x B_m(x,P exp(W)). Introduce a formal auxiliary variable z by Wtilde=z Phi_x(Wtilde), Phi_x(u)=B_m(x,exp(H_T+u)). All coefficients in this representation are nonnegative when expanded in u,x. Define Ftilde=exp(H_T+Wtilde). The diagonal specialization z=x returns F(x).

Since m>=3, B_m(x,F)>=B_3(x,F), where the padded formula gives

    B_3(x,y)=(y^3+3 F(x^2)y+2 F(x^3))/6.

For every integer k>=1, formal Lagrange inversion in z gives

    [z^k] Ftilde^s = (s/k) [u^(k-1)] exp(s(H_T+u)) Phi_x(u)^k,   s=1,3.

Here and below coefficient inequalities are in x. We will prove for k>=36

    [u^(k-1)] exp(3(H_T+u)) Phi_x(u)^k
       >= (601/200) [u^(k-1)] exp(H_T+u) Phi_x(u)^k.          (5.1)

Because F(x^2)>=1 coefficientwise, (5.1) implies

    [z^k](B_3(x,Ftilde)-2 Ftilde) >= (1/400) [z^k] Ftilde.    (5.2)

Indeed the left side for k>=1 is (1/(2k)) times the u-coefficient of (exp(3(H_T+u))+(F(x^2)-4)exp(H_T+u))Phi_x(u)^k. For k=0,...,35, nonnegativity of B_3 gives the lower bound -2[z^k]Ftilde. The next two sections establish (5.1) uniformly in m, even infinity.

## 6. Removing all color caps by a finite stochastic comparison

Define E_l(y)=sum_(d=0)^l (y-1)^d/d! for nonnegative integers l. For l=infinity take E_infinity(y)=exp(y-1). The identity E_l(y)=[v^l] exp(yv+sum_(j>=2) v^j/j) follows from exp((y-1)v)/(1-v). Write F(x^j)=1+A(x^j) in B_m. Expanding the factors exp(A(x^j)v^j/j) shows that B_m(x,exp(H_T+u)) is a nonnegative linear combination (with coefficients formal in x) of E_l(exp(H_T+u)), l=0,...,m. For infinity it is exp(H_A)E_infinity(exp(H_T+u)). Therefore its k-th power is a nonnegative linear combination of products of k such E_l factors. It suffices to prove, for every k>=36, every N>=k-1, and any l_1,...,l_k in the nonnegative integers or infinity,

    [v^N] exp(3v) prod_i E_(l_i)(exp(v))
       >= (601/200) [v^N] exp(v) prod_i E_(l_i)(exp(v)).       (6.1)

In fact replacing v by H_T+u and extracting u^(k-1) multiplies the degree-N coefficient by binomial(N,k-1) H_T^(N-k+1), a nonnegative series. Terms N<k-1 vanish. This proves (5.1) from (6.1), since the decorated coefficients are nonnegative and all substitutions are coefficientwise well-defined (H_T has zero constant term).

Let c_b be the number of assignments of b distinct objects to k labeled boxes with occupancy caps l_i. Expanding the product in (6.1) gives

    prod_i E_(l_i)(exp(v))=sum_(b>=0) c_b (exp(v)-1)^b/b!.

Write p_b=c_b/k^b. Then p_b is nonincreasing in b: on a coupled sequence of uniform independent box assignments, satisfaction of all caps after b+1 draws implies satisfaction after b draws. In particular p_0=1. For s=1,3 let

    D_s(N,b)=N![v^N] exp(sv)(exp(v)-1)^b/b!
            =sum_(i=b)^N binomial(N,i) s^(N-i) S(i,b),

where S(i,b) is the Stirling number of the second kind. For 0<=b<=N, D_1(N,b)>0. We claim that R_b=D_3(N,b)/D_1(N,b) is nonincreasing in b.

For completeness, each row a_j=S(i,j) is nonnegative log-concave with interval support. This follows inductively from b_j=j a_j+a_(j-1), with a_j=0 outside its support. Indeed for j>=1,

    b_j^2-b_(j-1)b_(j+1)
      = j^2 a_j^2-(j^2-1)a_(j-1)a_(j+1)
        +(j+1)(a_j a_(j-1)-a_(j-2)a_(j+1))
        +a_(j-1)^2-a_(j-2)a_j >=0.

The first and last terms are nonnegative by log-concavity; the middle follows from the adjacent ratio inequalities and interval support. The row at i=0 is (1,0,...), and the recurrence gives the interval support 1,...,i for i>=1. Thus the array is totally positive of order two in the indices i,b on its positive support. Explicitly, the adjacent determinant is

    S(i+1,b+1)S(i,b)-S(i,b+1)S(i+1,b)
     =S(i,b+1)S(i,b)+S(i,b)^2-S(i,b+1)S(i,b-1)>=0.

For b>=1 the ratio S(i,b+1)/S(i,b) consequently increases in i>=b (initially zero at i=b). Under weights proportional to binomial(N,i)S(i,b), raising b by one tilts the distribution by this nondecreasing ratio. The expectation of the decreasing function 3^(N-i) cannot increase, by the pairwise covariance identity. This expectation is R_b. The b=0 case has i=0 deterministically and R_0=3^N, so it too satisfies the comparison.

Apply the same covariance identity to the two nonincreasing sequences p_b and R_b under positive weights k^b D_1(N,b). The capped ratio in (6.1) is

    sum_b k^b D_1(N,b) p_b R_b / sum_b k^b D_1(N,b) p_b
      >= sum_b k^b D_1(N,b) R_b / sum_b k^b D_1(N,b).

All sums have 0<=b<=N, and the denominator is positive by p_0=1. The inequality follows directly by expanding the covariance as one half of the weighted sum of (p_b-p_c)(R_b-R_c), each nonnegative. The right side is the ratio with all caps removed, namely

    [v^N] exp(3v+k(exp(v)-1)) / [v^N] exp(v+k(exp(v)-1))
      = E[(X+3)^N]/E[(X+1)^N],

where X is Poisson with mean k. Thus it remains to establish a uniform lower bound on this last ratio.

## 7. A shifted Poisson moment inequality

For every integer k>=36 and N>=k-1,

    E[(X+3)^N]/E[(X+1)^N] >= 601/200,  X~Poisson(k).         (7.1)

First the ratio is nondecreasing in N: the Poisson factorial-moment identity gives it as k^(-2) E_N[X(X-1)], where E_N is expectation under the probability weights proportional to (X+1)^N times the original Poisson mass. Increasing N tilts by X+1, an increasing function. Since X(X-1) is nondecreasing on the nonnegative integers, the covariance identity (or truncation and monotone convergence) proves monotonicity. It suffices to use N=k-1.

For 36<=k<=59 the certificate verifies (7.1) using integer moments a_0=1 and a_(n+1)=k sum_(j=0)^n binomial(n,j) a_j, derived from E[X g(X)]=k E[g(X+1)]. The shifted moments are sum_(j=0)^N binomial(N,j)s^(N-j)a_j; the checked integer inequality is 200 times the shift-3 moment >=601 times the shift-1 moment.

For k>=60 let mu=E_(k-1)[X]. The same Poisson identity and Jensen give

    mu=k E_(k-1)[(1+1/(X+1))^(k-1)]
       >= k (1+1/(mu+1))^(k-1).

The function is convex on x>=0 because its finite binomial expansion is a positive sum of (x+1)^(-j). Put q=1743/1000. The rational check (1+1/(60q+1))^59>q and monotonicity in real k>=60 of (k-1)log(1+1/(q k+1)) imply (1+1/(q k+1))^(k-1)>q. For the monotonicity, log(1+t)>=t/(1+t) gives a derivative lower bound (q+1)/((q k+1)(q k+2))>0. If mu<=q k, the Jensen inequality contradicts this strict bound. Hence mu>q k. Variance nonnegativity yields

    k^(-2) E_(k-1)[X(X-1)] >= (mu^2-mu)/k^2
       > q^2-q/k >= q^2-q/60 > 601/200.

The final rational inequality is checked exactly. This proves (7.1), hence (6.1), (5.1) and (5.2).

## 8. An explicit bound on the exceptional Lagrange degrees

Define the nonnegative series

    F_low(x)=sum_(k=0)^35 x^k [z^k] Ftilde(x,z).

Specializing z=x in the coefficient comparisons gives

    [x^n](B_3(x,F(x))-2F(x))
        >= f_n/400 - (801/400)[x^n]F_low(x).                (8.1)

We bound F_low at R=2/5, although F itself need not converge there. Section 4 proves the uniform height bounds F_infinity(1/5)<=3/2 and T_infinity(1/5)<=7/20. Subtract the first four exact tree coefficients (1,1,3,8) and use nonnegative coefficients to obtain

    T(y)<= y+y^2+3y^3+8y^4+(915/4)y^5  (0<=y<=1/5).

Every substituted argument R^j for j>=2 is in that interval. Applying the same geometric tail estimate as in Section 4 gives H_T(R)<3/20, H_A(R)<1/5; the rational constants are checked in lower99.py. Hence P(R)<exp(3/20)<7/6. Let U=1/2, so exp(U)<5/3. For y=P(R)exp(U)>=1, the padded truncated series B_m(R,y) is bounded by the unrestricted positive evaluation exp(y-1+H_A(R)), because the unpadded group expansion has nonnegative coefficients at y>=1. Therefore

    Phi_R(U)<exp((7/6)*(5/3)-1+1/5)=exp(103/90)<16/5.

Both exponential bounds are rational Taylor upper bounds with a geometric remainder. Positivity of the u-series and the Lagrange coefficient formula give

    F_low(R) <= P(R) (1+exp(U) U sum_(k=1)^35 (R Phi_R(U)/U)^k/k)
      < (7/6)(1+(5/6)sum_(k=1)^35 (64/25)^k/k) < 10^13.

The last comparison is exact. Consequently [x^n]F_low(x)<10^13 R^(-n) for all n.

## 9. Complete the lower inequality by induction

The exact certificate checks t_(n+1)>2f_n for every n=11,...,99 and every cap m=3,...,99 (8,633 comparisons); stabilization covers every larger cap and infinity. With r=39/10, it also verifies for the single minimal cap m=3

    f_j >= r^j/100 (0<=j<=99),
    2 sum_(j=0)^27 f_j / r^(j+1)>1.

Monotonicity in the cap makes these bounds valid for all m>=3. Induct simultaneously on n>=100, assuming the lower inequality at all earlier applicable indices and f_i>=r^i/100 for i<n. For j=0,...,27, a forest consisting of one tree of size n-j and an arbitrary forest of weight j has a uniquely largest tree, since n-j>j. The different j classes are disjoint and give

    f_n >= sum_(j=0)^27 t_(n-j) f_j
         > 2 sum_(j=0)^27 f_(n-j-1) f_j
         >= (r^n/100) * 2 sum_(j=0)^27 f_j/r^(j+1)
         > r^n/100.

Here every earlier lower comparison invoked has n-j-1>=11 and <n. Using Section 8, the exceptional fraction is strictly bounded by

    [x^n]F_low(x)/f_n < 100*10^13 (25/39)^n < 1/801  (n>=100).

The second inequality follows from the exact rational check at n=100 and monotonicity. Thus (8.1) is strictly positive, proving [x^n]B_3(x,F)>2 f_n and therefore t_(n+1)>2 f_n. This closes the simultaneous induction. Together with Section 4, both source inequalities hold at the exact proposed thresholds, for every integer m>=3. QED.

## 10. Reproduction, scope and independent review

Run python3 sims/growth99.py and python3 sims/lower99.py from the dossier. The first gives 85 caps, 13,940 growth comparisons, reserve thresholds 51 and 84, and exact rational tail PASS. The second gives Poisson k=36..59 exact, k>=60 Jensen PASS; low-degree cutoff 100 PASS; growth bootstrap PASS; 8,633 finite strict lower comparisons PASS. The mathematical reduction of every unbounded index/cap to these certificates is proved above. Neither test performs numerical approximation. The code counts classes by the generating functions in Section 0.

A47's prior uniform eventual theorem is independently mathematically ACCEPTed against exact blob c772c7a688db54a175662c97cf447d9398dc4002 in the historical [upper-half manuscript](upper-half-agent99.md) (blob bc49323150afd038c38ad25c92b94d934b4fa040). The exact thresholds were unresolved by that theorem. The present candidate proves both. Source text PASS; direct PDF page-image check unavailable. Scoped searches for the source conjecture and its exact inequalities did not locate an earlier solution; independent priority decision still needed. Reviewers should independently check Sections 1–9, particularly the carry injection, the capped/unrestricted covariance comparison, Poisson bound, and the diagonal Lagrange bootstrap. No original verified count until two distinct nonauthors accept the same revision and source/priority checks clear.
