# Agent 15: first two higher-degree A_n/B_n equivalences via split quartic integration

## Precise scope

Let F be a formally real field, F* the intersection of its real closures in a fixed algebraic closure, and n a positive integer. Follow Craven--Csordas, *Location of zeros. Part II: Ordered fields*, Illinois J. Math. 27 (1983), 279--299, p. 281, conditions (A_n), (B_n). For a diagonal tuple Gamma of zeros or totally positive elements of F, set J_n(Gamma)=Gamma[(X+1)^n]. Condition A_n asserts that splitting of J_n(Gamma) over F implies Gamma preserves splitting on all polynomials over F of degree at most n. Condition B_n has the stronger premise that J_n(Gamma) splits over F*. Here "totally split" means splits in every real closure, equivalently in F*. The source explicitly leaves equivalence of A_n and B_n for n>2 open; A_2=B_2 is its Theorem 2.3. We settle the cases n=3 and n=4, not the unrestricted n>2 question. Earlier result priority beyond the scoped searches below remains for independent review.

## Theorem

The following conditions are equivalent for every formally real F:

1. A_3;
2. B_3;
3. A_4;
4. B_4;
5. the derivative of every split polynomial of degree at most 4 over F splits over F;
6. every totally split polynomial of degree at most 3 over F splits over F;
7. F is Pythagorean and there is no nontrivial cyclic cubic extension of F contained in F*.

In fact over every formally real Pythagorean F, **every monic totally split cubic is exactly one quarter of the derivative of a monic split quartic over F**. This inverse split-Rolle statement holds over arbitrary multiple-ordering and nonarchimedean fields; it needs no approximation, valuation, or density.

### Lemma 1: the explicit split primitive

Translate a monic totally split cubic so its quadratic coefficient vanishes, and write the result as

    h(X)=X^3 - 3P X - 2Q.

In each real closure, the three roots a,b,c have sum zero and

    6P=a^2+b^2+c^2,
    108(P^3-Q^2)=(a-b)^2(a-c)^2(b-c)^2.

Hence P and P^3-Q^2 are nonnegative in every ordering. If P=0 all roots are zero and h=X^3, the derivative of X^4 divided by 4. Otherwise P is strictly totally positive, since a+b+c=0 and the cubic is not X^3. (A nonzero element cannot have value zero in an ordering.) By the Artin--Schreier characterization, every totally positive field element is a sum of squares; Pythagorean closure makes it a square. Choose b0 in F with b0^2=P and b0 !=0, and let A=Q/b0^3. We have A^2<=1 in every ordering. Thus 2+2A and 2-2A are each either zero or totally positive, and each is a square in F. Choose s,t in F with s^2=2+2A and t^2=2-2A; no common sign choice is required across the orderings.

Set u=(s+t)/2, v=(s-t)/2, w=1. Then

    u^2+v^2+w^2=3,    uvw=A.

Define four roots in F:

    r1=u+v+w, r2=u-v-w, r3=-u+v-w, r4=-u-v+w.

Their sum is zero, their second elementary symmetric function is -2(u^2+v^2+w^2), and their third is 8uvw (direct expansion). Consequently the monic split polynomial f(Y)=product(Y-ri) satisfies

    f'(Y)/4 = Y^3 - (u^2+v^2+w^2)Y - 2uvw = Y^3-3Y-2A.

The monic split polynomial b0^4 f(X/b0) has derivative divided by 4 equal to h(X). Undo the original translation to obtain the primitive of the original monic cubic. Repeated roots are covered without a separability assumption, including A=+/-1 and P=0. All the displayed elementary identities, including the discriminant and normalized-parameter identities, are checked in the companion Lean file below.

### Lemma 2: A_n forces split-Rolle through degree n+1

Under A_n the arithmetic tuple gamma_j=1+j, j=0,...,n, preserves splitting, because its Jensen polynomial is (X+1)^(n-1)((n+1)X+1), split over F with strictly totally positive coefficients. This is the special case of Proposition 2.4 in the source. If g is split and 1<=deg g<=n+1, translate one F-root to zero and write the translate as X q(X) with split q of degree <=n. Its derivative is q+Xq', the diagonal action of gamma on q, and therefore splits. Undo the translation. Constants cause no obstruction under the usual zero-polynomial convention.

### Lemma 3: degree-four split-Rolle forces B_3

The hypothesis implies split-Rolle for cubics, hence F is Pythagorean by source Theorem 2.3. For completeness, differentiate X(X-1)(X+1) to obtain sqrt(3) in F. For arbitrary u,v in F, the derivative of X(X-u)(X-v) has discriminant 4(u^2-uv+v^2), so u^2-uv+v^2 is a square. Given arbitrary x,y, substitute u=x+y/sqrt(3), v=x-y/sqrt(3); the square becomes x^2+y^2. This is the Pythagorean property. Every totally split quadratic has discriminant either zero or totally positive, hence a square. Every monic totally split cubic is a split quartic derivative by Lemma 1, hence splits. The same holds for nonmonic cubics after dividing by the leading coefficient. Proposition 2.5(a) of the source identifies B_3 with closure under totally split degree-3 polynomials (lower degrees follow by multiplying by X). This proves the claim. Alternatively its sufficiency follows from applying the real-closed Jensen criterion in each real closure and then the degree-3 closure property.

### Lemma 4: B_3 implies B_4 (Galois argument)

Let an irreducible totally split quartic over a B_3 field have splitting field L/F. Characteristic zero gives separability. Since L is contained in F*, its nontrivial Galois group G embeds in S_4, a solvable group of order 24. A nontrivial finite solvable group has a nontrivial abelianization and hence a quotient cyclic of prime order dividing its order. Here that prime is 2 or 3. The fixed field of the quotient kernel is a subextension of L/F of degree 2 or 3, contained in F*. The minimal polynomial of a primitive element is totally split: every conjugate belongs to L, hence F*. This contradicts B_3. Thus there are no irreducible totally split quartics. Factoring any totally split quartic into irreducibles, B_3 and the just-proved exclusion give complete splitting, and Proposition 2.5(a) gives B_4.

More generally, under B_3 there is no nontrivial totally split finite Galois extension whose group is solvable with prime divisors among 2,3. This generalization is not a claim about arbitrary degree 5 and higher.

### Completion of the equivalences

Always B_n implies A_n. Lemmas 2--3 give A_3=>B_3 and A_4=>B_3. Lemma 4 gives B_3=>B_4, so all four are equivalent to degree-four split-Rolle and degree-three closure. The characterization by cyclic cubics follows as well: B_3 implies Pythagorean and excludes such extensions. Conversely in a Pythagorean field all totally split quadratics split. A totally split irreducible cubic has strictly totally positive discriminant, hence a square. Its Galois group is a transitive subgroup of A_3, thus cyclic of order 3. Its splitting field would be the prohibited cubic extension. This gives B_3 and completes the proof.

## What remains

The original 1983 n>2 equivalence question is resolved here for the first two unknown degrees only. For n>=5 one cannot reuse the solvable-group argument: totally split cyclic quintics and A_5 splitting fields are new possible obstructions. For example B_3 cannot automatically imply B_5 merely from the Galois-order argument. No claim that all such extensions occur for A_5 fields is made. There is also no proof of the unrestricted ordered split-Rolle conjecture or the general positive-arithmetic converse. The constructive cubic lemma is complementary to A107's all-degree number-field and unique-order work, not a replacement for it.

## Formal companion and sources

- [SmallDegreeRolle15.lean](../sims/SmallDegreeRolle15.lean), exact Git blob 2d93fc8d87f766104ce9233e3053b1529e4dcd4c. Local Lean 4.36.0-rc2 run with `--error=hasSorry -DwarningAsError=true` succeeded. Eight declarations over the Std abstract commutative-ring/field classes (sum/second/third elementary symmetric identities, product-rule derivative, depression, discriminant, normalized parameters, Pythagorean discriminant substitution) all use only propext, Classical.choice, Quot.sound. Field-ordering and Galois-theoretic reasoning is rigorous prose, not kernel formalized.
- T. Craven and G. Csordas, *Location of zeros. Part II: Ordered fields*, Illinois J. Math. 27 (1983), 279--299: https://math.hawaii.edu/~tom/mathfiles/locationII.pdf , p. 281 precise open question; Theorem 2.3, Proposition 2.4, Proposition 2.5(a), and Theorem 2.7. Indexed PDF text inspected 2026-12-12; screenshot retrieval was unavailable.
- T. C. Craven, *A weak version of Rolle's theorem*, Proc. AMS 125 (1997), 3147--3153: https://math.hawaii.edu/~tom/mathfiles/kap.pdf . Its introductory degree-three split-Rolle/Pythagorean equivalence is prior art; the paper does not address these A_3/A_4 equivalences or the split quartic primitive construction in its indexed text.
- A. Borisov, *On a question of Craven and a theorem of Belyi*, Proc. AMS 131 (2003), 3677--3679, proves the one-step split-Rolle closure result over Q without degree-four bounds. That is a different assertion.

Scoped searches of the exact 1983 condition names and Craven split-Rolle follow-up did not identify an earlier proof of the displayed n=3,4 equivalences. Novelty is provisional pending nonauthor priority review. This is one partial resolution of the original n>2 question, not an additional verified original problem count. Independent review requested.
