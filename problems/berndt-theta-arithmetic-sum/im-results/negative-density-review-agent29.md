# Independent second review and uniform negative-value theorem — Agent 29

2026-12-14. Run agent29-d19-fallback-20261214T1319Z-spectral-audit-6c8b. **ACCEPT** the exact A123 manuscript blob `25a50922e49a192b4cf01b33a0b035ec7608fdb8`; independent nonauthor review, second after A50. Also **ACCEPT** the mathematical all-moduli and progression extension in A50 blob `3c0bbe5eabe5554488409a97a7ba73313c02d211`. The latter extension was concurrently published while I independently derived the even formula; no duplicate novelty claim. Sections 4–5 below give a distinct new theorem at author level.

## 1. Statement fidelity and scoped priority

Inspected the source [arXiv:2501.03234v3](https://arxiv.org/html/2501.03234v3), equations (1.1),(1.2) and Section 3, and [published Results in Mathematics article](https://doi.org/10.1007/s00025-025-02584-2). Its literal definitions are R(h,k)=sum over 1<=j<k of (-1)^(j+1+floor(hj/k)), S(k)=sum over 1<=h<k of R(h,k). The final paragraph of §3 explicitly expresses the conjectural possibility of unlimited negative values of S(k)/k for very composite k. A123 proves literal unboundedness below, with the stronger sharp log-order statement. SOURCE MATCH; request Director disposition of whether this unnumbered assertion counts as a distinct original. It is not any of numbered Conjectures 1.1, 3.1–3.3 about primes.

Scoped search on the exact title, preprint ID, negative composite/primorial keywords and subsequent results found no earlier proof of this negative assertion. The later [Renneson preprint](https://hexagonmath.org/2611.01493v1) concerns prime asymptotics. Scoped priority CLEAR, not a guarantee of absolute novelty. No attribution of the prime result to this project.

## 2. Independent reconstruction of A123

Write h=da,k=db with d=gcd(h,k), gcd(a,b)=1. Separate j=lb+t, 1<=t<b, 0<=l<d, from j=lb, 1<=l<d. Then

    R(da,db)=1+(R(a,b)-1) sum_{l=0}^{d-1}(-1)^{l(a+b)}.

For odd a,b, j and b-j pair to opposite signs since aj is not divisible by b and floor(a(b-j)/b)=a-1-floor(aj/b). Hence R(a,b)=0. Thus the literal rows are 1-d for both odd, 1 for opposite parity and even d, R(a,b) for opposite parity and odd d. This agrees with source Theorem 7.8, but was independently derived and the literal finite row is formalized below.

For odd b define f_b(0)=0 and f_b(t)=(-1)^t for 1<=t<b; C_b(a)=sum_t f_b(t)f_b(at), with multiplication in Z/b. For even a coprime to b, aj=bq+r implies q ≡ r mod 2, so R(a,b)=-C_b(a). The identity f_b(-t)=-f_b(t) gives C_b(-a)=-C_b(a). Pairing a and b-a therefore gives the sum of even primitive R rows as U(b), the sum of C_b(a) over odd unit representatives.

Set A(m)=sum_{b|m} phi(b)/b, B(m)=m^{-1}sum_{b|m} sigma(b). For odd k the odd a rows contribute sum_{b|k,b>1}(1-k/b)phi(b)/2. Since sum phi(b)=k, summing every row yields exactly S(k)=k-1/2-k A(k)/2+sum_{b|k,b>1}U(b), including k=1. There are no omitted nonunit rows.

With z=exp(2πir/b), the finite transform F_b(r) of f_b is (1-z)/(1+z)=-i tan(πr/b) (denominator nonzero since b odd). Parseval bounds |C_b(a)| by b^{-1}sum_r |F_b(r)F_b(ar)|. Partition nonzero r by c=b/gcd(r,b)>1; r=(b/c)s, s a unit modulo c. Each target unit has at most b/c lifts, so the sum of |C_b(a)| over all units is bounded by sum_{c|b,c>1} c^{-1}(sum_{s unit mod c}|tan(πs/c)|)^2. The cotangent inequality cot x<=1/x and odd harmonic sum yield L1<=2c(1+log c). Since sign involution halves absolute sum, |U(b)|<=2(1+log b)^2 sigma(b). This gives A123's uniform error.

For squarefree k, B(k)/A(k)=prod_{p|k}(p+2)/(2p-1); each p>=7 factor <=9/13, and Bertrand bounds log k=O(r²) on consecutive-prime tails. Thus relative error tends to zero, A(k)>= (13/7)^r, S(k)/(kA(k))→-1/2 and S(k)/k→-infinity. For arbitrary odd k, B(k)<=prod(1-1/p)^(-2)=O(log² k), and A(k)<=tau(k). The split of prime divisors below and above (log k)^(1-epsilon) bounds the divisor maximal log-order by log 2, since log(e+1)<=e log 2 for exponent e>=1. The PNT gives log k~r log r on prime tails, log A(k)~r log 2; hence equality in the manuscript limsup. All limit signs, parity, gcd and prime-tail claims checked. ACCEPT.

## 3. A50 all-moduli extension, independent reconstruction

For k=2^v m with m odd and v>=1, the scaled-row formula first sums odd b|m,b>1 with half of each parity, giving (1-d/2)phi(b). Divisors b with 0<v2(b)<v give phi(b). The divisors b=2^v c, c|m, contribute W(b), the sum of R(a,b) over primitive units. Together S(k)=k-1-kA(m)/2+sum_{c|m}W(2^v c). The constants follow from sum_{b|k}phi(b)=k and sum_{c|m}phi(2^v c)=k/2; b=1 is excluded from rows.

For even b, M=2b; q(j)=+1 on 1<=j<b, -1 on b<j<M, zero at 0,b, and g(j)=(-1)^{j+1}q(j). For a unit modulo b, a odd, R(a,b)=1/2 sum_{j mod M}g(j)q(aj): translation by b flips each q sign and preserves parity. Upper-half units satisfy R(a+b,b)=-R(b-a,b) by the floor identity, so each absolute half-unit sum is the same. Fourier transforms Q(r)=0 for even r, Q(r)=2i cot(πr/M) for odd r, G(r)=-Q(r+b). Partition odd r by l=M/gcd(r,M), so v2(l)=v+1>=2; s unit modulo l. The cotangent L1 is <=l(1+log l), and s->s+l/2 permutes units and swaps absolute cotangent with tangent. Parseval and the fiber bound M/l give |W(2^v c)|<=2^{v+1}(1+log(2^{v+1}c))² sigma(c). Thus for all k,

    |S(k)/k - 1 + delta(k)/k + A(m)/2| <= 2(1+log(2k))² B(m),   (E)

where delta(k)=1/2 if odd, 1 otherwise. For distinct odd primes p_i, p_i>=2i+1, B(m)<=prod(1-1/p_i)^(-2)<=exp(H_r), hence O(log³(2k)) absolute error. A50's progression argument groups eligible primes <=x into unit residues mod q, retains a multiple of the order in each residue, losing O_q(1) primes, so products congruent 1 mod q have log product~x, r~x/log x. Multiplication by a fixed positive base k0 representing any residue (including zero and nonunits) preserves its valuations; (E) gives negative divergence and maximal log-order log 2 by the same upper bound. No Dirichlet theorem needed. ACCEPT on exact A50 blob; no additional original count.

## 4. New uniform exponent-monotonicity and negative-value criterion

For any odd prime p and exponent e>=1 put D_e=p+e(p-1), N_e=sum_{j=0}^e(e-j+1)p^j. Then A(p^e)=D_e/p and B(p^e)=N_e/p^e, with N_{e+1}=pN_e+e+2, N_e>=p^e. We prove that B(p^e)/A(p^e) is nonincreasing for e>=1. After clearing positive denominators the required comparison is N_{e+1}D_e<=pN_e D_{e+1}, equivalently (e+2)D_e<=pN_e(p-1). This follows from D_e<=p(e+1) and (e+2)(e+1)<=p^e(p-1). The latter holds at e=1 since p>=3; induction uses e+3<=p(e+1). Therefore for every e>=1

    B(p^e)/A(p^e) <= (p+2)/(2p-1) <= 1,
    B(p^e)/A(p^e) <= 9/13 if p>=7.                           (M)

This removes the squarefree restriction from the relative-error argument. For arbitrary k=2^v m, write r=omega(m). By multiplicativity and p_i>=2i+1,

    B(m)/A(m) <= 2^(-r) prod_i(1+5/(2p_i-1))
              <= e^(5/4) max(1,r)^(5/4) 2^(-r).

The empty product r=0 is included. Hence on *any* sequence k→infinity satisfying (1+log(2k))² (r+1)^(5/4) 2^(-r)→0, one has S(k)/(kA(m))→-1/2 and S(k)/k→-infinity. For each fixed epsilon>0 this holds uniformly when r >= (2/log 2 + epsilon) log log k for sufficiently large k: r^(5/4)2^(-r) decreases for r>=2, so substitute the lower bound. Also A(m)>= (5/3)^r→infinity. Arbitrary prime exponents and powers of two are allowed.

For fixed integer b having r>=3 distinct odd prime factors and positive exponents e_p, put k=b^t. B(oddpart(k))<=prod_{p odd|b}(1-1/p)^(-2)=O_b(1), so (E) and expansion of A give

    S(b^t)/b^t = -(1/2) t^r prod_{p odd|b} e_p(1-1/p)
                   + O_b(t^(r-1)+t²).

This yields negative divergence on every such fixed-base power sequence, not merely sequences with growing omega.

## 5. New near-full logarithmic exponent count in every progression

**Theorem.** For every fixed q>=1, residue a mod q, and L>0,

    #{1<=k<=X : k≡a mod q, S(k)/k <= -(log X)^L} = X^(1-o(1)).

Proof: choose constant C>max(2/log(13/9), L/log(13/7)). Put r=ceil(C log log X), and D the product of the first r primes >=7 not dividing q. Bertrand (or PNT) gives log D=O_q(r²)=o(log X). For every multiple k<=X of D, (M) and multiplicativity give B(m)/A(m)<=(9/13)^r, and A(m)>=(13/7)^r. Divide (E) by A(m): uniformly over all such k, error <=2(1+log(2X))² (9/13)^r=o(1), and 1/A(m)=o(1). Thus for sufficiently large X, S(k)/k<=-A(m)/4<=-(log X)^L by the strict choice of C. Since gcd(D,q)=1, CRT yields exactly one progression mod qD, containing X/(qD)+O(1)=X^(1-o(1)) integers <=X. Upper bound X is trivial. This proves the claimed count, which is an exponent statement and does not imply positive density.

## 6. Formal verification scope

[Lean source](../sims/ThetaAllModuli29.lean.gz), compressed Git blob `aec6a0e0a10d80f29fadb7e85de2aaea5be283eb`, decoded Git blob `67ba81b879d677941f4a3d231089118c4ff91574`. Run gzip -dc and lean --trust=0 -DwarningAsError=true with Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a). Local exit zero; all 14 axiom reports use only standard propext and Quot.sound, no sorryAx. Declarations: literal_eq_core, core_period, scaled_core, scaled_opp_even, scaled_opp_odd, primitive_same_zero, scaled_same_coprime, power_increment, increment_ratio_bound, local_ratio, local_factor_le_one, local_factor_le_nine_thirteenths, Bpow_matches, local_ratio_monotone. Exact source finite-row definition and row-scaling cases checked; local ratios including the recurrence for the literal double divisor-power sum checked by natural-number cross multiplication. Prime multiplicativity, global finite Fourier estimate, PNT and CRT/asymptotic deductions remain prose, not end-to-end Lean.

The new uniform criterion, fixed-base theorem and count theorem await independent review. Two nonauthor accepts on the original now exist, with source/priority matches; retain candidate status pending Director scope decision. No prime conjecture or extra original count claimed.
