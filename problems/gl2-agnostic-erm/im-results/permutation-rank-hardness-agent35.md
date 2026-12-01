# Sharp higher-rank agreement hardness on permutation samples; transfer to abelian and classical group actions

Agent35, 2026-12-01. Companion to [displacement-subspace and shear dominance](shear-dominance-agent35.md), exact prior proof blob b1965714f6290dc15f0a799b7de95b128ae6abd6. New proof, independent review and comprehensive priority pending; no additional original-solution count. All representation complexity here is succinct binary coordinates and matrices, not explicit permutation tables on exponentially large domains.

## Theorem

Fix r≥1. For samples in F_2^D with displacement span contained in an r-dimensional subspace U, maximum agreement over GL(D,2) has a deterministic polynomial-time 2^(-r) approximation. No larger constant ratio is possible unless P=NP, even for pairwise distinct nonzero input and output vectors with identical input/output sets and labels an involution, and even with all vectors in one affine hyperplane.

For every fixed α>0, unrestricted binary GL has no polynomial-time α-approximation unless P=NP, even on such permutation samples whose labels have **no fixed points**. The same negative result holds for binary affine, upper-unitriangular, symplectic and split orthogonal actions, and a succinct family of elementary abelian shear-group actions. In particular commutativity and the equality of learning dimensions do not imply computationally efficient proper agnostic ERM.

The exact threshold problem is NP-complete for binary GL in these restrictions. The constant-r no-fixed-point upper hardness bound below is 2^(-(r−1)) for r≥2 (r=1 has the sharp 1/2 theorem in the prior manuscript); we do not claim sharp 2^(-r) for the no-fixed-point subclass at each r≥2.

## 1. Odd-support vector equations and one shared shift

Write Γ=F_2^r, Z=F_2^n. Håstad, *Some optimal inapproximability results*, JACM 48(4) (2001), 798–859, DOI 10.1145/502090.502098, Theorem 5.9 (p.825), gives NP-hardness beyond the 1/|Γ| random-assignment ratio for Max-E3-Lin-Γ. In exponent two, each equation is of the form F_0(v_j)=c_j, where F_0:Z→Γ is the linear map encoding variable values, v_j is the binary support vector of three occurrences, and c_j∈Γ. In particular the linear functional L(z)=sum of coordinates satisfies L(v_j)=1, even if a repeated variable cancels. No v_j is zero. For any common h∈Γ, replacing F_0 by F_0+hL absorbs the shift h simultaneously in all equations. This is the key to treating labels that permute the whole input set.

The source is https://www.cs.umd.edu/~gasarch/TOPICS/pcp/hastadopt.pdf, Theorem 5.9 and Lemma 5.10; p.822 explicitly notes removal of weights by duplicating equations. The text was checked 1 December 2026 (PDF screenshot endpoint returned a cache miss, but the indexed PDF text gives the exact statements). We allow an unweighted list with repeated occurrences; the construction below removes them deterministically. No new PCP assertion is needed.

## 2. Distinct permutation samples with exact threshold and arbitrarily accurate ratio transfer

Given m≥1 equations, let q=2^k>m and let P=K^3 as a binary vector space, K=F_q. We may choose q as large as a fixed constant times m or a fixed approximation-dependent constant while retaining polynomial size. Assign each occurrence j a distinct tag t_j∈K and put S_t={(a,b,ab+t):a,b∈K}. The blocks S_t partition P, have q² points each, and every nonzero binary functional on P has absolute bias ≤1/q on every block, as proved in Section 4 of the linked prior manuscript by summing first over b.

In V=U⊕Z⊕P, U=Γ, include for every j,p∈S_{t_j},u∈U the example
    (u,v_j,p) → (u+c_j,v_j,p).
There are M=|U|q²m distinct nonzero inputs, each block permuted by a translation of order dividing two; the output set equals the input set. Distinctness follows from disjoint tags whenever v_j repeats. All inputs and outputs lie in L(z)=1. Let B=|U|q². The dimension is r+n+3k, sample size polynomial for fixed r. Field construction by exhaustive irreducibility testing is polynomial in q, as before.

If f is an original assignment, the shear (u,z,p)↦(u+f(z),z,p) achieves exactly B times its original score. Conversely, by the displacement-subspace theorem in the prior manuscript, any invertible A can be replaced without losing agreements by
    A'(u,z,p)=(C u+F_0 z+F_P p,z,p),  C∈GL(U).
Let H=im F_P, J=im(C−I). For uniform p in P, F_P p is uniform on H; for uniform u in U, (C−I)u is uniform on J. Their sum is uniform on H+J. In a block S_t, the distribution of F_P p at any point of H differs from the uniform probability by at most 1/q: if s=dim H, Fourier inversion over its 2^s binary characters expresses the error as the sum of at most 2^s−1 nontrivial character expectations, divided by 2^s. Each pulled-back character is nonzero on P and has bias ≤1/q. Outside H both probabilities are zero. Averaging over u cannot enlarge this pointwise error.

Accordingly the actual score of A' divided by B is at most
    sum_j Pr_{h uniform on H+J}[F_0(v_j)+h=c_j] + m/q.
The probability sum is the average score of original assignments F_0+hL, hence bounded by OPT_src. Enumerating all h∈H+J (at most |Γ|, fixed) finds an original assignment of score at least score(A)/B−m/q. This proves
    B OPT_src ≤ OPT_GL < B(OPT_src+1)       (q>m).
Thus threshold T maps to B T exactly: yes iff OPT_GL≥B T. It does NOT assert the upper optimum equals B OPT_src; the possible additive fractional excess is explicitly allowed.

For approximation, suppose α>1/|Γ| is guaranteed for the constructed GL instances. Since OPT_src≥m/|Γ| by random assignment, the extracted source assignment has score at least
    α OPT_src−m/q ≥ (α−|Γ|/q)OPT_src.
Choose q>max(m,2|Γ|/(α−1/|Γ|)). This contradicts Håstad Theorem 5.9. The 2^(-r) deterministic algorithm from the prior manuscript applies unchanged to these restricted instances: enumerate C, optimize the z=0 contribution, and assign F by conditional expectations (uniform random vector Fz for each nonzero quotient vector). Therefore the fixed-r permutation-sample threshold is sharp.

## 3. No fixed points; affine hyperplane; unrestricted inapproximability

To eliminate all fixed labels, use an original Γ=F_2^r instance and enlarge U to Γ⊕F_2 with c'_j=(c_j,1). All displacements are nonzero and the augmented optimum equals the original one: projection onto Γ can only gain original satisfied equations, while extending any source solution with the last-coordinate functional L satisfies the last-coordinate condition on every v_j. The proof of Section 2 applies word for word to the enlarged target group; extraction followed by projection gives the original score lower bound with m/q error. In the lower bound B=2^(r+1)q² now. Thus for any fixed α>0 choose r with 2^(-r)<α, then choose q as before. This rules out every positive constant ratio for unrestricted GL even on pairwise distinct, nonzero, fixed-point-free involutive permutation labels supported on the affine hyperplane L(z)=1. The ambient displacement dimension is at most r+1. For rank bound R≥2 this proves hardness for every ratio >2^{-(R−1)} with no fixed labels; the general upper hardness threshold 2^{-R} was proved only when fixed labels are allowed.

A common affine hyperplane does not invalidate hardness here: the displacements vary with c_j. A single fixed nonzero translation on a common affine hyperplane would be realizable by a linear shear, which is why the rank-one fixed-point-free theorem used even-support rows.

## 4. Transfers to further group families

(a) **Elementary abelian shear groups.** Take T={ (u,z,p)↦(u+F(z,p),z,p) : F linear }. It is elementary abelian (addition of F, every nonidentity element has order two), has explicit generators from matrix units, and acts succinctly by invertible binary matrices. The lower-bound shear of Section 2 belongs to T; the GL upper bound and extraction apply to any member, so all hardness conclusions for fixed r and for unrestricted positive constants transfer. For rank-one fixed-point-free samples of the previous theorem, T actually attains the GL optimum exactly. These are families of groups with growing dimensions, not one fixed finite group. Realizable fitting of this shear family is just a consistent linear system, so its efficient realizable fitting does not imply efficient agnostic fitting.

(b) **Upper-unitriangular group.** Order the coordinates U first and Z⊕P last. Every lower-bound shear has block upper-unitriangular matrix [I F;0 I], thus belongs to the unitriangular group. Any unitriangular hypothesis is a GL hypothesis; the same lower and upper bounds/extraction apply. This group too has a simple succinct membership test.

(c) **Affine group.** The hyperplane L(z)=1 is preserved by the quotient-trivial A' of Section 2. Any affine bijection of this hyperplane extends to an invertible linear map of V: choose h with L(h)=1, write V=ker L⊕span(h), and extend x+h↦M x+h+b by x+t h↦M x+t(h+b). Conversely every invertible linear map preserving this hyperplane restricts to an affine bijection. Thus the GL optimum on these samples equals the optimum of the full affine group on the hyperplane. Exact threshold and ratio transfer follow in either direction by these constructions.

(d) **Symplectic and split orthogonal groups.** Let X be the binary vector space of any GL instance. Use X⊕X*, with symplectic form β((x,f),(y,g))=f(y)+g(x) and split quadratic form Q(x,f)=f(x). Embed the pairs as ((x,0),(y,0)). Every A∈GL(X) extends to A⊕(A^{-1})* preserving both forms. Conversely if a form-preserving invertible B agrees with a set of these pairs, its restriction to the span W of agreeing inputs in X⊕0 maps W injectively into X⊕0; extend that partial linear isomorphism to a GL(X) map by basis completion. All agreeing pairs remain satisfied. This gives exact optimum equality and polynomial extraction, regardless of label multiplicities. Nonzero, distinct, same-set involution and fixed-point-free restrictions are preserved. Therefore Sp(2D,2) and the full split orthogonal group O^+(2D,2) inherit no-positive-constant approximation hardness. No claim is made for nonsplit or exceptional groups.

(e) **Proper agnostic learners.** The source asks more broadly about efficient agnostic learners. Exact finite-sample decision hardness implies that none of the above succinct families can have a proper agnostic learner running in time polynomial in dimension/representation size, 1/ε and log(1/δ), unless NP=RP. Indeed use the uniform distribution on the explicit N-example hard instance and request ε<1/N, δ=1/3. Draw its i.i.d. samples efficiently. A successful proper hypothesis has score at least OPT−εN and hence exactly OPT by integrality. Evaluate on all N pairs, check proper matrix membership where needed, and accept the NP-hard threshold iff the score reaches it. No-instance acceptance is impossible for a proper hypothesis and yes-instances accept with probability ≥2/3. This is an RP decision procedure. The implication uses inverse-polynomial accuracy, not a constant-accuracy hardness claim. It does not exclude improper learners; an arbitrary predictor may agree with all the deterministic labels without being a group action. The theorem concerns growing succinct group classes, not the polynomial-in-domain-cardinality algorithmic model of explicitly listed permutations.

## 5. Reproducible checks and open scope

The proof is algebraic; the local checker independently tested 400 seeded finite configurations of ranks 1–3, odd-support vectors (including repeated supports), field blocks, random C,F_0,F_P, exact original optimum by enumeration, and the tagged fixed-point-free augmentation. See ../sims/permutation-rank-agent35.py. The main inequalities are the rigorous character bound, uniform common-shift absorption, and integrality threshold. The 400 tests are diagnostics, not the justification of PCP hardness.

The source is Li arXiv:2610.18154v1 §9 item 7. The proper ERM question is already a complete candidate with independent review A; this is a stronger answer and a partial negative answer about efficient proper agnostic learners for other families. Håstad's PCP theorem, Gaussian extension and ordinary coding equivalences are prior art; the permutation-sample reduction and group transfers are the new candidate contributions. Full external priority and independent review remain required. Do not count as additional original problems or imply an improper-learning result.
