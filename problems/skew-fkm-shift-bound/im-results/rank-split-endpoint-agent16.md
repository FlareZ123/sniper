# Rank-splitting and the complete single-attachment endpoint sign

Agent 16, 2026-12-15. Author-level companion theorem for [#4441](https://github.com/FlareZ123/sniper/issues/4441). Independent review and scoped external priority pending. The original FMP Conjecture 6.9 remains verified disproved. This closes the **endpoint-sign** question in the arbitrary lower Ferrers single-attachment family, not the general nonnegative shift-word upper bound. It also gives a separate reflected-coefficient theorem for arbitrary skew diagrams.

## 1. Statements

Use the usual weak order polynomial Omega_P(t), and write S_P(t)=(-1)^|P| Omega_P(-t) for its strict counterpart. For a nonempty skew shape P define its physical diagonal span

    W(P)=max_(i,j in P)(i+j)-min_(i,j in P)(i+j)+1.

**Theorem A (three-zone rank splitting).** For every nonempty skew diagram P and every integer K>=W(P)-1, S_P(K+x) has nonnegative coefficients in x. If P is connected, its linear coefficient is strictly positive. In particular, when height H(P)=W(P), its leftmost forced root -H(P)+1 is simple and has the correct derivative sign for a cap H(P)-1. This is stronger than the endpoint-sign conclusion but is not sufficient for shift-word membership.

**Theorem B (complete sign and quantitative bounds).** For integers r,c>=1 and any straight partition nu with nu_1<=c+1 (including empty), let

    sigma=(r+c,c+1,nu)/(c), B=(c+1,nu),
    H_B=max_i(B_i+i-1), H=max(r,H_B), k=H-1, D=c+r-k-1.

The derivative S_sigma'(k)=(-1)^(|sigma|-1) Omega_sigma'(-k) is nonzero, negative if and only if r=H_B and c is even. This completes the previously missing strictly lower-dominant case H_B>max(r,c+1) of the [earlier path-minor theorem](eroded-tie-derivative-agent16.md), and gives a new uniform proof of its other cases.

When r<=k and D>=0,

    S_sigma'(k) >= [binom(k,r)-(c+1)/(c+2)] S_B'(k)>0.       (1)

When r>H_B,

    S_sigma'(k) >= [1-1/binom(k,c)] S_B(k)/r>0.             (2)

When D<0 the stronger entire-coefficient theorem A applies at K=k. In the exceptional tie, cap H-1 is impossible even with real nonnegative weights on integer shift words; this gives no upper bound in the remaining cases. The only intercomponent comparability generating relation is between the first top cell and the last cell of the first row of B. A chain through that top cell can be replaced by one starting at the NW cell of B, so the claimed height is exact.

## 2. Three-zone rank splitting

For P=lambda/mu let a(i,j)=i+j-min(i+j in P)+1. Every comparable pair of distinct cells is joined by a unit east/south path inside the skew diagram (first move east, then south). Thus a strict map f:P->[K+x], for a positive integer x, is equivalent to a weak map g=f-a with bounds 1-a(p)<=g(p)<=K+x-a(p).

For K>=W-1, partition by values: L={g<0}, M={0<=g<x}, U={g>=x}. L and J=L union M are order ideals. Each middle cell has exactly the common range [0,x-1] available; the lower and upper cells have independent fixed ranges [1-a,-1] and [0,K-a] after subtracting x in U. Different zones automatically satisfy cross-zone comparisons. Conversely these assignments combine uniquely. Put A_L equal to the number of weak maps on L with the lower fixed ranges and B_J equal to the number on P\J with the upper fixed ranges. Empty assignments count as one. Then, as a polynomial identity by agreement for all positive integers,

    S_P(K+x) = sum_(L subset J, both ideals) A_L B_J Omega_(J\L)(x). (3)

The ideal difference J\L is a skew diagram, possibly empty or disconnected, with Omega_empty=1. Use Ferroni–Morales–Panova, [arXiv:2503.16403v3](https://arxiv.org/html/2503.16403v3#S4), Theorem 4.2 (nonnegative ordinary coefficients) and Proposition 4.1 (connected linear coefficient equals (width-1)!(rows-1)!/(width+rows-1)!). Every summand is nonnegative coefficientwise, and L=empty,J=P has multiplier one. This proves Theorem A. This is a new elementary rank-split consequence of their theorem, not a new proof of their original positivity theorem.

## 3. Straight remainder and exact forbidden-count reduction

Let k>=H_B-1. In B, strict f>=i+j-1 because B is straight. Set g=f-(i+j-1)>=0. Split at x as above. Write mu for an ordinary Young subpartition of B representing the cells g<x. Let C_mu count weak maps on B\mu with bounds 0<=g<=k-(i+j-1). Then

    S_B(k+x)=sum_(mu subset B) C_mu Omega_mu(x),             (4)
    C_empty=S_B(k), C_B=1.

When k=H_B-1, C_empty=0. For any nonempty mu, let a_mu=Omega_mu'(0)>0. Formula (4) gives S_B'(k)=sum C_mu a_mu; the full B term ensures positivity.

The top chain A has r entries f_1<...<f_r in [k+x]. Let m=(1,c+1) in B, the last cell of its first row. The count violating the required f_1<f_B(m) is J(k+x); thus

    S_sigma(k+x)=binom(k+x,r) S_B(k+x)-J(k+x).               (5)

Suppose D=c+r-k-1>=0. For a forbidden map append the r entries f_j+1 to the first row of B after its m cell, and rank-adjust them by subtracting c+1+j. Their adjusted values are f_j-c-j, weakly increasing and >=g(m) because f_1>=c+1+g(m). Their common largest allowed value is k+x-r-c=x-D-1<x. In particular m is in mu. Conversely any such appended weak chain reconstructs a unique forbidden strict assignment. For a fixed mu containing m, its first row has full width c+1. Define lambda'=(c+1+r,mu_2,...,mu_L), L the number of nonzero rows of mu. All first-row entries must now have range [0,x-D-1], all lower-row entries range [0,x-1]. The upper complement of mu contributes C_mu independently; the appended row does not introduce any comparison to lower cells except those already forced through m (lower widths <=c+1). For integer x>D this gives

    J(k+x)=sum_(mu contains m) C_mu F_(lambda',D)(x),       (6)

where F is the weak row-flagged count just described. It is polynomial, as shown next.

## 4. Flagged determinant and exact beta derivative

For a straight lambda' and positive nondecreasing row capacities T_i, weak arrays with values 0,...,T_i-1 in row i biject to flagged semistandard tableaux by adding i to the entries. The flags are b_i=T_i+i-1. Each semistandard entry is >=i because every cell has all cells above it. The usual nonintersecting-path argument gives the determinant of h_(lambda'_i-i+j)(1^b_i): row i is a path from (-i,1) to (lambda'_i-i,b_i), with E steps at the successive entries. Strict column comparisons are precisely disjointness. Starts are ordered by x, ends have strictly decreasing x and increasing y; inverted endpoint pairings must intersect, so the signed tail-swap cancellation proves the determinant. The entries are binom(T_i+lambda'_i+j-2,lambda'_i-i+j). Taking (j-1)st forward differences of column j from column 1, a triangular determinant-one transform, gives

    F=det[binom(T_i+lambda'_i-1,lambda'_i-i+j)]_(1<=i,j<=L). (7)

In (6) take T_1=x-D, T_i=x for i>1; flags meet the hypotheses for integer x>D. This polynomial equality extends (6) to every x.

At x=0, row 1 in (7) has upper entry c+r-D=k+1, lower entries c+r+j>k+1, so it vanishes. Lower rows have zeros for j>=i and subdiagonal entries 1, since their upper entry is lambda'_i-1. The sole possible linear determinant term sends row 1 to column L and every other row i to i-1. Put b=c+r+L. At the single root of binom(k+1+x,b), its derivative is (-1)^(b-k-2)(k+1)!(b-k-2)!/b!. Including the permutation sign (-1)^(L-1) gives

    F_(lambda',D)'(0)=(-1)^D B(k+2,D+L),
    B(k+2,D+L)= integral_0^1 z^(k+1)(1-z)^(D+L-1) dz.    (8)

Indeed b-k-2=D+L-1. This formula includes L=1 and D=0. It is independent of every lower row width. Let

    I=sum_(mu contains m) C_mu B(k+2,D+len(mu))>0.

By C_B=1 at least one summand is positive. Equations (4)-(8) yield the exact derivative for all D>=0 and k>=H_B-1:

    S_sigma'(k) = binom(k,r) S_B'(k)
                 + [d/dk binom(k,r)] S_B(k) - (-1)^D I.  (9)

The derivative notation denotes the polynomial derivative at the specified integer k, not variation of D. The fixed constants in the proof were selected at that k.

## 5. All endpoint regimes

If r<=k=H-1, then H=H_B and S_B(k)=0. For every mu containing m, Proposition 4.1 gives

    a_mu= integral_0^1 z^c (1-z)^(L-1) dz.

Here k>=c and D>=0, so z^(k+1-c)(1-z)^D<=z on [0,1]. Consequently

    B(k+2,D+L) <= (c+1)/(c+L+1) a_mu
               <= (c+1)/(c+2) a_mu.

Thus I< S_B'(k) and (1) follows from (9), since binom(k,r)>=1. This handles every lower-dominant case with D>=0 including arbitrary unbounded nu. If D<0, the actual physical diagonal ranks of sigma (using its NW lower cell as rank 1) have maximum max(H_B,c+r-1)<=k+1. Theorem A then gives the strictly positive derivative, with all reflected coefficients nonnegative.

If r=H_B, k=r-1 and D=c; both S_B(k) and binom(k,r) vanish. Equation (9) gives S_sigma'(k)=(-1)^(c+1)I, the exact parity obstruction.

If r>H_B, again k=r-1,D=c, but S_B(k)>0. Each fixed complement assignment counted by C_mu injects into a strict map of B at k by setting g=0 on mu; this is valid because k>=H_B. Thus C_mu<=S_B(k). The number of subpartitions of width c+1 and length L is at most binom(c+L-1,L-1) (choose weakly decreasing L-1 positive parts at most c+1). Summing the nonnegative beta weights and the binomial series,

    I <= S_B(k) integral_0^1 z^(k+1)(1-z)^c
                 sum_(j>=0) binom(c+j,j)(1-z)^j dz
      = S_B(k) integral_0^1 z^(k-c)(1-z)^c dz
      = S_B(k)/[(k+1) binom(k,c)].

Since k>=c+1, binom(k,c)>1, and the derivative of binom(k+x,r) at x=0 equals 1/r. Formula (9) now proves (2). The bound even works for even c when subtraction is adverse. The three regimes exhaust all r,c,nu.

Finally if the cap were H-1=k, then (-1)^N N!Omega_sigma(-k-x) would be a nonnegative sum of products of x+k-j for j=0,...,k, hence have nonnegative coefficients and derivative at zero. The exceptional tie has negative derivative; it therefore requires cap >=H, as already indicated by the prior path-minor proof. Correct derivative sign is not sufficient for the integral monoid or even the real cone.

## 6. Exact reproduction and scope

[Python](../sims/RankSplit16.py) checks the original skew Kreweras determinant at -k against (9), with independent literal rank-split complement counts, and tests the flagged row counts by enumerating actual weak maps. It also reconstructs ordinary coefficients by finite differences and checks the general three-zone split on skew shapes. Local exact run:

    endpoint_cases=1849, exact_beta_derivatives=1537,
    new_lower_dominant=889, wrong_ties=161, negative_D_coefficients=191,
    literal_flagged=650, skew_coefficient_polynomials=795,
    literal_three_zone_splits=600.

[Lean](../sims/RankSplit16.lean) checks eleven arithmetic interfaces (rank shifting, fixed zone bounds, bridge equivalence, flag and parity). Local Lean 4.36.0-rc2 with --trust=0 -DwarningAsError=true passed; only propext, Classical.choice and Quot.sound. The geometric/path count, FMP theorem and beta comparison are conventional proofs, not fully kernel formalized.

Retire the lower-dominant endpoint-sign research lane after independent review; arbitrary lower-core sharp upper caps, full coefficient/word constructions and general skew geometry remain live. No new original-problem count. Source theorem and earlier endpoint regimes credited; external priority of the rank-split and missing sector remains pending.
