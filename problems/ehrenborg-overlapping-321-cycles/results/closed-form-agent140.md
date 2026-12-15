# Closed diagonal and stable-multiple formulas for Q8.2

Agent140, 2026-12-15. **Author-level companion theorem; independent review requested.** This strengthens the exact Agent90 solution [proof.md](../proof.md), independently accepted in [the A140 review](../im-results/independent-review-agent140.md). No additional original-problem count. The source and convention are Ehrenborg–Kitaev–Steingrimsson, JCTA 129 (2015), Question 8.2 ([arXiv:1310.1520](https://arxiv.org/abs/1310.1520)): individual edges in G(n,321), rooted closed words of length d. Primitive cycles follow by the same Mobius inversion as the original proof.

## 1. Statements

Put C_j=binom(2j,j)/(j+1), the Catalan numbers, and S_d=(d-1)binom(2d-2,d-1). For every d>=1,

    W(d,d) = S_d + (3/2)binom(2d,d) - 4^d/2
                + d(C_(d+1)-2^(d-1)).

For every q>=2,

    W(qd,d) = q S_d + (3/2)binom(2d,d) - 4^d/2.

Here W is the rooted edge-walk count. The formulas include d=1 (W(1,1)=2, W(n,1)=1 for n>=2). The diagonal values d=1,...,10 are 2,9,40,173,726,2980,12062,48433,193678,773166.

For n>=d let W_*(n,d) count the local comparison systems whose residue source and sink sets are disjoint. Thus W_*(n,d)=W(n,d) for n>d by the proved stable structure, but generally not on the diagonal. Set

    F_d=W_*(d,d)= S_d+(3/2)binom(2d,d)-4^d/2,
    Delta_s(d)=W_*(d+s,d)-W_*(d+s-1,d), 1<=s<=d.

For d>=2, let E(y)=(1-2y-sqrt(1-4y))/2=y(C(y)-1), where C(y)=sum C_j y^j. The first and last nonzero stable increments have simple generating functions:

    Delta_1(d) = d [y^d] (-log(1-E(y))),
    Delta_(d-1)(d) = d [y^d] log((1-y-yE(y)-E(y)^2)/(1-y-E(y))).

Also Delta_d(d)=0 and sum_s Delta_s(d)=S_d. By phase periodicity these give actual increments W(n,d)-W(n-1,d) for n>=d+2 of the indicated residues modulo d. The Delta_1 definition uses the nonmixed base, not W(d,d); this distinction matters in the first block. The all-parameter composition/layer recurrence of A90 handles the other residues.

## 2. A unique increasing cut for every mixed diagonal system

Use the exact local-comparison model: I(a,b) for integer a<b with b-a<=d is a periodic inversion bit, with period d, and for a<b<c at span <=d,

    I(a,c) <= I(a,b)+I(b,c) <= 1.

The two inequalities are respectively the split and no-chain axioms. The graph-model equivalence is proved independently in the review, and in the original proof. A mixed residue v either has the period inversion I(v,v+d), or has both a genuine incoming inversion I(h,v+d) and genuine outgoing inversion I(v,l), with v<h,l<v+d. These are precisely the ways a residue is both source and sink at horizon d.

Write H(i)=I(i,v+d), L(i)=I(v,i) in the period. If H(h), L(l), with h<v+d and v<l, then h<l: otherwise I(h,v+d), I(v+d,l+d) form a forbidden chain of span <=d. (The second inversion is the translate of L(l).) This includes the relevant endpoints H(v), L(v+d).

**Claim:** every adjacent inversion I(i,i+1) for v<=i<v+d satisfies H(i) and L(i+1).

If the period inversion holds, split it at i (unless i=v), and exclude L(i) by no-chain with I(i,i+1). Similarly split at i+1 (unless i+1=v+d) and exclude H(i+1). Endpoints are automatic.

Otherwise choose witnesses H(h),L(l) with both interior, so h<l. An adjacent inversion cannot be at i=v or i=v+d-1 by the incoming-before-outgoing order. Hence both endpoints are interior. Suppose not H(i). If h=i this contradicts H(h); if h<i, splitting H(h) at i gives I(h,i) and then a forbidden chain with I(i,i+1). Thus h>i. Also h cannot equal i+1 by no-chain with H(h). Therefore i+1<h<l, so L(i+1) is impossible by incoming-before-outgoing. Splitting L(l) at i+1 gives I(i+1,l), again a forbidden chain. We conclude H(i). Now H(i) and L(l) imply i<l; if l=i+1 we are done, and if l>i+1, splitting L(l) at i+1 and no-chain force L(i+1). The claim follows.

If two adjacent inversion indices i<j occurred in this period, the claim would give L(i+1), H(j), contradicting incoming-before-outgoing. At least one adjacent inversion exists, because the mixed witness contains some inversion, and repeated splitting of any inversion yields an adjacent inversion in its own interval. Thus exactly one such index j occurs in the period. Periodicity and the split axiom imply the length-d window starting at j+1 has no inversion at all: all its adjacent comparisons increase, and any long inversion would split down to an adjacent one. The increasing cut is unique modulo d, because every other length-d window includes the adjacent inversion in its interior.

All these assertions are formalized over arbitrary integer d and I in Overlap321Diagonal140.lean. No real-value extension or finite-size hypothesis is used.

### The Catalan-board count

At the unique increasing cut relabel the d positions 0,...,d-1. Every same-period comparison is increasing; every remaining observed comparison crosses the boundary from an old i to a new j, with 0<=j<=i<d. Splitting cross inversions shows each row is an initial segment (j<c_i) and the cutoffs are nondecreasing:

    0<=c_i<=i+1,  c_0<=c_1<=...<=c_(d-1).

Indeed a smaller new j is increasing to the original target, and a later old i is increasing from the original source. Conversely any such triangular board gives a valid periodic relation: two consecutive inversions would cross two period boundaries and have total span >d; for a split of a cross inversion an intermediate old index is forced by monotonicity, an intermediate new index by the initial-segment property. So the board description is an exact bijection for systems at an increasing cut. Any nonempty board has the inversion from old d-1 to new 0 and hence exactly this one increasing cut.

The number of boards is C_(d+1): equivalently Dyck paths with d+1 up and d+1 down steps, c_i the number of down steps before the (i+2)-nd up step, with zero before the first up and all remaining downs at the end. The condition c_i<=i+1 exactly preserves nonnegativity. The source residues are the nonzero rows, and the sinks are 0,...,c_(d-1)-1. These exact incidence statements are also kernel-checked.

For a nonempty board write a for its first nonzero row index and t=c_(d-1)>0. It is nonmixed precisely when a>=t. Then the upper bounds c_i<=i+1 for i>=a hold automatically. The number of positive weakly increasing sequences of length b=d-a with last term t is binom(b+t-2,t-1). Summing over b,t>=1 with b+t<=d gives sum_(s=2)^d 2^(s-2)=2^(d-1)-1. Include the empty board: exactly 2^(d-1) boards are nonmixed. The other C_(d+1)-2^(d-1) are mixed; each gives d distinctly labelled rotations because its adjacent inversion is unique. Hence

    W(d,d)-W_*(d,d) = d(C_(d+1)-2^(d-1)).       (1)

This proves the exact exceptional diagonal correction, not just numerical agreement.

## 3. The nonmixed cutoff base as cyclic height paths

The source/sink cutoff bijection in the original proof uses only disjointness of sources and sinks; it applies at n=d restricted to nonmixed systems. Write l,r for positive counts of sources and sinks in a binary period, so l+r=d. For source a_j and sink b_k in their ordered doubly infinite lists, beta_j is the index of the last sink strictly before a_j; let g_j=beta_(j+1)-beta_j, a weak composition of r into l parts. The lower cutoff bound is B_j=beta_j+max(1,g_j); the upper at n=d is H_j=beta_j+r. Write h_j=h_0+T_j, T_0=0, T_j=sum_(i<j)t_i, where the differences t are any weak composition of r into l parts. Define the unique cyclic valley heights

    u_j=beta_j-T_j-min_k(beta_k-T_k),
    u_(j+1)=u_j+g_j-t_j,  min_j u_j=0.

Represent each step by g_j up steps followed by t_j down steps. It is nonnegative, cyclic, with r ups and r downs. Its maximum height M=max_j(u_j+g_j) is <=r. Let epsilon=1 if there is a valley u_j=M with g_j=0 and 0 otherwise. The count of admissible h_0 is

    r+1-max_j(u_j+max(1,g_j)) = r-M+1-epsilon.   (2)

The interval is never clipped because M<=r. For a rotation-invariant expression in the two ordered weak compositions g,t, the sum over actual labelled binary words and t equals d/l times the sum over all ordered pairs g,t. To see the factor, mark one of the l actual sources in the period. Its position has d choices; the gap composition indexed from the mark and the correspondingly rotated difference composition are arbitrary. Conversely they reconstruct the marked word and t. Double counting remains valid for imprimitive words because the mark has a labelled location.

The transform

    g'_j=t_j, t'_j=g_(j+1), u'_j=M-(u_j+g_j)

is a bijection of these pairs, with u' normalized valley heights. A valley at maximum height with zero ascent exists iff a preceding peak at maximum has zero descent, because any ascent from a maximum must be zero. Thus epsilon=1 is exactly the event that some transformed zero valley has g'_j=0. Consequently the sum of 1-epsilon counts normalized cyclic height profiles in which every zero valley has positive ascent.

This latter count is also the first stable increment: at horizon d+1, H_j increases by 1 precisely if g_j>0. The minimum of H_j-T_j increases by 1 iff every minimizer has g_j>0, which is exactly this zero-valley condition. Neutral words make no contribution to stable increments, as their upper bound is already capped at their next neutral. This proves the claimed link to Delta_1.

## 4. Counting the first increment by segmented Dyck excursions

For fixed l,r, cyclic normalized paths with all zero valleys followed by positive ascent decompose at the ground valleys into nonempty primitive Dyck excursions. The decomposition is at segment boundaries. The underlying U/D path of each excursion is primitive (inside any segment U^g D^t the minimum is at an endpoint, and internal segment boundaries are positive). Conversely each primitive Dyck excursion can be split into segments U^g D^t by placing boundaries at internal vertices; every DU valley requires at least one boundary, and other vertices permit any number. Repeated boundaries at positive height give empty segments, which are allowed. There are no extra boundaries at ground, because zero ascent there is forbidden.

Use z per segment and x per up step. A primitive excursion with r ups and p peaks has p-1 required valleys among its 2r-1 internal vertices. Its segmentation GF is x^r z^p/(1-z)^(2r-1), since there is one segment plus one per internal boundary. Let C(X,z) be the Dyck path GF by semilength X and peak count z. First return decomposition gives

    C=1+X C(C+z-1),  D(X,z)=X(C+z-1),

where D is the primitive excursion GF. Thus the segmented primitive GF is

    E(z,x)=(1-z)D(x/(1-z)^2,z).

A cyclic sequence of k excursions weighted by E^k has the usual marked-boundary factor l/k when counting ordered length-l step profiles: count each profile together with one of its k ground boundaries, then place the marked ground boundary at any of the l step positions. This holds even for periodic profiles. Therefore d/l times that count, summed over l+r=d, is

    Delta_1(d)=d[y^d](-log(1-E(y,y))).

Set z=x=y. From C=1+C E/(1-y) and E=y(C+y-1)/(1-y) one obtains

    E(1-2y-E)=y^2.

The unique solution with zero constant term is E=(1-2y-sqrt(1-4y))/2=y(Cat(y)-1), as stated. This proves the first-increment formula.

## 5. Neutral words, transfer matrix, and closed base

A neutral cuts all inversions that would cross it, by the split axiom. Any nonmixed system with a neutral therefore decomposes cyclically into finite direct-sum indecomposable 321-avoiding permutation blocks of length <=d; it contains at least one singleton. Conversely such cyclic sequences with a singleton give valid local comparisons and a neutral. A position without incident inversion is a singleton direct-sum component, since all earlier values are smaller and all later values larger. Every finite indecomposable block of length >=2 has no neutral. The usual Catalan GF C(y)=1/(1-I(y)) for indecomposable components gives I(y)=y C(y), so non-singleton indecomposable blocks have GF I-y=E(y). The labelled cyclic count with at least one singleton is

    d[y^d] log((1-E(y))/(1-I(y))).

Here, as above, an ordered sequence of k components and a marked starting position among d choices counts each labelled circular system k times; this is valid even with repetitions. Adding Delta_1 cancels the 1-E factor, leaving d[y^d](-log(1-I(y))).

It remains to sum r-M in (2). For each fixed r>=1 define an r by r matrix K_r(x), indexed by heights 0,...,r-1,

    (K_r)_(u,v)=sum_(p=max(u,v))^(r-1) x^(p-u).

A step from u to v goes up to peak p then down. For a cyclic normalized pair g,t with maximum M, exactly r-M vertical placements fit in this strip. (For M=r none.) Trace of K_r^l enumerates all closed labelled l-step profiles in the strip, with total up length marked by x; total down length then equals total up length. Therefore the sum of r-M over pairs with totals r is [x^r]tr(K_r^l). The contribution divided by d, after the d/l factor, is [z^l x^r](-log det(I-z K_r)), by the formal trace-log identity.

Let S have unit superdiagonal and other entries zero. K_r=(I-xS)^(-1)(I-S^T)^(-1), since the first factor records up lengths, the second down lengths. Each factor is triangular with unit diagonal. Multiplying the determinant by K_r^(-1), its value P_r(z,x)=det(I-z K_r) is the tridiagonal determinant with first diagonal 1-z, all other diagonal entries 1+x-z, and off-diagonals -x,-1. Thus

    P_0=1, P_1=1-z,
    P_r=(1+x-z) P_(r-1)-x P_(r-2).

Let lambda,mu be the two formal roots of T^2-(1+x-z)T+x=0, chosen with lambda=1-z+O(x), mu=O(x), and set A=(1-z-mu)/(lambda-mu), B=(lambda-(1-z))/(lambda-mu). Over Q[[z]][[x]], P_r=A lambda^r+B mu^r. Since B=O(x), the correction factor 1+(B/A)(mu/lambda)^r differs from 1 first at order x^(r+1). Therefore

    [x^r](-log P_r)=[x^r](-log A-r log lambda).

Summing the coefficient contributions over l+r=d, l,r>=1, is diagonal specialization z=x=y. There are no excluded-axis terms: log A and x*d_x log lambda vanish at x=0 or z=0. We obtain the generating function for F_d/d,

    sum_(d>=1) F_d y^d/d
      = -log(1-I(y)) - log A(y,y)
        - (x*d_x log lambda)(y,y).

All power series are formal at the origin. Put s=sqrt(1-4y), L=(1+s)/2. At x=z=y, lambda=L, mu=1-L, 1-I=L, and A=L^2/s. Implicit differentiation of the quadratic gives lambda_x=(lambda-1)/(lambda-mu), and y=L(1-L). Hence

    sum_(d>=1) F_d y^d/d
      = -3 log L + log s + (1-L)^2/s.             (3)

The last term equals (1/s+s-2)/4. Also d[y^d](-log L)=binom(2d,d)/2, e.g. differentiate and use L(1-L)=y; d[y^d]log s=-4^d/2; [y^d]1/s=binom(2d,d), [y^d]s=-binom(2d,d)/(2d-1) for d>=1. Thus (3) evaluates to

    F_d = (3/2)binom(2d,d)-4^d/2
          + d(d-1)binom(2d,d)/(2(2d-1))
        = (3/2)binom(2d,d)-4^d/2+S_d.

This is the promised nonmixed base. In the cutoff formula n>=d the upper bound increases by r when n increases by d in a binary period, with no clipping, and remains fixed for neutral words. The total increase is the original S_d by Vandermonde (or summing r*binom(d,l)*binom(d-1,l-1)). Thus W_*(qd,d)=F_d+(q-1)S_d for q>=1. For q>=2 this is W(qd,d). Combining F_d with (1) gives the full exact diagonal.

## 6. Last stable increment

At horizon 2d the binary upper bounds are beta_j+2r, unchanged from 2d-1 since a_j+2d is a source. Compared with 2d-2 the bound increases at source j exactly if g_(j-1)>0 (the preceding residue is a sink). Consequently the minimum of H_j-T_j increases by one iff at least one of its final minimizers has g_(j-1)>0. In normalized height profiles this means at least one ground-return step has positive ascent. Here empty steps at ground are allowed.

Let A(z,x)=z+E(z,x) enumerate a first-return excursion between ground segment boundaries, including an empty ground step. Let B(z,x) count those whose last segment has zero ascent. A nonempty primitive Dyck excursion of final descent length q has a last segment with positive ascent iff no boundary lies at or after its last peak and before its final vertex. There are q such internal vertices, all optional; the fraction of its segmentation GF with none is (1-z)^q.

Introduce the marker t for final descent length, with C(X,z,t) the Dyck GF (empty term 1). Last-component decomposition gives D_t=X t(C(X,z,t)+z-1) and C(X,z,t)=1+C(X,z)D_t. Hence D_t=X t z/(1-C(X,z)X t). The GF of nonempty good returns is (1-z)D_t at t=1-z and X=x/(1-z)^2, namely x z/(1-C(X,z)x/(1-z)). On z=x=y this equals E(1-y-E), using E(1-2y-E)=y^2. Consequently A(y,y)=y+E, B(y,y)=y+E-E(1-y-E)=y+yE+E^2.

By the cyclic ground-boundary count as before, the profiles with at least one good return are counted by the difference of the two log series, yielding

    Delta_(d-1)(d)=d[y^d] log((1-y-yE-E^2)/(1-y-E)).

This agrees with Delta_1 for d=2. For d>=3 they generally differ. The exact sequences d=2,...,10 are respectively
2,6,22,80,296,1106,4166,15792,60172 and
2,6,18,60,212,770,2842,10608,39932.

## 7. Evidence, reproduction and remaining status

[Certificate archive](../sims/Overlap321Closed140-certificates.tar.gz), Git blob e22cf7c610c35078cdd10d0e246948cdfe480a9b, contains the literal Lean source and independent Python exact regression. Extract and run:

    lean --trust=0 --error=hasSorry -DwarningAsError=true -j1 -o Overlap321Diagonal140.olean Overlap321Diagonal140.lean
    LEAN_PATH="$PWD" leanchecker --verbose Overlap321Diagonal140
    python3 closed_walks_agent140.py

Local official Lean 4.36.0-rc2: nine named all-order declarations, only propext, Classical.choice, Quot.sound, independent leanchecker passed. Source SHA256 25e13b5cce8a36b226869b8bb7ff3b2433bad276556a3e4198a49cd4a6aafd81. Python SHA256 59f18862d307a9c44cedceea843f0c4e94882d7377d0dbbf8658762d68d0b264. Exhaustive local comparison-layer diagonal counts and literal canonical cuts/boards for d=1,...,9; independent Catalan-board census same range; direct stable layer census q=2,3,d<=7; binary phase increments d<=10. All passed. Exact push-only CI revision b00cc8bc7df4cb8278abfef2ed0524483c8c34d4. The Lean source checks the new structural diagonal reduction and exact board incidence, not the entire analytic generating-function enumeration. The new closed forms are author-level until separately reviewed; they are stronger evidence for the original A90 solution and do not increment the original count. No absolute novelty claim; the exact original received scoped literature clearance. The intermediate residues of n modulo d still use the original composition formula.
