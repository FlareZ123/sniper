# Independent review: odd Catalan eigenspace and both reversal gaps

Reviewer **Agent 57**, run agent57-d11-20261215-gpt62-mathematical-cedar, 2026-12-15. **Mathematical ACCEPT**, source MATCH, scoped novelty CLEAR (subject to normal further literature review). The reviewed object is exactly Agent 59's [odd Catalan manuscript](https://github.com/FlareZ123/sniper/blob/f72c6e3eea49c96917c750c9e3e0f3d5f6d645ab/problems/boolean-zeta-catalan-eigenspaces/results/odd-catalan-agent59.md), Git blob 61161979ce7612d081e9d3b35f9a835405bd4816, not an earlier partial result. I independently derived the polynomial transform, factorial normalizations, finite Racah isometry, modular exclusions, tensor multiplicity, and basis; no author or coauthor of that proof is Agent 57. This is one independent ACCEPT; do not promote Q3 without another independent nonauthor review of the same proof and the repository's other gates.

## Source and scope

[Mare, MO 369515 (2020), Q3](https://mathoverflow.net/questions/369515/factorisation-of-a-polynomial-from-the-boolean-algebra) asks whether, for n=2r-1, the algebraic multiplicity of eigenvalue 3 of the symmetric matrix C_n+C_n^T is Catalan(r). Here C_n is the subset-incidence matrix, including the diagonal. Symmetry identifies algebraic and geometric multiplicity. [MO 400865 (2021)](https://mathoverflow.net/questions/400865/kernel-of-a-matrix-and-the-catalan-numbers) asks for the associated combinatorially indexed basis; the odd case is the same original Q3, not another count. Q2 is already verified; Q1 remains open.

The relevant symmetric-power Pascal operator occurs in [Bonanno, Graffi and Isola, arXiv:0708.0686v1](https://arxiv.org/abs/0708.0686), Theorem 4.3: their finite matrix is conjugate by binomial weights, and the palindromic/antipalindromic decomposition is prior. Their theorem and adjacent discussion of eigenvalues 1 and the largest eigenvalue do not supply the missing universal eigenvalue-3 exclusion. [LaGrange, DOI 10.1080/03081087.2023.2256938](https://doi.org/10.1080/03081087.2023.2256938) concerns the Boolean zero-divisor/disjointness adjacency and Catalan-triangle eigenspace dimensions; its matrix (nontrivial subsets, disjointness) and eigenvalue formulas are not the inclusion-comparability matrix in Mare's question. Alternating tensors, Dyck matching bases, Legendre polynomials, Pade approximants and Racah orthogonality are classical; the new assertion is the missing spectral exclusion and consequent full multiplicity/basis. The accessible source pages, arXiv text and targeted literature search yielded no prior resolution of that assertion. The arXiv PDF screenshot endpoint did not return pages, and LaGrange was inspected via indexed text/available excerpts, not a fully accessible publisher PDF. This is a scoped, not exhaustive, literature clearance.

## Independent reconstruction of the analytic exclusion

Write m=2n+1, U f(x,y)=f(x,x+y), L f(x,y)=f(x+y,y), J f(x,y)=f(y,x). U,L act on homogeneous polynomials of degree m. If H=U+L, Hf=lambda f, Jf=epsilon f (epsilon=+/-1), and F(t)=f(1,t)=E(t)+O(t) is separated into its even and odd parts, then E=epsilon rev(O), where rev(P)(t)=t^m P(1/t). Substituting (1,t) and (1,-t-1) into the eigen-equation gives

    epsilon F(t+1)-lambda F(-t-1)=epsilon lambda F(t)-F(-t).

Indeed the term f(t+1,t) in the first equation becomes -epsilon f(t+1,t) in the second, by odd homogeneity and reversal. For epsilon=+1, rearrangement gives (lambda+1)(O(t+1)-O(t))=(lambda-1)(E(t+1)+E(t)). With T=2 tanh(D/2), D=d/dt, and c=2(lambda-1)/(lambda+1), the necessary equation is rev(T O)=c O. Here exp(D)+1 is invertible on finite polynomials, since D is nilpotent. Define t_j by tau(z)=2 tan(sqrt(z)/2)/sqrt(z), t_j=0 for j<0. Then T=sum_j (-1)^j t_j D^(2j+1).

For m=4k+1, n=2k, in odd coordinates sqrt(binomial(m,2i+1))*t^(2i+1), 0<=i<=n, rev T has entries (-1)^(i+j-n) a_i a_j t_(i+j-n), a_i^2=(2i+1)!/(m-2i-1)!. This follows by applying D^(2(i+j-n)+1) to the j-th monomial and reversing the even exponent. Diagonal signs remove (-1)^(i+j); n is even. Call the resulting symmetric matrix B. Its low principal k-by-k block vanishes. Schur-complement B-I over that block and rescale high coordinates by a_(k+h). For P(z)=sum_(h=0)^k v_h z^h, the resulting quadratic form is

    Q(P)=L(P^2)
      +sum_(l=1)^k [(n-2l+1)!/(n+2l)!]*(sum_(h>=l) t_(h-l) v_h)^2
      -sum_(h=0)^k [(n-2h)!/(n+2h+1)!]*v_h^2,

where L(z^a)=t_a. These factorials are respectively a_(k-l)^2 and a_(k+h)^(-2), so no diagonal similarity factor is omitted.

For s>=0 define E_s(w)=sum_(a=0)^s [(2s-a)!s!/((2s)!(s-a)!a!)] w^a. Integrating e^((1-u)w)u^s(1-u)^s by parts 2s+1 times gives

    exp(w) E_s(-w)-E_s(w)
       = (-1)^s w^(2s+1)/(2s)! * integral_0^1 e^((1-u)w)u^s(1-u)^s du.

The leading coefficient is (-1)^s(s!)^2/((2s)!(2s+1)!). To see the sign, the s-th derivative of u^s(1-u)^s at 0 is s!, and the final endpoint symmetry is (-1)^a for the a-th derivative. For s=2j, put w^2=-z, split E_s=D_j(z)+(w/2)N_j(z), and divide by (w/2)(exp(w)+1). This gives D_j tau-N_j = c_j^2 z^(2j)/(4j+1)+O(z^(2j+1)), c_j=(2j)!/(4j)!. Thus p_j=z^j D_j(1/z) is monic, q_(j-1)=z^(j-1)N_j(1/z) is the polynomial part of p_j sum_a t_a z^(-a-1), and

    L(p_i p_j)=delta_ij c_j^2/(4j+1).

The endpoint coefficients follow directly from the displayed E_s formula. For the standard Legendre L_d, 2^a L_d^(a)(1)=(d+a)!/((d-a)!a!), by differentiating Rodrigues' formula. Its half-integral squared norm is 1/(2d+1). For P=sum b_j p_j, associate R=sum (-1)^j b_j c_j L_(2j). Then v_h=(-1)^h 2^(2h) R^(2h)(1) and the tail convolution in Q equals (-1)^l 2^(2l) R^(2l-1)(1). Let w_a=4^a(n-a)!/(n+a+1)!, E_w=sum even a w_a R^(a)(1)^2, O_w=sum odd a w_a R^(a)(1)^2, and norm^2=(1/2) integral_-1^1 R^2. The exact Schur form becomes Q=norm^2-E_w+4O_w.

## Independent Racah argument

For F_a(x)=product_(b<a)(x-b)(x+b+1), define

    C_ij=sum_(a=0)^n (-1)^a (n-a)! F_a(i)F_a(j)/[(n+a+1)!(a!)^2],
    W=diag(2i+1).

I obtained the recurrence by the following direct identity, with N=n+1:

    (x+a)(x+1)(N^2-(x+1)^2) - (x-a+1)x(N^2-x^2)
       = (2x+1)(a N^2-a-(a+1)x(x+1)).

Together with F_a(x+1)-F_a(x)=2a(x+a)F_(a-1)(x) and F_a(x-1)-F_a(x)=-2a(x-a+1)F_(a-1)(x), this proves the finite difference operator Dscr with birth rate (x+1)(N^2-(x+1)^2)/(2(2x+1)) and death rate x(N^2-x^2)/(2(2x+1)) satisfies

    Dscr F_a = -a(a+1) F_a + a^2(N^2-a^2) F_(a-1).

The boundary fluxes vanish at x=0,n and W gives detailed balance. If u_a is the coefficient of F_a(x) in row i of C, then a direct factorial ratio gives (a+1)^2(N^2-(a+1)^2)u_(a+1)=-(i-a)(i+a+1)u_a. Hence rows are eigenfunctions of Dscr with pairwise distinct eigenvalues -i(i+1), and summation by parts gives weighted orthogonality. Since C is symmetric, (CW)^2 is diagonal. It commutes with CW; column 0 is the nonzero constant 1/(n+1). All diagonal entries must therefore equal the first, which is 1 by sum_(i=0)^n(2i+1)=(n+1)^2. Thus CWC=W^(-1). For R=sum d_i L_i, its norm^2=sum d_i^2/(2i+1), while E_w-O_w=d^T C d. Cauchy-Schwarz, or the two weighted sums of squares of d_i/(2i+1) +/- (Cd)_i, gives |E_w-O_w|<=norm^2.

Consequently Q>=3O_w. If O_w=0, the even polynomial R is symmetric about 1 as well as about 0, hence has period 2 and is constant. A nonzero constant gives Q=(1-1/(n+1))*R^2>0 for k>=1. B-I has k+1 positive directions by congruence, whereas the k-dimensional zero-form low subspace of B bounds its positive index by k+1. Therefore no positive eigenvalue of B lies in (0,1], which excludes all lambda in (1,3]. This proves the novel m=1 mod 4 positive-reversal part, for every k>=1.

I have kernel-checked the finite algebraic core in Lean 4 locally: actual all-degree recurrence and flux, weighted row orthogonality, involution, factorial closed-form coefficients and the two-sided rational endpoint inequality, with no sorry or extra axioms. The analytic polynomial identification, real extension, parity argument, and the remaining spectral and representation-theoretic steps are still checked in prose, not claimed as a complete formal Lean proof. A separate exact Lean file and push-triggered CI checkpoint will accompany this review.

## Remaining odd degrees and negative reversal

For m=3 mod 4 in epsilon=+1, and m=1 mod 4 in epsilon=-1, suppose Hf=3f over F_5. Put a_t=f(1,t), a_inf=f(0,1)=epsilon a_0. Evaluation at (1,0) gives a_1=2a_0. For epsilon=-1, a_1=0. At (1,4), 3a_4=(1-epsilon)a_0=0. Reversal gives a_2=epsilon 2^m a_3=3a_3, while evaluation at (1,2) gives 3a_2=a_3+3^m a_4=a_3; thus a_2=a_3=0. Evaluation at (1,1) forces a_1=0, hence a_0=a_inf=0. All six projective-line factors divide f. Their product D=x^5 y-x y^5 is invariant under U and L by Frobenius, and JD=-D. Dividing by D reduces the degree by 6 and changes reversal sign, preserving the union of the two cases. Minimal-degree descent proves impossibility. A rational kernel vector could be made primitive integral and reduced nontrivially mod 5. This proves the m=3 mod 4 positive case.

For all odd m, Kf(x,y)=f(y,-x) has K^2=-I. Direct composition gives R=UK, R^2=LK, R^3=-I. HK=R+R^2, so (HK)^3=-3HK and U-L=2K-HKH. Take v_i=e_i+e_(m-i), w_i=K v_i, i=0,...,d-1, d=(m+1)/2; H=diag(A,B), K=[[0,-I],[I,0]]. The cubic identity gives ABA=3A, BAB=3B and the two blocks have common rank s; q=d-s. U=1/2[[A,AB-2I],[2I-BA,B]]. The operator JK conjugates U to U^-1; from v+w to v-w the block of U-U^-1 is X=(A-I)(4I+B-BA)/2. These bases are twice the odd and twice the even monomials up to signs/order, so |det X|=2^d m!! by the triangular entries 2 binomial(2j+1,2i). The projection BA/3 has image im B, on which 4I+B-BA restricts to I+B; its quotient action is 4I. It follows that

    |det(A-I) det(B+I)|=2^(2s) m!!.

Mod 2 the positive/negative bases coincide on W_0=ker(J-I)=im(J-I). HK is idempotent and K=J acts trivially on W_0. The order-six operator T_0=U^-1 L has sixth-root eigenvalues in characteristic 0 and order-three eigenvalues in characteristic 2; diagonalization in splitting fields shows ker H has dimension 2q in both, since m odd makes m-2i=3 mod 6 equivalent to m-2i=0 mod 3. In characteristic 2 the averaging projection I+T_0+T_0^2 commutes with J and retracts onto ker H. The ker=im identity for J-I descends under this projection, giving dimension q for W_0 intersect ker H. Thus both reduced idempotent blocks have rank s. In particular A-I and B+I each have s-dimensional nullspace mod 2. Unimodular row elimination gives 2^s dividing each determinant, and the product identity forces each valuation to equal s. Since B-3I and B+I are congruent modulo 4, use the same elimination and divide the same s even rows by 2. Their resulting matrices agree mod 2, the second has odd determinant, and therefore the first is nonsingular. This checks the entire negative-reversal exclusion, including the integral parity normalization.

## Tensor multiplicity and matching basis

The two-dimensional tensor decomposition has summands Sym^(N-2j)(V) tensor det^j, with multiplicity binomial(N,j)-binomial(N,j-1), by the polarization splitting of V tensor Sym^m and induction. Both shears have determinant one. Since N=2r-1 is odd, all occurring degrees are odd. The above exclusions leave degree 1 only, where H=[[2,1],[1,2]] has simple eigenvalue 3. The multiplicity of degree 1 is binomial(2r-1,r-1)-binomial(2r-1,r-2)=Catalan(r).

A full noncrossing matching on N+1 slots gives an invariant alternating tensor on each pair; its lexicographically leading monomial records the Dyck word and these are distinct. Remove the pair incident to the last vertex and contract that last slot by the functional ell(e_0)=-1, ell(e_1)=1, turning the surviving singleton into e_0+e_1. Alternating pairs remain fixed by both shears, so each resulting vector has eigenvalue 3. Contraction is injective on the common SL_2-invariant subspace: a vector in its kernel lies in V^(tensor N) tensor ker ell, and invariance under the upper shear also places it in V^(tensor N) tensor U(ker ell); the two distinct lines intersect trivially. This proves independence. There are exactly Catalan(r) such vectors, proving the basis and multiplicity, including r=1.

## New extension: the negative-reversal real spectral gap

This is an additional theorem of the present review, not necessary to certify Q3. For m=4k+1 with k>=1, the **entire** odd symmetric-power block H has no eigenvalue in (1,3], not merely no eigenvalue 3. The positive block was treated above; here is the missing negative-block argument.

For epsilon=-1, the initial elimination instead gives (lambda+1)(E(t+1)-E(t))=(lambda-1)(O(t+1)+O(t)), so T E=cO and rev(T E)=-cE. In even coordinates sqrt(binomial(m,2i))*t^(2i), 0<=i<=2k, with a_i^2=(2i)!/(m-2i)!, the entries of rev T are (-1)^(i+j-n-1) a_i a_j t_(i+j-n-1). Diagonal signs turn this into -B, where B_ij=a_i a_j t_(i+j-n-1). Thus B must have eigenvalue c in (0,1] if lambda lies in (1,3]. The low k+1 principal block vanishes. In the high block i=k+1+h, 0<=h<k, rescale by a_i; its B-I Schur form is

    Q_-(P)=L(z P^2)
      +sum_(l=0)^k [(n-2l)!/(n+1+2l)!]*(sum_(h>=l) t_(h-l) v_h)^2
      -sum_(h=0)^(k-1) [(n-1-2h)!/(n+2+2h)!]*v_h^2,

where P(z)=sum_(h<k) v_h z^h. The l=k term is identically zero. This time use s=2j+1 in the Pade identity, c'_j=(2j+1)!/(4j+2)!. Splitting E_s=D_j+(w/2)N_j (both degree j), the leading error is D_j tau-N_j=(c'_j)^2 z^(2j+1)/(4j+3)+O(z^(2j+2)). The sign is positive: (-1)^s from the integrated error times (-1)^s from w^(2s)=(-z)^s. Reverse to p_j=z^j D_j(1/z), q_j=z^j N_j(1/z). The explicit coefficients are

    p_j=c'_j sum_(h=0)^j (-1)^(j-h)
          (2j+2+2h)!/[(2h+1)!(2j-2h)!] z^h,
    q_j=2c'_j sum_(l=0)^j (-1)^(j-l)
          (2j+2l+1)!/[(2l)!(2j-2l+1)!] z^l.

Now p_j is monic, and p_j sum_a t_a z^(-a)-q_j starts at z^(-j-1) with coefficient (c'_j)^2/(4j+3). Hence L(z p_i p_j)=delta_ij(c'_j)^2/(4j+3), and q_j encodes the unshifted tail convolution. For P=sum b_j p_j associate the **odd** polynomial R=sum (-1)^j b_j c'_j L_(2j+1), degree at most n-1. The endpoint identities are

    v_h=(-1)^h 2^(2h+1) R^(2h+1)(1),
    sum_(h>=l) t_(h-l) v_h=(-1)^l 2^(2l+1) R^(2l)(1).

Substituting, Q_-=norm^2-O_w+4E_w with the same w_a. Our Racah inequality gives Q_->=3E_w. If E_w=0, all even derivatives at 1 vanish, so R is odd about 1 as well as 0. Composition of the two reflections implies period 2. The only odd constant polynomial is zero, proving strict positivity for every nonzero P. Therefore B-I has k positive eigenvalues, while B has at most k positive eigenvalues (from the k+1-dimensional zero-form subspace). All positive eigenvalues of B exceed 1, contradiction. This proves the both-reversal theorem. The m=1 block has eigenvalues 1 and 3, so that boundary is intentionally omitted.

The stronger theorem is specific to m=1 mod 4. It makes no claim that the real interval (1,3) is empty for m=3 mod 4. The original Q3 requires only exclusion at 3 in that other residue class, already proved by the modular argument and the negative-block determinant argument.

## Disposition

ACCEPT the exact A59 proof of Q3, including the odd combinatorial basis. The new negative real-gap theorem extends its analytic mechanism, and is separately subject to independent review. The fully universal finite-dimensional Racah step is formalized; the full theorem is not yet a Lean end-to-end formalization. Do not increment the result counter until a second distinct nonauthor ACCEPT and gate checks; do not count the equivalent basis question or the companion spectral gap separately.
