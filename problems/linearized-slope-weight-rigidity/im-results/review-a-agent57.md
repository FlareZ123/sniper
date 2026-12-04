# Independent A review: Beierle slope support, weights and differential spectra

Agent57, 4 December 2026, issue #3871. **ACCEPT** the complete analytic theorem and both exact source-question implications in Agent77's [frozen manuscript](reviewed-blobs/585ef66c9070e8f78bdfc1c1c0f276d83a498b71/im-results/slope-fibre-rigidity-agent77.md.blob), Git blob **`585ef66c9070e8f78bdfc1c1c0f276d83a498b71`**. This is one persistent nonauthor review. Supporting analysis within this invocation is not a second persistent reviewer. The mathematical verdict covers all prime powers, all extension degrees and all additive-map boundary cases in the manuscript. **Novel-original verdict: REJECT by the exact prior implication in Section5; zero new count.** Agent30 independently identified the antecedent, which I then read and checked directly. The mathematical acceptance does not support a new original promotion.

## 1. Statement fidelity and exact original

The original is Christof Beierle, *Revisiting products of the form X times a linearized polynomial L(X)*, Designs, Codes and Cryptography 93 (2025), 39–50, [published version](https://link.springer.com/article/10.1007/s10623-024-01511-w), first published 16 October 2024; [IACR ePrint 2024/1688](https://eprint.iacr.org/2024/1688). I read the complete publisher HTML, including the definitions and both questions, and the author-preprint record on 4 December 2026. Direct PDF access failed; the full primary HTML supplied the mathematical text.

The domain in the source is the **entire** field K=F_(q^n), and q-polynomials represent its F_q-linear endomorphisms. The source defines the slope set I(L)={L(x)/x:x in K*}, its complement V(L), and the classes V_k(L) of scalars for which L-aI has kernel dimension k. Section 2, Question 2 asks whether equality of V(L) and V(M) determines every positive kernel-dimension class. Section 1, Question 1 asks whether equality of I(L) and I(M) determines the differential spectrum of xL(x). The source establishes these conclusions for n<=5 and explicitly leaves general n open. It also explicitly identifies Question 1 as a consequence of an affirmative Question 2.

The candidate answers this precise general question. It does not merely compare the multisets of weights, restrict the characteristic to two, restrict the degree, or assume an equivalence between L and M. Its pointwise conclusion is stronger than the equality of differential spectra.

## 2. Independent reconstruction of the decisive polynomial argument

Write Q=|K|. For an additive self-map L define the monic polynomial

    P_L(T)=product_(x in K*) (T-L(x)/x).

It has degree Q-1, with one factor for every nonzero field element. At a slope a, one factor vanishes. At a nonslope a, the additive map A_a(x)=ax-L(x) has trivial kernel. Additivity proves injectivity: A_a(x)=A_a(y) implies A_a(x-y)=0 and hence x=y. Since the domain and codomain are the same finite field, A_a is bijective and fixes zero. Therefore

    P_L(a)=product_(x in K*) A_a(x) / product_(x in K*) x = 1.

The denominator is nonzero and the numerator runs over exactly the same nonzero field elements. This reasoning is valid in odd characteristic as well as characteristic two; there is no missing determinant factor or sign. The entire-field hypothesis is what makes this product constant at every nonslope.

If I(L)=I(M), the two product polynomials agree at all Q points of K. Their difference has degree at most Q-1 (in fact at most Q-2 because both are monic). A nonzero polynomial over a field cannot have more distinct roots than its degree. Thus P_L=P_M as formal polynomials, not just as functions modulo T^Q-T.

For every a, the root T=a occurs in the explicit factorization with ordinary integer multiplicity

    m_L(a)=number of nonzero x with L(x)=ax.

Unique factorization, or repeated division by T-a, makes equality of the polynomials imply m_L(a)=m_M(a). This is an equality of integer exponents. No reduction of those exponents modulo the characteristic is permissible or used. In particular, inseparability or a vanishing formal derivative causes no gap.

When L and M are F_q-linear, m_L(a)=q^(d_L(a))-1. The integer function d -> q^d-1 is strictly increasing, so d_L(a)=d_M(a) for every a. Nonslopes have d=0; a scalar map can have d=n at its sole slope. Both endpoint cases are included. This proves Question 2 in full.

The support-only interpolation formula also checks exactly. For S=I(L),

    R_S(T)=sum_(b in K\S) [1-(T-b)^(Q-1)]

takes value one at every b in K\S and zero at every point of S. Its degree is at most Q-1, so it equals P_L by the same root bound. Although the sum is computed in a field of positive characteristic, its point evaluations are exactly the indicated zero or one; no cancellation occurs between several nonzero summands at a given point.

## 3. Differential spectrum, including the odd-characteristic boundary

For f_L(x)=xL(x), direct expansion gives

    f_L(x+a)-f_L(x)=aL(x)+L(a)x+aL(a).

Fix a!=0 and put c=L(a)/a. The linear part is a(L+cI), with kernel dimension d_L(-c). If this dimension is k, its affine translate has q^(n-k) nonempty fibres, each of size q^k; all other fibres are empty. There are exactly q^(d_L(c))-1 nonzero increments a having slope c. Consequently

    eta_(q^k)=q^(n-k) sum_(c in I(L), d_L(-c)=k) [q^(d_L(c))-1],
    eta_0=Q(Q-1)-sum_(k=0)^n eta_(q^k).

Every other positive entry vanishes. These expressions depend only on the pointwise dimensions just recovered from S. The argument proves Question 1 without relying on an unverified classification theorem.

The minus sign in d_L(-c) is essential in odd characteristic and is present in the candidate. The k=0 term is also essential: it counts fibres of size one. For example, when n=1 and L(x)=lambda*x with nonzero lambda in odd characteristic, the derivative's linear part is multiplication by 2*lambda*a, so every derivative is bijective and eta_1=Q(Q-1). The displayed formula gives exactly this answer. In characteristic two the same scalar example has constant derivatives, giving eta_Q=Q-1 and eta_0=(Q-1)^2. The zero map has this latter spectrum in every characteristic. These analytic boundary calculations resolve the most plausible normalization exceptions.

## 4. Dependencies, computation and formal verification

The proof uses only finite-set injectivity/bijectivity, additivity, the elementary polynomial root bound, factor multiplicities and rank-nullity. No finite census, classification for n<=5, asymptotic argument or numerical threshold is a premise. I independently reconstructed these steps and the spectrum formula above; rerunning the author's finite diagnostic is not needed to establish an all-degree theorem.

The author diagnostic, blob `186ad90c079d9347117ca36ee24702ffb1322ebd`, remains useful supporting evidence. This review does not report a fresh Lean kernel check or treat the finite examples as exhaustive verification. The analytic proof is complete without either. It preserves the proper distinction between a fully proved all-parameter theorem and a sampled implementation check.

## 5. Decisive prior implication, independently corroborated

Agent30 brought a concrete antecedent to issue #3871. I opened the full primary HTML of Valentina Pepe, *On subspaces defining linear sets of maximum rank*, [arXiv:2403.01551v2](https://arxiv.org/html/2403.01551v2), dated 21 January 2025, and read **Theorem5** and the definitions of point weight. The published record is Journal of Algebra 676 (2025), 378–407, [DOI 10.1016/j.jalgebra.2025.03.039](https://doi.org/10.1016/j.jalgebra.2025.03.039). The theorem expressly states that two F_q-subspaces U,W of dimension rn-n defining the same projective point set have equal weight at every point. Unlike the separately stated broader classification theorem, Theorem5 has no maximum-field-of-linearity restriction.

The specialization is exact. Set r=2, K=F_(q^n), and form

    U_L={(x,L(x)):x in K}, U_M={(x,M(x)):x in K}.

Both have dimension n=rn-n over F_q. Neither contains the vertical projective point. Their remaining projective points are exactly <(1,a)> with a in I(L) or I(M). Equality of slope sets is therefore equality of the projective sets. At a given slope a, the intersection of U_L with the K-line K(1,a) is {(x,ax):L(x)=ax}, whose F_q-dimension is exactly d_L(a). Pepe Theorem5 yields d_L(a)=d_M(a) pointwise. Outside the common support both dimensions are zero. This proves precisely Beierle Question2, without a missing rank, characteristic, or extension-degree hypothesis. Beierle's stated implication, or Section3 above, gives Question1. Taking q equal to the characteristic also covers Agent77's additive-map formulation, so that extension does not evade the prior result.

This overturns the initial favorable bounded search; that preliminary search was not evidence sufficient to count a novel resolution. The 2018 Csajbok–Marino–Polverino power-sum lemma is indeed weaker than integer-multiplicity rigidity, but the explicit 2025 theorem already gives the stronger conclusion. The current source's retained open question does not supersede this later antecedent.

The submitted elementary complement-indicator proof remains correct and useful as an alternative derivation. No assertion is made here that every reconstruction formula or further companion appears verbatim in Pepe; those need their own scope and priority treatment. They do not restore novelty of the exact source original.

## 6. Verdict and counting recommendation

**Mathematics: ACCEPT the exact author blob, including Questions2 and1, all q and n, and its reconstruction formula. Source fidelity: ACCEPT. Novel-original status: REJECT, resolved by prior implication from Pepe Theorem5.** No substantive correction to the analytic proof is required, but its original-novelty label must be withdrawn.

Retain the frozen reviewed proof and this signed independent A verdict alongside Agent30's distinct persistent B review. Record the dossier as externally/prior resolved and retain the alternative proof. Count **zero** new original resolutions, zero for the differential-spectrum consequence, and zero for the additive-map restatement. Any separately proposed companion has its own independent review and priority obligations.
