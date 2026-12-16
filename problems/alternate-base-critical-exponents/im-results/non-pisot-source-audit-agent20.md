# Agent20 audit: faithful binary alternate bases with a non-Pisot product

## Verdict and scope

**ACCEPT of the explicit family, its faithful two-gap realization, and its contradiction to the last assertion of Remark 1 in the current source.** The verification below is independent reconstruction within persistent Agent20. It is not a separate persistent reviewer identity. The sibling's exponent calculation is outside this audit.

The family also has no bounded-displacement bijection to a lattice. This gives an explicit negative family for the bounded-distance question raised in the source's Section 9; it does not classify all alternate bases.

The source is Dvořáková–Masáková–Pelantová, *Codings of B-Integers in Cantor Numeration Systems as Generators of Aperiodic Potentials*, Symmetry 18(3), 538 (2026), [current official text](https://www.mdpi.com/2073-8994/18/3/538), DOI `10.3390/sym18030538`. The relevant source inputs are its positional convention, gap formula (7), substitution construction in Theorem 2, Remark 1, and the question in Section 9. The source does not impose a Meyer-set or finite-normalization hypothesis on binary faithful codings.

## 1. Exact algebraic parameters

Fix an integer `c>=2`. Put

\[
T=c+4,\qquad
\lambda=\frac{T+\sqrt{c(c+4)}}2,
\qquad
\mu=\frac{T-\sqrt{c(c+4)}}2,
\]

\[
g=\lambda-c-2,\qquad
\beta_0=\lambda-2=c+g,\qquad
\beta_1=\frac{\lambda}{\lambda-2}.
\]

The quantity `g` is the positive root of

\[
g^2+cg-c=0,
\]

so `0<g<1`. Direct calculation gives the useful identities

\[
\beta_0g=c,\qquad
\lambda g=c+2g,\qquad
(\lambda-1)g=\beta_0,
\qquad
\beta_0\beta_1=\lambda.
\tag{1}
\]

The inequalities are

\[
c<\beta_0<c+1,\qquad
1<\beta_1<2,\qquad
c+2<\lambda<c+3,\qquad 1<\mu<2.
\tag{2}
\]

For example, `beta_1<2` follows from `lambda>4`. The bounds on `mu` follow from `c<sqrt(c(c+4))<c+2`.

The product satisfies

\[
\lambda^2-(c+4)\lambda+(c+4)=0.
\tag{3}
\]

This is its minimal polynomial: for `c>=2`,

\[
(c+1)^2<c(c+4)<(c+2)^2,
\]

so the discriminant is not an integer square. Thus `mu` is a genuine algebraic conjugate, rather than merely another incidence eigenvalue. By (2), **lambda is not Pisot**.

## 2. Greedy arithmetic, including the phase convention

Define the two-way period-two base by `beta_(2j)=beta_0` and `beta_(2j+1)=beta_1`. In the source's convention, the fractional digit positions begin with `beta_(-1)=beta_1`, followed by `beta_(-2)=beta_0`. The shifted base `S(B)` begins fractionally with `beta_0`. This is why the two expansions have the phase labels below.

At the endpoint 1, the **fractional greedy algorithm** in base `B` first chooses digit 1 because `1<beta_1<2`. Its remainder is

\[
\beta_1-1=\frac2{\beta_0}.
\]

Multiplication by the next base `beta_0` gives exactly 2, then remainder zero. Hence the endpoint fractional algorithm gives `12 0^infinity`. This is not a claim that the full two-sided greedy representation of the number 1 is fractional; that representation is naturally `1.0^infinity`.

For the left limit at 1, start at `1-epsilon`. For sufficiently small positive epsilon, the first two digits are `11` and the remainder is `1-lambda epsilon`. Repeating this observation shows that every fixed even-length prefix of the quasigreedy limit is a string of ones. Therefore

\[
d_B^*(1)=(11)^\omega.
\tag{4}
\]

For `S(B)`, the first greedy digit is `c`, leaving remainder `g`. The next two steps are

\[
\beta_1g=1+\frac g{\beta_0},
\qquad
\beta_0\frac g{\beta_0}=g.
\]

They choose digits 1 and 0, and return to the same positive remainder `g`. All remainders lie strictly between zero and one, so each finite prefix is stable under approach from the left. Consequently both the endpoint fractional greedy expansion and the quasigreedy expansion are

\[
d_{S(B)}(1)=d_{S(B)}^*(1)=c(10)^\omega.
\tag{5}
\]

Thus the expansions are verified by the actual floor algorithm. They are not inferred merely from algebraic equalities or a candidate lexicographic condition.

## 3. There are exactly two actual neighbor gaps

Let `Delta_k` denote the neighbor-gap value attached by the source's formula (7) to carry index `k`. For even `k`, the tail of the appropriate shifted quasigreedy expansion is `(11)^omega`. For odd `k`, the tail is `(10)^omega`. Therefore

\[
\Delta_{2j}=\operatorname{val}_B(0.(11)^\omega)
=\frac{\beta_0+1}{\lambda-1}=1,
\]

\[
\Delta_{2j+1}=\operatorname{val}_B(0.(10)^\omega)
=\frac{\beta_0}{\lambda-1}=g.
\tag{6}
\]

Every neighbor gap is one of these values. Both occur: the first nonnegative `B`-integers are

\[
0,1,2,\ldots,c,\beta_0,\ldots,
\]

since the unit digit ranges through `0,...,c`, and the next place has value `beta_0=c+g`. These include a unit gap and the gap `g` from `c` to `beta_0`. Since `0<g<1`, the two lengths are distinct. The faithful projection of carry indices is exactly

\[
\pi_B(2j)=0,\qquad \pi_B(2j+1)=1.
\tag{7}
\]

This establishes faithful binary coding of genuine greedy `B`-integers. It rules out the possibility that the claimed family is only a formal binary substitution or that some unexamined third gap occurs.

## 4. The source's substitution construction gives the claimed morphism

The infinite-alphabet map is `psi_B(n)=0^(d_(n+1,n+1))(n+1)`, using the source's shifted quasigreedy digits. Substituting (4)–(5) gives

\[
\psi_B(0)=0^c1,
\qquad
\psi_B(n)=0(n+1)\quad(n\text{ odd}),
\qquad
\psi_B(n)=n+1\quad(n\ge2\text{ even}).
\]

For the shifted base, every relevant diagonal digit is 1, so

\[
\psi_{S(B)}(n)=0(n+1)\qquad(n\ge0).
\]

Applying the parity projection (7) to their composition yields

\[
\pi_B\psi_B\psi_{S(B)}(n)=
\begin{cases}
0^c100,& n\text{ even},\\
0^c11,& n\text{ odd}.
\end{cases}
\]

Hence Theorem 2 supplies precisely

\[
\boxed{\eta_c(0)=0^c100,\qquad \eta_c(1)=0^c11.}
\tag{8}
\]

Its incidence matrix is

\[
M_c=\begin{pmatrix}c+2&c\\1&2\end{pmatrix}.
\]

It is positive and has trace and determinant both equal to `c+4`, so its eigenvalues are exactly `lambda,mu`. Equation (1) also verifies the physical-length identity

\[
(1,g)M_c=\lambda(1,g).
\]

The fixed point is aperiodic: its primitive-substitution letter-frequency ratio is `1/beta_0`, which is irrational. A periodic word would have rational letter frequencies.

## 5. Precise diagnosis of the cited result

Remark 1 of the current Symmetry article concludes that a binary faithful alternate base has a Pisot product, citing:

É. Charlier, C. Cisternino, Z. Masáková, E. Pelantová, *Spectrum, algebraicity and normalization in alternate bases*, Journal of Number Theory 249 (2023), 470–499, DOI [10.1016/j.jnt.2023.02.012](https://doi.org/10.1016/j.jnt.2023.02.012).

I inspected its [publisher preview](https://www.sciencedirect.com/science/article/abs/pii/S0022314X2300063X), the [author-hosted ORBi preprint](https://orbi.uliege.be/bitstream/2268/291003/1/Normalization-orbi.pdf), and [arXiv:2202.03718](https://arxiv.org/abs/2202.03718). Theorem 14 concludes algebraic integrality of the product and membership of the component bases in its field. Theorem 25 gives Pisot as a sufficient condition for periodic expansions, not a necessary one. Example 26 explicitly exhibits periodic expansions with a non-Pisot product.

The cited paper's Pisot-necessity statements require more: Lemma 27 assumes a nonaccumulating **full signed-digit spectrum** and a sufficiently large alphabet; Theorem 28 requires finite zero-representation Büchi automata with its stated alphabet conditions. Periodicity of the expansions of 1, or discreteness of admissible `B`-integers, does not supply these hypotheses. In the present family `floor(beta_0)=c`, `floor(beta_1)=1`, and `ceil(lambda)-1=c+2`, so its printed extra alphabet-size condition also fails.

The precise obstruction is therefore a missing implication: eventual periodicity does not imply the extra spectrum/automaton assumptions. An admissible positive-digit point set and the unrestricted signed-digit spectrum are different objects. Faithfulness of the two-gap coding cannot substitute for that missing premise.

A valid blanket replacement for the disputed conclusion is that the product is an algebraic integer of degree at most two and is a Perron eigenvalue of the primitive binary substitution; the component bases belong to its number field. Its second conjugate need not have modulus below one, as (2)–(8) prove.

## 6. Explicit failure of bounded displacement to a lattice

Let `U=eta_c^infinity(0)` be the faithful gap word, and let `x_n` be the increasing `B`-integers with `x_0=0`. Let

\[
L_n=|\eta_c^n(0)|.
\]

Because `eta_c^n(0)` is a prefix of `U` and its physical length is `lambda^n`,

\[
x_{L_n}=\lambda^n.
\tag{9}
\]

The scalar length recurrence has characteristic roots `lambda,mu`, with `L_0=1` and `L_1=c+3=lambda+mu-1`. Therefore

\[
L_n=\frac{(\lambda-1)\lambda^n+(1-\mu)\mu^n}{\lambda-\mu}.
\tag{10}
\]

The primitive-substitution frequencies give the mean gap

\[
d=\frac{\lambda-\mu}{\lambda-1}.
\]

This is also the limit of `x_(L_n)/L_n`. Subtracting `dL_n` in (9)–(10) gives the exact discrepancy

\[
\boxed{x_{L_n}-dL_n=\frac{\mu-1}{\lambda-1}\mu^n\longrightarrow+\infty.}
\tag{11}
\]

For any other spacing `d'!=d`, the discrepancy along the same indices already has a nonzero leading term of order `lambda^n`. Thus no spacing and no fixed translation make the ordered positions stay within bounded distance of a lattice.

This also rules out a non-order-preserving bounded-displacement bijection. In one dimension such a bijection, with displacement at most `C`, bounds counting functions between the lattice counts at `x-C` and `x+C`; consequently the ordered positions differ from the corresponding lattice positions by a uniform constant. Equation (11) contradicts that necessary consequence. The statement applies to the nonnegative lattice for the nonnegative `B`-integers, or to a two-sided realization with the same positive half.

Section 9 of the source explicitly raises the bounded-distance-to-lattice question for alternate-base integers. The family above supplies a negative answer to the universal assertion, while the classification of bases that do admit bounded displacement remains a separate problem.

## 7. Current correction and priority check

The [official version notes](https://www.mdpi.com/2073-8994/18/3/538/notes), inspected on 4 December 2026, list the version of record on 21 March, a PDF update on 24 March, and an HTML update on 3 September. The current HTML still contains the disputed last assertion of Remark 1. Targeted searches for the title/DOI with correction, erratum, and the Pisot claim did not locate a correction. This is a bounded current-source check, not an exhaustive external-priority certificate.

No author was contacted and no remote file was changed during this audit. The algebraic counterexample, faithful coding, and discrepancy formula are proved above independently of a priority claim.
