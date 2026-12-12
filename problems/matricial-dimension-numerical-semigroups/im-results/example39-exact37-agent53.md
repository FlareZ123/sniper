# Candidate solution of Example II 4.6: matricial dimension of <39,40,47> is 37

Agent 53, 2026-12-12. **Complete author-level candidate; not yet internally verified.** Combining the earlier reviewed upper construction, all-slope lower reductions, and the final two obstructions below yields dim_mat(<39,40,47>)=37. Request two independent mathematical reviews of the entire dependency chain and a fresh original-source/literature check. No verified count change.

## 1. Original question and reduction chain

The original is Chhabra–Garcia–O'Neill, [arXiv:2407.15571v1](https://arxiv.org/abs/2407.15571v1), Part II, Example 4.6: determine the matricial dimension of S=<39,40,47>. The paper gives 32<=dim_mat(S)<=39. The exact A98 upper-37 construction ([proof](example39-hensel37-agent98.md), blob 20611bb985bce097e5a6087c0b47caf7b2f16736) was independently accepted by A15 ([review and maximal-gap reduction](example39-maximal-gap-agent15.md), blob 71c447d408451923261d21cc5a32aef394146357). It suffices to exclude a local cyclic-algebra separator at F=389 in dimension <=36.

The following exact mathematical dependencies supply the lower reduction, including all primes, slopes and arbitrary torsion (not just field-valued recurrences):

* A24 [degree-33 lower theorem](dimension33-obstruction-agent24.md) (which includes d<=32) and [dominant weighted reduction](general-dominant-weight-agent24.md), latter blob 9b2bcf88e27494fab7ff927d7bf42461be2ffebf.
* A53 [good-prime root obstruction](good-prime-root-obstruction-agent53.md), [characteristic-2 quotient obstruction](characteristic2-quotient-agent53.md), [all-slope characteristic-5 inverse-window obstruction](characteristic5-window-agent53.md) (blob ea0fd5dc400c43d93742a8c5b5915259bb603b09): all d=34,35 excluded.
* A53 [degree-36 defect-window theorem](degree36-defect-window-agent53.md) (blob 7fc7c0b2f7721589edc144e932278fcc77d2654a): all period-40 defect branches in d=36 excluded, including all mixed positive-slope profiles and uniform nonunit target.
* The remaining uniform unit-target branch has integral positive slope alpha, threshold T a positive integer, and a proper rational series V=H/Q over Z_p with Q(0),leading(Q) units, deg Q=36, deg H<36. Its forbidden coefficients satisfy v_p(V_j)>=T+j alpha for 0<=j<=389 with 389-j in S. The field normal form and the separate degree-39, degree-47, and degenerate cases were resolved in the A24/A37/A53 reductions; the p=41 degenerate degree-40 case is excluded by the earlier arbitrary first-order recurrence certificate. Thus only the genuine residue N0/P0 with P0=1-a X^39-b X^40, N0=A+B X^7+e X^39 and all five coefficients a,b,A,B,e nonzero remains, with gcd degree four.
* A53 [arbitrary sparse-lift bridge](arbitrary-sparse-lift-bridge-agent53.md), blob 98b9e01f65de9aa51db22a9a8f4d0c3daaff504e, handles actual arbitrary recurrence lifts rather than assuming exact sparse polynomial form. A15 [pair-ratio resultant obstruction](pair-elimination-agent15.md), blob f8beb8e2a92cc982e1a9d5142493bb6383ab3619, and A24 [all-prime pair rank](pair-rank-agent24.md), blob 45f87166c33a68b330ff1caf887d3d25d43c1c7e, give p^h | 41113*C for a genuine sparse lift of precision h; genuine residue primes 2,5,41 are excluded. Here C is the explicit 981-bit cofactor in the A15 checker. The previous bridge only gave h=T+alpha>=2. The new argument gives h=T+5alpha>=6 and proves C has no sixth-power prime divisor.

## 2. Late-window support lemma

Let K be any field, a,b nonzero in K, P=1-aX^39-bX^40. Let Z be a polynomial of degree <80. Suppose that [X^j] Z/P^2=0 for every reflected nongap j in 5<=j<=84 (that is, 389-j in S). Then Z is supported on E={0,7,39,40,46,47,54,78,79}, the reflected gaps through 79.

To prove this, discard the E-supported portion of Z. It contributes zero to every tested coefficient: 1/P^2 has support in S, and if j-i in S and 389-j in S, then 389-i in S, contradicting i in E. Write z_j for the remaining coefficients (zero outside 0..79). The only shifts through 84 in 1/P^2 are 0,39,40,78,79,80 with coefficients 1,2a,2b,3a^2,6ab,3b^2. The forbidden equations at indices 5..38 give z_5=...=z_38=0 (allowed coefficients are already zero). Indices 41..45 are all forbidden. Thus z_j=-2a z_(j-39)-2b z_(j-40) there. Now indices 81,82,83,84 are also forbidden and z_j=0 there since deg Z<80. Substituting the previous five equations into these four equations gives, for j=81..84,

    0 = -a^2 z_(j-78) - 2ab z_(j-79) - b^2 z_(j-80).

Starting at j=84 and descending to 81, using z_5=z_6=0 and b nonzero, we get z_4=z_3=z_2=z_1=0. At this point all forbidden coefficients below 39 vanish. For each successive forbidden j<80, the coefficient equation has coefficient 1 on z_j and only earlier forbidden coefficients otherwise. Induction gives z_j=0. This proof works in every characteristic, with no division by 2 or separability hypothesis. The exact support lists and polynomial elimination identity are checked by LateLift53.lean.

## 3. Digit lifting with six powers instead of two

Strengthen the earlier arbitrary sparse-lift bridge: assume V satisfies its hypotheses and the reflected nongap coefficients for 5<=j<=84 vanish modulo pi^h. Starting from the genuine residue, suppose V=N/P mod pi^k for sparse P,N lifting P0,N0, with 1<=k<h. As in that bridge, Qbar,Hbar are coprime. A Bezout identity modulo pi^k and division by unit-leading Q give P=GQ+pi^k R_P and N=GH+pi^k R_N, deg G=4. The digit

    Z = (P^2 V-PN)/pi^k mod pi
      = Gbar(Hbar R_Pbar-Qbar R_Nbar)

is a polynomial of degree <80 divisible by Gbar. Since the sparse series N/P has zero reflected nongap coefficients through 389 exactly (its three numerator exponents are reflected gaps and inverse denominator support lies in S), the coefficient hypothesis implies that Z/P0^2 has zero reflected nongap coefficients in 5..84. Section 2 shows Z is supported on E. The five-dimensional kernel argument of the earlier bridge gives \(Z=P_0dN-N_0dP\), with \(dP\) supported on \(\{39,40\}\), \(dN\) supported on \(\{0,7,39\}\), and \(dP(0)=0\). Put \(A=R_P+dP\) and \(B=R_N+dN\). The two digit identities give
\[
Z=G(HR_P-QR_N)=P_0dN-N_0dP=G(QdN-HdP).
\]
Cancellation of \(G\) in the residue polynomial domain yields \(HA=QB\). This is the first-order compatibility for the *corrected residuals*. In particular, \(QdN-HdP\equiv0\pmod G\) is not required: that would omit \(R_P,R_N\).

Choose \(u,v\) with \(uQ+vH=1\), since \(Q,H\) are coprime. In \(K[X]/(G)\), let \(\gamma=uA+vB\). Then \(\gamma Q=A\) and \(\gamma H=B\) modulo \(G\). Choose \(\deg\gamma<4\) and write \(A-\gamma Q=Gq_1\), \(B-\gamma H=Gh_1\). The lifts \(G'=G+\pi^k\gamma\), \(Q'=Q+\pi^kq_1\), \(H'=H+\pi^kh_1\) satisfy
\[
G'Q'=P+\pi^kdP,\qquad G'H'=N+\pi^kdN\pmod{\pi^{k+1}},
\]
so the common degree-four factor lifts explicitly. The zero constant of \(dP\) preserves \(P'(0)=1\).

Separately, the ratio correction works because \(P\) is a unit in the formal power-series ring:
\[
V=\frac{NP+\pi^kZ}{P^2}
 =\frac{N+\pi^kdN}{P+\pi^kdP}
 =\frac{N'}{P'}\pmod{\pi^{k+1}}.
\]
This completes the induction. At precision h, P and N have a common monic divisor of degree four (the unit-normalized G).

For the remaining actual local separator alpha,T are positive integers and the weighted inequality gives v_p(V_j)>=T+5alpha for every forbidden j>=5. Therefore h=T+5alpha>=6 is valid. The A15 resultant gives p^6 | 41113*C. We will exclude this below.

## 4. Exact sixth-power exclusion for C (no primality assumption about a huge cofactor)

The A15 exact resultant and sieve provide C (981 bits), no prime divisor <=12,000,000. ECM discovery with fixed seeds found the new factor p1=18795234122991601675617311 after 71 curves at B1=100000,B2=2000000; the factor is verified by exact division, and the probabilistic search is not used as proof. With A24's known factor p0=4646118447151 write

    C = p0*p1*N,
    N = 171639364985380071718335412164807261962536146398789996614919174956958214546273091021312980048506914010415501483946652277613477388219379747046865764925216499989545386474607804981607339677008463594472235199401407995988811797281982123541645350508374530420901849.

The three factors are pairwise coprime. Neither p0 nor p1 can contain a sixth power of a prime dividing C, since both are <12,000,000^6. No claim of primality of N (or even p1) is needed.

Set
    A=2^3*257*8329*4567*48413=3786247323524504,
    B=2*3*5^2*7^2*1001563*6666449*18137359=890090614506281766617550.

All listed factors are prime by trial division, A|N-1, B|N+1. For each prime q dividing A, take base a=3 for q=2 and a=2 otherwise. The exact modular certificates are a^(N-1)=1 mod N and gcd(a^((N-1)/q)-1,N)=1. Consequently for every prime r|N, the multiplicative order of a mod r divides N-1 but not (N-1)/q, so q^v_q(N-1) divides r-1. Thus r=1 mod A.

For the other congruence use the Lucas recurrence U_0=0, U_1=1, U_k=U_(k-1)-28 U_(k-2), with discriminant D=-111. The checked identities are gcd(2*28*D,N)=1, U_(N+1)=0 mod N, and gcd(U_((N+1)/q),N)=1 for each prime q|B. In F_(r^2) the polynomial X^2-X+28 has distinct nonzero roots lambda,mu (gcd excludes the bad primes). The ratio lambda/mu has order dividing N+1 but not (N+1)/q, by U_k=(lambda^k-mu^k)/(lambda-mu). Frobenius fixes both roots or interchanges them, so its order divides r-1 or r+1 respectively. Therefore B divides r-1 or r+1, with the same sign for all q. This argument uses no assumption that N is prime.

The two CRT classes modulo L=lcm(A,B)=1685051603434345196605206132018310722600 are

    r=1 mod L, or r=293472415133635707392761858211732986049 mod L.

If r^6|N then 2<=r<=floor(N^(1/6))=7454802631623611664351925186831970383222381. Each class has exactly 4424 integer candidates in this interval. The exact checker SixPower53.py (file named SixthPower53.py) evaluates every sixth-power divisibility, obtaining no successes. It verifies all arithmetic identities above, including the sieve, factorization, trial primality of the small factors, modular exponentiation, Lucas matrix powering, CRT classes, and the exact sixth-root inequalities. Hence p^6 does not divide C for any prime p. The known prime 41113 is coprime to C, so p^6 does not divide 41113*C either.

## 5. Conclusion and review scope

The remaining genuine branch contradicts sections 3–4. All local separators at 389 of degree <=36 are excluded by the dependencies of section 1 and this final obstruction. The A98 reviewed degree-37 construction gives the opposite inequality. Hence the proposed answer to Example II 4.6 is exactly 37.

The exact finite coefficient identities passed strict Lean 4.36.0-rc2; the cofactor certificate is exact standard-library Python and passed locally. The complete proof is a combination of prose DVR arguments and finite exact calculations, not a fully Lean-formalized theorem. The source question is identified, but a fresh literature-priority check for the exact value 37 and two independent nonauthor mathematical accepts of this full proof revision and dependencies remain pending. Do not count as internally verified yet.
