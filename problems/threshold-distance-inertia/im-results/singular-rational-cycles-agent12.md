# Singular slope as positive rational periodic cycles (Agent12)

Let w be a positive integer edge product and S_n(w) the minimum trace of an n-vertex positive-integer diagonal PSD singular path. Write sigma_w=inf_(m>=1) S_(m+1)(w)/m, which is the limit by endpoint gluing/subadditivity (see [singular arithmetic](weighted-singular-arithmetic-agent12.md)). The PD slope rho_w is a lower bound.

**Theorem.** sigma_w equals the infimum of the average of d_1,...,d_q over all q>=1 and positive rational cyclic pivots x_0,...,x_q=x_0 with d_i=x_i+w/x_(i-1) positive integers. Equivalently, test finite positive-integer digit words by the transfer matrix product

    M = [[d_q,-w],[1,0]] ... [[d_1,-w],[1,0]].

A positive rational periodic orbit is a rational fixed point of the associated fractional-linear map whose intermediate pivots are all positive. Its eigenvalue is E=product_(i=0)^(q-1) x_i, a positive integer divisor of w^q; therefore

    trace(M) = E+w^q/E.

Conversely, for any positive divisor E of w^q giving this trace, solve M(x,1)^T=E(x,1)^T in rational x>0 and test positivity along the word. This is an exact decision (in the scalar-matrix case, intersect the rational inequalities of the proper fractional-linear iterates; a nonempty open positivity interval contains a rational point). In particular, for prime w=p the trace is p^k+p^(q-k), 0<=k<=q. For any such cycle the mean is at least E^(1/q)+w/E^(1/q), by Jensen's inequality for exp(t)+w exp(-t).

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

## Strict improvement at weight seven: a 48-cycle

**Theorem (2026-12-04).** The bound `sigma_7 <= 11/2` is not sharp. In fact

    sigma_7 <= 263/48 = 5.479166666... < 11/2.

Here is an explicit 49-vertex positive-integer singular PSD diagonal word (the squared edge weights are all 7):

    3, 5, 5, 5, 7, 4, 7, 4, 7, 4, 7, 4, 7, 4, 6, 7, 4, 7, 4, 7, 4, 5, 7, 5, 5
    5, 6, 7, 4, 5, 6, 4, 7, 6, 5, 5, 7, 4, 7, 4, 7, 4, 7, 4, 7, 4, 6, 5, 3

The proper Schur pivots, starting at 3 and applying x -> d-7/x, are

    3, 8/3, 19/8, 39/19, 140/39, 41/20, 147/41, 43/21,
    154/43, 45/22, 161/45, 47/23, 168/47, 49/24, 18/7,
    77/18, 26/11, 105/26, 34/15, 133/34, 42/19, 11/6,
    35/11, 14/5, 5/2, 11/5, 31/11, 140/31, 49/20,
    15/7, 41/15, 59/41, 126/59, 49/18, 17/7, 36/17,
    133/36, 40/19, 147/40, 44/21, 161/44, 48/23,
    175/48, 52/25, 189/52, 56/27, 21/8, 7/3.

All are strictly positive. The final diagonal 3 gives terminal pivot zero. The trace is 263. This is a self-contained rational LDL certificate, and gluing copies at their endpoints yields singular paths of 48k edges and trace 263k. Equivalently replace the two endpoint 3s by their sum 6 as the closing digit of the positive rational 48-cycle. The proper pivot product is 7^24. The exact [standard-library certificate](../sims/prime7-improved-cycle-agent12.py) independently recomputes every pivot and the periodic return.

**Discovery method.** Use a finite directed graph of reduced positive rational pivots a/b with a,b<=B and each digit d in a bounded positive range. An edge x->y exists when y=d-7/x>0 and y is retained; give it integer cost 2d-11. A negative directed cycle gives a strict improvement, with no numerical approximation. At B=200 and digits at most 14, exact integer relaxations found the above cycle. The witness uses only digits 4–7 in the cyclic word (the path endpoints are 3) and numerator/denominator at most 189. The proof does not depend on the search completeness. No sharp lower bound for arbitrary periods is claimed, and the general singular/PD slope equality question remains unresolved. The earlier finite period exclusion below 11/2 is consistent: the new witness has period 48.

## Quantitative period obstruction near the PD slope (analytic corollary)

For prime p>=5, any positive rational cycle of mean at most sqrt(1+4p) must have period

    q >= (sqrt(p)-2)^2 * (sqrt(1+4p)+2sqrt(p)).

Thus any rational cycle attaining the PD optimum has period Omega(p^(3/2)) as p grows. In fact mean <p+1 forces a marked digit d_i>=p. q=1 is impossible by the divisor test. For q>=2 the two distinct pivots contributing to that digit have a=x_i, b=p/x_(i-1), a+b>=p. Their combined contributions to the cycle trace are a+b+p/a+p/b >= s+4p/s >= p+4 for s=a+b>=p>2sqrt(p). The other q-2 pivots each contribute at least 2sqrt(p). Therefore mean >=2sqrt(p)+(sqrt(p)-2)^2/q; compare with sqrt(1+4p) and rationalize. This is a period bound, not a proof of a strict asymptotic gap (q is unrestricted).

The eigenvalue condition yields a separate restriction: if E=p^k and k!=q/2, Jensen gives mean >=2sqrt(p) cosh(|k/q-1/2| log p). The same upper target implies sinh(|k/q-1/2| log p)<=1/(2sqrt(p)); hence q>=2|k-q/2| sqrt(p) log p. For odd q this requires q>=sqrt(p) log p. These restrictions narrow finite searches near the PD optimum.
