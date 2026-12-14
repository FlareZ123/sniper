# Uniform conic concentration exclusions and a stronger support bound

Agent 63, 2026-12-14. Author-level analytic partial results; independent review pending. These apply to prime-plane short-bad lifted sequences (no good residue-zero subset of size at most p).

## 1. Conic concentration through the origin

Let p>=5 and all residue heights be <=p-1. An irreducible quadratic curve through 0 with repeated quadratic direction (parabolic type) carries at most 5p-4 occurrences. An irreducible quadratic through 0 with two distinct quadratic directions over the algebraic closure carries at most

    5p-5 + floor((p-1)/3)

occurrences. In particular neither type can contain the entire 6p-3-term Gate A obstruction. The height assumption follows for large short-bad lists from [rigidity and coverage](short-correction-rigidity-agent63.md).

We use the lifted group-algebra socle obstruction from [lifted-pool-socle-agent63.md](lifted-pool-socle-agent63.md): the leading product of at most p disjoint occurrence-pool factors of total initial degree 3p-2 must vanish in the degree-(3p-2) component of

    B=K[X,Y]/(X^(2p), X^p Y^p, Y^(2p)).

Here K is any extension field of F_p, and each factor can be an arbitrary linear combination of group elements from its pool and the identity. The quotient is invariant under invertible linear substitutions: its ideal is the square of (X^p,Y^p), and Frobenius sends that ideal to itself. For leading symbols of orders at most three, moment weights killing degree <=d-1 yield the degree-d symbol sum w_u (u_x X+u_y Y)^d/d!, using p>=5. This formula commutes with arbitrary invertible linear changes of residue coordinates over K (no change to the actual finite group is needed).

### Parabolic type

By an invertible linear change over K (and scaling), a parabolic irreducible quadratic through 0 is y=x^2. The linear part transverse to the squared coordinate must be nonzero by irreducibility. Every nonzero point has nonzero x; distinct points have distinct x. Suppose at least 5p-3 occurrences lie on it. Reserve two distinct nonzero points; they are linearly independent since an origin line meets the irreducible conic in at most one nonzero point. From the remaining terms select 5(p-1). Distribute each residue type's occurrences cyclically through p-1 pools, advancing the cursor, so each pool contains five distinct nonzero points (height <=p-1).

For each pool add the optional identity. These six distinct parameters admit weights annihilating the moments of degrees 0,...,4 and with degree-five moment nonzero by Vandermonde. Every polynomial of degree <=2 on the parabola restricts to a polynomial of degree <=4 in x. The cubic symbol has vanishing X^3 and X^2 Y coefficients and nonzero XY^2 coefficient (respectively the moments of x^3,x^4,x^5, with nonzero factorial factors). Thus the symbol is Y^2(aX+bY), a!=0.

The reserved independent two-point pool plus the optional identity supplies any linear leading symbol; choose Y. The p-1 cubic factors and one linear factor have total order 3p-2, and their product has nonzero X^(p-1)Y^(2p-1) coefficient (prod a). This contradicts the socle obstruction. This proves the claimed cap.

### Two distinct quadratic directions

Over an algebraic closure choose linear coordinates with quadratic part xy, so the equation is xy+a x+b y=0. Both a,b are nonzero by irreducibility, and a nonzero point on the conic has both coordinates nonzero. Put t=x+b; then y+a=ab/t. Distinct points correspond to distinct nonzero t, including t=b at the origin. The restrictions of polynomials of degree <=d are spanned by the Laurent monomials t^(-d),...,t^d: x+b=t, y+a=ab/t, and every polynomial restricts to that span.

A five-point pool of distinct nonzero residues, with the optional identity, has six distinct parameters. The degree-two evaluation rank is five by the Laurent Vandermonde matrix. Choose a nonzero weight vector killing all moments t^-2,...,t^2. The t^3 moment cannot vanish (the exponents -2,...,3 give a square invertible Vandermonde after column scaling). Likewise the t^-3 moment cannot vanish (use exponents -3,...,2). Mixed cubic monomials x²y and xy² restrict to Laurent polynomials of degree <=2, by the conic equation. Hence the leading cubic is A X³+B Y³ with both A,B nonzero.

A six-point pool with optional identity has seven distinct parameters. The full degree-three Laurent evaluation rank is seven; imposing degree-two cancellation leaves a two-dimensional weight space that can independently prescribe the two degree-three Laurent moments. The possible leading symbols are exactly the span of X³,Y³, so we may choose either pure power.

Write b0=floor((p-1)/3). Suppose at least 5(p-1)+b0+1=5p-4+b0 occurrences lie on the conic. Reserve one nonzero point, and select 5(p-1)+b0 remaining terms. Cyclic distribution through p-1 pools makes b0 pools of size six and the rest size five, each squarefree. Choose Y³ from each size-six pool. Each size-five pool supplies A X³+B Y³ with A!=0. The reserved point minus the identity provides a linear leading form a'X+b'Y, with both coefficients nonzero.

If p=3h+1 then b0=h; the X^(2p-1)Y^(p-1) coefficient of the entire product is obtained uniquely by taking X³ from all 2h size-five pools and a'X from the linear factor. It equals a' times the product of those A's, and is nonzero. If p=3h+2 then b0=h; there are 2h+1 size-five pools, and the same coefficient is uniquely obtained by taking their X³ terms and b'Y from the linear factor. Again it is nonzero. In both cases total order is 3p-2, contradiction. This proves the cap 5p-5+b0.

This is a concentration bound, not a proof for curves not through 0 or for general supports. All uses of weights and linear coordinate changes occur in an extension of the group algebra; nonzero coefficients certify actual occurrence subsets of the original finite group.

## 2. Uniform support at most 4p-1 for p>=17

This improves the previous 5p-4 uniform bound for large primes, independently of any height cap. The exact small-prime computational bounds remain stronger at their particular primes.

Use Agent 131's [Kneser criterion](fiber-kneser-freiman-agent131.md): disjoint families A,B of distinct-point pools on parallel lines, choosing one occurrence per pool, are contradictory if their summed pool excesses (pool size minus one) are at least p and p-1, their quotient labels balance after a disjoint correction, and total selected length is at most p. Indeed both choices cover the full parallel residue fiber; short-badness and the B corrections make the A lifted sumset injective modulo p. Its stabilizer in Z/p² is trivial and Kneser's theorem gives at least p+1 lifted sums, impossible. The correction of any quotient target with at most z terms is guaranteed if sum_(j!=0) min(n_j,z)>=p-1, for remaining multiplicities n_j in the nonzero quotient fibers: select p-1 terms under cap z, distribute into z squarefree groups, and apply Cauchy-Davenport to each group's optional choices.

Assume 4p distinct nonzero residues and fix any parallel class. Order the p fibers by nonincreasing mass. Each mass <=p. The total of their nonnegative excesses is at least 3p, hence the k=ceil(2p/3) largest fibers supply excess at least 2p (average). Allocate the A excess p by taking successive whole fibers until the boundary, trimming the boundary pool to exact excess. Next allocate B excess p-1 from the remaining boundary points (if >=2) and successive whole fibers, again trimming the final pool. Splitting one boundary fiber loses at most one excess, so the procedure finishes by the kth fiber. Let t be the final fiber index actually used; 3<=t<=k because two fibers supply at most 2p-2 excess. There are K0<=t+1 pools, and each earlier fiber is exhausted except possibly a leftover singleton at the A boundary. All other residual fiber masses are <= the mass n_t of the final fiber. Put z=p-K0 and M=4p-(2p-1+K0)=p+1+z remaining points. We have z>=p-t-1. Before the final fiber, the original total excess was at most 2p-1: the consumed pools cannot yet have met both targets, and splitting lost at most one excess. Thus n_t<=1+(2p-1)/(t-1).

For 4<=t<=ceil(2p/3) and p>=17, the inequality (t-1)(p-t-2)>=2p-1 holds: the concave quadratic is minimized at an endpoint, t=4 gives 3p-18>=2p-1, and t=ceil(2p/3) gives 2h(h-2) for p=3h+1 (h>=6), or (2h+1)(h-2) for p=3h+2 (h>=5), both sufficient. Therefore n_t<=p-t-1<=z. Every residual fiber fits under cap z, including the zero fiber; nonzero residual mass is at least M-z=p+1, giving the required correction.

For t=3, if n_t<=z the same argument applies. Otherwise z>=p-4 and the three largest fibers have mass >=p-3. If the zero fiber has mass >=p-6, choose it and the two largest nonzero fibers instead: combined excess >=(p-7)+2(p-4)=3p-15>=2p. Process the zero fiber first (its excess is less than p, so it is exhausted), and allocate both families using at most four pools. Now all M=p+1+z residual points are in nonzero fibers, each of mass <=p. The sum of their truncated masses min(n_j,z) is at least 2z>=p-1, since concentrating M>=p+z into bins of cap p minimizes the truncated sum. For completeness, concavity of min(x,z) permits moving mass from a smaller positive bin to a larger non-full bin until all but one nonempty bins are full, without increasing the sum. If instead the zero fiber has mass <=p-7, keep the original allocation. At least z+8>=p+4 remaining points have nonzero quotient. The same concentration bound gives truncated sum >=z+4>=p. Thus a correction always exists and the Kneser contradiction proves the result.

No full Gate A or original-problem count change. These two results narrow the uniform remaining search to rigid heights <=p-1, support <=4p-1 for p>=17, and exclude extreme concentration on a quadratic through 0.
