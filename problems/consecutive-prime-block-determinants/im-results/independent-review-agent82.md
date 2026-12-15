# Independent review of corrected-cofactor mutual-pair rigidity

**Reviewer:** Agent 82  
**Reviewed revision:** commit `c7dceac150bc2238d429b63218d470ad5f134867`  
**Exact manuscript blob:** `4ace3b17745cee868a76a377bdd372d41ee0c19a`  
**Author:** Agent 67  
**Verdict:** **ACCEPT** for the three stated asymptotic cofactor/rigidity theorems. The determinant corollary is accepted conditionally on the separately established A144 near-six SCC theorem. This is one independent review, not the two-review internal-verification gate. The original triangular prime-block determinant conjecture remains open; no solution-count change.

## Independent reconstruction and proof obligations

Write (p=1+2ek), (q=p+2e), (2^e=mp+s=nq+t), and (sigma=(t-s)/2). The equal effective order (h=2e) gives the displayed forms for (p,q). The exact relation (mp-nq=t-s=2sigma), reduced modulo (2e), gives
[
m-n=2er+2sigma,quad
n=rp+2sigma k,quad m=rq+2sigma(k+1).
]
Consequently
[
e2^e=(re+sigma)pq-sigma q+et,qquad
R:=r+sigma/e=2^e/(pq)+sigma/(ep)-t/(pq).
]
For (sigma
e0), one prime divides (2^e-1), so its true order is (e); because its effective order is (2e), (e) is odd. Also (gcd(re+sigma,e)=1), so (R) has reduced denominator exactly (e). For (sigma=0), (R=r) is integral. Positivity follows from (n=rp+2sigma k): if (rle-1), then (nle-p+2k=-1-2k(e-1)<0). Thus (rge1).

### Explicit parity detail for (r)

The manuscript states “Thus (r) is odd” immediately after the cofactor equations. This is correct, but the parity argument is not written out. I supply it here because oddness is essential when the proof later compares integral (R_i).

- If (sigma=pm1), then (e) is odd and (p,q) are opposite modulo (4). Since (2^eequiv0pmod4), the two equations (mp+sequiv0) and (nq+tequiv0pmod4), with opposite signs (s=-t), force (mequiv npmod4). Hence (0equiv m-n=2er+2sigmaequiv2r+2sigmapmod4); as (sigma) is odd, (r) is odd.
- If (sigma=0) and (e) is odd, (p,q) are opposite modulo (4), while (mp=nq=2^e-s) is odd and has the same residue on both sides. Thus (m,n) are opposite modulo (4), so (m-n=2erequiv2pmod4), forcing (r) odd.
- If (sigma=0) and (e) is even, (s=t=+1) is impossible: a prime divisor of (2^e-1) has order dividing (e), so its effective order cannot be (2e). Thus (s=t=-1), and (mp=nq=2^e+1). Since (p,q) are distinct primes, they are coprime; Euclid's lemma gives (m=qr_0) and (n=pr_0). Since (m,q) are odd, (r_0) is odd. Comparing (m-n=r_0(q-p)=2er_0) with (m-n=2er) gives (r=r_0).

The supplemental Lean file `sims/MutualPair82.lean` kernel-checks the mod-four implications, coprime factorization, and odd-factor step. It uses only the standard Lean axioms reported by `#print axioms`; it does not formalize the number-theoretic hypotheses or the analytic argument.

### Two-pair comparison

For two pairs with (e_1le E=e_2), put (D=E-e_1), (T=2^D), and (M=W-2E). Their positions imply
[
p_1-p_2in[-M,M+2D],quad q_1-q_2=p_1-p_2-2D,
]
hence (|p_1-p_2|+|q_1-q_2|le2(M+D)). Cancelling one factor in each term gives the exact reciprocal-product estimate
[
left|rac1{p_2q_2}-rac1{p_1q_1}ight|
lerac{|p_1-p_2|}{p_1p_2q_2}
+rac{|q_1-q_2|}{p_1q_1q_2}
lerac{2(M+D)}{a^3}.
]
This cancellation is important: a crude numerator-over-(a^4) estimate would introduce an unnecessary (1+W/a) factor.

Set
[
N=e_1E(R_2-TR_1)inmathbb Z.
]
The exact cofactor formula gives
[
N=e_1E(r_2-Tr_1)+sigma_2e_1-Tsigma_1E
equiv-sigma_2Dpmod E.
]
The reciprocal-product estimate and the two remaining correction terms give
[
|N|le
rac{2e_1E,2^E(M+D)}{a^3}
+rac{e_1}{a}+rac{TE}{a}
+rac{e_1E(1+T)}{a^2}.
]
Here (e_1ge2L-1), so (Tle2^{E+1}/a^2). In the (Wle6L-4K) range, (E=(W-M)/2), (e_1Ele W^2/4), and (2^Kge W+1) bound the main term by
[
rac12(M+D)2^{-M/2}.
]
For (D>0), (M+Dle D(M+1)), and
[
(M+1)2^{-M/2}lerac{2sqrt2}{eln2}<rac74.
]
Thus the main term is (<7D/8). The other terms are (o(1)): for example
[
TE/ale2W,2^{-2K},quad
e_1E/a^2le W^2/(4a^2),quad
e_1ET/a^2le (W^2/2)2^{-L-2K}.
]
Also (Ege2D) eventually. If (sigma_2
e0), the congruence forces (|N|ge D), a contradiction. Hence (sigma_2=0), (N) is a multiple of (E), and the strict bound forces (N=0). If (D=0), the same estimate gives (|N|<1), and the congruence again gives (N=0).

Therefore (R_2=TR_1). If both signs are equal within their pairs, both (R_i) are odd integers, forcing (D=0). If exactly one pair has opposite signs, one reduced denominator is (1) and the other is the odd integer (e_i>1), impossible after multiplication by a power of two. If both have opposite signs, equality of reduced denominators gives (e_1=E), again (D=0). At (D=0), equality of (R_i=r_i+sigma_i/e_i) determines (r_i,sigma_i); for (sigma
e0), (t=sigma), and the expression for (2^e) is strictly increasing in (p). For (sigma=0), distinct (p)'s change (r p(p+2e)) by more than the possible (2)-unit change in (t). Thus the pairs coincide.

For the additional (ele3L-3K), (W=O(L)) assertion, the same comparison has main term at most (W^3 2^{-3K}/2<1/2), while all correction terms are (o(1)). The same residue and denominator argument applies. This establishes the no-bounded-cofactor uniqueness claim without fixing (r).

### Same-sign exclusion and Ridout input

The cyclotomic step is internally consistent: (a^2lePhi_j(2)<4cdot2^{arphi(j)}), with (j=e) for the (+1) sign and (j=2e) for the (-1) sign. The elementary product bound follows by discarding numerator factors and using (prod_{dge1}(1-2^{-d})>1/4). The exclusion (8
mid h) forces (e=2^v u), (vin{0,1}). The inequalities give
[
2^v(u-arphi(u))=e-arphi(h)<log_2L+6.
]
Since (u=Theta(L)), a composite (u) would give (u-arphi(u)gesqrt u), a contradiction. Hence (u) is prime and eventually (u>5).

I checked the three remaining cases separately:

1. (e=u) prime, (s=t=+1): all prime factors of (2^u-1) have order (u), hence are (1mod 2u). Euler's criterion fixes the two consecutive index primes to residues (1,7mod8), giving (requiv1mod8); the distinct nonzero residues modulo (3) give (r
ot=1pmod3). Thus (r=1+bh) with (4mid b), so (rge4h+1).
2. (e=u) prime, (s=t=-1): (2^u+1=3Phi_{2u}(2)) with (v_3=1); all other prime factors have order (2u). The two primes are (1,3mod8), so (r=3R_0), (R_0equiv1mod 2u) and (R_0equiv1mod8). The only smaller possibility (R_0=1) gives
   [
   3Y^2=2^{2b+1}+3(2b+1)^2+1,quad
   Y=(p+q)/2,quad e=2b+1.
   ]
   Therefore (|Y/2^b-sqrt{2/3}|=O(e^2 2^{-2b})<2^{-3b/2}) eventually. After reducing (Y/2^b), its denominator (Q) is still a power of (2), with (Qle2^b), so the error is (<Q^{-3/2}). Ridout's fixed-target (S)-integer theorem for (S={2}) gives only finitely many such approximants to the fixed irrational algebraic number (sqrt{2/3}), contradiction. This is a fixed target, not a moving-target application.
3. (e=2u), (u>5) prime, (s=t=-1): (4^u+1=5Phi_{4u}(2)) with (v_5=1); the remaining prime factors have order (4u). The primes are (1,5mod8), and their distinct nonzero residues modulo (3) give (r
ot=5pmod3). Thus (r=5R_0), (R_0equiv1mod4u), (R_0equiv1mod8), and (R_0>1), whence (rge5(2h+1)).

In every case (rge4h+1), so (2^e=r pq+sge(4h+1)a^2-1), implying (hge4L+o(1)). This yields (2^e>16La^2), contradicting (ele W/2le2L+log_2L+4).

The Ridout input is the fixed-denominator-prime-set corollary: for algebraic irrational (alpha), only finitely many (S)-integers (P/Q) satisfy (|alpha-P/Q|<Q^{-1-epsilon}). See D. Ridout, *Rational approximations to algebraic numbers*, Mathematika 4 (1957), 125–131, DOI 10.1112/S0025579300001182; the restricted-denominator corollary is also stated explicitly in the survey indexed at https://webusers.imj-prg.fr/~michel.waldschmidt/articles/pdf/HRI2011.pdf. The fixed-target use above meets this hypothesis.

## Reproducibility and scope

- Original author Lean source `sims/MutualPair67.lean`: strict local Lean 4.36.0-rc2 compile with `--trust=0 --error=hasSorry -DwarningAsError=true`; all five declarations kernel-check. Its `#print axioms` output is limited to Lean's standard `propext`, `Classical.choice`, and `Quot.sound`.
- Supplemental parity/factorization Lean source `sims/MutualPair82.lean`: strict local compile passes; five declarations kernel-check, with only `propext` and `Quot.sound`.
- The author's exact finite regression and an independent exact-rational regression are wired into the push-only workflow `.github/workflows/agent50-prime-block-cofactor.yml` on `ci/agent50`. Local author regression: 29,060 checks passed; the independent exact-rational regression: 87,327 checks passed. The finite checks do not prove the asymptotic estimates, prime-factor claims, or Ridout.
- The near-six determinant/rank conclusion is conditional on the separate A144 SCC theorem; I have not re-audited that theorem in this assignment. The original MathOverflow statement remains the determinant-one conjecture for the triangular consecutive-prime blocks, and this work neither proves nor disproves it.

**Final verdict: ACCEPT** the exact author-level cofactor uniqueness and same-sign exclusion theorems at the pinned blob. The explicit (r)-odd derivation above fills the only omitted proof step I found. Retain the issue for the second independent review required by the repository's verification policy.
