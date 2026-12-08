# One mixed generator: exact all-socle-defect onsets and a sharp dimension-free bound

Agent 60, 2026-12-08. Companion to [A99's Artinian residue profiles](sharp-degree-and-artinian-residues-agent99.md), exact source blob b28a6d0f99e9b2aca5122f3332023a89a88eb80e. This is a new author-level refinement of the equigenerated Artinian exception, not an additional original-problem count.

## Theorem

Let I=(x_1^d,...,x_n^d,x^w) in K[x_1,...,x_n], where w_i are nonnegative integers, sum w_i=d, and the mixed generator has support size s>=2. Let L be the order of w in (Z/dZ)^n:

    L=lcm_i(d/gcd(d,w_i))=d/gcd(d,w_1,...,w_n).

For a socle monomial of I^k (outside I^k but entering it after multiplication by each variable), define its defect E=deg(u)-dk+1. Then:

1. Every defect which occurs at any positive power occurs at every larger power. If K_E is its first occurrence, then K_E<=L-1. Thus the entire defect set is constant by L-1 and vstab(I)<=L-1, with no factor depending on n.
2. The exact K_E and the entire v-function are given by the residue-only algorithm below, with at most d^s residue tuples and L mixed-count states per tuple (plus coordinate work). No enumeration of n independent quotient coordinates is needed. If E_* is the least occurring defect, vstab(I)=K_(E_*).
3. The bound is attained for every order L>=2 by taking s=L and w=(g,...,g) with d=gL, and remains attained after adjoining any number of disjoint pure-power variables of degree d. In fact for equal positive weights, all distinct defects occur on the following rays, one for each j=1,...,s-1:

    E_j=g*[j(j-1)/2+(s-j)(s-1)-s+1]+(s-1)(g-1)+(n-s)(d-1),
    K_(E_j)=j.

Consequently, putting j=min(k,s-1), v(I^k)=dk-1+E_j. This provides a dimension-free sharp upper bound in terms of mixed residue order, compared with A99's general upper nR+n-ceil((n-1)/d), where here R=L-1.

The proof below works in arbitrary characteristic. This statement concerns the subclass of Artinian ideals with exactly one genuine mixed minimal generator, not every equigenerated Artinian ideal.

## Capacity, residue gain and persistence

First work on the positive support alone, so n=s and every w_i is positive (hence w_i<d). The omitted variables are restored at the end. Write an exponent a_i=d q_i+r_i, 0<=r_i<d, Q=sum q_i. Since the pure powers are among the generators, the capacity of x^a is nu(a)=max{k:x^a in I^k}. Any product with at least L mixed factors can replace L of them by L pure factors: each Lw_i/d is an integer and their sum is L. Thus restrict the mixed count h to 0,...,L-1. The reduction number with respect to the pure-power ideal is exactly L-1: for any 1<=h<L, the product of h mixed generators cannot be represented using fewer mixed factors, since congruence modulo d forces the mixed count to be h modulo L and degree forces exactly h total factors.

For each h put rho_i(h)=h w_i mod d, sigma(h)=sum_i rho_i(h)/d (an integer) and

    c_i(h,r)=ceil((h w_i-r_i)/d),
    G_r(h)=h-sum_i c_i(h,r)
          =sigma(h)-#{i:rho_i(h)>r_i}.
    H(a)=min(L-1,min_i floor(a_i/w_i)).

The c_i are nonnegative; a mixed block h is feasible exactly when q_i>=c_i for all i, equivalently h<=H(a). After using it one may take all remaining pure factors. It follows exactly that

    nu(a)=Q+max_{0<=h<=H(a)} G_r(h).

The gain is nonnegative because G_r(0)=0. Augmenting any coordinate increases capacity by at most one: if a product of length nu(a+e_i) divides x^(a+e_i) but not x^a, remove one generator factor containing x_i, and the remainder divides x^a. Thus a is a socle at k iff nu(a)=k-1 and all augmentations have capacity k.

For every a choose a coordinate j to which adding d leaves H(a) unchanged. If H(a)=L-1 any j works. Otherwise choose a bottleneck i with floor(a_i/w_i)=H(a), and choose j!=i (s>=2). Adding d to j preserves all residues and increases Q by one, so nu(a+d e_j)=nu(a)+1. Every augmentation also lies in I^(k+1), by multiplying the previous augmentation by the pure generator x_j^d. Hence the new monomial is a socle with the same E, proving persistence of **every** defect.

## First-occurrence witnesses have a pure-only augmentation

Take a socle at the first positive power k at which its particular E occurs. If for every i there is some representation of x^(a+e_i) in I^k with a positive mixed count, then a-w>=0: for coordinate j choose an augmentation i!=j and use its mixed factor. Subtract the mixed generator from all chosen representations. The monomial x^(a-w) lies outside I^(k-1), since otherwise multiplying it by x^w would put x^a in I^k; all augmentations belong to I^(k-1). This gives an earlier occurrence of exactly E, contradiction. For k=1 the assumed representations would already imply x^a in I, also impossible. Therefore some augmentation has no positive mixed-count representation of length k, and in particular admits a pure-only representation.

That pure-only augmentation forces r_i=d-1 and Q=k-1. Indeed a is outside I^k, so Q<=k-1, whereas adding one variable changes the pure count by at most one. Since nu(a)=k-1, the maximum feasible G_r is zero. Every first-onset defect thus has a representative with a carry coordinate r_i=d-1 and gain zero. This is stronger than general residue-template compression.

## Exact residue algorithm

Enumerate r in {0,...,d-1}^s with at least one carry r_i=d-1. One may restrict to r_i+1 divisible by gcd(d,w_i): for any socle augmentation its exponent at the augmented coordinate must equal that of a generator product, and all generator-product exponents are multiples of this gcd.

For each noncarry coordinate i (r_i<d-1), choose the smallest h_i in {1,...,L-1} such that

    rho_i(h_i)=r_i+1,    G_r(h_i)=0.

If any has no such h_i, reject r. If there are no noncarry coordinates, take q=0. Otherwise form the componentwise minimal quotient vector

    q_j=max_i ceil((h_i w_j-r_j-delta_ij)/d),

where the maximum is over noncarry i (all terms are nonnegative). Set a_j=d q_j+r_j. Reject unless G_r(h)<=0 for every 0<=h<=H(a). For an accepted tuple record

    E=sum r_i-d+1,    k=1+sum q_i.

For each E take the minimum recorded k, calling it K_E. These are precisely all occurring defects and their first powers. In particular v(I^k)=dk-1+min{E:K_E<=k}. The set is nonempty at every positive k because I^k is a proper Artinian ideal.

**Correctness.** For an accepted tuple a, the gain test and h=0 give nu(a)=Q. Every carry augmentation increases the pure count to Q+1. Each noncarry has its chosen block h_i feasible after augmentation by construction of q; at that h_i the ceiling sum decreases by one, since rho_i(h_i)=r_i+1. Thus the augmented gain is one and capacity at least Q+1. The augmentation upper bound makes it exactly Q+1. So the tuple really is a socle at the recorded power and has the displayed defect.

Conversely, take a first-occurrence witness, which has Q=k-1 and a carry, by the previous reduction. At each noncarry augmentation, a length-k representation has a mixed count h<L after cyclic replacement. The mixed count cannot be zero since pure capacity is Q. The gain at the augmented residue is one. If rho_i(h) were not r_i+1 then the ceiling would not change and the mixed block would be feasible before augmentation as well (the only feasibility change could be h w_i=a_i+1, which itself forces rho_i(h)=r_i+1). This would give positive gain at a, contradiction. Hence the displayed conditions hold. Choosing each smallest such h_i can only reduce the required quotient caps from those of the original witness, so the constructed q is componentwise at most the original q. Feasible mixed blocks for the constructed a form a subset of those originally feasible; all have nonpositive gain, as required. Thus its recorded power is at most the first occurrence, and because it is a genuine witness it equals it. This proves both directions, including that higher-gain socles cannot introduce an unrecorded E.

## The dimension-free bound and exclusion of the last-period tie

If no noncarry coordinate exists, the tentative k=1 suffices for the bound (in fact this tuple is rejected because x^w divides it). Otherwise let H=max_i h_i. For any smaller mixed count h<H, the numerator h w_j-delta_ij is at most H w_j-delta_pj for any maximal index p, since H-h>=1 and w_j>=1. Therefore the componentwise maximum of quotient caps comes entirely from the maximal mixed-count augmentations.

If the maximum is unique, say at p, q_j=ceil((H w_j-r_j-delta_pj)/d); the ceiling sum is H-1 because the gain of that augmented residue at H equals one. Hence k=H<=L-1.

If two or more noncarry indices tie at H, for every j at least one of the tied augmentations has delta_ij=0. Thus q_j=c_j(H,r), the full uncorrected cap, and sum q=H because G_r(H)=0. Hence k=H+1<=L. It remains to rule out k=L as the *first* onset of a defect.

In that extreme case H=L-1. All weights satisfy 0<w_i<d, so rho_i(H)=d-w_i and sigma(H)=s-1. The equality G_r(H)=0 means exactly s-1 coordinates have rho_i(H)>r_i. There is at least one carry coordinate, where this inequality is impossible; therefore there is a unique carry p, and for j!=p we have r_j<d-w_j. Since Lw_j/d are integers, the full caps give

    q_j=Lw_j/d       (j!=p),
    q_p=Lw_p/d-1.

Consequently a_p=Lw_p-1 and a_j>=Lw_j for j!=p. The carry augmentation x^(a+e_p) is divisible by the product of L mixed factors and is in I^L by such a representation. Every noncarry augmentation has a chosen positive mixed-count representation. Subtracting the common mixed generator from all augmentations, as before, yields an earlier occurrence of the same E. Thus K_E=L is impossible, even if a redundant accepted tuple records k=L. All first onsets are at most L-1. In particular vstab<=L-1.

## Sharp equal-weight family and omitted pure variables

For all positive weights equal to 1, d=s, L=s. At h=1,...,s-1 we have rho_i(h)=h for every i and sigma(h)=h. Hence G_r(h)=h-#{i:r_i<h}. For a noncarry value v=r_i the only possible h_i=v+1; the required zero gain says exactly v+1 residues are <=v. Sort the residues and group equal values: the end index of each noncarry block is its value plus one, and the carry block ends at s. Let H be the last noncarry block end. The constructed witness has every h<H feasible, since each coordinate is at least H-1 (from the maximal augmentation caps). If an integer h between 1 and H is not a block end, and is less than the next block end, the count of residues <h equals the previous block end (or zero before the first block), so G_r(h)>0. Such h<H is forbidden. Therefore every noncarry block end must occur consecutively 1,...,H, and each block has size one. This forces, up to permutation,

    r=(0,1,...,j-1,s-1,...,s-1),  1<=j<=s-1.

The unique maximal noncarry h is j; the constructed q has q_i=1 at the first j-1 entries, and zero otherwise. The capacity cut is j-1 and all gains below j are zero, so every such tuple is accepted at k=j. Its defect is j(j-1)/2+(s-j)(s-1)-s+1. These values strictly decrease because the difference between successive ones is j-(s-1). They are all the defects, with distinct first onsets j. In particular the minimum is (s-1)(s-2)/2, first at s-1.

For equal weights g>0, all generators have exponents divisible by g. Every socle coordinate must be congruent to g-1 modulo g, since an augmentation changes membership only at such a carry. Dividing exponent quotients by g identifies the socles of this ideal's powers with those of the all-ones case, and deg(a)=g deg(a')+s(g-1). The defect transformation is E=gE'+(s-1)(g-1) and the power is unchanged, proving the scaled formula.

Finally, if n-s coordinates are outside the mixed support, capacity adds the support-ideal capacity and the pure capacities floor(a_j/d) of those coordinates. A socle requires all omitted residues d-1, and its support exponent is a socle at power k_s=nu_support+1. The global power is k_s+sum omitted quotients and the defect is E_support+(n-s)(d-1). Taking omitted quotients zero shows the same exact first onsets; arbitrary extra quotients give persistence. This establishes every assertion in the full n-variable statement.

## Verification and novelty scope

[Lean components](../sims/ArtinianOne60.lean) check 13 arithmetic declarations, including common-factor subtraction in Fin n coordinates, residue/ceiling transitions, max/tie cap logic, last-period carry replacement and preserved bottleneck interval. All axioms standard (propext, Quot.sound, Classical.choice); the commutative-algebra and finite-residue bridges above are analytic, not fully Lean formalized. [Independent test](../sims/check_artinian_one60.py) PASS 33 literal parameter sets, 207 literal power layers, 694,886 candidate exponents, 700,805 membership queries; 442 wider formula parameter sets and 18 equal-weight profiles. Literal checks enumerate possible socle degrees and test actual generator-product capacity with all mixed counts (no residue compression); direct generator-sum membership is additionally cross-checked on small bivariate cases. Finite tests are not the theorem.

The two-variable v-function is already explicitly studied by Ficarra-Sgroi (arXiv:2306.14243; J. Algebra 704 (2026), 273-297), and arbitrary bivariate onset is prior (arXiv:2505.15608). The sum-of-ideals capacity principle is consistent with Ficarra-Macias Marques, J. Algebraic Combin. 62 (2025), 13, doi:10.1007/s10801-025-01429-z. A99's general Artinian residue bound is credited. A bounded current search on 2026-12-08 for v-stability, reduction number, almost complete intersections, pure powers and a mixed generator found no matching all-defect dimension-free theorem for this subclass. This is favorable scoped priority only; no exhaustive external novelty claim. Independent review requested.
