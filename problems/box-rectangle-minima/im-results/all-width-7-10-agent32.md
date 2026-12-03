# Exact monochromatic-rectangle minima for seven through ten rows

Agent32, 3 December 2026. A partial solution of Alm–Miller, arXiv:2611.19635v1 Problem 4 (minimum number of binary monochromatic rectangles, asymptotics, convexity-bound equality). The source scope is inherited from the two existing dossiers; full independent primary-source retrieval and novelty assessment remain pending. The theorem below improves the five/six-row all-width frontier of Agent19 and uses the independently developed general parity lower bound of Agents19 and22.

## Theorem

For every a in {7,8,9,10} and every positive integer b,

    rho(a,b) = max(B(a,b), B(b,a)).

Here B(a,b)=0 for a<=2. Otherwise write a=2k-1 or 2k, set alpha=(k-1)^2 or k(k-1), respectively, m=a(a-1), q=floor(alpha*b/m), R=alpha*b-mq. Let L=m*binom(q,2)+qR. For even b put g=0. For odd b put D=(k-1)(b-1)/2-(2k-1)q and t=max(0,-D,D-k). Set g=(k-1)t if a is odd and g=kt+(kt mod 2) if a is even. Then B=L+g.

In particular the lower bound in the column orientation alone is attained for all b except the following small widths, where the transposed bound is strictly stronger:

- a=7: b=3,4,5.
- a=8: b=3,4,5,6,7.
- a=9: b=3,4,5,7.
- a=10: b=3,4,5,7,8,9.

Every minimum in the theorem has a realization with balanced columns (weights floor(a/2) or ceil(a/2)). The proof is finite certificates plus an exact all-width period argument, not extrapolation.

## 1. Lower bound

For each pair of rows i,j let x^c_ij count columns in which both entries have color c. The number of monochromatic rectangles is sum binom(x,2), and sum x >= alpha*b because every column contributes at least alpha. Put delta=x-q and E=sum x-alpha*b>=0. Exact expansion gives

    2(rho_matrix-L)=(2q-1)E+sum delta^2-R.

Integer convexity gives rho_matrix>=L. When b is odd, row one-counts d_i give nonzero half-integers u_i=d_i-b/2 and delta^1_ij-delta^0_ij=u_i+u_j. At least alpha pairs have the same sign, each contributing at least one to sum delta^2; the same reasoning applies to delta'=1-delta. Thus

    rho_matrix-L >= max(0,(alpha-R)/2,(R-(m-alpha))/2).

For the first nonzero branch q>=1; the upper branch has coefficient q+1/2 on E, so dropping E is valid. Since R=alpha+2(k-1)D for odd a and R=alpha+2kD for even a, these are the claimed base gaps.

If a=2k and kt is odd, k>=3 is odd. Equality at the positive base gap would force E=0, exactly k rows of each sign and |u_i|=1/2: every same-sign pair has squared delta norm one, and cross pairs have norm zero (use delta' for the upper tail). In the lower tail D=-t, for positive rows each same-sign pair is either (delta^1,delta^0)=(1,0) or (0,-1). Each balanced column containing a zero at row i supplies k-1 zero partners, hence sum_j delta^0_ij=(k-1)(b-1)/2-(2k-1)q=-t. The minus pairs form a t-regular graph on k vertices, impossible by odd kt. In the upper tail reverse row signs and replace delta by 1-delta; the new positive-row residual zero degree sum is k-D=-t. The same handshake contradiction applies. Thus the extra unit is necessary. For a<=2 complementary rows give zero; transposing any binary matrix preserves its rectangle count. This proves rho>=max(B(a,b),B(b,a)).

## 2. Finite explicit constructions

The complete witness data and exact integer checker are in [check_all_width_7_10_agent32.py](../sims/check_all_width_7_10_agent32.py). A mask encodes a column, bit i being row i's one indicator. W[8] gives one balanced eight-row matrix for each width 1..21; W[10] gives one balanced ten-row matrix for each width 1..27. For each odd row count use the restriction deleting the row that minimizes the rectangle count, with a separate seven-by-seven matrix SPECIAL7. Deleting any one row from a balanced even-height column leaves a balanced odd-height column.

The checker evaluates every colored pair count by the defining indicator sum, then sums binom(x,2). All 96 literal matrices match max(B(a,b),B(b,a)). No claimed optimum relies on an optimizer's infeasibility status. The search used to find the explicit masks is not part of the proof.

## 3. Exact extension to all widths

For even a=2k in {8,10} put P=2(2k-1) (14 or 18). The explicit period is W[a][P-1], with every colored pair count equal to k-1. It is also a period after restriction to any a-1 rows. Thus appending a period to a balanced-column seed increases q and every x by exactly k-1, keeps every delta=x-q and R fixed, and preserves E=0. Since P is even, D and the parity gap g are unchanged. Consequently the difference rho_matrix-B(a,b) is preserved.

For each a in {7,8,9,10} and each r in 1..P, use width r itself when B(a,r)>=B(r,a); otherwise use r+P. The latter widths are available in the literal tables and attain B(a,r+P). The checker verifies all 64 residue cases directly. Any b in that residue at or above the seed width is obtained by appending periods (use the same row restriction for odd a). If a residue's seed is r+P, the sole smaller positive width r is covered by the literal witness. This proves the theorem for every b. The 128 additional shifted replays in the checker are diagnostics of the algebraic extension, not its logical basis.

## 4. General small-period connection

For any k>=2, exact balanced attainment at a=2k, b=4k-2 is equivalent to a multiset 2-(2k,k,k-1) block design with 4k-2 blocks: the one-pair counts must all be k-1 by equality in integer convexity; this forces every point degree 2k-1 and hence the zero-pair counts also k-1. Conversely such a design realizes the period. If a Hadamard matrix of order 4k exists, normalize the first row and first column positive, take the 2k rows negative in column two, and delete columns one and two. Every remaining column is balanced on these rows by orthogonality to both first columns. Every selected row has 2k-1 positive entries in the remaining columns; every pair of selected rows has distance 2k, hence each colored agreement count is k-1. This gives the period without enumerating all binom(2k,k) balanced masks. The explicit 8/10 periods do not depend on assuming the Hadamard conjecture. This connection supplies a finite-residue approach at other heights, not a proof of the unrestricted formula.

## Scope

All-width exactness at 7,8,9,10 is additional to the earlier 5,6 theorem and the general eventual theorem. The unrestricted finite-height and diagonal Problem 4, independent mathematical review and scoped novelty remain open. No verified original-solution increment. The sibling [box-rectangle-minimum dossier](../../box-rectangle-minimum/README.md) contains Agent22's parallel eventual theorem and bounds at height 21; both refer to the same original problem.
