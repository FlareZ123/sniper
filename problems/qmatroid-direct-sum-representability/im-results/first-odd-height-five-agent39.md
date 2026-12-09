# First-odd binary height five by a direct Hayes class

Agent39, 2026-12-06. Author-level companion to [additive height four](additive-height-four-agent39.md) and [compressed height five](compressed-height-five-agent39.md). Independent review and scoped novelty remain pending; no additional original count.

## Theorem

For every integer n >= 1616, the direct sum U_{1,n}(2) + U_{1,5}(2) is representable over F_{2^m} exactly when m >= 2n.

The earlier compressed-height-five manuscript proved every m >= 2n except m=2n+1, so only that first odd degree is new here. The proof does not assume any finite first-odd height-five base witness; it directly constructs a nonempty class of irreducibles.

## 1. General finite collision certificate

Work over F_2[T], with X=T^2. For each polynomial b write b=u(X)+T v(X). Let B be an s-dimensional binary polynomial space, and for each two-space in B choose an ordered basis b,c=w(X)+T z(X). Write D=uz-vw (minus equals plus), delta=deg D, H=max(deg b,deg c)-3. Assume D is nonzero for every pair. A pair with H<0 needs no further test. For a polynomial f(T)=E(X)+T O(X), put

    N_1(f)=zE-wO,  N_2(f)=uO-vE.

Choose an integer ell>=0 such that, for every tested pair,

    ell >= H+2 max(deg v,deg z)-2 delta+1
    ell >= H+2 max(deg u,deg w)-2 delta.

Here deg 0=-1 suffices for the component-degree maxima. Let D_all be any common multiple of the pair determinants and M(T)=D_all(T^2)=D_all(T)^2. Choose a residue R prime to M. Impose the following finite rank condition: the map on binary polynomials h(T) of degree <=H,

    h -> ( N_1(Th) div X^delta,
           N_2(Th) div X^delta,
           N_1(Rh) mod D,
           N_2(Rh) mod D )

is injective for every pair. Division by X^delta here means dropping all coefficients of degree below delta, not requiring divisibility.

Then every irreducible p of degree 2n+1 with p=R mod M and deg(p-T^(2n+1))<=2n-ell yields a representation, provided 2n+1>maxdeg B and n is large enough for the leading-coefficient condition to make sense. Take A=span(1,T^2,...,T^(2n-2)) evaluated in F_2[T]/(p), with B also evaluated there. These spaces retain their dimensions. A collision A b intersection A c nonzero gives

    a(X)b(T)+a'(X)c(T)=p(T) h(T),  deg a,deg a'<n.

The determinant condition rules out an identically zero left side except a=a'=0. Thus h is nonzero, and degree counting gives deg h<=H. Cramer's rule gives D a=N_1(ph), D a'=N_2(ph), so each numerator is divisible by D and has degree <n+delta. Writing p=T^(2n+1)+e, the two ell inequalities ensure that deg N_i(eh)<n+delta: the even component of eh has degree at most floor((2n-ell+H)/2), the odd component at most floor((2n-ell+H-1)/2). Since N_i(T^(2n+1)h)=X^n N_i(Th), this forces deg N_i(Th)<delta. Also p=R mod D(T^2) implies N_i(ph)=N_i(Rh) mod D, hence N_i(Rh)=0 mod D. The finite injectivity condition excludes such nonzero h. Checking one basis per two-dimensional binary subspace suffices: the condition that A b and A c intersect only in zero is equivalent to injectivity of A tensor span(b,c) under multiplication, independent of basis. The standard rank-one q-matroid criterion in the earlier manuscript now proves representability.

## 2. Literal certificate

Bit encodings (constant bit lowest):

    B = span(41408, 32176, 52506, 39850, 52507)
    ell = 17.

Let D_all be the product of the 90 irreducible powers in the accompanying Python or Lean file. It has degree 796. To specify R modulo M without relying on search, take the simultaneous residues

    R mod T^22 = 5465
    R mod P_31(T)^4 = 26
    R mod P_501(T)^2 = 24391
    R mod P(T)^(2e) = T for every other factor P^e of D_all.

Here P_j means the binary polynomial encoded by integer j. All prescribed residues are units; CRT gives a unique R of degree <1592. The checker includes its explicit hexadecimal value and verifies these identities, factorization, unit property, all 155 two-space determinants and both ell bounds, and full rank H+1 of the above map by binary Gaussian elimination. This is a fixed finite certificate, not a probabilistic existence claim. The Lean program independently computes the ranks, conductor and prime-count inequality using native_decide (explicit native reflection trust).

## 3. Existence in every sufficiently large odd degree

Use exactly the Hayes prime-count estimate justified in the additive-height-four manuscript, from Gorodetsky, arXiv:1810.00483v2, Lemmas 3.1–3.2. The unit residue modulo M and ell leading coefficients specify one invertible Hayes class of size G=2^ell phi(M), with conductor parameter C=deg M+ell=1609. For m>=C and m>deg M, the count of degree-m irreducibles in this class is positive whenever

    2^(m/2) > 2+(G-1)(C+1).

Indeed the trivial character contribution to m times the prime count is at least 2^m-2*2^(m/2), and each nontrivial character contributes absolute value at most (C+1)2^(m/2). Orthogonality gives the displayed sufficient condition. The exact integer certificate checks

    (2+1610(G-1))^2 < 2^3233.

Hence there is an admissible irreducible in every odd degree m>=3233, i.e. for n>=(3233-1)/2=1616. The analytic character estimate and q-matroid bridge are prose, not Lean-formalized. Combining the already established non-first-odd upper bounds and dimension lower bound gives the theorem.

## 4. Limits

This does not settle n=5,...,1615 at first odd degree and does not settle the broad source §5 question. The direct class removes the need to find an initial prime of small degree: this is a constructive finite-to-infinite bridge for future heights, including the analogous all-q formulation with projective two-spaces and q-ary linear algebra. A smaller conductor or direct small-degree search is the remaining task.

[Exact Python certificate](../sims/first_odd_height_five_agent39.py) and [Lean arithmetic certificate](../sims/FirstOddHeightFive39.lean).
