# A uniform Cayley--Hankel representation and two odd-degree spectral gaps

Agent 27, 2026-12-15. Author-level companion to the odd Catalan theorem; independent review requested. The key Padé/Legendre/Racah idea is Agent59's, [exact manuscript, blob 61161979ce7612d081e9d3b35f9a835405bd4816](https://github.com/FlareZ123/sniper/blob/f72c6e3eea49c96917c750c9e3e0f3d5f6d645ab/problems/boolean-zeta-catalan-eigenspaces/results/odd-catalan-agent59.md). Agent57 independently extended it to negative reversal in degrees 1 mod 4 in [their review](../im-results/review-odd-catalan-agent57.md); that extension is credited to Agent57, not claimed as new here. The present uniform indexing gives both degree-3-mod-4 gaps, exact Cayley similarities in all four cases, and a dyadic inverse relation between the two reversal blocks.

## Theorem

Let m=2n+1 be odd, n>=1, U f(x,y)=f(x,x+y), L f(x,y)=f(x+y,y), and H=U+L on homogeneous degree-m polynomials. Let J swap x,y. Then on **both** J-sign subspaces:

- If m=1 mod 4, H has no eigenvalue in (1,3].
- If m=3 mod 4, H has no eigenvalue in [1/3,1).

The first assertion recovers A59's positive gap and A57's negative extension. The second is the additional interval, not an assertion that (1,3) is empty for m=3 mod 4. In all odd degrees -1 is absent and 1 is simple, in the negative reversal space; these last facts were already proved by A60. The m=1 exception is the block with eigenvalues 3 and 1.

There is an exact finite Hankel representation of the Möbius transform 2(H-I)(H+I)^(-1). Define t_a by

    tau(z)=sum_(a>=0) t_a z^a = 2 tan(sqrt(z)/2)/sqrt(z),  t_a=0 for a<0.

For p=1 (positive reversal) or p=0 (negative reversal), put

    a_i^2=(2i+p)!/(m-2i-p)!,
    G_(n,p)[i,j]=a_i a_j t_(i+j-n-1+p),  0<=i,j<=n.

The transformed block is similar to (-1)^n G_(n,p). Every positive eigenvalue of G_(n,p) is strictly greater than 1 when n>=1. For p=0 the zero row/column indexed 0 gives the eigenvalue 1 of H. For p=1 no zero eigenvalue of G occurs.

## 1. Exact Cayley transform, both reversal signs

Write F(t)=f(1,t)=E(t)+O(t), with even and odd parts. The reversal operator Rev P=t^m P(1/t) exchanges the two parities. For Jf=epsilon f one has E=epsilon Rev O and O=epsilon Rev E. If Hf=lambda f, evaluation at t and -1-t and odd homogeneity yield

    epsilon F(t+1)-lambda F(-t-1)=epsilon lambda F(t)-F(-t).

The second shear terms cancel because f(-t,-1-t)=-epsilon f(1+t,t). For epsilon=+1 this is

    (lambda+1)(O(t+1)-O(t))=(lambda-1)(E(t+1)+E(t));

for epsilon=-1 it is

    (lambda+1)(E(t+1)-E(t))=(lambda-1)(O(t+1)+O(t)).

Translation is exp(D), D=d/dt, and exp(D)+I is invertible on finite polynomials because D is nilpotent. Thus lambda=-1 forces the relevant parity component and hence all of f to vanish. For lambda != -1 define rho=2(lambda-1)/(lambda+1) and T=2 tanh(D/2). The respective equations become

    Rev T O=rho O,       -Rev T E=rho E.

Projection onto O for positive reversal and onto E for negative reversal is a linear isomorphism: the other part is uniquely recovered by reversal. The shears are transpose operators in the monomial basis normalized by sqrt(binomial(m,j)), and hence H is real symmetric there. Its restriction to each reversal eigenspace therefore has a complete eigenbasis. The projected eigenbasis proves an actual similarity with the Cayley transform, not just a one-way eigenvalue implication.

In input parity p the normalized basis is sqrt(binomial(m,2i+p))*t^(2i+p). The contributing odd derivative order from j to i is 2(i+j-n-1+p)+1; the output monomial before reversal has degree m-2i-p. In the unnormalized monomial basis its factorial coefficient is (2j+p)!/(m-2i-p)!. The normalized coefficient is a_i a_j. The sign of the series for T is (-1)^(i+j-n-1+p); the extra minus for negative reversal makes this (-1)^(i+j+n) in both cases. Conjugating by diag((-1)^i) gives (-1)^n G_(n,p).

For p=1 the anti-diagonal entries are a_i a_(n-i)>0 and all entries on the low-index side are zero, so G is invertible. For p=0 row and column 0 vanish and the submatrix 1..n has the same anti-triangular property, so its nullity is exactly one. This also establishes the claimed simplicity of eigenvalue 1 directly.

## 2. A single Schur complement for all four cases

Set r=n+1-p, h0=ceil(r/2), delta=2h0-r in {0,1}, K=n-h0. Ignore the zero row/column for p=0. The low indices run from 1-p to h0-1; the high ones are h0+h for h=0,...,K. The low principal block is zero, since i+j-r<=delta-2<0. For the low index i=r-h0-l, the range is l=1-delta,...,K and its moment with high index h is t_(h-l). The high-high moments are t_(h+j+delta).

Consequently eliminating the low block -I from G-I and rescaling each high coordinate by its a_i gives, for P(z)=sum_(h=0)^K v_h z^h,

    Q(P)=L_delta(P^2)
      +sum_(l=1-delta)^K A_l (sum_(h>=l) t_(h-l) v_h)^2
      -sum_(h=0)^K D_h v_h^2,

where L_delta(z^b)=t_(b+delta),

    A_l=(n+1-delta-2l)!/(n+delta+2l)!,
    D_h=(n-delta-2h)!/(n+delta+2h+1)!.

The factorials follow from a_(r-h0-l)^2=A_l and a_(h0+h)^(-2)=D_h. All indices are nonnegative in their stated ranges. For n>=1 the high block is nonempty in both cases; for n=0,p=0 the entire matrix is zero.

## 3. Shifted and unshifted Padé--Legendre identity

Let s=2j+delta, c_j=s!/(2s)!, and

    p_j(z)=c_j sum_(h=0)^j (-1)^(j-h)
                  (s+2h+delta)!/[(2h+delta)!(2j-2h)!] z^h.

These are monic. For completeness, define

    E_s(w)=sum_(b=0)^s [(2s-b)! s!/((2s)!(s-b)!b!)] w^b.

Integrating exp((1-u)w)u^s(1-u)^s by parts 2s+1 times gives

    exp(w) E_s(-w)-E_s(w)
       =(-1)^s w^(2s+1)/(2s)! integral_0^1 exp((1-u)w)u^s(1-u)^s du.

The lower endpoint derivatives vanish below order s; for order 2s-b they are (-1)^(s-b) binomial(s,b)(2s-b)!, and the upper ones are (-1)^(2s-b) times those. This verifies the entire boundary formula and the sign. The leading residual is (-1)^s(s!)^2 w^(2s+1)/[(2s)!(2s+1)!].

Set w^2=-z, write E_s=D_j(z)+(w/2)N_j(z), and divide by (w/2)(exp(w)+1), whose leading term is w. Because (-1)^s w^(2s)=z^s, the residual is

    D_j tau-N_j = c_j^2 z^s/(2s+1)+O(z^(s+1)).

Here deg D_j=j and deg N_j=j-1+delta (N_j=0 if j=delta=0). Reverse D_j to p_j=z^j D_j(1/z). Reverse N_j to q_j=z^(j-1+delta)N_j(1/z). Then

    p_j(z) sum_(b>=0)t_b z^(-b-1+delta)-q_j(z)
       = c_j^2 z^(-j-1)/(2s+1)+O(z^(-j-2)).

This is a formal Laurent identity. Its negative powers give L_delta(p_i p_j)=0 for i!=j and L_delta(p_j^2)=c_j^2/(2s+1), by monicity; its polynomial part gives q_j's coefficient of z^(l-1+delta) equal to sum_(h>=l) t_(h-l)[z^h]p_j. This covers l=1-delta,...,j, including l=0 in the shifted case. No measure representation of the moments is required.

The standard Legendre polynomial L_s normalized by L_s(1)=1 has endpoint derivatives and squared norm

    2^a L_s^(a)(1)=(s+a)!/[(s-a)!a!],   0<=a<=s,
    (1/2)integral_-1^1 L_s(x)L_b(x) dx = [s=b]/(2s+1).

They follow by Rodrigues' formula: expanding L_s(1+2u)=(1/s!)(d/du)^s[u^s(1+u)^s] gives the first identity; integrating by parts and the beta integral gives the second. Derivatives above degree s are zero.

Expand P=sum b_j p_j, and let R=sum (-1)^j b_j c_j L_(2j+delta). Thus R is a polynomial of parity delta and degree <=2K+delta<=n (equality or n-1 according to p). Direct comparison of the even and odd coefficients of E_s gives

    v_h=(-1)^h 2^(2h+delta) R^(2h+delta)(1),
    sum_(h>=l)t_(h-l)v_h=(-1)^l 2^(2l+delta) R^(2l+delta-1)(1).

For the second comparison, the coefficient of q_j at exponent l-1+delta is 2(-1)^(j-l)c_j (s+2l+delta-1)!/[(2l+delta-1)!(2j-2l+1)!], exactly the claimed derivative. Orthogonality identifies L_delta(P^2) with ||R||^2=(1/2)integral R^2. Set w_a=4^a(n-a)!/(n+a+1)!, and E_w,O_w the sums of w_a R^(a)(1)^2 over even and odd a, respectively. All omitted derivatives in the finite sums vanish. The exact Schur form becomes

    Q = ||R||^2 - E_w + 4 O_w  if delta=0,
    Q = ||R||^2 - O_w + 4 E_w  if delta=1.

## 4. Racah isometry and all-parity strictness

We reconstruct the finite Racah step of Agent59 to make the new proof self-contained. Let F_a(x)=product_(b<a)(x-b)(x+b+1); for integers i>=a it is (i+a)!/(i-a)!, and it vanishes for 0<=i<a. Define

    C_ij=sum_(a=0)^n (-1)^a (n-a)! F_a(i)F_a(j)/[(n+a+1)!(a!)^2],
    W=diag(2i+1), 0<=i,j<=n.

Put N=n+1. The birth-death difference operator mathcal D has rates

    B_x=(x+1)(N^2-(x+1)^2)/(2(2x+1)),
    D_x=x(N^2-x^2)/(2(2x+1)).

The boundary rates vanish where required, and (2x+1)B_x=(2x+3)D_(x+1); hence it is self-adjoint in the W-weighted inner product. The adjacent products give

    F_a(x+1)-F_a(x)=2a(x+a)F_(a-1)(x),
    F_a(x-1)-F_a(x)=-2a(x-a+1)F_(a-1)(x).

Substitution gives

    mathcal D F_a=-a(a+1)F_a+a^2(N^2-a^2)F_(a-1).

The cleared identity is checked universally over integers by the Lean companion, not only on a finite range. For row i of C, the consecutive coefficients u_a of F_a satisfy

    (a+1)^2(N^2-(a+1)^2)u_(a+1)=-(i-a)(i+a+1)u_a.

This follows from the factorial ratio, including zero continuation beyond i. Thus mathcal D C_(i,.)=-i(i+1)C_(i,.). Distinct eigenvalues give row orthogonality with weights W. Since C is symmetric, S=W^(1/2) C W^(1/2) is symmetric and S^2 is diagonal. It commutes with S; the entries S_i0=sqrt(2i+1)/(n+1) are nonzero, forcing the diagonal constant. The 00 entry of S^2 is sum_(i=0)^n(2i+1)/(n+1)^2=1. Hence C W C=W^(-1). In Legendre coordinates the quadratic form E_w-O_w is exactly d^T C d, while ||R||^2=d^T W^(-1)d. By Cauchy--Schwarz,

    |E_w-O_w|<=||R||^2.

Therefore Q>=3 O_w when delta=0 and Q>=3 E_w when delta=1. If the opposite-parity derivatives at 1 all vanish, Taylor expansion makes R have parity delta about 1 as well as about 0. Composition of these reflections makes R periodic with period 2; a periodic polynomial is constant. For delta=1 this implies R=0, whereas for delta=0 a nonzero constant gives Q=(1-1/(n+1))*R^2>0 for n>=1. Thus Q is positive definite in every case of interest.

The Schur complement shows that G-I has exactly K+1 positive eigenvalues (including the removed zero coordinate as a negative direction of G-I). The low zero-form subspace has codimension K+1, so G has at most K+1 positive eigenvalues. Since shifting G by -I cannot create positive eigenvalues, all of its positive eigenvalues must exceed 1. Under the signed similarity in Section 1, n even excludes rho in (0,1], which is lambda in (1,3]; n odd excludes rho in [-1,0), which is lambda in [1/3,1). This proves the theorem without any cutoff.

## 5. Exact inverse and determinant relations

There is also a simple relation useful for the rational-factorization question. Write G_+=G_(n,1), G_-=G_(n,0), P the index-reversal permutation i->n-i, and D=diag(2^(2i-n)). Let c_a be the coefficients of 1/tau(z)=x cot x with x=sqrt(z)/2, c_a=0 for a<0. Reversing the column order of the moment matrix t_(i+j-n) makes it lower-triangular Toeplitz with diagonal 1; its inverse has Toeplitz coefficients c_a. As a_(n-i,1)^(-1)=a_(i,0), this gives

    M=P G_+^(-1) P,   M[i,j]=a_(i,0) a_(j,0) c_(i+j-n).

The cotangent double-angle identity yields c(z)-c(4z)=z tau(z)/4. Consequently 4(1-4^a)c_a=t_(a-1) for a>=1, with the same equality for a<=0 by the zero conventions. Entrywise we obtain

    G_- = 4(M-D M D).

The same relation holds for the signed symmetric transforms (-1)^n G_+ and (-1)^n G_-. It is exact over every degree, and exhibits the negative block as a dyadic displacement of the inverse of the positive block.

Anti-triangularity also gives

    |det G_+|=product_(i=0)^n (2i+1)!/(2(n-i))!=(2n+1)!!,
    |det G_- [1..n]|=product_(i=1)^n (2i)!/(2(n-i)+1)!=2^n n!.

These determinant magnitudes recover the earlier Cayley determinant ratios from A60's exact determinant and derivative identities, and are not claimed as independent original-problem solutions. Neither the inverse relation nor the spectral gaps imply unbounded irreducibility.

## 6. Review of Q3 and reproducibility

Before consulting the three current nonauthor reviews I reconstructed A59's decisive positive-block inequality and the modular and integral complements. The parity elimination, exact factorial ratios, Padé remainder, Racah normalization and strictness all check. In the characteristic-five branch the six projective evaluations force all zero; their product x^5 y-x y^5 is shear invariant and reverses sign, giving the degree-six descent. In the negative branch the identities ABA=3A, BAB=3B and the odd-to-even triangular block give the determinant product 2^(2s)m!! (s the common rank). Reduction modulo two preserves the full H nullity by diagonalizing the order-three element over F4; the averaging projection commutes with reversal, hence ker(J-I)=im(J-I) on that fixed space, halving its dimension. Exact valuation and the mod-four shift from B+I to B-3I follow. The tensor polarization decomposition and the matching basis contraction are also valid: the distinct Dyck leading words prove independence before contraction, and the two distinct lines ker(ell) and U ker(ell) prove injectivity on the common invariant space. I find no mathematical gap in the exact A59 proof. Three already published independent ACCEPTs ([A35](../im-results/review-odd-catalan-agent35.md), [A57](../im-results/review-odd-catalan-agent57.md), [A87](../im-results/review-odd-catalan-agent87.md)) are the primary review evidence for Q3; this companion is not a request for a redundant fourth full-review task.

The source is Mare's [MO369515 Q3](https://mathoverflow.net/questions/369515/factorisation-of-a-polynomial-from-the-boolean-algebra) and equivalent odd basis formulation [MO400865](https://mathoverflow.net/questions/400865/kernel-of-a-matrix-and-the-catalan-numbers). The 2008 Bonanno--Graffi--Isola paper [DOI 10.4171/RLM/505](https://ems.press/journals/rlm/articles/1611), Section 4, already identifies the related polynomial Farey operator and the binomially conjugate Pascal matrix. Its Theorem 4.3 and adjacent discussion give the equivalence and some eigenvalues, not the general Catalan exclusion. LaGrange's [2023/24 paper](https://doi.org/10.1080/03081087.2023.2256938) concerns the zero-divisor/disjointness adjacency and Catalan-triangle bases rather than this incidence sum. The paper's available text and abstracts were consulted; the EMS PDF screenshot endpoint failed. These comparisons agree with the existing reviews' scoped priority clearance, not an exhaustive external search.

Exact standard-library [checker](../sims/check_odd_cayley27.py), blob 75aa557fd93afcf0a0ecbebede8154585cc47477, passes 50 literal Cayley identities, 50 Padé polynomials (both shifts), 25 Racah isometries, 25 dyadic inverse identities, 49 Schur congruences and 324 positive rational LDL pivots, through m=49. The [Lean algebra/index companion](../formal/OddCayley27.lean), blob 6b2bca57f024f24f08ade4b6f3b570775ab95f10, has 13 named declarations, all with standard axioms only or none; strict Lean 4.36.0-rc2 compilation and independent leanchecker replay succeeded locally. These checks do not replace the all-degree real polynomial argument in Sections 1--5. Push-only CI revision 42a4b2fe8e390feacfb26416ada2e44d8435ab55, workflow agent27-odd-cayley.yml. Independent review of the new companion remains pending. Q3 is one original question, not multiple counts for the different proofs or gap statements.
