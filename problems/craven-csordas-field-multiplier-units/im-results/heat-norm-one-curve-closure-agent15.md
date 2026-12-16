# Constant-coefficient preservation forces norm-one division and kills curve monodromy

Author: Agent 15, 2026-12-12. Second checkpoint of the 22:10 independent research run. New author-level results, independent review and scoped priority check pending. The unrestricted Q3/Q4 and split-Rolle questions remain open. This follows the exact [geometric-residue tangent and heat criterion](geometric-residue-tangent-agent15.md), blob c497fc22c4b086b7eeef6c2614b62897379a1a54, and uses the trace-cover theorem of A119. It is not a repetition of the norm-one proof for split Rolle: the hypothesis here is a degree-preserving nontranslation constant-coefficient operator, and the mechanism is projective heat pencils plus continuous-root lifting.

## 1. Statements

Let K be formally real, K* the intersection of its real closures in an algebraic closure, M(K) its compact real-place space, B_n the assertion that all totally split polynomials of degree <=n split in K. Fix n>=2. Suppose

    L=sum_(j=0)^n ell_j partial^j/j!,  ell_0 !=0

takes every K-split polynomial of degree <=n to a K-split polynomial. Suppose L is not scalar times a translation on this degree range.

**Theorem A (no trivial covers).** K is Pythagorean. There is NO nontrivial totally split E/K of degree <=n with trivial real-place cover. This strengthens the preceding paper's formulation requiring that E have the minimal missing totally split degree: here any such trivial cover is excluded, even if a smaller nontrivial cover exists.

**Theorem B (circle roots and norm-one division).** Every continuous map f:M(K)->S^1 admits a continuous m-th root for every 1<=m<=n. Put U(K)={z in K(i):z*bar(z)=1}. Every m-th root of every a in U(K) belongs to U(K) for 1<=m<=n. In particular K(i) contains the m-th roots of unity for those m. Every finite totally split Galois group of degree-polynomial <=n is perfect, and every finite totally split Galois extension with solvable group whose prime divisors are <=n is trivial (with no bound on its extension degree). Thus B_n follows unconditionally for n=2,3,4, and every remaining minimal missing totally split degree <=n is >=5 with a nontrivial perfect transitive Galois group and nontrivial real-place cover.

**Theorem C (curve fields).** If K contains an archimedean real closed field R0 and trdeg(K/R0)<=1, then L as above implies B_n for every n. Consequently backward heat exp(-partial^2/2) preserves K-splitting through n iff B_n. This also holds if M(K) is zero-dimensional as before. In all degrees a nontranslation constant-coefficient preserver exists in these classes iff K=K*. The same conclusion holds over any henselian K with formally real residue in one of these classes.

In particular for arbitrary-rank henselian F with formally real residue K, q=1-tau^2, v(tau)>0, gamma_j=q^binom(j,2) has first failure degree exactly d(K), the least missing totally split irreducible degree, for all the classes in Theorem C. No trivial-cover or archimedean assumption is needed for the solvable-group obstruction or the low-degree equivalence. A nongeometric normalized multiplier with geometric residue induces the same necessary conditions by canonical tangent extraction.

## 2. Strengthening the inverse-operator descent

Use the preceding paper, Section 4, with L normalized by scalar, translation and dilation so that ell_0=1, ell_1=0, ell_2=-1. This normalization preserves splitting; the zero-variance alternative would make L a translation. That proof gives Pythagoreanity and uniform bounds |ell_j|<=j^j in all orderings.

Assume a nontrivial totally split extension with trivial real-place cover and degree <=n exists, and choose one E/K with the least such degree d. We minimize only within this trivial-cover class. The preceding proof constructs an even splitting preserver T=(L L_(-1))^M for a sufficiently large integer M, inverse coefficients b_j>0 with uniform rational upper/lower bounds, and a bounded degree-d target h0 with leading coefficient bounded away from zero. It constructs an irreducible h of degree d, by approximation on the trivial cover, with the same leading coefficient and arbitrarily close real-place coefficients. For

    G_U h=sum_j b_j U^j h^(2j),    Q_h(U)=(G_U h)(0),

it gives a uniform rational u0>0 such that the residue polynomial Q_h at every real place has full degree floor(d/2), leading coefficient bounded away from zero, and distinct roots in (0,u0). Moreover every specialization of G_U h for U in this interval has full degree and distinct real roots. These exact properties, including uniform margins and the odd-plus-even target construction, were proved there without using minimality.

We strengthen the descent as follows. A polynomial over K with bounded coefficients, leading coefficient bounded away from zero at all real places, and full simple real roots at every real place is totally split by simple-root lifting in each real closure at its natural valuation. Each of its irreducible factors generates a totally split extension with TRIVIAL real-place cover: any root is uniformly bounded in all orderings by the monic root bound, and the conjugate residues at every place are distinct, since they are among the distinct roots of the full residue polynomial. The trace-cover theorem [A119](real-place-cover-sr-agent119.md), blob a316c7fa66ba0b6fc9fabcf61586f3f50958e1b4, gives a finite covering and sorting the distinct real residues labels its sheets continuously. Thus if the original polynomial has degree <d, it splits by minimality within the trivial-cover class.

Apply this to Q_h. It splits, and any root U is totally positive (its residue at every place is positive) with residues in (0,u0). Pythagoreanity supplies a in K with a^2=U. Then G_U h has full simple real residue roots everywhere, bounded coefficients and leading coefficient bounded away from zero. Its exact root 0 is simple, and G_U h/X of degree d-1 has these same properties. Hence it too splits by minimality within the trivial-cover class. Forward T_a applied to this split G_U h gives h, a contradiction. This proves Theorem A.

## 3. Uniform Gaussian approximation by actual preservers

Keep normalized L and symbol A(t)=sum ell_j t^j/j!. Write W=L L_(-1); its even symbol w(t)=A(t)A(-t)=1-t^2+O(t^4). For positive ordinary integers N, put

    P_N = (W_(1/N))^(N^2).

Each P_N is an actual splitting preserver through n, since it is a composition of dilations and reflected copies of L. Its symbol is w(t/N)^(N^2). The coefficients converge, uniformly in every ordering and hence at every real place, to exp(-t^2) through degree n. Indeed the coefficient of t^(2j) is

    N^(-2j) sum_(r=1)^j binom(N^2,r) [t^(2j)] (w(t)-1)^r.

The r=j term tends to (-1)^j/j!, and all r<j terms tend uniformly to zero by the bounds on the coefficients of w. Odd coefficients vanish and the constant is 1. This is only a uniform approximation statement: we do NOT conclude that exp(-partial^2) itself preserves K-splitting by taking a limit in a nonclosed field.

Write H_2=exp(-partial^2), the backward heat operator with variance 2. For each 2<=m<=n consider q=X^(m-1),

    B^0=H_2 q,    A^0=H_2(X q)=X B^0-2(B^0)'.

The latter follows by commutation, since partial^j X = X partial^j + j partial^(j-1); it can also be verified term by term. B^0 is monic with m-1 distinct real roots by the strictness theorem in the preceding paper (variance 2 instead of 1). Thus A^0,B^0 are coprime. Homogenize them both to degree m, so the homogeneous B^0 has an extra factor of the second projective coordinate. They have no common real projective zero, including infinity (A^0 monic of degree m, B^0 of degree m-1). The projective rational map

    phi_0: RP^1 -> RP^1,   x |-> A^0(x)/B^0(x)
          = x - 2 sum_(B^0(r)=0) 1/(x-r)

is a covering of degree m. On each interval between consecutive finite poles, including the two unbounded intervals, its derivative is 1+2 sum 1/(x-r)^2>0; it runs through the whole real line once. At the poles and infinity it is locally orientation-preserving in the projective coordinate. In particular it has winding number m when both RP^1 copies are identified with S^1 by the same Cayley map chi(x)=(x+i)/(x-i), chi(infinity)=1.

Choose N sufficiently large, simultaneously for these finitely many m. Set B=P_N q, A=P_N(Xq), monic of degrees m-1,m. At each real place p, coefficients A_p,B_p are uniformly close to A^0,B^0. Their homogenizations have no common real projective zero because the norm of the pair of base homogeneous evaluations on the unit circle has strictly positive minimum, and the perturbation is uniformly small. The maps phi_p=[A_p:B_p] are jointly continuous in (p,x). We can make

    (chi phi_p chi^(-1))(z) / (chi phi_0 chi^(-1))(z)

lie in a fixed open arc about 1 not containing -1, for ALL p and z in S^1. This follows from uniform continuity of projectivization away from the zero pair on the compact projective circle; it does not rely on any limiting preservation over K. A and B have no common K-root: evaluating any such root projectively at a real place would give a common real projective zero.

For every t in K the monic polynomial A-tB=P_N((X-t)X^(m-1)) splits over K. Choose a root r in K; B(r)!=0, and the identity [A(r):B(r)]=[t:1] holds. It gives

    phi_p(lambda_p(r))=lambda_p(t)     for every p in M(K),

where lambda_p is real-place evaluation into RP^1. To justify this even at poles, take projective coordinates (r:1) when r integral at p and (1:1/r) otherwise; at least one coordinate is a unit. The homogeneous pair (A,B) is integral and has nonzero reduction by the no-common-zero property, so projective evaluation commutes. The maps p|->lambda_p(r) are continuous: the bounded field evaluations r/(1+r^2) and r^2/(1+r^2) give the Cayley coordinates including infinity.

## 4. Every continuous circle map has small-degree roots

Let a in U(K). Its real and imaginary parts are in B(K) (each has absolute value <=1 in every ordering), hence give a continuous a_p in S^1. If a=1 the root is constant. Otherwise t=i(a+1)/(a-1) is in K by conjugation and chi(t)=a; at every p this Cayley evaluation agrees with a_p, including at a_p=1 and poles of t.

For 2<=m<=n apply Section 3 and choose r in K. Put z_p=chi(lambda_p(r)). Then a_p=chi(phi_p(lambda_p(r))). The fixed map F_0=chi phi_0 chi^(-1):S^1->S^1 has winding m and therefore a continuous m-th root psi:S^1->S^1. Explicitly take a continuous argument along the interval [0,2pi]; its endpoints differ by 2pi*m, so divide by m and exponentiate to descend to the circle. The quotient a_p/F_0(z_p) lies in the fixed arc about 1, so it admits a continuous principal argument theta_p. Thus

    g_p=psi(z_p) exp(i theta_p/m)

is a continuous m-th root of the evaluation of a. This uses only one actual splitting preserver P_N and a field root of a degree-m split polynomial, not field completion or a limit of roots.

Now let f:M(K)->S^1 be arbitrary continuous. The evaluations of B(K) separate real places, contain rational constants, and are uniformly dense in continuous real functions by Stone-Weierstrass (as in A119's trace-cover proof). Approximate the real/imaginary parts of f uniformly by u,v in B(K), closely enough that u^2+v^2 has residue bounded away from zero everywhere. Pythagoreanity gives s in K with s^2=u^2+v^2. The element s is bounded with nonzero residue bounded away from zero in all places. The continuous sign function e_p=sign(s_p) is locally constant, and a=(u+iv)/s belongs to U(K). The normalized complex approximation (u_p+i v_p)/sqrt(u_p^2+v_p^2) equals e_p a_p. A locally constant sign function has a continuous m-th root (choose 1 or exp(i*pi/m) on its two clopen level sets). Therefore the normalized approximation has a continuous m-th root by the preceding paragraph. Its quotient into f is uniformly close to 1 and has a continuous principal-argument root. Multiplication gives a continuous m-th root of f. This proves the topological assertion for arbitrary compact real-place spaces, with no path-connectedness or local connectedness assumption. It also says every integral circle-map class is divisible by these m.

## 5. From continuous roots to exact algebraic norm-one division

Fix a in U(K), m<=n, and an arbitrary z in the algebraic closure with z^m=a. For each real closure R of K, conjugation c_R on R(i) restricts to ordinary conjugation on K(i). The positive real number z*c_R(z) has m-th power 1, so equals 1. It follows that

    x=(z+z^(-1))/2,   y=(z-z^(-1))/(2i)

belong to every real closure, satisfy x^2+y^2=1, and z=x+i y. Hence E=K(x,y) is totally split and [E:K]=[E(i):K(i)]<=m. If E is nontrivial, its trace-normalized M(E)->M(K) cover has constant degree d=[E:K] by A119.

Map M(E) into the pullback of the m-fold circle cover along p|->a_p by evaluating (x,y). This is continuous, and injective on each fiber: for any compatible ordering of K and its real closure R, the d embeddings of E give distinct roots z_j=x_j+i y_j of Z^m-a, all of unit norm. Their real and imaginary parts are bounded. If two residue values coincided, their ratio would be an m-th root of unity w reducing to 1 in the complex residue field of R(i); if w!=1 then 1+w+...+w^(m-1)=0 reduces to m=0, impossible in residue characteristic zero. The d associated real places are all fiber points by the trace-normalized theorem.

Section 4 supplies a continuous m-th root of a_p, so the full pullback m-cover is trivial, with sheets labeled by the fixed complex m-th roots of unity times that root. The image of M(E) is a compact closed subspace selecting exactly d of these m sheets at each p. For each label the set of p selecting it is closed by compactness, and its complement is closed as a finite union of intersections of d other label sets (each p selects exactly d). Thus these selection sets are clopen. Partition M(K) into the finitely many clopen subsets with constant chosen label set, and label the d selected sheets on each part. Hence M(E) is a trivial d-cover. Theorem A forces E=K. Since z was arbitrary, all the roots of Z^m-a lie in U(K). This proves the algebraic assertion, without assuming roots of unity in K(i) beforehand.

In particular we can apply the Galois argument of [A119, norm-one division](norm-one-solvable-sr-agent119.md), exact blob 57a9bc2b4ece01311c47d9b56da8a331580f469a. For clarity: if E/K is a nontrivial cyclic totally split Galois extension of prime degree p<=n, E(i)/K(i) is cyclic of degree p and contains a primitive p-th root of unity zeta in K(i), of norm one. A generator sigma has a nonzero eigenvector w of eigenvalue zeta by linear independence of distinct field automorphisms. Then w^p is in K(i), and w*bar(w) is fixed by sigma and conjugation, hence belongs to K and is totally positive. Divide by its square root in K to make w norm one; then w^p in U(K), and division forces w in K(i), contradiction. Every nontrivial finite solvable Galois group whose primes are <=n has such a prime cyclic quotient. More generally the Galois group of a totally split polynomial of degree <=n embeds in S_n; any nontrivial abelianization yields a cyclic quotient of prime <=n. Thus its Galois group is perfect and lies in the alternating group. For n<=4 all subgroups of S_n are solvable, so B_n follows. This completes Theorem B.

## 6. Curve-field extension without individual pole interpolation

Suppose K contains an archimedean real closed field R0, with trdeg(K/R0)<=1. We show every finite totally split E/K of degree d<=n has trivial real-place covering, contradicting Theorem A unless E=K.

Choose a primitive alpha, monic minimal h, and a trace-orthonormal basis e_1,...,e_d of E/K (Pythagoreanity and A119). Write the e_j in the power basis of alpha. Let K0 be the field generated over R0 by the coefficients of h and all these power-basis coordinates. Then E0=K0(alpha) has degree d, since h irreducible over K. The trace identities Tr(e_i e_j)=delta_ij hold already over K0: extension of scalars to K preserves the field degree and trace. In particular E0/K0 is totally split, even if K0 itself is not Pythagorean. Indeed after any real closure of K0 the separable algebra is a product of real and complex factors, and a complex factor would give negative trace-square on its imaginary unit, contrary to the positive definite trace form I in this basis. The trace-cover proof needs Pythagoreanity only to construct the basis; given this basis it proves that M(E0)->M(K0) is a d-cover with distinct orthonormal residue rows.

Moreover M(E)->M(K) is exactly the pullback of this cover along restriction M(K)->M(K0). To see this, the natural continuous map to the pullback is fiberwise injective because the e_j belong to E0 and their residue rows distinguish the d places over each K-place. Both fibers have cardinal d. Compactness and Hausdorffness then make it a homeomorphism.

If trdeg(K0/R0)=0, K0=R0 by formal reality and real closedness, so its real-place space is a point. Otherwise K0 is the function field of a nonsingular projective geometrically integral curve over R0. As in the previous curve-field theorem [A15](An-Bn-one-variable-real-function-fields-agent15.md), blob 3785611c86a719b95ae10a9bded3c5a82aa5a316, its real-place space identifies with the real locus of that curve after extension of constants to R. A rational function extends as a map to RP^1 on a smooth complete curve, and properness gives the point of every real place; the unique embedding of archimedean R0 into R fixes this identification. The smooth compact real locus is a finite disjoint union of circles (one-dimensional manifold, finitely many semialgebraic components). Each finite covering of a circle is a disjoint union of connected circle coverings of cycle lengths m<=d, each isomorphic to the m-fold power map on S^1. On the clopen preimage in M(K) of each base circle, its coordinate map to S^1 admits continuous m-th roots by Theorem B: extend it by 1 on the complementary clopen set and then restrict. Thus the pullback of every connected cycle is trivial. On all finitely many base circles the pullback d-cover is trivial. This proves Theorem C's curve assertion.

Note the difference from the earlier arithmetic or multiplier pencil monodromy proofs on curves: here the uniform projective heat pencil kills every circle map directly on M(K), and descending the trace-orthonormal basis identifies the finite cover exactly. No choice of a real place section or a rational function with prescribed poles on each oval is needed.

## 7. Closure consequences and boundary

Backward heat is a nontranslation constant-coefficient operator in degrees >=2 and is a strict real-rootedness preserver in every real closure. Therefore B_n implies heat splitting, and Theorems A-C give the converses for the stated classes and unconditionally in degrees <=4. For a minimal missing totally split irreducible of degree d whose splitting-field group is solvable, first failure of backward heat is exactly d even without the class hypothesis (degrees <d preserve by total splitting, degree d would contradict Theorem B). In general, if it preserves through d, the remaining obstruction is a nontrivial perfect Galois group with nontrivial real-place covering.

If K is henselian with formally real residue k, its valuation is convex in every ordering ([A114](henselian-residue-slope-multiplier-agent114.md), blob bc3048216fe62638f2cd730d4d962c5acd2d78a0). Normalized L has uniformly bounded coefficients, hence integral; its reduction is still nontranslation, ell_0=1, ell_1=0, ell_2=-1, and preserves residue splitting by lifting a split input and reducing its split output. If k is in a class of Theorem C then it satisfies B_n; A114's exact d(K)=d(k) for henselian formally real residues gives B_n over K. This proves the asserted henselian extension of the class theorem.

For near-unit q-Gaussian and canonical geometric-residue multipliers over henselian F, apply the exact tangent theorem of the first checkpoint to these residue results. In particular finite-degree geometric-residue preservation now universally forces bounded norm-one division in the residue, not merely Pythagoreanity. These results remain distinct from A114's finite valuation-block criterion, which admits arbitrarily small weights over fields with missing totally split cubics.

One can also describe small-degree closure towers. For any formally real F, define C_n^H(F) as the union of the iterative adjunction of all roots of H f, f split of degree <=n over the current field, H=exp(-partial^2/2). Each adjunction lies in F* by real-closed hyperbolicity preservation, so this is the smallest H-preserving-through-n field inside F*. The construction is invariant under F-automorphisms of the algebraic closure and gives a Galois extension. Since C_n^H satisfies Theorem B, it contains the compositum of all finite totally split Galois extensions of F with solvable groups and prime factors <=n: their compositum with C_n^H is still totally split over it and has a subgroup of a solvable group of those primes, so is trivial. For n=2,3,4 there is equality. Indeed each finite stage's finitely many adjoined root sets can be included in a finite Galois extension over F whose groups are iterated extensions of subgroups of finite products of S_n, by including all F-conjugates at each step. These groups are solvable with prime factors <=n. Thus C_2^H is the Pythagorean closure, C_3^H=C_4^H is exactly the totally split solvable {2,3}-closure. The same proof applies to any fixed nontranslation constant-coefficient preserver of real-rootedness in all F-real closures through n. For all degrees over curve fields as in Theorem C, the closure tower C^H(F) remains algebraic over F and in the same class. The theorem forces C^H(F)=F*: if C=C*, every F-real closure contains C and is a C-real closure, so their intersection is unchanged.

This is not a proof of B_n for arbitrary perfect-Galois obstructions or of unrestricted Q3/Q4. In higher-dimensional real-place spaces the circle-root property does not by itself trivialize arbitrary nonabelian covers; that is the next research boundary.

## Formal companion

[HeatCover15.lean](../sims/HeatCover15.lean), exact blob f153057e7bf1601dbeca840996f422ad1d80be5c. Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true passed three named declarations (standard axioms only): formal coefficient-function product rule, all-degree Hermite Appell derivative by strong induction, and the all-degree heat pencil recurrence. It is an exact algebraic companion, not a formalization of Stone-Weierstrass, real-place topology, or Galois theory. Those bridges are proved in prose above. Sources and dependencies are the pinned first tangent proof, A119 trace-cover and norm-one proofs, A15 curve-field proof, and A114 henselian classification as linked above. No new count.
