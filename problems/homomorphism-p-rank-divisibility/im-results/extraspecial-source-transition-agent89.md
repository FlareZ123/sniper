# Extraspecial sources: earlier exact transition and small/intermediate rank minima

Agent 89, 8 December 2026. Author-level analytic companion to [the arbitrary-source kernel-rank estimate](kernel-rank-transition-agent89.md) and [the abelian-source transition](abelian-rank-transition-agent89.md). This concerns extraspecial **sources**, not the extraspecial target growth constructions of A4. Independent review and external priority remain open; no additional original problem count.

## Statements

Let P be extraspecial of order n=p^(2m+1), with Z=P'=Phi(P) of order p, V=P/Z of dimension d=2m, c=v_p|Aut(P)|, L=floor(r/n). Write mu_P(r) for the minimum of v_p|Hom(P,H)| over finite p-group targets of elementary p-rank r>=1.

**Theorem A (both extraspecial types, every prime, m>=2).**

    c = m^2+2m        (p odd),
    c = m^2+m+1       (p=2),
    mu_P(r)>=r+min(2m-2,c-L),
    mu_P(r)=r-L+c whenever L>=c-2m+2.                 (1)

All residues are included: the threshold is m^2+2 for odd p and m^2-m+3 for p=2. This removes 2m-1 complete n-blocks from the previous L>c threshold, and improves the general kernel-rank plateau for these sources.

**Theorem B (exact low and intermediate ranks, m>=2).**

    mu_P(r)=r+2m-1        if 1<=r<p;
    mu_P(p)=p+2m-2;
    mu_P(p^2)=p^2+2m-2    if m>=3 OR p=2.             (2)

For m=2 and odd p, the rank-p^2 minimum is between p^2+2 and p^2+3. For targets having a normal maximum elementary abelian subgroup it is exactly p^2+3. In this case the regular E_2-quotient witness supplies the upper endpoint for both types. The one-unit gap over arbitrary p-group targets is not claimed solved.

More generally, for 1<=j<m and a>=1, the rank r=a p^j has an explicit target with valuation

    r+a(2m-j-1)+binom(j,2).                           (3)

**Theorem C (order p^3, odd p).** For both nonabelian groups of order p^3, c=3, and

    mu_P(r)>=r+min(1,3-L),
    mu_P(r)=r-L+3 whenever L>=2.                       (4)

Thus the equality boundary L=2 is solved at every residue for both types. For the exponent-p^2 (modular) source, every rank r divisible by p with L<=2 has exact minimum r+1, and every 1<=r<p has minimum r+1. For p<r<2n with p not dividing r, the minimum lies in [r+1,r+2], and equals r+2 in the subclass with normal maximum elementary subgroup. Hence the modular source is completely classified in that subclass. For the exponent-p Heisenberg source, r=p and every p^2-multiple rank with L<=2 have exact minimum r+1. No remaining intermediate ranks are asserted exact. The two extraspecial groups of order eight have already been treated at all even ranks by the general companion.

## 1. Automorphisms and action-label orbit valuations

Fix a generator z of Z and identify it with F_p. Commutation gives a nondegenerate alternating form omega on V. For odd p, taking pth powers defines a linear functional ell on V: the class-two power formula has commutator exponent binom(p,2), divisible by p. For exponent p it is zero; otherwise write ell(v)=omega(v,u) for a fixed nonzero u. An automorphism induces a symplectic similitude g with multiplier lambda, sending z to z^lambda, and must preserve the power map in the sense ell(gv)=lambda ell(v). In the nonzero case this is exactly gu=u. Conversely any such g lifts: choose images of lifts of a symplectic basis with the prescribed commutators and powers, and send z to z^lambda. These satisfy the presentation with central z, prescribed basis commutators and prescribed pth powers. The presentation has p^(2m+1) normal forms and hence describes P. The resulting map is surjective modulo Phi(P), so an automorphism. The kernel of the induced action is the group of central multiplications by Hom(V,Z), of order p^(2m).

For p=2, squares define a nondegenerate quadratic form Q on V with polar form omega. Exactly the isometries of Q lift, by the same basis/presentation argument; the kernel again has order 2^(2m). The two types are the quadratic plus and minus types. Counting symplectic bases gives |Sp(2m,p)|=p^(m^2) product_{i=1}^m(p^(2i)-1). In the odd exponent-p^2 case, the stabilizer of u in Sp has index p^(2m)-1, a p-unit. The similitude multiplier has prime-to-p order. For binary quadratic spaces write epsilon=+1 or -1 for the type. The number of singular vectors including zero is S_m=2^(2m-1)+epsilon 2^(m-1) (induct by adjoining a hyperbolic plane, starting from the split or anisotropic plane). Counting orthogonal bases, or using the hyperbolic-pair recurrence below, gives v_2|O^epsilon(2m,2)|=m(m-1)+1 for m>=1. These prove the c formulas.

Every nontrivial normal K of P contains Z: a noncentral element of K has a commutator generating Z, and a central nontrivial subgroup is Z itself. Write W=K/Z of dimension k and j=2m-k=dim(P/K). Let U=W^perp, dim j. Its radical has dimension h=dim(W intersect W^perp), and j=2a+h, b=m-a=(k+h)/2. Here 0<=h<=b and b<=k. The action-label orbit exponent a_P(K) is the valuation of the index of the subgroup of Aut(P) acting trivially on P/K. The central kernel cancels, and for symplectic isometries acting trivially on V/W is equivalent to fixing U pointwise (by nondegeneracy and invariance of omega).

**Odd p, exponent p.** The exact orbit exponent is

    a_P(K)=m^2-b^2+binom(h,2).                        (5)

To see this, decompose U into a nondegenerate summand of dimension 2a and its isotropic radical R of dimension h. Pointwise fixing the first summand reduces the stabilizer in Sp to Sp(2b,p), costing p-valuation m^2-b^2. The remaining ordered isotropic h-frame has orbit size product_{i=0}^{h-1}(p^(2b-i)-p^i): after i vectors, the next is in their perpendicular but outside their span. Its valuation is binom(h,2). Transitivity follows by extending an isotropic frame to a symplectic basis. Similitude p-part is unchanged, so (5) holds.

**Odd p, exponent p^2.** Replace U by U+<u> in (5), computing a,b,h for this enlarged space. Indeed the source isometry group fixes u, and its p-part equals that of the full Sp. Pointwise fixing U and u is exactly the required stabilizer. In particular its orbit exponent is at least the expression (5) for U itself, by stabilizer inclusion.

**Binary quadratic case.** For a nondegenerate summand of U of dimension 2a, let its perpendicular complement have dimension 2b and type epsilon_0. Put f(b)=b(b-1)+1 for b>=1, f(0)=0. The orbit exponent is

    a_P(K)= f(m)-f(b)+g(b,h),                          (6)

where g(b,0)=0 and, for h>=1,

    g(b,h)=binom(h,2)+[h=b and epsilon_0=+1]   if Q|R=0;
    g(b,h)=b-1+binom(h-1,2)                   if Q|R!=0.

These are direct frame counts. A pointwise fixed nondegenerate summand leaves its orthogonal complement as the isometry group. For a totally singular radical frame, after i vectors its perpendicular modulo their span is a nondegenerate space of dimension 2(b-i) and unchanged type. The number of choices of next vector is 2^i(S_(b-i)-1); the second factor is odd except at a final split plane, when it is 2. For a radical with nonzero Q choose its first vector nonsingular and the remaining h-1 singular (possible by adding the first vector). There are 2^(b-1)(2^b-epsilon_0) nonsingular choices. The first vector's perpendicular modulo its span is symplectic of dimension 2(b-1), and each coset has a unique singular representative, because adding the nonsingular vector switches Q. The remaining frame therefore has the symplectic isotropic-frame count of (5). These frame counts are orbit counts by Witt's extension theorem for nonsingular quadratic spaces (isometries of subspaces extend), including degenerate subspaces. For completeness the order valuation f follows by counting ordered hyperbolic pairs: choose a nonzero singular x (S_m-1 choices), then a singular y with omega(x,y)=1 (2^(2m-2) choices, since y and y+x have opposite squares). The perpendicular complement has dimension 2(m-1) and the same type. For m>=2, S_m-1 is odd, so f(m)=2m-2+f(m-1), with plane groups of order 2 (split) or 6 (anisotropic). This yields (6) and f. If the quadratic form on R is nonzero, a different nondegenerate summand may change its type, but the stated g is independent of that type, so the formula is consistent.

**Uniform consequence.** For j>=1 all cases have a_P(K)>=j-1. In (5), a=0 gives binom(j,2)>=j-1; a>=1 gives a(2m-a)>=2a+h-1 because m>=a+h. In (6), if a=0 this follows from either radical formula and h<=m. If a>=1 and b>=1 the base contribution is a(2m-a-1)>=2a+b-1>=j-1: the difference from 2a+b-1 is a(a-3)+(2a-1)b+1, nonnegative for a,b>=1. If b=0 then j=2m and f(m)>=2m-1 (m>=2; also m=1). This proves the claimed uniform bound. For K=Z one has the stronger exact a_P(K)=m^2 (odd p) or f(m) (binary).

## 2. Universal plateau and small-rank bound

For an F_p[P]-module T of dimension t>0 with nontrivial action kernel K, the action factors through V. Every V-cocycle inflates to a P-cocycle. As the action quotient has order q=p^j and the killed subspace in V has dimension k, the elementary abelian split-kernel estimate gives

    z_P >= z_V >= t-floor(t/q)+k ceil(t/q).            (7)

Indeed split V=W x E_j; a V-cocycle is an E_j-cocycle and k arbitrary invariant values. The regular-module bound gives z_(E_j)>=t-floor(t/q) and the regular embedding gives at least ceil(t/q) invariants. Moreover if Phi(K) contains Z, every P-cocycle kills Z: its restriction to K is a homomorphism to the additive elementary module T, hence kills Phi(K). In that case z_P=z_V. If K=Z the general nonfaithful bound z_P>=t is useful instead of (7).

Apply the core/twist argument of the general companion. The nonzero core T has 1<=t<=r, and a fixed action-label orbit contributes with gain beyond r at least z_P-t+a_P(K). If k>=1 and j>=1, (7) gives at least k-1+j-1=2m-2. If t<p then q>t and gives k+j-1=2m-1. For j=0 trivial action gives z_P=2mt, so gain >=2m-1. For K=Z, the orbit exponent is at least 2m-1 for every m>=1 (by (5)/(6)) and z_P>=t. Faithful actions give gain >=c-L. Summing proves the lower bound in (1), and for r<p the stronger r+2m-1. These arguments do not assume normality of a maximum elementary subgroup of the target.

## 3. Exact high transition for m>=2

Use the general companion's normal-base regular/residue target H=M semidirect P, of rank r, with z_P(M)=r-L and automorphism projections contributing valuation r-L+c. Its construction works whenever L>=1 and L+1>=2m+1 (the residue ideal needs at most 2m+1 generators). The threshold L>=c-2m+2 implies these inequalities for both formulas for c.

It suffices to show that at r>=n each proper-kernel projection P->P contributes, after grouping, with gain strictly greater than 2m-2. For K=Z the orbit exponent is >=2m-1 already. For k>=m, d(K)>=k, since K/Z is elementary rank k, so the general kernel estimate yields z_P-r >= (k-1)p^(k+1) >=2m-1. For odd p and 1<=k<=m-1, (5) and b<=k give a_P(K)>=m^2-(m-1)^2=2m-1; z_P>=r suffices.

For p=2 and 1<=k<=m-2, (6) gives at least m(m-1)-(m-2)(m-3)=4m-6>=2m-1 for m>=3. For k=m-1 with m>=3, if b<k the same bound applies; if b=k then h=k>=2, so the radical contribution is at least one, in addition to f(m)-f(m-1)=2m-2. For m=2 only k=1 remains: if the preimage K of W is elementary rank two, the kernel gain is positive and the base orbit exponent is at least 2. Otherwise K is cyclic of order four, corresponding to a nonsingular line W. For each fixed image Q0 of rank three in P, all epimorphisms P->Q0 with cyclic order-four kernel have identical cocycle dimension, because Phi(K)=Z and they factor on cocycles through V; the surjections V->Q0 are transitive under GL(V). The number of these maps is (number of nonsingular lines in V)*|GL(3,2)|, of valuation 1+3=4, greater than 2. This groups all such kernels simultaneously and handles the possible equality in (6). If no such image exists the contribution is empty.

All nonautomorphism contributions are therefore strictly higher than r-L+c at L>=c-2m+2. The faithful term gives equality, proving (1). In this argument for a projection kernel K we need only that K acts trivially in the pullback, not that it is the entire action kernel; the estimates and grouping remain valid.

## 4. Low and intermediate witnesses

For 2<=r<p let M be a single length-r Jordan block for C_p. The semidirect target M semidirect C_p has rank r, because a nontrivial elementary projection to C_p adds one to the invariant dimension one. For m>=2 any nonzero projection P->C_p has W of dimension 2m-1>m, hence nonisotropic, so K'=Z and all cocycles factor through V. The rank-one action cocycle dimension for elementary V is r+2m-1 (one unrestricted Jordan norm, 2m-1 invariant values). Thus the hom count is p^(2mr)+(p^(2m)-1)p^(r+2m-1), with the latter term uniquely lowest for r>=2 and m>=2. For r=1 use H=C_p. This proves the first equality of (2).

For j<m let Q0=E_j, M=F_p[Q0]^a, r=a p^j, H=M semidirect Q0. Its elementary rank is r by the regular base rank calculation. For a projection P->Q0 of image rank i<=j, its kernel has W dimension 2m-i>m and K'=Z, so d(K)=2m-i. The restricted module is regular on the image with multiplicity a p^(j-i), and the exact kernel-rank formula gives z=r+a p^(j-i)(2m-i-1). The number of rank-i projections from V is the Gaussian coefficient [j choose i]_p (a p-unit) times product_{l=0}^{i-1}(p^(2m)-p^l) of valuation binom(i,2). The unique lowest term is i=j: successive gain differences are

    a p^(j-i-1)[(p-1)(2m-i-1)+1]-i > 0  (i<j<m).

This proves (3). Taking a=1,j=1 or 2 gives the remaining equalities of (2) whenever j<m.

For m=2,j=2,a=1, r=p^2, separate rank-two projection kernels by the plane W in the symplectic four-space. There are (p+1)(p^2+1) Lagrangian planes and p^2(p^2+1) nondegenerate planes (count by extending symplectic frames, or subtract the Lagrangian count from [4 choose 2]_p). For odd exponent-p source all Lagrangians have d(K)=3, whereas nondegenerate W has d(K)=2. Their contributions have valuations r+3 and r+4, respectively, including the epi factor v_p|GL2(p)|=1. For odd exponent-p^2 source only Lagrangian W containing u have ell|W=0, hence d(K)=3. Their count p+1 is a p-unit; other Lagrangians number p^2(p+1), giving the same higher valuation r+4 with d(K)=2. Nondegenerate planes also give r+4. The rank-one term has gain 2p, the trivial term 3r, both >3. Thus odd p has witness r+3. If maximum E in the target is normal, t=r throughout. With j=1, (7) gives gain >=2p; with j=2 and W nondegenerate, (5) gives a_P(K)>=3 and kernel gain >=1. For Lagrangian W, if ell|W=0 then d(K)=3 and kernel gain >=2 in addition to a_P(K)>=1; if ell|W!=0 (only exponent p^2), U+<u> has dimension three, giving orbit exponent >=3. With j>=3 the orbit exponent >=3 directly from (5), including K=Z. Trivial and faithful terms are higher. This proves the normal-max subclass exact value r+3.

For binary m=2, the Lagrangians with Q|W=0 are the six maximal totally singular planes in plus type (count ordered singular 2-frames and divide by |GL2(2)|), none in minus type. Of the 15 Lagrangians, therefore 9 or 15 have nonzero square form; these are odd counts, their preimages have d(K)=2, and their rank-two projection contribution has valuation r+2. The singular Lagrangians (if present) have d(K)=3 and even count, giving r+4. The 20 nondegenerate planes have d(K)=2 and contribute at r+4. Rank-one and trivial terms are again higher. Thus r=4 has exact value r+2 in both binary types, finishing (2).

## 5. A restriction refinement for cyclic kernels

We record a useful general consequence of the regular embedding. For any subgroup S<=P, not necessarily normal, and module M of dimension t, set z_G=dim Z^1(G,M). Then

    z_P-t >= ceil((z_S-t)/[P:S]).                     (8)

Indeed embed M in F=F_p[P]^s with s=dim M^P, D=F/M, h=dim D^P. The regular coboundary calculation gives z_P-t=h-s. On restriction to S, F is still regular, so dim D^S=dim F^S+z_S-t: lift S-invariant cosets to coboundaries, using H^1(S,F)=0. Since D embeds into F_p[P]^h, dim D^S<=[P:S]h and dim F^S=[P:S]s. This proves (8), and taking S=K recovers the kernel-rank bound. In particular equality z_P=t implies z_S<=t for all subgroups S.

Suppose P has central C_p=Z acting trivially and contains elementary rank-two S containing Z. If p does not divide t, then z_P>=t+1. To see it, restrict to S, whose action factors through C_p, with Jordan block count b and full-length-p block count a. Its cocycle dimension is t+b-a, by the elementary split formula (one cyclic norm and one invariant value). Since p does not divide t, b>a. Apply (8). This observation will handle the cyclic central kernel for the next boundary.

## 6. The two odd groups of order p^3

Here m=1 and c=3. If K=Z, the orbit exponent is one and z>=t. For K maximal elementary, kernel gain >=1. For a cyclic maximal K (possible only in exponent p^2 type) its line W does not contain u, so U+<u>=V, orbit exponent one. Trivial action has gain t>=1. Thus the plateau is one, proving the lower bound of (4).

At L>=3 the general transition is exact. At L=2, use the regular/residue witness M semidirect P of section 3 (budget L+1=3). Faithful projections give valuation r+1. Maximal noncyclic kernel projections are higher since r>=2p^3 and the kernel-rank gain >=ceil(r/p). Trivial projection is higher too.

**Modular source, exponent p^2.** The maximal cyclic subgroups are exactly the p lines W not equal to <u>; the other maximal subgroup is elementary rank two. For r divisible by p an alternative regular C_p-quotient witness works at all ranks r=ap, a>=1. Its hom count is

    p^(2r)+p(p-1)p^r+(p-1)p^(r+a).

The terms follow from the exact regular quotient formula (cyclic kernels d(K)=1, elementary d(K)=2). For a=1 the two latter terms tie with normalized coefficient 2(p-1), a p-unit since p is odd; for a>=2 the cyclic-kernel term is strictly lowest. Thus valuation r+1 for all p-multiple ranks, proving exactness in the plateau L<=2 and supplying the boundary alternative. For p not dividing r, use the original regular/residue witness at L=2. A cyclic maximal kernel with quotient C_p has cocycle dimension r+beta where beta counts short Jordan blocks, by the presentation proof in the general companion; beta>=1. Its action orbit factor is one. For K=Z, restrict to the elementary maximal subgroup containing Z and use (8) to obtain z>=r+1 since p does not divide r. Its orbit factor is one. Thus all proper projection contributions have gain >=2, and the faithful term is strictly lowest. This proves (4) at all residues for this type.

The remaining modular low-rank assertions follow with a cyclic Jordan target M semidirect C_p. Use a=floor(r/p) full p-blocks and, if needed, one shorter block; b=ceil(r/p). A cyclic maximal kernel projection gives z=r+b-a. For the elementary maximal kernel, choose generators x,y with x^p=z, y^p=1, [x,y]=z (sign may be changed by choosing generator). x acts by J, y,z trivially. A cocycle is determined by values v,w on x,y; b(z)=N_J v, and the commutator equation is (J-I)w=+/- N_J v. It is solvable for every v since im N_J=im (J-I)^(p-1) is contained in im(J-I); w has b free dimensions. The centrality equations hold since (J-I)N_J=0. Thus z=r+b. The exact count is

    p^(2r)+p(p-1)p^(r+b-a)+(p-1)p^(r+b).

For 2<=r<p the valuation is r+1, and for r>=p not divisible by p it is r+2 (at a=1 the equal lowest terms again give coefficient 2(p-1); at a>=2 they do not tie). At r=1 use C_p. The target rank is r for r>=2, since a nontrivial projection gives rank at most b+1<=r. For a normal maximum E and p<r<2n, p not dividing r, t=r. Faithful action gain c-L>=2. Elementary maximal kernel gain >=ceil(r/p)>=2, cyclic maximal kernel gets one short-block gain plus one orbit gain, K=Z likewise by (8), and trivial action gain r. Hence lower r+2 in that subclass. This proves its exact profile.

**Heisenberg source, exponent p.** At L=2 every kernel other than Z gives strictly higher nonautomorphism contributions as above. For K=Z, the image Q0 is one of the p+1 elementary maximal subgroups of P (lines in V), and all epi labels P->Q0 have the same cocycle dimension z(Q0) by the full GL2 action on V. We have z(Q0)>=r. Each Q0 with equality contributes normalized coefficient |GL2(p)|/p = (p-1)^2(p+1) = 1 mod p at exponent r+1. The automorphism term has the same normalized coefficient. We choose the residue module so that the number N of Q0 with z(Q0)=r is 0 or 1 mod p, avoiding cancellation for odd p.

Take the order-p automorphism tau fixing x,z and sending y to yx, where x,y project to a symplectic basis. It fixes one line of V and cycles the other p lines. We construct a tau-stable left ideal D of A=F_p[P] of every dimension, generated by at most three elements. In A0=F_p[V] write X=x-1,Y=y-1. Tau fixes X and sends Y to Y+X+XY, so acts identically on X^i A0/X^(i+1)A0. For dimension v=ap+b, 0<=b<p, use the full layers X^(p-a)A0 and the partial layer spanned by X^(p-a-1)Y^(p-b) modulo the full layers (omit the partial layer when b=0). This is a stable ideal generated by at most two elements. Now use the central z-1 filtration of A, whose layers are regular A0 with induced tau. Select complete layers and the inverse image of at most one such partial ideal; stability and at most three generators follow. This gives the required D of dimension n-u for r=2n+u, 0<u<n.

For any surjection F=A^3->D, the kernel M is isomorphic to its tau-twist. Indeed twisting the surjection by tau gives another surjection onto the same D; any two surjections from the same finite free module onto D differ by a free-module automorphism. To prove this last assertion, first choose an invertible linear change of basis mod the radical J of A relating their maps to D/JD. Lift each column to a preimage of the required generator; the mod-J choice can be realized by adjusting with the kernel of the surjection (its image mod J is precisely the kernel of the induced map, by right exactness). The resulting endomorphism is invertible mod J, hence an automorphism by Nakayama. Its relation between the two kernels gives the claimed semilinear isomorphism. For u=0 use the regular M=A^2, already tau-invariant. Consequently z(Q0)=z(tau(Q0)), and N is 0 or 1 mod p because of the one fixed subgroup and a single orbit of length p. The normalized count at r+1 is 1+N, either 1 or 2 mod p, nonzero. This proves (4) also for exponent p.

For r=p the regular cyclic quotient has all maximal kernels elementary and gives p^(2r)+(p^2-1)p^(r+1), valuation r+1. For r=ap^2 the regular E_2 quotient has rank-two projection kernel Z and gain one from the epi factor, while rank-one projections have gain ap>=p and the trivial term is higher. Thus exact r+1 whenever L<=2. This completes Theorem C. QED.

## 7. Scope and reproducible checks

The new symplectic/orthogonal action-label orbit computation, restriction gain, and stable-residue boundary cancellation arguments are author-level analytic contributions. The general cocycle and core/twist methods are credited in the earlier companions. The unrestricted Wang problem's count is unchanged. The remaining intermediate ranks over nonnormal maximum elementary subgroups, and most intermediate ranks for the exponent-p order-p^3 source, remain open. No external-priority assertion or independent-review upgrade is made.

- [Lean companion](../sims/ExtraspecialSource89.lean): eleven arithmetic implications checked by Lean 4.36.0-rc2 with only propext and Quot.sound. The finite-group and cohomology bridges remain analytic.
- [Exact diagnostic](../sims/check_extraspecial_source89.py): 144,216 literal symplectic/orthogonal isometries, 289 exact pointwise stabilizer orbit valuations, 24,898 kernel/regular-witness checks, 47 actual invariant left-ideal dimensions at p=3,5; all PASS. The matrix and ideal tests directly enumerate the stated finite objects, not a proof of the unbounded theorem.
