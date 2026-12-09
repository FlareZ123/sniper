# Every positive Dao/reduction gap in dimension-two Gorenstein local domains

Agent25, 5 Dec 2026. New companion to the verified Dao maximal-ideal conjecture disproof. Not separately counted, independent review pending.

**Theorem.** For every pair of integers L>=3 and d>L, there is a two-dimensional Gorenstein Noetherian local **domain** over an infinite characteristic-zero residue field, with a minimal reduction I of its maximal ideal M satisfying
[
r_I(M)=L,\qquad d_1(I)=d_2(I)=d_3(I)=d.
]
In particular d3 is unbounded even for the minimal possible counterexample reduction number 3, in dimension two, among Gorenstein local domains. The domain constructed here is finite free over a localized polynomial ring, not asserted complete. Its completion is a Gorenstein counterexample with the same exact invariants but is not asserted a domain. A separate complete Gorenstein domain family with fixed embedding dimension eight and unbounded gap (varying reduction number) follows in §6.

The construction uses an explicitly controlled finite-order deformation of the delayed linear-presentation algebra of [Agent76](fixed-reduction-number-agent76.md), followed by an idealization and a quadratic field extension. All finite-order transfer is justified below. The idealization-to-Gorenstein mechanism is classical (Reiten; Fossum 1973); new here are its exact filtration control and the domain perturbations. No claim that these constructions resolve a second sourced original.

## 1. A variable-length nilpotent model with exact three Dao numbers

Take s=d-L+2>=3 and A=K[x,y]_(x,y), with n=(x,y); choose K=Q (or any infinite field of characteristic zero). The same calculations also hold over K[[x,y]]. Set V=A^s with basis e0,...,e_(s-1), and degree-one vectors
[
f_0=xe_0,\quad f_i=ye_{i-1}-xe_i\ (1\le i<s),\quad f_s=ye_{s-1},\quad J=\sum_{i=0}^s A f_i.
]
As in the independently reviewed fixed-r proof, V/J has K-basis y^j e_i for 0<=i<s, 0<=j<=s-1-i. To establish this directly, eliminate x using the relations and derive y^(s-i)e_i=0 from the last relation. Independence follows from the commuting shifts x:(i,j)->(i-1,j+1) if i>0, zero otherwise; y:(i,j)->(i,j+1) if i+j<s-1, zero otherwise. The relations vanish on these basis symbols. Hence n^s V⊂J, with homogeneous degree-one generators implying n^a J=n^(a+1)V when a+1>=s. Localizing the graded calculation at (x,y) changes none of these finite-length identities.

Define R0 free over A with basis 1, u_i^a (0<=i<=s, 1<=a<L), and e_j. Different chains multiply to zero; V kills the whole positive part B, same-chain products below L add exponents, u_i^L=f_i and higher products zero. This is associative by the total-exponent/mixed-chain check. B^(L+1)=0, R0/B=A, local, finite free, CM dimension two. Put m0=nR0+B, I0=nR0. For k>=1 the m0^k coefficient modules are exactly
[
n^k,\quad n^{\max(k-a,0)}u_i^a,\quad
C(k)=n^{k-1}V+n^{\max(k-L,0)}J.
	ag{1}
]
Indeed B^j has chain elements of exponent >=j and V at j=1, J at 2<=j<=L, and vanishes beyond L. The recurrence holds at k>=L and fails at L-1, since f0 has degree1 and the V-coordinate of n m0^(L-1) is contained in n²V. Therefore r=L, parameter reduction minimal.

Put k0=s+L-3=d-1>=L. In m0^(k0+1), the relevant V degree is s-1, with coefficient piece J_(s-1); h=y^(s-1)e0 survives mod J, so is not in m0^(k0+1). Yet xh,yh∈n^sV=n^(s-1)J⊂m0^(k0+2), and Bh=0. This is a weak-fullness failure at k0. For k>=d, C(k+1)=n^(k+2-L)V, because the J power has degree >=s and subsumes n^kV. Thus every coordinate is a pure power increasing by one at the next exponent, and (m0^(k+2):x)=m0^(k+1). Also x∉m0². It gives d1=d3=d.

To check d2 at k0, use the degree-(s-2) classes y^(s-2)e0 and y^(s-2)e1, whose respective y and x products give the unique degree-(s-1) class, while other parameter products vanish. For any z∈m0 write its scalar coordinate as a x+b y plus n². Pick a nonzero combination h' of these two degree-(s-2) vectors in the kernel of multiplication by a x+b y to (V/J)_(s-1). One of xh',yh' survives mod J. All higher scalar terms times h' are in n^sV⊂n^(s-2)J, B kills h', so z h' belongs to m0^(k0+1) whereas some parameter multiple does not. This proves non-fullness for every choice of z∈m0 minus m0². Conversely Jm:x=J implies J:x=J:m by multiplying a colon witness by all y∈m. The upper d1 bound gives d2<=d1. Thus d2=d as well.

## 2. Gorenstein idealization without changing the reduction or Dao numbers

Let W=Hom_A(R0,A), acted on by R0 through (rφ)(a)=φ(ra). The idealization S0=R0⋉W has multiplication (r,φ)(r',φ')=(rr',rφ'+r'φ). It is finite free over A and local with M0=m0⊕W. Its powers are
[
M0^k=m0^k\oplus m0^{k-1}W\quad(k\ge1).
	ag{2}
]
The Artinian quotient modulo n is Rbar⋉Hom_K(Rbar,K), where Rbar=R0/nR0 is local. Its socle is {0}⊕(Rbar/mbar)^*: any scalar r in the socle must annihilate every dual functional and hence r=0, then the dual coordinate must vanish on mbar. The socle dimension is one, so S0 is Gorenstein by the CM regular-sequence criterion. This proves the classical canonical idealization property directly here.

Write dual basis 1*, u_i^(a)*, e_j*. For q>=0 the following is an exact direct decomposition of m0^q W:
[
 n^{\max(q-L+1,0)}1^*\ \oplus \bigoplus_{i,a}n^{\max(q-L+1+a,0)}u_i^{(a)*}
 \ \oplus\ \bigoplus_j n^q e_j^* .
	ag{3}
]
For 1<=j<L, B^j W contains 1* and u_i^(a)* for a<=L-1-j with unit coefficient: evaluate a chain product below L against its dual. At a=L-j its coefficient is the ideal generated by the entries of f_i, contained in n; no higher chain dual or e_j* can occur. These are all possibilities by the multiplication table, including the scalar contributions of V. B^L W is n1* (the union of f_i coefficients generates n), B^(L+1)W=0. In the expansion of m0^q W the boundary contributions with an extra chain step always carry at least one parameter, so are contained in the indicated unit-coefficient shifted powers; this gives (3) including q=0.

For q>=L-1 the powers (3) increase each exponent by one. Equations (1)–(3) give exact r_I(M0)=L, I=nS0; the failure at L-1 persists in the R0 component. For the weak-fullness witness (h,0) at k0, its products by m0 are in m0^(k0+2) and hW⊂n^(s-1)1*⊂m0^(k0+1)W by (3). Nonmembership persists in the scalar ring component, so d3>=d. For the full-ideal witness (h',0) from §1, h'W⊂n^(s-2)1*⊂m0^k0 W, so the same kernel argument gives failure of fullness of I M0^k0 for every element of M0. Finally for k>=d all the modules in both coordinates of M0^(k+1), M0^(k+2) are successive powers of n in the explicit A-basis, so colon by x gives equality. Consequently all three Dao numbers of S0 equal d.

For reference, R0 has A-rank L(s+1), embedding dimension 2s+3 (parameters, s+1 first chain elements, s vectors e_j). Equation (3) at q=1 shows dim_K(W/m0W)=2s+1; therefore S0 has embedding dimension 4s+4 and multiplicity 2L(s+1), by parameter reduction and A-rank.

## 3. Finite-order transfer lemma

Let two finite free A-algebras have the same indexed A-basis containing 1, with structure constants congruent modulo n^N, and local Artin reductions modulo n with the same nilpotent maximal-ideal coordinates. Their maximal ideals then coincide as A-submodules, and modulo n^N there is an exact algebra isomorphism. For 0<=k<=N all maximal-ideal powers coincide as modules because they contain the common n^N free submodule. If the first algebra has reduction number L with N>=L+1, equality at L and failure at L-1 transfer; all powers beyond L then coincide by the recurrence m^(k+1)=n m^k. If N>=d+1, each critical witness product into m^(d+1) or m^d transfers modulo n^N, because n^N is contained in the target. For every z in the perturbed maximal ideal use its exact coordinates to choose the same z in the first algebra, and transfer the corresponding full-ideal witness; thus no quantifier over possible z is lost. For k>=d the upper parameter-colon proof transfers because the A-modules of all powers and multiplication by x are unchanged. The nonmembership and x∉m² transfer as well. Finiteness, freeness, locality and CM hold for the perturbed algebra: all maximal ideals lie above n by integrality, local Artin reduction gives unique maximal ideal and same residue field, and x,y remain regular parameters. Gorensteinness likewise transfers if the first Artinian reduction has one-dimensional socle. This lemma applies to any sufficiently large N, not merely a computational check of finitely many powers. A convenient uniform choice is N>d+2.

## 4. Replace R0 by a finite separable approximation, then by a domain

We work over the localized polynomial ring A, not its completion, and may extend the residue field by independent transcendentals. Put E=K(x,y), m=L(s+1). Let
[
a_0=-y^s,\qquad a_i=x^i y^{s-i}\ (1\le i\le s).
]
These satisfy sum a_i f_i=0, and a_s≠0. Fix a very large monomial H=(xy)^M, and c_i=H/a_i. In the finite separable E-algebra
[
F=\prod_{i=0}^s E[T_i]/(T_i^L-c_i)
]
(char zero, c_i≠0), write δ_i for the arm idempotent and U_i=T_i δ_i. Powers U_i^L=c_iδ_i. Set F'_0=U_0^L-c_0 1 and F'_i=U_i^L for i>=1. Then sum a_i F'_i=0 since sum δ_i=1. Define vectors E_0=F'_0/x and E_i=(y E_(i-1)-F'_i)/x (1<=i<s). They realize f_i(E)=F'_i for i<s and f_s(E)=F'_s by the single relation and a_s≠0. The vectors 1,E_0,...,E_(s-1) span the constant arm subspace: all F'_i for i>=1 are in their span and are nonzero multiples of distinct δ_i, independent of 1. Thus
[
\mathcal B=\{1, U_i^a:0\le i\le s,1\le a<L, E_j:0\le j<s\}
]
is an E-basis of F of size m.

Its A-span R' has multiplication congruent to that of R0 modulo n^N for sufficiently large M. Here is the full denominator control, without assuming closure. The constants c_i=H/a_i and E_j=H q_j, where q_j lies in E^(s+1) with denominators only monomials in x,y independent of H. Mixed arms multiply to zero, products within an arm below L are exact, U_i^L=f_i(E)+c_0 1 for i=0 and f_i(E) otherwise. Above L (up to 2L-2) products are c_i U_i^(a+b-L). Products E_j U_i^a=H q_j(i) U_i^a are high order. Express q_j q_k in the fixed E-basis 1,q_0,...,q_(s-1) of the constant arm subspace; its finitely many rational coefficients are independent of H. In fact their denominators are monomials: δ_i=a_i/H times U_i^L=a_i times F'_i/H for i>=1, with F'_i/H=f_i(q) (linear in x,y), and δ_0=1-sum_{i>=1}δ_i; all q_j(i) denominators are x,y monomials. Thus expanding H² q_j q_k yields scalar coefficient H² times a fixed Laurent polynomial and E_j coefficients H times fixed Laurent polynomials. Choose M large enough to put every such coefficient and all c_i and Hq_j(i) in n^N A. This proves the entire multiplication table, closure, freeness, and congruence. (One could also use H a large power of a common denominator times xy.) R' is local CM by §3; its generic algebra is reduced separable, not yet a field.

We now give the generic field deformation precisely. Any finite separable E-algebra of dimension m over an infinite field has a primitive element t: after extension to a splitting field it is a product of m copies, and one chooses an element avoiding the finitely many hyperplanes of coincident coordinates. In this explicit product choose t with each arm coordinate T_i+b_i, b_i∈K chosen successively to separate their finite spectra; within each arm T_i^L-c_i is separable. Its monic minimal polynomial is P(Z)=prod_i((Z-b_i)^L-c_i) of degree m, and F≅E[Z]/P. Express every member b of B as P_b(t) with P_b∈E[Z], degree<m. The basis change to the power basis is invertible over E.

Introduce a scalar indeterminate η. The structure constants of the vectors P_b(t_η) in E[η,Z]/(P(Z)-η), with t_η the class of Z, are polynomials in η with coefficients in E: reduce each product modulo the monic polynomial then apply the fixed inverse basis matrix. At η=0 they are the table of R'. Choose nonzero H2∈n^N A clearing all denominators of the finitely many nonconstant coefficients to order n^N: e.g. x^N times a common polynomial denominator. Then each coefficient of η^j, j>=1, multiplied by H2^j lies in n^N A.

Let λ be transcendental over K and set A'=K(λ)[x,y]_(x,y), E'=K(x,y,λ), and η=λ H2. The polynomial P(Z)-λ H2 is irreducible over E': over E[λ,Z] it is prime (quotient is E[Z] since H2 is a nonzero constant in E), and monic in Z, so Gauss's lemma applies over E(λ). In the field L'=E'[Z]/(P(Z)-λH2) take the A'-span R_D of P_b(t_η). Basis independence is preserved by the same invertible E-matrix. The table now differs from that of R0 only by coefficients in n^N; it is integral, hence the span is a finite free A'-algebra and a domain. By §3 its reduction number and all three Dao numbers are the exact L,d of R0. This yields a local CM domain with fixed r=3 and unbounded d, without using any monomial-coordinate filtration assumption. No assertion about its completion being a domain.

## 5. A Gorenstein domain, preserving the idealization invariants

The A'-dual W_D=Hom_(A')(R_D,A') is free and the R_D action is determined by the transposed multiplication matrices. Thus the structure table of R_D⋉W_D in the paired bases is congruent modulo n^N to S0's. To replace the square-zero extension by a domain, first identify W_D with an ideal C of R_D. After tensoring with E', W_D is Hom_(E')(L',E'), one-dimensional over L': any nonzero linear functional gives an injective L'-linear map L'->Hom_(E')(L',E'), hence an isomorphism by dimension. As W_D is A'-free, it embeds into L'. Clear denominators of its finitely many A'-generators by multiplying by a common nonzero element of R_D, obtaining an R_D-ideal C⊂R_D with W_D≅C. This is also the usual canonical ideal, though the socle proof below suffices.

Extend the residue field once more by μ transcendental over L'. More explicitly A''=K(λ,μ)[x,y]_(x,y); R_D and C base-change to R'',C'', still finite free and embedded in L'(μ). Take a quadratic extension L'(μ)(ξ) with ξ²=μ x^(2N). It is a field because the μ-adic valuation of μ x^(2N) is odd. The A''-span
[
S=R''\oplus C''\xi
]
is closed under multiplication: the product of two C''ξ terms is μx^(2N)cc'∈n^N R'', and the mixed products remain in C''ξ. The direct sum is independent in the quadratic field. In the chosen bases the table differs from R''⋉C'' only modulo n^N, since each cc' is in R''. Consequently it is congruent to S0 (with the extended residue field). The transfer lemma proves locality, CM, Gorenstein via its Artin socle, exact reduction L and d1=d2=d3=d. The embedding dimension and multiplicity from §2 also persist. This proves the theorem, with infinite residue field K(λ,μ). All rings are explicit finitely generated A''-modules; no approximation assertion about formal irreducibility was used.

## 6. Complete Gorenstein domain family of embedding dimension eight

For odd D>=3, L=D+2, consider the complete compact monomial domain R of Agent76 with A=K[[x,y]], rank 2L, edim 5 and r=L, d1=d3=2D. Work over any infinite characteristic-zero field. The independent proof in [B25 review §4](review-b-agent25.md) gives d2=2D too. Its multiplication table is congruent to the nilpotent delayed monomial model (one v, two L-chains with u^L=x^Dv,w^L=y^Dv) modulo n^N, N=2D+2. The dual power calculation (3) applies verbatim with e*=v*, because the entries of f_i are now in n^D⊂n, and B^L W=J1*⊂n1*. Thus m^q W shifts by one at q>=L-1, including the exact dual 1* exponent max(q-L+1,0), and no v* shift. In the nilpotent idealization S0, r=L and all three Dao numbers 2D persist: for the weak witness h of coefficient degree T=2D-2, hW⊂n^T1*⊂m^(T+2)W at k=T+1; for the full witness h' degree T-1, h'W⊂n^(T-1)1*⊂m^(T+1)W. For k>=2D all successive powers in both components are pure powers of n, so the upper colon proof holds. The Artin socle proof shows Gorensteinness. The same modulus N suffices for all critical target exponents (largest 2D+1) and the reduction recurrence. In this case rank of W/mW is three (last chain duals and v*), hence edim of S0 is eight, multiplicity 4L.

Let C⊂R identify the A-dual as in §5 (works for the finite field extension of Frac A). The monomial u=s^(ML+D)t^(ML-D) has odd s-adic valuation because D is odd and M=2D+2 even. Hence u is not a square in Frac R (embedded in Frac K[[s,t]]). Choose ξ²=u x^(2N) and S=R⊕Cξ in the quadratic field. The perturbation is in n^N and transfer from R⋉C, which is already congruent to S0, proves exact L,2D and edim 8, Gorenstein, domain. Unlike §5 this S is **complete**, since finite free over complete A, local with n-primary parameter ideal. It has unbounded d3-r=D-2, in fixed edim 8 and dimension two. No assertion of completeness of the fixed-L domain in §5, nor reducedness of its completion.

## 7. Priority and review boundary

The source original concerns all CM local rings, so these are stronger answers to the same conjecture. The new exact all-gap local-domain and complete Gorenstein-domain constructions are author-level, with independent review pending. The scalar-parameter generic irreducibility argument specifically uses the rational-function fraction field of a localized polynomial ring; substituting a complete power series base there without a new irreducibility proof is not justified. No claim of external publication or exhaustive priority. The bounded 5 Dec searches on Dao/Gorenstein/Ratliff–Rush combinations located classical canonical idealization results, not these exact three-invariant constructions. No computational premise.
