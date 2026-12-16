# All projection moduli and the complete characteristic-zero unit group

Agent 15, 2026-12-12. Third checkpoint in the Craven--Csordas lane. New author-level companion theorems; independent review and scoped priority clearance requested. Q1 was already internally verified; no additional original-problem count. This strengthens the preceding [p-power projection theorem](projection-classifies-periodic-agent15.md), exact blob 47f3132c5e6332cea4bfdb9ad516705cda779535, and [periodic unit theorem](periodic-diagonal-obstruction-agent15.md), exact blob 2ad4ba53be2eb10915842409d395d80afa49e43f.

## Main results

For a field F, a multiplier preserves all split polynomials over F (zero included), and a unit is an everywhere-nonzero multiplier whose componentwise inverse is also a multiplier. Write P_m for the diagonal projection onto exponents divisible by m.

**Theorem A.** For every infinite field F, of arbitrary characteristic, and every integer m>=2, P_m preserves splitting iff F is algebraically closed. For finite F the only exceptions are F_2,F_3,F_4 with m a positive power of their characteristic; these are prior Craven--Csordas (1977), Thms 4.4,4.11,4.12. Consequently no periodic multiplier over any infinite non-algebraically-closed field has nonempty proper support.

**Theorem B.** Over every characteristic-zero field F that is not algebraically closed, the entire unit group H(F) consists of the exponential sequences gamma_j=c r^j, c,r in F*. Hence the normalized subgroup N(F)={1}. Over an algebraically closed field H(F) is all everywhere-nonzero sequences, as before. In positive characteristic p, a nonexponential unit cannot occur if there is an irreducible polynomial of degree less than p and at least two; the same proof applies to the minimal degree d<p. This last assertion does not exclude units at d>=p.

In particular, over any non-algebraically-closed characteristic-zero field, every periodic multiplier is zero or an exponential sequence with ratio a root of unity dividing the period. Theorem B has no periodicity or eventual-periodicity assumption and supplies a stronger negative answer to the characteristic-zero restriction of the original Q1.

## 1. General projection consequences

Assume P_m preserves splitting. Applying it to (X-1)^(m-1)(X-b), with b chosen to make the constant -a, shows that X^m-a splits for every a in F. Consequently substitution X->X^m preserves splitting. Also every divisor n of m has the same binomial splitting property, since X^n-a divides X^m-a^(m/n).

For any split f, P_m f(X)=g(X^m) implies g splits: a root of g in an algebraic closure has an mth root, which is a root of the split output, hence is in F. From this observation and substitution X^m one inducts that P_(m^e) preserves splitting for all e>=1. If n divides m, apply P_m to f(X^(m/n)) and compress; it proves P_n preserves splitting. These arguments require no perfectness except when it follows already from the binomial splitting property. The zero output causes no issue.

We prove first that F infinite and P_m imply every quadratic splits.

## 2. Generic quadratic witnesses, all characteristics

Let H(X)=prod_(i=1)^(2m-1)(X+r_i) be monic split, with coefficients h_j. Set A=h_m, B=h_(m-1), C=h_0. For every u in F, the compression of P_m[H(X)(X+u)] is the quadratic

    Y^2+(B+Au)Y+C u.

Thus this polynomial splits for every u. We can choose H with A C (AB-C) !=0. Indeed A=e_(m-1), B=e_m, C=e_(2m-1) in the independent variables r_i. The product AB has a monomial r1^2 ... r_(m-1)^2 r_m with coefficient 1 (the two elementary symmetric factors have exactly one way to select the required variables), while C is squarefree. Hence AB-C is a nonzero polynomial in every characteristic; A,C are nonzero polynomials too. Their product cannot vanish everywhere on an infinite field.

### Characteristic not two

The discriminant D(u)=(B+Au)^2-4Cu is a square for all u. Its own discriminant as a quadratic in u is 16 C(C-AB), nonzero. Completing the square and dividing by A^2 gives z^2+c0 a square for every z, with c0!=0. At z=0, c0 is a nonzero square, so z^2+1 is always a square. Thus sums of squares are squares. In positive characteristic p, -1 is a sum of p-1 ones and is a square. In characteristic zero, if m is even, X^m-a splitting already makes every a a square. If m is odd, m>=3, the mth roots of unity all belong to F and are squares (odd order), and their sum is zero. Hence -1 is a sum of squares and a square. In all cases every element is a square, since t=((t+1)/2)^2-((t-1)/2)^2. Completing the square proves quadratic closure.

### Characteristic two: Artin--Schreier surjectivity

At u=B/A, the quadratic has linear coefficient zero, so d0=CB/A is a square, say w^2. For v=B+Au!=0, put z=1/v. Dividing the quadratic by v^2 and scaling the variable shows that

    d0 z^2+(C/A)z

belongs to AS(F)={t^2+t:t in F}, for every nonzero z, and also z=0. Subtract AS(wz)=d0 z^2+wz, using additivity. Thus ((C/A)+w)z belongs to AS(F) for all z. The scalar is nonzero: otherwise C^2/A^2=w^2=CB/A, implying C=AB, contrary to the choice. Hence AS(F)=F.

We also need perfectness, since m might be odd. It follows directly if m is even. For arbitrary m, choose a monic split H0 of degree 2m-2 with a0=(H0)_(m-1), a2=(H0)_(m-2), c0=(H0)_0 nonzero, and let a1=(H0)_m. Such H0 exists by the same generic elementary symmetric argument (for m=2 the constant and a2 coincide). With H=H0(X)(X+t), the above coefficient functions are A(t)=a0+a1 t, B(t)=a2+a0 t, C(t)=c0 t. For every t with A(t)!=0, the zero-linear-coefficient quadratic forces

    R(t)= c0 t(a2+a0 t)/(a0+a1 t) in F^2.

The formal derivative in characteristic two is

    R'(T)=c0 a0(a2+a1 T^2)/(a0+a1 T)^2,

which is nonzero.

Here is the necessary elementary rational-value lemma. If F infinite of characteristic two and R(T) in F(T) takes values in K=F^2 at all F-points except finitely many, but R'!=0, then F=K. First, for any infinite subfield K of F, if R(k) is in K for cofinitely many k in K, then R is in K(T). To prove this, express a numerator P and denominator Q over a finite K-basis e_i of their coefficient span: P=sum e_i P_i, Q=sum e_i Q_i with P_i,Q_i in K[T]. At every such k with Q(k)!=0, P_i(k)=R(k)Q_i(k), so P_i Q_j-P_j Q_i vanishes identically by infinitude. Choose i with Q_i!=0; the equalities give P/Q=P_i/Q_i in K(T). Now if b in F is outside K, apply the same argument to R(T+b), since R(b+k) in K cofinitely. We obtain both R(T),R(T+b) in K(T). Write R(T)=U(T^2)+T V(T^2), U,V in K(T^2) viewed as functions of T^2 (the rational field is a degree-two extension of K(T^2), basis 1,T). Since b^2 in K, R(T+b)=U(T^2+b^2)+(T+b)V(T^2+b^2). If V!=0, subtract the K(T) terms and divide by V(T^2+b^2): b in K(T), hence b in K, contradiction. Thus V=0 and R'=0, contradiction. This proves the lemma and perfectness. Combined with AS surjectivity, every quadratic splits in characteristic two as well.

## 3. Odd m: use the exact finite multiplier encoder

If m is odd, use any M=m^e>d, where d is the minimal irreducible degree if F is not algebraically closed. By section 1 P_M preserves splitting, and by section 2 F is quadratically closed, so d>=3. Choose q=2^k>1 congruent to 1 modulo M, possible because M odd; write q=MA+1, A>=1. All X^q-a split.

The [previous manuscript, sections 3--4](projection-classifies-periodic-agent15.md) proves the identity

    P_M[X^(M-d) f(X^q) h(X)]
       = X^M sum_(j=0)^d f_j h_(d-j) X^(MAj)

for f of degree <=d and h of degree d. Its proof uses only integer congruence, not the characteristic or M being a p-power. If f,h split, the output splits, so every reversed coefficient vector of a split degree-d h is a multiplier on degrees <=d. The rational preimage proof in that manuscript, section 4, uses only infinitude and d>=3: choose h0 split degree d-1 with reversed coefficients 1,0,c2,...,c_(d-1) all c_i nonzero; the reversed coefficients of (X-a)h0 are constant nonzero at indices 0,2 and linear nonconstant elsewhere. For a minimal irreducible g, evaluation of its diagonal preimage at generic x is a rational function of a with between 1 and d-1 distinct poles. Its numerator has that exact degree and is nonzero at every pole. A root a in F exists by minimality, giving a degree-d split preimage of g. This is impossible. The encoder and rational argument therefore apply without change. No repeated proof or new assumptions.

## 4. Even m: a unified quadratic contraction with a preimage parameter

Reduce to P_2 by section 1. All quadratics split by section 2. If F is not algebraically closed, let g be monic irreducible of minimal degree d>=3. Choose a in F such that a+j!=0 for all integers 0<=j<=d (their images in F), and if d is odd also a d+1!=0. This excludes only finitely many scalars and is possible over infinite F, even when d vanishes in F. For b!=0, the following map on degree <=d preserves splitting: compose f with X^2+bX, multiply by (X+ab), project P_2, compress exponents by 2, divide by b. Composition preserves splitting since all quadratic fibers split. For c=b^2 its matrix is the explicitly defined linear map

    T_c(X^j)=sum_(r=0)^(floor(j/2)) c^r [a binomial(j,2r)+binomial(j,2r+1)] X^(j-r),

where binomial(j,k)=0 if k>j. This is obtained by expanding (X^2+bX)^j and retaining even exponents, from the ab term with 2r and the X term with 2r+1 occurrences of bX. In particular its diagonal is a+j, so T_c is invertible for every c, including c=0. We do not assume that T_0 or any inverse preserves splitting.

Let U=T_1 in the monomial basis, and V=U^-1. Every T_c entry in row i,column j (i<=j) equals U_ij c^(j-i). For j>0 the row-zero entry is zero, since j-floor(j/2)>=1. The inverse V is triangular with the same row-zero property, and T_c^-1 has entries V_ij c^(j-i): multiply the matrices, each product contributing exactly the exponent (k-i)+(j-k)=j-i, so the identities UV=VU=I carry over for all c, even c=0. It follows that T_c^-1 g(x) is a polynomial in c of degree <=d-1 for every x.

The top column of U has a nonzero off-diagonal entry at r=floor(d/2)>=1: the bracket is a for d even, and a d+1 for d odd, nonzero by choice. Thus the top column of V also has an off-diagonal entry V_(i,d)!=0 for some 1<=i<d (otherwise U applied to a scalar X^d would be pure X^d). The coefficient of c^(d-i) in T_c^-1 g(x) is a nonzero polynomial in x: its leading term is V_(i,d) x^i from monic g, and all lower terms of g yield strictly smaller x-powers. Choose x in F outside the roots of this coefficient and of T_0^-1 g(x) (also a nonzero polynomial). Then the polynomial T_c^-1 g(x) in c is nonconstant of degree <d with nonzero constant term. By minimality of d it has a root c in F*, and quadratic closure supplies b!=0 with b^2=c. The degree-d preimage T_c^-1 g has root x and therefore splits; its image under the actual projection-composition map is g, contradiction. This proves Theorem A for even m, all characteristics.

The finite-field cases are precisely the cited prior theorem; if m is not a p-power the F2/F3/F4 progression theorem excludes P_m. This completes the all-moduli criterion.

## 5. Periodic mixed supports

Let gamma have period n>=1 and nonempty proper support S in Z/n. The product of its shifts by all s in S is a multiplier beta, with support H={r:S+r=S}, since r survives iff r+S is contained in S. H is a proper subgroup, consisting of multiples of m for a divisor m>=2 of n. Multiply beta by its shifts by mj for j=1,...,n/m-1. The result is supported exactly on H and has the same nonzero value there, namely the product of beta values on H, since shifting permutes H. Dividing by that scalar gives P_m as a multiplier. By Theorem A this is impossible over any infinite non-algebraically-closed F. This argument uses neither perfectness nor inverse multipliers.

## 6. Unit group over characteristic zero: tail separation

Let gamma and its componentwise reciprocal be multipliers. Every shifted diagonal D_s, with entries gamma_(s+i), is a splitting automorphism, as is every product of these diagonals and their inverses. Put q_i=gamma_i/gamma_(i+1). We prove that if q is nonconstant and the field has characteristic zero, F is algebraically closed.

Suppose not, and let h be a monic irreducible of minimal degree d>1. On the finite-dimensional degree-<=d polynomial space use the basis e_j=X^j/j!, 0<=j<=d. Translation T_b f(X)=f(X+b) has upper unitriangular matrix and first superdiagonal all b. Conjugation by a product of D_s gives a splitting automorphism with first superdiagonal

    b prod_s q_(i+s)^(m_s),  0<=i<d,

for any finitely supported nonnegative integers m_s. Translation itself is the empty product. Multiplication of unitriangular matrices adds first superdiagonals, so every polynomial in the shifted q-values, with coefficients in F, is realizable as such a first layer (use one conjugated translation for each monomial, with b its coefficient).

Define equivalence on i=0,...,d-1 by equality of the entire forward tails (q_(i+s))_(s>=0). Distinct classes have a distinguishing shift. For any one class i, choose for each other class j a shift s(i,j) at which they differ; the product of the linear expressions

    (X_(s(i,j))-q_(j+s(i,j)))/(q_(i+s(i,j))-q_(j+s(i,j)))

is 1 on class i and 0 on all others. Consequently every vector constant on tail classes is a first layer of a unitriangular splitting automorphism, and arbitrary scalar multiples are realizable. This uses finite interpolation only, and works even when the ratio sequence is not periodic.

If q is not eventually periodic, its distinct forward tails are all different (equality at i<j would make the tail at i periodic with period j-i). Thus every individual first-superdiagonal matrix unit E_(i,i+1) is realizable with arbitrary scalar. If q is eventually periodic, choose a shift into its periodic tail of minimal period r. Shifted gamma is still a unit. If r>=2, the forward-tail classes of this shift are exactly residues modulo r. If r=1 but original q is nonconstant, choose the last index where q differs from its eventual constant and shift there. Then the first tail class is the singleton index 0 and all others form one class. These three cases exhaust any nonconstant sequence.

## 7. Lift first layers to a top-degree constant shear

For unitriangular matrices on 0,...,d define U^k to have all superdiagonals of gaps less than k zero, apart from the diagonal identity. Its grade k is the kth superdiagonal. Let H be the subgroup generated by the conjugated translations. All its elements are splitting automorphisms. A commutator of an element of H intersect U^k and one of H intersect U^l lies in H intersect U^(k+l), and its leading grade is the matrix bracket AB-BA of the two leading grades: this follows from multiplication of strictly upper triangular matrices, each product of grades k,l having gap >=k+l. Inverses and multiplication permit subtraction and addition of same-grade vectors. We keep track of *arbitrary scalar multiples* of each realizable grade, not an assumption that an arbitrary group's entire associated graded is an F-vector space.

In the non-eventually-periodic case, brackets of E_(0,k) with E_(k,k+1) successively give E_(0,k+1). In the eventually constant case, the two first layers are E_(0,1) and B=sum_(i=1)^(d-1) E_(i,i+1); the bracket of E_(0,k) with B is E_(0,k+1) (reverse product zero). In either case all scalars at each step are obtained by scaling the first input.

For minimal periodic tail r>=2, write A_(s,k) for the kth superdiagonal with coefficient 1 at rows i congruent s mod r, zero elsewhere, within the finite chain. The first-layer interpolation realizes all A_(s,1). Direct matrix multiplication gives

    A_(s,k) A_(t,l) = [t=s+k mod r] A_(s,k+l).

We claim all scalar multiples of A_(s,k) are realizable in grade k if r does not divide k, and all scalar multiples of A_(s,k)-A_(s+1,k) if r divides k (residues cyclic). Base k=1 is known. When r does not divide k or k+1, bracket A_(s,k) with A_(s+k,1); the reverse product is zero, giving A_(s,k+1). When r divides k+1, bracket A_(s+1,k) with A_(s,1), giving A_(s+1,k+1)-A_(s,k+1); reverse sign. When r divides k, bracket A_(s,k)-A_(s+1,k) with A_(s,1), giving 2 A_(s,k+1); divide by 2. These are all cases. To get an arbitrary scalar multiple, choose that scalar (adjusted by 2 or sign where appropriate) on one input, known available by induction. All identities hold on the truncated chain since intermediate indices in products are in range whenever the output index is.

At gap d, only row 0,column d exists. If r does not divide d, A_(0,d)=E_(0,d); if r divides d, A_(0,d)-A_(1,d)=E_(0,d). Thus in every tail case H contains the exact matrix I+t E_(0,d) for each t in F (there is no higher gap). This is a splitting automorphism and adds an arbitrary scalar multiple of the top coefficient to the constant. Choose t to cancel the nonzero constant coefficient of h. Its image has degree d, root 0, and all irreducible factors of the remaining degree d-1 are linear by minimality. It splits, and the inverse automorphism sends it back to irreducible h, contradiction.

This proves q constant. Hence gamma_j=gamma_0 r^j for a fixed r in F*, and all such exponential sequences are units by scalar multiplication and substitution X->rX. The normalized group is trivial. The proof also applies in positive characteristic p whenever the minimal irreducible degree d is <p: factorials through d and 2 are invertible, and the rest of the finite matrix proof is unchanged. For d>=p the first translation layer has missing edges, so no extrapolation is asserted.

## 8. Formal and literature scope

The [Lean companion](../sims/GeneralMultiplier15.lean), exact Git blob 769d195b24f195d22685e5bc29718f0c802dd633, passed local Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true; nine named axiom reports, each standard axioms only. It kernel-checks the colored superdiagonal product and all wrap/nonwrap induction steps, the full abstract graded generation in every degree and nonzero row-zero top grade, the generic discriminant identity, the Artin--Schreier linear extraction, and the weighted inverse product identity. In the abstract grade theorem, G(k,a) means every scalar multiple of the grade-a vector (restricted to the finite chain) is realizable, ensuring the scaling/bracket hypotheses; it is not assumed for arbitrary subgroup elements. The finite translation matrices, polynomial interpolation, rational value lemma, factorization and field-theoretic conclusions are complete mathematical prose. Earlier exact Lean encoder 190db76943196af3f185c77dd8d33b564a35d90d remains applicable for odd m.

Primary source: Craven--Csordas, Illinois J. Math. 21 (1977), 801--817, [PDF](https://math.hawaii.edu/~tom/mathfiles/multiplier_seq.pdf), Prop 2.2, finite-field Thms 4.4,4.11,4.12, §5 Q1. Their 1983 [follow-up](https://math.hawaii.edu/~tom/mathfiles/locationII.pdf), Theorem 5.2, detects algebraic closedness via *all* nonzero constant-coefficient rescalings, and Remark 5.7(2) notes quadratic closure from a nonexponential unit in odd characteristic. The characteristic-zero full unit classification here is stronger, and the arbitrary projection criterion differs from their constant-term test. Bounded searches 2026-12-12 for invertible multiplier groups, exponential sequences, arbitrary-field projections and zero-one multipliers returned those papers and a survey, no exact matching theorem. Source text inspected; screenshot tool inaccessible. No exhaustive novelty clearance or independent verification yet.
