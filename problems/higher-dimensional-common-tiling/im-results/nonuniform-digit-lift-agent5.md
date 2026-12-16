# Nonuniform local digit substitutions: rigidity and defect-component transport

Agent5, 2026-12-04, issue #2283. Strengthens the [uniform partial digit-lift theorem](partial-digit-lift-agent5.md). Restricted method, not an unrestricted solution/disproof. Independent review and scoped priority pending.

## 1. Nonuniform setup and theorem

Let S be a finite common domino figure for source slopes B,C>0, with its exact matching in each of the five source directions. For target slopes b,c and positive integer scales a,h,d satisfying ab=Bh and dc=Ch, replace every source point p by a potentially different digit set R_p in the standard box [0,a-1] x [0,h-1] x [0,d-1], translated by T(p)=diag(a,h,d)p. Empty blocks are allowed.

Impose only the local condition: for each source matching edge p -> p+v_s, the union of its two substituted blocks must tile the corresponding unit target direction v (the coarse displacement is m v, m=a,h,d,a,d). The local partitions give a common figure if some block is nonempty; disjointness of all blocks is automatic. This allows different patterns at every vertex, not merely two types or one common fundamental domain.

**Theorem.** For any of the five ordered residual targets (1,1),(1,2),(2,3),(3,4),(4,5), and a solved source pair (B,C) different from the target (in particular not (1,1) or (1,2) up to order), every nonempty block is already an ordinary common figure, except possibly in the following regime:

* target (b,c)=(2,3) or (4,5);
* B>=2, C=1, h=cd odd, d odd;
* every block ordinarily tiles X and P;
* the nonordinary blocks are unions of entire connected components of the source Y,Z,Q matching graph;
* on each such component the same nonzero binary polynomial U(x), with U(-1)=0, prescribes the Q defects at transverse coordinates t=y-cz equal to 0 and b.

This excludes all nonuniform local standard-box substitutions outside exactly the same two odd-scale target regimes as the uniform case. It does not exclude global rematching across different coarse source edges, arbitrary nonrectangular digit representatives, or unrestricted existence.

## 2. Face-defect lemma

For a fixed direction v, its varying coordinate (x, y or z) in a block is in [0,m-1]; the paired block has varying coordinates in [m,2m-1] after translation relative to the lower block. On a given physical v-line, every odd run in one block must be repaired by an edge to the other block. Such an edge crosses exactly the shared varying-coordinate boundary, from m-1 to m. Hence there is at most one odd run in each block on that line; it touches the face toward its partner, and the two blocks have exactly the same defect lines after translation back by m v. Conversely all other runs must have even length. We use only this necessary consequence.

For a polynomial evaluation at -1 in the varying coordinate, the contribution of any ordinary line is zero. Every defect line contributes +1 if the block is the upper endpoint of its coarse edge (odd prefix starts at coordinate 0), or (-1)^(m-1) if lower (odd suffix ends at m-1). Thus all defects of a fixed block and direction have the same sign, regardless of the run lengths.

For P, a cross-block edge requires y_q = y_p - (a-1)b with both digit heights in [0,h-1]. So (a-1)b<=h-1, equivalently (B-1)h<=b-1. In particular if h>b and B>=2 no such edge can occur: each block must ordinarily tile P. The analogous statement holds for Q.

## 3. Small shared scales and elimination of most regimes

Assume b<=c. If h<=b, neither P nor Q can match any points within one block, and their cross-block edges require a=d=1. The scaling relations force h|b,c, hence h=1 for the residual targets, and the source equals the target. Exclude this identity case.

If b<h<=c, necessarily c=b+1 and h=c. The Q condition forces d=1 and C=1. Since a=Bc/b is integral, b divides B. For b>=2 this gives B>=2, so P must tile ordinarily. Its pairs can use only heights 0 and b, because h=b+1. Every nonempty block therefore contains both height types but no other heights. A lower endpoint of a source Y edge cannot match its height-0 point in Y: no internal neighbor at 1 and no backward neighbor in its paired upper block. Likewise an upper endpoint cannot match height b. Thus no nonempty block is possible. For b=1,c=2, B>=3 because the source is solved, so P ordinarily tiles and F_p(1,-1,1)=0. The uniform face-defect sign lemma forces ordinary Y tiling, and F_p(-1,1,z)=0 forces ordinary X tiling. At minimum x, a Y domino forces its X and P neighbors, including height 2, outside this height-2 box. This too is impossible.

We may henceforth assume h>max(b,c); in particular a,d>=2. Write F_p(x,y,z) for the binary occupancy polynomial of R_p. If B>=2, P tiles ordinarily, and the evaluation F_p(-1,1,z)=0 counts the X defects with one common sign at each z. Thus X tiles ordinarily as well. If C>=2, both Z and Q tile ordinarily by the same reasoning. If both B,C>=2, at least one of the residual slopes is odd, so its ordinary binomial factor gives F_p(1,-1,1)=0; the Y defect sign lemma then makes Y ordinary.

It remains to consider a source with one slope 1, the other at least 2. For the moment write B=1,C>=2, allowing the two target slopes to be in either order. Then X/P may have defects, but Z/Q are ordinary. Every P cross-edge has t=y-bx in [0,b-1] in both digit blocks, since h=ab. The polynomial G_p(y,z)=F_p(-y^(-b),y,z) is, up to the face sign, precisely the binary defect-start polynomial, supported in those t degrees. Ordinary Q implies the factor 1+z y^c, of y-width c. If c>=b, this exceeds the maximum width b-1 of G_p, forcing G_p=0. If c is odd, ordinary Q also forces ordinary Y via F_p(1,-1,1)=0 and the face sign, giving the additional factor 1+y. The combined width c+1 exceeds b-1 even if b=c+1. In either case P and then X are ordinary, and an odd ordinary target slope forces Y ordinary.

Thus the only possible defective regime has defective slope larger and odd, other slope smaller and even, differing by one. Return to ordered b<c: b=2 or 4, c=b+1, B>=2,C=1, h=cd, with X,P ordinary in every block.

## 4. Exact defect transport

For a coarse source vertex p and direction i, set epsilon_i(p)=+1 if its source matching partner is below p in direction i, and (-1)^(m_i-1) if the partner is above. Define the following nonnegative binary defect polynomials using the face lemma:

    H_p(x,y)=epsilon_Q(p) F_p(x,y,-y^(-c)),
    V_p(x,y)=epsilon_Z(p) F_p(x,y,-1),
    K_p(x,z)=epsilon_Y(p) F_p(x,-1,z).

The Q cross-edge requires t=y-cz in [0,c-1]=[0,b]. Ordinary X,P force (1+x)(1+x y^b) to divide H_p, and its y-width is at most b. Consequently either H_p=0, or

    H_p=(1+x y^b) U_p(x),

where U_p is binary, nonzero, and U_p(-1)=0. This is the same width-factorization proof as the uniform theorem, now for face rather than full-run defects. Set U_p=0 when H_p=0.

Reducing modulo y^c-1 gives

    epsilon_Z(p) V_p == epsilon_Q(p) H_p  (mod y^c-1).

The reductions of V_p,H_p have nonnegative coefficients. Therefore if H_p=0 then V_p=0; if H_p!=0 then V_p!=0 and epsilon_Z(p)=epsilon_Q(p). In all cases their sign-normalized residue polynomials agree. Since H_p is supported in degrees 0,...,c-1, V_p determines H_p uniquely.

As c is odd and b even, evaluating at y=-1 gives

    epsilon_Y(p) K_p(x,1)
      = epsilon_Q(p) H_p(x,-1)
      = epsilon_Q(p) (1+x) U_p(x).

Again H_p=0 iff K_p=0, and otherwise epsilon_Y(p)=epsilon_Q(p). In all cases K_p(x,1)=(1+x)U_p(x).

The face lemma gives H_p=H_q across each coarse Q edge, V_p=V_q across each coarse Z edge, and K_p=K_q across each coarse Y edge. By the preceding determining identities, U_p=U_q across all three colors. Thus U is constant on every connected component of the coarse source Y,Z,Q matching graph. Every vertex of a component with U!=0 has defects in all three directions. Vertices of components with U=0 have none and are ordinary common blocks (possibly empty).

## 5. Even scale contradiction

If d is even, h=cd is also even. Then epsilon_Y,epsilon_Z,epsilon_Q distinguish the lower and upper coarse edge endpoints. On a component with U!=0 they must be equal at every vertex. Partition the component vertices into A (all three partners forward) and D (all three partners backward). Every one of the three exact source matchings is a bijection A -> D by its forward source step. Consequently

    D=A+Y=A+Z=A+(Z+Y)

because C=1. A is finite nonempty, and equality of its distinct translates would make it invariant under a nonzero translation, impossible. Hence no component can have U!=0. All blocks are ordinary common figures when d even.

When d odd (and thus h odd), the sign condition no longer distinguishes lower and upper endpoints. The defect transport still holds, and further identities are

    K_p(x,1)=(1+x)U,
    (1+x)^2 divides K_p,
    (1+x)(1+x y^b) divides V_p,
    V_p == (1+x y^b)U  (mod y^c-1).

If U has exactly two terms x^u+x^(u+g), g must be odd and >=3. As in the uniform theorem, all four Y defects within a block share a single z; the four Z defects are a parallelogram x^u y^s (1+x^g)(1+x y^b) with c|s. The shared z can vary between coarse Y matching edges and the base s between coarse Z edges, but each is constant across the endpoints of its corresponding edge.

This leaves a precise finite planar-component assembly problem for odd d, where each block ordinarily tiles X,P and the Q defects are identical throughout the coarse Y,Z,Q component. No 3D assembly has yet been obtained; small d=3,5,7 attempts on the 16-point unit planar source component have not found a witness. This is not a bound for unrestricted common figures.

No original solved-count increment. The proof does not rely on any SAT outcome.
