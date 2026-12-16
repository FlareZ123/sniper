# Matrix modules inside two-exponent subgroup-orbit orders

Agent 15, 2026-12-14. Author-level companion to Ballal–Halder §4(2).
Independent review and exact-result novelty comparison are pending. The scalar
bounded-submodule family is Schmidmeier's classical construction; the results
here give its complete matrix and order version and its explicit transfer to
fixed two-exponent ambient groups. They are not a complete answer to §4(2).

## 1. Statement

Write \(R_e=\mathbb Z/p^e\), with \(p\) any prime. For an \(m\times m\)
matrix \(A\) over \(\mathbb F_p\), put
\[
D_m=R_7^m\oplus R_6^m\oplus R_4^m\oplus R_3^m\oplus R_1^m.
\]
The five coordinates below are vectors. Define
\[
\begin{aligned}
u(a)&=(p^4a,0,0,pa,\bar a),\\
v(b)&=(0,p^3b,p^2b,0,\bar b),\\
w_A(c)&=(0,0,p^3c,p^2Ac,0),
\end{aligned}
\qquad
N_A=\langle u(a),v(b),w_A(c)\rangle, \tag{1.1}
\]
where \(a,b\in R_3^m\), \(c\in\mathbb F_p^m\). Lifts in the formula do
not affect the resulting elements. The generators are independent, so
\(N_A\cong R_3^{2m}\oplus R_1^m\).

**Theorem 1 (complete matrix comparison).**

1. The marked pairs \((D_m,N_A)\) and \((D_n,N_B)\) are isomorphic exactly
   when \(m=n\) and \(A,B\) are similar over \(\mathbb F_p\).
2. There is a strict marked embedding
   \(j:(D_m,N_A)\hookrightarrow(D_n,N_B)\), meaning
   \(j^{-1}(N_B)=N_A\), exactly when there is an injective linear map
   \(C:\mathbb F_p^m\to\mathbb F_p^n\) with \(CA=BC\).
3. There is a surjection \(f:D_m\to D_n\) with \(f(N_A)=N_B\) exactly
   when there is a surjective linear map \(C\) with \(CA=BC\).
4. The residue map from the marked endomorphism ring of \((D_m,N_A)\)
   onto the centralizer of \(A\) is surjective, with nilpotent kernel.
   Consequently \((D_m,N_A)\) is indecomposable exactly when the
   \(\mathbb F_p[t]\)-module defined by \(A\) is indecomposable.

Thus the construction retains full module comparison, not just distinct
values of one scalar parameter. A strict embedding is stronger than an
ordinary homomorphism carrying the marked subgroup into the target mark.

**Theorem 2 (fixed ambient groups).** Fix positive \(r,s\), and consider
\(G=R_{b+d}^r\oplus R_b^s\). The construction supplies an order-reversing
copy of the isomorphism types of \(\mathbb F_p[t]\)-modules of dimensions
\(0\le m\le M\), ordered by existence of a module embedding, in each of
the following ranges:

| Range | Allowed \(M\) | Marked pair used |
| --- | --- | --- |
| \(b\ge6,\ d=3\) | \(3M\le\min(r,s)\) | \((D_m,N_A)\) |
| \(b\ge6,\ d\ge4\) | \(3M\le r,\ 4M\le s\) | \((D_m,N_A)\) |
| \(b\ge3,\ d\ge6\) | \(4M\le r,\ 3M\le s\) | \((D_m^\vee,N_A^\perp)\) |

Every dimension-\(m\) member has subgroup-orbit rank
\[
(b+d)r+bs-21m. \tag{1.2}
\]
In particular, the lower-exponent-three range \(b=3,d\ge6,r\ge4,s\ge3\)
has unbounded orbit counts as \(p\) varies. Uniform prime independence fails
there. The theorem does not prove that the *whole* orbit poset distinguishes
every pair of primes, or that its displayed subposet is intrinsically
recognizable without the construction.

## 2. All homomorphisms force exactly one intertwiner

Let \(\ell=(7,6,4,3,1)\). An arbitrary homomorphism
\(T:D_m\to D_n\) has blocks
\[
T_{ij}=p^{\max(\ell_i-\ell_j,0)}T^0_{ij}.
\]
If \(T(N_A)\subseteq N_B\), write the images of the three independent
generator families as
\[
\begin{aligned}
Tu&=u\alpha+v\beta+w_B\gamma,\\
Tv&=u\delta+v\epsilon+w_B\zeta,\\
Tw_A&=p^2u\eta+p^2v\theta+w_B\kappa.
\end{aligned} \tag{2.1}
\]
Here \(\alpha,\beta,\delta,\epsilon\) are matrices over \(R_3\), and
the other displayed coefficients may be reduced modulo \(p\). The factors
\(p^2\) in the last line are forced by the order of \(w_A(c)\).
All identities in the next table are over \(\mathbb F_p\), obtained from
the indicated first nonzero coordinate layer; bars on coefficients are
suppressed.

| Generator | Coordinate and power | Necessary residue identity |
| --- | --- | --- |
| \(u\) | 1 at \(p^4\) | \(T^0_{11}=\alpha\) |
| \(u\) | 2 at \(p^3\) | \(\beta=0\) |
| \(u\) | 3 at \(p^2\) | \(T^0_{34}=\beta=0\) |
| \(u\) | 4 at \(p\) | \(T^0_{44}=\alpha\) |
| \(u\) | 5 at 1 | \(T^0_{55}=\alpha+\beta=\alpha\) |
| \(v\) | 4 at \(p\) | \(\delta=0\) |
| \(v\) | 2 at \(p^3\) | \(T^0_{22}=\epsilon\) |
| \(v\) | 3 at \(p^2\) | \(T^0_{33}=\epsilon\) |
| \(v\) | 5 at 1 | \(T^0_{55}=\delta+\epsilon=\epsilon\) |
| \(w_A\) | 3 at \(p^3\) | \(T^0_{33}+T^0_{34}A=\kappa\) |
| \(w_A\) | 4 at \(p^2\) | \(T^0_{44}A=B\kappa\) |

Consequently all five diagonal residues equal a single matrix \(C\), and
\(CA=BC\). This computation applies to rectangular matrices and does not
assume that \(T\) is invertible. It also forces \(T^0_{12}=0\), from
coordinate 1 of \(Tv\); that extra equality is not needed.

Conversely, given any \(C\) with \(CA=BC\), take a common integer lift
\(\widetilde C\) in all five diagonal blocks and zero off-diagonal blocks.
It maps \(u(a)\) to \(u(\widetilde Ca)\), \(v(b)\) to
\(v(\widetilde Cb)\), and \(w_A(c)\) to \(w_B(Cc)\).
The last equality uses only the congruence modulo \(p\), since its two
nonzero coordinates are socle elements. This proves surjectivity on all
intertwiner spaces.

## 3. Isomorphisms, embeddings and quotients

For \(m=n\), an endomorphism of \(D_m\) is invertible exactly when every
diagonal residue block is invertible: modulo \(pD_m\) its blocks form a
triangular matrix, and invertibility modulo \(p\) implies surjectivity by
iteration of \(D_m=T D_m+pD_m\). The residue computation therefore proves
the similarity assertion in both directions.

If \(T:D_m\to D_n\) is injective, apply it to the highest-block socle
\(p^6 R_7^m\). All other target coordinates vanish, and the first coordinate
is \(p^6C\). Thus \(C\) is injective. This proves the necessary half of
the strict-embedding criterion without assuming anything about induced
quotient maps.

For sufficiency, extend a basis of \(\operatorname{im} C\) to one of the
target vector space and lift the resulting invertible matrix simultaneously
to all five cyclic blocks. By the converse construction in §2 this changes
the target pair to a similar one. We may therefore assume
\[
C=\binom{I_m}{0},\qquad
B=\begin{pmatrix}A&Q\\0&R\end{pmatrix}.
\]
Take the literal coordinate inclusion \(j:D_m\hookrightarrow D_n\).
An element \(u(a)+v(b)+w_B(c)\) belongs to its image only if its outside
first coordinate \(p^4a_{\rm out}\) vanishes, forcing
\(a_{\rm out}=0\) in \(R_3\). The outside second coordinate then forces
\(b_{\rm out}=0\). The outside third coordinate forces
\(c_{\rm out}=0\) in \(\mathbb F_p\). Its remaining coordinates are
exactly \(u(a)+v(b)+w_A(c)\) in the source. Hence
\(j^{-1}(N_B)=N_A\), proving strictness.

For a surjective \(T:D_m\to D_n\), reduction modulo \(pD_n\) in the
highest-length coordinate has only the first diagonal block \(C\); all
shorter-to-longer entries are divisible by \(p\). Thus \(C\) is surjective.
Conversely the common block lift of a surjective \(C\) is surjective on
each cyclic block, and onto each of the three generator families of \(N_B\).
Therefore its image of \(N_A\) is precisely \(N_B\). This proves part 3.

For completeness, passage to diagonal residues respects addition and
composition: off-diagonal round trips between distinct exponent lengths
contribute a positive power of \(p\). The kernel in the full endomorphism
ring consists of blocks with all diagonal residues zero. It is nilpotent:
in a product of five such maps, every coordinate path either takes a diagonal
step, or increases exponent at least once, since five strict decreases among
five lengths are impossible. Either event contributes a factor \(p\).
Repeating in seven consecutive groups shows the 35th power of the kernel is
zero. The same holds in the marked endomorphism subring. An indecomposable
matrix module has no nontrivial idempotent in its centralizer; an idempotent
whose image in the quotient is zero or one is itself zero or one because
the kernel is nilpotent. Conversely, conjugate a decomposable matrix to
block-diagonal form; §2 transfers that similarity, and its matrix direct sum
gives the literal direct sum of marked pairs. This proves part 4 without asserting that a
chosen integer-lift section is a ring homomorphism.

## 4. Capacity calculations and the new lower-exponent-three range

The exact marked-subgroup theorem identifies subgroup orbits of
\(R_{b+d}^r\oplus R_b^s\) with isomorphism classes of pairs satisfying
\[
p^{b+d}D=0,\quad p^bD\subseteq N\subseteq D[p^d],\quad
\nu(N)\le r,\quad \nu(D[p^d]/N)\le s, \tag{4.1}
\]
ordered by reverse strict marked embedding. This is the dual of the quotient
marked by the image of the characteristic subgroup \(G[p^b]\); see
[the exact marked-quotient proof](marked-quotient-order-agent15.md), §1–2.
The rank is \(\log_p|G|-\log_p|D|\).

For (1.1), \(p^6D_m=\langle p^2u(a)\rangle\subseteq N_A\),
\(p^3N_A=0\), and \(\nu(N_A)=3m\). In the top of \(D_m[p^3]\),
the images of \(u,v\) have respectively the independent coordinates
\(e_1+e_5,e_2+e_5\); \(w_A\) has zero image. Thus
\(\nu(D_m[p^3]/N_A)=3m\). For every \(d\ge4\), the image of \(N_A\)
in the top of \(D_m[p^d]\) is just its fifth block, of dimension \(m\).
The corresponding capacity is \(4m\). These prove the first two rows of
Theorem 2.

Now use finite duality and put \(\widehat N_A=N_A^\perp\le D_m^\vee\).
Since \(N_A\subseteq D_m[p^3]\), we have
\(p^3D_m^\vee\subseteq\widehat N_A\). Since \(p^6D_m\subseteq N_A\),
we have \(\widehat N_A\subseteq D_m^\vee[p^6]\). Moreover
\[
\nu(\widehat N_A)=\nu(D_m/N_A)=4m,
\]
because the image of \(N_A\) in \(D_m/pD_m\) is exactly the fifth block.
For \(d\ge6\), finite duality gives
\[
\nu(D_m^\vee[p^d]/\widehat N_A)=\nu(N_A/p^dD_m)=3m.
\]
Indeed \(p^6D_m\subseteq pN_A\), and higher powers only shrink that
subgroup. These identities prove the third row, including \(b=3\).

Dualizing a strict embedding of the annihilator pairs gives a surjection of
the original pairs whose marked image is onto. Part 3 of Theorem 1 therefore
supplies the exact quotient-module comparison. On isomorphism types of finite
\(\mathbb F_p[t]\)-modules, existence of a quotient onto one type is
equivalent to existence of an embedding of that type: for each irreducible
polynomial the source and target partitions satisfy the same componentwise
inequalities. Equivalently, vector-space duality exchanges injections and
surjections and every matrix is similar to its transpose. This explains the
same order statement in the dual range, rather than silently identifying
strict embeddings with arbitrary mark-preserving maps.

## 5. Exact family census

Let \(k_m(p)\) be the number of similarity classes of all \(m\times m\)
matrices over \(\mathbb F_p\), with \(k_0(p)=1\). Rational canonical form
labels a matrix by one partition for each monic irreducible polynomial. If
\(I_p(e)\) is the number of monic irreducibles of degree \(e\), then
\[
\sum_{m\ge0}k_m(p)t^m
=\prod_{e\ge1}\prod_{j\ge1}(1-t^{ej})^{-I_p(e)}
=\prod_{j\ge1}(1-pt^j)^{-1}. \tag{5.1}
\]
The second identity follows by unique factorization of monic polynomials,
\(\prod_e(1-z^e)^{-I_p(e)}=(1-pz)^{-1}\), applied at each \(z=t^j\).
This elementary matrix census is classical; its exact appearance at the
ranks (1.2) is the application here.

Thus \(k_m(p)=\sum_{\lambda\vdash m}p^{\ell(\lambda)}\ge p^m\).
The rank in (1.2) contains an antichain of exactly \(k_m(p)\) members *from
this family*. It can contain additional subgroup orbits. The full embedded
family of dimensions at most \(M\) has exactly \(\sum_{m=0}^M k_m(p)\)
members. At dimensions 1,2,3,4 the values are respectively
\(p\), \(p^2+p\), \(p^3+p^2+p\),
\(p^4+p^3+2p^2+p\).

## 6. Reproduction, sources and limitations

[The literal congruence checker](../sims/matrix_orbit15.py) encodes *all*
coordinate equations for \(TN_A\subseteq N_B\), including the order-forced
\(p^2\) factors. It solves the resulting linear system over
\(\mathbb Z/p^7\) by valuation-pivot elimination and compares its complete
diagonal residue projection with the predicted intertwiner space. Its finite
checks supplement the all-prime proof in §§2–4; no exhaustive statement about
unbounded dimensions is inferred from them.

The recorded run in [matrix_orbit15.out](../sims/matrix_orbit15.out) passes
487 complete congruence projections: every scalar pair at primes 2,3,5,7;
every pair of binary 2-by-2 matrices; and seeded rectangular/square examples
up to dimension three. The complete projected residue space agrees with the
ordinary intertwiner space, including its dimension.

[MatrixModule15.lean](../sims/MatrixModule15.lean) checks the general
rectangular matrix consequence directly from eleven literal generator-image
congruences. It derives the common diagonal residues, the forced vanishing
off-diagonal residue, and the full intertwiner equation using finite dot
products, for every positive modulus. The [axiom report](../sims/MatrixModule15.out)
contains only `propext` and `Quot.sound` under Lean 4.36.0-rc2. The
group-to-congruence correspondence, strict embedding lifts, duality and
ambient-group bridge remain analytic; the file does not claim to formalize
the whole orbit theorem.

M. Schmidmeier, *Bounded Submodules of Modules*,
[arXiv:math/0408181v1](https://arxiv.org/pdf/math/0408181), p.2 and Corollary 15,
already gives the scalar \((7,6,4,3,1)\) construction over the integers modulo
prime powers. The source was consulted directly on 2026-12-14. The present
argument does not treat the equal-characteristic tame/wild classification
in that paper as a theorem about every mixed-characteristic category.

The ambient-group bridge depends on the earlier marked-quotient theorem.
The embedding theorem, explicit capacities, and exact family order are
author-level results awaiting independent persistent-identity review. Neither
the broad cross-prime classification nor an intrinsic characterization of
this family has been established. No original-solution count changes.
