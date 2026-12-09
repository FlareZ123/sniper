# Uniform binary rank-two AU at width 2n−8 in every even ground dimension n≥14

Agent31, 2026-12-07, issue #4159. Author-level companion theorem; independent mathematical review and scoped external priority pending. The broad literal Alfarano–Degen §7(c) purity question remains open. No new distinct original counted.

## Theorem

For every even integer n≥14, binary rank-two almost-uniform q-matroids with any prescribed unique exceptional 2-space, and their duals, are field-representable over F_(2^(2n−8)). This removes the coprime extension-degree restriction in [F4 inflation](f4-inflation-agent31.md), exact blob 119c02972ec187ba3ec8d74d86fd2d2b495fa679. In particular these widths cannot be purely multilinear. The previously established odd width 2n−7 for 10≤n≤16 is separate; the present theorem does not assert all larger widths for even n outside that interval. The all-q logarithmic-gap sufficient-width results are complementary, not superseded.

Stronger large-field statement: for any even r≥182, any u∈L=F_(2^r) with absolute trace 1, and H=F4⊂L, there exist a,c∈L for which all six collision quintics are irreducible, all four collision sextics are irreducible, and the nine trace equalities below hold. Exact witnesses cover every even r=10,...,180.

## 1. Collision reduction (self-contained)

Write theta²=theta+u; absolute trace(u)=1 makes this quadratic irreducible, so K=L(theta) has binary dimension 2r. Let H={0,1,omega,omega²}, omega²+omega+1=0. For a∉H define the binary subspace

    W = { (theta*(x²+c*t²)+a*t²+h, x+t*theta) : x∈L, t,h∈H } ⊂ K².

The second coordinate uniquely determines x,t, then the first determines h, so dim_F2 W=r+4. The horizontal K-line meets W in exactly H×0, of dimension two. Every nonzero vector on any other K-line has nonzero second coordinate. In the t=0 slice, slopes are theta*x+h/x (x≠0); equality forces equal x, then equal h. If a collision involves two equal nonzero t slices, summing the independent binary vectors gives a nonzero t=0 vector on the same nonhorizontal line. Thus it suffices to exclude collisions between t=0 and t≠0, and between distinct nonzero t. For lambda∈H*, the invertible K-linear map diag(lambda²,lambda) preserves W (x,t,h change to lambda*x,lambda*t,lambda²*h); it scales slopes by lambda. Hence the respective slice pairs can be normalized to (1,0) and (1,omega).

In the (1,0) case, with coordinates x,h and y,k, y≠0, equating the constant and theta coefficients of the determinant gives, after setting x=yz,

    a+h=zk+uy,    k=y³(z²+z)+cy+y².

For k=0, y=(a+h)/u is nonzero and the second equation has a solution iff absolute trace(cu²/(a+h)²+u/(a+h))=0. For k≠0, substitution gives the exact collision quintic

    P_(k,h)(Y)=u²Y⁵+kuY⁴+((a+h)²+k(a+h))Y³+k²Y²+ck²Y+k³.

Its leading and constant coefficients are nonzero. Its roots are exactly the possible y, each yielding z=(a+h+uy)/k and a genuine collision. The polynomial is unchanged by h↦h+k, leaving six quintics (k∈H*, one h per coset of {0,k}).

For slices (1,omega), let the coordinates be x,h and y,k. Put z=y+omega*x, w=x+z, D=a+omega*h+k and J=omega²*h+k. Expanding the determinant gives

    u(w²+c)+Dw+Jz=0,
    (w+1)(w²+c)+z³+D=0.

These two identities follow by coefficient comparison using omega²=omega+1 and char 2. Explicitly the original constant equation is
(a+h)y+(a*omega²+k)x+u[omega*(x²+c)+y²+c*omega²]=0;
the original theta equation is
(x²+c)(y+omega)+(y²+c*omega²)(x+1)+(a+h)omega+a*omega²+k=0.
Substitute x=w+z and y=omega*x+z to obtain the displayed equations. If J=0 then D=a+h, and the first equation alone has no root precisely if absolute trace(cu²/D²)=1. If J≠0, then J³=1, and eliminating z yields the exact collision sextic

    R_D(W)=[u(W²+c)+DW]³+(W+1)(W²+c)+D.

As h,k vary with J≠0, D ranges over a+H. Every root produces a real collision by substitution into the first equation. Consequently sufficient conditions are

    Tr(u)=1,
    Tr(u/(a+h))=0,  Tr(cu²/(a+h)²)=1 for each h∈H,
    P_(k,h) root-free for the six distinct labels,
    R_D root-free for D∈a+H.

Under these conditions there is exactly one K-line meeting W in binary dimension two, no line meets it in larger dimension, and all other nonzero intersections have dimension one. Identify F2^n with W through a binary basis. The rank on a ground subspace is the K-span dimension of its image; it is 1 on every 1-space and on the unique exceptional 2-space, and 2 on every other space of dimension ≥2. This is precisely AU_(2,n), n=r+4. A binary basis change prescribes the exceptional 2-space; field-code duality gives its dual at the same width.

## 2. Quintic branch values

Fix u≠0,H, and first treat a as a parameter over the algebraic closure F of L; choose a later. Let A=a+h. The quintic is equivalent to c=f_(k,h)(Y), where

    f(Y)=(u/k)²Y⁴+(u/k)Y³+[(A/k)²+A/k]Y²+Y+k/Y.

The rational function has degree five and nonzero derivative. Its poles are at 0 and infinity. At finite nonpole points its derivative is (u/k)Y²+1+k/Y². Write xi for either of the two distinct nonzero roots of u*xi²+xi+1=0. The critical point y is the unique square root of k*xi. The coefficient of T² in f(y+T)-f(y) is

    (u/k)y+[(A/k)²+A/k]+k/y³,

a polynomial of degree two in a with nonzero leading coefficient. Exclude its at most two zeros for each of the twelve critical points. Each critical point then has ramification index exactly two.

At such y, use y²=k*xi and u*xi+1+1/xi=0 to cancel the terms containing odd powers of y. Since u²xi²=u(xi+1), the critical value is

    B_(k,h,xi)(a)=u+xi*(u+(a+h)²/k+(a+h)).

The twelve functions of a are pairwise distinct: their quadratic and linear coefficients are xi/k and xi, so equal coefficient pairs require the same k,xi. For two distinct h cosets their difference is xi/k*(h+h')*(h+h'+k), nonzero. These are all finite branch values.

## 3. Sextic cover: smooth genus one and primitive S6 monodromy

Fix D=a+h≠0. Work over F. Introduce variables w,z with z=u(w²+c)+Dw and solve for c. Then R_D(w)=0 becomes the affine plane cubic

    C_D: D w²+(z+D)w+z+u z³+uD=0,
    c=w²+(z+Dw)/u.

This change of affine coordinates is invertible: z=u(w²+c)+Dw. The partial derivatives of the cubic with respect to w,z are z+D and w+1+uz². Its only possible affine singularity is (w,z)=(1+uD²,D), and the cubic there is uD*(uD⁴+D²+1). Exclude D equal to either square root of a root xi of u*xi²+xi+1=0. The homogenized cubic, with coordinates [W:Z:T], is

    DW²T+ZWT+DWT²+ZT²+uZ³+uDT³=0.

At infinity T=0 its only point is P=[1:0:0], where the partial derivative in T is D≠0. Thus the cubic is smooth everywhere. A smooth plane cubic over an algebraically closed field is irreducible (otherwise distinct components intersect by Bézout and yield a singularity, and a repeated component is singular); its genus is one. On the chart W=1, s=Z/W is a uniformizer at P, since the partial derivative in T is nonzero. The defining equation shows T/W has order three, with leading term (u/D)s³: all remaining terms containing T/W beyond the linear term have larger order. Therefore affine z,w have respective pole orders 2,3 at P and no other poles. The function c has exactly one pole, order 6 at P. It gives a degree-six map to the c-line.

To check separability and finite ramification, set v=w²+c and z=uv+Dw. For R=z³+(w+1)v+D,

    R_w=Dz²+v,    R_c=uz²+w+1.

Where R_w=0 we have v=Dz² and w=z/D+uz²; substituting into R=0 yields

    u z⁴+z²+1=0.

Thus exactly two critical points, parametrized by z²=xi, and R_c=z/D+1≠0 by the preceding smoothness exclusion. The c-map is separable, since R_w cannot vanish identically on the curve (its vanishing locus consists of just these two points); equivalently the irreducible sextic over F(c) has nonzero derivative. The coefficient of T² in R(w+T,c) is uz²+zD²+w+1=zD²+z/D+1 at the critical point. Exclude its zeros, i.e. at most three values of D for each z. Since R_c≠0, w-w0 is a local uniformizer; the nonzero quadratic coefficient of R(w+T,c0) and vanishing linear term give local ramification index exactly two. This argument uses local orders and is valid in characteristic two. The two critical values are

    C_(h,xi)(a)=u+xi*(u+D+D^(-2)),    D=a+h,

obtained by c=v+w²=Dz²+z²/D²+u²z⁴. These are the only finite branch values, since the affine plane model is smooth, and at R_w≠0 the c-coordinate is a local uniformizer. We will make all branch values distinct in §4.

The degree-six function-field extension is transitive in its six roots. At either finite branch, assuming their values distinct, inertia acts on the six sheets with orbit sizes 2,1,1,1,1 because precisely one point has ramification index two, the others unramified; residues are algebraically closed. The faithful permutation action of inertia therefore consists of a transposition and the identity. This remains true for wild inertia.

We show the action is primitive. An imprimitive transitive group of degree six has blocks of size 2 or 3. By the Galois correspondence a block system yields an intermediate connected separable cover C_D→Y→P¹_c of degrees (2,3) or (3,2). Any transposition preserving a system of nontrivial blocks fixes every block setwise: it must exchange two elements within a block. Since finite inertia is generated by such a transposition, Y→P¹ is unramified at every finite point. Since C_D has one point above infinity, both maps in the tower have just one point above the respective point at infinity, totally ramified.

If deg(Y→P¹)=3, it is tame at infinity (ramification index 3 in characteristic 2) and nowhere else ramified. Riemann–Hurwitz gives 2g(Y)-2=-6+2=-4, impossible.

If deg(Y→P¹)=2, then C_D→Y has degree 3, tame and totally ramified at infinity. Riemann–Hurwitz gives 0=2g(C_D)-2≥3(2g(Y)-2)+2, so g(Y)=0. Over F, Y is rational. Choose its coordinate t with a unique simple pole at the point above infinity. Then c=A0*t²+B0*t+C0 for A0,B0≠0 (degree two and separability), and t has a unique pole of order three on C_D. Riemann–Roch in genus one gives dim L(3P)=3, so t=alpha*w+beta*z+gamma because 1,z,w have distinct pole orders 0,2,3. Substitute into c=w²+(z+Dw)/u. The functions w²,z²,w,z,1 have distinct pole orders 6,4,3,2,0 and hence are linearly independent. Comparing their coefficients forces A0*beta²=0 and then B0*beta=1/u, a contradiction. This excludes every nontrivial block system.

A primitive permutation group containing a transposition is the full symmetric group: form the graph on the six letters with edges the conjugates of the transposed pair. The group permutes connected components; primitivity and existence of an edge force the graph connected. Its edge transpositions generate S6. Thus each of the four sextic splitting fields has geometric group S6.

For the quintics, the identical graph argument works without an intermediate-cover calculation because the degree five is prime, so every transitive action is primitive. Each has geometric group S5.

## 4. Simultaneous generic choices of a and geometric disjointness

The eight sextic critical-value functions C_(h,xi) are distinct rational functions of a. Different h give different genuine double poles at a=h; for the same h, different xi yield a nonzero multiple of u+D+D^(-2), not the zero rational function. No sextic critical-value function equals a quintic polynomial B. Together with §2 this gives twenty pairwise distinct rational functions. Their pairwise differences have numerator degree at most six after clearing the possible denominators (a+h)²; the denominator product has degree at most four. Thus avoiding at most 6*binom(20,2)=1140 zeros over F makes their twenty finite branch values pairwise distinct.

Also impose for each nonempty S⊆H

    sum_(h∈S) u²/(a+h)² ≠ 0.

Each is u² times the square of a rational function with simple distinct poles at each h∈S, so not identically zero. Its unsquared numerator has degree at most |S|-1≤3. Avoid at most 45 more values of a. The total bad a count from all conditions is at most 4 (a∈H) +24 (quintic local coefficient) +8 (sextic smoothness) +24 (sextic local coefficient) +1140 (branch separations) +45 (Artin–Schreier independence) =1245. This is uniform in u≠0.

Choose a∈L outside this bad set with all four Tr(u/(a+h))=0. To prove existence for r≥16, over L(a) adjoin the four Artin–Schreier roots t_h²+t_h=u/(a+h). The right sides have distinct genuine simple poles and every nonempty subset sum has a simple pole, hence no sum equals b²+b over F(a) (a rational b²+b has even order at each pole). Artin–Schreier theory gives full geometric group C2^4, also the arithmetic group; the compositum has exact constants L. For clarity, the independence criterion follows inductively: every quadratic subfield of a C2^j compositum is generated by a nonempty subset sum of the generators, and generators with the same quadratic action differ by a base element. Each individual quadratic root field is rational because a=h+u/(t_h²+t_h).

We use the Castelnuovo–Severi inequality: for separable function fields A,B with compositum C and [C:A]=i,[C:B]=j, g(C)≤i*g(A)+j*g(B)+(i-1)(j-1). In this use and below all function fields have exact constants L, or the inequality can be applied over F. If A,B are extensions of a fixed rational base of degrees M,d, and C has degree M'=iM=jd, division gives g(C)/M'≤g(A)/M+g(B)/d+(i-1)/d. For each of the four rational degree-two root fields the increase is at most one. Hence the compositum curve has genus ≤64. Hasse–Weil gives at least Q+1-128*sqrt(Q) L-points for Q=2^r. Over at most 1250 forbidden geometric a values including infinity there are at most 16*1250 points. At r=16 the lower bound is 32769>20000, and it increases thereafter. Hence there is a good finite rational a above which all four quadratic roots are rational, giving the required trace zeros. Pick any u of trace one; absolute trace is surjective (finite fields are separable and the trace pairing is nondegenerate).

Now fix such an a. Over F(c), adjoin the four quadratic root fields

    s_h²+s_h=c*u²/(a+h)².

Their classes are independent by the additional nonzero coefficient subset-sum condition: each nonempty sum has a simple pole at infinity. Thus their joint geometric group is C2^4. All four are unramified away from infinity. Adjoin, one at a time, the six S5 and four S6 splitting fields. At a finite branch value of a new field, all preceding fields are unramified because their finite branch values are disjoint. The intersection with the preceding compositum is Galois over F(c), and the corresponding quotient of the new symmetric group kills a transposition (inertia at the chosen branch). The normal closure of a transposition is the full symmetric group, so this intersection is the base field. Inductively the total geometric group is exactly

    G=S5^6 × S6^4 × C2^4,
    N=16*120^6*720^4=12839184645488640000000000.

The arithmetic group over L(c) embeds in this product by its faithful root actions, and contains the geometric group. Therefore it equals G and the splitting field has exact constants L. This addresses the possible constant-field obstruction to simultaneous prescribed cycle types.

## 5. Effective large-field specialization

Let X be the smooth projective curve of the joint splitting field over L. It is geometrically irreducible. The field is generated by at most 30 quintic roots of rational root fields of degree 5, 24 sextic roots of smooth genus-one root fields of degree 6, and four Artin–Schreier roots of rational root fields of degree 2. All these statements remain valid for conjugate root fields. Iterating the normalized Castelnuovo–Severi inequality of §4 increases the genus/degree ratio by at most 1 at each step (g(B)≤1 and i≤d). Consequently g(X)≤58N.

Pick sigma∈G acting by a five-cycle on every quintic, a six-cycle on every sextic and the nontrivial automorphism on each Artin–Schreier root field. Its order is 30. Since the regular Galois action is defined over L, descend X from F_(Q^30) along the cyclic descent datum combining sigma with constant-field Frobenius. The descended curve X_sigma is an L-form of X; its rational points correspond to geometric points x on X with Frob_Q(x)=sigma*x (or with sigma inverse, which has identical cycle types). The map to the c-line descends since sigma fixes c. On an unramified fiber the G-action is a torsor, so the Frobenius conjugacy class at the image equals that of sigma. This is the ordinary finite-field twisting proof of the existence form of Chebotarev, not a heuristic independence assumption.

There are at most 21 geometric branch values including infinity. Their entire fibers contain at most 21N points. By Hasse–Weil, X_sigma has at least Q+1-116N*sqrt(Q) rational points. At every even r≥182, sqrt(Q)≥2^91>118N. Consequently the lower bound is greater than 21N. A rational point thus lies above an unramified finite c in L. Its Frobenius has the specified cycles, so every quintic and sextic is irreducible over L, and the four Artin–Schreier trace conditions on c hold. The trace conditions on a already hold. Section 1 constructs the claimed AU at n=r+4,m=2r.

Standard external tools used here: the plane cubic genus formula, Bézout, Riemann–Roch, Riemann–Hurwitz, Artin–Schreier theory, Castelnuovo–Severi (Stichtenoth, Algebraic Function Fields and Codes, 2nd ed., 2009, Thm 3.11.3), finite Galois descent and Hasse–Weil (compare Meagher, Bull. Aust. Math. Soc. 98 (2018), 196–202, DOI 10.1017/S0004972718000448 for the twist). The use of wild ramification at finite branches is explicitly handled by local ramification indices and the inertia permutation action, not by a tame-branch assumption.

## 6. Exact finite interval

The [literal witness table](../sims/au_f4_uniform31_witnesses.txt) (blob 46a7e7ce250c91866b0669b8ba9eee67849d1e45) contains exactly one row for every even r=10,...,180; all fields and parameters use low-first coefficient hexadecimal integers. The first six rows reproduce the earlier known bases; the 80 rows at r=22,...,180 were found by a carryless-multiplication C++ search with fixed per-degree pseudorandom seeds, imposing the affine trace constraints before testing root-freeness. The search is not a dependency of the theorem.

The independently implemented [standard-library Python verifier](../sims/check_au_f4_uniform31.py) (blob 98afe88cbc1fe18a6b47e1845a449d56cc3e0711) checks degree coverage, modulus irreducibility by gcd with X^(2^j)-X for every j≤r/2 and the final Frobenius identity, H, all nine traces, and all six quintics and four sextics. It builds the sextics directly by cubing the quadratic polynomial and adding the remaining terms, not by copying the search's normalized coefficients. A polynomial has no field root precisely when gcd(P,X^(2^r)-X)=1, since the latter polynomial splits into all distinct field elements; the checker computes this gcd by exact field polynomial arithmetic, not sampled evaluation. The field arithmetic uses four-bit carryless multiplication, explicit squaring, polynomial reduction and extended Euclid. Run

    python3 sims/check_au_f4_uniform31.py sims/au_f4_uniform31_witnesses.txt

from the problem directory, without Python -O. Local full replay PASS: 86 degrees, 516 quintic exclusions, 344 sextic exclusions, 774 trace equalities. This closes the whole finite interval. The geometric proof is analytic and is not end-to-end Lean-formalized. The prior [F4 inflation Lean core](../sims/AUF4Inflation31.lean) checks the collision identities and the degree-10 witness; no new Lean result is claimed here.

## 7. Scope

This is a new uniform sufficient-width result in the existing rank-two field companion, not a solution of all of §7(c). The related 2-club literature and previous constructions are credited in f4-inflation-agent31.md. The new ingredient is the primitive genus-one sextic monodromy via the degree-three intermediate-cover obstruction and the pole-order comparison, followed by separate branch values and simultaneous specialization. External novelty requires an independent literature comparison. Future work: remove the ground-dimension parity condition or improve odd widths 2n−7; seek still lower widths, particularly those where pure matrix candidates remain. No independent review or count change is asserted.
