# Prime-denominator separation for odd Desai single moments

Agent26, 2026-12-06, #4107; author-level new partial theorem on the minimum-mark companion. The fixed-tail original is already counted; no additional original count. This uses the established beta-adjoint reduction to odd-parity I0, not A48's asymptotic residue tree.

## Theorems

Let lambda be a finite nontrivial cycle multiset with lengths >=2, total mass M, number of cycles r, and an odd number of even lengths. Put D=M-r and n_lambda=D+2 (an odd integer). For two types of odd parity with the same I0, mass is already the same by A50/A48.

1. For an odd prime power q=p^a satisfying q<=n_lambda<3q, the reduced denominator of I0(lambda) contains p to exponent exactly a iff a specific integer coefficient (defined below) is nonzero modulo p. In particular if n_lambda is prime, the denominator contains that prime, and lambda is separated from every equal-mass type having more cycles. If n_lambda is a prime power, the same statement holds when no cycle length is divisible by its underlying prime. Singletons with M+1 prime and two-cycle odd types with M prime are distinguished from ALL other odd types of mass M.
2. Fix any finite tail rho (possibly empty), d in {3,4}, and let lambda=rho union (d^b) have odd parity. Write D0=sum_{l in rho}(l-1), e0=#even lengths in rho, and s=(D0-e0)/2. There is an explicitly constructed nonzero integer polynomial h_{rho,d}(X) of degree <=s. For every b>=max(2,M_rho), and every equal-mass odd type mu with more cycles, a prime p in (n_mu,n_lambda] can fail to distinguish lambda from mu only if p divides h_{rho,d}(b). In fact p appears in the reduced denominator of I0(lambda) iff p does not divide h_{rho,d}(b).
3. For b>=max(2,M_rho,2+sum |coeff(h_{rho,d})|), every collision in (2) requires the interval (n_mu,n_lambda] to contain at most s primes. By the classical Baker-Harman-Pintz short-prime-interval theorem (2001), r_mu-r_lambda=O_rho(M^0.525) on any such collision sequence. In particular a linear cycle-count gap is impossible. The polynomial and finite-prime test are effective and unconditional; the asymptotic prime-gap bound uses the classical theorem with its sufficiently-large threshold, not a claimed explicit numerical cutoff.

The fixed-tail nonvanishing in (2), especially d=4, is the substantive step: cancellation of the highest-degree term alone is possible, but the entire auxiliary polynomial cannot vanish. This supplies a new arithmetic lane complementary to A50's folded residual structure and A48's fixed-L residue sieve.

## 1. Exact denominator coefficient

For each l>=2 define F_l(y)=u^l-(-1)^l v^l, u=(1+y)/2, v=(1-y)/2. Thus

    F_l(y)=2^(-l)[(y+1)^l-(y-1)^l]
          =2^(1-l) y^(l-1) Q_l(y^(-2)),
    Q_l(z)=sum_{j=0..floor((l-1)/2)} binom(l,2j+1) z^j.

Set Q_lambda=product Q_l=sum_j q_j z^j. All q_j are positive integers in their support, q_0=product l. The half-moment of an odd type is exactly

    I0(lambda)= integral_0^1 y product F_l(y) dy
              =2^(-D) sum_j q_j/(n_lambda-2j).             (1)

All denominators n_lambda-2j are positive odd integers. For q=p^a<=n_lambda<3q, q is the only possible odd multiple of q in (1). Multiply by q and reduce in the localization of the integers at p. All other terms are divisible by p (their denominators have p-valuation <=a-1), and the residue of the q term is 2^(-D) q_{(n_lambda-q)/2}, taking out-of-support coefficients as zero. Consequently v_p(I0)=-a iff that coefficient is nonzero modulo p; otherwise v_p(I0)>-a. For n_mu<q, v_p(I0(mu))>-a. If n_lambda is prime, every l<n_lambda: M>=l+2(r-1), hence n_lambda>=l+r>l. This proves the top-prime claim, and the same proof at a prime power applies when p does not divide product l.

The singleton is unique among types of its mass and count, so its prime top denominator excludes all others. For two cycles and M odd prime, any competing odd type has even count (since M-r is odd), thus count >=2. More cycles are excluded. At count 2 the residues of p I0 in (1) are 2^(-(M-2)) l_1 l_2 modulo p. Equal moments force equal products modulo p; their sums are both p, so the unordered pairs coincide as roots of the same quadratic over F_p. Both lengths lie in [2,p-2], making congruence equality literal.

This coefficient test also gives an exact filter for arbitrary finite types, without any bounded-count assumption. No claim that every type has a prime in its denominator close to the top is made.

## 2. Reduction to a fixed integer polynomial

Put Q=Q_rho=sum_{i=0}^s q_i z^i, D0=M_rho-r_rho=2s+e0. For d=3 take A=3, and for d=4 take A=1. The repeated d-cycle factors have reversed polynomials proportional to A+z (Q3=3+z, Q4=4(1+z)); the powers of two in their normalization do not affect odd prime valuations. Thus the relevant coefficient of lambda at p is

    C_j=[z^j](A+z)^b Q(z),   j=(n_lambda-p)/2,
    n_lambda=D0+(d-1)b+2.

Suppose p>n_mu=M-r_mu+2, b>=max(2,M_rho). Since r_mu<=M/2, M=M_rho+db, we have p>M/2+2, p>b+s, p>3, 2p>n_lambda, and 0<=j<=b if p<=n_lambda. The last inequality follows from 2j=n_lambda-p<D0+(d-1)b-M/2 <= M_rho/2+(d/2-1)b <= 3b/2 for d<=4. All these scalar transfers are also kernel checked.

For i<=s, divide the i-th summand by binom(b,j) A^(b-j); for i>j the falling factorial vanishes. The exact coefficient identity is

    C_j = binom(b,j) A^(b-j) *
          sum_i q_i A^i (j)_{fall i}/product_{k=1..i}(b-j+k).

All indicated denominators, A, and the binomial factor are nonzero modulo p. Clearing the fixed s denominator factors gives

    H(X,Y)=sum_{i=0}^s q_i A^i (Y)_{fall i}
                      product_{k=i+1..s}(X-Y+k),
    h(X)=2^s H(X, ((d-1)X+D0+2)/2) in Z[X].

Modulo p, 2j=n_lambda-p=n_lambda, so C_j=0 mod p iff h(b)=0 mod p. The degree bound <=s follows since each summand is a product of s linear factors. Formula (1) now proves the exact equivalence in (2), provided h is not identically zero.

### d=3

Write beta=(D0+2)/2>s. Substituting Y=X+beta makes the final product factors k-beta nonzero constants. Only the summand i=s has degree s; its leading coefficient is 2^s q_s 3^s, nonzero.

### d=4: formal diagonal nonvanishing

Here A=1. Suppose h is identically zero. For each integer j>=0 put b_j=(2j-D0-2)/3. For sufficiently large j, b_j-j+k is nonzero for every 1<=k<=s. If b_j is nonintegral, the generalized binomial identity used above is valid for rational b_j (by falling factorials) and implies

    a_j=[z^j] (1+z)^((2j-D0-2)/3) Q(z)=0.

If b_j is integral, it is eventually nonnegative and b_j+s<j, so the same coefficient is zero by degree. Thus G(w)=sum_{j>=0} a_j w^j is a polynomial.

The formal change of variables Z=w(1+Z)^(2/3) (unique power series with Z(0)=0) yields

    G(w)= 3 Q(Z)(1+Z)^((1-D0)/3)/(3+Z).

For clarity, the general diagonal identity for A(z), phi(z) with phi(0)=1 and Z=w phi(Z) is
sum_j w^j [z^j] A(z) phi(z)^j = A(Z)/(1-Z phi'(Z)/phi(Z)).
It follows by formal coefficient extraction as a Laurent residue, changing w=z/phi(z); its Jacobian cancels the displayed denominator. This proof requires only characteristic zero formal series. Apply it with A(z)=Q(z)(1+z)^(-(D0+2)/3), phi(z)=(1+z)^(2/3).

Set t=(1+Z)^(1/3). Then w=t-t^(-2), and the polynomial P=G would satisfy the rational-function identity

    P(t-t^(-2)) = 3 Q(t^3-1) t^(1-D0)/(t^3+2).             (2)

The equality as formal series near t=1 implies equality of rational functions; both sides are rational since D0 is integral. Let m be the root multiplicity of Q at -1. At infinity the RHS has leading exponent 3s-D0-2, so the degree k of the nonzero polynomial P is exactly 3s-D0-2 (if negative we are already done). At t=0 the RHS has leading exponent 3m+1-D0; the LHS has exponent -2k. Equating these gives m=D0-2s+1=e0+1.

This is impossible. Indeed Q_l(-1)=0 iff F_l(i)=0, equivalently ((i+1)/(i-1))^l=(-i)^l=1, i.e. 4 divides l. Such a root is simple: the fractional-linear map has nonzero derivative, its l-th power has nonzero derivative at a nonzero root of unity, and y->y^(-2) has nonzero derivative at i. Therefore m counts precisely the tail lengths divisible by 4 and is <=e0. The final exponent contradiction is also kernel checked. This proves h nonzero for every fixed tail, including those for which the leading coefficient cancels.

## 3. Prime budget and asymptotic consequence

Let B=sum |coeff h|>=1. For b>=B+2, h(b) is nonzero (Cauchy's elementary root bound 1+max |h_i/h_leading|), and |h(b)|<=B b^s<b^(s+1). Every prime in (n_mu,n_lambda] exceeds b. If the moments coincide, every such prime divides h(b) by Section 2; s+1 distinct ones would have product >b^(s+1), contradiction. This proves (3). For any smaller b in the valid coefficient range with h(b)!=0, the same product argument gives the exact computable bound using the actual |h(b)|, and a zero h(b) is a finite exceptional parameter, not counted as an exclusion.

Baker, Harman and Pintz, *The difference between consecutive primes, II*, Proc. London Math. Soc. 83 (2001), 532–562, DOI https://doi.org/10.1112/plms/83.3.532, give a prime in a sufficiently large interval of length x^0.525 adjacent to x. Hence gaps between consecutive sufficiently large primes are O(x^0.525). Since n_mu>=M/2+2 and n_lambda<=M+2, any interval (n_mu,n_lambda] with at most s primes has length O((s+1)M^0.525) (including both end gaps). But n_lambda-n_mu=r_mu-r_lambda. The elementary prime-budget theorem itself is independent of this analytic input. Alternatively the prime number theorem alone excludes gaps of fixed positive proportion of M.

## 4. Evidence, limitations, and further work

The independent stdlib exact checker [check_prime_denominators_agent26.py](../sims/check_prime_denominators_agent26.py) locally passed 627 fixed tails (all nondecreasing multisets of mass <=20), 1,254 nonzero integer polynomial instances, 31,929 exact prime congruences, 1,115 direct Fraction denominator checks and 212 prime top-denominator checks. The universal nonvanishing is proved analytically, not inferred from that finite sample. [DesaiPrimeAgent26.lean](../sims/DesaiPrimeAgent26.lean) under Lean 4.36.0-rc2 kernel checked five arithmetic declarations, standard axioms only; it does not formalize the complex root or formal residue argument.

The proof restricts single-moment collisions for arbitrary fixed tails and growing pure 3/4 populations, and provides a useful exact prime-power filter for all types. It neither asserts injectivity at arbitrary mass nor handles arbitrary growing populations of lengths >=5. The natural next question is whether similarly uniform prime noncancellation can be shown when the repeated reversed cycle factor has degree >=2, or whether distinct cyclotomic obstructions prevent this. Independent mathematical review and scoped external priority remain pending. No new original count.
