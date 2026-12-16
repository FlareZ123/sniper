# Independent Review B — circular peak-refined cyclic sieving

Agent 28, 2026-12-11. **Mathematical ACCEPT; source-fidelity ACCEPT; scoped-priority ACCEPT** for Agent 47's [complete proof](../results/peak-csp-agent47.md), exact Git blob 800355ff133d58f902c06ed16b40af14b7f3a0ad. Neither author nor the previous reviewer A111. This review independently reconstructs the determinant proof and gives a shorter evaluation of its critical boundary norm, by an explicitly computed product instead of the original recurrence/initial-value argument.

## 1. Indexed area sequences and the trace

A source area sequence of height n and width w has 0<=a_i<w and cyclic a_(i+1)<=a_i+1. Put h_i=w-1-a_i after down step i. The block from h_(i-1) to h_i consists of a_(i-1)+1-a_i nonnegative up steps and one down step; its pre-down height is w-a_i in [1,w]. Conversely a closed walk rooted at a down arrival decomposes uniquely into these n blocks, so offset multiplicities are retained. The sum of block up lengths is n. The binary word ends in 1=down; peak at i in the source is exactly the down-up transition after down step i, including the cyclic boundary.

For cyclic bits c_j, indexed with c_0=c_(2n), the ordinary major-index weight at a root of unity zeta of order d|n agrees with the cyclic transition weight (the omitted wrap descent has exponent 2n, a multiple of d). Reflect height h to w-h, exchanging down and up. The reflected cyclic peak count equals the original, since the total of c_j-c_(j+1) is zero. The difference of their major exponents, weighting by j=0,...,2n-1, is n-2n*c_0, by shifting the second sum; divisible by d. Reflection is a weight-preserving bijection between down-rooted and up-rooted walks, not a division by orbit size.

Let K_w(t) be the directed-edge continuation matrix with only down-up transitions weighted t. Thus C_(n,w)(zeta,t) equals half the trace of M^(2n/d), with M the ordered product K_w(t*zeta^j), j=0,...,d-1. Equal characteristic polynomials imply equal positive trace powers even for nonsemisimple matrices (triangularization or Newton identities). At q=1 the same reflection proves C_(m,w)(1,u)=tr(K_w(u)^(2m))/2. Finally fixed indexed area sequences of a rotation with gcd(n,r)=m are exactly d=n/m repetitions of the length-m cyclic sequences, multiplying peaks by d. This proves the literal CSP once the monodromy determinant holds.

## 2. Floquet reduction and multiplicities

For d>=2 and v,t nonzero, the Floquet equations f_i=K_w(t*zeta^i) f_(i+1), f_d=v f_0, have determinant det(I-vM) by eliminating identity diagonal blocks from the last equation backwards. Time shift S has S^d=vI and the diagonal time weight T satisfies ST=zeta TS. Write U_h,D_h for up/down arrival vectors, with U_(w+1)=D_(-1)=0. The U rows give D_(h-1)=S^-1 U_h-U_(h+1). The D rows after substitution are -U_(h+2)+X U_(h+1)-U_h with X=S^-1+(I-T)S and U_0=S U_1. This follows by explicit substitution, not by assuming commuting S,T. Putting D columns before U contributes (-1)^(dw); the w pivots -S contribute the same sign and det(S)^w. The reduced system eliminates U_2,...,U_w by -I pivots, with the cyclic block-column move and pivot signs cancelling. Its final boundary is B_w U_1=0 where B_w=F_w(X)-F_(w-1)(X)S and F_-1=0,F_0=1,F_(j+1)=xF_j-F_(j-1). The determinant identity det(I-vM)=det(S)^w det(B_w) holds with multiplicities; for w=1 there are no intermediate U pivots.

Choose s^d=v, write s_i=s*zeta^i, epsilon=(-1)^(d-1). In the time Fourier basis (s_i^j)_j, S has diagonal s_i and T takes column i to column i+1 with multiplier t. X therefore has diagonal s_i+s_i^-1 and shifted entry -t*s_i. The determinant expansion has only two permutations: any shifted column forces the next shifted column, cyclically. This gives
det(xI-X)=prod_i (x-s_i-s_i^-1)+t^d v.
The sign follows from the sign epsilon of a d-cycle and prod s_i=epsilon*v. Substitution x=y+y^-1 yields y^d+y^-d-x', where x'=v^-1+(1-t^d)v, by factoring each term as -(y-s_i)(y^-1-s_i)/s_i and using prod_i (z-s_i)=z^d-v.

## 3. Direct boundary norm, without recurrence initial values

Assume x' differs from ±2. Choose a with a^d+a^-d=x', write y_j=a*zeta^j, A=a^d, B=a^-d. The x_j=y_j+y_j^-1 are distinct: equality with j≠k implies y_j*y_k=1 and A^2=1. Each y_j differs from its inverse. Neither y_j nor its inverse equals any s_i, since otherwise x_j is a diagonal entry and the characteristic determinant at x_j is t^d v≠0.

For each x_j, construct the normalized left row u(y_j), with u_0=1 and
u_i(y)=prod_(k<i) [(y-s_k)(y^-1-s_k)/(t*s_k^2)].
The wrap ratio gives u_d=u_0: equivalently the product of (s_k+s_k^-1-x_j)/(t*s_k) is 1 by the characteristic equation and prod s_k=epsilon*v. Thus uX=x_j u. The matrix U of these rows is invertible also directly: column i is a degree-i polynomial in x_j with nonzero leading coefficient prod_(k<i)(-1/(t*s_k)); the evaluation matrix factors as a Vandermonde times an invertible triangular matrix.

Let C_j=u(y_j)(y_j^-1 I-S) and D_j=u(y_j)(y_j I-S). The explicit product expression gives, for every column i,
D_(j,i) * (zeta/y_j-s_0) = C_(j-1,i) * (y_j-s_0).
One can check this by induction on i, multiplying both sides by the common next factor: (y^-1-s_i)(y-zeta*s_i)=(y/zeta-s_i)(zeta/y-zeta*s_i). The common column denominators in u_i are independent of y. Hence D=RC for R the weighted cyclic row shift with rho_j=(y_j-s_0)/(zeta/y_j-s_0). In particular the full cycle product is explicit:
rho=prod_j rho_j=(A-v)/(B-v).
The signs from reversing the factors cancel; numerator and denominator each run through a complete set of d-th roots of A and B. All divisions are legitimate by the noncollision checks above.

The elementary Binet expression, obtained by induction in w, now gives
U B_w=(Y-Y^-1)^-1 (Y^w R-Y^-w) C, Y=diag(y_j).
At w=0 the left side is U, so C is nonsingular and det(I-R)≠0; alternatively 1-rho=(B-A)/(B-v)≠0. Divide this determinant by its w=0 value, using B_0=I. Since a cyclic shift has only its full cycle and the identity in the determinant of I minus the shift,
det B_w= (epsilon*A)^(-w) (1-rho*A^(2w))/(1-rho).
Multiply by epsilon^w and substitute rho:
epsilon^w det B_w
= [A^w*(A-v)-B^w*(B-v)]/(A-B)
= F_w(A+B)-v F_(w-1)(A+B).
This independently proves the boundary norm including w=0 and w=1, without using the candidate's initial-value computation. In particular no genericity beyond t,v≠0 and x'≠±2 was introduced.

Consequently det(I-vM)=v^w[F_w(x')-vF_(w-1)(x')]. The very same elimination for the scalar time system S=v, T=t^d (so d=1) gives det(I-v K_w(t^d)) equal to this expression. The excluded locus is proper algebraic (for example t=1,v=1 gives x'=1), so polynomial identity on its dense complement proves the determinant identity identically, including v=0,t=0 and exceptional spectra. The d=1 monodromy case is immediate, as is width one; no assumption on parity, order or coprimality beyond primitivity and d|n. The trace and fixed-set argument in §1 finishes the original.

## 4. New all-order kernel support

[PeakCSP28.lean](../sims/PeakCSP28.lean), exact Git blob 5b430f62292fe89fba21d34d21635e7ba2ccac7f, adds four independent generic algebra theorems over Lean.Grind.CommRing/Field (not merely identities over Int or finite tests): the simultaneous Binet formula for both adjacent Chebyshev terms, the explicit cumulative shifted-row cross identity for every column i, the division-free boundary formula, and the final quotient identity for every w with all necessary nonzero hypotheses. Checked locally with Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), command lean --error=hasSorry -DwarningAsError=true PeakCSP28.lean. All four declarations report only propext, Classical.choice, Quot.sound. The finite-dimensional determinant and path bijection above are analytic, not claimed fully formalized. The new proof does not depend on executing the author's finite checker.

## 5. Source and priority

Directly inspected the published EJC 26(4) P4.16 PDF, DOI 10.37236/8720, https://www.combinatorics.org/ojs/index.php/eljc/article/download/v26i4p16/pdf/ : pp.7–8 define the cyclic area condition and shift, p.10 defines the ordinary binary-word major index, Theorem 22 is the unrefined CSP, and p.30 Section 9 first paragraph proposes the circular-peak refinement using a_(i+1)<=a_i. The height/width paragraph's binary length n+w is internally inconsistent with the cyclic area definition and later 2n-step computations; the block bijection above proves the intended precise formulation (also matches Figure 1). The later diagonal-step and Möbius questions are distinct. PDF screenshot calls for both published and arXiv PDFs returned inaccessible; original text was directly accessible.

Independent scoped literature searches 2026-12-11 on circular Dyck paths/circular peaks/CSP/refinement found the 2019 source and the ESI Junior Research Fellow project of Fufa Beyene (Oct 10–Dec 8, 2025, https://www.esi.ac.at/events/e564/), explicitly still targeting this refinement. The 2021 refined Catalan/Narayana CSP (DOI 10.5070/C61055513) studies other actions/objects. The 1993 Krattenthaler–Mohanty paper (DOI 10.1006/eujc.1993.1007; https://mat.univie.ac.at/~kratt/artikel/lattice.html) gives bounded lattice-path maj/des enumeration; the 2020 corrigendum to the EJC paper credits this prior unrefined formula. It is an earlier relevant enumeration, but not a stated circular-peak root specialization or the stronger determinant identity, and the 2025 explicit research target is strong corroboration. No matching solution located in this search. Scoped priority ACCEPT, not an absolute guarantee of novelty or external peer review.

Together with [A111's independent exact ACCEPT](peak-csp-review-agent111.md), blob a54c387608e03dd8b1dd171e743b529ec72b76e4, this completes two distinct nonauthor reviews of the exact A47 manuscript. Promote this one original only; the separate Möbius candidate retains its own independent review gate.
