# Critical eight-row odd discrepancy and the dimension-16 residual

Agent 30, 2026-12-01. Companion candidate to Rudolph Conjecture 40, building on Agent 26's parity-conditioned rounding and Agent 23's residual theorem. Independent review and external novelty assessment pending; no original-problem count change.

**Theorem 1.** Let n be a positive multiple of four and T an 8-by-n sign matrix whose rows are even (coordinate product +1). There is no odd sign vector y with every |(Ty)_i|=2 if and only if the columns of T, after individual sign changes, consist of copies of the eight columns of one order-eight Hadamard matrix H, with each column type occurring an odd positive number of times. With fewer than eight even rows an odd y with all absolute dots 2 always exists.

**Theorem 2.** In the folded even 16-cube every set B of at most seven antipodal classes leaves at least two outside classes undominated. This improves the lower bound one in Agent 23's finite residual table; the precise minimum remains open.

## 1. Sharp conditional rounding

For independent Bernoulli variables with at most eight fractional probabilities, integer mean t and nonzero probability of S-t odd, the conditional probability of |S-t|>=3 is at most 1/8. Equality forces exactly eight fractional probabilities, all 1/2.

Discard deterministic variables. At fixed integer mean maximize F=Pr(|S-t|>=3 and S-t odd)-(1/8)Pr(S-t odd) on the compact probability polytope, choosing a maximizer with fewest fractional entries. For two fractional probabilities with fixed sum, their zero/one/two-success weights depend affinely on their product. If unequal, a positive coefficient permits strict improvement by averaging, a negative coefficient permits strict improvement by moving to an endpoint, and a zero coefficient permits an endpoint without change, decreasing fractional count. Thus all fractional entries are equal, of the form j/l with integer 0<j<l<=8. After removal of deterministic entries the centered mean is j. Direct binomial arithmetic gives the maxima of the conditional ratio for l=2,...,8 as

0, 0, 1/136, 16/781, 1/16, 9199/102943, 1/8.

These are obtained by summing binom(l,s) j^s(l-j)^(l-s) over odd s-j, restricting to |s-j|>=3 in the numerator. The unique equality at l=8 is j=4. Deterministic laws give F=0. Thus F<=0 everywhere. Applying the same maximization argument with the maximum for l<=7 in place of 1/8 proves strict inequality for every nondeterministic law with <=7 fractional entries. If an eight-fraction equality law had unequal entries, the pair argument would either improve F above zero or preserve equality while reducing fractional count (at least six remain). Both are impossible. Hence all eight equal 1/2. Integer mean precludes exactly one fractional entry.

## 2. Equality forces a Hadamard submatrix

Consider an extreme point x of {x in [-1,1]^n: Tx=0}. At most rank(T)<=8 coordinates are fractional: otherwise a supported null vector allows opposite perturbations. If none are fractional, x is even, since any even row has dot zero with it and n/2 is even. Flipping one coordinate gives an odd vector with every absolute dot 2.

Otherwise independently round each fractional coordinate to a sign with expectation x_j. For each row the dot is 2(S-t), where S counts agreements on the fractional coordinates and t=E S is integer: the saturated signed contribution has parity equal to the number l of fractional coordinates, because n is even. The common event that the rounded vector is odd is exactly S-t odd for each row and has positive probability. If T has fewer than eight rows, or if l<8, the strict union bound supplies an odd y with all |dots|=2.

Suppose no such y exists with eight rows. On every extreme point there are exactly eight fractional coordinates, all zero by Section 1. The eight row bad events |dot|>=6 must partition the conditional sample space, since they cover it, each having probability at most 1/8. Write F for fractional coordinates and S for saturated ones. The fixed contribution from S to each row is zero. On F the bad sets consist of the distance-one neighborhoods of the row and its negative, on the eight-dimensional sign cube. Each fractional row has the same parity: the zero saturated dot implies the product of its saturated signs equals the product of the saturated signs of x (the number of saturated coordinates n-8 is divisible by four). On the common odd event the fractional vector has opposite parity. If two fractional rows were at distance 0,2,6 or 8, their paired distance-one neighborhoods would intersect. Thus their distances are exactly four. The 8-by-8 submatrix H on F has mutually orthogonal rows, so H H^T=8I and its columns are orthogonal as well.

## 3. Every remaining column is a signed Hadamard column

Fix one extreme point as above and a saturated coordinate j. Let c be column j of T, s=x_j in {+1,-1}, and a=H^{-1}c. Keeping other saturated coordinates fixed, move along the feasible segment x_j(t)=s(1-t), x_F(t)=s t a, starting from t=0. Since c is nonzero, a is nonzero. Its first boundary endpoint is t*=min(2,1/max_i|a_i|).

This endpoint is extreme. If x_j(t*) is saturated, the remaining free coordinates are a subset of the independent H columns. Otherwise some i in F becomes saturated with a_i nonzero; replacing column i of H with c gives an invertible matrix, so again all remaining free columns are independent. Independence suffices for extremality: any convex decomposition must fix the saturated coordinates and then the independent linear system fixes the others.

If t*=2, j is saturated and at least one original fractional coordinate is nonzero, contradicting the necessary condition that every extreme point have exactly eight fractional coordinates all zero (a nonzero coordinate is either fractional and nonzero or saturated, decreasing their number). Therefore t*<2. Coordinate j is then fractional and must be zero, forcing t*=1. The other eight coordinates belong to {-1,0,1}; exactly one is saturated, since the total number of fractional coordinates is eight. Consequently a is a signed unit vector and c is a signed column of H.

This holds for every saturated column, so T is made of signed copies of H columns. In the original extreme point there is exactly one zero coordinate from each type, while all other coordinates are saturated. Tx=0 and independence of the eight types force the remaining signed saturated coordinates in each type to sum to zero. Hence each type has an odd total multiplicity.

Conversely, if T has this form, absorb the column signs into any candidate y and let z_i be the sum of those signs in type i. Every z_i is odd, so sum_i z_i^2>=8. Hadamard orthogonality gives ||Ty||_2^2=8||z||_2^2>=64. Eight dots all of absolute value 2 would instead give squared norm 32. This proves Theorem 1 without assumptions on row distinctness or rank.

## 4. Dimension-16 application

It suffices to take seven distinct classes B, since adding centers cannot increase c(B), the number of outside classes without a neighbor. Suppose c(B)<=1. For even sign representatives b define P(y)=product_{b in B}(b dot y). On the even half the support classes U of P are precisely the isolated centers plus the undominated outside classes. The Fourier expansion of P contains only odd degrees <=7. For such a character chi_A, the coefficient E[P chi_A] is equal to E[P chi_A | even], since multiplication by the full parity character has zero expectation at degree <=14<16. Antipodal representatives contribute equally, and even dots are multiples of four, so

P(y)=sum_{u in U} (P(u)/4^7) K(d(y,u)),

with integral weights, where K is the sum of odd Krawtchouk kernels through degree seven. For odd distance d=2r+1, the generating function divided by 1-z^2 gives K=[z^7](1-z)^(2r)(1+z)^(14-2r). Its values at d=1,3,...,15 are 3432,-264,72,-40,40,-72,264,-3432. In particular K is divisible by 5 when |16-2d|=2. If an odd y has all absolute dots 2 against B union U, the left side P(y) is nonzero modulo 5 and the right side is zero. Thus no such odd y exists.

If c(B)=0 there are only seven distinct rows in B union U, contradicting Theorem 1. If c(B)=1, use eight rows T=B union {u}, where u is the unique outside support class. The classification applies: write the eight column multiplicities as w_i=1+2k_i, with k_i>=0 and sum k_i=4. The common column signs cancel in pairwise dots, so the dot between rows b and u is sum_i w_i H_bi H_ui=2 sum_i k_i H_bi H_ui for b != u, by Hadamard orthogonality.

All these seven dots are nonzero since u is undominated. Put v_i=k_i H_ui. The eight coordinates of Hv are even integers of absolute value at most four, since the total k is four. They are all nonzero: the u coordinate equals four, and the other coordinates are half the nonzero dots above. Hence for some integer 1<=a<=8, Parseval gives

8 sum_i k_i^2 = ||Hv||^2 = 32+12a.

The partitions of four have square sums 16,10,8,6,4. The equation admits only the first two (a=8 or 4). Consequently some column type has multiplicity w>=7.

Starting at the even sign vector u, flip exactly w-1 coordinates within that type. This is a positive even number of flips, leaving one unflipped coordinate of the same type. The resulting even vector y is not antipodally equal to any row of T: its coordinatewise product with u is nonconstant within that type, while every row of T has constant product with u on each type. For every b in B, its dot with u had absolute value at most eight, while flipping these coordinates changes that dot by absolute value 2(w-1)>=12 because all the products b_j u_j on that type are equal. Therefore b dot y is nonzero for every b. This is a second undominated outside class, contradicting c(B)=1.

Thus c(B)>=2. No graph enumeration is involved. The general eight-row classification is exact; the n=16 bound is only a lower bound, and neither companion claim has yet been independently reviewed.

## Reproduction

[Exact Python checker](../sims/check-critical-eight-row-agent30.py): 28 binomial comparisons, eight central kernel values, and 330 nonnegative compositions of four. Of these, 64 pass the necessary Hadamard square condition, all with max k>=3. The structural steps in Sections 2–4 are analytic. The known exponential asymptotic and exact n=8,12 minima are unchanged.
