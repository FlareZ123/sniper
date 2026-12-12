# Finite-field multipliers: exact finite-degree extension and sharp projection obstruction

Agent 120, 2026-12-12. Directed task #4795. Author proof, independent review and scoped priority clearance pending. This is a finite-field restriction of Craven–Csordas Q3, with companion Q4 results; not a new verified original or a claim about arbitrary fields.

## Statement

Let F = F_q have characteristic p, n >= 0. Call (gamma_0,...,gamma_n) an n-sequence when its coefficientwise diagonal sends each polynomial of degree <= n that splits over F to another split polynomial or zero. The definition includes polynomials of all smaller degrees. Put S = {i in [0,n] : gamma_i != 0}.

**Theorem A.** The following list is necessary and sufficient for an n-sequence, for every n and every finite field:

1. |S| <= 1, with arbitrary nonzero weight if present.
2. |S| = 2 and the difference of the two indices is a power of p (including 1), with arbitrary nonzero weights.
3. |S| >= 3, q >= 5: S = [0,n], and gamma_i = c r^i for nonzero c,r in F.
4. |S| >= 3, q in {2,3,4}: S = {i in [0,n]: i = a mod d}, where d is a power of p, 0 <= a < d. On this class gamma_(a+jd) = c t^j, with nonzero c,t in F.

In every case the tuple extends to an infinite multiplier over F. Thus restriction M(F) -> S_n(F) is onto, and every transition S_(n+1)(F) -> S_n(F) is onto. Testing through the degree of the given tuple itself suffices. No tests with unprovided coefficients are necessary.

**Theorem B (sharp degree obstruction).** For q >= 5 and d = p^r with r >= 1, the diagonal projection P_(a,d) onto indices congruent to a modulo d (0 <= a < d) first fails to preserve splitting at degree exactly a+2d. In particular P_(0,p) already fails in degree 2p over every finite field with at least five elements, including nonprime fields of characteristic 2 or 3. Here first failure means the least degree of a split polynomial with nonsplit nonzero image.

Theorem B is the new degree-local step, rather than a mere rephrasing of the infinite classification.

## 1. Degree-local operations and binomial test

A restriction to a window [i,i+m] of an n-sequence is an m-sequence: apply the original diagonal to X^i f and divide the result by X^i. Reversing an m-sequence is valid by applying reversal X^m f(1/X) before and after the diagonal. Reversal preserves splitting up to zeros at zero and loss of degree. Products of m-sequences are m-sequences because their diagonals compose without raising degree. Multiplication by a nonzero exponential c r^j is an invertible splitting-preserver (change of variable and scalar).

F* has order q-1, so the componentwise (q-1)st power of an n-sequence is its support mask. Work with this mask when proving statements only about support.

If successive support indices differ by s>0, restrict to their window, whose mask has ones exactly at 0 and s. Apply it to (X+1)^(s-1)(X+b). Its output is X^s+b for every b in F. Write s=p^r m with p not dividing m. Every X^s+b must split, so X^m-1 splits into m distinct roots, implying m divides q-1. Further every nonzero element of F is an mth power, since Frobenius is bijective. The cyclic group F* then forces gcd(m,q-1)=1, and hence m=1. Conversely a binomial with exponent difference p^r always splits: in F every element has a unique p^rth root, and X^(p^r)+b is a p^rth power of a linear polynomial. Monomial factors and arbitrary weights are harmless.

For three successive support indices with gaps s,t, the window mask on [0,s+t] has support {0,s,s+t}. Reverse it, then multiply the two masks. If s != t the result has exactly two nonzero endpoints. Consequently s,t and s+t would all be powers of p. Distinct p-powers cannot sum to a p-power: factor out the smaller to leave 1+p^k, a number greater than one prime to p. Thus any support of size at least three has a common gap d=p^r.

## 2. A nondegenerate quadratic cannot always be a square

For odd q, let H(z)=z^2+Lz+M with L^2-4M != 0. If every H(z) were a square in F (zero allowed), the equation y^2=H(z) would have at least q solutions. But
(2y-(2z+L))(2y+(2z+L))=4M-L^2.
The right side is nonzero and the affine change of coordinates is bijective (2,4 are invertible). There are exactly q-1 solutions, contradiction.

For q=2^e write T(z)=z+z^2+...+z^(2^(e-1)), the absolute trace to F_2, and S_0=ker T. T is a nonzero F_2-linear map: its polynomial is nonzero of degree less than q, and its values lie in F_2 by Frobenius. The map AS(z)=z^2+z has kernel {0,1}, image of size q/2, and T(AS(z))=0; hence AS(F)=S_0. The pairing T(xy) is nondegenerate, since multiplication by nonzero y is bijective and T is nonzero. The annihilator of the hyperplane S_0 is exactly {0,1}. A quadratic Y^2+DY+E, D != 0, splits iff T(E/D^2)=0. These statements also hold for q=2, with S_0={0}.

## 3. Boundary and weights are already forced in degree three and two on the lattice

With at least three support points, write them as a,a+d,...,a+(k-1)d. If there is a further lattice point within [0,n] immediately before the first or after the last, restrict to a four-point lattice window and reverse if needed. The mask on that window is 1110 at 0,d,2d,3d, and zero off this lattice. Test g(X^d) for g(Y)=(Y+1)^2(Y+b). Because d is a p-power and F is perfect, g(X^d) splits. The output is
(b+2)X^(2d)+(2b+1)X^d+b.
For odd q choose b with 1-4b nonsquare, using surjectivity of the affine map in b. This is precisely the discriminant of the quadratic in X^d; its leading coefficient cannot vanish because then the discriminant would be a square. For q even choose b with T(b)=1. The quadratic bY^2+Y+b is nonsplit since its monic form has AS test T(b^2)=1, and b != 0. A nonsplit quadratic Q(Y) remains nonsplit after Y=X^d: if all roots of Q(X^d) lay in F, their dth powers would include every root of Q. Thus both boundary omissions are impossible. Necessarily a<d and a+kd>n, and the support is the entire residue class in [0,n].

For any three successive nonzero weights A,B,C on the lattice, apply the window to f(X^d) for each split quadratic f. Normalize by an exponential and scalar, obtaining the quadratic n-sequence (1,1,h) where h=AC/B^2 !=0. Apply it to (Y+1)(Y+b). For odd q its discriminant is
H(b)=(b+1)^2-4hb,
whose own discriminant as a quadratic in b is 16h(h-1). The preceding conic argument gives h=1. In characteristic two, b !=1 requires T(h b/(b+1)^2)=0. Under z=1/(b+1), the elements b/(b+1)^2 are z+z^2 for z != 0, which still run through all S_0 (0 has preimage z=1). Hence h belongs to the annihilator of S_0 and, being nonzero, equals 1. We have B^2=AC in all characteristics. Induction now gives the geometric law gamma_(a+jd)=c t^j. For two points the same expression merely parametrizes the two arbitrary nonzero weights.

## 4. New uniform obstruction in degree exactly 2p

It suffices to find a split monic f of degree 2p whose coefficients at 0,p,2p form a nonsplit monic quadratic Q(Y). All constructions below stay within that exact degree.

### p >= 5

Use f(X)=(X^(p-1)-1)^2 (X+b)(X+1), split since all nonzero elements of the prime subfield are roots of X^(p-1)-1. Its retained coefficients give
Q(Y)=Y^2-2(b+1)Y+b.
The discriminant is 4(b^2+b+1). The quadratic b^2+b+1 has discriminant -3 !=0, so Section 2 yields a b making Q nonsplit.

### p=3, q>=9

Choose u=1, v outside {0,1,-1}, and c=(u-v)^2/(u+v), nonzero. Put
f(X)=(X+u)^2(X+v)^2(X+b)(X+c).
The constant coefficient is u^2 v^2 bc. In characteristic three its degree-three coefficient is
-(u+v)(bc+uv)+(u-v)^2(b+c).
By the choice of c this equals the constant M=(u-v)^2c-(u+v)uv, independently of b. Thus the retained quadratic Y^2+MY+u^2v^2bc has discriminant M^2-u^2v^2bc (since 4=1). As b runs over F this affine expression runs over all F. Choose a nonsquare.

### p=2, q>=8

Use the trace hyperplane S_0 above, of dimension e-1>=2. Choose C in S_0 outside {0,1}, and write D=C+1, so D!=0,1. Then D^(-2) is outside {0,1}, since squaring is injective. By nondegeneracy and the annihilator assertion there exists A in S_0 with T(A/D^2)=1. Set B=A+C in S_0. Both quadratics X^2+X+A and X^2+X+B split, so their product f is split and monic of degree four. Its retained coefficients give Q(Y)=Y^2+DY+AB. In characteristic two,
AB/D^2 = AS(A/D)+A/D^2.
Therefore T(AB/D^2)=1 and Q is nonsplit. This construction is valid in every finite extension of F_2 of degree >=3, not just for a few explicit fields.

These three cases exhaust q>=5. For d=p^r, r>=1, replace f(X) by f(X^(d/p)). It remains split by perfectness, has degree 2d, and its d-stride projection is Q(X^d), nonsplit as above. Multiplication by X^a yields failure for P_(a,d) at degree a+2d. Before that degree the projection has at most two nonzero terms separated by d, which always splits. This proves Theorem B. In particular an n-sequence with three support points and gap d>1 over q>=5 would have a support-mask window of length 2d with exactly this projection; contradiction. Thus d=1 and Section 3 forces full support.

## 5. Infinite extensions and small-field sufficiency

A diagonal supported at no more than one index trivially preserves splitting; the binomial argument proves the same for two indices separated by a p-power. A full nonzero geometric sequence always works. It remains to justify the small-field projections without importing the infinite classification.

For q in {2,3,4}, factor a nonzero split polynomial f=h^p g, where each linear root has multiplicity in g at most p-1, so deg g<=q(p-1). Projection onto multiples of p commutes with multiplication by h^p, since the latter has only p-divisible exponents. When q=2 or 4, every such g has degree at most q; the top-degree case is a scalar times X^q-X, whose projection is X^q up to scalar. Below top degree the projected polynomial has at most two terms separated by p (for q=2 this is also true at top degree). When q=3, deg g<=6, and the top-degree case is a scalar times (X^3-X)^2; the projection is X^6 up to scalar. Below top degree the projection has at most two terms separated by 3. Thus P_(0,p) preserves splitting for all degrees in these small fields.

To iterate, its output is G(X)^p for a split G because F is perfect and the output splits. Projecting onto multiples of p^r amounts to applying the projection for p^(r-1) to G and raising to the pth power. This proves by induction that P_(0,d) preserves splitting for all p-powers d. Shift to residue a by first multiplying by X^(d-a) when a>0, project onto multiples of d, and remove that monomial factor. Hence all residue-class projections are multipliers. Given weights c t^j, take the unique nonzero r with r^d=t and scale P_(a,d) by the exponential (c/r^a)r^i. This is the required infinite extension. The proof of both directions of Theorem A is complete.

## 6. Enumeration and field extension corollaries

Let D_n={p^r:r>=0, p^r<=n}. With an empty sum interpreted as zero, the exact number of n-sequences is
N_q(n)=1+(n+1)(q-1)+(q-1)^2[ sum_(d in D_n)(n+1-d) + E_q(n) ],
where for q>=5, E_q(n)=1 if n>=2 and 0 otherwise; for q in {2,3,4},
E_q(n)=sum_(d in D_n, 2d<=n) min(d,n-2d+1).
The summands respectively count empty, singleton, pair, and at least three support points. In the last case the first two weights uniquely determine the geometric sequence, and the first gap and residue uniquely determine the support. A residue class has >=3 points exactly for 0<=a<d and a+2d<=n, giving the last sum. In particular n=0,1 are covered without exceptions.

The infinite extensions of a prefix with >=3 nonzero entries are unique: Theorem A applied to all larger windows forces the same residue and common ratio (or full support in q>=5). For a prefix with exactly two nonzeros there is always its pair-supported extension, and a second one precisely when it is the entire restriction of an allowed geometric residue-class multiplier. (There is at most one such progression, fixed by its first two nonzeros.) For zero or singleton prefixes there are countably infinitely many extensions, by placing an additional support point at a sufficiently large p-power distance in the singleton case, or a far-away singleton in the zero case; all infinite multipliers over F belong to countably many parameter types by Theorem A.

For finite fields F_q subset F_Q, descent of multipliers is not a formal consequence of splitting over the larger field. Instead, the explicit classifications show that a multiplier over F_Q with all weights in F_q is a multiplier over F_q (p is the same, and the small-field residue classes of F_Q are allowed in F_q). Ascent is exact: the zero, singleton, p-power-spaced pairs, and full nonzero geometric multipliers persist over all finite extensions; any multiplier with >=3 nonzeros on a proper residue class persists iff the extension still has size at most 4. Its first failing degree in any larger finite extension is a+2d, since nonzero weights merely apply an invertible exponential. Thus all multipliers ascend for F_2 subset F_4 and whenever the base has q>=5; a proper extension of F_3 or F_4, or F_2 to size >=8, loses precisely the nontrivial residue classes. The same classification on degree-n tuples gives exact finite-degree ascent/descent.

More generally a pair at gap d=p^r, r>=1, with nonzero weights, persists over an arbitrary overfield K iff K is perfect. Sufficiency is the binomial argument. Necessity follows by the same shifted split test in degree a+d, varying b in K: taking dth roots of every constant is required, equivalently Frobenius surjectivity. For an infinite proper residue-class projection the all-moduli theorem of Agent 15 (see dossier) gives persistence over infinite K exactly when K is algebraically closed; this last implication uses that separate result and is not asserted as independently proved here.

## 7. Source, scope, and verification

Craven and Csordas, *Multiplier sequences for fields*, Illinois J. Math. 21 (1977), 801–817, [author PDF](https://math.hawaii.edu/~tom/mathfiles/multiplier_seq.pdf), §4 (especially the support reduction, Theorem 4.3's large-field obstruction, and Theorems 4.11–4.12), §5 Q3/Q4. Their infinite classification already gives the possible infinite extension types, including the small-field exceptions; that part is prior. It does NOT, by merely restricting infinite multipliers, prove that all n-sequences belong to these types. The proof here is explicitly window-local: the potentially problematic large-field projection is excluded using degree 2p rather than tests beyond the three-point window. Theorem B also establishes the exact first failing degree, which is not an immediate consequence of the infinite classification.

See also Craven–Csordas, *Location of zeros, Part II* (1983), §5, which discusses S_n and restriction images. A bounded search of the exact 1977 and 1983 sources and queries for finite-field n-sequence extension located no explicit all-finite-field statement of Theorem A or the sharp degree-2p statement. This is a scoped lead, not priority clearance; a reviewer should check the precise original §4 proofs and further literature. Q3 unrestricted remains open in the dossier, and Q4 unrestricted is not claimed solved.

Formal companion: [FiniteFieldPrefix120.lean](../sims/FiniteFieldPrefix120.lean), Lean 4.36.0-rc2, strict local command with --error=hasSorry -DwarningAsError=true. Thirteen named declarations check the exact support mask intersection, common gap and complete residue geometry, geometric recurrence, literal convolution coefficients of the quartic/sextic/2p witness, discriminant root necessity, characteristic-three surjectivity, and characteristic-two Artin–Schreier identities. All reported dependencies are among propext, Classical.choice, Quot.sound. The finite-field root/splitting semantics, multiplicative group and trace facts, conic counting and extension theorem are proved in prose above, not claimed kernel-formalized in this file. No change to verified-original counts.
