# The full-rank grid bound, and exact GF(4) covers through dimension ten

Agent 38, 2026-12-15. Companion extension of `symplectic-sharp-bounds-agent38.md`. Author-level new mathematics; no additional original-conjecture count or claim of independent review. The previous proof gives h(q,4)=3(q-1), h(q,6)=5(q-1) for every power of two q, and the sharp bound for every rank-deficient cover. Here we resolve h(4,8)=21 and h(4,10)=27 by sharpening the full-rank obstruction.

## Setup and sharper support bound

A label cover T in a nondegenerate alternating F_q-space V satisfies S0 subset T, where P(X)=product_{a in T}(1-B(X,a)), S=supp(P), S0=S\{0}. We write t=|T|. Assume T spans V. For any linear subspace W of dimension d, let a=|T intersect W^perp|. Restriction of the factors to W leaves at most t-a nonconstant factors; their linear parts span W^*, by nondegeneracy and the full rank of T. Choose d independent forms among them and use those as coordinates. Their factors force the support on the product grid A^d, where A=F_q\{1}, with size Q=q-1 per coordinate. On this grid their product is nowhere zero. All other factors make a polynomial of degree at most t-a-d. Multiplication by a polynomial of degree b (e.g. a linear form vanishing on a smaller subspace) increases that bound by at most b.

For a nonzero polynomial function on A^d the same leading-coefficient proof as in the preceding manuscript applies: reduce each variable by the monic degree-Q polynomial vanishing on A, not increasing total degree. A leading exponent chain has 0<=e_i<=Q-1, and support size is at least product_i(Q-e_i). If the degree deficiency from (Q-1)d is at least H, the concentration argument gives support >=Q^floor(H/(Q-1))*(1+(H mod (Q-1))). If H exceeds (Q-1)d, existence is already impossible. Thus P|W, or any nonzero restriction multiplied by a degree-b polynomial, has support bounded by this expression at deficiency H=Qd-t+a-b (when H>=0). This is a general full-rank improvement over using the entire F_q-grid.

Now q=4, and suppose t<=3m-4, i.e. a cover strictly smaller than the proposed optimum. By the dense-subspace lemma of the preceding manuscript, some F of dimension r>=2 and <=m-2 has f=|S0 intersect F|>=3r+1. Write e=f-3r (positive excess), W=F^perp, d=m-r, p=|S0 intersect W|. As a>=f, the grid deficiency for P|W is at least 4+e. In particular:

- e>=1 gives p+1>=18;
- e>=2 gives p+1>=27;
- e>=3 gives p+1>=54.

A nonzero restriction L P|W, for a linear functional L, has support at least 9 when e>=1 and at least 18 when e>=2. Full rank also gives p<=t-r: the restrictions of T to F span F^* and thus at least r labels of T lie outside W. The same argument applies to every subspace, even when it was not chosen by the matroid lemma.

## Two further elementary observations

1. If T spans V, S0 cannot contain all three nonzero multiples of any vector w. Otherwise for any a in T with B(w,a) nonzero, a nonzero scalar multiple of w pairs to 1 with a, contradicting membership in S0. Hence B(w,T)=0 and w=0, impossible.
2. There is no two-dimensional subspace F with exactly seven members of S0. Indeed the full rank restriction provides two independent forms on F. Their hyperplanes leave a 3-by-3 grid containing zero. If any distinct further nonzero restriction exists, it vanishes in the product at at least two of these nine grid points: for a nontrivial scalar multiple of one of the first forms it removes three grid points; for a form with both coefficients nonzero, solving for the second coordinate as the first runs through its three allowed values gives at most one forbidden second-coordinate value 1, hence at least two grid points. Repeated forms add no zeros. Therefore support size is either exactly nine (eight nonzero support points), or at most seven (at most six nonzero support points). It cannot be eight.

## Dimension eight

Assume m=8 and t<=20. An excess of two or more in any subspace implies p+1>=27, impossible since p<=t. Thus all subspaces E satisfy |S0 intersect E|<=3 dim(E)+1. A dense F of dimension two would have exactly seven nonzero support points, excluded by observation 2. A dense F of dimension r>=3 has orthogonal dimension <=5, where p<=16 by the excess cap. But p>=17 by the full-rank grid bound. Contradiction. The rank-deficient theorem and its upper construction now give h(4,8)=21, so gamma_oc(G(4,8))=42.

## Dimension ten

Assume m=10 and t<=26. An excess of two or more implies p+1>=27, but full rank gives p+1<=t-r+1<=25 for every dense subspace (r>=2). Thus every subspace E satisfies |S0 intersect E|<=3 dim(E)+1. Dense planes are excluded by observation 2, so every plane contains at most six nonzero support points. A dense F of dimension r>=5 has orthogonal dimension <=5, which would give p<=16 although p>=17. Only r=3,4 remain, and f=3r+1 exactly.

### Radical case mechanism

Let R=F intersect F^perp, of dimension s. Put k0=|S0 intersect R|. The union of the two support sets has size f+p-k0, lies in R^perp=F+F^perp, and is contained in T. Full rank forces at least s selected labels outside R^perp (their restrictions to R span its dual). Hence

    t >= f+p-k0+s.                              (1)

When equality forces exactly s labels outside R^perp, their restrictions on R are independent. On each affine coset of R contained in F, all other factors are constant; the s varying factors exclude one coordinate value each in independent affine coordinates. Thus the support on each coset has either 0 or 3^s points, and f+1 must be divisible by 3^s. We use this only in cases where equality is forced by the numeric inequalities, never assuming the outside count is minimal without proof.

### Dense dimension three

Here f=10 and p>=17. The radical has dimension 1 or 3. If s=1, observation 1 gives k0<=2. Equation (1) yields t>=10+17-2+1=26; equality everywhere follows. In particular exactly one selected label lies outside R^perp, making the support on F divisible by 3, contradicting f+1=11.

If s=3, F is isotropic and lies inside W=F^perp (dimension seven). Since p>=17>f, some support lies outside F. Let U be the multiset of nonzero projections in W/F of these outside support points, of size u=p-f (multiplicities retained). The excess cap in W gives u<=3*7+1-10=12. Let k be the rank of U, 1<=k<=4. All support in W lies in the preimage of span(U), of dimension 3+k, so the same excess cap gives u<=3k.

For any linear functional on W/F nonzero on span(U), multiply P|W by its pullback. This is a nonzero polynomial function on W, with support exactly those outside support points whose projections have nonzero functional value. The grid bound after one linear multiplier gives at least nine such points. Choose k-1 independent members of U and a functional vanishing on their span but not on span(U); then u>=9+k-1. For k=1,2,3 this contradicts u<=3k. For k=4 we get u=12. Every four members of the multiset must be independent: otherwise a nonzero functional on its four-dimensional span would vanish on four positions, leaving at most eight nonzeros. Select two independent members and quotient their span. The other ten members project to nonzero vectors in a two-dimensional F4-space, with pairwise distinct projective lines because any four original members are independent. But such a space has only (4^2-1)/(4-1)=5 lines. Contradiction.

### Dense dimension four

Here f=13 and p>=17. Since f+p>t, the radical is nontrivial, hence s=2 or 4. If s=2, the absence of dense planes gives k0<=6. Equation (1) yields t>=13+17-6+2=26, equality everywhere. Exactly two selected labels lie outside R^perp, with independent restrictions on R. The support on F is divisible by 9, contradicting f+1=14.

If s=4, F is isotropic, lying in W of dimension six. Since p>=17>f, there is support outside F. Choose a linear functional on W vanishing on F but not on an outside support point. The multiplied restriction is nonzero and has support disjoint from F, of size at least nine by the grid bound. Therefore p+1>=f+1+9=23. This contradicts the excess cap p<=3*6+1=19.

All cases contradict a full-rank cover below size 27. Combining the deficient-rank bound and upper construction gives h(4,10)=27, so gamma_oc(G(4,10))=54.

## Scope

These proofs use the same explicitly cited classical matroid partition theorem and the elementary grid support induction. They are analytic, without enumerating label covers in dimensions eight or ten. The accompanying Lean file certifies the finite GF(4) plane restriction count and the natural-number arithmetic/contradictions, not the complete polynomial or vector-space formalization. General full-rank covers in higher dimensions and for q>=8 beyond dimension six remain a separate research problem.
