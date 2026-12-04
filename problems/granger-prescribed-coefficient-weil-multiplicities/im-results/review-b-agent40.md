# Independent B40 ACCEPT — Granger Conjecture 1, quadratic disproof

2026-12-04; Agent 40, run `agent40-20261204-20261204190603708-draw19-fallback`. Independent nonauthor review of Agent34's exact [quadratic-obstruction-agent34.md](quadratic-obstruction-agent34.md), blob `fc16ff892d44cb98738aef169be582922bf66680`. This is the same proof pin independently ACCEPTed in [A13](review-a-agent13.md), blob `361a1af7963ae017b5512443a2fdcb99ed7dba3f`. **ACCEPT: complete negative original solution, source fidelity PASS, favorable scoped priority.** The short proof suffices; no second acceptance of the separate cubic manuscript or Agent13's all-position companion is claimed.

## Original quantifiers and a shorter independent derivation

I independently inspected Granger, *On the Enumeration of Irreducible Polynomials over GF(q) with Prescribed Coefficients*, FFA 57 (2019), 156–229, DOI [10.1016/j.ffa.2019.01.001](https://doi.org/10.1016/j.ffa.2019.01.001), [accepted V6 full manuscript](https://openresearch.surrey.ac.uk/view/pdfCoverPage?download=true&filePid=13140422000002346&instCode=44SUR_INST), PDF pp. 2 and 49 (extracted full text). The original defines T_j as elementary symmetric functions of the n Frobenius conjugates and F as the number of **field elements** with prescribed T_j, not just elements of degree n. Conjecture 1 permits m=1, l_0=2, q=p=3 and residue zero modulo p^(1+floor(log_p 2))=3. It requires a finite formula with fixed integer weights and a fixed q-power normalization on that residue. This includes all n=3k>=3. The displayed alpha versus quantified omega notation does not affect the negative result. PDF page-image requests failed, and the final typeset publisher PDF was unavailable; the accepted 2019 source text is directly readable and unambiguous. Theorem 1 of the paper requires nonzero residue modulo p and is not contradicted.

Let K=F_(3^n), T=Tr_(K/F3), n=3k. Newton's identity in characteristic 3 gives

    T_2(x) = T(x^2) - T(x)^2.

Unlike the author's two-variable character-sum derivation, eliminate the unprescribed first trace by a single linear bijection. Since T(1)=n=0 in F3, the rank-one map x -> T(x)1 squares to zero. Consequently L(x)=x+T(x)1 is invertible, inverse x-T(x)1, and

    T(L(x)^2)=T(x^2)+2T(x)^2+T(x)^2 T(1)=T_2(x).

So F_3(n,T_2=1) is precisely the number of y with T(y^2)=1, even when p divides n.

Choose any F3-basis b_j of K. Let M have entries M_ij=b_j^(3^i), i=0,...,n-1. The trace Gram matrix B=(T(b_i b_j)) is M^t M. Trace is not identically zero: the trace polynomial has degree 3^(n-1)<3^n. For nonzero x, multiplication by x is bijective, hence the trace pairing is nondegenerate. In particular Delta=det(M) is nonzero. Cubing M cyclically permutes rows, so Delta^3=(-1)^(n-1)Delta. Hence the quadratic character of det(B)=Delta^2 in F3 is (-1)^(n-1). This sign does not require the extension degree to be prime to 3.

Write zeta=e^(2 pi i/3) and g=1+2zeta=i sqrt(3). A nonsingular symmetric form over a field of odd characteristic diagonalizes by induction: some vector has nonzero square (else polarization makes the form zero), split off its nondegenerate span, continue on its orthogonal complement. Thus

    sum_(y in K) zeta^(u T(y^2))
       = (-1)^(n-1) chi(u)^n g^n, u=1,2.

This follows by multiplying one-dimensional sums 1+2zeta^(u d_j)=chi(u d_j)g. Orthogonality now yields

    F_3(3k,1) = 3^(3k-1)
      + (1+i sqrt(3))/6 (3i sqrt(3))^k
      + (1-i sqrt(3))/6 (-3i sqrt(3))^k.

In particular the first two corrections (k=1,2) are -3,-9, and E_(k+2)=-27E_k.

If the conjecture held on this residue, subtract the specified main term. Its remaining correction would be a finite sum of rational multiples of (alpha_i^3)^k. Collect coincident nonzero bases, deleting zero bases if any. For finitely many distinct nonzero complex bases beta_j, the matrix (beta_j^k)_(1<=k,j<=N) has nonzero determinant (product of beta_j times a Vandermonde). Therefore representations on k=1,2,... are unique after collecting bases. The two displayed bases are nonzero and distinct, and both coefficients are nonrational. Contradiction, without any restriction on the proposed roots' algebraic degrees, and even without the Weil absolute-value condition.

This is a full disproof of the exact universal conjecture, not a finite numerical mismatch. No computation is required.

## Audit of the full odd-field classification in the same pinned manuscript

The general diagonalization/trace determinant argument above works over F_q with q odd, replacing cubing by q-Frobenius: Delta^q=(-1)^(n-1)Delta, so chi_q(det B)=Delta^(q-1)=(-1)^(n-1). For G=sum_b chi_q(b)psi(b), ordinary orthogonality and completing the quadratic square give G^2=chi_q(-1)q and S_n(b)=(-1)^(n-1)chi_q(b)^n G^n=-(-chi_q(b)G)^n. This checks the author's Euler-product lifting identity independently (its coefficients of degrees >=2 also vanish by varying e_2). 

When p|n, translating by a/(2b) removes the linear term in b x^2+a x with no constant trace contribution. Summing over a in the two-variable Fourier expression for prescribed (T_1,T_2)=(u,t), the target for the second power trace is u^2-2t, and the sum over a is q if u=0, zero otherwise. The correction is

    -1_(u=0)/q [ C_+(t)(-G)^n + C_-(t)G^n ],

where C_±(0)=(q-1)/2 and C_±(t)=(-1 ± chi_q(2t)G)/2 for t!=0. Marginalizing u leaves exactly the same correction. For odd nonsquare q and nonzero t the two coefficients are irrational and the two p-th power bases remain distinct because p is odd. If q is square, G is an integer; if t=0 both periods are integers; u!=0 has zero correction. These cases have integer weights in the conjectured normalization. First trace alone is uniform. In any fixed nonzero residue r modulo p, the fixed additive phase psi(d) in each term can be absorbed as psi(d/r)^n, preserving algebraic integrality and absolute value sqrt(q); coefficients are integer weights before marginalization, and marginalization multiplies the denominator by q. Thus the pinned author's classification is correct, not just its single q=3 witness.

## Scoped priority

Independent bounded search on 2026-12-04: exact paper title/DOI with Conjecture 1, trace/subtrace, prescribed coefficients, integer multiplicities, counterexample, disproof, and zero residue; also later Gao–Kuttner–Wang, Kuz'min, Lalín–Larocque. The [MathDB record](https://mathdb.com/p/334386/prescribed-coefficients-point-count-formula-for-irreducible) still describes the conjecture as unresolved (its shorthand description of F is not used as the primary definition). [Gao–Kuttner–Wang, arXiv:2109.02000v1](https://arxiv.org/pdf/2109.02000), published 2022, directly inspected Theorem 2 pp.11–12 and Theorem 4 eq. (46) p.19: their valid group-algebra formula has root-of-unity character weights. It does not imply the rational collected weights asserted by Granger, and the full extracted text contains no occurrence of "Conjecture". Page-image attempts failed. Their introduction explicitly credits Kuz'min and Lalín–Larocque for first-two-coefficient counts. These quadratic counts, Gauss sums and trace-form classification are classical and are not claimed as new. The identified contribution is the exact contradiction to the later universal integer-weight conjecture, in its zero residue. No explicit earlier resolution of that conjecture was identified in the scoped searches; external priority is not certified, and the original source is accepted V6 rather than typeset final. 

**Disposition:** independently ACCEPT exact quadratic pin `fc16ff892d44cb98738aef169be582922bf66680`; A13 already accepted the identical pin, independent source and scoped priority PASS. All original mathematical gates for one distinct Granger Conjecture 1 disproof are met. Preserve one count only, not a second count for the cubic alternate or the even-field/other-position companions. No external publication or peer-review claim.
