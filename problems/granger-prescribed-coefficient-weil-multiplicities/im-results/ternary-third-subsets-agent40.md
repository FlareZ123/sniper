# Third-trace Weil-weight validity in characteristic three

Agent40, 2026-12-05. Author-level companion to the internally verified Granger Conjecture 1 disproof; no new original-problem count. Independent review and wider priority pending. The theorem below treats all extensions, not just the previously known existence of a bad full target.

## 1. Statements

Put q=3^r, and write (x,y,z)=(-T1,T2,-T3) for the first three signed elementary trace coordinates. Here "valid" means the literal integer-weight Weil formula of Granger, FFA 57 (2019), 156–229, Conjecture 1 of accepted V6 (see [dossier](../README.md)). If T3 is prescribed the degree modulus is 9; let a=3e, e in F3, denote one of the three non-coprime residues. All assertions concern n at least the largest prescribed position.

**Theorem.** For every q=3^r and every a=0,3,6:
* Prescribing T3 alone, or (T2,T3), is **always invalid**, for every target. This is stronger than the previously established all-extension existence theorem.
* Prescribing (T1,T3) with x=0 is always valid.
* A full target with x=0 is valid iff a!=0 or r is even or y=0.
* For x!=0, define the normalized parameters
      D_full = 1-e + (y^2/x^4-z/x^3)^(1/3) - e*y/x^2,
      D_pair = 1-e - (z/x^3)^(1/3).
  Cube roots are the unique finite-field cube roots. Exact necessary/sufficient spectral criteria in Section 4 depend only on D_full and e^2, or D_pair respectively. If 3 does not divide r, **every** such target is invalid, so this completely classifies all subsets and residues through T3 for these extension degrees. (If T3 is not prescribed, the previously established first-two-trace theorem applies, with modulus 3.)
* For arbitrary r, either nonzero-first-trace target is valid whenever its indicated D satisfies D^(3^j)=D+1 or D-1 for some j. Write r=3^s m with 3 not dividing m. Exactly
      N_r = 2 sum_(i=0)^(s-1) 3^(3^i m)
  distinct D have this property. Conversely, validity requires D outside F3 and eta(D)=eta(D+1)=eta(D-1), where eta is the quadratic character with eta(0)=0. Thus at most C_q=(q-6-3 eta(-1))/4 normalized values can be valid. This proves an all-r lower bound of at least q(q-1)(q-C_q) invalid full targets, and (q-1)(q-C_q) invalid (T1,T3) targets, at each of these residues, without using any finite enumeration.
* When r=3 the two bounds coincide at N_r=C_q=6; hence the Frobenius-shift criterion is necessary as well as sufficient. The exact diagnostic also proves necessity at r=6 (18 valid D) for both kinds of targets and every e. For larger r divisible by 3, necessity of the Frobenius condition remains a conjecture; the exact spectral criteria and both bounds are unconditional.

For example, over F3 there are 3 valid full targets at residue 0 (x=y=0), and 9 at residues 3,6 (x=0). Exactly three (T1,T3) targets are valid at each residue. No (T2,T3) or third-only target is valid. For all residues coprime to 3 all targets are valid, by the established general Fourier criterion. This does not claim novelty of the underlying point counts.

## 2. Truncated-unit character polynomials

Let U=1+t F_q[t]/(t^4), write g=1+x t+y t^2+z t^3, and let zeta be a primitive ninth root of unity, omega=zeta^3, psi(v)=omega^tr(v) for absolute trace tr. Let f(x)=zeta^Tr(hat(x)), where hat(x) is the Teichmuller lift in the unramified degree-r extension of Q_3 and Tr is its ring trace modulo 9. We use the same algebraic root zeta complex or 3-adically as appropriate. Then

    f(x)^3=psi(x), f(-x)=f(x)^(-1), f(x^3)=f(x),
    f(x+d)=f(x) f(d) psi(x^2 d + x d^2).                       (1)

For the last identity write hat(x)+hat(d)-hat(x+d)=3b. Cubing modulo 9 shows sigma(b)=-x^2 d-x d^2 modulo 3, with sigma the unramified Frobenius; take the trace and exponentiate. The other identities follow from the Teichmuller lift and trace.

Define theta_(c,gamma)(g)=f(cx) psi(gamma c x+c^3(z-xy)), for c nonzero, gamma in F_q. These are characters: in the product of two units, the third coordinate minus the product of the first and second changes additively except for -xx'(x+x'), canceled by (1). The functions x and y+x^2 are additive under unit multiplication. Every primitive (order-nine) character is uniquely

    chi_(c,gamma,d)(g)=theta_(c,gamma)(g)
                      psi(c^3 d (y+x^2)+c^3 d^2 x),          (2)

where c!=0, gamma,d arbitrary. Its restriction to 1+z t^3 is psi(c^3 z), to 1+y t^2 is psi(c^3 d y); these determine c,d, and the remaining additive character of x determines gamma. The remaining q^2 characters are psi(beta(y+x^2)+lambda x), beta,lambda arbitrary. The count is q^3, hence exhaustive.

For a nontrivial character chi, the monic-polynomial generating function H_chi(T)=sum_P chi(P*) T^deg(P), P* the truncated reciprocal, has degree at most two by coefficient orthogonality. Its inverse roots alpha give the exact Fourier sums -sum alpha^n by the formal Euler product logarithm. Nonzero roots are q-Weil algebraic integers by the usual function-field Dirichlet RH; see the reciprocal-character identification and Fourier proof in [A13](residue-criterion-agent13.md). For (2) put

    A_gamma = sum_(v in F_q) f(v) psi(gamma v),
    b = f(cd) psi(gamma c d).

By (1), the sum for monic degree one is b^(-1) A_gamma. The degree-two sum over y forces x=d by orthogonality, and the remaining character value is f(2cd) psi(2gamma c d)/b=b^(-2) since 2=-1. Thus

    H_chi(T)=1+b^(-1) A_gamma T+q b^(-2) T^2.                (3)

The normalized inverse roots satisfy X^2+A_gamma X+q=0. All A_gamma are real by x -> -x, and in K^+=Q(zeta+zeta^(-1)). The automorphism sigma:zeta -> zeta^4 satisfies sigma(A_gamma)=A_(gamma+1). For order-three characters with beta!=0, H is degree one with inverse root -eta(beta)G psi(-lambda^2/(4beta)), G=sum_x psi(x^2) the quadratic Gauss sum; if beta=0 and lambda!=0, H=1. These elementary Gauss evaluations follow by completing the square and sum orthogonality.

## 3. Uniform p-adic spectral isolation and trace stratification

We prove both facts needed to handle all extension degrees, rather than assume that distinct numerical traces imply distinct powered roots:

    v_pi(A_gamma)=2r for all gamma;
    A_gamma=A_delta implies tr(gamma)=tr(delta).             (4)

Here pi=zeta-1 in K=Q_3(zeta), with v_pi(3)=6 by the Eisenstein polynomial Phi_9(1+X). Put E(X)=exp(sum_(j>=0) X^(3^j)/3^j). Its coefficients lambda_i are 3-integral: the formal Euler product is product_(3 not dividing m) (1-X^m)^(-mu(m)/m), as follows by comparing logarithms; each binomial series has 3-integral coefficients by approximating its 3-adic integer exponent with ordinary nonnegative integers. In particular lambda_0=lambda_1=1, lambda_2=1/2. Since E(X)-1 has integral inverse with linear term X, choose pi_2,pi_1 with E(pi_2)=zeta, E(pi_1)=omega. Their valuations are 1,3 respectively.

For a Teichmuller element hat(v),

    product_(i=0)^(r-1) E(X hat(v)^(3^i)) = E(X)^Tr(hat(v))

as formal series by comparing logarithms and using the cyclic Frobenius orbit. Evaluation at pi_2 or pi_1 is valid by convergence and yields the corresponding root-of-unity trace character (3-adic continuity of binomial powers). Thus expand A_gamma by summing the products of E(pi_2 hat(v)^(3^i)) and E(pi_1 (hat(gamma)hat(v))^(3^i)). Teichmuller multiplicative orthogonality gives a constant term q; every other contributing term is (q-1) times

    product_i lambda_(m_i)lambda_(n_i)
      pi_2^(sum m_i) pi_1^(sum n_i) hat(gamma)^(sum n_i 3^i),

with m_i,n_i nonnegative, not all zero, and sum_i(m_i+n_i)3^i a multiple of q-1. Cyclic carrying replaces three units at index i by one at i+1 modulo r; decreases total digits by two, preserves the residue and keeps a positive vector positive. Terminal digits in {0,1,2} must all equal 2. Hence sum(m_i+n_i)>=2r, with equality only if m_i+n_i=2 at every i. The unique weight-2r term (weight sum m_i+3 sum n_i) has all m_i=2,n_i=0. Its coefficient is a unit. The constant term has valuation 6r, and all other terms have higher valuation. This proves the first assertion.

In A_gamma-A_delta, the terms with all n_i=0 cancel. The least possible weight is 2r+2, and exactly the terms with one n_i=1, its m_i=1 and other m_j=2 attain it. Modulo valuation 2r+3 the difference is

    (q-1) (1/2)^(r-1) pi_2^(2r-1) pi_1
      sum_i (hat(gamma)^(3^i)-hat(delta)^(3^i)).

All omitted terms have valuation at least 2r+4 by the carry parity and weight bound. Equality of A's therefore forces equality of absolute traces. This proves (4).

The normalized quadratic has one root of valuation 2r in K by scaling X=pi^(2r)Y and Hensel lifting the simple nonzero residual root; the other root q/alpha has valuation 4r. Both are fixed by zeta -> zeta^(-1), which preserves A and each valuation. Roots of unity in K are the products of +/-1 and ninth roots: prime-to-three torsion embeds in F3^*, and higher three-power torsion is excluded by the strictly larger cyclotomic degree. In the fixed real subfield only +/-1 survive. Therefore equal ninth powers of two normalized roots of the same valuation force the roots themselves equal (minus has distinct ninth power), hence equal A. Different valuations cannot collide, including the order-three quadratic Gauss roots of valuation 3r. Equation (3) now gives the exact primitive powered-root groups: for each distinct A, and each of its two roots, all and only characters with gamma in S_A={gamma:A_gamma=A}. No hidden cancellation with other groups is possible.

## 4. Exact Fourier criteria

For any target set, summing its inverse character weights and grouping by alpha^9 gives the unique coefficients of the exponential expansion on n=a+9k after removing the factor alpha^a and the common q^(-3). This uses Vandermonde uniqueness on a tail. Any competing root with the same ninth power differs by a ninth root of unity. Hence the literal integer-weight formula holds iff every normalized group coefficient is rational for a=0, or belongs to Q(omega) for a=3,6. The coefficients are cyclotomic integers, so these conditions suffice (integer weights in Z or Z[omega], using the nine root phases and fixed normalization q^(-3), equivalently s=3-number of positions prescribed). All omitted common signs are immaterial.

For a=3e the root phase b^(-a)=psi(-e c d). The primitive numerator, for either normalized root of A, is therefore

    K_A(x,y,z)=sum_(c!=0,gamma in S_A) f(cx)^(-1)
       psi(-gamma cx-c^3(z-xy))
       sum_d psi(-c^3 x d^2-c^3(y+x^2)d-e c d).              (5)

For x=0 this equals q |S_A| sum_(c!=0:c^2 y=-e) psi(-c^3 z), which is rational: the summation is empty, the entire multiplicative group, or a pair +/-c. Thus only order-three characters can obstruct x=0. For a!=0 they are automatically in Q(omega). At a=0 their two powered groups have weights q sum_(eta(beta)=+/-1) psi(-beta y) when x=0, and vanish when x!=0 by summing lambda. If y=0 these are integers; otherwise they are q(-1 +/- eta(-y)G)/2. Since G^2=eta(-1)q, they are rational exactly when r even. This proves the full x=0 classification. Summing over y makes the order-three contribution vanish and the primitive contribution rational for x=0, proving the (T1,T3) assertion.

For x!=0, complete the d-square in (5), then put k=cx and use tr(B k^3)=tr(B^(1/3) k). This gives

    K_A = eta(-1) G H_A(D_full,e),
    H_A(D,e)=sum_(gamma in S_A) sum_(k!=0)
          eta(k) f(k)^(-1) psi((D-gamma)k+e^2/k).            (6)

Indeed the exponent after completing the square is c^3( y^2/x+x^3-z ) - e c (y/x+x) + e^2/(cx), yielding precisely the stated D_full. Complex conjugation and k -> -k give conjugate(H_A)=eta(-1) H_A, so eta(-1)G H_A is real. Therefore for every a the necessary/sufficient full criterion is

    H_A(D_full,e) in Q(omega) for every distinct A.          (7)

This uses that G lies in Q(omega) and is nonzero, and that real elements of Q(omega) are rational; order-three contributions vanish at x!=0.

For (T1,T3) with x!=0 sum (5) over y, selecting d=x. With k=cx this gives

    K_A(x,z)=q sum_(gamma in S_A)(A_(gamma-D_pair)-1).

The exact criterion at all three residues is

    L_A(D_pair):=sum_(gamma in S_A) A_(gamma-D_pair) in Q
       for every distinct A.                               (8)

Indeed the K_A are real and order-three contributions vanish after summing y. Equations (7),(8) need only q normalized gamma traces, not a census of q^3 characters or target triples.

## 5. Third-only and second-plus-third universal obstructions

For fixed y,z, sum (5) over x. Set k=cx, v=cd-k. Expanding in characteristic three gives the exponent (before the factor f(k)^(-1)) (1-e-v^2-gamma)k-e v-c^2 y v-c^3 z after taking traces. Thus

    K_A(y,z)=sum_(gamma in S_A) sum_v W(v) A_(gamma+v^2+e-1),
    W(v)=psi(-e v) sum_(c!=0) psi(-c^2 y v-c^3 z).          (9)

The autocorrelation is exact:

    sum_gamma A_gamma A_(gamma+t)=q^2 if t=0, else 0,       (10)

by Fourier orthogonality and f(k)f(-k)=1. If all K_A were in Q(omega), sigma would fix them. Multiplying them by A and summing, then applying sigma and sigma^2 and using (10), forces the three sums

    sum_(v:v^2=b) W(v), b in F3,

to coincide (the original b is 1-e, its two shifts are 2-e and -e). But modulo 1-omega every W(v) equals q-1=-1 in F3. The sums for b=0 and b=1 reduce to -1 and -2, respectively, since there are one and two roots. Contradiction. This proves universal failure of (T2,T3), without assumptions on r,y,z,e.

For T3 alone, summing (9) over y selects v=0. Put R(z)=sum_(c!=0)psi(-c^3 z), equal to q-1 if z=0 and -1 otherwise. Then

    K_A(z)=q R(z) |S_A| sigma^(e-1)(A).

Some A is not fixed by sigma: otherwise A_(gamma+1)=A_gamma for every gamma, and the inverse Fourier transform would force f(k)psi(k)=f(k) for every k, contradicting nontriviality of psi. The displayed nonzero multiple of a nonfixed A cannot belong to Q(omega) (the real cubic field has intersection Q with that field). Universal failure follows.

## 6. Exact classification when 3 does not divide r

By (4) each S_A lies entirely in one absolute trace class of gamma. If (7) holds, aggregate H_A(D,e) over the groups with tr(gamma)=t. Orthogonality on the trace hyperplane leaves only k=1,-1 (the annihilator of tr=0 is the prime field), giving

    (q/3) sum_(k=+/-1) eta(k) f(k)^(-1)
                    psi(D k+e^2/k) omega^(-t k).

If 3 does not divide r, f(1)^3=omega^r is nontrivial, and f(-1)=f(1)^(-1). Both displayed nonzero summands are in distinct nonzero zeta-exponent residue classes modulo 3. The basis {1,zeta,zeta^2} of Q(zeta) over Q(omega) proves the sum is not in Q(omega), a contradiction for every D. For (8), do the same after writing A_(gamma-D) as sum_k f(k)^(-1)psi((D-gamma)k). There is an additional rational k=0 term and no eta or reciprocal twist, but the same two independent nonzero basis terms give a contradiction. This proves the exact nonzero-first-trace failure theorem for every r prime to 3.

## 7. Frobenius valid family, counting, and necessary character constraint

With the canonical refinement (1), A_(gamma^3)=A_gamma, so all S_A are Frobenius stable. Substituting k^3 for k in (6) shows H_A(D^3,e)=H_A(D,e); likewise L_A(D^3)=L_A(D). Also sigma(H_A(D,e))=H_A(D-1,e), and sigma(L_A(D))=L_A(D-1). If D^(3^j)=D+1 or D-1, Frobenius invariance forces sigma-fixedness, hence (7),(8). This proves sufficiency.

Count these D. If their field degree is d over F3, Frobenius shifting D by a nonzero prime-field element must act with order three on its orbit. Thus 3 divides d, and a shift occurs at Frobenius exponent d/3 or 2d/3 modulo d. Write r=3^s m with 3 not dividing m. For each k=1,...,s consider the elements of F_(3^(3^k m)) satisfying D^(3^(3^(k-1)m))-D=+/-1. The additive map is the cyclic degree-three extension difference, whose kernel is the lower subfield and whose image is its relative trace-zero hyperplane (by dimensions). Both +/-1 have trace zero. Thus there are 2*3^(3^(k-1)m) solutions, all with degree of 3-adic valuation k. Conversely any degree d=3^k d0, d0 dividing m, with a Frobenius shift appears here because m/d0 is prime to three, so the indicated Frobenius exponent acts as one of the two order-three shifts. The levels are disjoint, proving N_r.

For necessity in (7), if every H_A is sigma-fixed, multiply by A and sum. Fourier orthogonality gives

    sum_A A H_A(D,e)=q sum_(k!=0) eta(k) psi(D k+e^2/k)=q S(D).

Applying sigma to the left (and then sigma^2) changes the argument on the right to D+1,D-1 while fixing the value, so S must agree at the three arguments. If e=0, S(D)=G eta(D) including D=0. If e!=0, e^2=1 and the elementary Salie identity is

    S(D)=G sum_(t^2=D) psi(2t).

To check it, Fourier transform in D at k: for k!=0 the right transforms to G sum_t psi(2t-k t^2)=q eta(k) psi(1/k), using G^2=eta(-1)q, and both transforms vanish at k=0. The normalized value S/G equals 1 at D=0, 0 at nonsquares, and 2 or -1 at nonzero squares (depending on tr(t)). Thus in either case equality requires D outside F3 and all three quadratic signs equal.

For (8), the second mixed moment gives the same necessary condition. By (1) and additive orthogonality,

    M(D)=sum_gamma A_gamma^2 A_(gamma-D)
        = q sum_(x,y) psi(-xy(x+y)+D(x+y)).

The terms with x+y=0 contribute q inside the last sum. Otherwise set s=x+y, t=x/s, so xy(x+y)=s^3 t(1-t), and sum over s!=0 by orthogonality. The result is M(D)=q^2 #{t:t(1-t)=D^3}=q^2(1+eta(1-D)). If all L_A are rational, applying sigma to sum_A A^2 L_A changes the argument of M to D+1 while fixing the value; repeat once. The same three-sign condition follows.

For D not in F3, the indicator of equal signs is one fourth of 1+eta(D)eta(D+1)+eta(D)eta(D-1)+eta(D+1)eta(D-1). Each pair product sums to -1 over F_q (count the solutions of Y^2=X(X+1), or complete the square). The three excluded D contribute a total 3 eta(-1) to the sum of the three pair products. Hence the number of permissible D is exactly C_q=(q-6-3 eta(-1))/4. Each nonzero x and each y gives a bijection z -> D_full; each nonzero x gives a bijection z -> D_pair. This proves the invalid-target lower bounds. For r=3, N_r=C_q=6, so the sufficient condition is exact.

## 8. Exact diagnostic, scope, and next question

[Diagnostic](../sims/ternary_third_subsets_agent40.py), [receipt](ternary-third-subsets-check-agent40.txt): exact integer cyclotomic arithmetic and exhaustive normalized D for r=1,...,6. It verifies the refinement cocycle and cube character, norm valuations in (4), trace stratification, and tests (7),(8) over the distinct exact A groups. For r=6 the Frobenius family is exactly the valid family: 18 D for each test, with no numerical root matching. This is a finite extension-degree certificate, not the proof of any infinite quantifier. Analytic necessity for every r divisible by three remains open; no assertion that the full and pair criteria always coincide beyond the proved cases.

Primary context: Granger [arXiv:1610.06878](https://arxiv.org/abs/1610.06878) already computes example ternary curves for L=3; the classical curve/count and Artin-Hasse machinery is prior art. A bounded 2026-12-05 title/characteristic/third-trace/rational-weight search did not identify this exact literal integer-weight classification. Original accepted V6 scope and novelty of its disproof were previously independently reviewed; this companion's broader priority still requires separate review. This is not an additional original solution.
