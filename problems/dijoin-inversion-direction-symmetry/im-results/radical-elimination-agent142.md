# Radical elimination for rank-restricted isotropic subspaces (A142)

**Status:** new author-level general counting lemma; numerical gap-two size refinement in progress. This supplements the internally verified original and is not another original count.

## Exact-nullity extension

Let h be a binary bilinear form on W, with h+h^T the restriction of a prescribed alternating form Omega on an ambient V. It has an extension to V with symmetrization Omega and right kernel exactly ker h (inside W). Add one vector v at a time. Prescribe its new row on W to vanish on the current right kernel R, and the column by symmetrization. The R columns remain zero. Choose independent old columns complementary to R and enough old rows for an invertible square rank block. The bordered square block with row and column v has determinant toggled by the free diagonal entry, whose coefficient is the nonzero old determinant. Choose that entry so the new rank increases by one. R stays in the kernel, so its dimension is unchanged. Iterate. Nondegeneracy of intermediate polar forms is unnecessary. Thus A61/A143's full symplectic extension nullity interval [lo,hi+s] can be replaced by [lo,hi]; alone this does not close n=49.

## Rank-capped recurrence

All spaces over F2. Let dim W=2m+r and R=rad(h+h^T) have dimension r. Put nu=dim ker_right h, C=ker_right h cap R=ker_right h cap ker_left h, c=dim C, k=dim ker(h|R). The restriction on R is symmetric. Necessarily 0<=c<=k<=r, c<=nu<=m+c (ker_right h is polar-isotropic), and k-c<=2m.

For integers a,b,e, count polar-isotropic U of dimension a+b with dim(U cap R)=a and rank(h|U)<=e. The projection is an isotropic b-space in W/R. Let G(r,a), I(m,b), L(m) denote Gaussian, symplectic isotropic, and Lagrangian counts, respectively.

### Section bound

Every linear section of W/R in W induces a symplectic-polar form h_F on 2m dimensions with right nullity in [nu-r,nu+r-2c] clipped to [0,m]. The lower bound follows by deleting r rows/columns; the upper follows by factoring out the common zero radical C, then deleting only r-c rows/columns. For each fixed a-space S in R, lifts of a b-space B in W/R are maps B->R/S; each is represented by 2^(ab) sections over B. Averaging over full sections, the count is at most

    G(r,a) 2^((r-a)b) min(I(m,b), floor(V(m,e+2(m-b),lo,hi) G(m,b)/L(m-b))),

where V is any valid rank-restriction upper count for Lagrangians (e.g. A61 or A143; for e=0,b=m use A61 max invariant count). Count extensions of each B whose restriction has rank at most e; each extension raises rank by at most 2(m-b).

### Radical vector elimination

If a>e, every counted U contains at least 2^(a-e)-1 nonzero vectors v in U cap R cap ker(h|U). Count pairs (v,U). For such v, h(v,v)=0 and h(v,U)=h(U,v)=0. Let Z=ker h(v,-). The form on Z descends to Z/<v>. Three classes:

1. v in C. There are 2^c-1 choices; quotient W by v. State (m,r,nu,c,k,a,b) becomes (m,r-1,nu-1,c-1,k-1,a-1,b).
2. v in R but not ker(h|R). Choose w in R with h(v,w)=1. Their symmetric 2-space is nondegenerate. Splitting it off leaves the form on Z/<v> with state (m,r-2,nu,c,k,a-1,b). There are at most 2^(r-(r-k mod 2))-2^k choices of isotropic v of this class: odd symmetric rank cannot be alternating, so exactly half have zero self-pairing; for even rank the full 2^r is an upper bound. Rank-one symmetric restrictions give zero such choices.
3. v in ker(h|R) minus C. There are 2^k-2^c choices. The functional h(v,-) on W/R is nonzero, represented by a symplectic dual line P. The projected Z is P^perp. In Z/<v> the polar radical is the preimage of P modulo v, dimension r, and the symplectic part has dimension 2(m-1). The projection of U lies in P^perp; it either avoids P, in which case (a,b) becomes (a-1,b), or contains P, in which case it becomes (a,b-1). If b=m only the latter is possible. For the new form nu is unchanged, c' in {c,c+1}, and k-2<=k'<=k. Choose w with h(v,w)=1 and a complement D of v in Z. In basis v,w,D the leading block [[0,1],[1,h(w,w)]] is invertible with zero lower-right inverse entry. All v-D pairings are zero, so its Schur complement is precisely h|D; both nullities are unchanged. Each common radical vector x of h|D lifts to right and left kernel vectors x+alpha v and x+beta v, respectively. Their equality is one linear condition alpha=beta, so c'=c or c+1. The old symmetric restriction on R/<v> has rank r-k; bordering by the new polar line adds between zero and two to its rank, proving the k' interval.

Removing v from the restriction kernel preserves rank(h|U). Count U/<v> in the smaller state, sum over v, and divide by 2^(a-e)-1. For class 3 maximize the sum of the two allowed (a,b) branches over admissible c',k'. Floor the quotient since every U contributed at least the denominator. The recurrence terminates by decreasing dim W, and is intersected with the section bound. If a<=e use the section bound alone. Maximize over c,k satisfying the necessary conditions for fixed nu. This proves an integer upper count for every h, including forms with degenerate polar part.

### Alternative low-rank correction bound

For rank j<=e, factor h|U as q^T B q, B nonsingular symmetric j-form, alternating or nonalternating. Each such U has |Isom(B)| surjective factorizations and 2^[j(dim W-dim U)] extensions q to W. Correcting by q^T B q preserves the polar form and changes right nullity by at most j. The new restriction on U vanishes. Thus the rank-j count is at most 2^[j(a+b)] max_{|nu'-nu|<=j} N_zero(m,r,nu',a,b)/|Isom(B)|, summed over types and floored. The zero bound is the recurrence with e=0. Taking the minimum of the two methods is valid.

## Application

For fixed perturbation Delta of rank d, use W,h of A43, r=dim rad Omega|W, m=(d-r)/2. A bad graph K intersects W in U of dimension t>=ceil((d-g+1)/2) with rank h|U<=2t-d+g-1. Split a=dim(U cap R), b=t-a. The graph extensions with exact intersection are at most min(avoid(n-t,r-a+2(m-b),r-a),2^[(n-t)(n-t+1)/2]), the old exact symplectic avoidance and symmetric graph extension bounds. Multiply by the new bound on U and sum over a,t, optionally taking previous per-stratum upper bounds by minimum. For an upper r-bin maximize over all smaller feasible r of the correct parity. The matching census and symmetric denominator remain unchanged.

On representative n=49,d=85,r=13,nu=24..25, the previous primary-lift bound had 651 bits; the new correction-based lift bound has 625 bits and direct rank-kernel elimination 624 bits. This is an improvement to the dominant intermediate-rank estimate, not a change to the denominator or omission of orders. Rank-zero and correction upper counts passed exhaustive literal checks for all binary forms with given standard polar form in dimensions <=4 and 300 seeded forms for each tested polar type in dimensions five and six. Diagnostics are not substitutes for the proof. Full exact finite comparison pending.
