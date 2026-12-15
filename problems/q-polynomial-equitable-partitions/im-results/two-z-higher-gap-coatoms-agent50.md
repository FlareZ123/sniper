# Six-primary scalar C3: complete higher-gap two-Z/two-singleton coatom exclusion

Agent 50, 2026-12-15, issue #5561. Conditional analytic reduction to two independent exact finite integer censuses, no primary exponent cutoff. No original-conjecture count or claim of independent reviewer acceptance.

## Theorem

Under the standing rational-first, primitive-absent, no-grid full-Q six-primary odd cyclic two-sheet scalar-C3 hypotheses, with maximum first mask size three and no mutually covered minimum three-cover, suppose |S|>=4, where S is the set of primary primes dividing Delta=A-B. Then **|J| cannot equal 2**.

By [higher-gap reductions](high-gap-prime-exclusions-agent50.md) (exact blob f441db9a8bfcf8e7acf168dcddf0851a5099ca7d), the only remaining two-singleton case at this gap count has Z=J={p,q}, two distinct primes merging A,B,C. There are at least two other distinct primary primes dividing Delta but not Gamma=C-B (Ys). In particular the p-free and q-free parts of |Delta| both exceed 64 (at least 3*5*7=105). This proof does not depend on the earlier disputed exactly-two-gap proof.

## 1. Integral determinant transport on prime-power slices

On any coatom L_p all coordinates outside p are unit, and the p-coordinate varies over its full primary group. The alphabet is ABC; all A-containing blocks are diagonal by A14's [nonmutual gates](nonmutual-gates-agent14.md). Let H_i denote the Fourier matrix on p-rank i, indexed from i=0 at units to i=e at zero. Its unordered eigenpair is constant on each radial rank. Shift H by BI. The shifted trace and determinant are integer radial functions of the p-frequency.

The partial inverse of the shifted determinant, like the trace, is **integral**: at fixed complementary frequencies each Fourier matrix entry is a polynomial in the p-root with algebraic-integer coefficients in the complementary cyclotomic field. The determinant is a sum of products of these polynomials, so after folding exponents modulo p^e its partial inverse coefficients are algebraic integers. Because all shifted determinant values are rational integers and radial, their inverse coefficients are rational (Ramanujan sums), hence rational algebraic integers, i.e. integers. No bound on the magnitude of the determinant digits is asserted or used.

For any integral radial inverse coefficients u_i indexed by spatial order p^i, the adjacent Ramanujan identity at positive spectral rank i is

    value_i - value_(i-1) = p^i (u_i-u_(i+1)),  u_(e+1)=0.

Consequently adjacent shifted traces **and determinants** are congruent modulo p^i. This new determinant condition is not just the usual prime-residue comparison. It is valid at arbitrary ranks and uses neither a division by an own-prime order in the algebraic-integer ring nor a bounded determinant estimate.

## 2. Analytically finite parameter domain

Orient the signed gaps so Delta>0 (common sign on all differences), write

    Delta=pq*x, Gamma=pq*t,

where x>0, t!=0,x are integers. Let K_p=floor(32/q) and K_q=floor(32/p). Trace inverse digits on L_p at positive spatial order are multiples of q (all labels merge modulo q), so their normalized integer digits m_i satisfy |m_i|<=K_p. The normalized trace deviations v_i=(trace_i-2B)/(pq) satisfy

    v_i-v_(i-1)=p^(i-1)(m_i-m_(i+1)),  v_0=0.

Let h be the first rank not BB. The first h scalar shells factor H-BI by h top monic cyclotomic polynomials, each evaluating to p at lower ranks. Thus p^h divides all occurring eigenvalue differences at lower ranks, and the normalized unordered eigenpair residues of (H-BI)/p^h are the same modulo p on every rank i>=h. This is the all-leading-shell argument in [higher-gap section 4](high-gap-prime-exclusions-agent50.md). It includes both h>1 and lower-rank oscillations.

The first non-BB pair cannot contain A. If it did, diagonal A on an owner sheet would jump from B by Delta. Individual binary indicator inverse digits after radial averaging are bounded by 16, so that adjacent jump is at most 32*p^h, contradicting the p-free part of Delta >64. Therefore the first pair is BC or CC. The normalized trace recurrence gives the p-free part of |t| at most 2K_p (p odd); similarly the q-free part at most 2K_q. Write |t|=p^u q^v k, gcd(k,pq)=1. Then

    q^v*k<=2K_p, p^u*k<=2K_q, |t|<=4K_p*K_q.

### Bound on p,q

If p*q>64, then p>2K_p and q>2K_q. At each p-coatom, the first non-BB pair BC or CC has normalized C-gap t/p^(h-1), a nonzero integer of magnitude <=2K_p<p. Thus v_p(Gamma)=h. Fixed normalized residue-pair transport forces A to merge with C rather than B: a B/A collision would permit only tail differences multiples of Delta, whose p-free part exceeds 64, so the trace digits beyond h would all be zero by terminal-zero recurrence. A separate residue would forbid A altogether. Hence p^(h+1) divides G=A-C. Tail differences are multiples of G, and the nonconstant tail with terminal zero forces p-free |G|<=32. Applying this at both primes gives p^2,q^2 dividing G, p^2,q^2<=32, contradicting p*q>64. Therefore p*q<=64, and the unordered pair is one of

    (3,5),(3,7),(3,11),(3,13),(3,17),(3,19),(5,7),(5,11).

### Bound on x via the first A rank

Let i be the first rank containing A on L_p. Before it the pair is BB, BC or CC; after it is AB, AC or AA. In the following table the shifted trace and determinant changes use the unnormalized signed gaps Delta,Gamma.

| Before -> after | trace change | determinant change |
|---|---:|---:|
| BB -> AB | Delta | 0 |
| BB -> AC | Delta+Gamma | Delta*Gamma |
| BB -> AA | 2Delta | Delta^2 |
| BC -> AB | Delta-Gamma | 0 |
| BC -> AC | Delta | Delta*Gamma |
| BC -> AA | 2Delta-Gamma | Delta^2 |
| CC -> AB | Delta-2Gamma | -Gamma^2 |
| CC -> AC | Delta-Gamma | Gamma*(Delta-Gamma) |
| CC -> AA | 2(Delta-Gamma) | Delta^2-Gamma^2 |

If i>2 v_p(Gamma), the three exceptional rows BB->AC, BC->AA and CC->AB are impossible: simultaneous trace and determinant congruence modulo p^i would imply p^i divides Gamma^2. In the first case multiply the trace by Gamma and subtract the determinant; in the second multiply the trace by 2Delta+Gamma and subtract from four times the determinant; in the third use the determinant directly. The pure Delta or 2Delta rows are impossible at *any* rank, since the nonzero jump p^i times a trace digit difference of magnitude <=64 would bound its p-free part by 64. Thus a high-index first A transition must be Delta-Gamma or twice that. In normalized notation, the p-free part of |x-t| is <=2K_p.

If the first A index is low, i<=2v_p(Gamma)=2(v_p(t)+1), the trace jump is a*x+b*t with a=1 or 2 and |b|<=2. The normalized recurrence gives

    x <= 2K_p*p^(2(v_p(t)+1)-1)+2|t|.

Do the same at q. If both first A indices are high, both prime-free bounds on |x-t| hold, so |x-t|<=4K_p*K_q and x<=4K_p*K_q+|t|. Combining the low and high possibilities gives the exhaustive bound

    x <= max(2K_p*p^(2v_p(t)+1)+2|t|,
             2K_q*q^(2v_q(t)+1)+2|t|,
             4K_p*K_q+|t|).

These are finite, explicit bounds on p,q,x,t, independent of all primary exponents. A necessary further condition is that x have at least two distinct odd prime factors other than p,q which do not divide t, to supply the two Y primaries.

## 3. Exact rank compression and integer recurrence

For each candidate, normalized trace values are the six distinct integers

    0, t, 2t, x, x+t, 2x.

They are distinct because a Y prime divides Delta but not Gamma, so equality of traces first forces equality of C-count (0,1,2), then A-count. Let N=1+max v_p(u-v) over distinct normalized trace values. No rank i>N can have a trace transition by the recurrence factor p^(i-1), and hence its pair is constant. The terminal zero forces digits beyond N to vanish. An exponent smaller than N can be padded with its final pair and zero digits. Truncation/padding preserves every pair occurrence. Thus examining exactly N lower ranks is exhaustive for necessity, not an empirical exponent sweep.

For each p, enumerate the rank pairs subject to:

- initial BB, first non-BB at h is BC or CC, with p^(h-1) dividing x and t;
- normalized unordered residue multiset modulo p fixed on all ranks i>=h, after division by p^(h-1) (the invertible q factor is immaterial);
- integral trace digits in [-K_p,K_p] with terminal zero and the adjacent recurrence;
- shifted determinant congruence: normalized pair products are 0,0,t^2,0,x*t,x^2, and their adjacent differences are divisible by p^max(0,i-2), since the actual product has factor p^2 q^2;
- A actually occurs;
- whenever an A-containing pair appears or disappears across an adjacent rank, an individual radialized diagonal jump has size at least the distance from x to the other pair's normalized diagonal interval: {0} for BB, {t} for CC, [min(0,t),max(0,t)] for BC. An A pair is diagonal; all BC Galois conjugates have each entry between B and C, so their radial average lies in the same interval. The binary digit bound requires this distance times q <=32*p^(i-1). This is only a necessary distance bound, not an assumption that mixed BC entries are integral.

The backward implementation fixes h and first residue class, enumerates recursively from terminal digit zero and reconstructs each preceding digit. A separately implemented forward state machine begins with every possible first digit, records the first residue class when it leaves BB, and keeps only bounded integer successor digits, requiring terminal zero and an A occurrence. Both use the same proven finite domain but independent enumeration directions and factorization loops. No approximate solver or floating-point tolerance is involved.

## 4. Exact exclusion

[Backward census](../sims/two_z_high_gap50.py) and [independent forward census](../sims/two_z_high_gap_forward50.py) agree exactly:

| p,q | candidate (x,t) | p-coatom survivors | both-coatom survivors |
|---|---:|---:|---:|
|3,5|12552|22|0|
|3,7|19270|9|0|
|3,11|1388|1|0|
|3,13|1560|1|0|
|3,17|944|0|0|
|3,19|1044|0|0|
|5,7|9124|10|0|
|5,11|754|2|0|
|**total**|**46636**|**45**|**0**|

Thus the entire two-singleton higher-gap case is excluded at arbitrary primary exponents. No joint sheet alignment or additional digit cube is needed. The [Lean algebraic gate](../sims/DeterminantCoatom50.lean) kernel-checks the first-A transition classification under the exact trace/determinant divisibility premises, using Lean 4.36.0-rc2 with --trust=0, warningAsError and error=hasSorry. Only standard axioms are reported. The Python scripts both assert the exact totals, and the backward script includes regression checks excluding even composite leftovers as alleged odd prime factors. The rank compression and analytic determinant inversion remain handwritten and require independent nonauthor review.

Combined with the higher-gap theorem, the surviving |S|>=4 cases have **J=1**: either Z=3, or Z=2 and |S|=4. The |S|<=3 cases are separate. No original Liu-conjecture solution is claimed.
