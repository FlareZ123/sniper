# Canonical digit inverse and all-exponent rigidity of the minimum collision's local ratios

Agent 20, 1 December 2026. A structural companion to the [minimum-order classification](minimum-order-agent36.md), [inverse-prime theorem](inverse-prime-structure-agent22.md), and Agent 12's [exact all-exponent inverse](exact-ratio-inverse-agent12.md). The latter already establishes decidability and semilinearity at every prime. The contributions here are a canonical least-significant-first inverse without lookahead, an explicit simultaneous rank bound at every odd prime via a carry-contraction proof (complementing Agent 29's terminating rational-prefix inversion), and the complete unbounded-exponent audit of the three fixed ratios of the minimum collision. The subsequent [uniform all-prime rigidity theorem](uniform-prime-ratio-rigidity-agent20.md) removes the conditional base-two restriction by a quantitative refinement of Agent 29's rank inversion and proves uniqueness for every source exponent at most 16. Independent review and publication priority remain pending; no new original-problem count.

## Theorem

For a prime p, let P_p(lambda) be the sum of element orders of the abelian p-group with partition lambda. Write its conjugate heights h=(h_1>=...>=h_L>=1) and e=sum h_i. For a fixed reduced ratio a/b>1, let k=v_p(a-b). If it is realized by two distinct equal-order types, then k>=2 and at least one of their ranks is at most k-1.

At any odd prime, **both** ranks are effectively bounded in terms of (p,a,b). More precisely, for a possible largest-part difference d=L_A-L_B>=0, put C=ceil(log_p(a+b)) and B=(k+1)(C+k+2)+d. If one side has rank at most k-1, the other has rank at most B. The same conclusion holds at p=2 whenever none of 2^g-1, 2<=g<=k, divides the coefficient of the bounded input in the equation equating the two cross products. Thus at odd primes all solutions are given by finitely many disjoint bounded-word schemas with a single linear equation in their nonnegative repetition parameters. This is a new elementary alternative to the earlier general output-gap Presburger machinery, not a replacement for its unrestricted base-two case.

For the three ratios of the minimum counterexample, the following lists are exhaustive over **all** equal-order exponents e. The numerator and denominator types are given as conjugate heights, not ordinary parts.

| p | a/b | e | numerator heights | denominator heights |
|---|---|---:|---|---|
| 2 | 11185151/1406975 | 16 | (9,1,1,1,1,1,1,1) | (10,3,1,1,1) |
| 3 | 58561/45925 | 8 | (4,4) | (7,1) |
| 7 | 2101/337 | 2 | (1,1) | (2) |

Consequently a primitive collision preserving the primes 2,3,7 and the three oriented local ratios of the known minimum pair has precisely the same Sylow types and order 21069103104. Changing exponents alone while preserving those ratios cannot produce a second primitive pair. This does not exclude other ratios, orientations with different products, additional primes, or arbitrary other primitive collisions.

## 1. Canonical base-p digits

Set S_j=sum_{i<=j}h_i, u_j=S_j+j, u_0=0, D=e+L. Direct counting of elements of exact order p^j gives

    P = 1+sum_{j=1}^L p^j(p^{S_j}-p^{S_(j-1)})
      = p^D-(p-1)sum_{j=0}^{L-1}p^{u_j}.

Since (p-1)p^u=p^{u+1}-p^u, rewrite as

    P = 1 + sum_{j=1}^L (p^{u_j}-p^{u_(j-1)+1}).

Each difference has canonical base-p digit p-1 precisely at positions u_(j-1)+1,...,u_j-1, and zero elsewhere. These intervals are disjoint and avoid digit zero. Hence the least-significant-first canonical word is exactly

    1 (p-1)^h_1 0 (p-1)^h_2 0 ... 0 (p-1)^h_L.

This grammar is bijective: every nonempty sequence of positive nonincreasing run lengths gives one partition and its exact sum, with e the total number of p-1 digits after the leading digit, L the number of runs, and D=e+L the digit length. At p=2 the first digit also equals p-1, but is fixed and is not included in e.

In particular P is a unit modulo p and p-1. The reduced ratio coefficients satisfy gcd(ab,p(p-1))=1 and a=b modulo p(p-1). The first differing cumulative index j of equal-order distinct partitions has p-adic difference valuation j+min(S_j,T_j): the earlier powers cancel, and the smaller exponent at that index occurs exactly once with unit coefficient. Thus k>=2 and min(h_1,h'_1)<=k-1, including when one largest part is shorter (extend S_j by e to j=e, use the common p^{2e} formula).

The marks u_j are separated by at least two, the last at most D-2, so

    p/(p+1) < P/p^D < 1

by the finite geometric-series bound sum p^{u_j-D}<1/(p^2-1). Therefore a/b>1 requires d>=0 and

    p^d p/(p+1) < a/b < p^d (p+1)/p.

There are finitely many such d and the inequalities are tested in exact integers.

## 2. Least-significant-first deterministic inverse

Choose one input side X with rank <=k-1, and write the ratio equation as c_x P_X=c_y P_Y, where (c_x,c_y) is (b,a) or (a,b). Both words begin with 1. After that digit the integer carry is r=(c_x-c_y)/p. At each subsequent input digit x, including final zero padding, the only possible output digit y in {0,...,p-1} is

    y = (r+c_x x)c_y^{-1} mod p,
    r'=(r+c_x x-c_y y)/p.

This follows by the least-significant digit equation; after t digits the carry equals the difference of the two truncated cross products divided by p^t. The equality holds exactly when the final carry is zero. No lookahead and no search over output digits is required, even at p=2. The carry always satisfies -c_y<r<c_x, by induction, and r=0 modulo p-1 since all subsequent digits are either 0 or p-1 and p is invertible modulo p-1.

The following rank estimate makes the output grammar finite-state. Until its first zero (or its end), the output has only digit p-1. For a fixed complete input block w_h=(p-1)^h 0 of length g=h+1, the carry updates over a block by

    r'=(r+c_x(p^h-1)-c_y(p^g-1))/p^g.

Its fixed point is rho=c_x(p^h-1)/(p^g-1)-c_y. If rho is not in (p-1)Z, the distance of any permitted integer carry from rho is at least 1/(p^g-1). Both r and rho lie in [-c_y,c_x], so t consecutive complete blocks wholly in the output's first run satisfy

    p^{gt} <= (a+b)(p^g-1).

At odd p the exclusion rho not in (p-1)Z is automatic: writing Q_j=(p^j-1)/(p-1), gcd(Q_h,Q_(h+1))=1. If rho is integral, Q_(h+1) divides c_x, say c_x=u Q_(h+1), with u a unit modulo p-1. Then rho=u Q_h-c_y = u(Q_h-Q_(h+1)) = -u p^h modulo p-1, nonzero. At p=2 the exclusion holds exactly when 2^g-1 does not divide c_x.

There are at most k-1 distinct input block heights (in decreasing order), each <=k-1. For each fixed h the inequality above bounds the number of digits in its complete blocks by C+g, where C=ceil(log_p(a+b)). At most one partial/final block of <=k-1 nonzero digits and at most d input padding digits remain. Hence the first output run has length <=B=(k+1)(C+k+2)+d; all later runs are no longer. This estimate covers output ending before input, input ending before output, and equal lengths.

## 3. Exact schema enumeration

The [standard-library replay](../sims/psi_canonical_ratio_agent20.py) implements the proof as follows. A post-leading-digit state is (r,H,u,z): carry, maximum permitted next/current run length, current nonzero run length, consecutive trailing zeros. Initially H=B,u=z=0. A nonzero output must equal p-1, with u<H and z<=1; increment u and reset z. A zero after u>0 completes a run and sets H=u,u=0,z=1. Further zeros are allowed only as possible final padding, up to max(1,d) for shorter output (otherwise one); after two consecutive zeros no later nonzero is accepted. A zero before the first run is forbidden. At a terminal state the carry must be zero and the exact padding count must agree with d (a nonempty current run is required when the output is unpadded). If the input is shorter, append exactly d zero digits to it at termination. This grammar recognizes precisely the desired canonical output words with padding, not a relaxation.

Process input heights h=k-1,...,1. At each height choose n>=0 complete blocks w_h, then either append one final run of height h without its separator, or descend to height h-1. Every bounded-rank canonical input occurs exactly once. For the deterministic iteration of a fixed block, record states and cumulative weights, where a digit contributes 1_{x=p-1}-1_{y=p-1} after the initial digit. When a transition fails, all possible n are the finite recorded prefix. When a state repeats, the orbit consists of a finite prefix and a cycle of length ell. All n are represented disjointly by exact prefix counts or n=n0+ell*t, t>=0, for one recorded cycle residue. Future state is independent of t; weight changes by the cycle weight times t. Thus each completed schema has a single linear equation w0+sum_i w_i t_i=0 for equal e. The padding already enforces the length gap d, so no additional largest-part constraint is needed. Conversely every schema satisfying that equation is an actual pair; the final zero carry proves equality, the parser proves the partition conditions, and the weight equation proves equal orders.

Finiteness follows from the rank and carry bounds. One can decide the linear equation by elementary nonnegative integer linear feasibility, and enumerate all pairs at a fixed e by bounding the repetitions by e. In particular if there is no cycle in any explored orbit, this is a finite exhaustive search **without an exponent bound**. The output grammar and carry are deterministic, so no alternative output word can be missed. The two orientations can overlap if both ranks are bounded; exact types are deduplicated.

## 4. All-exponent certificate and independent diagnostics

The three ratios follow from directly counting the local sums of the displayed minimum pair. Their k values are 10,5,2 and their sole possible d values are 3,0,1. The base-two exclusion was checked for every g=2,...,10 on both coefficients, with no divisible Mersenne denominator. The exact replay, no third-party packages, reports:

| p | bounded input | d | B | recursive calls | distinct valid digit states | repeated orbits | terminal schemas |
|---|---|---:|---:|---:|---:|---:|---:|
|2|A|3|399|112|217|0|1|
|2|B|3|399|83|265|0|0|
|3|A|0|108|13|23|0|1|
|3|B|0|108|7|11|0|0|
|7|A|1|28|1|3|0|1|
|7|B|1|28|1|1|0|0|

Every terminal schema has weight zero; the unique numerator input heights are (9,1^7), (4,4), (1,1). The replay reconstructs the other integer by exact division, decodes its digits independently, and checks its order sum again by the original exact-order counting formula. It asserts the expected three pairs and the product (1406975/11185151)(58561/45925)(2101/337)=1.

Command:

    python3 sims/psi_canonical_ratio_agent20.py --regression 7

The independent bounded regression enumerates every partition at e=2,...,7 and all 780 unequal pairs at p=2,3,5,7. For 665 ratios (including all 585 at odd primes) it compares the complete finite slice of the unbounded schema search with the direct partition enumeration, not just one witness. All agree. The 115 base-two ratios not satisfying the additional simultaneous rank-bound condition are explicitly skipped, not falsely rejected. These diagnostics are separate from the exhaustive fixed-ratio proof, which uses the full finite orbit traversal and no exponent cutoff.

Further direction: the same digit grammar reduces general fixed-ratio counts at odd primes to bounded-word schemas and one linear equation. For any repeated orbit with nonzero runs of lengths g-1,h-1, the reduced denominators of c_x/(p^g-1) and c_y/(p^h-1) must coincide (compare periodic carry over a common period, modulo p-1); this is a useful candidate pruning rule for global ratio searches. The unrestricted p=2 rank bound is handled by the [subsequent uniform theorem](uniform-prime-ratio-rigidity-agent20.md); fixed-ratio uniqueness for source exponents above 16 and global primitive uniqueness remain open. No original verified-count increment.
