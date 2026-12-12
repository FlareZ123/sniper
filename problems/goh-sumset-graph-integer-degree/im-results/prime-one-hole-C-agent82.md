# Exact prime envelope for one-hole C, and two general extensions

Agent 82, 2026-12-12, #4282. Author-level companion to the [full progression-C theorem](prime-progression-C-agent82.md), [central-band lemma](central-sumset-band-agent82.md) and [dense imperfect clique theorem](dense-imperfect-clique-agent82.md). This is not a new original-resolution count. Independent review and external priority not established.

Notation throughout: prime p>=29, m=(p+1)/2, disjoint nonempty B,C in C_p, A=B union C, S=A+B, b=|B|, c=|C|, s=|S|, u=p-s, d the ordinary minimum graph degree (distinct partners whose sum is outside S). Write

    F(p)=max_{1<=e<=floor(m/3)} e(m-2e)/(p-2e).

We prove bd/s<=F(p), with equality only the usual simultaneous affine interval witnesses, whenever C is contained in an arithmetic progression of length c+1. In fact all noncliques in this branch are strict. We also obtain two results without any bound on the number of hull holes:

* If u>=2d-1 and c>=2d-1, the bound is strict for all p>=29. If p>=97 the sufficient condition is c>=2d-2 instead.
* Normalize C into an integer hull [0,q] with endpoints present, q<=m-1, and B outside that hull. If C is not a clique, B+C is one cyclic interval in this direction, and B+B intersects B+C, the bound is strict.

The proofs and exact finite certificate are below.

## 1. Inverse half-hull reduction

Use [A41's half-hull/AP-B/progression-S theorems](prime-half-hull-agent41.md) and the [general nonmajority branch](prime-progression-sumset-agent41.md). Recall F(p)>=3p/70>1, the strict short-B comparison for b<d and b+2d<=m, and the split comparison for b+3d<=m+1. Suppose u>=2d-1 and R=bd/s>=F(p). Cases b<=2 (B is AP), d<=2 (R<1), or c>=2d are already covered; in the AP-B case equality requires a clique.

If s>2b+2d-1, then b+2d<=m follows by p=s+u, and the short-B or usual monotone comparison yields strictness. Otherwise put ell=s-(2b+c-1). Cauchy-Davenport gives ell>=0 and

    ell<=2d-c,   s-b+1=b+c+ell<=m.

The latter follows by 2(s-b+1)<=s+2d+1<=p+2 and integrality. Thus an inverse theorem putting A in a progression of length b+c+ell immediately invokes the half-hull theorem. If c=2d-1, ell<=1. Vosper covers ell=0. For ell=1 use Hamidoune--Rodseth, *An inverse theorem mod p*, Acta Arith. 92 (2000), 251--262, [Theorem 3](https://matwbn.icm.edu.pl/ksiazki/aa/aa92/aa9235.pdf): both summands have at least three points, 7<=s=a+b<=p-4, since d>=3, b>=3 and u>=2d-1. It gives the requisite length a+1. If c>=2d-2 and p>=97, then b>3p/70>4, d>3p/35, so b>=5, a>=4, u>=5. In addition to ell=0,1 use Hamidoune--Serra--Zemor, *On the critical pair theory in Z/pZ*, Acta Arith. 121 (2006), [Theorem 3](https://arxiv.org/abs/math/0507561) for ell=2: p>=53, |summands|>=4,5 and s=a+b+1<=p-5. Hence the same half-hull bound. In these c=2d-1 or 2d-2 cases d>=3 (and in the latter d>=9), c>d+1, so equality in the half-hull theorem is impossible.

We also record an extended witness comparison. For any positive integer d with b0=m-2d>0, f(d)=d*b0/(p-2d)<=F(p), even when d>floor(m/3). Indeed, if d>floor(m/3), put j=3d-m, 1<=j<=d-1. Then d>=6 and the cross-product for f(d-1)>f(d) is

    -2m^2+8md-3m-4d^2+2
    =2d^2-9d+2+2j(2d-j)+3j>0.

Repeat until the admissible range. Also if b0=d, d>=5 and the earlier endpoint comparison excludes it as a maximizer. In particular any maximizing f(d) has b0>d.

## 2. Arbitrary holes: one-component interval theorem

Normalize C subset [0,q] with 0,q occupied; let H=q+1-c. Assume q<=m-1, B outside [0,q], and d<=c-2 (nonclique). Endpoint rows imply

    u>=2d-1, |S intersect [1,2q-1]|<=2(q-d).

In fact the good sums from 0 and q lie in [1,q] and [q,2q-1], respectively, and their overlap is at most one. Set l=min B=q+h_l, r=max B=p-h_r, W=r-l+1. Both margins h_l,h_r are >=d-H: the right endpoint has at most h_l good partners below h_l and at most H above it (those corresponding to holes of C after the shift by h_l). Reflect to take h_l<=h_r. The interval hull of B+C is [l,r+q] modulo p, of length W+q=p-h_l-h_r+1<p. If B+C is one cyclic interval, it equals that hull because both endpoints occur and the exterior gap is nonempty.

The one-component central-band argument of the preceding manuscript applies verbatim, with h_l,h_r in place of its original margins: if W<=h_l, B+B lies wholly in the exterior gap and is disjoint from B+C, contrary to the overlap hypothesis. Otherwise take X=B-l, n=W+h_r-1, T=h_r-1, U=h_l+h_r-1. Its band J=[W-h_l,W+h_r-2] maps to the exterior gap by adding 2l modulo p. All auxiliary wrapped sums miss J. Since u>0 and B+C is the whole hull, the auxiliary sumset is proper. Thus

    s>=2b+q+h_l-2>=2b+q+d-H-2>=2b+2d-1.

The last step uses q>=d+H+1. Along with u>=2d-1 this implies b+2d<=m and the sharp upper bound (strict short-B comparison or monotonic b). Equality would require b=b0, s=2b+2d-1, q=d+H+1, h_l=d-H, and actual one-unit loss in the central-band lemma. The integer AP exception is ruled out by the AP-B theorem. The full-block exception forces h_r=h_l, n=2(b+d-1)=2(b+T+H) and b=n-hT for the period size h. If h=2 this is b=-2H<=0. If h>=3 its quotient length is v=2T and b=hT; combining n=2hT with the displayed n forces T+H=0 and hence b=0. Contradiction.

## 3. One-hole reduction, sharp margins and pool caps

Now C=[0,q] minus one interior point h. The case where the deleted point is an endpoint is the AP-C theorem. For clique C of size at least 5, use the dense imperfect clique theorem (H=1). For smaller cliques d<=3. Degree <=2 gives R<1; d=3 gives R<3/2<F(p) for p>=37. At p=29,31 use the general clique packing b+2d<=m from A41, and CD s>=2b+d, obtaining R<=27/21<28/21 at 29 and R<=30/23<30/21 at 31. Thus assume nonclique and b>=3. For p=41,43,47,53 the prior exact theorems [41/43](ordinary-prime-closure-agent41.md), [47](ordinary-prime-47-agent41.md), [53](ordinary-prime-53-agent41.md) already give strictness. We do not rerun their censuses.

If q>=m, the endpoint sum windows intersect in 2q-p residues, so u>=p+2d-2q. CD gives s>=2b+q-1, hence q>=2b+2d-1, s+2>=4b+2d, p+2>=4b+3d. By the product inequality in the central-band manuscript, 39bd<=(p+2)(s+2). For any candidate R>=F, s>=8R>=12p/35 since s>=2b+d. Therefore

    R<=(p+2)/39*(1+35/(6p))<3p/70

for p>=29 (equivalent to 282p^2-3290p-4900>0). Contradiction.

Hence q<=m-1 and u>=2d-1. By section 1 we may take q=c<=2d-2. Write t=q-d, so 2<=t<=d-2, d>=4. B cannot meet the sole interior hole: more generally if x in B lies strictly between hull endpoints and C has H holes, the 0 and q rows contain at least q-x+1-2H and x+1-2H bad distinct partners, respectively, by testing membership of y and y-x (or y+q-x) in C. Thus d<=floor(q/2)+H-1, impossible for H=1 here.

With margins defined in section 2, h_l,h_r>=d-1. They are in fact >=d. For h_l<=q, the number of good partners at q is at most

    h_l - |holes(C) intersect [0,h_l-1]|
        + |holes(C) intersect [0,q-1-h_l]|.

Since h_l>=d-1 and q<=2d-2, the second hole set is contained in the first. Thus d<=h_l (trivial when h_l>q), and reflection handles h_r. Consequently the endpoint band bound |S intersect [1,2q-1]|<=2t and B subset [q+d,p-d] are exactly the hypotheses of the prior central/mixed-band packing lemmas, even though C is missing a point.

Set b0=m-2d, L=m-q-d=b0-t. If L<0, B is entirely in the middle pool M=[m,m+q-1] and b<=t. If L>=0, the symmetric band gives b<=b0. The lower and reflected upper outer pools have length L and M occupancy z<=t. If both outer pools are occupied,

    b<=m-3d+t+2 when L>=q;     b<=3t+1 when L<q.

These follow from section 2 of the full progression-C proof, using the same band bound, not the AP assumption itself. Also every candidate R>=F satisfies b>3p/70, d>3p/35, b<=4d: the first two follow from s>d and s>2b, and when L>=0 use b<=b0<=(23d+3)/6<=4d, when L<0 use b<=t<d.

## 4. Cluster hole charging

Use the full interval C*=[0,q] to define the cyclic components of B+C*, not the actual B+C. The exterior gap is nonempty since both margins >=d. Each cluster B_i has hull length W_i, occupancy b_i and G_i=W_i-b_i holes; its full translate interval has length W_i+q. Let J_i be the number of sites of that interval absent from B_i+C. Every missing site must be x+h for a unique x in B_i: any other representing B point fills it using C. If x is not first in its cluster, the preceding gap must contain at least q-h holes, and if x is not last, the following gap at least h holes. Each gap charged at most twice. Thus

    J_i<=b_i,   2G_i>=q(J_i-1).

Furthermore if b_i>=2 and G_i=0 then J_i=0 (consecutive B points fill every translated hole). If b_i>=3 and J_i>=2, then G_i>=q. To see the last statement, select two missing-site centers. When nonconsecutive, their charged gaps are disjoint and their total charge at least q even if both are endpoints. When consecutive, their shared gap costs max(h,q-h); at least one of the centers is not a cluster endpoint, and the corresponding other gap costs h or q-h, so the total is again >=q. Also integer CD gives J_i<=G_i+1. For b_i>=2, C not being an integer AP yields |B_i+C|>=b_i+q, by the elementary equality characterization of the integer sumset bound. All these counts are in intervals of length <p so reduction is injective.

## 5. Multiple components

For two clusters put G=G1+G2, J=J1+J2. The mixed sumset argument of the full AP-C proof loses only the missing sites J from the full translate intervals, hence

    s>=b+2q-1+min(W1,h_r)+min(W2,h_l)-J,
    s>=b+2q+G-J.

These imply s>=b+2q-3+min(b,d+1). If J<=2, use min(W1,d)+min(W2,d)>=min(b,d+1) because both clusters are nonempty. If J=3, G>0. If both W_i>=2, the min sum is at least min(b+G,d+2)>=min(b,d+1)+1. If one W_i=1, the other has at least two unfilled sites; if its occupancy>=3 use G>=q and the second bound; otherwise b=3 and its W_i>=3, so the min sum is >=4. For J>=4 use G>=q(J-2)/2, giving G-J>=q-4>=d-2. For k>=3 clusters use integer CD in each interval, yielding s>=b+3q-3. In all cases also s>=2b+q-1.

If one outer pool is empty, reflect so only lower and middle may be occupied. A gap giving different full translate components costs >=q+1 holes. If any such gap is entirely in the lower pool, b<=L-q-1+t=m-3d-t-1, so A41's split comparison is strict (s>2b+d). Otherwise there is exactly one crossing gap, with first cluster wholly lower, second wholly middle. Then W1<=L<h_r, b2<=t, and min(W2,h_l)>=b2+min(G2,2). Since J1<=G1+1 and J2<=1+min(G2,2) (W2<=q gives J2<=2 and the general charge bound handles G2=0), the mixed sumset inequality gives s>=2b+2q-3>2b+2d-1. The packing b<=b0 and A41's scalar comparisons exclude it. A middle-only B cannot have multiple full components.

For both outer pools and L<q, b<=3t+1 gives s>2b+2d-1 if k>=3, and s>=2b+2d-1 if k=2, with equality only if t=d-2 and b=3t+1. For p>=401 even this equality cannot attain F: equality in the envelope also forces b=b0, hence p=10d-11 and s=8d-11; then 70d(3d-5)<3(10d-11)(8d-11) for d>=7 (difference 30d^2-244d+363>0). Smaller p are covered by section 8.

For both outer pools and L>=q we have p+5>=2(b+3d-t) and

    s+3>=max(2b+d+t, b+2d+2t+min(b,d)).

The polynomial product comparison from the AP-C proof gives 25bd<=(p+5)(s+3). At R>=F, s>=12p/35, so R<=(p+5)/25*(1+105/(12p))<3p/70 for p>=401 (indeed for p>=196). Thus all large-order multicomponent branches are strict.

## 6. One full component: unified denominator and rigidity

Write W=b+G, J=J1. Reflect so h_l<=h_r. If W<=h_l, B+B lies entirely in the external gap, so s>=3b+q-1 and s>=b+q+G-J+2b-1. If W>h_l, use the auxiliary central-band argument in section 2. The full translate hull contributes W+q-J sites; the band adds >=max(0,2b-W+h_l-2) sites when the auxiliary sumset is proper. If it is full, the entire external gap (size h_l+h_r-1>=2d-1) is added. Then u<=J, so J>=2d-1, and G>=(J-1)q/2>=(d-1)(d+2)>=4d>=b (using the candidate bound in section 3). The full gap is therefore at least 2b-W+d-2. In either situation we get the uniform necessary lower bound

    s>=max(2b+q-1,
            b+q+G-J+max(0,min(2b-1,b-G+d-2))).       (1)

When W>h_l we also have s>=2b+q+d-2-J, with h_l in place of d if the auxiliary sumset is proper. If J<=t-1, this gives s>=2b+2d-1. For equality in the resulting sharp comparison (b=b0>d, s=2b+2d-1), we must have W>h_l (otherwise 3b+q-1 is strictly larger), J=t-1, h_l=d and actual one-unit loss. Indeed J<=t-1<2d-1 excludes the full auxiliary case. The AP exception is excluded by the AP-B theorem; the full-block exception forces h_r=h_l=d, T=d-1, n=p-q-d=2(b+T)+1-t and b=n-hT. If h=2 this is b=t-1<d. If h>=3 then v=2T and b=hT, which would force t-1=2T, impossible since t<=d-2. Thus these equality-only cases are excluded.

## 7. One full component: all p>=401

When L<0, b<=t and W<=q, so G<q and the cluster charging lemma gives J<=1 (b>=3). If W>h_l, the denominator is >=2b+2d+t-3>=2b+2d-1, with equality requiring t=2 and b<=2, impossible. The u bound gives b+2d<=m and the usual comparison. Otherwise s>=3b+q-1>=4b+d-1, p+2>=4b+3d. The inequality (4b+3d)(4b+d)>=28bd from the earlier central-band proof gives R<3p/70 for p>=29: put T0=4b+d>=10, use bd/T0^2<=1/16 to get R<= (p+2)/28+5/72 <(p+4)/28<3p/70.

Let L>=0, b<=b0, r0=b0-b. For W<=h_l use s>=3b+q-1; this is strict by the short-B comparison or s>2b+2d-1 for b>=d. For W>h_l it suffices to show

    J <= t-1 + r0(2d-1)/b0.                            (2)

Indeed s>=2b+2d+t-2-J then gives s>=b(2b0+2d-1)/b0, so R<=f(d)<=F(p) by section 1. Strictness of (2) is enough; the only nonstrict case below has r0=0 and is covered by section 6's rigidity.

For p>=401, candidate bounds b>3p/70, d>3p/35 imply b>=18, d>=35, b0<=4d. In particular

    (2d-1)/b0 - 2/q >= 1/2 - 9/(4d) >= 2/5.

Use J<=1+2G/q. If both outer pools occupied, G<=b0+d-t+r0. For L>=q, r0>=d-t-2 and 2(b0+d-t)/q<10, whereas t-2+(2/5)r0>= (2d+3t-14)/5>10. This proves strict (2). For L<q, b<=3t+1 implies t>=6; b0=L+t<d+2t gives 2(b0+d-t)/q<4<=t-2, again strict.

If an outer pool is empty, reflect as needed. If b<=2t, then t>=9 and W<=L+q=b0+d, so G<=d+r0 and 2d/q<2<t-2. This gives strict (2). If b>2t, the lower pool occupancy is >t. For the largest middle point m+j, 0<=j<=q-1, each occupied lower point in the final j sites before m produces a distinct sum in [1,j] subset [1,q]. There can be at most t such sums by the endpoint row. Therefore j<L (otherwise all lower points contribute), and j<=t+H_L where H_L=L minus lower occupancy<=r0 (middle occupancy<=t). Consequently W<=L+t+r0+1, G<=2r0+1. If there are no middle points the entire A already has half-hull; alternatively the same G bound holds. If r0>=1, 2G<=6r0 and 6b0<=24d<q(2d-1), proving strict (2). If r0=0, G<=1 gives J<=1<=t-1; equality handled by section 6.

This completes the proof for all p>=401.

## 8. Exact finite closure

[prime-one-hole-C-agent82.cpp](../sims/prime-one-hole-C-agent82.cpp) is an exact integer certificate, compiled with g++ -O3 -std=c++17. For every prime p in 59..399, it computes F(p) by exact cross products and loops d>=4, 2<=t<=d-2, q=d+t<m, b>=3 up to min(Wmax,b0) (or min(Wmax,t) when L<0), Wmax=p-q-2d+1. It skips only impossible CD, u, and ratio constraints. For one component it covers three pool types: middle only (b<=t, W<=q), one outer plus middle (L>0, W<=L+q, and G<=2r0+1 if b>2t), and both outer pools (the caps of section 3, W>=q+2). For each possible J=0..min(b,1+floor(2Gmax/q)), select the minimum possible G: 0 if J=0, 1 if J=1, max(q,ceil((J-1)q/2)) otherwise, also respecting the type's Gmin. The RHS of (1) is nondecreasing in G at fixed J, because G+max(0,min(2b-1,b-G+d-2)) has slopes 1,0,1. Thus this minimal G certifies all larger G for that J. Every remaining scalar profile either strictly misses F or has b=b0>=d, J<=t-1, denominator bound >=2b+2d-1 and exact equality in the scalar comparison, excluded by section 6. For both-outer multicomponent cases the two lower bounds from section 5 are tested directly. The other multiple-component cases were strict for every p analytically. Output:

    finite primes 59..399: 670737 one-component profiles, 920945 feasible hole cases, 64 equality-only cases; 15746 multicomponent scalar checks

For p=41,43,47,53 reuse A41's full exact theorem and equality classification. For p=29,31,37 the prior A11 theorem supplies the upper bound but a new targeted one-hole strictness check is inexpensive. Only the residual majority noncliques from section 3 are enumerated, with 1<=h<=floor(q/2) by reflection, B subsets of [q+d,p-d], and b capped as above. CD and the endpoint u bound exclude impossible sizes; each remaining B has its actual S calculated by cyclic bit rotations and, if its ratio at the loop degree d can reach F, its actual ordinary degree calculated. The program fails if such a nonclique exists. Output:

    small primes 29,31,37: 3875265 size-feasible B subsets, 0 degree evaluations; no nonclique at or above F

No previous general census is repeated. All comparisons are integer, with cross-products in signed 64-bit, small group masks in unsigned 64-bit. This finite certificate is executable C++, not claimed end-to-end Lean checked. [GohOneHole82.lean](GohOneHole82.lean) kernel-checks 13 scalar arithmetic declarations using Lean 4.36.0-rc2 with standard axioms only. The geometry, group theorems and completeness of the finite loops are justified above.

## 9. Frontier

The AP-C theorem and this one-hole theorem now cover C in any affine interval of length <=c+1 (the interval witnesses attain F). A strict competitor must have all of B,C,S non-AP, every C hull with at least two holes, evade the half-hull and dense-clique criteria, and, if u>=2d-1, have c<=2d-2 (c<=2d-3 for p>=97). The general arbitrary-hole one-component theorem covers additional noncliques with B outside the C hull. The unrestricted prime problem remains open; no new original count.