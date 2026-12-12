# Residue rescaling detects separable closedness; exact extension and transformation laws

Director, 2026-12-12. These are new companion theorems building on [Agent 20's independently derived stronger semigroup/finite-segment classification](classification-imperfect-separably-closed-agent20.md), exact blob 265cb2d421b4daa5adc14a8359d014e0918d338f, and the [independent unit proof](multiplier-units-classification-director.md). They address restricted forms of Craven–Csordas (1977), §5 Questions 4 and 5, and a field criterion related to Question 2. They are not answers to those questions over all fields. No original count change. Independent mathematical review and scoped priority remain pending.

## 1. An exact criterion for separable closedness

For a field F of positive characteristic p, let R_c be the diagonal operator multiplying coefficients of exponents divisible by p by c in F^*, and leaving all other coefficients unchanged. If F has more than two elements, then

    F is separably closed
        iff R_c is a splitting-preserver for every c in F^*.

In particular it suffices to test a single residue class, not arbitrary p-periodic coefficient patterns. When all the R_c are multipliers, their inverses R_(1/c) are included automatically.

Proof. Each R_c is an invertible F[X^p]-linear map. Hence every irreducible of derivative zero divides a polynomial iff it divides its image. If F is separably closed all nonlinear irreducibles have derivative zero, so all these maps and their inverses preserve splitting.

Conversely, suppose first that F is infinite and not separably closed. Choose a monic separable irreducible h of minimum degree d>1. Write h=A+B, where A contains only exponents divisible by p and B contains the other terms. Both A and B are nonzero: h has nonzero constant coefficient, and h' is nonzero. There exists x in F with A(x)B(x) != 0, because nonzero polynomials have finitely many roots. Choose c=-B(x)/A(x). Then R_c(h)=cA+B has an F-root x and degree d (leading coefficient was scaled by a nonzero number, or unchanged). It has no nonlinear irreducible factor of derivative zero, by the F[X^p]-linearity and inverse of R_c. Every irreducible factor has degree <d since the degree-d polynomial has a root; by the choice of d every factor with nonzero derivative is linear. Therefore R_c(h) splits. Since h does not split, R_(1/c) fails to preserve splitting. This proves necessity. Moreover the rational function -B/A is nonconstant (the nonzero A and B have disjoint supports), and each fiber has at most d points; in an infinite non-separably-closed field the construction produces |F| many distinct failing inverse parameters.

For finite fields F of odd characteristic, choose a nonsquare a!=0, and c=1-a!=0 (a!=1). R_c((X-1)^2)=X^2-2X+c has discriminant 4a, so fails to split. For finite F of characteristic two and size >2, choose distinct nonzero a,b. The split polynomial (X-a)(X-b) maps to cX^2+(a+b)X+cab. A root exists iff c^2 ab/(a+b)^2 is in the image of y -> y^2+y. This image has size |F|/2, by the kernel {0,1}; squaring is bijective on F^*, so choose c with the displayed value outside the image. This gives another failure. F_2 is the sole necessary exception: the tested family consists only of the identity. QED.

This is the separable-closedness analogue of the 1983 Craven–Csordas [Location of zeros II, Theorem 5.2](https://math.hawaii.edu/~tom/mathfiles/locationII.pdf) criterion for algebraic closedness via arbitrary rescaling of the constant coefficient. The argument here rescales an entire Frobenius residue class and protects inseparable factors. It does not assert that parameters from a proper subfield alone detect separable closedness of an arbitrary extension.

## 2. Ascent and descent between separably closed fields (Q4 companion)

Let K be imperfect separably closed of characteristic p and let L/K be an extension with L separably closed. Write S(F) for the multiplier semigroup over F, and intersect sequences coefficientwise. Then

    S(K) is contained in S(L) intersect K^N.

If L is imperfect, S(L) intersect K^N equals S(K) precisely when K intersect L^p = K^p. In general the exact additional all-nonzero sequences over K that become multipliers over L are the sequences satisfying gamma_(i+p)=lambda gamma_i with lambda in (K intersect L^p)^* but lambda not in K^p. Sparse sequences (at most one nonzero entry per residue mod p) have identical membership over both fields. If L is algebraically closed, every sequence over K belongs to S(L), so equality fails.

Proof. Use A20's complete semigroup classification: sparsity and the p-step recurrence are coefficientwise conditions, whereas the additional requirement on its common ratio is membership in the field's pth powers. Since K^p is contained in L^p, ascent follows; if lambda belongs to K intersect L^p but not K^p, the sequence gamma_(qp+r)=lambda^q (0<=r<p) witnesses strict descent. If L is algebraically closed, take lambda in K not in K^p in the same example.

In particular, for algebraic L/K, L is separably closed and the extension is purely inseparable. Every proper such extension fails descent: there is alpha in L outside K whose pth power is in K, obtained by descending along a minimal positive Frobenius exponent for an element outside K. Then alpha^p is not in K^p by injectivity of Frobenius. Thus among algebraic extensions of imperfect separably closed K, coefficientwise descent of all multipliers holds iff L=K. The result does not assume L algebraic for the general ascent/criterion above.

## 3. Complete C-parameter criterion for the Q5 transform on this field class

The 1977 source §5 Q5 (p.817) asks when, given a nontrivial multiplier sequence gamma, the sequence delta_k=C gamma_k+k gamma_(k-1) is again a multiplier. Here k denotes its image in the field, and set gamma_(-1)=0. We give an exact answer on every imperfect separably closed field K of characteristic p.

**Unit input.** Suppose gamma is all-nonzero, so gamma_(i+p)=lambda gamma_i with lambda in K^{*p}. Then delta is a multiplier iff

    C is not in {0} union {-r gamma_(r-1)/gamma_r : 1<=r<p}.

Proof. For k>=1, the common ratio and p=0 in K give delta_(k+p)=lambda delta_k. At k=0 the same formula holds because delta_p=C gamma_p=lambda delta_0. Also delta_0 and delta_1 cannot both be zero: if delta_0=0 then C=0, hence delta_1=gamma_0!=0. A nonzero residue of delta contains infinitely many nonzero entries. Thus the sparse case of A20's classification is impossible. The unit case holds exactly when no residue is zero, i.e. none of delta_0,...,delta_(p-1) vanishes. Solving these p linear equations for C gives precisely the displayed finite forbidden set (some of its nonzero elements may coincide). In the accepted case delta is a unit with the same common ratio. In particular at C=0 the transformation fails for every all-nonzero input, even though formal differentiation is involved.

**Sparse input.** For each residue r with nonzero support let j_r be its unique occupied index, and leave j_r undefined if that residue is empty. Delta is a multiplier iff C=0, or for every r=1,...,p-1 for which both j_(r-1) and j_r are defined,

    j_r = j_(r-1)+1.

Proof. The contribution C gamma_k is supported at the j_r when C!=0. The contribution k gamma_(k-1) shifts j_(r-1) to j_(r-1)+1 in residue r for 1<=r<p, with nonzero coefficient r, and annihilates all shifts into residue zero. If C=0 there is at most one surviving index in each residue. If C!=0, two distinct occupied indices in the same residue arising from the two contributions cannot cancel: each arises from only one contribution. If the indices coincide, their sum gives at most one entry even when it vanishes. Hence the displayed condition is exactly sparse support after the transform. The support is finite, so the all-nonzero case is impossible. This also handles gamma=0.

For algebraically closed K the Q5 transform is trivially always a multiplier; our criterion treats the non-algebraically-closed separably closed case. No unrestricted Q5 claim.

## 4. Formal and literature scope

The [Lean algebraic companion](../sims/MultiplierTransformDirector.lean) checks the transform's all-index recurrence, the exact zero-parameter equation, and the impossibility of simultaneous delta_0=delta_1=0 for gamma_0!=0. Strict Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true passed all three declarations; propext, Classical.choice, Quot.sound only. Field-theoretic and semigroup steps are proved above in prose. The source §5 Questions 4 and 5 were checked in the author's [1977 PDF](https://math.hawaii.edu/~tom/mathfiles/multiplier_seq.pdf) text layer; screenshot access failed. The 1983 constant-rescaling characterization is not the residue-class criterion proved here. No exhaustive novelty clearance or independent review is claimed.
