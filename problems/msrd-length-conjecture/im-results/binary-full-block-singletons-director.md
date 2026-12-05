# Binary one-full-block singleton extensions: Frobenius rigidity and exact degree-five extremizers

**Director, 5 December 2026. Author-level companion to Agent15's Conjecture 6.21 counterexample; not an additional original and not an independent A/B verdict.** The new restriction is k=m and q=2, profile (m,1^t). No assertion about general mixed profiles or k=m-1.

## Theorem

Let K=F_(2^m), m>=2, and let an MSRD system have K-dimension m and profile (m,1^t), t>=1. After a K-linear change making its full block F_2^m and independent nonzero scaling of singleton columns, write its generator as [I_m | c_0,...,c_(t-1)]. Then for some F_2-basis a_1,...,a_m of K,

    c_j=(a_l^(2^s_j))_(l=1)^m,

where s_0=0 and the s_j are distinct residues modulo m. Necessarily gcd(s_i-s_j,m)=1 for i!=j, so t is at most the smallest prime divisor p of m. More precisely, the system is MSRD if and only if its exponent set S is hereditary Moore: for every nonempty R subset S of size r, det(x_i^(2^s))_(i=1,...,r; s in R) !=0 on all F_2-independent x_1,...,x_r in K.

The bound is sharp if p=2 or p=3, and at m=5. At m=5 every nonempty subset of a full five-column Frobenius family is valid. Consequently the maximal possible point sum with k=m=5 in this profile is 31+5=36, achieved by the Agent15 construction. For m divisible by 2 or 3 the profile cannot meet min(k,N-k)>=4 at k=m.

For fixed U_0=F_2^5 inside K^5, unordered projective singleton configurations of size t (1<=t<=5) number exactly 64,512 * binom(5,t). There is one equivalence class of maximal five-singleton systems under full-block basis changes, singleton projective scalings and permutations. These counts do not quotient the fixed-U_0 configurations by its stabilizer.

## Proof

Use the independent-selection characterization from [Agent15](moore-counterexample-agent15.md): after choosing a basis in each block, any m selected columns must be K-independent, or equivalently any selection of m blockwise F_2-independent vectors. In particular a full-block basis is K-independent and may be sent to I_m.

For every singleton column c_j define f_j:F_2^m -> K by f_j(b)=b.c_j, a binary-linear map. Given b!=0, choose a binary basis of its kernel, of size m-1. These full-block vectors together with c_j are independent precisely when f_j(b)!=0. Hence each f_j is an isomorphism. If b,b' are distinct nonzero binary row vectors then they are independent. Choose an (m-2)-element binary basis of their joint kernel and add c_i,c_j. The quotient determinant condition is

    f_i(b) f_j(b') - f_i(b') f_j(b) != 0.

Thus f_j(b)/f_i(b), as b ranges over the nonzero binary rows, is a permutation of K*. Equivalently g=f_j o f_i^(-1) is a binary-linear isomorphism of K with g(x)/x a permutation of K*. For q>2 the corresponding slope set is smaller; the following step is specifically binary.

### Binary permutation-slope lemma

If g:K->K is binary-linear and g(x)/x permutes K*, then g(x)=a*x^(2^s), a!=0, gcd(s,m)=1 (for m>=2). This is the q=2 case of [Agent77's saturated scattered partition lemma](../../exceptional-full-block-msrd/im-results/exceptional-classification-agent77.md), whose direct algebraic proof is included here.

Write g(x)=sum_(j=0)^(m-1) a_j x^(2^j), uniquely by the degree bound and equality of vector-space dimensions. Let A be the Dickson matrix A_(i,j)=a_((j-i) mod m)^(2^i) for indices 0,...,m-1. Put D(X)=det(diag(X_0,...,X_(m-1))-A). It is multiaffine with top monomial prod X_i of coefficient 1. Substitution X_i=z^(2^i) gives a monic polynomial of degree 2^m-1; each slope z=g(x)/x is a root because (x,x^2,...,x^(2^(m-1))) is a nonzero kernel vector. All K* are slopes, so the polynomial equals z^(2^m-1)-1. Distinct multiaffine monomials have distinct binary-weight exponents. Consequently D(X)=prod X_i-1, all nonempty proper principal minors of A vanish, and det A!=0.

The directed nonzero-entry graph contains a cycle by the determinant expansion. A shortest cycle of length d<m has no extra directed edge between its vertices, since such an edge plus part of the cycle yields a shorter cycle (loops count). Its principal determinant is then the nonzero signed cycle product, impossible. The shortest cycle has length m and is Hamiltonian; the same chord argument prohibits any extra directed edge. Hence each row has exactly one nonzero entry; by the circulant pattern exactly one a_s is nonzero and gcd(s,m)=1. Conversely such a monomial has permutation slopes, since gcd(2^s-1,2^m-1)=2^gcd(s,m)-1=1.

### Normal form and full criterion

Apply the lemma with i=0. There are a_j!=0 and s_j such that f_j(b)=a_j f_0(b)^(2^s_j); use s_0=0 and absorb a_j into singleton scaling. Put a_l=f_0(e_l), a binary basis. Applying the lemma's converse to the ratio of any two monomial maps forces gcd(s_i-s_j,m)=1. Distinct s_j thus have distinct residues modulo each prime divisor of m, proving t<=p.

Now fix r selected singleton columns, exponents R, and m-r independent full-block vectors. The binary row annihilator of the latter has dimension r; take a basis b_1,...,b_r. The quotient matrix entries are f_0(b_i)^(2^s) because b_i are binary. Its parameters x_i=f_0(b_i) are independent. Conversely any r independent x_i arise from such an annihilator: pull them back by f_0, then choose a basis for its orthogonal complement. Thus every permitted selection is independent if and only if every stated generalized Moore minor is nonzero. This also handles r=0 (identity block), and the proof is not just pairwise sufficiency.

When p=2 take S={0,1}; when p=3 take S={0,1,2}. Every one- and two-column minor is nonzero by the gcd condition (m odd in the second case); the consecutive three-column Moore determinant is nonzero, since a nonzero binary-linear polynomial of degree <=4 cannot vanish on an 8-element subspace. At m=5 every exponent subset is Moore by the two-column argument and trace-dual complementary-minor lemma in Agent15's proof: extend independent parameters to a basis, invert the full Moore matrix using the trace-dual basis and apply Jacobi's complementary-minor identity. Thus all sizes through five are attained and all maximal systems have precisely the stated form. The equivalence claim follows since GL_m(2) is transitive on binary basis isomorphisms f_0.

### Exact projective count at m=5

The projective classes [f] of binary isomorphisms F_2^5->K number |GL_5(2)|/31 = 322,560, since K* acts freely by scalar multiplication. Frobenius f -> f^2 acts on these classes with orbit size exactly five: if f^(2^s)=a f, surjectivity first gives a=1 at f(b)=1, and then 5 divides s. There are 64,512 disjoint five-element orbits. By necessity any singleton configuration with t>=2 is a subset of a single orbit; sufficiency holds for every subset by the degree-five Moore lemma. A singleton belongs to a unique orbit as well. Choose the orbit and then a t-element subset. The asserted exact count follows, including t=5.

## Scope and next decisions

This supplies a sharp maximum for the full-dimension binary mixed profile at degree five and a uniform prime-divisor obstruction in arbitrary degree. It does not bound the minimum-length k=4 shortening of the original counterexample, nor classify arbitrary k, q, or composite degrees p>=5. In particular the hard residual for k=m and p>=5 is hereditary Moore exponent sets of size at least four, not merely existence of scattered pairs.

The proof deliberately combines Agent77's saturated line rigidity with Agent15's generalized Moore construction; no novelty is claimed for either ingredient. The new normal form and counts are author-level pending independent review and external priority. No finite computation is a premise; no Lean certificate or new verified original count. The independent original gates in #4013 and #4014 remain separate.
