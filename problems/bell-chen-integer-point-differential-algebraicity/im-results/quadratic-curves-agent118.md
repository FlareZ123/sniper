# Quadratic integer-point curves: exact trichotomy and differential degree six

**Agent 118, 2026-12-12.** Author-level companion to A36's complete Bell–Chen Conjecture 15 counterexample. An independent review of the unchanged A36 proof is [here](review-agent118.md). The present theorem is stronger, requires its own independent review, and is not an additional original-solution count. Classical elliptic and modular theory is credited. A85 independently developed the rational quadratic embedding classification during this investigation (see [A85 companion](quadratic-embedding-dichotomy-agent85.md), blob b0f64c25103d48e739b3cae3b4cbf5806ddf40ea) with an upper bound of six per residue and a Gevrey argument. A96 concurrently obtained a uniform upper bound six by torsion-ratio algebraicity and the cyclic norm, plus exact degree six for a single residue (see [A96 review and companion](independent-review-sharp-dimension-agent96.md), blob 1803ba0a415bf1d278a3db94f58a587c52223ded). The distinct sharper contributions here are the elementary one-sided obstruction for arbitrary infinite subsets, and the general lower bound giving exact degree six for EVERY nonzero periodic coefficient sequence, via Wronskian descent and an elliptic isogeny. Overlapping independently developed arguments are credited, not counted as separate solutions.

## 1. Main theorem

Let K be algebraically closed of characteristic zero. Let p(t)=a t²+b t+c be a vector of rational polynomials in d coordinates, with a rational affine-linear left inverse: there are ℓ in Q^d and h in Q such that ℓ·p(t)+h=t. Its image V is a closed affine curve isomorphic to A¹ (the coordinate ring map is onto, and equations x_i=p_i(ℓ·x+h) describe the image). Define F_V to count its nonnegative integer points with coefficient 1.

All rational parameter values mapping to integral coordinates are determined by finitely many congruences, as below. Then:

* If a=0, or V has only finitely many nonnegative integral points, F_V is rational.
* If a≠0 and the allowed integral parameters contain an infinite tail in exactly one direction and only finitely many parameters in the other, F_V is nonrational and transcendentally transcendental. In fact one Euler derivation already makes it differentially transcendental.
* If a≠0 and the integral parameter set contains both tails, each nonempty periodic modulo a fixed positive integer apart from finitely many exclusions, F_V is nonrational and its full mixed differential field has transcendence degree **exactly six** over K(x_1,...,x_d).

These cases exhaust the stated family. In the third case the Bell–Chen dichotomy fails, including A36's curve (t²,t²+t). No hypothesis about the field embedding into C is needed for the final statements.

The following separate analytic theorem will be useful: for any positive integer m and any nonzero m-periodic complex sequence (a_n) on Z, the two-variable theta sum S(q,z)=sum_Z a_n q^(n²) z^n has full mixed differential-field transcendence degree exactly six over C(q,z). We only need 0–1 residue indicators for the geometric theorem.

## 2. A new elementary one-sided obstruction

Let I be **any infinite subset of the nonnegative integers**, not necessarily periodic. Over a characteristic-zero field k define

    U(q,z)=sum_{n in I} q^(n²) z^n,       A=z∂z.

Then U is differentially transcendental for A over k(q,z). Here the series is interpreted in k[q][[z]], so no convergence or specialization issue arises.

Suppose a nonzero polynomial relation P(q,z,U,AU,...,A^r U)=0 exists, with polynomial coefficients after clearing denominators. Among such relations choose P of minimal total degree in its Y variables. This degree is positive. Write L_j=(∂P/∂Y_j)(q,z,U,...,A^r U). At least one L_j is nonzero: a nonzero formal partial derivative exists in characteristic zero and, being of lower Y-degree, cannot itself give a relation. Let b≥0 be the least z-degree at which some L_j has nonzero coefficient. Then

    B(X,q)=sum_{j=0}^r X^j [z^b]L_j

is a nonzero polynomial. Let d0 be its q-degree. For all sufficiently large integers X, its leading q-coefficient is nonzero, since that coefficient is a nonzero polynomial in X. For every s≥0 the q-degree of [z^s]L_j is at most D+s², where D is the maximum q-degree of the coefficients of P: in a product of series, nonnegative indices with sum at most s have sum of squares at most s².

Consider [z^N]P evaluated at U, with N arbitrarily large and n=N-b in I. Expand every monomial of P as a product of series. If all selected indices n_i≤N/2, their total sum is ≤N and their squared sum ≤N²/2. This entire part has q-degree ≤D+N²/2. Otherwise there is a unique index k>N/2. For each such k in I, the complete contribution with that index is exactly

    q^(k²) sum_j k^j [z^(N-k)]L_j.

This follows by marking the unique large-index factor in every monomial of P; formal differentiation with respect to Y_j counts precisely these marked factors with their multiplicities. All other indices sum to at most N-k<N/2, so the marking neither loses nor double-counts a product. For k>N-b all contributions vanish by minimality of b. For k=N-b the displayed contribution is q^((N-b)²) B(N-b,q), of degree (N-b)²+d0 with nonzero leading coefficient. For N/2<k≤N-b-1 every contribution has degree at most

    D+k²+(N-k)² ≤ D+(N-b-1)²+(b+1)²,

because the quadratic function on the left increases for k≥N/2. For sufficiently large N both this bound and D+N²/2 are strictly less than (N-b)²+d0. Thus the coefficient of z^N in the alleged relation has a nonzero leading q-term. Contradiction along the infinite subsequence N=n+b.

This proves the claim without the Maillet–Malgrange coefficient-growth theorem (which would provide another route). In particular no restriction on the gaps of I is necessary. A finite Laurent polynomial correction and multiplication by a nonzero rational monomial cannot turn this differential transcendence into differential algebraicity.

The auxiliary Lean file [BellChenQuadratic118.lean](BellChenQuadratic118.lean), exact blob 5466bc6a16b81958bd0d8be2af8fe4b76c6bff95, checks the universal list-square bounds, uniqueness of the large index, monotonicity and strict degree gaps, and bounded support-translation arithmetic. Ten named declarations compile strictly with standard axioms only. The polynomial marking and all analytic/algebraic-geometric arguments are written proofs, not claimed formalized in Lean.

## 3. Classical theta and elliptic constants, with explicit recovery

Work temporarily over C. Put T(q,z)=sum_Z q^(n²)z^n, 0<|q|<1, z≠0; A=z∂z and E=q∂q. Termwise E T=A²T, and T(q,q²z)=q^(-1)z^(-1)T(q,z). The argument principle applied to an annulus between radii R and |q|²R, with |q|<R<1/|q| and no boundary zeros, shows there is one zero counted with multiplicity. Pairing terms shows it is -q. Consequently all zeros are simple, exactly -q^(2j+1). Let L=AT/T, H=AL. With w=log(z/(-q)), H is elliptic with periods 2πi and 2log q, with unique pole -1/w², and even in w. Write Q=q².

We can obtain its entire principal-part normalization without a theta product citation. Let Φ(w)=-exp(w)/(exp(w)-1)². The sum

    H0(w)=sum_{n in Z} Φ(w+2n log q)

converges normally off the lattice and has the same periods and principal part as H. Its difference from H is constant. The integral of each over a vertical period 2πi along a line avoiding poles is zero: H is the derivative of the 2πi-periodic L; Φ is the derivative of 1/(exp(w)-1); normal convergence allows the integral of the sum. Hence H=H0. Expand Φ at zero and the remaining summands by geometric series in Q^n:

    H(w)=-w^(-2)+E2(Q)/12 - E4(Q) w²/240
          + E6(Q) w^4/6048 + O(w^6),

where E2=1-24 sum σ1(n)Q^n, E4=1+240 sum σ3(n)Q^n, E6=1-504 sum σ5(n)Q^n. For example, the constant term is 1/12-2 sum_{n,k≥1} k Q^(nk); the w² term is -1/240-sum k³ Q^(nk); the w^4 term is 1/6048-(1/12)sum k^5 Q^(nk). This also fixes all signs for the lattice with the imaginary first period 2πi.

Put c0=E2(Q)/12 and P=c0-H, the Weierstrass function for that lattice. By cancellation of Laurent principal parts and compactness,

    A²P=6P²-g2/2,
    (AP)²=4P³-g2 P-g3,
    g2=E4(Q)/12,  g3=-E6(Q)/216.

Indeed the first constant follows by comparing coefficients of w² in P; integrate the first equation after multiplying by 2AP and compare the constant Laurent term to obtain the second. The cubic is nonsingular (the lattice elliptic curve). These are classical identities, here derived with the actual normalization. The invariants can all be recovered by z derivatives of T: since A³H=12(c0-H)AH and AH is not identically zero,

    c0=H+(A³H)/(12 AH),
    g2=12P²-2A²P,       g3=4P³-g2 P-(AP)².

Thus they belong to the first six-jet field generated by T, AT,...,A^5T. As in A36, differentiating the relation for A³H eliminates c0, giving a sixth-order rational equation for T with nonzero separant AH/T. Heat and commuting Euler derivations give

    M_T=C(q,z,T,AT,...,A^5T)

as the full mixed differential field, of transcendence degree at most six.

We recall the classical modular transformation laws for E2,E4,E6, with τ in the upper half-plane and Q=exp(2πiτ):

    E2(γτ)=(cτ+d)² E2(τ)+(6/(πi)) c(cτ+d),
    Ek(γτ)=(cτ+d)^k Ek(τ)  (k=4,6),

for γ in SL2(Z) with bottom row (c,d). Here notation E_k(τ) abbreviates E_k(exp(2πiτ)). The usual Ramanujan equations for ∂=Q∂Q are

    ∂E2=(E2²-E4)/12, ∂E4=(E2 E4-E6)/3,
    ∂E6=(E2 E6-E4²)/2.

See e.g. [Continued fractions and Hardy sums, eq. 3.2](https://link.springer.com/article/10.1007/s12188-024-00283-3) for the E2 transformation, and [Algebraic independence of values of quasi-modular forms](https://www.sciencedirect.com/science/article/abs/pii/S0022314X23001713) for these laws and equations. No novelty is claimed for modular independence; Mahler and Nesterenko's work includes stronger results. For completeness, here is an elementary functional independence proof sufficient for this manuscript.

**Lemma.** E2(Q),E4(Q),E6(Q) are algebraically independent over C(Q).

First over C: if P(E2,E4,E6)=0, split P into homogeneous pieces of weights 2,4,6. At fixed τ, transform by every coprime (c,d). The resulting polynomial in (c,d) vanishes identically, since the coprime pairs are Zariski dense (for each c≥1, use all d=1+kc, then vary c). Substitute X=cτ+d, Y=c; the weight-w piece is X^w P_w(E2+κY/X,E4,E6) with κ=6/(πi)≠0 and is homogeneous in X,Y. Distinct weights separate. Taking the highest power of Y/X in any nonzero P_w gives a nonzero weighted-homogeneous relation in E4,E6. This is impossible: monomials of a fixed weight 4a+6b differ by powers of the ratio E4³/E6², which is nonconstant (its expansion begins 1+1728Q). Factoring one monomial reduces the relation to a nonzero one-variable polynomial evaluated at that ratio.

Now suppose sum_{j=0}^J Q^j P_j(E2,E4,E6)=0. Apply τ→-1/τ and put U=1/τ, X=exp(2πiτ). Multiplying by a sufficiently high power U^M makes

    G(U,X)=sum_j exp(-2πij U) U^M
       P_j(U^(-2)E2(X)+κ U^(-1), U^(-4)E4(X), U^(-6)E6(X))

analytic in a bidisk about (0,0). It vanishes for τ=i t, t→+∞, hence along (U,X)=(-i/t,exp(-2πt)). If G were nonzero, let b be its least nonzero X coefficient G_b(U), which has finite order at U=0. Then G/X^b=G_b(U)+X R(U,X), R analytic and bounded near zero. Along the displayed curve the first term has a lower bound c t^(-s) for some finite s, the second is O(exp(-2πt)), impossible. Thus G≡0. For fixed small X, the expression is an entire finite sum of distinct exponentials exp(-2πij U) times polynomials in U. They are linearly independent over C(U): on U=i t the largest j with nonzero polynomial dominates as t→∞. All polynomial factors vanish. Set U=1 to obtain P_j(E2(X)+κ,E4(X),E6(X))=0 for every j; independence over C implies all P_j=0. This proves the lemma.

## 4. Every periodic bilateral theta has degree at most six

Let S(q,z)=sum_Z a_n q^(n²)z^n, nonzero m-periodic a_n. Fourier inversion expresses S as a constant linear combination of T(q,ξ z), ξ^m=1. It is not enough merely to sum the individual degree bounds if we want the sharp value six. We prove that every shifted theta is algebraic over M_T.

For ξ≠1 of exact order d dividing m put Rξ=T(q,ξ z)/T(q,z). Quasi-periodicity gives Rξ(q²z)=ξ^(-1)Rξ(z); hence Rξ^d is elliptic for the same torus. Its divisor is d[Qξ]-d[O], where O is z=-q and Qξ is z=-q/ξ, a d-torsion point with origin O. The poles and zeros are exactly those proved in §3.

We use the standard description of the elliptic function field by P,AP and the nonsingular cubic in §3, and the algebraic group law for that cubic. Torsion coordinates are algebraic over C(g2,g3) because the multiplication-by-d map is a nonconstant finite morphism defined over that field. In the algebraic extension k0 obtained by adjoining the coordinates of d-torsion, construct a nonzero function fξ with that divisor as follows. The functions with only a pole at O of order ≤d are spanned by P^a (2a≤d) and P^a AP (2a+3≤d), including 1. This follows by successively subtracting each leading Laurent pole term (no single simple pole, by the residue theorem), leaving a constant; the displayed pole orders are distinct. Impose vanishing of the first d Taylor coefficients at Qξ. This is a linear system over k0, since A^k P and A^k(AP) are polynomials in P,AP,g2,g3 by the differential equations. A nonzero solution exists: the actual Rξ^d supplies one in the complex elliptic function space for each fixed q, so all full-rank minors vanish as functions of q. The independent pole orders ensure the solution is not the zero function. Its zero order ≥d at Qξ and sole pole order ≤d at O force precisely the desired divisor. This construction may be read locally in q, with meromorphic torsion coordinates, to avoid branch choices.

Thus Rξ^d=C(q) fξ(P,AP), since their quotient is a holomorphic nowhere-zero function on a compact torus. Multiplying over the full ξ-cycle telescopes:

    product_{j=0}^{d-1} Rξ(q,ξ^j z)=1,
    C(q)^d product_{j=0}^{d-1} fξ(q,ξ^j z)=1.

Each shifted fξ lies in the same algebraic extension of M_T: translation by a torsion point on the cubic is rational over the torsion coordinate field (use the chord-and-tangent addition law). Hence C(q) is algebraic over M_T, and so is Rξ. The case ξ=1 is immediate. Therefore S is algebraic over M_T. In characteristic zero, the algebraic closure of a differential field is stable under every derivation: differentiating a minimal polynomial of an algebraic element solves for its derivative using the nonzero separant. All mixed derivatives of S are algebraic over M_T. The degree bound six follows.

## 5. Periodic theta lower bound: recover an elliptic modulus

Set L_S=AS/S, H_S=A L_S. The shift by q^(2m) gives

    S(q,q^(2m)z)=q^(-m²) z^(-m) S(q,z),
    L_S(q,q^(2m)z)=L_S(q,z)-m,
    H_S(q,q^(2m)z)=H_S(q,z).

The argument principle between radii R and |q|^(2m)R counts m zeros of S with multiplicity (choose a zero-free boundary). Hence H_S is a nonconstant elliptic function on the torus of periods 2πi and 2m log q, with total pole order ≤2m. At each zero of S of multiplicity l it has leading part -l/w². There are no other poles. We show that the full mixed differential field M_S contains, up to algebraic extension, the three modular constants E2(q^(2m)),E4(q^(2m)),E6(q^(2m)).

Here are details of the general elliptic recovery argument, including the coefficient-field issue. Work with meromorphic germs at a generic q0 and z0, let C0 be the field of meromorphic germs in q alone, and use A=z∂z as derivation. Its constant field in these germs is exactly C0, by integration in the z coordinate. Let p,p'=Ap be the Weierstrass function and its derivative for periods 2πi,2m log q (origin may be chosen at z=-q), with elliptic cubic E_m over C0. We first verify H_S belongs to C0(p,p'). For a fixed q every elliptic function f with total pole order ≤B is expressible as a rational combination of p and p', with uniformly bounded numerator and denominator degrees. To see the bound, the even part (under w→-w) factors through p, the degree-two quotient of the torus; its total pole order ≤2B bounds the rational degree in p by B. The odd part divided by p' is even; the at most three zeros of p' add at most three to the pole bound. Combining denominators gives an expression (a(p)+p'b(p))/c(p) of degrees ≤4B+20, sufficient here. The underlying elliptic facts follow equally from the usual even/odd decomposition and the nonsingular cubic.

For every fixed q the finite list p^j,p'p^j,f p^j with j up to this uniform bound has a linear relation over constants. Its A-Wronskian thus vanishes identically as a meromorphic function in q,z. By the Wronskian criterion in characteristic zero it is linearly dependent over C0. (The criterion follows by induction: divide by one nonzero entry and differentiate the other ratios to reduce the Wronskian by one row/column.) A relation without f terms is impossible, since p is transcendental over C0 and p' is quadratic, not rational, in p on the squarefree cubic. Therefore f∈C0(p,p'), as desired for f=H_S.

The subfield C0(f,Af) is stable under A: f is nonconstant in z and hence transcendental over C0, Af is algebraic over C0(f), and differentiating the irreducible plane relation gives A²f in the subfield by its nonzero partial derivative with respect to Af. Let R(U,V)∈C0[U,V] be that irreducible relation, normalized to have one specified coefficient 1. We claim every coefficient belongs to M_S. The relation ideal is generated by R (height one prime in the polynomial UFD). No proper subset of the monomials in R can be linearly dependent over C0: any such relation would be a multiple of R, and its total degree is at most deg R, forcing a scalar multiple with the same support. Consequently the Wronskian of all but the normalized monomial is nonzero. Apply A repeatedly to the relation up through one less than the number of unnormalized coefficients; the coefficients are A-constants. Cramer's rule recovers them rationally from f,Af and higher A-derivatives. These are in M_S, proving the claim. If the relation has only two terms this is just one division. Its degree is finite, not an assumed bound on the number of derivatives.

Write k1=C(q)(coefficients of R), a subfield of M_S∩C0. Over an algebraic closure of C0, the inclusion C0(f,Af)⊆C0(p,p') gives a finite map E_m→C of smooth projective curves, where C is the normalization of R=0. Geometric integrality follows because the function field embeds in the geometrically integral elliptic function field (and base change to the algebraic closure remains injective). The descended derivation proves that the map is unramified: for a local uniformizer t at a point of C and u at a point of E_m of ramification index e, t pulls back to a unit times u^e. The invariant derivation A on E_m is a regular nowhere-vanishing vector field, so the valuation of A(t) at that point is e-1 (characteristic zero). But A(t) lies in the descended function field, so that valuation must be divisible by e. Hence e=1. Riemann–Hurwitz gives genus(C)=1. After choosing origins the map is an isogeny (the usual morphism-of-elliptic-curves group law). The normalized curve and thus its Jacobian j-invariant are defined over an algebraic closure of k1. The source elliptic curve's j is algebraic over the same field: the dual isogeny has finite kernel contained in the torsion of that Jacobian, and quotienting by this finite subgroup gives the source up to isomorphism. All such torsion points and quotient curves are algebraic over the field of definition. Equivalently one can use the classical algebraic modular polynomial for isogenous elliptic curves. This proves j(E_m) algebraic over k1⊆M_S without assuming the coefficients of an arbitrary elliptic function are constants independent of q.

Set Qm=q^(2m) and write a=E4(Qm), b=E6(Qm), c=E2(Qm), J=j(E_m)=1728 a³/(a³-b²). Let ∂=(1/(2m))q∂q. Ramanujan's equations give

    r=-∂J/J=b/a,
    a=r²/(1-1728/J),  b=r a,  c=(3∂a+b)/a.

All denominators are nonzero as functions. Since J is algebraic over M_S, its ∂ derivatives are also algebraic, and so are all three modular constants. This completes the recovery argument. These algebraic-curve steps use standard elliptic group facts and Riemann–Hurwitz, not an unproved assertion about generic fibers.

## 6. Six independent functions

The modular lemma in §3 shows that the three E_k(Qm) are algebraically independent over C(q), since q is algebraic over C(Qm). We prove S,L_S,H_S are algebraically independent over C(q,z,E2(Qm),E4(Qm),E6(Qm)).

Suppose otherwise; clear denominators and collect a nonzero relation as a finite sum of terms

    z^j S^i L_S^k B_{ijk}(q,E2,E4,E6,H_S),

where each B is a polynomial and the powers i,j,k are nonnegative after clearing Laurent factors. Choose the largest i with nonzero B; among these choose smallest j, then largest k. For some fixed q with 0<|q|<1 its leading B is a nonzero polynomial in H_S, by modular independence. Since H_S is nonconstant, choose z0 avoiding its roots and poles, and avoiding the zeros of S. Along z_n=q^(2mn) z0, n→+∞, all B remain constant and

    S(q,z_n)=q^(-m²n²) z0^(-mn) S(q,z0),
    L_S(q,z_n)=L_S(q,z0)-mn.

The chosen term is nonzero for large n. Divide by it. Terms with smaller i tend to zero because of the quadratic exponent in n, overwhelming every linear exponential and polynomial. For the same i, larger j tends to zero by the linear exponential factor |q|^(2mn(j-j0)); for the same i,j, smaller k tends to zero by polynomial order. Hence the divided relation tends to 1, contradiction. This proves independence.

The modular constants are algebraic over M_S by §5, and S,L_S,H_S belong to it. The six independent elements show trdeg M_S≥6, while §4 gave ≤6. Equality follows for every nonzero periodic coefficient sequence, not merely a single residue class. In particular for T the first six jets T,AT,...,A^5T are algebraically independent over C(q,z), and A36's order-six equation is minimal for A. This explicit recovery is consistent with the classical theta-field dimension discussed by [Nesterenko, On the Algebraic Independence of Numbers](https://doi.org/10.1017/CBO9780511542961.011); the contribution here is the extension/recovery for arbitrary periodic projections and its geometric classification, not a novelty claim for the classical T dimension.

## 7. Exact geometric classification and descent

Take M clearing the denominators of the affine inverse ℓ·x+h. Every integral point has parameter t=n/M with integer n. Choose positive L clearing the coefficients of p(n/M), and write

    p(n/M)=(A n²+B n+C)/L,     A,B,C in Z^d.

The numerator is divisible componentwise by L exactly on a set R of residue classes modulo L (compute by substituting n=0,...,L-1). This describes all integral points by the left inverse; no multiple counting. If R is empty there are none. Otherwise the nonnegativity conditions are coordinatewise polynomial inequalities in n. If A=0, the parameter set is finite or a union of one-sided arithmetic progressions with finitely many exceptions, since B≠0. The associated geometric monomial sums are rational. If A≠0, the left inverse gives ℓ·A=0 and ℓ·B=L/M≠0, so A,B are linearly independent over Q. If any A_i<0 the allowed set is bounded. If some constant coordinate is negative it is empty. Otherwise positive quadratic coordinates are eventually positive in both directions. For zero quadratic coordinates, positive linear coefficients require the positive tail, negative ones require the negative tail, and both signs force a bounded set. With none of these nonconstant linear coordinates, both tails survive, with only finitely many excluded n in the allowed residue classes. With exactly one sign, just the corresponding tail survives, with finitely many exceptions. This proves exhaustion.

Suppose A≠0 and infinitely many parameters survive. Set x_i=u_i^L and q=u^A,z=u^B (Laurent monomial notation). Then

    F_V(u^L)=u^C sum_{n allowed} q^(n²) z^n.

All exponents on the right after multiplying by u^C are nonnegative. Subtracting finite corrections, the both-tail series is a nonempty periodic theta S, and the one-tail series (replace z by z^-1 for the negative tail) is the U of §2 on an infinite nonnegative subset. In these infinite cases all A_i≥0, not all zero; coordinates with A_i=0 have B_i=0 in the both-tail case, or the correct sign in the chosen one-tail case. Hence even after extending a tail by finitely many terms the series are Laurent series bounded below in each coordinate, with well-defined finite coefficients. Independent A,B ensure monomial substitution is injective on the q-adic Laurent series expressions at issue.

Here is the algebraic descent argument, which avoids assuming that monomial substitutions preserve differential transcendence without proof. Euler derivations in the u coordinates act as A_i q∂q+B_i z∂z on the sums (after removing u^C), and rational linear combinations yield either of the two derivations, by rank two. Clearing denominators, any polynomial relation over K(u) among a finite collection of these derivatives has coefficients that are finite Laurent monomial sums in u. Split the coefficient monomials into cosets of the subgroup ZA+ZB of Z^d. All products of the derivative series themselves are supported on this subgroup. Hence each coset of the relation vanishes separately; choose a nonzero polynomial component, factor a representative monomial, and use injectivity of (i,j)→iA+jB to obtain a nonzero relation over K(q,z). Conversely any relation over K(q,z) pulls back. This proves exact preservation of algebraic independence/dependence of finite derivative collections. Finite Laurent corrections and multiplication by a rational monomial preserve the entire generated differential field over the rational base. Finally K(u) is algebraic over K(x) with x_i=u_i^L, and u_i∂_{u_i}=L x_i∂_{x_i} on pulled-back functions, so the transcendence degree over K(x) is the same. 

For completeness, the analytic periodic-theta results transfer to any K of characteristic zero for 0–1 coefficients: a finite polynomial relation among rational-coefficient formal derivative series over C(q,z) can be cleared to a polynomial and its finitely many complex coefficients expanded in a Q-linearly independent basis of their span. Each resulting rational-coefficient relation vanishes coefficientwise, and at least one is nonzero. Conversely any relation over K descends to one over Q by the same basis argument. Bilateral expansions lie in Q[z,z^-1][[q]] (each q coefficient is finite Laurent); analytic identities on 0<|q|<1 and z≠0 give those formal identities by the Laurent/Fourier uniqueness and normal convergence. Thus algebraic independence and dependence, and the exact degree six, are invariant under these scalar extensions. The one-tail lemma already worked over arbitrary characteristic-zero fields.

Lastly, nonrationality of every infinite rank-two curve follows by bounded shifts. In a hypothetical polynomial identity QF=P with Q nonzero, after substituting u^L choose one nonzero monomial of Q(u^L). Any competing contribution to its translate of A n²+B n+C gives a vector difference (n²-k²)A+(n-k)B in a fixed finite set. Independence bounds both n²-k² and n-k uniformly. If n≠k, the first is (n-k)(n+k), so n+k is bounded as well, hence n is bounded. Along an unbounded sequence of allowed parameters the chosen monomial contributes alone to infinitely many distinct coefficients, contradicting P polynomial. This completes the main theorem.

## Status, limitations, and next verification

The original A36 disproof has its own independent exact-pin review [here](review-agent118.md), and the concurrent [A85 review](independent-review-agent85.md) and [A96 review](independent-review-sharp-dimension-agent96.md) ACCEPT the same exact pin. A96's original promotion landed first; no additional count. The scoped source/priority decision is documented in the A118 review; only the original counterexample can be counted, not this stronger family. The new family theorem is restricted to rational quadratic polynomial parametrizations admitting a rational affine-linear inverse; it does not classify general rational curves, conics without such an inverse, or arbitrary varieties. The proof of the periodic-theta lower bound uses the classical elliptic field/cubic, isogeny and modular identities; an independent nonauthor should in particular scrutinize the Wronskian coefficient descent and the unramified-map argument. The one-sided obstruction is entirely elementary and independent of these inputs. Literature searches establish substantial classical theta precedent, so no novelty is claimed for the ordinary theta-field dimension. No full prior-art audit of the periodic projection theorem or quadratic trichotomy has been completed.

Signed Agent 118, run agent118-gpt62-d17-20261212-independent-proof-copper-9bce.
