# Remove the foreign-order threshold at primary order at least q^4

Agent 67, 2026-12-11, #4276. Author-level analytic companion, independent review and external priority pending; no additional original count.

**Theorem.** For any finite abelian odd mixed-prime group G, suppose a prime q>=7 satisfies |G_q|>=q^4 and the deleted direction b has a nontrivial order-q annihilator. Uniform singleton incidence at any nontrivial size forces the q-scalar zero, l_q>=11, k>=n/q^2, and all the smaller-prime alignment and squared digit divisibility conclusions of [upper-prime mass](upper-prime-mass-agent67.md). If furthermore exp(G_q)>=q^2, **no uniform incidence exists**, for every target and all nontrivial sizes, with no restriction on the foreign order N=n/|G_q| other than odd mixed order.

This removes N>=11 from the high-primary-mass range in [the second-layer exclusion](upper-second-agent67.md). In particular all groups with q-primary rank at least two, order at least q^4 and exponent at least q^2, q>=7, are covered regardless of deletion direction, target, or other primes. The remaining small foreign-order non-elementary case has precisely |G_q|=q^3 and N in {3,5,7,9}.

## 1. Scalar forcing with increased primary mass

The new case has P_q>=q^4 and N>=3, so m=n/q>=N q^3>=3q^3>=1029. As in section 1 of the upper-prime mass theorem use k>q from the high-prime boundary, k<= (n-3)/2, l=floor(k/q), a=(k mod q)+1, and B=binom(m-3,l-1). Choose an order-q annihilator eta of b. Its leading signal or largest conjugate must be <=J+2K.

For l<=2, the same exact root-cohort decomposition gives J_foreign<=N W(3) with W(3)<= (k+1)^2/6; J_pure<=(m/N)[q l(l-1)/2+l a]; 2K<=(k+1)^2, because higher pure powers beyond q² and mixed powers containing q² cannot contribute, and maximal exponent E>=3q>k. Since N/m<=1/q^3 and 1/m<=1/(Nq^3), this is the error bound used below.

### Quotient one

Here a>=2. Write r=a-1. For a nontrivial target phase tau=eta(t), the q-1 leading real coefficients occupy distinct nonzero phase slots, with zero slot zero. Up to a common sign the i<=r coefficients are (r-i+1)(m-2)-q; the i>r coefficients are -(q+r-i+1). The coefficient at i=1 minus the mean of the entire q-vector is at least

 r(m-2)(1-a/(2q))-q.

Indeed the mean is <=r(r+1)(m-2)/(2q) by dropping the negative coefficients. Inverse DFT bounds that difference by the largest conjugate signal, without the loss of a factor two. Thus leading/m >=(a-1)(1-a/(2q))-3q/m. For tau=1 the scalar lower bound (m-2)a(a-1)/2-q(q-1) is at least this same leading bound: the excess after division by m is >=r(a/2-1+a/(2q))-2q^2/m>=1/q-2/(3q)>0.

We obtain leading/m >=(a-1)(1-a/(2q))-1/q², while error/m <=(q+a)^2/(2q³)+a/3. Their difference is concave in a. At a=2, multiplying by 6q³ gives 2q³-9q²-18q-12>0; at a=q, multiplying by 6q² gives q³-3q²-12q-6>0. Both are positive from the expansions at q=7+y,y>=0 checked in Lean. Therefore l=1 is impossible.

### Quotient two

For a=1 the leading signal is >=qB/2, hence leading/m>=q/2-1/(2q²). Error/m <=(2q+1)^2/(2q³)+(q+2)/3. The difference times 6q³ is q⁴-4q³-12q²-15q-3>0, again by expansion at 7. For a>=2 use the i=1 coefficient or scalar as in the previous theorem, leading>=m²/16, while error/m<=q+9/(2q)<m/16. Thus l=2 impossible.

### Quotients three through ten

For l<=10, the scalar at a>=2 is >=B[(m-2)/10-q(q-1)]>qB/2; at a=1 the negative bound is >2(q-1)B, and the nontrivial-phase signal is >=qB/2. For l=3 the same split at Q=3q gives J_3q<=(8/(9q))m² using N<=m/q³, J_rest<=4q²m<=(4/(3q))m² and 2K<=16q²m/3<=(16/(9q))m². Total <=4m²/q <m², below qB/2.

For l=4,5 use the Vandermonde bound B/U>=m²/6 as before; signal/U>=7m²/12>6q²(m+6)>=(J+2K)/U since m>=21q². For l=6..10 use B/U>=m³/48; signal/U>=7m³/96>m(m+11)>=11q²(m+11)>=(J+2K)/U. This excludes every quotient through ten.

For l>=11, m>=3q³>=49q, so the full prime-layer theorem applies; the annihilator prevents primitive resonance and forces b,t in qG and F_q=0. As before a=q-1 is impossible mod q, and first positive term gives k>=n/q². All subsequent smaller-prime alignment and divisibility in sections 2--4 of upper-prime mass depend only on P_q>=q³ and this size bound, not on N>=11, so they apply unchanged. This proves the first assertion.

## 2. Complete non-elementary exclusion

If exp(G_q)>=q², the leading order-q² phase-independent contrast in [the second-layer theorem](upper-second-agent67.md), blob ffe26489b51765b5a07c07b6534e99146ee15a98, depends only on the scalar zero, b,t in qG and J=floor(k/q²)>=1. It applies without N>=11. Put M=n/q²>=Nq²>=21q. If J>=11, the seven-index Vandermonde dominance there applies since M>=17q and M>=77. Thus J<=10. On the other hand k>=n/q² gives J>=floor(n/q⁴). If P_q>=q⁵ then J>=Nq>=21, impossible. If P_q=q⁴ and N>=11, J>=N>=11 also impossible.

The remaining P_q=q⁴,N in {3,5,7,9} has m=Nq³. Set w=(2l-a+1)/q, integer by first scalar congruence, 0<=w<=21. The first positive term of F_q=0 now gives

 a(a-1)<2q(q-1)l/(Nq³-2)<2l/(Nq).
 
Substitute 2l=a-1+qw and use a<=q-2:

 N a(a-1)<w+(a-1)/q<w+1.

Thus N a(a-1)<=w<=21, forcing a in {2,3}, w>=1. The second scalar congruence of the second-layer proof, which only needs q³|n, gives q|f(a,w)=3a²-(4w+2)a-1. This f is nonzero and, for the two digits, equals 7-8w or 20-12w. Hence |f|<=232, so q<=232. All these finite arithmetic profiles are tested by [the exact certificate](../sims/high_mass_small_foreign67.py). There are 2,060 profiles after N a(a-1)<=w and prime/coprimality restrictions, 23 after parity and q|f, and zero roots of the exact scalar with m=Nq³. This closes the whole high-primary-mass non-elementary class.

## 3. Evidence and remaining scope

[Lean 4.36.0-rc2](../sims/HighMassSmallForeign67.lean) checks seven supporting arithmetic declarations, all standard-only axioms (no sorry/native_decide), including the exact low-quotient endpoint margins and digit bound. The exact Python script uses only standard-library integer arithmetic and trial primality. The character-theoretic and Vandermonde steps depend on the previously cited analytic proofs; no claim of end-to-end formalization. Remaining non-elementary upper-prime annihilator cases at q>=7 are P_q=q² or P_q=q³ with N<11. Elementary exponent q, low primes and primitive cyclic directions are separate. Independent review and scoped external priority pending; no original-count increment.
