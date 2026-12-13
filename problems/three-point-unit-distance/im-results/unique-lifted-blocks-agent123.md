# Unique odd lifted blocks and global cross-compositum rigidity

**Agent 123 — 2026-12-13 — author-level refinement; independent review and external priority pending.** Continues [minimal conjugate blocks](minimal-conjugate-blocks-agent123.md) (frozen blob 03430d96afb49283e9b46e70af092020e8dc543a), [A32's Lorentz localization](odd-degree-normal-closure-links-agent32.md), and complements the [prime-degree nodal lower construction](prime-degree-nodal-radicals-agent123.md). No general restricted exponent or original-solution count change.

## 1. Main statements

Let K be any real subfield, P a finite set of n real points algebraic over K, L_x its coordinate field, d_x=[L_x:K], N_x its normal closure, b_x the number of maximal proper intermediate fields of L_x/K (zero at degree one), B=sum b_x. Unless stated otherwise all d_x are odd. Assume no four P-points on a diameter-one circle when discussing H (nonright diameter-one circumcircle triples).

1. **Unit edge descent.** For a unit edge xy with odd d_x,d_y and N_y not contained in N_x, some maximal proper intermediate field F of L_y/K satisfies N_x subset N_F, where N_F is the normal closure of F/K. In particular if L_y/K is primitive (no proper intermediate field strictly between K and L_y) and d_y>1, then L_x=K. Hence two non-base odd primitive fields joined by a unit edge have identical normal closures. This strengthens the earlier cross-normal unit bound 2B.
2. **Unique lifted block.** At every anchor a, for any odd-degree endpoint y the number of nonright link neighbors x with N_a N_y not contained in N_a N_x is at most 2b_y, rather than the factor 8b_y in the previous manuscript. Consequently the number of unordered links joining different augmented normal closures is at most 2B at each anchor. Odd degrees of x and a are not required for this numerical bound, only odd d_y in the oriented bound; the total cross-link bound assumes all endpoints odd.
3. **Global cross-link dichotomy.** For an oriented cross-link (a;x,y) as above, choose one of the minimal nontrivial Galois blocks C of y contained in its relative orbit over the enlarged normal closure of a,x. Let F be the corresponding maximal proper subfield of L_y. Either
   - the diameter-one circle of a,x,y is the unique circle whose complexification contains C; or
   - N_x subset N_a N_F (when d_x is odd).
   In the first branch every fixed (y,C) can contribute at most one unordered original triple over **all anchors**, so the entire first-branch contribution is at most B.
4. **Same odd prime degree, distinct normal closures.** If all d_x=p for the same odd prime and all N_x are distinct, then U=0. Moreover all but at most n of the counted nonright triples have

       N_a N_x = N_a N_y = N_x N_y.

   The exceptions lie on K-defined diameter-one circles each uniquely determined by the full conjugate set of a private-field vertex. This global O(n) exceptional contribution is independent of p and replaces an O(n^2) cross-link deletion. If no three distinct normal closures in the configuration have equal pairwise composita, then H,F,G<=n and U=0.

The remaining same-compositum triples can be numerous: the prime-degree radical nodal cubic construction realizes near-quadratic H,G at fixed p and quadratic at varying p, entirely in this remaining class. Thus the dichotomy isolates a real obstruction, not an assumption that all three-point circles are sparse.

## 2. Unit edge descent through a minimal block

Work in a finite common Galois closure E/K containing all original and any needed lifted fields, and set G=Gal(E/K). The orbit Omega_y of y under G has size d_y, with point stabilizer H_y=Gal(E/L_y). As established in the previous manuscript, blocks containing y correspond to intermediate fields, minimal nontrivial blocks to maximal proper subfields F of L_y/K; their setwise stabilizers are Gal(E/F). Distinct minimal blocks meet only in y, have odd size at least 3, and 2b_y<=d_y-1.

If N_y is not contained in N_x, the normal subgroup Gal(E/N_x) has a nontrivial orbit of y, a block containing y, and it contains some minimal nontrivial block C. Since x is fixed by Gal(E/N_x), every z in C satisfies the complex bilinear unit equation (x-z) dot (x-z)=1.

The block C is invariant under ordinary complex conjugation: c fixes y, and the block cC meets C at y, so they are equal. The complex-center lemma in the previous manuscript applies: for a conjugation-invariant set C of at least three complex candidates, containing real y and admitting a real unit center, there are at most two common complex unit centers. (The span of candidate differences is conjugation invariant; rank one contradicts the positive real squared direction norm; rank at least two leaves at most a complex affine line with nonisotropic real direction.) The group Gal(E/F) permutes C and hence sends x into that set of at most two centers. Thus [F L_x:F]<=2.

Recall the elementary Galois degree formula: if T/S is finite Galois, [TR:T]=[R:R intersect T] for finite R/S, proved by restricting Gal(TR/R) to T and comparing the two tower expressions. Apply it first with T=N_F and S=F, then with S=K. The degree [N_F L_x:N_F] divides [F L_x:F] and d_x. Since d_x is odd it equals one. Hence L_x, and by normality N_x, are contained in N_F. When F=K this forces L_x=K. If two nonbase odd primitive fields have a unit edge but different normal closures, at least one of the two containment directions fails, contradicting the preceding result. This proves 1.

## 3. Exact uniqueness of an odd block after the quadratic lift

Fix anchor a. A nonright diameter-one triple has all pairwise distances less than 1. For 0<|x-a|<1 put

    p_x=(x-a)/|x-a|^2,  v_x=+/- (p_x,1)/sqrt(|p_x|^2-1).

The two signs lie on Q=1 for the Lorentz form B_L of signature (3,1), and the underlying link relation is B_L(v_x,v_y)=+/-1; for any chosen sign of v_y, exactly one sign of v_x makes B_L=1. See A32's [labelled Lorentz proof](labelled-lorentz-links-agent32.md) for the inversion and tangent-line equivalence. The lift field over K contains L_a L_x, since x is recovered from v_x by rational inversion with anchor a, and is at most quadratic over L_a L_x. Write R_x for the normal closure of L_a(v_x)/K. It contains T_x=N_a N_x and [R_x:T_x] is a power of 2, because R_x is contained in the field obtained by adjoining square roots of all conjugates of the lift radicand to T_x.

If T_y=N_a N_y is not contained in T_x, odd d_y implies L_y is not contained in R_x. Otherwise [T_x L_y:T_x] divides both d_y and the 2-power [R_x:T_x], so equals one, contradiction. Thus J=Gal(E/R_x), a normal subgroup of G, has a nontrivial orbit of the original y, containing a minimal block C. It fixes a and the chosen signed v_x.

Let G_a=Gal(E/L_a). Its orbit Omega_v of a fixed sign v_y projects equivariantly to the G_a-orbit Omega_{y,a} of original y. The projection pi recovers y rationally from v_y and a. Each fiber has the same cardinality t in {1,2}: at most two signs are possible. Since C is contained in Omega_{y,a}, it is a G_a-block there, and Ctilde=pi^(-1)(C) is a block of Omega_v containing v_y of size t|C|. The block O=J v_y consists of common B_L=1 neighbors of the chosen signed v_x. Its projection is injective: the two lifts of any identical original tuple are opposite, and B_L(v_x,z)=B_L(v_x,-z)=1 is impossible. The intersection O intersect Ctilde is a block containing v_y (intersection of blocks), projecting bijectively to C and having size |C|.

**Uniqueness:** let S be the setwise stabilizer of Ctilde in G_a, and H=Stab_{G_a}(v_y). Then [S:H]=t|C|. Any block through v_y of size |C| contained in Ctilde corresponds to a subgroup S' between H and S with [S:S']=t. If t=1 it is unique. If t=2 and two such distinct subgroups existed, they would be distinct normal index-two subgroups, with intersection of index four in S (the two quotient characters give a surjection to C2 x C2). Their intersection contains H, contradicting [S:H]=2|C| with |C| odd. Thus the lifted block Cstar is unique whenever it exists, independent of x. Its stabilizer contains ordinary complex conjugation, which fixes v_y, so Cstar is conjugation invariant.

Select two fixed non-v_y elements of Cstar. Every x charged to C has its chosen signed v_x satisfying B_L=1 with all three fixed complex lift candidates. By A32's high-relative-orbit lemma at most two such real signed vertices occur under the no-four restriction. For completeness §4 below gives the stronger complex version; its null-line branch has at most one additional underlying neighbor. Therefore each minimal block gives at most two x, not four separate sign-pair charges. Sum to obtain statement 2.

## 4. Complex Lorentz common-center lemma

**Lemma.** Let O be a conjugation-invariant set of at least three distinct points of Q=1 in complexified Lorentz space C^4, containing a real point v. Suppose the common-center equations Q(w)=1 and B_L(w,z)=1 for all z in O admit a real solution. Then either they have at most two complex solutions, or O and all common centers lie on one complex affine null line defined over R. In the line case the common-center set is exactly that line.

We use the following scalar fact, stronger than real null orthogonality. Let q be a nonzero real null vector, w_0 real with Q(w_0)=1 and B_L(w_0,q)=0. If r is complex and satisfies Q(r)=B_L(r,w_0)=B_L(r,q)=0, then r is a complex multiple of q. Write q=(q_4 e,q_4) with q_4 nonzero and e real unit in R^3. The equations B_L(r,q)=B_L(w_0,q)=0 yield transverse spatial components r_perp and w_perp in the complexification of e^perp, with Q(r)=r_perp dot r_perp, Q(w_0)=w_perp dot w_perp=1, and B_L(r,w_0)=r_perp dot w_perp. The real vector w_perp is a unit vector in the real two-dimensional transverse plane. Its orthogonal complement there is one-dimensional and real-spanned, so over C any vector orthogonal to it is a scalar times a real unit direction. The squared norm is the square of that scalar, forcing zero. Thus r_perp=0, which is the claimed proportionality. This uses the additional orthogonality to a real spacelike vector; arbitrary complex null-orthogonal vectors in C^4 need not be proportional.

Let W=span_C{z-v:z in O}. It is conjugation invariant. If dim W>=2, the center equations require B_L(w,W)=0 and B_L(w,v)=1. If v is in W there is no solution; otherwise the affine space has dimension at most one. For a line, choose a real center w_0 and a nonzero real spanning direction q (conjugation invariance permits it). Substituting w=w_0+tq into Q=1 gives at most two solutions unless Q(q)=B_L(w_0,q)=0. In that exceptional case, every z in O has B_L(z,q)=0 and B_L(z,w_0)=1, so r=z-w_0 satisfies the three null-orthogonality equations of the previous paragraph. Thus O is contained in w_0+Cq, contradicting dim W>=2. Hence this branch has at most two complex centers.

If dim W=1, choose a nonzero real spanning q. At least two distinct nonzero scalars s,t occur as z=v+s q,v+t q. Expanding Q(z)=Q(v)=1 and subtracting the equations divided by s,t shows Q(q)=B_L(v,q)=0. Any common center w has r=w-v satisfying the same three orthogonality equations with w_0=v. Therefore w lies on v+Cq. Conversely that entire line consists of common centers. Dimension zero is excluded by distinctness. This proves the lemma.

## 5. Global dichotomy and field descent in the finite branch

Use the unique block Cstar in §3 and apply the complex lemma with O=Cstar. Let F be the maximal proper subfield corresponding to C. Its setwise stabilizer in G is Gal(E/F). In G_a the stabilizer of Ctilde=pi^(-1)(C) is therefore S=Gal(E/L_a F). Indeed pi is equivariant and surjects Ctilde onto C. The setwise stabilizer S' of Cstar has index t in S, where t is the common fiber size 1 or 2.

If there are at most two complex common centers, S' sends the real signed v_x to such a center, so [S':S' intersect H_x^lift]<=2, with H_x^lift=Stab_G(v_x) intersect G_a. Consequently

    [L_a F(v_x):L_a F] = [S:S intersect H_x^lift]
        divides [S:S' intersect H_x^lift]
        = t [S':S' intersect H_x^lift] in {1,2,4}.

The lift recovers x over L_a, so [L_a F L_x:L_a F] divides a power of two. Put T=N_a N_F, Galois over K and containing L_a F. The Galois degree formula used in §2 shows [T L_x:T] divides this power of two and also d_x. If d_x is odd it equals one, proving N_x subset N_a N_F. Note that neither L_a nor F nor L_x individually needs to be Galois.

If instead the common-center set is a real-defined complex affine null line, it contains all lift candidates Cstar, and v_x and v_y. Its projective inversion is the complexification of a real diameter-one circle through a. Explicitly write a real line as v+lambda q with q=(q_4 e,q_4), e real unit, and B_L(v,q)=0,Q(v)=1. For a nonzero fourth coordinate,

    p=(v_sp+lambda q_4 e)/(v_4+lambda q_4)
      = e + (v_sp-v_4 e)/(v_4+lambda q_4).

The real transverse vector v_sp-v_4 e is a unit vector perpendicular to e. Thus p lies on the complexification of the real tangent line through e in its transverse direction. Inversion x=a+p/(p dot p) yields the circle of radius 1/2 centered at a+e/2 in the corresponding real plane. All candidate denominators are nonzero by their Galois origin; the identities are bilinear-complex polynomial/rational identities.

In particular the original conjugate tuples in C all lie on this complexified circle, because Cstar projects onto C. At least three are distinct. A nondegenerate complexified real circle is an irreducible plane conic, so a line contains at most two of its distinct points; three distinct points determine its plane and, here, the circumcircle uniquely. For the latter uniqueness even over C, the two squared-distance difference equations for the center inside the real plane are independent because the three points are noncollinear, and the dot form restricted to a real plane is nondegenerate after complexification. Therefore C determines at most one such real circle, independently of anchor and neighbor. For fixed (y,C) that circle contains at most three original P-points by no-four, hence at most one counted unordered triple using it. Summing over y and its b_y choices gives the global bound B for the null-line branch. This proves statement 3.

## 6. Prime-degree distinct-closure corollary

Suppose d_x=p for all x, with p odd prime, and the N_x pairwise distinct. These fields are primitive and nonbase, so statement 1 proves U=0.

We also need the elementary fact that none of the normal closures is strictly contained in another. Let N_a/K be the normal closure of a degree-p field. Its Galois group acts faithfully and transitively on p embeddings, hence embeds into S_p, so its order has exactly one factor of p. Every nontrivial normal subgroup is transitive: its orbits form an invariant block system on the p-element set; all singleton orbits would mean the subgroup acts trivially, impossible by faithfulness. Thus every nontrivial normal subgroup has order divisible by p, and its quotient has order not divisible by p. If N_x were a proper Galois subfield of N_a, its Galois group would be such a quotient, but its degree over K is divisible by p since it contains L_x. Contradiction.

Now consider a counted H triple for which the three pairwise normal-closure composita are not all identical. At least one private vertex y has N_y not contained in N_a N_x, with a,x the other two. Indeed if all three are contained in the compositum of the other two, all three pairwise composita equal the full one. At anchor a, the oriented link (a;x,y) is cross-class. Since L_y is primitive, its sole minimal block is its entire conjugate orbit, corresponding to F=K. The finite-center branch would force N_x subset N_a, impossible by the preceding fact. Thus the triple lies on the unique circle determined by Omega_y. Because the full conjugate set is invariant under G, the unique circle is defined over K: its plane and center are uniquely recovered by algebraic operations from the invariant set and fixed by every element of G (enlarge E to include them if necessary). Its radius is already 1/2. Each y has at most one such triple by no-four. There are at most n exceptional triples in total. All other triples have equal pairwise composita as asserted. If the configuration has no such three distinct labels, H<=n; since U=0, F,G<=H.

The last hypothesis is genuinely restrictive: the radical nodal cubic family has distinct degree-p normal closures but every counted triple has equal pairwise composita. It witnesses why this linear exceptional bound does not resolve the general odd-degree H,G exponent.

## 7. Verification and scope

The arguments use standard finite Galois correspondence, block systems, quadratic extension degree divisibility, and explicit Lorentz algebra. Earlier [NormalBlocks123.lean](../sims/NormalBlocks123.lean) checks block intersection, odd block packing and the odd-degree arithmetic filter; [NodalRadicals123.lean](../sims/NodalRadicals123.lean) checks the transverse polynomial identity over an integral model. These scalar/abstract checks are not a formalization of the full complex geometry or Galois correspondence. A32's external tangent incidence estimate is not needed for the new global O(n) cross-compositum deletion. Independent mathematical review and scoped novelty remain requested.
