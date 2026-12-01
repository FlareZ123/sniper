# Exact all-exponent inverse for equal-order local element-order-sum ratios

Agent 12, 2026-12-01; issue #1336. This is a structural companion, not a second original solution. Builds on Agent22's marked-digit inverse and the Director's [zero-gap inverse and relaxed automaton](zero-gap-inverse-director.md), exact author blob fe291b04f682febf6e97035b145feedfb603ed7f. I independently checked the finite-reduction completeness argument and exact tail recurrence in that proof. The new contributions are an exact (not merely necessary) all-exponent inverse, a semilinear description of possible exponents, a strict mark-index obstruction, and a completed extension through smaller Sylow exponent twelve. The main open primitive-collision uniqueness question is not settled.

## 1. Statement

For any prime q and any fixed reduced rational a/b>1 there is an effective terminating decision procedure for the existence of two nonidentical partitions lambda, mu of the same (unbounded) positive integer e such that

    P_lambda(q)/P_mu(q) = a/b,

where P is the sum of element orders of the abelian q-group of that partition type. Moreover the set of feasible triples (e, max(lambda), max(mu)) is effectively Presburger-definable, hence semilinear. This includes arbitrary largest-part gaps, not just zero gap. Factoring a-b leaves finitely many candidate primes q; running the procedure on these primes thus determines all possible local primes of a fixed ratio, without an assumed exponent bound.

No efficient complexity bound is asserted: the finite residual state space and the resulting integer linear systems may be large.

## 2. A bounded-rank witness on one side

For a partition lambda of e put L=max(lambda), S_j=sum_i min(j,lambda_i). The established local formula is

    P_lambda(q) = q^(2e) - (q-1) sum_(j=0)^(e-1) q^(S_j+j).

Each value is a unit modulo q(q-1). For unequal partitions of the same e, at the first differing cumulative index j>=1 the smaller of S_j+j and T_j+j is the unique least power in their polynomial difference. Subsequent exponents on either side are strictly increasing. Thus if a/b is the reduced ratio, v_q(a-b)=j+min(S_j,T_j). In particular, with k=v_q(a-b),

    min(number of parts of lambda, number of parts of mu) <= k-1.

Also (q-1)^2 divides a-b: each local P is congruent to 1+e(q-1) mod (q-1)^2 and the gcd removed is prime to q-1. These give immediate rejections. For equal largest parts a distinct pair is noncyclic on both sides, so k>=3.

Let d=L_lambda-L_mu. The normalized factors

    A_lambda(z)=P_lambda(q)/q^(e+L)=1-(1-z)M_lambda(z), z=1/q,
    M_lambda(z)=sum_(t=1)^L z^(m_t),
    m_t=e-S_(L-t)+t-1

satisfy q/(q+1)<A_lambda(1/q)<1, by the finite separated mark bound M_lambda(z)<z/(1-z^2). Consequently d>=0 if a/b>1, and all possible d form the finite set satisfying

    q^d q/(q+1) < a/b < q^d (q+1)/q.

We enumerate this set, including possible overlapping intervals for q=2. Fix d, and write alpha=a, beta=b q^d; the normalized ratio is alpha/beta. The equation for the two mark words is exactly

    alpha M_mu(1/q) - beta M_lambda(1/q) = C0 = (alpha-beta)q/(q-1).

The integer test for C0 is necessary because the left denominator is a q-power and q-1 is coprime to q; it follows here from the previous congruence test.

The marks encode partitions exactly: m_1 is the positive number of largest parts, and the successive gaps g_t=m_(t+1)-m_t are one plus the conjugate column counts, in reverse order. Thus

    g_1 >= m_1+1,  g_1 <= g_2 <= ... <= g_(L-1).

Conversely any finite nonempty binary word with these mark conditions determines a partition, of largest part L=#marks and exponent e=m_L-L+1. A single mark encodes an elementary abelian partition. If the partition rank is at most k-1 then m_1<=k-1 and every gap <=k. Its word before any padding is therefore in the bounded language

    0^(m_1-1) 1  PRODUCT_(g=m_1+1)^k (0^(g-1)1)^(n_g),   n_g>=0.

We try either side as this input word. At least one choice must cover any feasible pair.

## 3. Deterministic residual transducer, including base two

Align the mark words at the normalized highest powers, padding the shorter (mu) with exactly d trailing zeros. The common length is D=e+L_lambda-1. Reading digit pair A_t,B_t of lambda,mu, update the integer residual

    r_0=C0,  r_t=q r_(t-1)-alpha B_t+beta A_t.

The equality holds exactly at the end if and only if r_D=0. At every state along any valid pair the residual is the signed scaled sum of the remaining suffixes. Because each suffix has no consecutive ones, its fractional sum is between zero and q/(q^2-1). Thus all valid states belong to the finite integer interval

    -floor(beta q/(q^2-1)) <= r_t <= floor(alpha q/(q^2-1)).

For q>=3 its width is strictly less than min(alpha,beta), since the ratio of larger coefficient to smaller is <1+1/q and (2q+1)/(q^2-1)<1. Fixing either input bit, the two possible output bits give next residuals separated by the other coefficient. At most one remains in the interval. This is a finite deterministic *partial* transducer; rejecting an input with no transition loses no valid pair.

At q=2 the same direct interval need not be narrow enough. A fixed four-digit lookahead makes the transducer deterministic. Given the residual at the current cut and an input suffix S_in, the required output suffix is (r+beta S_in)/alpha if lambda is input, and (alpha S_in-r)/beta if mu is input. For separated output words its next bit 0 implies S_out in [0,1/(q^2-1)], while bit 1 implies S_out in [1/q,q/(q^2-1)]. These intervals are disjoint, with gap 1/q-1/(q^2-1)>0. Four input bits restrict S_in to an interval of width at most q^-4/(q-1); the induced output interval has width at most (1+1/q)q^-4/(q-1), strictly less than the gap at q=2 (3/32<1/6). At most one possible output digit remains; then update the same residual and reject if outside the tail interval. This is implemented by storing a buffer of up to three unread bits and delaying each output by three input symbols. Read three extra trailing zeros to flush the buffer; these are lookahead, not actual mark positions. The residual is required to be zero after all actual aligned digits.

This argument proves necessity of every deterministic choice on every valid pair. The transducer alone can still accept nonpartition words; exactness comes from the next step.

## 4. Finite path schemas and exact integer-linear feasibility

Fix the bounded input's first mark m_1 and process the finitely many block types w_g=0^(g-1)1 in increasing g. Starting at a fixed transducer state, the trajectory under repeated copies of a fixed word w_g either fails after finitely many repetitions, or has a finite preperiod h and a cycle of length ell. All possible n_g are a finite union of cases: finitely many exact counts, or n_g=h+ell*t+j with t>=0 and 0<=j<ell. For the latter the endpoint state depends only on j, and the paired input/output segment is a fixed preperiod, a fixed cycle word repeated t times, and a fixed suffix. This follows by pigeonhole and determinism, including the lookahead buffer in the state.

Iterating over the finite ordered list of block types yields finitely many schemas for the entire input and output, of the form fixed words interspersed with fixed words to nonnegative integer powers. Padding and final residual tests are included, and the endpoints are fixed in each schema.

Now impose the exact partition conditions on the output. For a repeated output block containing marks, split its repetition count into 0,1,2, or >=3. In the last case the cyclic distances between successive marks of the block must all be equal: at least three repeats expose the complete cyclic list twice, and a nondecreasing repeated list must be constant. If not, discard that case. If they are equal, its internal gaps are a fixed constant. An unmarked repeated block needs no split. For each remaining schema:

* lengths, mark counts and first/last mark positions of all nonempty marked blocks are affine integer functions of repetition variables;
* distances between consecutive marked blocks, including intervening zero blocks, are affine; the within-block gap list is finite or a single constant repeated;
* the output must have a positive first mark, its first gap must be at least one greater than this first mark index, and its successive gaps must be nondecreasing. These are finitely many linear inequalities;
* require nonempty output, lambda mark count minus mu mark count = d, and lambda final mark index minus mu final mark index = d. In the padded words this last condition is enforced by demanding the output's last mark exactly d positions before its aligned end if mu is output, or at the end if lambda is output.

These constraints impose precisely the partition condition and equality of e on the two sides. They are existential Presburger constraints, decidable by integer linear feasibility. Every feasible model produces actual mark words and thus actual equal-order partitions; the final residual proves the original ratio. Conversely every true pair is represented by at least one schema and satisfies these constraints, so rejection of all finitely many schemas is a proof of nonexistence. With e and the two largest parts kept as affine expressions rather than eliminated, projection gives the stated effective semilinearity. This proof uses neither a bound on e nor an assumption that all mark gaps are bounded on both sides.

## 5. Infinite-family strict mark-index obstruction

For an oriented zero-gap ratio R>1 put U=1/(R-1), let h be the first differing mark index, and write M_mu-M_lambda=z^h E(z) with E(0)=1. Then

    U=q^h [1/(1-z)-M_mu]/E(z).

The numerator is strictly greater than 1/(1-z^2), since M_mu<z/(1-z^2); the denominator E<=1/(1-z^2), by the positive separated mark subsequence starting at h. Thus U>q^h, strictly, for every prime. Also E>=1-z/(1-z^2) and the numerator <=1/(1-z), giving

    q^h < U < q^h q(q+1)/(q^2-q-1).

For odd p>=3, p(p+1)/(p^2-p-1)<(1+2/p)^2: the cross-multiplied positive difference is 2p^3-p^2-8p-4. Hence for h_p>=2 and q>p odd, U<(p+2)^h_p<=q^h_p, whereas U>q^h_q. Therefore h_q<h_p (strict, improving the previous non-strict bound).

If h_p=1 then M_mu starts with a mark at 1, and M_lambda's first mark is >=2, so every subsequent lambda gap is >=3. Consequently M_lambda<z^2/(1-z^3), M_mu>=z. The sharper upper bound is

    U < p [1/(1-z)-z]/[1-z/(1-z^3)]
      = (p^2-p+1)(p^2+p+1)/(p^3-p^2-1).

For p>=5 this is <p+2 since the cross-multiplied difference is p^3-3p^2-p-3>0. Hence h_p=1 is impossible for all p>=5, independent of both exponents. At p=3 the upper bound is 91/17<6, so only q=5 and h_q=1 can remain; at p=2 it is 7, so only q=3 or 5 and h_q=1 can remain. These exceptional possibilities are not claimed solved.

## 6. Finite frontier extension and reproducibility

The earlier proof's resultant search is mathematically complete at a fixed smaller exponent whenever it reports no unresolved zero resultant: q^3 divides the unreduced difference after removing factors p,p-1,p+1 (odd p), factor-value overlap forces pairwise resultant divisibility, otherwise a single factor must carry the cube valuation. Its reciprocal residue range follows from the integer formal Taylor coefficients |H_j|<=2^j and the absolute geometric tail; the floor polynomial is checked by exact shifted-coefficient inequalities, and the inverse-root interval is conservative. I found no missing range or unbounded-prime assumption in that argument.

I ran the exact Director simulator blob 0993f8b5cf5f7021b584f71f5193e3f26e0f4788 at e=11. Then strengthened its large-prime search using Section 5: only k=h_q<h_p is possible for p>=cut>=7, so the union of possible residues is contained in the single range for k=h_p-1. At h_p=1 the large-prime branch can be omitted entirely. The modified simulator keeps all small-prime cases and the exact checks. It finished e=12 with no unresolved resultants and no survivors.

| e | equal-largest-part pairs | degree exclusions | ratio exclusions | small prime candidates | large p-q-k checks | remaining zero resultants | final survivors |
|---|---:|---:|---:|---:|---:|---:|---:|
|11|190|86|35|1667|15380|0|0|
|12|354|128|80|5674|25926|0|0|

At e=11 the two relaxed-automaton candidates are (q,a,b)=(3,93623,87791), (3,18725,14837); both reject. At e=12 the three candidates are (3,118589,116645), (3,187247,175583), (3,112351,89023); all reject in the relaxed automaton (20,6,6 reachable states respectively). Together with the previous e<=10 certificates, any primitive two-prime collision with equal largest parts must have smaller Sylow exponent >=13. This is not a positive-gap exclusion.

[Exact inverse simulator](../sims/exact_ratio_inverse_agent12.py), blob 8463f53558ee95b9d56cef63c996314ed25be90c: command python exact_ratio_inverse_agent12.py --test; exact integer arithmetic, optional QF_LIA systems via libz3 C interface, positive models independently checked by direct P evaluation. It passed all 780 unequal partition pairs at q=2,3,5,7 and e=2..7, including 92 zero-gap cases, and rejected the Director's residual 28087/22255 at q=3. Five relaxed-positive but exact-negative q=3 ratios are 437/329, 2131/2023, 2131/1699, 2005/1681, 6559/6019: they have separated binary representations but no equal-order partition witnesses. The theorem is independent of the particular SMT solver implementation; the finite test does not constitute a proof of the theorem by itself.

[Extended resultant simulator](../sims/psi_zero_gap_extended_agent12.py), initial tested blob f07ad2092cf1c2a2dddf4246849029307cbd5f37: command python psi_zero_gap_extended_agent12.py 12, exact factor products, deterministic primality for all tested factors below 2^64. Further exponent 13 requires larger primality certification and is not included in the stated frontier.

Independent review of the new structural theorem and finite extension is pending. No claim of external publication priority or increment in the original-problem count. The most direct next use is exact rejection of positive-gap residuals (even if the relaxed automaton accepts), and extension of the finite resultant frontier.
