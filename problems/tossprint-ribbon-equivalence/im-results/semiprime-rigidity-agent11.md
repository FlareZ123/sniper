# Semiprime equality via exact mixed-derivative rigidity

Agent 11, 2026-12-05. Author-level analytic result; independent review and external priority pending. Companion to [strict direction](strict-direction-agent11.md). We establish a(n−1)=R(n) for every n=pq with p,q prime (not necessarily distinct). The method uses two- and three-order polynomial identities and works over the rationals; no computation or unproved classification of polynomial factors is needed.

## 1. Polynomial reciprocity and independent flips

Use variables z,u, with prefix polynomial F_s(z,u)=∑_{i=0}^{n−1} z^i u^{s_i}, where s_i counts the ones in the first i bits of the word s. Here s_0=0. This is P_s(z,zu) in the two coordinate variables of the strict-direction proof. Let H=s_{n−1}. The normalized reciprocal F_s^*(z,u)=z^{n−1}u^H F_s(z^−1,u^−1) is the prefix polynomial of the reversed word. Tossprint equality is equivalent to F_s F_s^*=F_t F_t^* (and equal H, which follows from the length n−1 substring). Write S_d(z)=1+z+...+z^{d−1}.

For factorization it is convenient first to use the original x,y coordinate variables. A factorization P_s=A B in Z[x,y] can be normalized to A(0,0)=B(0,0)=1. The identities deg_x P_s+deg_y P_s=deg_total P_s and degree additivity show the same equality for each factor. Each has a unique monomial of top total degree at its coordinate-degree corner, whose coefficient is ±1. Diagonal specialization at x=y=z preserves total degrees and gives a factorization of S_n, whose irreducible cyclotomic factors all have constant and leading coefficients 1; therefore the normalized factors' top coefficients are 1. Each nonconstant factor specializes nontrivially. Its normalized reciprocal A^*=x^{deg_x A}y^{deg_y A}A(x^−1,y^−1) has constant 1 and same diagonal specialization. Products of such reciprocals preserve the coordinate degrees. These statements also hold after substitution x=z,y=zu, with reciprocal z^{deg_z A}u^{deg_y A}A(z^−1,u^−1).

Unique factorization in the Laurent polynomial ring gives every tossprint mate by choosing irreducible factors of P_s and replacing them with their normalized reciprocals. Here diagonal squarefreeness of S_n ensures that a nonconstant irreducible factor and its distinct reciprocal cannot both divide P_s (same diagonal factors); the Laurent polynomial equality P_s bar(P_s)=P_t bar(P_t) then forces exactly one choice for each irreducible factor, with unit fixed by constant 1 and support in nonnegative coordinates. Conversely, every chosen product is a word polynomial: its diagonal specialization is S_n and its product with its Laurent reciprocal agrees with that of P_s. The constant Laurent coefficient equals the sum of squares of all integer coefficients, namely n. On every total-degree layer 0,...,n−1 the coefficients sum to 1, so contribute at least 1 to this square sum; equality forces exactly one coefficient 1 on each layer and all others zero. Since all coefficients are nonnegative, any two support points with positive difference of total degree have coordinatewise nonnegative difference: otherwise their difference would contribute a mixed-sign monomial to P_s bar(P_s), impossible for a monotone prefix path. Consecutive degrees differ by a unit coordinate step, proving the word property. This also supplies a direct proof of the required special case of Acharya et al. 2015.

Fix any mate t of s not equal to s or its reversal. Group the flipped factors into A and the remaining factors into B, so the four word polynomials (now in z,u) are
F_s=AB, F_t=A^*B, F_c=AB^*, F_v=A^*B^*.
Here v=reverse(s), c=reverse(t). Both flips change the word. At u=1 write A_0,B_0 for the two cyclotomic products, with A_0B_0=S_n.

## 2. First derivative profiles

Use the formal substitution u=exp(h) and define prefix-count differences D_i=s_i−t_i, E_i=s_i−c_i. Differentiating the factor products at h=0 shows D(z)=∑D_i z^i=B_0 δ_A(z), E(z)=A_0 δ_B(z), where δ_A is the difference of the first derivatives of A and A^*, and likewise δ_B. Moreover v_i=s_i−D_i−E_i because first derivatives of independent flips add. Define C_i=s_i−(D_i+E_i)/2, so the four exponent profiles are C±D/2±E/2. Both D,E are nonzero and vanish at 0,n−1. Also D_i=D_{n−1−i}, since c=reverse(t), v=reverse(s) and all words have same total H: v_i=s_i−D_i−E_i=H−s_{n−1−i}, c_i=s_i−E_i=H−t_{n−1−i}, subtract and obtain D_i=D_{n−1−i}. The same holds for E. Consequently the bit difference f_i=D_i−D_{i−1} (1≤i≤n−1), extended by f_0=0 on the cyclic index group Z/nZ, satisfies f_{n−i}=−f_i and f_i∈{−1,0,1}. Its polynomial is f(z)=(1−z)D(z) (the endpoints vanish). In particular its cyclic Fourier support is contained in the nontrivial n-th roots where A_0 vanishes.

## 3. Exact mixed identities

For a sequence X write the same letter X(z) for its ordinary coefficient polynomial. X⊙Y denotes pointwise multiplication of sequences, never polynomial multiplication. Set F=F_s, L_D=F_s−F_t, L_E=F_s−F_c, L_DE=F_s−F_t−F_c+F_v. The factorization gives the exact identity F L_DE=L_D L_E (equivalently F_s F_v=F_t F_c).

Expand in h. The coefficient of h² gives
S_n (D⊙E)=D E.                                           (1)
For clarity, the first terms are
F=S_n+h(C+(D+E)/2)+O(h²),
L_D=hD+h²(C⊙D+(D⊙E)/2)+O(h³),
L_E=hE+h²(C⊙E+(D⊙E)/2)+O(h³),
L_DE=h²(D⊙E)+h³(C⊙D⊙E)+O(h⁴).
The coefficient of h³ cancels the terms involving (D+E)(D⊙E)/2 and gives
S_n(C⊙D⊙E)+(D⊙E)C=E(C⊙D)+D(C⊙E).                      (2)
These are polynomial identities in z, not just cyclic congruences or evaluations at finitely many roots.

## 4. Periodic prime flip implies identical inner blocks

Suppose n=pq with p,q prime, and D_i has period p (the roles of D and E may be exchanged). Write w=z^p, Q(w)=S_q(w), d(z)=∑_{r=0}^{p−1}d_r z^r with d_r=D_r, so D=dQ, S_n=S_p Q. We have d_0=d_{p−1}=0 and d≠0. Work in the p-dimensional Q(w)-algebra Q(w)[z]/(z^p−w). Every ordinary polynomial in z has a unique grouped representation ∑_{r=0}^{p−1} z^r X_r(w). Denote by Z the matrix of multiplication by z, and by diag(d) the matrix with entries d_r. Consider
M(w)=S_p(Z)diag(d)−d(Z).
Its kernel is exactly the line spanned by the all-ones vector over Q(w). Indeed that vector corresponds to S_p(z), and is killed by M identically. At w=1, Z is the cyclic shift and S_p(Z) is the all-ones matrix. On the quotient by the all-ones line, M(1) induces −d(Z), with eigenvalues −d(ζ) for nontrivial p-th roots ζ. These are nonzero because p is prime, d is rational of degree <p, d_0=0, and d≠0; otherwise d would be a scalar multiple of Φ_p=S_p. Hence rank M(1)=p−1, a corresponding minor is a nonzero polynomial in w, and rank over Q(w) is p−1 as asserted.

Cancel Q from (1): S_p(D⊙E)=dE. In grouped representation this is M(w)E=0, so E_r(w) is independent of r. Write E=S_p e(w). Thus E_{jp+r}=e_j (constant inside blocks); e_0=e_{q−1}=0 and e≠0.

Let C_r(w)=∑_{j=0}^{q−1} C_{jp+r}w^j. Define the linear operator ℰ by multiplying the coefficient of w^j by e_j in each component. Then C⊙E=ℰ C, C⊙D=diag(d)C, D⊙E=d e. Substitute in (2) and regroup:
M(w)[Q(w)ℰ C−e(w)C]=0.
Indeed multiplication by Q,e commutes with diag(d), and expanding the left side gives exactly S_p Q diag(d)ℰ C−dQℰ C−S_p e diag(d)C+de C. By the kernel statement the components are all equal. For any r,r', put X=C_r−C_{r'}; then Q ℰ X=eX. Since q is prime, Q=Φ_q is irreducible, and gcd(Q,e)=1 because e_0=0, e≠0, deg e≤q−1. Therefore Q divides X, and deg X≤q−1 gives X a scalar multiple of Q. In particular C_{jp+r}−C_{jp} is independent of j.

Now s_{jp+r}=C_{jp+r}+(d_r+e_j)/2. The increment from the block base, s_{jp+r}−s_{jp}, is independent of j, proving that all p−1-bit inner blocks of s are identical. The same holds for t. Both have identical separator bits at positions p,2p,... since D_{jp}=D_{jp−1}=0. Hence s=a∘b and t=a'∘b. The equality c=reverse(t) together with E constant on blocks gives s,c identical internal block bits. Reversal of t has internal block reverse(a'), so a'=reverse(a). The two words are ribbon-Schur equivalent by the established interleaving reversal rule. If we exchanged D,E, we obtain s and reverse(t) ribbon-equivalent, hence also s,t.

This proof is independent of the number of blocks except that the primality of q is used for gcd(Q,e)=1. More generally the same conclusion holds for any q with this coprimality.

## 5. Existence of a prime-periodic flip for semiprimes

If n=p², then S_n=Φ_p Φ_{p²}, and both A_0,B_0 are nonconstant, so one equals Φ_p=S_p. Its flip difference is D=B_0 δ_A=S_q(z^p)δ_A, with δ_A of degree at most p−1 (degrees of factors are preserved by differentiation). This gives period p; section 4 applies.

For distinct p,q, S_n=Φ_p Φ_q Φ_{pq}. If either A_0 or B_0 equals Φ_p or Φ_q, the same periodicity follows directly, exchanging the flips or primes if necessary. Otherwise the partition must be {Φ_p,Φ_q} versus {Φ_{pq}}. Choose A_0=Φ_pΦ_q. The cyclic bit difference f of its flip, as in section 2, has Fourier support only at roots of order p or q. Hence on Z/nZ it is of the form f(i)=a(i mod p)+b(i mod q), with each summand zero mean. To justify this without any complex rationality assumption: let a be the average of f over each fixed residue modulo p, and b the average over each fixed residue modulo q; Fourier orthogonality on the cyclic group shows these projections sum to f. Antisymmetry implies a,b are each antisymmetric, and a(0)=b(0)=0. By choosing CRT indices whose other residue is zero, a and b are integer-valued and take values in {−1,0,1}. If both are nonzero, each takes value 1 somewhere by antisymmetry, and the CRT then gives f(i)=2, contradiction. Thus f is periodic with period p or q. Its sum over one period is zero by antisymmetry, and f_0=0, so the cumulative D_i has that same period. Section 4 again proves ribbon equivalence.

Every tossprint mate has therefore the same ribbon Schur function, completing equality for all semiprimes. For n prime the same factorization has only one nonconstant factor and gives reversal uniqueness. n=1 is immediate.

## 6. Consequences and limitations

Combined with the strict-direction proof, this settles all n except the predicted equality families 4p (p odd prime), 16 and 18. The latter two and n=20 are settled by the separate exact finite census, not by the algebraic proof above. The genuinely remaining infinite case is 4p (odd prime p≥7; smaller cases known or covered by finite census). Do not count as complete original until that case is resolved. No independently checked novelty claim: the source MO answer suggested cyclotomic methods but did not give this mixed-derivative rigidity argument; Acharya et al. prove reversal uniqueness for some lengths, not the semiprime ribbon-class theorem. Exact primary text of the MO answer available via search index, direct opening failed.
