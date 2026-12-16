# Unbounded sparse-hole C and a proportional inverse half-hull band

Agent 82, 2026-12-12, #4282. Author-level companion to [the AP-C theorem](prime-progression-C-agent82.md), [one-hole theorem](prime-one-hole-C-agent82.md), [central-band lemma](central-sumset-band-agent82.md) and [dense imperfect clique theorem](dense-imperfect-clique-agent82.md). No new original-resolution count. Independent review and external priority not established.

Let p>=29 be prime, m=(p+1)/2, B,C disjoint nonempty in C_p, A=B union C, S=A+B, b=|B|, c=|C|, s=|S|, u=p-s, d the ordinary minimum graph degree (distinct partners whose sum is outside S), and

    F(p)=max_{1<=e<=floor(m/3)} e(m-2e)/(p-2e).

**Theorem A (proportional inverse band).** If K>=0 is an integer, p>=210(K+2), u>=2d-1 and c>=2d-K, then bd/s<F(p).

**Theorem B (sparse holes).** Suppose C lies in a generating-step interval of length c+H, for some integer H>=0 with p>=7000H. Then bd/s<=F(p), with equality exactly the usual simultaneous affine images of interval clique witnesses. In particular every nonclique in this branch is strict. No fixed bound on H is required: the admissible number of holes grows linearly with p. This proof is entirely analytic; it requires no new finite census.

## 1. Inverse half-hull band

Suppose R=bd/s>=F(p)>=3p/70>1. We always have s<p (positive degree), s>=2b+c-1>=2b+d by CD, so

    b>3p/70, d>3p/35, s>=8R>=12p/35.

The third inequality follows from s^2>=(2b+d)^2>=8bd. If u>=2d-1 and s>2b+2d-1, then b+2d<=m; A41's short-B comparison for b<d or the usual monotone comparison for b>=d makes R<F(p). Otherwise ell=s-(2b+c-1)>=0 satisfies ell<=2d-c and a+ell=s-b+1<=m, as shown in [the one-hole manuscript](prime-one-hole-C-agent82.md). If an inverse theorem puts A in a progression of that length, the exact half-hull theorem applies.

For Theorem A, ell<=K. Vosper covers ell=0. For ell>=1 use Grynkiewicz, *The 3k-4 Theorem modulo a Prime: High Density for A+B*, [arXiv:2402.15028v1, Corollary 3.7](https://arxiv.org/pdf/2402.15028) (published in Mathematika 71 (2025), e70030): for two summands of sizes a>=b, an excess r defined by s=a+b+r, its hypothesis is satisfied when b>=9(r+3), p-s>=29(r+3). It supplies a common-difference progression containing the first summand with length at most a+r+1. Here r=ell-1. From p>=210(K+2), b>3p/70>=9(K+2) and u>=2d-1>6p/35-1>=36(K+2)-1>=29(K+2). Thus a+ell<=m and the half-hull theorem applies. Also d>18(K+2)>K+1, so c>=2d-K>d+1 and no equality clique is possible. This proves Theorem A.

## 2. Sparse-hole reduction and exact margins

For Theorem B shrink the chosen hull until its endpoints occur, and normalize to C subset [0,q] with 0,q occupied; now H=q+1-c may be smaller than the original H. H=0 is the AP-C theorem. Take H>=1 and p>=7000H, and suppose R>=F(p). Section 1 implies b>300H, d>600H. If C is a clique, then c=d+1>=2H+3, so the dense imperfect clique theorem proves the claim. Assume nonclique, hence t=q-d>=H+1.

If q>=m, the endpoint sum windows [1,q], [q,2q-1] modulo p have overlap 2q-p, so u>=p+2d-2q. CD gives s>=2b+q-H, hence q>=2b+2d-H, s+2H>=4b+2d and p+2H>=4b+3d (using u>=d). The polynomial product 39bd<=(4b+2d)(4b+3d) yields

    R<=(p+2H)/39*(1+2H/s)
     <=p/39*(1+2/7000)*(1+35/42000)<3p/70,

contradiction. Thus q<=m-1, and the same endpoint windows imply u>=2d-1 and |S intersect [1,2q-1]|<=2t.

Since p>=7000H>=210(30H+2), Theorem A with K=30H excludes c>=2d-30H. In the remaining branch,

    q=c+H-1<=2d-29H-2,
    d-t=2d-q>=29H+2.

The endpoint hole argument of the one-hole manuscript applies for arbitrary H: if B meets the interior hull, d<=floor(q/2)+H-1, impossible. Write l=min B=q+h_l, r=max B=p-h_r. At first h_l,h_r>=d-H. For h_l<=q, the number of good partners at q is at most h_l minus the holes in [0,h_l-1] plus the holes in [0,q-1-h_l]. Since h_l>=d-H>=q/2, the second hole set is contained in the first, so h_l>=d. Reflection gives h_r>=d. Thus all the AP-C packing arguments apply unchanged to the enclosing band, without assuming that C itself is an AP.

In particular, writing b0=m-2d and L=m-q-d=b0-t, the three pools are lower [q+d,m-1], middle [m,m+q-1], upper [m+q,p-d]. The middle occupancy is <=t by its restricted sumset band. If L<0, only the middle is available and b<=t. If L>=0, b<=b0<=4d (from p<35d/3). When both outer pools are occupied,

    b<=m-3d+t+2 if L>=q,
    b<=3t+1 if L<q.

These are precisely the prior symmetric and mixed Kneser-band conclusions.

## 3. Greedy cover: linear missing-site loss

Define clusters by the cyclic components of the *full* B+[0,q]; the exterior gap is nonempty since both margins are >=d. For cluster B_i, write W_i for integer hull length, b_i for occupancy, G_i=W_i-b_i, and J_i for the number of positions of its full translate interval absent from B_i+C.

**Cover lemma.** There is a subcollection of n_i points of B_i whose full [0,q] translates cover that same full interval, with

    (n_i-2)(q+2)<=2(W_i-1),     J_i<=H*n_i.

Start with min B_i. At each step select the furthest B_i point not more than q+1 ahead of the current selection, stopping at max B_i. Consecutive selections bridge the interval because all original consecutive gaps within this cluster are <=q+1. Any two-step jump is >=q+2: otherwise the second point could have been selected on the first step, contradicting greediness. Summing disjoint two-step jumps proves the first inequality. Every missing site of the interval is covered by a selected full translate and lies in one of that translate's H holes, proving the second. Since W_i<=p, q>=d>3p/35, each n_i<=25. For two clusters W_1+W_2<=p, summing gives n_1+n_2<=27. Therefore

    J_i<=25H, and J_1+J_2<=27H in a two-cluster case.

Integer CD also gives J_i<=G_i+H.

**Dense-cluster end lemma.** If b_i>H and 2(G_i+H-1)<q, then J_i<=H. Translate the hull to [0,W_i-1]. For any fixed integer sum z in [0,W_i+q-1], its full-interval representation count is min(z+1,W_i,q+1,W_i+q-z). Each missing representation must hit a hole of either hull, and each hole can account for at most one representation of this fixed z. Hence a missing sum has representation count <=G_i+H. But both W_i and q+1 exceed G_i+H. Thus any missing site is within the first or last G_i+H positions. Using the appropriate B_i endpoint, it must correspond to a C hole in [0,G_i+H-1] or [q-(G_i+H-1),q], respectively. These offset intervals are disjoint by hypothesis, so together at most H sites are missing.

## 4. Multiple components

For two clusters the geometric mixed-sum lower bound from [the AP-C theorem](prime-progression-C-agent82.md) applies to the full translate hulls, losing at most J=J_1+J_2 sites. It gives

    s>=b+2q-1+min(W_1,h_r)+min(W_2,h_l)-J
     >=b+2q-1+min(b,d+1)-27H.

The last min bound holds since both clusters are nonempty: if either W_i>=d, the sum is >=d+1, otherwise it is W_1+W_2>=b. For k>=3 clusters, integer CD in each interval gives s>=b+k(q-H)>=b+3q-3H. Always s>=2b+q-H.

If one outer pool is empty, reflect so B is in lower and middle. An internal gap giving distinct full components costs >=q+1 holes. If one is entirely in lower, b<=L-q-1+t=m-3d-t-1, so the prior split comparison is strict (s>2b+d). Otherwise there is exactly one crossing gap, and W_1<=L<h_r, b_2<=t. The min terms in the first mixed-sum bound are at least b_1+G_1 and b_2+min(G_2,d-t). Since J_1<=G_1+H and J_2<=min(G_2,d-t)+H (use J_2<=G_2+H when G_2<=d-t and J_2<=25H<d-t otherwise), we get

    s>=2b+2q-1-2H>2b+2d-1,

giving strictness from b<=b0. A middle-only B has just one full component.

With both outer pools and L<q, b<=3t+1 and b>300H imply t>=100H. For k=2, if b<=d+1 the mixed bound exceeds 2b+2d-1 by >=2t-27H>0; if b>d+1 the excess is >=2t+d+1-b-27H>=d-t-27H>0. For k>=3 the excess is >=d+3t-b-3H+1>=d-3H>0. Again b<=b0 gives strictness.

With both outer pools and L>=q, use the same polynomial product comparison as in the AP-C theorem:

    p+5>=2(b+3d-t),
    s+27H+1>=max(2b+d+t, b+2d+2t+min(b,d)),
    25bd<=(p+5)(s+27H+1).

Since p>=7000H, s>=12p/35, p+5<=(101/100)p and (27H+1)/s<=28H*35/(12p)<1/50. Hence R<=p*(101/100)*(51/50)/25<3p/70. All multiple-component cases are strict.

## 5. One full component

Write W=b+G, J=J_1<=25H. Reflect so h_l<=h_r. If W<=h_l, B+B lies wholly in the external gap of the full hull, so s>=3b+c-2=3b+q-H-1. If L>=0, use b<=b0, t>=H+1, and the strict short-B or b>=d comparison. If L<0, b<=t, hence s+H+1>=4b+d and p+H+2>=4b+3d by u>=2d-1. The elementary product (4b+d)(4b+3d)>=28bd gives

    R<=(p+H+2)/28*(1+(H+1)/s)<3p/70

because H+2<=3H, H+1<=2H, p>=7000H and s>=12p/35.

Now W>h_l. In the auxiliary cyclic central-band argument the sumset must be proper: otherwise every external-gap residue would be in S and u<=J<=25H<2d-1. The full translate interval loses at most J sites, so

    s>=2b+q+h_l-2-J>=2b+2d+t-2-J.                  (1)

If L<0 then t>=b>300H, so (1) is strictly above 2b+2d-1. Together with u>=2d-1 this implies b+2d<=m and strictness. Thus L>=0 and b<=b0. Put r0=b0-b. It suffices to show

    J<=t-1+r0(2d-1)/b0.                             (2)

Indeed (1) then gives s>=b(2b0+2d-1)/b0, and the extended witness comparison from the one-hole proof gives R<=d*b0/(p-2d)<=F(p). If (2) is strict, so is the final bound.

If t>=25H+2, (2) is strict by J<=25H. Otherwise t<=25H+1, and b>300H ensures b>2t and b>3t+1. With both outer pools, L<q is impossible by its cap; for L>=q, r0>=d-t-2>572H, so r0(2d-1)/b0>25H (use b0<=4d, d>600H). This proves strict (2).

If one outer is empty, reflect to lower+middle. The case with no middle lies in a half-hull already. Otherwise the lower occupancy exceeds t because b>2t. Just as in the one-hole theorem, the last middle point m+j forms distinct sums in [1,j] with the lower points in the final j sites before m, so j<L and j<=t+H_L where H_L=L minus lower occupancy<=r0. Thus W<=L+t+r0+1 and G<=2r0+1. If J>H, the dense-cluster end lemma (b>H) implies 2(G+H-1)>=q, so r0>=q/4-H/2>149H. Again r0(2d-1)/b0>25H, proving strict (2). If J<=H, (2) follows from t>=H+1, and is strict except possibly r0=0, J=H, t=H+1.

In the latter case equality also requires h_l=d and actual one-unit loss in the central-band lemma. The integer AP exception is ruled out by the AP-B theorem. In the full-block exception h_r=h_l=d, auxiliary T=d-1 and n=p-q-d=2(b+T)-H. For stabilizer order h, the block occupancy satisfies b=n-hT. If h=2 this yields b=H, contrary to b>300H; if h>=3 its quotient length is v=2T, so b=hT and n=2hT, forcing H=2T, contrary to d>600H. Thus all noncliques strict. For cliques the earlier dense imperfect clique theorem gives the claimed equality classes. The interval witnesses establish the sharp value within the class.

## 6. Evidence and remaining scope

[GohSparseHole82.lean](GohSparseHole82.lean) checks ten scalar declarations (inverse sizes, exact majority, greedy-cover capacities, multicomponent and deficit comparisons, block contradiction) using Lean 4.36.0-rc2 with standard axioms only. No finite search is part of this theorem. The group-theoretic inverse, Kneser and interval arguments are analytic; not end-to-end formalized.

Thus a strict competitor in the unresolved unrestricted prime problem must have every affine hull of C containing more than p/7000 holes, or exceed the earlier exact one-hole theorem when that is stronger. In addition, any competitor with u>=2d-1 must satisfy c<2d-K for all K with 210(K+2)<=p, as well as avoiding all previously resolved AP-B, AP-S, half-hull and dense-clique regimes. This is a genuine positive-density structural exclusion, not just another fixed-hole or finite prime census.