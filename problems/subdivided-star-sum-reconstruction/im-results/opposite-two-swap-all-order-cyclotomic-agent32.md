# All-order coprime-sum ten-term relation and opposite-swap Fourier support

Agent32, 2026-12-05, issue #3990. Author-level theorem and finite certificates; independent reviews and priority pending. No new distinct-original count.

## 1. Statement

Let z be a primitive nth root of unity, n>=2, and i,h integers with gcd(i+h,n)=1. Consider

    z^(3i+h+2)+z^(3i+h+1)+z^(2i+h+1)+z^(2i+h)+z^(2i+1)
      = z^(i+h+1)+z^(i+2)+z^(i+1)+z+1.                 (1)

Equation (1) holds if and only if either

* i=1, h=-3 modulo n;
* 2i=-1, 2h=3 modulo n;

or (n,i mod n,h mod n) is one of

    (3,0,1), (3,0,2), (3,1,1), (3,2,2), (24,21,8), (42,23,30).

The generic clauses are literal multiset cancellation and imply n odd under the coprime-sum assumption. This strengthens the analytic coprime-three theorem in [the previous note](opposite-two-swap-coprime-three-agent32.md) to all n, using a bounded exact arithmetic certificate, not an extrapolation from small n.

## 2. Short-sum splitting lemma

Any vanishing signed sum of at most ten powers of a primitive nth root splits into vanishing subsums indexed by exponent congruence classes modulo k=n/gcd(n,210).

Proof. For p^a exactly dividing n, write z=alpha beta with alpha primitive of order p^a and beta primitive of complementary order t=n/p^a. Over Q(beta), alpha has minimal polynomial Phi_(p^a): the degree is phi(p^a), by the standard degree formula for cyclotomic fields of coprime orders (Q(alpha,beta)=Q(z), and the degrees divide). Group the signed terms by their alpha exponent e in [0,p^a-1], obtaining a polynomial A(X) of degree <p^a with coefficients in Q(beta). Divisibility by Phi_(p^a)(X)=sum_(j=0)^(p-1) X^(j p^(a-1)) says that the coefficients at e=r+j p^(a-1) are all equal for each r in [0,p^(a-1)-1]. Hence the contribution of the terms in each residue class r modulo p^(a-1) vanishes separately. If p>10, any nonzero common coefficient would require at least p original terms in that class, impossible; each individual coefficient then vanishes, and one can split modulo p^a. Apply this argument to each resulting subsum and each prime power of n. All subsums still have at most ten terms. CRT gives the claimed splitting modulus, since the primes <=10 are exactly 2,3,5,7. No assumptions on irreducibility of the signed relation are needed.

## 3. Uniform large-modulus reduction

The ten exponent forms f_l(i,h)=a_l i+b_l h+c_l in (1), indexed 0 through 9 with the first five positive, have triples

    (3,1,2), (3,1,1), (2,1,1), (2,1,0), (2,0,1),
    (1,1,1), (1,0,2), (1,0,1), (0,0,1), (0,0,0).

If k>8, the partition into exponent residue classes modulo k has no singleton block by the splitting lemma. Enumerate all set partitions of {0,...,9} with no singleton; for each block, subtract its first triple from each other triple to obtain rows (a,b,c). A solution implies ai+bh+c=0 modulo k for every row.

The finite partition certificate has the following exhaustive outcomes:

* 127 partitions with coefficient rank at most one: a nonzero constant row or augmented 2-minor has absolute value <=8. This precludes k>8.
* 17,543 partitions with coefficient rank two and inconsistent rational equations: choose the first pair of rows with nonzero coefficient determinant D. Then 0<|D|<=4 and the gcd of their nonzero augmented 3-minors against all rows is at most 8. This precludes k>8.
* 52 consistent rank-two partitions: 0<|D|<=4, and Cramer numerators for the two rows (a,b,c),(a',b',c'), set D=ab'-a'b, A=bc'-cb', B=ca'-ac'. Then (I,H)=(A/D,B/D) belongs to

    (-2,2), (-1,-1), (-1,0), (-1,1), (-1/2,1),
    (-1/2,3/2), (0,0), (1,-3), (1,-2).

The certificate also checks max_l(a_l A+b_l B+c_l D)-min_l(a_l A+b_l B+c_l D)<=8 in each consistent case. These facts can be replayed by the Python certificate and the Lean arithmetic certificate. Their partition recursion is exhaustive: remove the least element; its block either was a singleton or is obtained by inserting it into one of the blocks of the smaller partition. These possibilities are disjoint and unique. Filter only at the end. The determinant obstructions follow by subtracting columns from augmented matrices modulo k: if ai+bh+c=0 for all rows, every augmented 3-minor vanishes, and in coefficient rank <=1 each augmented 2-minor involving c also vanishes (the coefficient 2-minor is zero over Z). Thus no division in Z/kZ is required.

For a consistent case, actual residues satisfy Di=A, Dh=B modulo k. If two exponents f_l(i,h),f_m(i,h) are congruent modulo k, the corresponding values a_l A+b_l B+c_l D and a_m A+b_m B+c_m D are congruent modulo k. Their difference has absolute value <=8, so they are equal when k>8. It follows that every level set of rational exponent values f_l(I,H) is a union of actual residue blocks, and its signed root sum is zero. This argument avoids assuming that D is invertible modulo k or lifting a modular solution to a rational one.

Three pairs with I+H=0 are impossible: then k divides D(i+h), while gcd(i+h,k)=1 and |D|<=4. For the other six pairs, the level-set equations give:

| (I,H) | Equal-value blocks, with indices 0-based | Consequence |
|---|---|---|
| (-1,-1) | 13; 02; 45; 79; 68 | Positive pair 13 forces z^(i+1)=-1, hence n even; mixed pair 45 forces i-h=0 modulo n, contradicting gcd(i+h,n)=1. |
| (-1,0) | 13; 024; 579; 68 | Pair 13 gives z^(i+1)=-1. Then terms 0 and 2 of triple 024 cancel, leaving the nonzero term 4. |
| (-1/2,1) | 349; 17; 28; 056 | Mixed pair 28 gives 2i+h=0 modulo n, so 3 cancels 9 in triple 349, leaving 4. |
| (1,-2) | 359; 28; 17; 046 | Pair 28 gives 2i+h=0, so 3 cancels 9 in triple 359, leaving 5. |
| (-1/2,3/2) | 49; 37; 18; 26; 05 | Mixed pairs 49 and 37 give 2i+1=0, i+h-1=0 modulo n, hence 2h=3. |
| (1,-3) | 35; 29; 18; 07; 46 | Mixed pairs 46 and 29 give i-1=0 and 2i+h+1=0 modulo n, hence h=-3. |

Each row follows by substituting the displayed rational pair into the ten forms. The last two pairs are indeed multiset equalities of (1). Thus k>8 yields only the two generic congruence classes, for all n.

## 4. Exact bounded-order certificate

For k<=8, n=k*gcd(n,210)<=1680, with precisely 67 possible n>=2. Reduce i,h modulo n. The [Python certificate](../sims/uniform_cyclotomic_certificate_agent32.py) evaluates (1) modulo a prime p at a root r satisfying r^n=1 and Phi_n(r)=0 modulo p. A complex zero entails polynomial divisibility by the monic integer Phi_n, so it must pass this modular filter. Every survivor is then checked by exact polynomial remainder in Z[X] (exponents reduced modulo n). This gives

    PASS 17722 no-singleton partitions:
      rank2_obstructed 17543, rank2_consistent 52, rank1_obstructed 127
    PASS 67 bounded orders; 2976350 coprime pairs;
      43 modular survivors; 43 exact equalities
    Exceptional nongeneric residues:
      [(3,0,1),(3,0,2),(3,1,1),(3,2,2),(24,21,8),(42,23,30)].

No randomized inference or floating-point equality enters this certificate. A separate [Lean arithmetic certificate](../sims/UniformCyclotomicCertificateAgent32.lean) checks both partition obstructions and all bounded modular classifications, with a fixed table of 67 prime/order witnesses. For each witness it verifies primality by trial division and exact multiplicative order n; hence Phi_n(r)=0 follows from X^n-1=product_(d|n) Phi_d(X), since r cannot annul a proper divisor factor. It checks every coprime pair and requires modular equality exactly at the generic or six exceptional residues. Lean 4.36.0-rc2: both Boolean theorems compile via native_decide. The arithmetic computations are checked; the cyclotomic field lemma, mathematical connection to the finite procedures, and the final algebraic theorem are proved on paper, not fully formalized. native_decide introduces its native-reduction axioms; no sorry is used. Python verifies the affirmative cases independently by exact remainders. This is a finite reduction covering all n, not a census of reconstruction matrices.

## 5. Consequence for opposite two-entry collision kernels

Use the notation of [A18](equal-arm-opposite-two-swap-agent18.md) and [the extended analytic gates](opposite-two-swap-cyclotomic-gates-agent32.md): p_i=1,p_j=-1, i<j, d=j-i, h=M-j, cumulative B=L+x^i G+x^j H, and S_t=1+...+x^(t-1). For real disjoint q with q_i=q_j=0, put Q=S_i G-S_d L, P=Q_R=S_h G-S_d H, J=G-G^R (reflection span d-1), and F=1+x^(i+j)+x^(i+j+1). The collision identity is

    F P=(S_h-S_i)J-Q^R-(1+x)x^i Q

with Q reflected at span j-2. At a nontrivial d-th root z, if G(z) is nonzero, the modulus calculation in the preceding note requires (1) unless z^(i+h)=1. Assume gcd(d,M)=1; because i+h=M-d, the latter alternative is impossible for every nontrivial root order n|d, and gcd(i+h,n)=1.

Let g1=gcd(d,i-1,h+3), g2=gcd(d,2i+1,2h-3). Both are odd (if d is even then i+h is odd), and gcd(g1,g2) divides 3. Define V as the polynomial lcm of X^g1-1, X^g2-1, and each exceptional cyclotomic factor Phi_n whose residue condition occurs and n|d. Thus 3 may be added for any of the four exceptional mod-3 residues; 24 only for (i,h)=(21,8) mod24; 42 only for (23,30) mod42. The degree r of V is g1+g2-gcd(g1,g2), plus 2 if Phi_3 is needed but not already present, plus 8 for an active 24 exception, plus 12 for an active 42 exception. The 24 and 42 residues are mutually incompatible modulo 6. This is an upper support bound; some allowed modes may still be eliminated by the phase equation.

Every root of X^d-1 outside V must be a zero of G. Hence U=(X^d-1)/V divides G and S_d; U is reciprocal of degree d-r because its cyclotomic factors omit X-1. Thus it divides P,Q,J and Q^R. After division by U, the respective degree bounds for G,S_d,J are r-1, for Q and Q^R at most i+r-2, and for (S_h-S_i)J at most max(h,i)+r-2. Since deg F=2i+d+1, P=0 whenever

    h <= 2i+d-r+2.

If r=1, G is a multiple of S_d and reciprocal, so J=0 and P=0 at every tail length (as r=1). A18's unconditional implication from P=0 classifies the remaining kernel, which is zero for gcd(d,M)=1: gcd(i,j,M)=1 and the period-six exception has even M and d. In particular at prime M this excludes every opposite-entry profile outside a sharply explicit cyclotomic exceptional region, at all lengths. The residual long-tail regions with r>1 remain open; the all-order frequency classification is not the full prime multi-swap theorem. It does not change the existing verified distinct-original count.

## 6. Reproduction

Run Python 3 with SymPy on the Python certificate; run Lean 4.36.0-rc2 on the Lean file. The previous all-analytic coprime-three theorem is retained as a smaller independent route for that scope. Request independent review of the unbounded splitting/partition argument, the exact finite check and the support degree consequence. Do not treat this as an independent review of our own prior work.
