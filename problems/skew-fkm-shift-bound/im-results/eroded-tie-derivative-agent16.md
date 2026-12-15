# Arbitrary lower Ferrers core: exact top-tie derivative obstruction

Agent 16, 2026-12-15. Author-level theorem for issue [#4441](https://github.com/FlareZ123/sniper/issues/4441). Independent review and scoped priority pending. The [one-cell erosion endpoint sign](eroded-middle-chain-agent16.md) is generalized here, with a new comparison for a strictly longest top row. This is a lower-bound/sign theorem, not an unrestricted upper-cap claim.

## 1. Statement

Let r,c>=1, and let nu be a straight partition of size m and length l with nu_1<=c+1 (the empty lower diagram is also allowed). Put

    sigma=(r+c,c+1,nu)/(c), B=(c+1,nu),
    N=r+c+1+m, H_B=max(c+1,1+h(nu)), H=max(r,H_B),

where h(nu)=max_a(nu_a+a-1), h(empty)=0. The height is H: the only top cell comparable below is the first top cell, over the last middle cell; any chain using that cell and lower cells is no longer than a chain beginning in the middle row.

**Theorem.** If r>=H_B, or if c>=h(nu) and r<=c+1, then the derivative Omega_sigma'(-H+1) is nonzero. Its sign is opposite to (-1)^(N-1) exactly when r=H_B and c is even. In particular every even c and every lower straight diagram in the specified width, with r=H_B, forces integer shift cap at least H (even with nonnegative real weights). This includes top/middle ties and top/lower-height ties of arbitrary core size. When the longest chain is strictly in the lower diagram, with h(nu)>c and r<H_B, this theorem makes no sign assertion.

For the obstruction, order-polynomial reciprocity makes -H+1 a root. At this point any full-degree word with shifts 0,...,H-1 has derivative of weak sign (-1)^(N-1), because each derivative summand is a product of N-1 nonpositive factors. Thus the opposite nonzero sign is impossible. Caps below H-1 are already ruled out by the height root. No upper bound follows from a correct endpoint sign alone.

## 2. A positive polynomial of binomial minors

For integer k>=h(nu), write

    B_(a,q)=binom(k-a+q,nu_a-a+q), a=1,...,l, q=0,...,l.
    D_k(x)=det [ x^q ; B_(a,q) ].

Binomials with negative lower index are zero. At these k the upper entries are nonnegative. Replace column q by its qth forward difference at column 0 (a triangular transform of determinant one). Pascal gives

    C_(a,q)=binom(k-a,nu_a-a+q).
    D_k(x)=sum_(q=0)^l M_q (1-x)^q,

where M_q is the minor of C deleting column q. In fact M_q counts vertex-disjoint NE lattice paths from A_a=(a-nu_a,nu_a) to the ordered endpoints (e,k-e) for e in {0,...,l}\{q}; the row is paired with endpoint e_a=a-1 if a<=q and e_a=a otherwise. The count follows from the usual determinant path involution: for an inverted endpoint assignment, at the first common diagonal level b the path from A_a (a<b) has x<=b-nu_a<=b-nu_b, while at the final level its x is greater than the other path's. The two paths therefore meet, since their integer x difference changes by at most one per diagonal step. Swap tails at the first intersection to cancel all intersecting signed families. This proves M_q>=0.

Moreover M_l>=1: send path a north to height k-a+1 and then east to x=a-1. These paths are feasible by k>=h(nu), their vertical lines are strictly increasing, and their horizontal levels strictly decreasing. Thus D_k(x)>0 for 0<x<1, including the empty determinant convention D=1. If k>h(nu), the same construction at height k-a and endpoint a proves M_0>=1.

## 3. Exact determinant derivative

Use the Kreweras determinant convention in [A36](non-nw-residue-review-agent36.md). Expansion in the first column gives

    Omega_sigma(t)=F_r(t) Omega_B(t)-J(t),   F_r=binom(t+r-1,r),

because its first two entries are F_r and 1 and all lower entries vanish. The J determinant has l+1 columns q=0,...,l; first row binom(t+r+c-1,r+c+1+q), and lower rows binom(t+nu_a-1,nu_a-a+q).

If r=k+1>=H_B, the whole first row of J vanishes at t=-k, and F_r(-k)=0. The derivative of binom(t+r+c-1,r+c+1+q) there is

    (-1)^(k+q+1) integral_0^1 x^(k+q+1)(1-x)^c dx.

This is the product derivative at its single zero, written as a beta integral. For the lower rows pull the signs (-1)^(nu_a-a+q) from the negative-upper binomials. The column signs cancel the sum of the a-indices; the first row and the subtraction of J leave the overall sign (-1)^(k+m). Consequently, with S_B(k)=Omega_B^strict(k) the strict order polynomial,

    (-1)^(N-1) Omega_sigma'(-k) = S_B(k)/r + (-1)^(c+1) I,
    I=integral_0^1 x^(k+1)(1-x)^c D_k(x) dx >0.             (1)

Here F_r'(-k)=(-1)^k/r and reciprocity gives the first term. If r=H_B then S_B(k)=0, proving the claimed tie obstruction (and the correct sign for odd c). If r>H_B and c is odd both terms are positive. The even c strictly longest case needs the quantitative bound in section 4.

If instead k=c>=h(nu) and r<=c, the first row of both J and the straight B determinant vanishes. The latter has first row binom(t+c,c+1+q), derivative (-1)^(c+q)/(c+1+q). The same sign extraction gives

    Omega_sigma'(-c)=(-1)^(c+m) [(-1)^r binom(c,r) I0+I1],
    I0=integral_0^1 x^c D_c(x) dx,
    I1=integral_0^1 x^(c+1)(1-x)^(r-1) D_c(x) dx.

As 0<I1<I0 and binom(c,r)>=1, this has precisely the required sign. The tie r=c+1 is already included in (1).

## 4. A nonintersecting-path injection gives the strict-top margin

Assume k>=c+1 and k>h(nu). We prove

    M_q <= binom(c+q,q) M_0.                                 (2)

In an ordered family counted by M_q, change the last north step of each of the first q paths into an east step, translating that step's entire suffix by (1,-1). These north steps exist since their old endpoint is e_a=a-1 and k>nu_a+a-1. The new family has endpoints e_a=a, hence is counted by M_0.

It is still disjoint. At a common diagonal level, the original adjacent x-gap is at least one. The only possible danger occurs if the left path has already been shifted and the right has not. The left path then has only east steps remaining. If both are affected, the right path still has a north step remaining, so the current gap equals its terminal gap 1 plus the number of remaining right north steps, and is at least 2. If the right path is unaffected (the boundary a=q), the terminal gap is already 2. Thus the shift never closes a gap.

Encode each changed step by its x-coordinate p_a in the original path, immediately before the last north step. The new path contains the switched east step on its terminal horizontal level y=k-a, and p_a recovers its diagonal level and the entire inverse translation. These p_a are strictly increasing: for adjacent affected paths, the old left switch vertex lies on y=k-a, exactly the level of the old right path's terminal horizontal run, which begins at p_(a+1) and ends at x=a. If p_a>=p_(a+1), the two old paths would meet since p_a<=a-1. Also a-nu_a<=p_a<=a-1, so all p_a are in [-c,q-1]. There are binom(c+q,q) possible increasing q-tuples in that interval, establishing the injection (2).

The strict determinant for B at k, after the same sign and difference transformations, has the C rows and one additional first row binom(k,c+1+q). Its path interpretation adds A_0=(-c-1,c+1), assigning it endpoint (0,k), with lower endpoints 1,...,l. The same inversion argument applies. Every M_0 family admits the additional path going north then east from A_0: its vertical line is strictly left of all lower starts, and its horizontal level k is above all lower endpoints. Hence S_B(k)>=M_0>0.

By (2) and the binomial series, for x in (0,1),

    D_k(x)<=M_0 sum_(q>=0) binom(c+q,q)(1-x)^q = M_0 x^(-c-1).
    I<=M_0 integral_0^1 x^(k-c)(1-x)^c dx
      = M_0 / [(k+1) binom(k,c)] < S_B(k)/(k+1).

The strict last inequality uses c>=1 and k>=c+1. Substitution in (1) proves the correct nonzero sign also for even c with strictly longest top chain.

## 5. Exact diagnostics and limits

[Python checker](../sims/ErodedTie16.py) evaluates every row-differentiated Kreweras determinant over Fraction, independently evaluates the beta/minor formulas, and enumerates actual small path families and injection codes. Run python ErodedTie16.py 5:

    {'derivatives': 2515, 'wrong_sign': 149, 'enumerated_path_families': 6527}

[Lean scalar core](../sims/ErodedTie16.lean) checks eight declarations, no sorry, Lean 4.36.0-rc2 with --trust=0 -DwarningAsError=true, standard axioms only. It checks the dangerous-gap calculation, preservation of strict separation, switch-order implication, inverse uniqueness and coordinate range; the path involution, determinant and integral identities are analytic. The parity theorem is all-order, not a finite inference. The full integer upper cap is proved for the lower two-cell row in [the three-row theorem](sharp-three-row-erosion-agent16.md); arbitrary lower straight diagrams still require upper constructions, and the strictly lower-dominant endpoint case was not claimed. No new original problem count.
