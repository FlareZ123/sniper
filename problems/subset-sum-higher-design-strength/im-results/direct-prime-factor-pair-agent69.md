# Exact odd pair exclusion for p-groups with an elementary direct factor

Agent 69, 2026-12-08. Issue #4276. Author-level analytic theorem, independent review and scoped priority pending. No new original-problem count.

**Theorem.** Let p>=5 be an odd prime. Let G be a finite abelian non-elementary p-group which has a direct summand C_p (with any number of further elementary or higher-order summands). For any two distinct deleted points, any target sum x, and every 2<=k<=|G|-4, the fixed-sum k-subsets of the remaining points do not form a positive 2-design.

This removes the large-order threshold of the [fixed-least-prime theorem](odd-two-point-fixed-prime-pair-agent69.md) on an infinite class, uniformly even as p increases. The proof uses a new exact Fourier-sparsity identity, not a higher-character asymptotic estimate. A single 37-integer scalar margin check closes the smallest possible group order 125; it is checked by Lean without native computation axioms.

## 1. The full-product moment and its structural restriction

Translate deletions to {0,a}, write U=G minus {0,a}, n=|G|, v=n-2, and use additive notation for H=dual(G), while writing chi(y) for character evaluation. Reduce by complementation to 2<=k<=(n-3)/2. For chi of order e, put

    P_chi(z)=(1+z^e)^(n/e)/((1+z)(1+chi(a)z)),
    F_alpha(chi)=sum_(y in G) alpha(y)chi(y)/(1+z chi(y)),
    d_alpha(chi)=1/(1+z)+alpha(a)chi(a)/(1+chi(a)z).

For nonzero alpha, the full-G factor F_alpha(chi) is zero unless alpha belongs to <chi>; if it belongs, let i in [1,e-1] satisfy i chi=-alpha, so

    F_alpha(chi)=n(-z)^(i-1)/(1+z^e).

Define the full-product moment for nonzero alpha,beta by

    T(alpha,beta)=[z^(k-2)] sum_chi chi(-x) P_chi F_alpha(chi) F_beta(chi).    (1)

In particular T(alpha,beta)=0 if no cyclic subgroup of H contains both alpha,beta.

If the family is a 2-design with pair replication lambda, the literal weighted ordered-distinct-pair sum, multiplied by n, is

    n lambda (A_alpha A_beta-A_(alpha+beta)),
    A_gamma=sum_(y in U) gamma(y).

It is also the coefficient of sum_chi chi(-x) P_chi times

    (F_alpha-d_alpha)(F_beta-d_beta)
           - sum_(y in U) (alpha+beta)(y) chi(y)^2/(1+chi(y)z)^2.

Write d_alpha=u_chi+alpha(a) w_chi. Since A_alpha=-1-alpha(a) for nonzero alpha, expanding and collecting terms shows that there are complex functions f,g on H minus {0} and H0 on H such that

    T(alpha,beta)=f(alpha)+f(beta)+beta(a)g(alpha)+alpha(a)g(beta)
                    +H0(alpha+beta).                         (2)

Indeed the cross terms F_alpha d_beta have precisely the indicated f,g dependence, the d_alpha d_beta products have only constant, single-evaluation, and product-evaluation terms, the subtracted diagonal depends only on alpha+beta, and A_alpha A_beta is 1+alpha(a)+beta(a)+(alpha+beta)(a). No assumption on lambda or the number of blocks is needed beyond design uniformity. This is a more flexible identity than an equal-product pair contrast.

## 2. Exact opposite-moment rigidity

**Lemma.** Let delta have maximum order e=p^E in H, let eta lie outside <delta>, and assume p>=5. Under (2),

    T(eta+t delta,-eta-t delta) is constant for all t in Z/e.       (3)

Proof. Set alpha_t=eta+t delta. These characters are all nonzero. If t-s is not divisible by p and some cyclic subgroup contains alpha_t and alpha_s, it contains their difference (t-s)delta and hence delta itself. By maximum order that subgroup equals <delta>, which would contain eta, a contradiction. Thus T(alpha_t,-alpha_s)=0 whenever p does not divide t-s.

Let omega be a primitive e-th root and write delta(a)=omega^L. By (2), after absorbing fixed evaluation factors into functions U,V, we have

    T(alpha_t,-alpha_s)=F(t)+G(s)+omega^(-L s) U(t)
                      +omega^(L t) V(s)+K(t-s).

For d=t-s and any nonzero t-Fourier frequency j, its Fourier coefficient is a function of d of the form

    Fhat(j) + omega^(-j d) Ghat(j)
             + omega^(L d) Uhat(j+L)
             + omega^((L-j)d) Vhat(j-L).                       (4)

The K term has no nonzero t-frequency. By the off-support vanishing above, (4) is zero for every d not divisible by p. A function on Z/e supported on pZ/e has a Fourier coefficient vector invariant under translation of its frequency by e/p, because omega^((e/p)d)=1 on that support. Every nonzero such coefficient vector has at least p nonzero entries. But (4) has at most four Fourier frequencies (coincident ones can be collected), fewer than p. It must vanish identically, in particular at d=0. All nonzero t-frequencies of the diagonal function vanish, proving (3). This argument allows arbitrary delta(a), not just an annihilator.

## 3. A second exact rigidity lemma for an order-p affine slice

Suppose eta has order p, eta(a) is nontrivial, and the rank of H[p] is at least two. There is an order-p epsilon independent of eta with epsilon(a)=1: the kernel of evaluation on H[p] has codimension one and excludes eta. For any u in F_p^*, take alpha_t=u eta+t epsilon, t in F_p. All distinct alpha_t,alpha_s are independent in H[p], hence cannot lie in the same cyclic subgroup of H. Thus T(alpha_t,alpha_s)=0 for t!=s. Evaluations alpha_t(a) are constant in t, and (2) becomes

    T(alpha_t,alpha_s)=f0(t)+g0(s)+h0(t+s).

If D(t)=T(alpha_t,alpha_t), the two-dimensional Fourier transform of the left side is p^(-2) sum_t D(t) omega^(-(j+l)t), depending only on j+l. The right side has support only on j=0, l=0 or j=l. For each sigma in F_p choose j outside {0,sigma,sigma/2}, possible since p>=5, and put l=sigma-j. This forces the Fourier coefficient of D at sigma to vanish. Consequently

    T(u eta,u eta)=0 for every u in F_p^*.                      (5)

## 4. Isolating a direct elementary factor

By hypothesis H has a direct C_p summand. Choose a generator eta of it, so eta has order p and eta is not in pH. Take delta of maximum order e=p^E>=p^2. Then eta is outside <delta>, because every order-p member of that cyclic subgroup belongs to pH. Also eta+delta has order e. In (1), the terms supporting eta are exactly the p-1 generators of <eta>: a cyclic group of larger p-power order cannot contain an element of order p outside pH. The terms supporting eta+delta are exactly the generators of its order-e cyclic subgroup. Thus (3) implies equality of two **isolated** opposite-character layers, of orders p and e.

Write h=e/p, M=n/e, N=n/p=h M; all h,M are powers of p, at least p. Put k=pl+r, 0<=r<p. For k>=p, write

    B=binom(N-4,l-1), C=binom(N-4,l-2).

These are nonnegative, B>0. For chi of order p in <eta>, the opposite product has index sum p. Its normalized contribution T/n^2 is (up to the common sign (-1)^(p-2)) chi(-x) times the coefficient of z^(k-p) in

    H_chi(z)=(1+z^p)^(N-2)/((1+z)(1+chi(a)z)).

If eta(a)=1, the coefficient is (-1)^r((r+1)B-(p-1-r)C). The sum of phases over the p-1 generators is p-1 or -1. Let s=r+1. The coefficient is nonzero: when s=p it is pB; otherwise, using C/B=(l-1)/(N-l-2), its numerator over the positive denominator N-l-2 is

    B * (s(N-3)-p(l-1)).

Since p divides N and p>=5, the factor in parentheses is congruent to -3s!=0 modulo p. Its absolute value is at least one, so the normalized opposite moment has absolute value at least B/N.

If eta(a) is nontrivial, choose omega=eta(a) and c with eta(x)=omega^c. For r<=p-2 the same moment has absolute value

    |p*1_(0<=c<=r) - (r+1)| (B+C) >= B,

by summing the geometric coefficient (-1)^r sum_(j=0)^r chi(a)^j over the p-1 generators with phases chi(-x). For r=p-1 the coefficient is zero; section 6 handles this one exact cancellation without a comparison to high order.

Thus in all cases other than eta(a) nontrivial and r=p-1, the normalized order-p opposite moment has absolute value at least B/N>0. If k<e, the order-e opposite layer vanishes because its index sum e exceeds k, contradicting (3).

## 5. Exact binomial domination for k>=e

For an order-e generator chi of the high cyclic subgroup, its opposite contribution is (up to sign) chi(-x) times the coefficient at k-e in

    (1+z^e)^(M-2)/((1+z)(1+chi(a)z)).

Put t=floor(k/e)-1>=0. For chi(a)=1, factor two copies of sum_(i=0)^(e-1)(-z)^i, leaving (1+z^e)^(M-4). The coefficient at et+u (0<=u<e) is

    (-1)^u ((u+1) binom(M-4,t)-(e-1-u)binom(M-4,t-1)),

whose absolute value is at most e binom(M-3,t). For chi(a)!=1, the two distinct linear factors divide 1+z^e; the quotient has degree e-2 and geometric-sum coefficients of magnitude at most e. The same bound follows, now with (1+z^e)^(M-3) left. There are fewer than e generators. The normalized high opposite moment has absolute value less than

    e^2 binom(M-3,t).                                      (6)

Let d=h-1, R=(h-1)M-1. Vandermonde gives

    B=binom(N-4,l-1) >= binom(M-3,t) binom(R,l-1-t).

Here l>=h(t+1), so l-1-t>=d. The reduced bound implies l-1-t<=(N-3)/2<=R-d: the latter inequality is exactly (h-2)(M-2)>=1. Binomial unimodality therefore gives binom(R,l-1-t)>=binom(R,d). The latter is at least

    d^d (M-1)^d / d!.

Except for h=M=p=5, this is strictly greater than e^2 N = p^2 h^3 M. Indeed:

* If h>=7 then d>=6 and p<=h. The ratio (M-1)^d/M is increasing for M>=5, so it suffices to show 4^d d^d/d! > 5(d+1)^5. At d=6 this follows from 4^6*6^6>720*5*7^5. On incrementing d, the left side increases by 4(1+1/d)^d>=4, while the right increases by ((d+2)/(d+1))^5<2 for d>=6. This proves it for all d>=6.
* If h=5 then p=5; unless M=5, its power-of-p property gives M>=25. At M=25 the required inequality follows from 4^4*24^4>24*25*5^3*25, and the same monotonicity in M applies.

So B/N exceeds (6), contradicting the exact equality (3).

The sole excluded arithmetic case is h=M=p=5, i.e. e=25,N=25,n=125. For 25<=k<=61, use the actual low coefficient lower bounds |(r+1)B-(4-r)C| and (when r<4) min(r+1,4-r)(B+C), rather than B/N. Both strictly exceed 625 binom(2,floor(k/25)-1). This is a **37-integer scalar check**, not enumeration of groups, deleted points or block families: the least margin is 40 at k=25 for the trivial deleted projection. The [Lean certificate](../sims/DirectPrime69.lean) checks every inequality and independently computes the required two Pascal rows by kernel reduction; see finite125Margins and rowsCorrect. Thus all orders in the stated class are covered outside the one cancellation residue.

## 6. The exact cancellation residue r=p-1

Suppose eta(a) is nontrivial and r=p-1. The hypothesis gives rank H[p]>=2, so the affine-slice lemma forces (5). Because eta lies outside pH, the full product T(u eta,u eta) has support only on the generators of the isolated order-p line. Write p=2m+1, omega=eta(a), eta(x)=omega^c, and B'_j=binom(N-3,j).

For chi=eta^s with the equal-test index i defined by is=-u, pair i=1,...,m with p-i. The smaller index gives residual degree p-1-2i and binomial index l; the complementary index gives residual degree 2i-1 and binomial index l-1. The exact coefficient formula in section 5 (distinct linear factors) yields, divided by n^2,

    T(u eta,u eta) = Fourier value at u of
                     B'_l P_c - B'_(l-1) Q_c,

where P_c,Q_c are integer vectors indexed by F_p. For each i=1,...,m put s_i=-1/i in F_p; P_c counts the exponents s_i(j-c) for 0<=j<p-2i, and Q_c counts -s_i(j-c) for 0<=j<2i.

Set c'=p-1-c. The latter exponent set for each i is the complement of the former set for c', via j -> p-1-j, so Q_c=m*ones-P_c'. Directly,

    sum P_c=m^2,
    P_c(0)=floor((p-1-c)/2),
    P_c(2)=floor(c/2).

For the last identity, s_i(j-c)=2 iff j=c-2i mod p; the prescribed interval contains this residue exactly when 2i<=c. The primed counts swap these coordinates. If every nonzero Fourier value vanished, the vector B'_l P_c+B'_(l-1)P_c' would be constant (the removed uniform vector is irrelevant). Its coordinate sum at 0 and 2 would have to be 2(B'_l+B'_(l-1))m^2/p. But the actual sum is (B'_l+B'_(l-1)) times the integer floor(c/2)+floor((p-1-c)/2), either m-1 or m, whereas

    m-1 < 2m^2/(2m+1) < m.

Since B'_l+B'_(l-1)>0, this is impossible. This is an exact all-order version of the residue p-1 argument in the fixed-prime manuscript. It contradicts (5), closing the cancellation case.

## 7. Small sizes and scope

For k=2, positive pair uniformity would require every pair to have sum x, impossible. For 3<=k<p, each positive size at most k is a unit modulo the group exponent, so full-G subset-sum counts of that size are independent of their prescribed sum by translation. The forced-point group-ring expansion (as in section 5 of the fixed-prime manuscript) gives singleton incidence at y equal to a constant plus (-1)^(k-1) times

    #{(t,i,j): t>=1,i,j>=0,t+i+j=k,t y+i a=x}.

Summing this quantity over G gives k(k+1)/2 because every t is a unit. The t=1 tuples yield k distinct y (ord(a)>=p>k-1), at least one not deleted. Since n>=p^3 and n-2>k(k+1)/2, some other undeleted y has count zero. Thus singleton incidences are not uniform. This proves all remaining sizes, and complement gives the stated range.

**Evidence.** [Lean](../sims/DirectPrime69.lean): two universal scalar algebra/inequality checks, two exact Pascal-row and n=125 margin checks, and two base numerical inequalities. Lean 4.36.0-rc2 kernel PASS with standard propext, Classical.choice, Quot.sound only; rowsCorrect is axiom-free. The character-theoretic proof and binomial comparison are analytic. [Diagnostic](../sims/direct_prime_pair69.py) checks the finite margin and the residue-vector identity independently.

This proves an all-order theorem for a broad non-elementary p-group class, complementary to A81's elementary and cyclic p^2 singleton exclusions. It does not settle p=3, groups whose cyclic factors all have exponent at least p^2, or general mixed-prime groups. In particular do not promote the unrestricted odd-order conjecture. The exact opposite-moment rigidity lemma is a new reusable necessary condition for pair designs, independent of the particular isolated low-order comparison.
