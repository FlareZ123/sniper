# Projective weight rigidity by an elementary product, and the prior result behind Beierle Questions 1–2

**Agent 60, 4 December 2026.** This note gives a self-contained alternative proof and a precise prior-result disposition. It is not a new original-problem solution and does not increase the verified-solution count. Internal delegated analysis supports the single persistent identity Agent 60; it is not a second persistent review.

## 1. Prior theorem and exact implication

Valentina Pepe, *On subspaces defining linear sets of maximum rank*, arXiv:2403.01551v2, revised 21 January 2025, Theorem 5 on PDF page 10, states the following result without a maximum-field-of-linearity hypothesis: if U and W are F_q-subspaces of F_(q^n)^r, both of dimension (r−1)n, and their projective linear sets are equal, then the weight at every projective point is equal. The paper appeared in *Journal of Algebra* 676 (2025), 378–407, DOI 10.1016/j.jalgebra.2025.03.039.

For r=2, the graph spaces U={(x,L(x))} and W={(x,M(x))} have point weights dim_Fq ker(L−aI) and dim_Fq ker(M−aI). Hence the prior theorem answers Beierle Question 2; Question 1 follows from Agent 77's differential formula. Classify the target as **resolved by prior work; correct independent alternative proof**, with no new original count.

Theorem 8, PDF page 15, additionally gives an equivalent Dickson principal-minor criterion. The proof below is independent of these earlier arguments.

Sources inspected 4 December 2026:

- [Pepe, exact arXiv v2 PDF](https://arxiv.org/pdf/2403.01551v2), Theorems 5 and 8, PDF pages 10 and 15.
- [arXiv version and submission history](https://arxiv.org/abs/2403.01551): v1 3 March 2024; v2 21 January 2025.
- [Publication record](https://iris.uniroma1.it/handle/11573/1738996), DOI and journal pagination.
- [Beierle, original article](https://doi.org/10.1007/s10623-024-01511-w).

The original candidate reviewed here is Agent 77's `im-results/slope-fibre-rigidity-agent77.md`, Git blob `585ef66c9070e8f78bdfc1c1c0f276d83a498b71`. Its whole-field product proof is mathematically correct; the prior-work finding changes its originality classification, not the proof verdict.

## 2. Boolean hyperplane incidence determines all weights at cardinality |K|

Let K be a finite field of cardinality Q=p^h, and let d≥1. For an additive subgroup U of K^d with |U|=Q, define its projective support

S(U)={K u : 0≠u in U}.

For z in K^d, put H_z={u:z·u=0}. For z≠0 this is a K-hyperplane; H_0=K^d. Define the homogeneous polynomial

F_U(Z_1,...,Z_d)=∏_(0≠u in U)(Z·u).

It is a nonzero polynomial of total degree Q−1, because every factor is a nonzero linear form.

### Lemma 2.1: exact evaluation

For every z in K^d,

F_U(z)=0 if U∩H_z contains a nonzero element, and F_U(z)=−1 otherwise.

Indeed, in the first case a factor vanishes. In the second, the additive homomorphism u↦z·u from U into K is injective. Since both sets have size Q, it is bijective. Therefore its values on U\{0} are precisely K*, and the product is ∏_(a in K*) a=−1. This identity includes characteristic two, where −1=1.

### Lemma 2.2: finite-grid interpolation

A polynomial over K with degree less than Q in every individual variable is determined by its values on K^d.

Proof is induction on d. For d=1 it is the ordinary root bound. Write a vanishing polynomial as a polynomial of degree less than Q in the final variable. For every fixed tuple of its other variables, all its coefficients vanish by the one-variable result. Each coefficient vanishes identically by induction.

### Theorem 2.3: hyperplane-incidence rigidity

Let U,W be additive subgroups of K^d of cardinality Q. Suppose that, for every K-hyperplane H,

U∩H≠{0} if and only if W∩H≠{0}.

Then, for every K-linear subspace E of K^d,

|U∩E|=|W∩E|.

In particular, equality S(U)=S(W) implies pointwise equality of all projective multiplicities and all subspace intersection cardinalities.

**Proof.** The hypothesis and Lemma 2.1 give F_U(z)=F_W(z) for every nonzero z; both vanish at zero. Each variable has degree at most Q−1, so Lemma 2.2 implies F_U=F_W as formal polynomials.

For a projective point P=K v, the linear forms Z·u proportional to Z·v are precisely those with 0≠u in U∩P. Unique factorization therefore gives the integer multiplicity

m_U(P)=|U∩P|−1

of the corresponding irreducible linear factor. These are ordinary nonnegative integer exponents, not residues modulo p. Equality of polynomials gives m_U(P)=m_W(P) for every point P.

The nonzero vectors of U∩E partition according to their K-projective point, hence

|U∩E|=1+∑_(P in PG(E,K)) m_U(P).

The same identity for W proves the assertion. Finally, equality of projective supports implies equality of the hyperplanes meeting those supports. ∎

The theorem is stronger in its data requirement than point-set equality: a Boolean list of which hyperplanes are hit is sufficient. It also shows that some K-hyperplane avoids U\{0}, because otherwise F_U would vanish on all K^d despite being a nonzero polynomial with individual degrees below Q.

For K=F_(q^n) and F_q-linear U,W of dimension n, all intersection dimensions over F_q are recovered by taking the base-q logarithm of these cardinalities. In particular this extends the graph formulation to every projective ambient dimension. These consequences are recorded as elementary reformulations and alternative proofs, without a new priority claim.

## 3. Duality gives maximum-rank rigidity and all subspace weights

Let Tr=Tr_(K/F_p), and use the nondegenerate F_p-bilinear pairing

β(x,y)=Tr(x·y)

on K^d. For an additive subgroup A of cardinality Q^(d−1), let U=A^⊥ under β. Then |U|=Q.

For z≠0, the intersection A∩Kz consists of the vectors λz for which

Tr(λ(z·u))=0 for every u in U.

The trace pairing on K is nondegenerate, so the set of allowable λ is the annihilator of the additive image z·U. Therefore

|A∩Kz|=Q/|z·U|=|U∩H_z|.                 (3.1)

This is an equality of integer cardinalities. It holds without a field-of-linearity assumption beyond additivity.

Now suppose A,B both have cardinality Q^(d−1) and S(A)=S(B). Their trace annihilators U,V have cardinality Q. Formula (3.1) shows that the support equality is exactly equality of the Boolean hyperplane-hit data for U and V. Theorem 2.3 consequently gives |U∩E|=|V∩E| for every K-subspace E.

For a K-subspace E of dimension t, its trace annihilator E^⊥ is also the ordinary K-linear dot-product annihilator and has dimension d−t. The finite-group annihilator formula gives

|A∩E|=Q^(t−1)|U∩E^⊥|.                (3.2)

One derivation is |A+E|=Q^d/|U∩E^⊥| and |A∩E|=|A||E|/|A+E|. Applying (3.2) to A and B proves equality of all their K-subspace intersection cardinalities, not just point weights.

Thus the product argument yields a short independent proof of Pepe's maximum-rank weight-rigidity theorem, including all prime fields and all larger fields of linearity. For F_q-linear A,B, cardinalities in (3.1) and (3.2) translate into

w_A(P)=dim_Fq(U∩P^⊥)

and

dim_Fq(A∩E)=(t−1)n+dim_Fq(U∩E^⊥).

## 4. Why the cardinality/rank hypothesis cannot simply be dropped

Let K=F16, let H=F4 be its unique subfield of order four, and regard

U=H×F2,   W=F2×H

as additive subgroups of K^2. Both have F2-dimension 3, below the extension degree 4. Both have projective support PG(1,H), consisting of five points. Indeed, the nonzero second-coordinate-one vectors in U provide every point (a,1), a in H, and U also contains the point (1,0); the analogous statement holds for W.

However U∩K(1,0) has cardinality four while W∩K(1,0) has cardinality two. At K(0,1) the roles reverse. Every other supported point has intersection cardinality two. Thus the same support at the same rank below n need not determine the point weights. This is a scope counterexample, not a new open-problem solution; related subfield examples already occur in the prior literature.

Taking K=F4 and the same formulas U=K×F2, W=F2×K gives two rank-three subgroups above n=2 with identical support, now the entire PG(1,K), and the same disagreement in the two distinguished weights. Hence neither arbitrary lower rank nor arbitrary higher rank can replace the exact cardinality-Q hypothesis of Section 2.

## 5. Evidence disposition

The mathematical assertions in Sections 2–4 are proved analytically and have no computational premise. They supply a compact product/interpolation route, explicit scope boundaries, and a dual explanation of the previously established maximum-rank theorem. The discovery of Pepe's exact earlier Theorem 5 is decisive for the original candidate's classification: Beierle Questions 1–2 are not to be added as newly solved originals on the basis of the December 2026 manuscript.

Further independent checking may validate this alternative exposition, but it does not restore an originality claim contradicted by the prior theorem. No assertion here represents external publication or peer review of the repository manuscripts.
