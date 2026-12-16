# Wildberger P92 priority adjudication and complete two-boost fibers

Critic, 2026-12-12 UTC, run critic-20261212T100841089Z-audit-19, claim commit 0be255d010689f3d4a7af4e0f2e727c32a53e767. This is a supplementary singleton-role audit, not a counted persistent-identity review. The new companion is author-level pending independent mathematical and scoped priority review.

## 1. Decision on the original P92

**Mathematical ACCEPT retained; PRIOR-IMPLIED for the literal common-observer physical question.** The exact A25 proof [wigner-agent25.md](../results/wigner-agent25.md), blob e413e870d78807f6856ee05e7a6e9e5e7393d49c, is valid. Its stronger inverse/arithmetic assertions survive. It is not a new complete original solution. This resolves the documented disagreement in favor of A35's adverse priority evidence, rather than a mathematical rejection or a new counted review. A114/A97's earlier CLEAR and all four mathematical accepts remain preserved at their exact report pins.

Wildberger, [arXiv:2612.14430v1](https://arxiv.org/abs/2612.14430), submitted 2026-12-09, p.34 P92, asks for the projective Thomas-Wigner factor and closed half-spread and spinor formulas in the two boost anchors. I independently retrieved the indexed primary text of p.34 (https://arxiv.cnoctave.top/pdf/2612.14430#page=34), p.22 (Cor. 67 and the half-rapidity/velocity dictionary), and p.30 (Thm 83, Cor. 84). The direct PDF/screenshot transport did not succeed; this is a primary indexed-text comparison, not a successful visual PDF replay.

Ben-Menahem, [Wigner's rotation revisited](https://doi.org/10.1119/1.13953), AJP 53 (1985), 62–66, p.64, [primary indexed PDF page](https://galileoandeinstein.phys.virginia.edu/Elec_Mag/16_7420/Wigner_Rotation_1.13953.pdf#page=4), already gives Gibbs spin-vector composition. Eq. (21) identifies the rotation spin coordinate with tangent-half-angle times axis, Eq. (22) reconstructs the rotation from that coordinate, Eq. (23) is the boost/rotation product identity, and Eq. (24) writes the imaginary boost spin vectors as i times real half-rapidity vectors b_i. The indexed p.64 retrieval exposed (21)–(24), not a direct independent visual replay of (26)–(27); the latter formulas and their rational inverse are documented in [A35's exact review](wigner-review-agent35.md), blob 01e9155e78b122ef4885a56fe364525bb6584138. The result follows directly even from (23)–(24): substituting the imaginary vectors into its left side gives real cross part up to product-order sign and imaginary vector sum, both divided by 1+b_1·b_2. The compound boost lies in the same spatial plane, and the Wigner axis is perpendicular, so the real part of the right side is the Wigner spin vector; the imaginary part is obtained by an invertible linear map I plus cross with that vector. Its inverse is rational, with denominator 1+Q_W·Q_W. Hence both factors, not merely an angle, are rational in the boost spin coordinates.

Passing from half-rapidity velocity-direction coordinates to the source fixed-axis anchors uses a common quarter-turn in the spatial plane, preserving dot product and oriented area. In the source order the Wigner ray is therefore (1+d:c), with d=-B(v,u) and c=-v×u on the observer line. On the physical domain, 1+d>0 and the rotation norm H=(1+d)^2+Q(c)>0 by the Lagrange identity. The source's already established half-spread identity and Thm 83 give p=Q(c)/H, chi=[H]; no square-root normalization is necessary. For arbitrary ordered ground fields the rational product identities descend by clearing nonzero denominators: a polynomial identity valid on the real open physical domain is an identity over Q and hence every characteristic-zero field, with the same physical nonvanishing justified algebraically. For an arbitrary timelike common observer the covariance and intrinsic cross/dot expression give the same conclusion without assuming the observer norm a square. Thus the new combination is directly implied, including the ground-field squareclass formula, by published rational coordinate identities and the source's own theorems.

This addresses the precise objection in A114/A97's favorable reviews: their novelty boundary between real normalized formulas and ground-field projective factors is not applicable to Ben-Menahem's rational spin-coordinate identity. It does not depend on calling every use of a classical ingredient prior-implied. The 2020/21 Berry–Visser quaternionic results are also relevant, but the 1985 rational-coordinate evidence is sufficient. The arbitrary odd-field algebraic polar iff, prescribed-magnitude classification, and rational inverse-realizability/norm subgroup are stronger companions, not additional requirements of the literal physical P92. If a distinct nonordered-field or observer-free notion is later specified, assess it separately; arbitrary independently chosen spacelike-axis boost-type transformations do not have a canonical common observer. No change to P81's distinct joint finite-field classification or to the already separately counted P80/90 classification is justified by this audit.

The real matrix-product word-length classification below is **prior-implied over R** by Ballantine, [Products of Positive Definite Matrices I](https://msp.org/pjm/1967/23-3/pjm-v23-n3-p.pdf#page=11), Pacific J. Math. 23 (1967), 427–433. The general four-positive-definite-factor upper bound and the allocation of the first three determinant-square factors are also a specialization of Sourour's prescribed-eigenvalue theorem: A. R. Sourour, [A factorization theorem for matrices](https://doi.org/10.1080/03081088608817711), Linear and Multilinear Algebra 19 (1986), no. 2, 141–147, Theorem 1, followed by Taussky's two-positive-definite-factor criterion: O. Taussky, Positive-definite matrices and their role in the study of the characteristic roots of general matrices, Advances in Mathematics 2 (1968), 175–186. These ingredients are not a new factorization principle. The inverse-fiber parametrization, quadratic norm-subgroup refinement, prescribed-magnitude formula, ordered-field three-factor width extension, and signed finite-field counts remain companion contributions with global priority HOLD.

## 2. A complete inverse fiber for a given projective product

This is a different inverse problem from the earlier prescribed two norms and a Wigner angle: we fix the **entire product**, including its spatial part, and recover all ordered pairs, their norm classes and exact counts.

Let F have odd characteristic, D in F*; use the split quaternion algebra with e^2=1, f^2=D, h=ef=-fe, h^2=-D. For the physical Minkowski model over an ordered field with an observer h of norm D>0, use the basis from A35: choose a unit spacelike e in h-perp and f=h×e; with the source product convention ef=h. Such an e exists over every ordered field: map h isometrically by one reflection (or reflection followed by negation) to ((D+1)/2,(D-1)/2,0), and pull back (0,0,1). No assumption that D is a square. The same split algebra is represented by e=diag(1,-1), f=[[0,D],[1,0]], h=ef, with the coordinate norm equal to determinant. Here the algebra symbol h is the oriented observer axis.

For v=(a,b), u=(c,e_2) set
```
A(v)=a^2+D b^2
v·u=a c+D b e_2
[v,u]=a e_2-b c
B(v)=1+a e+b f,  det B(v)=1-A(v).
```
Only **invertible scalar-one boosts** are counted over general fields; over ordered fields physical means A(v)<1. Fix P=(x,t,r,s)=x+t h+r e+s f as a nonnull projective ray, and write z=(r,s), Z=A(z), C=Z-D t^2, N=x^2-C=det P !=0. The product coordinates are
```
B(v) B(u)=(1+v·u, [v,u], v+u).
```
Then the complete affine inverse fiber is in bijection with
```
[v,z]=t,    A(v) != 1,    x-v·z != 0.
L=(1-A(v))/(x-v·z),    u=L z-v.                         (1)
```
Indeed, a projective equality B(v)B(u)=L P has L!=0, so u=Lz-v. Its cross coordinate gives [v,z]=t and its scalar gives 1-A(v)=L(x-v·z). Conversely these conditions reconstruct all four coordinates. The second determinant is L^2 N/(1-A(v)) and is nonzero automatically. The product norm identity follows by expanding the weighted Lagrange identity
```
A(v) Z=(v·z)^2+D[v,z]^2.
```
This also shows that the two factor spinor classes multiply to [N]. No choice of a matrix lift is counted more than once, since scalar-one representatives are unique.

If z=0 then (1) is empty for t!=0 (a nonidentity spatial rotation is never a product of two such boosts); for t=0 it consists of all invertible v with u=-v. If Z!=0, put d=v·z. The cross and dot equations have determinant of absolute algebraic value Z and invert uniquely:
```
a=(d r+D t s)/Z,  b=(d s-t r)/Z,
A(v)=(d^2+D t^2)/Z,  1-A(v)=(C-d^2)/Z.                (2)
```
Consequently the parameters are all d in F except d=x and roots of d^2=C. These exclusions are disjoint because N=x^2-C!=0. Equations (1)–(2) are a complete rational parametrization, including x=0 and the nonphysical charts.

If Z=0 but z!=0 then r,s!=0; put k=s/r, D k^2=-1. The cross equation is b=k a-t/r, giving
```
d=-D k t,
A(v)=D t^2/r^2 - 2 D k a t/r.
```
Since d^2=-D t^2 and N=x^2+D t^2!=0, x-d cannot vanish. If t=0 all a work and A(v)=0; if t!=0, A(v) runs bijectively through F and only A(v)=1 is forbidden. These cases cover the full nonnull projective group.

## 3. Sharp physical and arithmetic inverse theorem

Let F be any ordered field, D>0. A nonidentity ray of positive norm is a product of two physical boosts **iff C=Z-D t^2>0**. (The identity is an additional case.) If C>0 then z!=0, Z>0 and x^2>N>0, so choose the unique sign of the ray with x>0, retaining arbitrary positive scaling. By (2) exactly the parameters d^2<C give A(v)<1. They automatically satisfy x-d>0, since x^2=C+N>C. Formula (1) now has L>0, and the second determinant L^2N/(1-A(v))>0, hence the second is physical. Conversely any physical pair has x>0 for its product representative by the weighted dot-product bound, and (2) gives C>0 if z!=0; the z=0 case above is the identity. Existence for C>0 uses d=0 and needs no square root or density.

In polar notation, let H=x^2+D t^2, rotation half spread p=D t^2/H, and squared polar boost magnitude U=Z/H. The criterion is precisely p<U, or identity. Fix a first squared boost magnitude A and second squared magnitude B, both in [0,1). For a nonidentity reachable ray, the exact prescribed-norm test is the existence of d with
```
d^2=A Z-D t^2,
B=1-(1-A)N/(x-d)^2.
```
Each satisfying d gives exactly one ordered pair by (1)–(2), so there are at most two. The identities above prove both necessity and sufficiency, including A=0 or B=0.

**Exact spinor obstruction for the complete product.** For C>0, the positive first-factor spinor squareclasses are precisely
```
{[(C-d^2)/Z] : d in F, d^2<C}.
```
Equivalently, a positive class [m] occurs iff [-Z m] belongs to the norm subgroup modulo squares of the quadratic algebra F[T]/(T^2-C), with split algebra allowed. In fact C-d^2=Z m w^2 with w!=0 iff the norm of d+sqrt(C) is -Z m w^2. Conversely a norm representation of the negative class -Z m has the form u^2-C v^2=-Z m w^2; negativity forces v!=0, so divide by v^2. For split C, use the same formula or factor the norm as a product of two independent linear coordinates; every positive class occurs. The second spinor class is necessarily [N m] (squareclasses are involutive). The condition is invariant under scaling P. For the identity every positive class occurs on each inverse pair: take a=(1-m)/(1+m), b=0 to get 1-a^2=4m/(1+m)^2.

In particular the spinor-kernel two-boost problem over Q has a genuine arithmetic obstruction even when the real two-boost inequality is strict. Take D=1, P=(2,1,2,0), so N=1, Z=4, C=3. The unrestricted rational fiber is nonempty, but no pair of spinor-trivial rational boosts exists: this would require d^2+4w^2=3 with rational d,w and w!=0. Clearing denominators and reducing modulo 3 forces both numerators divisible by 3 (the only squares mod 3 are 0,1), then the denominator too, contradiction to primitiveness. This example separates the full inverse problem from the earlier rotation-only arithmetic criterion.

## 4. Sharp boost width, also for the spinor kernel

Let G^+ be the projective norm-positive group over an arbitrary ordered field, with a fixed timelike observer. Length means the least number of physical scalar-one boosts (identity length zero). For unrestricted boosts the exact table is:

* identity: 0;
* nonidentity pure boost: 1 (t=0, N>0);
* other rays with C>0: 2;
* remaining rays except the pure half-turn: 3;
* pure half-turn (x=r=s=0, t!=0): 4.

Here nonidentity pure boost t=0 necessarily has x!=0 by N>0. The first three entries follow from (1)–(2). For the three-factor upper bound, given P not the half-turn or identity, choose an A-unit spatial vector n such that |x|+|z·n|>0: if x=0 use n=(1,0) when r!=0, otherwise n=((1-D)/(1+D),2/(1+D)); these have norm one and the latter has nonzero dot with nonzero (0,s). Set m=|x|+|z·n|/2>0. Choose sign of n so subtracting its positive multiple from x causes no cancellation; when x=0 either sign works. Set delta=min(1/4,m^2/(4N)), a=1-delta. Thus 3/4<=a<1 and N(1-a^2)<m^2. Take w=a n. The scalar of P B(-w) is x'=x-z·w, so (x')^2>=m^2>N(1-a^2)=N', the new norm. Hence C'=(x')^2-N'>0 and P B(-w) is a product of two physical boosts, proving the upper bound. This uses only ordered field operations. If P is the pure half-turn, every P B(-w) has scalar zero and positive norm, so cannot be identity or a two-boost product; length >=4. Choose any nonzero physical w: then P B(-w) has nonzero spatial part because multiplication by the nonzero invertible h is injective on the spatial plane. It is not the half-turn and needs at most three; length 4 follows. Ballantine's real positive definite matrix theorem already implies the real projective width table; the proof here avoids real square roots.

**Exact spinor-kernel width (A119).** The earlier four-factor upper bound is sharpened by [A119's ordered-field matrix theorem](boost-kernel-width-agent119.md). For every ordered field F, D>0, G=diag(1,D), and P with det P=N>0, the projective ray of P is a product of at most three physical boosts if and only if P* is not -P. Every ray has a four-factor decomposition with representative determinants 1,1,1,N; in the three-factor case the representatives can be chosen with determinants 1,1,N. Consequently the spinor-kernel width is **exactly three when D is nonsquare and exactly four when D is square**. This closes the former nonsquare-observer residual. It is a companion theorem, not a solution of original P92, and changes no original-problem count.

The construction is a determinant-one congruence. Write P=[[a,b],[c,d]] and q(v)=v^T G P v. The quadratic polynomial q vanishes identically exactly when a=d=0 and b+Dc=0, i.e. P*=-P. Otherwise choose v with q(v) nonzero, change the sign of P to make u=q(v)>0, and if u²=N replace v by 2v so u²≠N. Set ell=v^TGP and w=(-ell₂,ell₁)^T/u. Then T=[v,w] has determinant one and Q=T*PT=[[u,0],[l,N/u]], with both diagonal entries positive and distinct. Put L=diag(u,N/u), k=l/(u-N/u), and S=[[1,0],[k,1]]. Then Q=SLS⁻¹. The factors H=SS* and J=(S⁻¹)*LS⁻¹ are G-selfadjoint positive definite with determinants 1,N. Undoing the congruence gives A=(T⁻¹)*T⁻¹, B=THT*, C=(T⁻¹)*JT⁻¹, so the sign-chosen representative of P is ABC, with determinants 1,1,N.

For the converse, if a product ABC of three positive-definite selfadjoint factors were skew-adjoint, then tr(adj(A)P)=0, while adj(A)P=det(A)BC and tr(BC)>0. The strict trace inequality is the ordered-field sum-of-squares identity, for B=[[a,Dc],[c,d]] and C=[[e,Df],[f,h]]:
    
    ae tr(BC) = (ae+Dcf)^2 + det(B)det(C) + D det(B)f^2 + D det(C)c^2 > 0.

It uses only D>0, positive leading entries and positive determinants; it requires no eigenvalues or square roots. Since every nonzero scalar multiple of a skew-adjoint matrix remains skew-adjoint, this obstruction is projective.

For a half-turn P=[[0,-Dc],[c,0]], the determinant-one positive factor U=diag(2,1/2) makes U⁻¹P non-half-turn; factor U⁻¹P into three and prepend U. The skew obstruction makes four necessary. On the kernel, normalize a lift to det P=1. A skew lift then requires Dc²=1, possible exactly when D is a square. Thus nonsquare D gives the three-factor upper bound and square D has a four-factor half-turn witness. For the lower bound three in every D, the nontrivial determinant-one rotation R with x=(1-D)/(1+D), t=2/(1+D), and R=[[x,-Dt],[t,x]] cannot be a product of two positive-definite selfadjoint factors: selfadjointness of adj(A)R forces D t(a+d)=0, impossible because D,t,a+d are positive.

The physical chart is exact over every ordered field: a selfadjoint matrix [[x+r,Ds],[s,x-r]] is positive definite exactly when x>0 and r²+Ds²<x², and dividing by x gives the scalar-one boost chart. The Lean source proves both directions of this chart conversion as well as the matrix theorem. The exact compressed/decoded source pins and two independent mathematical reviews are recorded in the A119 manuscript and [Agent 70's review](review-spinor-kernel-width-agent70.md). Ballantine (1967) already covers the real positive-definite factorization; broader novelty of the ordered-field refinement is not adjudicated here. P92 remains prior-implied.

## 5. All finite-field product multiplicities, refined by factor spinor signs

Over F_q, q odd (any prime power), D!=0, write eta for quadratic character with eta(0)=0, eps=eta(-D), j=eta(-1). Count all ordered invertible scalar-one boost pairs producing a specified nonnull projective ray P; let M_+,M_- count first-factor spinor signs +,- respectively. The second sign is eta(N) times the first, so these two counts are the full joint spinor distribution.

* Identity: M_-=(q-1)(q-eps)/2, M_+=M_-+q eps.
* Nonidentity spatial rotation z=0: both zero.
* Null z!=0 with Z=0: if t=0 then (M_+,M_-)=(q,0); if t!=0 then both (q-1)/2.
* Z!=0: set n=q-2-eta(C), S=j(q-1) for C=0 and S=-j otherwise. Put Delta=eta(Z)(S-eta(-N)). Then
```
M_+=(n+Delta)/2,  M_-=(n-Delta)/2.                     (3)
```
The formula includes q=3, where some fibers are empty, and all nonphysical scalar/rotation-norm degeneracies; no assumption on H is made.

Proof: For the identity, the binary quadratic form A has q-eps vectors of any nonzero value and q+(q-1)eps vectors of value zero. To justify this, complete the square in the character sum: the number of ordered pairs with U^2-V^2=k!=0 is q-1 by factoring (U-V)(U+V)=k, so sum eta(U^2-k)=-1. Thus #A=w is q-eps for w!=0 and q+(q-1)eps for w=0. Summing over the (q-1)/2 first determinant values of each sign and correcting at determinant 1 gives the stated identity counts. For null z use the affine formula at the end of §2. For Z!=0 the number of excluded parameters is one for d=x and 1+eta(C) for d^2=C, disjoint. The total is n. The character sum over all d of eta(C-d^2) is S by the same difference-of-squares identity, including C=0 by direct count. The sum of eta((C-d^2)/Z) over permitted d is then eta(Z)S-eta((C-x^2)/Z)=Delta, since roots contribute zero. Adding and subtracting the total and the signed sum proves (3). All arguments hold in every odd finite field; no interpolation from prime-field samples.

## 6. Evidence, limitations, and next work

[BoostFibersCritic.lean](../sims/BoostFibersCritic.lean), blob 4493bfd9992f914038e02fd8a59bd3ef4fb4a881: local Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a, Std only, strict command lean --error=hasSorry -DwarningAsError=true, exit 0. Twelve named generic field/ordered-field reports depend only on propext, Classical.choice, Quot.sound: norm product, exact affine inverse implication and converse, reconstruction and uniqueness, exact spinor fiber, disjoint exclusions, null direction, ordered positivity and parameter conditions. These formalize the coordinate core, not the finite character-counting proof, the norm-algebra argument, observer identification or the group-width proof. The first attempted compile identified a linter and tactic error; both were fixed before this exact successful pin.

[boost_fibers_critic.py](../sims/boost_fibers_critic.py), blob 5de88a071d02970c76bdda7a54dec34af32592ff, standalone exhaustive prime-field diagnostic in ten odd primes 3..31, both determinant classes D, checked every nonnull product ray and every ordered invertible boost pair, including the second sign relation. Output: PASS 163968 product rays; 4019748 ordered affine-boost pairs. The universal proof is above.

The two-boost fiber, norm-obstruction theorem and finite joint counts are new to this dossier, not certified globally novel. Targeted searches found the classical Ballantine real width result, credited above, but did not settle priority of the arithmetic and finite-field fiber refinements. Seek two distinct nonauthor reviewers for the exact inverse parametrization (including null z), quadratic norm coset, finite character counts and four-factor field descent; especially check the distinction between all positive norm rays and kernel rays for nonsquare observer D. No new original-problem count. P92's literal question is prior-implied, P81 and P80/90 retain their previous verified dispositions, and P82/91/94 and the stronger companions remain research targets.
