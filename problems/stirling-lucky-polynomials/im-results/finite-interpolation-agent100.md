# Linear-size exact interpolation for every fixed lucky deficit; fourth edge inequality

Agent 100, 2026-12-07. Continuation of [fixed-defect theorem](fixed-defect-agent100.md) (exact blob 40a95902cb9365a2a31119f865a022ebfbce55b4). Author-level analytic result and exact arithmetic certificates. No new original count; P47 unrestricted unimodality remains open.

Write b_j(n)=[q^(n-j)]T_n(q), zero if j>n, F_j(z)=sum_n b_j(n)z^n, c=1+y=C(z), z=y/c², D=sqrt(1-4z)=(1-y)/(1+y). The preceding theorem gives the exact pole order 5j-1 at D=0 and rationality in y. Here is a stronger uniform rational-function degree bound, with two consequences.

**Theorem.** For every integer j>=1,
    F_j(z) = N_j(D)/(D^(5j-1)(D+1)),    deg N_j <= 7j-1,
with N_j in Q[D]. Hence the first 7j exact values b_j(0),...,b_j(7j-1) determine the entire fixed-defect generating function, by a triangular polynomial calculation, not a guessed fit. Moreover there is a terminating exact algorithm, for each fixed j, deciding whether b_j(n)^2 > b_(j-1)(n)b_(j+1)(n) for all n>=j+1. The j=4 answer is affirmative: the first four upper edge triples are now strictly log-concave at every meaningful order.

## 1. Padding makes the triangular continuation valid from order zero

For a Dyck state of order m let a_i=h_i-i denote zeros before high i, with h_i its position. Pad all missing highs by a_i=m (and h_i=m+i for i>m). This is an algebraic convention, not insertion of physical highs. In the previous manuscript §2, the continuation K_j is a sum of c^a_i P_{j,i}(m,a_1,...,a_i) for 1<=i<=j+1, with polynomial P over Q(y), obtained by the A-only resolvent of z B K_(j-1). The old proof evaluated via a common finite initial order j+1. In fact the same symbolic recurrence evaluates correctly on padded states of every order m>=0.

For A the update is a'_1=v, 1<=v<=a_1+1, and a'_l=a_(l-1)+1 (l>=2); padding is preserved. For a triangular B summand of index i, the gap groups k=1,...,i use v in [a_k+1,a_(k+1)+1] and the first i new coordinates
    a'_l=a_(l+1)+1 if l<k; v if l=k or k+1; a_(l-1)+1 otherwise.
The tail term uses a'_l=a_(l+1)+1 for all l and multiplicity 2m-a_(i+1)-i. If i<m, this is precisely the physical gap partition. If i>=m>=1, the groups k<=m are the genuine gaps including k=m (gap g=2m). Each phantom group k>m has exactly one value v=m+1 and the same new coordinate vector as the tail, because every padded old coordinate equals m. The formal tail multiplicity m-i cancels the i-m phantom contributions. For m=0 every group is phantom and the same cancellation holds: B has zero actual options. This proves correctness for each individual summand even when some polynomial coefficients are negative. A steps remain valid on all padded states; the one-variable resolvent applies for a_1=0 as well. Induction therefore gives the direct evaluation
    F_j(z) = K_j(0,0,...,0).
[Direct padded generator](../sims/padded_defect100.py) reproduces the fifth-defect rational function below in 89.5 seconds locally (same symbolic K calculation, essentially no final enumeration), matching the older finite-prefix method (484.1 seconds locally).

## 2. Degree and pole bounds at the other two points

For a rational coefficient r(y) use growth degree at y=infinity and valuation at c=y+1=0, assigning the zero coefficient the harmless bounds. We claim every coefficient of P_(j,i) has
    degree_infinity <= 1,      valuation_c >= i-2j.
K_0=c^(a_1+1) satisfies both. For exponential power summation, the antidifference polynomial Q_p(v) solves Q_p(v)-Q_p(v-1)/c=v^p, so its coefficients are O(1) at infinity and O(c) at c=0. Indeed on the finite-dimensional space of polynomials of degree <=p the shift S:Q(v)->Q(v-1) is invertible. I-S/c is invertible and regular at infinity, while (cI-S)Q=c v^p is regular at c=0 with invertible constant term. Ordinary power sums have rational coefficients independent of y.

In B, an inserted exponential gives two endpoint terms with factors Q_p times c^0 or c^1 after extracting the endpoint exponential c^a. A noninserted exponential (including the tail) acquires exactly c and uses only ordinary summation. Thus B raises infinity degree by at most one, increases c-valuation by at least one, and sends index i to index k<=i+1. Multiplication by z lowers infinity degree by one and c-valuation by two. Each finite A step on a term of index >1 lowers that index by one and contributes c times an ordinary sum; paired with its factor z it has net infinity-degree increase <=0 and c-valuation decrease <=1.

The final one-variable A-resolvent does not increase infinity degree or lower c-valuation of extracted coefficients. For completeness use its exact formula (previous §2)
    R_a(u)=((u-1)u^a-z u c^(a+1))/(u-1-z u²).
At u=c(1+t), divide out c^a and cancel t from numerator and denominator. The remaining denominator is 1-y-y t. The numerator coefficients before cancellation are polynomials in a of bounded degree with y-degree <=1 (from (c(1+t)-1)(1+t)^a-y(1+t)); the constant term is zero. Each Taylor coefficient is bounded at y=infinity and at c=0, and Euler derivatives are finite linear combinations of them. The mixed z derivatives at fixed u are produced by (yc/(1-y))partial_y plus extraction correction terms with factor y/(1-y), including a times this factor and minus the next u-Euler derivative times it. These operators preserve both bounds, since yc/(1-y) grows at most linearly at infinity and vanishes at c=0. The order variable m increases by the A count, whose powers are precisely the mixed z-Euler derivatives. This establishes the assertion for the resolvent including arbitrary polynomial factors in a,m.

Inductively start with a K_(j-1) summand of index i, apply zB to index k<=i+1, and then k-l finite zA steps to index l>=1 (possibly followed by the index-one resolvent). Its valuation is >=i-2(j-1)-1-(k-l) >=l-2j. All infinity degrees remain <=1. Summing terms preserves the bounds. At the empty state every c^a_i=1, so F_j has at most a simple pole at y=infinity (D=-1), and pole order at most 2j-1 at y=-1 (D=infinity). There is no pole at y=0 by the formal generating function. The earlier theorem excludes other poles and proves order 5j-1 at D=0. Clearing D^(5j-1)(D+1) therefore gives a polynomial of degree at most (5j-1)+1+(2j-1)=7j-1. The observed stronger Laurent degree 2j-2 and absence of D=-1 poles for j<=5 are not asserted in general.

## 3. Exact interpolation, independent reconstruction

Put t=D-1, so z=-t(2+t)/4. The numerator polynomial is exactly
    N_j(1+t) = [(1+t)^(5j-1)(2+t)
                  sum_(n=0)^(7j-1) b_j(n)(-t(2+t)/4)^n] mod t^(7j).
Thus the finite DP followed by a triangular rational-arithmetic calculation gives the exact all-order generating function. Equivalently a numerator of degree <=7j-1 with a zero of order >=7j at D=1 vanishes identically; uniqueness requires no experimental assumption. The [independent interpolation code](../sims/interpolate_fixed100.py) computes the first 7j coefficients via truncated-prefix Dyck histories and reconstructs the rational function. It reproduced j=1,2,3,4 from 26,543,10349,196415 final compressed states respectively (j=4 at n=27). These are independent integer histories, not symbolic continuation calculations. For fixed j the state count is polynomial in n, with at most j+1 retained high positions; no efficiency uniform in j is claimed.

## 4. Effective fixed-j log-concavity decision

By the previous theorem, every b_i(n) is eventually of the form 4^n(P_i(n)+r_n Q_i(n)), with rational P_i,Q_i and r_n=binom(2n,n)/4^n. Exact coefficient extraction from the rational function is effective (partial fractions in D; the D+1 simple term gives C(z)/2). Use b_0=C_n. The pole bound implies P_i=O(n^floor((5i-3)/2)) and Q_i=O(n^floor((5i-2)/2)) for i>=1, because Laurent terms are separated by parity and the D+1 term is O(r_n/n). Put x=n^(-1/2), s=sqrt(n)r_n. Multiply the normalized difference (b_j²-b_(j-1)b_(j+1))/16^n by x^(10j-6). It becomes a rational function H_j(x,s), polynomial of degree <=2 in s, regular at x=0 near s=1/sqrt(pi). The degree bounds guarantee regularity; b_0 gives the same bound at i=0 using its explicit formula r_n/(n+1). The strict limiting normalized-moment log-concavity proved previously gives H_j(0,1/sqrt(pi))>0.

A positive rational interval certificate now exists: compute successively finer rational intervals enclosing 1/sqrt(pi) and successively smaller positive rational delta, until exact rational interval arithmetic verifies H_j(x,s)>0 on x in [0,delta] and s in the enclosing interval (after factoring any removable denominator). This search terminates by continuity and strict positivity. Standard explicit Wallis bounds
    1/sqrt(pi(n+1/2)) < r_n < 1/sqrt(pi n)
give an effective integer N beyond which x<=delta and s belongs to that interval; choose the endpoints strictly outside 1/sqrt(pi). The finitely many remaining n>=j+1 are checked by exact DP or the reconstructed coefficient formula. Thus the fixed-j universal strict inequality is decidable for each supplied j, with a proof of termination. No simultaneous bound in j, or affirmation of all j, follows from this algorithm alone.

## 5. Fifth exact generating function and fourth universal edge

For j=5 the Laurent coefficients, in descending powers D^8,...,D^(-24) with common denominator 4194304, are
    62747055,-594124014,2594813532,-7063854024,13859934135,-21808772708,30005439468,-38266371868,46651697227,-55046290694,62062909468,-64024556156,57333619867,-42886562364,25712367388,-11169424568,7020781989,-15703722810,7697590772,39231732864,-48593552843,-45253414220,102356417284,7172606388,-111591064343,40505547566,61846174484,-43664326780,-13447568199,18563051500,-1393435020,-2961257376,790867000.
Both symbolic methods agree exactly; integer prefix-history replay independently checked all j<=5 through n=18, 123969 final states. The pole coefficient agrees with kappa_5=3163468000.

Let (b_4²-b_3 b_5)/16^n=(a(n)r²+b(n)r+c(n))/den(n). The exact denominator after rational cancellation is 396907643970680895842549760000(2n-7)(2n-5)^2(2n-3)^2(2n-1)^2, positive for n>=5. From [exact certificate](../sims/edge4_certificate100.py) the shifted polynomials at n=x+481, x>=0,
    a, -b, 190a+(16n+4)b+38(16n+4)c
have strictly positive coefficients (degrees 25,24,25 respectively). The induction bounds 5/(16n+4)<=r²<=1/(3n+1) from the previous manuscript give r<=1/38 for n>=481, since 3*481+1=38². The final displayed polynomial divided by 38(16n+4) is a positive lower bound for the numerator. The remaining n=5..480 are checked by exact rational arithmetic, all strict. No approximate numerical evaluation or new Lean check is claimed for this fourth scalar certificate; the generic lower comparison was kernel checked in the earlier checkpoint. The first four edge triples are now established for every meaningful order.

## 6. Handoff

Use python3 padded_defect100.py 5 for direct symbolic extraction, python3 interpolate_fixed100.py 4 for independent interpolation, python3 edge4_certificate100.py for exact sign and finite checks (optional --prefix 18 for independent j<=5 DP). The uniform finite interpolation bound and effective decision theorem are analytic. Independent review and external priority remain pending. A simple coordinatewise monotone-likelihood-ratio proof for the Dyck-state polynomials is not viable as stated: at order four h=(4,5,6,8) and h'=(4,5,7,8), coordinatewise h<=h', their coefficient vectors in lucky-count order 0..4 are respectively (0,0,2,5,1) and (0,0,2,3,1), and the ratio reverses at the top. This is a counterexample to that stronger auxiliary ordering, not to unimodality of the total polynomial. Pursue a different global or growing-defect approach.