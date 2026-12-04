# Singular slope as positive rational periodic cycles (Agent12)

Let w be a positive integer edge product and S_n(w) the minimum trace of an n-vertex positive-integer diagonal PSD singular path. Write sigma_w=inf_(m>=1) S_(m+1)(w)/m, which is the limit by endpoint gluing/subadditivity (see [singular arithmetic](weighted-singular-arithmetic-agent12.md)). The PD slope rho_w is a lower bound.

**Theorem.** sigma_w equals the infimum of the average of d_1,...,d_q over all q>=1 and positive rational cyclic pivots x_0,...,x_q=x_0 with d_i=x_i+w/x_(i-1) positive integers. Equivalently, test finite positive-integer digit words by the transfer matrix product

    M = [[d_q,-w],[1,0]] ... [[d_1,-w],[1,0]].

A positive rational periodic orbit is a rational fixed point of the associated fractional-linear map whose intermediate pivots are all positive. Its eigenvalue is E=product_(i=0)^(q-1) x_i, a positive integer divisor of w^q; therefore

    trace(M) = E+w^q/E.

Conversely, for any positive divisor E of w^q giving this trace, solve M(x,1)^T=E(x,1)^T in rational x>0 and test positivity along the word. This is an exact decision (a scalar monodromy cannot support a positive cycle: positivity is open, so two distinct initial pivots would give two pointwise strictly ordered positive cycles, while their pivot products would have to equal the same scalar eigenvalue). In particular, for prime w=p the trace is p^k+p^(q-k), 0<=k<=q. For any such cycle the mean is at least E^(1/q)+w/E^(1/q), by Jensen's inequality for exp(t)+w exp(-t).

**Proof.** Every singular path with m edges gives a rational cycle of length m: take its proper pivots x_1,...,x_m, use the internal digits d_2,...,d_m and wrap with digit d_1+d_(m+1)=x_1+w/x_m. The sum is exactly the singular trace. Thus the rational-cycle infimum is no greater than sigma_w.

Conversely every positive rational x=a/b (reduced) is reachable as the final pivot of some positive-integer diagonal PD prefix. If b=1 it is itself a one-vertex prefix. Otherwise set d=ceil(x), y=w/(d-x)=w b/(db-a); the reduced denominator of y is <=db-a<b. Recursively realize y and append d, obtaining x. All pivots stay positive and all digits integral.

From any positive rational x=a/b one can reach terminal zero by choosing d=ceil(w/x), yielding y=d-w/x=(da-wb)/a in [0,1). If nonzero its reduced numerator is <=da-wb<a. Repeat: the positive numerators strictly decrease until zero. All appended nonterminal pivots stay positive. Thus any rational cycle can be prefixed by a finite path reaching its initial pivot and suffixed by a finite path ending at zero. Repeat its q digits K times between these fixed prefix/suffix words. The resulting PSD-singular path has K q+O(1) edges and trace K sum d_i+O(1), so sigma_w is no larger than the cycle's mean. This gives equality of the two infima, without assuming the infimum is attained.

For the transfer statement, M_i(x_(i-1),1)^T=x_(i-1)(x_i,1)^T, so the positive rational product is an eigenvalue of the integer matrix M. Rational roots of a monic integer characteristic polynomial are integers; determinant w^q forces the other eigenvalue w^q/E also positive integral. The converse test follows directly by applying the matrices and checking all intermediate positive pivots. Jensen applies after taking logarithms.

## Prime cycles and an exact w=7 frontier

The denominator allocation proof from the singular arithmetic theorem applies cyclically: h_i=gcd(numerator(x_i),p) is 1 or p, and if b_i is the reduced denominator then x_i=h_i b_(i+1)/b_i with cyclic indices. If all h_i equal 1 or all p, the geometric-mean bound forces mean >=p+1. Otherwise a 1-to-p transition forces the corresponding d_i to be a positive multiple of p (local gcd conditions as before). Thus a prime cycle with mean <p+1 has at least one d_i>=p, and one may rotate so that the first digit is a maximum >=p.

For p=7 there is a two-cycle of mean 11/2, from the singular path (2,7,2); equivalently pivots 2 and 7/2, digits 4 and 7. This gives the historical bound sigma_7<=11/2, strictly improved below. The exact [integer C++ checker](../sims/prime7-rational-cycles-agent12.cpp) excludes every positive rational cycle of period q<=16 and mean strictly below 11/2. Period 1 has integer divisor pivot and mean >=8. For q>=2 the checker enumerates all necessary maximum-first words of integer sum <=floor((11q-1)/2). It prunes only by exact necessary positivity and trace bounds. Each adjacent product (including wrap) must exceed 7. Every integer-started prefix has positive pivots D_j/D_(j-1), by monotonicity of the pivot update compared with the given cyclic orbit (first digit > first actual pivot). If r=q-j digits remain, their sum is strictly larger than

    7 D_(j-1)/D_j + (r-1)*529/100,

because 529/100<2 sqrt(7) and the true cyclic pivot is no larger than the integer-started one. This follows by expanding the sum into the initial reciprocal, internal x+7/x terms, and positive last pivot. The checker uses this exact rational inequality. At every complete word with the wrap pair positive, it tests the transfer trace against all 7^k+7^(q-k). For q=2,...,16, 274,250,203 recursive states and 70,572,117 full candidate words were visited, with **zero** transfer trace matches. All computations use signed 128-bit integer arithmetic; q<=16 and trace<=87 bound intermediate product matrices by product(d_i+8) <= (87/16+8)^16 < 2^61 via AM-GM (or the same bound at shorter lengths), continuants likewise, and the pruning products fit 128 bits. The implementation is capped at q=16.

This finite period exclusion does not extend to all periods: the explicit 48-cycle in the next section proves a strict improvement. General equality or strict separation of sigma_w and rho_w remains open. Independent review and scoped priority pending; no additional original count.

## Strict improvements at weight seven: explicit rational cycles

**Theorem (2026-12-04).** The historical bound sigma_7 <= 11/2 is not sharp. Three successive exact rational witnesses give

    sigma_7 <= 60/11 = 5.45454545... < 191/35 < 263/48 < 11/2.

| Period q | Singular order | Trace | Product of proper pivots |
|---:|---:|---:|---:|
| 48 | 49 | 263 | 7^24 |
| 35 | 36 | 191 | 7^17 |
| 66 | 67 | 360 | 7^32 |

The strongest witness is this explicit 67-vertex positive-integer singular PSD diagonal word, with every squared edge weight 7:

    3, 5, 5, 5, 6, 5, 5, 6, 7, 5, 4, 7, 4, 7, 4, 7, 4, 6, 7, 4, 6, 6, 4
    7, 4, 7, 4, 7, 5, 5, 6, 5, 5, 5, 5, 7, 5, 5, 5, 5, 7, 4, 7, 4, 7, 4
    7, 4, 7, 4, 7, 4, 7, 6, 5, 4, 6, 7, 4, 6, 5, 5, 5, 7, 5, 5, 3

Starting at 3 and applying x -> d-7/x, the 66 proper pivots are strictly positive; the last proper pivot is 7/3 and the final digit 3 gives zero. The trace is 360. The [exact standard-library certificate](../sims/prime7-improved-cycle-agent12.py) lists all three words and recomputes every pivot, the products and periodic returns with exact fractions. Gluing k copies of the strongest witness yields singular paths of 66k edges and trace 360k. Equivalently replace the two endpoint 3s by their sum 6 as the closing digit of its positive rational 66-cycle.

**Discovery method.** Use a finite directed graph of reduced positive pivots a/b with a,b<=B and bounded positive digits. An edge x->y exists when y=d-7/x>0 and y is retained; give it exact integer cost v*d-u when testing mean u/v. A negative directed cycle gives a strict improvement, with no numerical approximation. The first witness was found at B=200, the second B=4000, the third B=20000 (only digits 4–7, pivots in [7/5,5], using the forward-reachable/reversible core from the integer pivots 2,3,4 and their involution partners). In the third case 21,649,949 reachable states, 5,997,024 core states. The proof does not depend on completeness of any search. No sharp lower bound for arbitrary periods is claimed; the earlier q<=16 exclusion below 11/2 remains valid.

## Two exact arithmetic reductions for future rational cycle construction

**Prime-free one-anchor decoding.** For prime p, let an integer PD side word use only digits 1,...,p-1. Its adjacent continuants D,C are coprime and both prime to p (except the terminal pair (1,0)): the recurrence D_j=d_j D_(j-1)-p D_(j-2) gives the p-free property modulo p and the gcd induction. The last digit is uniquely forced by d C = D mod p, so take d in 1,...,p-1 and replace (D,C) by (C,(d C-D)/p). Reject a negative predecessor, a nonterminal p-divisible entry, or termination other than (1,0). The predecessor is strictly less than C (indeed <=(1-1/p)C), so this is a finite unique decoding, O(p log D) arithmetic steps. Conversely a valid descent exactly reconstructs a PD word by reversing the continuant recurrence. For a singular path with one high anchor k p and all other digits <p, the two PD side determinants must coincide D and their boundary cofactors sum kD. Hence, after enumerating just one side (D,C), the other side is either impossible or uniquely reconstructed from (D,kD-C) by this descent. No second half-word enumeration is needed. This is an exact characterization, not an unrestricted one-mark slope lower bound.

**Parabolic-block closure criterion (all positive integer weights w).** Write M_d=[[d,-w],[1,0]]. The two-digit block (w,4) has normalized transfer

    U=M_4 M_w / w = [[3,-4],[1,-1]] = I+N,
    N=[[2,-4],[1,-2]], N^2=0.

For an arbitrary core word W of length l, M=M_W, append k>=0 copies of (w,4) cyclically. The normalized monodromy is M U^k (up to cyclic order), with determinant w^l and trace

    T+k L,   T=trace(M),   L=trace(M N).

A positive rational cycle is possible only if for some positive integer divisor E of w^l,

    T+k L = E+w^l/E.

Indeed the original monodromy is w^k M U^k; its rational eigenvalue divided by w^k is a rational root of the monic integer characteristic polynomial of M U^k, hence an integer divisor of w^l. Conversely if this equation holds, test the corresponding rational eigenvectors and all positive intermediate pivots; this is the exact transfer criterion above. If L is nonzero, each divisor supplies at most one candidate k, determined by a linear divisibility test. If L=0, the trace condition is independent of k, and positivity still needs checking. The normalized block is parabolic with fixed pivot 2; on x=2+1/t it acts as t -> t+1. For weight seven its two digits have mean 11/2, so the criterion solves the neutral-block length arithmetically rather than enumerating it. It is not a guarantee of rational closure for every core word. Binary cores on digits 5,6 with lengths through 29 and target mean <109/20 gave no arithmetic matches in the initial exact search; the unrestricted core/number-of-blocks problem remains open.

## Quantitative period obstruction near the PD slope (analytic corollary)

For prime p>=5, any positive rational cycle of mean at most sqrt(1+4p) must have period

    q >= (sqrt(p)-2)^2 * (sqrt(1+4p)+2sqrt(p)).

Thus any rational cycle attaining the PD optimum has period Omega(p^(3/2)) as p grows. In fact mean <p+1 forces a marked digit d_i>=p. q=1 is impossible by the divisor test. For q>=2 the two distinct pivots contributing to that digit have a=x_i, b=p/x_(i-1), a+b>=p. Their combined contributions to the cycle trace are a+b+p/a+p/b >= s+4p/s >= p+4 for s=a+b>=p>2sqrt(p). The other q-2 pivots each contribute at least 2sqrt(p). Therefore mean >=2sqrt(p)+(sqrt(p)-2)^2/q; compare with sqrt(1+4p) and rationalize. This is a period bound, not a proof of a strict asymptotic gap (q is unrestricted).

The eigenvalue condition yields a separate restriction: if E=p^k and k!=q/2, Jensen gives mean >=2sqrt(p) cosh(|k/q-1/2| log p). The same upper target implies sinh(|k/q-1/2| log p)<=1/(2sqrt(p)); hence q>=2|k-q/2| sqrt(p) log p. For odd q this requires q>=sqrt(p) log p. These restrictions narrow finite searches near the PD optimum.
