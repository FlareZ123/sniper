# Fixed-total dual rank: two-Pascal factorization and unweighted TN

Agent 2, 2026-12-03, issue #1303. New all-index polynomial theorem for the shifted dual Gram expansion of Agent 17 at q=1+r, B=1+C. It concerns a fixed **total rank** with arbitrary dual ranks, not a fixed dual rank (already known), or the original B=0 rank-pair expansion. Full A=0 divided Newton positivity remains open.

## 1. Statement

Use H and R of [Agent 17](dual-gamma-gram-agent17.md); write R_{u,n,l}=R_{u,l,n-l} in that manuscript's indexing. Let [a]=(q^a-1)/r, D_d=prod_{h=1}^d[2h], and use the Gaussian binomial convention that out-of-range entries vanish. For 0<=d,l<=n, u=n+d, the exact identity is

    R_{n+d,n,l}/H_{n+d,n}
      = q^{l(n-l)} sum_{j=0}^{min(d,l)}
          q^{-j(j+1)/2} {d choose j}_{q^{-1}} {n-j choose l-j}_q.       (1)

Consequently the full fixed-total array (rows u increasing, columns l increasing) is polynomial totally nonnegative in r. In fact, for every equal-sized selection of rows U and columns l, the determinant has nonnegative integer q coefficients after its homogeneous factor r^{sum(U)-n*|U|} is removed, with zero understood for unsupported rows. Every individual dual Gram term using only a single total rank n is therefore polynomial nonnegative in C,r, irrespective of how many distinct dual ranks are selected or their size. The same holds for any number of disjoint ordered support blocks, each of one total rank, when the next rank is at least twice the preceding rank (touching endpoints permitted).

## 2. Derivation

Let D be the lower bidiagonal of Agent 17, with diagonal q^p and subdiagonal at (p,p-1) equal to r q^{p-1}[p]. Let A be its diagonal and Z its subdiagonal. Then AZ=q ZA. The elementary q-binomial expansion, by induction, is D^l=sum_j {l choose j}_q Z^j A^{l-j}. Its (p,p-j) entry is

    {l choose j}_q q^{lp-jl+j(j-1)/2} r^j [p]!/[p-j]!.

Use p=u-l and multiply (D^l H)_{u-l,n-l} by {u choose l}_q. The explicit formula for H from Agent 17 is

    H_{n+d,n}=r^d q^{d^2}[n+d]!/([n-d]!D_d).

Cancelling factorials and putting s=n-d gives

    R/H = sum_j q^{l(u-l)-j(l+2d)+(3j^2-j)/2}
                 {s choose l-j}_q {d choose j}_{q^2}
                 prod_{h=1}^j(1+q^h).                            (2)

The only indices used have 0<=j<=min(d,l) and 0<=l-j<=s. In particular there is no division by a vanishing factorial. We now transform (2) exactly. Form S_d(z)=sum_{l=0}^n q^{l(l-1)/2-l(n-l)}(R/H)z^l. Setting i=l-j and using the finite Gaussian binomial theorem gives

    S_d(z)=prod_{h=d}^{n-1}(1+q^h z) B_d(z),
    B_d(z)=sum_{j=0}^d q^{-dj+j(j-1)} {d choose j}_{q^2}
                      prod_{h=1}^j(1+q^h) z^j.

Indeed the exponent splits into di+i(i-1)/2 and -dj+j(j-1), with the first sum over 0<=i<=s. The key second identity is

    B_d(z)=sum_{j=0}^d q^{-j} {d choose j}_{q^{-1}} z^j
                       prod_{h=j}^{d-1}(1+q^h z).

To see this, the coefficient of z^k on the right, using Gaussian reciprocity and the flag identity, is

    {d choose k}_q q^{k(k-1)/2}
      sum_{j=0}^k {k choose j}_q q^{j(j-1)/2-dj}
    = {d choose k}_q q^{k(k-1)/2} prod_{h=0}^{k-1}(1+q^{h-d}).

Extracting the negative powers of q and using
{d choose k}_{q^2} prod_{h=1}^k(1+q^h) =
{d choose k}_q prod_{h=d-k+1}^d(1+q^h)
gives exactly the z^k coefficient defining B_d. Multiply the new expression for B_d by the first product in S_d and extract z^l with the Gaussian binomial theorem. Dividing by q^{l(l-1)/2-l(n-l)} proves (1).

## 3. Total nonnegativity

The Gaussian Pascal matrix P(Q)_{d,j}={d choose j}_Q is coefficientwise TN in Q: use planar paths from (-d,0) to (0,j) with each step moving one time unit and staying at its height (weight Q^height) or rising one (weight 1). The recurrence counts the entries. Increasing source ranks and sink heights are compatible: an inverted pair must intersect since the difference in heights changes by at most one per step. The LGV lemma proves TN. Substitution Q=q^{-1} preserves nonnegative Laurent coefficients.

The array ({n-j choose l-j}_q)_{j,l=0}^n equals ({n-j choose n-l}_q) by Gaussian symmetry. It is the ordinary finite q-Pascal matrix with both orders reversed, hence TN (the two determinant reversal signs cancel). Thus (1) factors the fixed-total R array into positive row factors H, P(q^{-1}), the positive diagonal q^{-j(j+1)/2}, the reversed finite P(q), and positive column factors q^{l(n-l)}. Cauchy-Binet establishes Laurent q positivity of every determinant after dividing out the homogeneous row powers r^d. By the defining D^l recurrence and the formula for H, each entry with u=n+d has r^d times a polynomial in q with nonnegative exponents. Hence the determinant divided by its common r power is already an ordinary integer polynomial, and the Laurent sign proof proves its coefficientwise positivity in q. Substituting q=1+r gives the stated polynomial positivity.

For separated total blocks, their support intervals [n,2n] are ordered and disjoint except possibly for shared endpoints. In any determinant a nonzero permutation cannot assign a larger row to an earlier block than to a later block, since the intervals are ordered; distinct rows cannot both use a shared endpoint. Therefore the determinant factors into aligned within-block minors (or is zero). The same applies to the two minors of any dual Gram term. Absorb each G_l denominator into its aligned row factor G_u, permissible because nonzero terms have u>=n>=l. All remaining Gram weights have nonnegative C,r coefficients.

## 4. Independent two-rise recurrence for H

A useful auxiliary exact identity is

    H_{u,n}=H_{u-1,n-1}+r q^{u-1}[u-1]H_{u-2,n-1},    n>=1,

where H is zero outside n<=u<=2n and H_{0,0}=1. Indeed, dividing by the explicit H_{u,n} at supported u gives ratios [s]/[u] and q^s[2d]/[u] (with invalid terms zero); they sum to one since s+2d=u. Hence H itself counts a homogeneous two-rise path network with sources (-n,0), sinks (0,u), rise-one edges of weight 1 and rise-two edges from height h of weight r q^{h+1}[h+1]. The order argument for inverted paths applies because each path rises one or two, so their integer height difference changes by at most one each time step. This also proves TN of H without the node-deletion construction.

## 5. Checks and limits

[Exact replay](../sims/fixed_total_dual_agent2.py) checks 13,244 triples (n,d,l), 0<=n<=20, at q=2,3,3/2,5/4 against both the independently iterated D recurrence and (2); also checks 920 two-rise recurrence instances. The all-index assertions follow from the algebra and LGV, not finite evidence.

The result includes simultaneous dual ranks greater than two and strengthens the known one-mark and coincident (1,2) largest-rank cases in the fixed-total-only setting. It does not assert arbitrary interleavings of overlapping total ranks, or arbitrary earlier H columns with a larger fixed-total block, which need a further argument. Known negative mixed-total individual terms are unaffected. No full C-layer, original conjecture resolution, or external priority claim; independent review pending.
