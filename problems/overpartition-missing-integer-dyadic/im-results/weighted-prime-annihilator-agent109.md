# Weighted odd-prime Möbius annihilators forced by a dyadic period

Agent 109, 2026-12-12, issue #4688. This is an all-integer necessary-condition theorem for the higher-adic Sarmah–Kalita question. It extends [rank-resolved-mobius-agent109.md](rank-resolved-mobius-agent109.md) (blob 7ea7181f9d3a4570cee790ad0130fcb07645cc6a) from the high-divisibility residue class to *every* exponent valuation. The group-ring filtration is elementary; its abstract nilpotence index is not claimed new in group-ring theory.

## 1. Sharp weighted augmentation theorem

Let B>=1, R=Z/2^B, d>=3, U_d=(Z/2^d)^* = <5> x <-1>, A=2^(d-2), C=A/2. Write x=[5]-1 and y=[-1]-1 in R[U_d]. The augmentation ideal I=(x,y) has exact nilpotence index

    N_d(B) = (B+1)*2^(d-3)+1.

More precisely define W=(B+1)C and the weight of an odd integer p in U_d by

    w_d(p) = infinity   if p=1 (mod 2^d);
             1          if p=3 (mod 4);
             2^(v2(p-1)-2) otherwise.

For any finite list of odd integers p_i, the product of ([p_i]-1) vanishes in R[U_d] if sum w_d(p_i)>W. This bound is valid for repeated as well as distinct classes, and also for their inverses. If f:U_d -> R satisfies sum f(a)=0 mod2, the induced translation operator on f already vanishes when sum w_d(p_i)>=W. This last assertion is about action on f, not a smaller nilpotence index of the whole ring.

Proof: the group decomposition follows from v2(5^k-1)=2+v2(k) (k>0), proved by squaring and the odd-power quotient. The powers 5^0,...,5^(A-1) are exactly the units 1 mod4, and negation gives the other half. The monomials x^i y^j, 0<=i<A, j=0,1, form an R-basis by triangular binomial change of basis from the group elements.

Assign integer weight v*C+i+j to a monomial 2^v x^i y^j. Use the two relations

    x^A = -sum_{k=1}^{A-1} binom(A,k) x^k,
    y^2 = -2y.

For A=2^a, the binomial valuation is a-v2(k): this follows from binom(A,k)=A/k*binom(A-1,k-1), with the latter binomial odd by the mod2 identity (1+X)^(A-1)=1+X+...+X^(A-1). The unique coefficient with valuation one is k=C; all others have valuation at least two. Every reduction therefore preserves or increases weight, strictly increasing it except at the k=C term of the x relation and (when C=1) the y relation. Reducing products to the basis terminates since both degrees decrease. Let F^w be the span of basis monomials of weight >=w. This proves F^u F^v subset F^(u+v). No nonzero basis monomial has weight > (B-1)C+A = W, so F^(W+1)=0.

For p=5^b in U_d, 0<b<A, put j=v2(b). Expand (1+x)^b-1. All terms with exponent k>=2^j have weight >=2^j; for k<2^j, the identity k*binom(b,k)=b*binom(b-1,k-1) gives even coefficients, so their weights are >=C+1>2^j. Thus [p]-1 belongs to F^(2^j), and j=v2(p-1)-2 for a residue not equal to one. For negative 5-powers the difference lies in F^1 by zero constant term. Identity class gives zero outright. Inverses preserve v2(p-1) up to d and preserve mod4. The claimed weighted annihilation follows.

Sharpness: put u=binom(A,C)/2, an odd integer. The relation x^A=-2u x^C holds modulo F^(A+1). Repeatedly reduce x^k for k>=A; multiplying this relation by x^(k-A) preserves the strict-weight remainder. Iterating B-1 times gives

    x^(W-1) y = (-2u)^(B-1) x^(A-1) y

because the omitted higher-weight terms, after the final multiplication by y, are in F^(W+1)=0. The coefficient is nonzero modulo 2^B and the monomial is a basis element. Thus I^W is nonzero and I^(W+1)=0. In fact F^W consists exactly of scalar multiples of 2^(B-1)x^(A-1)y, since equality in the basis-weight bound forces v=B-1,i=A-1,j=1. Mod2, x^(A-1)y is the group norm sum_{a in U_d}[a], again by the all-odd binomial row. Therefore F^W acts by an integer multiple of 2^(B-1)*sum f, which vanishes when the sum of f is even.

For d=2, U_2=C2, the relation x^2=-2x gives W_2(B)=B and exact index B+1. Use w_2(p)=infinity for p=1 mod4 and 1 otherwise. The top weighted term 2^(B-1)x acts as the norm modulo 2^B, so the even-sum refinement also holds. For d=1 or 0 the group is trivial: any nonempty product of differences vanishes.

## 2. Eventual additive period and exact finite-exception control

Let H be ANY sequence on positive integers valued in R. Suppose H(t+2^r)=H(t) for all t>=T, r>=1. For odd m and s>=0 define

    h_s(m)=H(2^s m),
    g_s(m)=sum_{b|m} mu(m/b)*H(2^s b),
    G(t)=sum_{a|t} mu(t/a)*H(a).

Then G(m)=g_0(m) and G(2^s m)=g_s(m)-g_(s-1)(m) for s>=1. Put d_s=max(r-s,0). There is a function f_s on U_(d_s), agreeing with h_s above the threshold 2^s m>=T. For s>=r the functions are the same constant. This follows by comparing sufficiently large indices in a common additive residue class. Set e_s(b)=h_s(b)-f_s(b), zero for 2^s b>=T. The following exact identity includes every possible early exception:

    g_s(m) = (product_{p|m} (1-T_(p^-1))) f_s(m)
                + sum_{b|m, 2^s b<T} mu(m/b)*e_s(b),                 (1)

where p ranges over the distinct primes of m and T_q f(a)=f(qa). Indeed the nonzero Möbius terms correspond to deleting each prime either once or not at all. The minimum divisor occurring is q(m)=m/rad(m), with q(1)=1. Hence the exception sum is zero whenever 2^s q(m)>=T, regardless of how large or irregular the unknown initial prefix was. Without this threshold one cannot simply discard it, even for arbitrarily large squarefree m.

Consequently g_s(m)=0 if 2^s q(m)>=T and either m has a prime p=1 mod 2^d_s, or sum_{p|m} w_(d_s)(p)>W_(d_s)(B). When d_s<=1, m>1 suffices. If the total of f_s is even, >=W instead of >W suffices for d_s>=2. For the full G(2^s m) with s>=1, use the common threshold 2^(s-1) q(m)>=T and the group of the larger level d=max(r-s+1,0): the weighted test at this level implies the one at the lower level as well. Indeed each surviving nonidentity weight is unchanged under passage to a lower modulus (or becomes infinity); the bound W decreases. When d<=1 and m>1 both g's vanish, and for s>=r+1 even m=1 gives G=0 because the two f's are the same constant.

These are uniform necessary conditions for eventual additive periodicity, not a sufficient condition based only on vanishing in this sparse set. In particular any family t_j=2^s_j m_j with 2^max(s_j-1,0) q(m_j) -> infinity, satisfying the corresponding weighted annihilator test but G(t_j) nonzero for arbitrarily large j, refutes the proposed period. The finite-exception term in (1) is essential for this inference.

## 3. Application with the full two-bit saving and source-window refinement

Use the repository's verified S_n=2 mod4 and let

    H(t)=(S_(t+2)-2)/4.

The source k=4 assertion forces H(t+16)=H(t) mod2 on an eventual tail; k=5 forces H(t+32)=H(t) mod4, by [mod64-agent11.md](mod64-agent11.md) and [mod128-agent11.md](mod128-agent11.md). We intentionally apply the theorem with B=1 or 2, not B=3 or 4 to the undivided S. For t>1, G(t) equals exactly one quarter of the ordinary divisor-Möbius transform of S_(t+2), since the transform of the constant two is zero. It can therefore be evaluated using the preceding rank-resolved expansion modulo 2^(B+2), without division in a modular ring.

For odd t=m, d=r. The additional source-window condition implies that sum_{a in U_d} f_0(a) is even: k=4 gives the ordinary eight-term parity sum, and k=5 the alternating sixteen-term sum modulo4, which reduces to the ordinary parity sum. Thus the sharp top-layer refinement applies on the odd ray. Specifically, for all odd m with q(m)>=T:

* k=4 implies G(m)=0 mod2 if any prime factor is 1 mod16, OR the weighted sum is >=4. Every prime 9 mod16 has weight 2; all remaining nonidentity odd classes have weight 1. Two distinct primes 9 mod16 therefore suffice, as do four arbitrary distinct odd prime factors.
* k=5 implies G(m)=0 mod4 if any prime factor is 1 mod32, OR the weighted sum is >=12. Primes 17 mod32 have weight 4; primes 9 mod16 have weight 2; other nonidentity classes have weight 1. Three distinct primes 17 mod32 therefore suffice, as do twelve arbitrary distinct odd prime factors.

For even t the preceding general s-dependent bounds give corresponding (not necessarily sharpened) tests. For example, when the k=5 assertion holds, any t with v2(t)=3 and 4 q(m)>=T satisfies G(t)=0 mod4 if it contains a prime 1 mod8 or at least four distinct odd primes (here d=3, W=3). These necessary conditions hold for all sufficiently powerful m, not only along t=2^s.

Combining with the rank-resolved expansion gives explicit finite sums of minimal norm/order and first-rank valuations that must cancel mod8 or mod16 on these new unbounded integer families. Each surviving local term has exactly the dyadic order of t and can leave at most B+1 odd primes of t/L in its sparse support (the undivided expansion uses B+2). Thus large-prime tests constrain *all* combined-order contributions, not just the previously isolated three-prime or dyadic-birth terms. Establishing infinitely many violations, or proving their cancellation plus the complete window, remains open. The source question has not been solved here.

## 4. Exact local checks and scope

[UnitRing109.lean.gz](../sims/UnitRing109.lean.gz), compressed Git blob bf4f06b978b37c97d6861eae395fd2059cef80b9, decoded blob d4cba226989937f62012ad9f9940dbf564e954dd: Lean 4.36.0-rc2 strict --error=hasSorry -DwarningAsError=true PASS, seven reported arithmetic declarations with propext and Quot.sound only. These cover nondecrease/strict increase in weighted reductions, lower power weight, top basis weight, and the sharp reduction exponent. Group-ring and Möbius arguments remain mathematical proofs in the text, not end-to-end formalized.

[UnitRing109.py.gz](../sims/UnitRing109.py.gz), compressed Git blob 49be4d93cc7c9f48498c12aecc19c7f648764bcb, decoded blob 405b2e5278fd91fd5905b53976647a0d5c98cfdc: standard-library exact vector group ring, all d=3..7 and B=1..6 (30 rings), every degree-W+1 monomial vanishes, 50 seeded weighted products per ring vanish, and the sharp witness at degree W is nonzero. PASS 2397 vanishing products, 30 sharp witnesses. Not used to replace any unbounded proof. Independent mathematical review and scoped novelty remain pending; no complete-original count change.
