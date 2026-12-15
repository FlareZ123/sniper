# Tapered digit conductor and exact thin-coordinate gates

Agent 104, 2026-12-15, issue #5948. Author-level general algebraic results, independent review and external priority pending. The original FMP Conjecture 6.9 is already counted. These theorems concern the repaired integer shift-word companion, not a new original solution. They sharpen A25's [cap-independent digit conductor](digit-word-conductor-agent25.md), which builds on [A61](signed-carry-conductor-agent61.md), and provide exact arithmetic tests where an endpoint coefficient is zero or exceptionally small. No new dense-family threshold is asserted merely from the general theorems.

## 1. Tapered conductor, with no scaling

Let A>=2 and D>=0 be integers, z=x+As, y=x+s, and let P be a homogeneous degree-D polynomial over Z in x,s. Write its unique rational endpoint expansion as P=sum_j f_j x^(D-j)z^j. A degree-D word means a product of D factors x+r s, r an integer in [0,A]; its endpoint coefficients are nonnegative and sum to one.

**Theorem 1.** If f_j>=2(D-j) for all 0<=j<=D, then P is a nonnegative integer sum of degree-D words. Reflecting x and z gives the alternative sufficient condition f_j>=2j for all j. Neither condition needs any extra scalar multiplier. In particular for an order polynomial with f_D=0, first divide by x (and divide out any further endpoint zeros); in the remaining degree the reflected tapered criterion needs reserve only 2j at a low index j, independent of the total degree and cap.

Proof. Use A25's exact integer descent, starting in the x,y basis, whose coefficients are integers because s=y-x. At state (b,c) the word is x^(D-b-c)y^b z^c, 1<=b<=D and 0<=c<=D-b. Euclidean-divide its current signed multiplicity n=Aq+r, 0<=r<A. If r>0, retain one word x^(D-b-c)y^(b-1)(x+r s)z^c, send (A-1)q+r-1 to state (b-1,c), and q to (b-1,c+1). For r=0 omit the digit word and use (A-1)q instead. This follows from Ay=(A-1)x+z and r y=(r-1)x+(x+r s). Process rows in decreasing b. All retained words are nonnegative integer contributions even when q is negative. At the end P=R+sum_j h_j x^(D-j)z^j with integral h_j; R is the retained sum.

Put p=1/A and q0=(A-1)/A, and let B_n(h) be the probability of h failures in n independent trials with failure probability q0, zero for h outside [0,n]. For a retained word set l=D-b-c, the number of pure x factors, and target index j=D-k. Its charge there is

    (1-r/A) B_(b-1)(k-l-1) + (r/A) B_(b-1)(k-l).

For r>0 both weights are <=q0. Only l in [0,k] contributes, and for fixed l the row b lies in [1,D-l]. Thus the charge C_(D-k) of R is at most

    q0 sum_(l=0)^k sum_(n=0)^(D-l-1) [B_n(k-l-1)+B_n(k-l)].

For h>=0, adding a Bernoulli trial yields
    Pr(F_(n+1)>=h+1)-Pr(F_n>=h+1)=q0 B_n(h).
Summing telescopes to q0 sum_(n=0)^(M-1) B_n(h)=Pr(F_M>=h+1)<1 for any finite M, because all successes has positive probability; for h=-1 the sum is zero. There are exactly 2k+1 potentially nonzero tail sums (or fewer when D=0). Consequently 0<=C_(D-k)<2k+1. Since h_(D-k)=f_(D-k)-C_(D-k) is integral and >-1, it is nonnegative. This proves the theorem, including top reserve zero. Reflect by replacing (x,s) by (z,-s); each shift r becomes A-r. The local bound is sharper than the old uniform 2D whenever k<D; it is not a necessary condition.

## 2. Exact zero-block gate

For any f_j>=0, partition the nonzero support into maximal consecutive intervals I=[a,b]. Define P_I=sum_(j in I) f_j x^(D-j)z^j.

**Theorem 2.** Integer word membership implies that each P_I is integral in x,s. Conversely if all P_I are integral and, for each I, either f_(a+i)>=2i for 0<=i<=b-a or f_(a+i)>=2(b-a-i) throughout the interval, then P is in the integer monoid. In particular under the uniform local reserve 2(b-a) on each block the integral-projection test is necessary and sufficient. A singleton block requires only its own integrality.

Indeed a word with a pure z factors, b-a interior factors and D-b pure x factors has support exactly the whole interval [a,b]: each interior factor has two strictly positive endpoint coefficients. No word in a nonnegative representation can meet a zero coefficient, so each word belongs to one support interval. This proves the necessity, including disconnected support. For sufficiency, divide P_I by x^(D-b)z^a. These factors are monic in x, so exact divisibility over Q[s][x] implies an integral quotient in Z[s][x], by ordinary monic division (including powers and successive division). The quotient has degree b-a and endpoint coefficients f_a,...,f_b. Apply Theorem 1 in the chosen orientation and restore the fixed factors. A singleton integral polynomial f_a x^(D-a)z^a has integral leading coefficient f_a, so it is immediate.

Unlike a real-cone test, this detects holes at arbitrary interior indices even with arbitrarily large surrounding reserves. Example: for 0<j<D the integral polynomial x^(D-j-1)z^(j-1)(z^2-x^2)/A has coefficients -1/A and +1/A at j-1 and j+1, respectively (integrality follows from z-x=As). Add sufficiently many pure endpoint words at every index except j to make all those coefficients arbitrarily large. The resulting P has f_j=0; the two partial projections are not integral, since each has nonintegral leading coefficient. Thus no integer decomposition exists for any A>=2. This obstruction also survives factoring a common endpoint if a zero at an outer endpoint is required.

## 3. Sharp first positive coordinate and an exact thin-coordinate gate

For a single word W with positive f_j(W), let E_j=A^D f_j(W), the integer coefficient of w^j in W(A,w-1). Then

    E_j >= A^min(j,D-j).                                     (1)

Equality is achieved for every j. Moreover if A>=3, D>=3 and 0<j<D, there is no value strictly between A^min(j,D-j) and twice that integer. The only words attaining equality (up to factor order) are
    z^j (x+(A-1)s)^(D-j), if j<=D-j,
    x^(D-j)(x+s)^j,       if j>=D-j.
Both are available when j=D-j.

Proof. Reflect to j<=D/2, L=D-j. Let b be the number of strictly interior factors and c the number of pure z factors; the pure endpoint factors contribute A^(D-b), and the remaining coefficient index is r=j-c. If b<=L then this gives E_j>=A^j since the positive mixed coefficient is an integer. If b<L the ratio to A^j is at least A. If b=L, equality requires a mixed coefficient one. Every mixed factor has two positive integral coefficients, so if 0<r<b there are at least two summands. At r=0 the product equals one exactly when all shifts equal A-1; r=b is possible only if j=L and then all shifts equal 1.

If b>L, write b=L+h with 1<=h<=j. There are at most D-b=j-h pure endpoints, hence h<=r<=j and h<=b-r. The mixed coefficient of product_i [(A-s_i)+s_i w] is separately affine in the s_i. Its minimum over 1<=s_i<=A-1 is attained at a corner (iterate endpoint minimization). For a corner, write each of the binom(b,r) positive subset products as (A-1)^e. The average exponent is at least min(r,b-r): each high shift is selected with frequency r/b, each low shift unselected with frequency (b-r)/b. AM-GM therefore gives the lower bound binom(b,r)(A-1)^min(r,b-r). Thus
    E_j / A^j >= binom(L+h,h) ((A-1)/A)^h >= 1,
because L>=h and each factor (L+i)/i in the binomial product is >=2. If A>=3,D>=3, L>=2. For h=1 the ratio is >=(L+1)*2/3>=2. For h>=2 the binomial product is at least (h+1)2^(h-1), so the ratio is >=((h+1)/2)(4/3)^h>2. This establishes the gap and equality classification. Endpoint cases j=0,D of (1) follow directly from the products of positive integers. The two displayed words attain (1).

**Corollary 3a.** Any positive coefficient of an integer word sum satisfies f_j>=A^(-max(j,D-j)). For A>=3,D>=3, if an interior coefficient lies in [A^(-max(j,D-j)), 2A^(-max(j,D-j))), it must equal the lower endpoint, and exactly one of the displayed equality words contributes to it. This follows because every individual contribution is either zero or at least the minimum, and the next possible positive value of a single word is at least twice the minimum.

**Corollary 3b (exact first-layer gate with thick remaining coordinates).** Suppose A>=3,D>=3, one interior f_j lies in (0,2A^(-max(j,D-j))), and every other nonzero f_i>=2D, all f_i>=0. Integer membership holds iff f_j=A^(-max(j,D-j)) and at least one of the displayed equality words W has support contained in supp(P) and all nonzero-block projections of P-W integral. Necessity follows from Corollary 3a and Theorem 2. For sufficiency P-W has zero coefficient j, leaves original zeros untouched, and all its other positive coefficients are >=2D-1 (a word has total endpoint mass 1). Every remaining block has width at most D-1, so Theorem 2 constructs the residual. Add W. This is a finite exact arithmetic test, not a reserve-only heuristic.

**Corollary 3c (strictly positive arithmetic holes at any interior index).** For prime A>D>=3 and any 0<j<D, integral homogeneous P can have f_j=A^(-D) while all other f_i are arbitrarily large and positive. Indeed E_j of x^(D-j)s^j is A^(D-j); E_j of s^D is (-1)^(D-j) binom(D,j), coprime to A. Bezout produces an integral linear combination with E_j=1. Add integral multiples of pure endpoint words at every other index. Since A^(-D)<A^(-max(j,D-j)), no integer word decomposition exists. This obstruction is different from the two-boundary pair holes of A25/A124; it persists even if both boundary coordinates are arbitrarily large. It can also be embedded with a prescribed endpoint factor by multiplying by x or z and using the residual degree.

## 4. Dense-family relevance and evidence

The four-row normalization N! Omega(t) is integral, with f_N=0. Whenever the real-cone proof gives large reserves except in a low-index transition band, dividing out x and any exact endpoint zeros and applying the reflected criterion needs only 2j at index j (instead of 2N or N(A-1)). Exact zero or first-layer interior coefficients can be tested using the block projection and equality-word gates above. This does not resolve the entire vanishing-margin asymptotic region, since positive thin coefficients outside the first layer still require an arithmetic or analytic argument. No prior threshold or original solution count is changed.

[Exact standard-library replay](../sims/tapered_carry104.py) checks 595,956 literal word profiles, 3,166,147 positive coordinate inequalities/equality cases, 2,480 signed carries with 39,680 coefficient identities, and 8,352 finite rational tail telescopes. Local PASS. [Lean scalar interface](../sims/TaperedCarry104.lean) checks exact signed carry, weight bounds, finite telescoping, integer rounding and mixed-pair inequalities under Lean 4.36.0-rc2, --trust=0, --error=hasSorry and warningAsError; seven strict reports, standard axioms only. The full polynomial/block and AM-GM arguments are written mathematics, not an end-to-end Lean formalization. Independent review sought.
