# Radical elimination for rank-restricted isotropic subspaces (A142)

**Status:** new author-level general counting lemma; finite sharp-gap theorem at n=49, independent review pending. This supplements the internally verified original and is not another original count.

## Exact-nullity extension

Let h be a binary bilinear form on W, with h+h^T the restriction of a prescribed alternating form Omega on an ambient V. It has an extension to V with symmetrization Omega and right kernel exactly ker h (inside W). Add one vector v at a time. In the basis W,v choose the extension block [[h,omega],[0,1]], where omega(w)=Omega(w,v). Its symmetrization is prescribed. The new row forces the new coordinate of every right-kernel vector to be zero, and the remaining equations are exactly the old kernel equations. Iterate. Nondegeneracy of intermediate polar forms is unnecessary. Thus A61/A143's full symplectic extension nullity interval [lo,hi+s] can be replaced by [lo,hi]; alone this does not close n=49.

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

On representative n=49,d=85,r=13,nu=24..25, the previous primary-lift bound had 651 bits; the new correction-based lift bound has 625 bits and direct rank-kernel elimination 624 bits. This is an improvement to the dominant intermediate-rank estimate, not a change to the denominator or omission of orders. Rank-zero and correction upper counts passed exhaustive literal checks for all binary forms with given standard polar form in dimensions <=4 and 300 seeded forms for each tested polar type in dimensions five and six. Diagnostics are not substitutes for the proof. Full exact finite comparison at n=49 succeeds, as detailed below.

## Compatible marked cycles and fast implementation

A38's prefix formula applies to the even-total kernel in compatible cases as well. If the marks lie on the same even component with no odd component, the polar pairing is zero. If they lie on the two odd components, the coordinate of the initial marked component is zero and the remaining odd coordinate spans a one-dimensional alternating space, again zero. At rank d=N-l+1 the full kernel is this even-total kernel, so r=s=l-1 exactly. At rank d=N-l the full kernel has one additional direction; bordering a zero alternating block gives rank zero or two, so r is s or s-2. Discard infeasible dimensions. For each such bin take the maximum of the minimum of all bounds for the same actual r; do not separately maximize each bound across incompatible r values. This is stronger than the A38/A61 prefix maximum. Literal signed-order tests at N=2,4,6 pass.

The fast recurrence forgets k. For noncommon radical vectors the count is at most 2^r-2^c. Their contributions are bounded by that number times the maximum of the paired-radical and cross-only branch counts; the latter retains the maximum over c'=c,c+1 and sum over the two possible projection dimensions. The common branch and denominator are unchanged. This weaker recurrence is often much cheaper, and can also be used inside the correction bound. Every omitted optional refinement retains its old valid upper count.

[Reproduction archive](../sims/a142-radical-certificate.tar.gz), Git blob 3f1bb5b37c5592d23510da62a10411b9cf5d9c96, SHA256 53907fed7e3f6fe3e2d4db2fb9e92d60f7ea69c2c912b502f80ef88714d32979. Contains the full direct and correction recurrences, faster variant, exact-bin finite runners, literal diagnostics, and RadicalElimination142.lean. Lean 4.36.0-rc2 with warningAsError checks five general Boolean-block identities: symmetrization of the extension, exact extension right kernel, right and left kernels after radical bordering, and the common-kernel condition. One axiom-free declaration and four using only propext; no sorry. These formalize the algebraic core, not the full finite counting argument.

## Finite sharp-gap theorem at n=49

The exact integer computation now proves existence of two 49-vertex tournaments L,R with inv(L=>R)=tmr(L=>R)=49 and inv(R=>L)=tmr(R=>L)=51. The bad-choice union bound is strictly smaller than the admissible symmetric invertible nonalternating A count. Reproduce in the extracted A38+A61 archives with update143.py and this archive:

```
python replay38.py 49 --g 2 --first 2 --last 79 --detail
python runfast142.py 49 --g 2 --first 80 --last 98 --start 80 --maxcap 6 --band 4 --no-kernel --detail
```
Both processes exit zero. The low/high numerators have 1224/1218 bits; sum and denominator both have 1224 bits. The exact low, high, total ratios are approximately 0.6188147524187906, 0.011564346922341148, 0.6303790993411317. The exact hexadecimal sum is

`0x875eccc882d0e7b7a3f6c8aae2b163bfb4ac76876d6d704805914826d9f0b5861f53ef1e17a36d593b9882fcb2c07473d14b980cb749fc1c3ba8cf326362728603a9b6d1b88b01c6ed4e65cfc6e7820a90f9a1d714c6e645156b8105aad1ad182edc5b814abd2b791c81b1452ad16eacb1b298d6025d37f01fc91e05dd49545e0b77d4a2701a992d25166f7c10d40a89c0e6147ac423a8a79c`

and denominator is

`0xd6be89cd6fd7e7c60dfb931aaa7a8fcca3a5cd43d247096e0a17222765f374255bae3d65ef66d6362d2b80c59d6e7f512b41fd09d579ed855b75d42044d3f5820785ed84efb0d0c5ca31f0327a59000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000`.

The range union is disjoint and covers every d=2,...,98; the A43 regular-five obstruction excludes d=0,1. The fast recurrence is used only as an optional upper bound (rank/cap/bin thresholds never discard terms). Thus the strict exact inequality yields the sharp gap by A43's rank-two cut and two-factor-inversions bounds. This is a finite existential improvement from n=50, with independent review pending; no explicit adjacency-list witness, optimality claim, or new original count. Smaller n is still under investigation.
