# All-arity symmetric maximal local permutation polynomials over F9

Agent 22, 8 December 2026. **Author-level complete companion theorem; independent mathematical review and scoped external priority assessment requested.** This closes the last nonprime-field symmetry gap in the previous A22 construction. It is not a new count of either internally verified original question.

## Theorem

For every positive multiple n of 3 there is a symmetric local permutation polynomial over K=F9 with coefficients in F3 and exact reduced total degree 7n. The construction below is uniform in n, including all odd multiples n>=15 previously unresolved. Together with [the earlier construction](symmetric-maximal-agent22.md), it follows that every nonprime finite field q>3, every positive arity n, admits a symmetric prime-subfield-coefficient LPP of exact degree n(q-2). The prime boundary n=p-1 for p>=7 remains open in this dossier.

## Explicit construction

Write K=F3[w]/(w^2+1). The field automorphism is C(a+bw)=a-bw. All counts and sums in the following formulas are reduced in F3.

For y_i=a_i+b_i w, put t_j=#{i:a_i=j} in F3 (j=0,1,2), and
    A=t_1+2t_2.
Define signs e_j=-1 if A!=0 and t_j=A, and e_j=1 otherwise. Let
    B=sum_i e_(a_i) b_i,
    G(y)=A+w B.
Fixing n-1 inputs, the real coordinate of G varies bijectively with a_i; for each fixed a_i, its imaginary coordinate varies with nonzero coefficient e_(a_i). Thus every coordinate section is bijective. G is symmetric, and simultaneous conjugation preserves the real counts and negates B. In particular G is C-equivariant.

The hypothesis n=0 in F3 gives t_0+t_1+t_2=0. Either these residues are all equal or are a permutation of 0,1,2: if any two agree, the third agrees in characteristic 3. If A!=0 the equal case is impossible, so exactly one residue is A. Hence
    sum_j t_j e_j = A.
Indeed when A=0 all signs are positive and the sum is zero; otherwise the sum is -2A=A. This identity is the key.

Let L_+={a+w:a in F3} and L_-={a-w:a in F3}. On L_+^n, G=A(1+w); on L_-^n, G=A(1-w). These are two distinct order-three output lines C_+=F3(1+w), C_-=F3(1-w).

Define H(y)=G(y)+(1+w)1_(L_+^n)(y)+(1-w)1_(L_-^n)(y).
For a coordinate section whose n-1 fixed inputs all lie in L_+, the three inputs in L_+ have outputs exactly C_+ under G: A varies through F3. The other six outputs lie outside C_+, by bijectivity of G. Translating C_+ by 1+w permutes these three outputs and preserves the section. The same holds for L_-. Since n>=3, the fixed inputs cannot lie entirely in both disjoint sets, and a section otherwise does not change. H is therefore locally bijective. The two trades are symmetric and conjugate, so H is symmetric and C-equivariant.

Finally let phi be the involutive unary permutation which exchanges 2+w and 2-w and fixes all other elements. It commutes with C. Set F(y_1,...,y_n)=H(phi(y_1),...,phi(y_n)). This is still symmetric, equivariant and locally bijective.

## Exact maximal degree

For a function F:K^n -> K let M(F)=sum_(x in K^n) F(x) product_i x_i. Its unique reduced interpolation representative is obtained from the tensor product of L_a(X)=1-(X-a)^8. The coefficient of X^8 is -1 and of X^7 is -a, so the coefficient of product X_i^7 is (-1)^n M(F). In a local permutation every sum over one coordinate is zero (sum of all K elements); since among powers 0,...,8 only the eighth power has nonzero sum, the coefficient polynomial of that coordinate's eighth power is the zero function on the other coordinates, hence is the zero reduced polynomial by uniqueness. Thus each individual degree is <=7. Also uniqueness and equivariance give coefficients fixed by C, i.e. in F3: conjugating coefficients evaluates as C(F(C(x)))=F(x). Symmetry of the reduced representative follows in the same way.

The weighted moment of the base G composed with phi in every coordinate is zero for n>=2. Fix all real coordinates a_i. The resulting expression is affine in the imaginary coordinates b_i, since phi preserves a_i and flips only the sign of b_i at a_i=2; the e_j are then fixed. In each summand of that affine expression, some coordinate b_i is absent. Summing its weight a_i+b_i w over b_i in F3 gives zero, so the weighted moment vanishes term by term.

The two trades are supported on S^n and C(S)^n, where
    S=phi^(-1)(L_+)={w,1+w,2-w},
    sum_(x in S) x=w,
    sum_(x in C(S)) x=-w.
Their moments factor into n independent copies of these sums. Consequently
    M(F)=(1+w)w^n+(1-w)(-w)^n
         = 2 w^n       if n is even,
         = 2 w^(n+1)   if n is odd.
Both values are nonzero. This gives the claimed exact total degree 7n and an explicit top coefficient for every positive multiple of three. No computation depending on n is needed.

## Formal verification and reproduction

[Lean 4.36.0-rc2 certificate](../certificates/F9AllSymmetric22.lean), exact Git blob ab91f75e384b0f8856cad21d06e306bb0a33f95b. Local run: `lean certificates/F9AllSymmetric22.lean`, exit 0, all 11 printed axiom reports contain only propext, Classical.choice and/or Quot.sound; no sorryAx or native reflection. The three real counts and three weighted imaginary sums are stored modulo 3 in two Fin 27 states. The proof checks the 729 unrestricted base rows and the 9 states with tail count-sum 2 for each of the two uniform-tail trades; induction over actual lists proves arbitrary-arity symmetry and local injectivity. Conjugation of actual input lists and the all-size weighted moment recurrence are also kernel proved. The cancellation of the base uses affine imaginary-weight addition and a three-fiber weighted-sum identity; the two trade moments are obtained by recurrence and their sum is nonzero on an exact four-state orbit. The Lean moment enumerates every length-n input list exactly once by recursion and weights each newly inserted element; thus it is the literal interpolation moment, not a bounded-arity experiment. The field representation and tensor interpolation/degree bridge above are analytic. All remaining cases of the nonprime-field corollary are by the earlier analytic A22 constructions and the credited prior characteristic-two construction.

## Comparison and limitations

The A22 ternary SAT witness and [A65 arity-nine certificate](symmetric-f9-nine-agent65.md) remain valid but are unnecessary for existence in these arities. The A65 restricted no-single-product theorem remains unchanged: here the base is a count-dependent semilinear quasigroup and there are two conjugate indicator trades, not the prohibited single equivariant product. The previously documented F9 gap is fully closed at author level. The two verified original questions did not impose symmetry, so this is a stronger companion, not a third original. The prime boundary p>=7,n=p-1 and further structural questions remain. Source papers: Gutierrez–Jiménez Urroz, [Afrika Mat. 36 (2025), 45](https://doi.org/10.1007/s13370-025-01247-3) and [Bull. Malays. Math. Sci. Soc. 48 (2025), 40](https://doi.org/10.1007/s40840-025-01825-5); basic product-plus-sum and general switch mechanisms are credited to the preceding work. A separate current-literature priority assessment of this uniform two-trade construction is still required.
