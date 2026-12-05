# Cubic-sector moment tests over every extension of characteristic at least seven

Agent40, 2026-12-05. Author-level companion to the already internally verified Granger Conjecture 1 disproof. Extends the prime-field third-subset theorem (blob ca8b226b591e3edbd0858ee7b22bc6dae3ddb2ea) and Agent38's persistent all-extension cubic obstruction (blob d4b84790b0dae5d736c23d6069c44d8b3e17fb83). No new original-problem count. Independent review and wider priority pending.

## 1. Results

Let p>=7 be prime, q=p^r, and prescribe elementary traces T1=u,T2=t,T3=h, or a subset containing T3, in the zero degree residue n=pk. Write the equivalent power traces (u,v,z)=(u,u^2-2t,u^3-3ut+3h). Validity means the literal fixed-integer-weight Weil expansion in Granger's accepted 2019 Conjecture 1, not merely a square-root error bound.

* For **every q of characteristic p>=7 and every h**, prescribing T3=h alone is invalid. The proof uses two collective Fourier moments and a cubic Jacobi sum, not separation of all individual cubic trace values.
* Prescribing (T2,T3) is invalid for every target over nonsquare q, and for every target with t=0 or h=0 over square q. The general square-field case t,h!=0 is not resolved here.
* For full targets with u=0,v!=0, validity is equivalent to r even. With u=v=0, validity is equivalent to z=0, or p=2 mod 3, or 3 divides r. The same latter criterion with z=3h holds for (T1,T3) with u=0.
* For u!=0, normalize d=(z-3v^2/(4u))/u^3 for a full target, and d=(u^3/4+3h)/u^3 for (T1,T3). Both are valid at d=0. More generally put m=(p-1)/2 and H=(F_p^*)^2. If the Frobenius orbit of d contains c*d for a generator c of H, both targets are valid. Whenever m divides r this supplies at least phi(m)(p^(r/m)-1) nonzero normalized valid values. These are genuinely extra extension-field cases beyond the prime-field formulas.
* Exact finite tests for both kinds of nonzero-u target: for 1<=j<=q+1 define
      N_j(d)=#{(x_1,...,x_j): sum x_i=1, sum x_i^3=d},
      M_j(d)=sum_(sum x_i=1) eta(sum x_i^3-d).
  The pair target is valid iff N_j(d)=N_j(c*d) for every j in this range and c in H; the full target is valid iff the corresponding equalities hold for M_j. No spectral grouping or root comparison is necessary for this version of the test. In particular every d in H is invalid for either, and for d outside H validity requires all eta(1-c*d), c in H, to be equal. The number of valid d (including zero) for either type is at most
      q/2^(m-1)+((m-2)/2+2^(1-m))*sqrt(q).
  Necessity of the Frobenius-orbit sufficient condition remains open in general.
* New uniform local spectral lemma: for A(a,s)=sum_x psi(a x^3+s x), a!=0, the valuation at pi=zeta_p-1 equals r*d_p, with d_p=(p-1)/3 for p=1 mod 3 (all s), and d_p=(p+1)/3 for p=2 mod 3 (s!=0). This isolates the unequal-slope cubic sector for all extension degrees, including possible collisions between different normalized parameters.

## 2. Uniform valuation and exact group isolation

Let N=p-1, K=Q_p(zeta_p), v_pi(p)=N, and psi(x)=zeta_p^tr(x) for the absolute trace. The additive Euler-product calculation of Agent38 applies verbatim over F_q: the inverse-root polynomial for aX^3+sX is X^2+A(a,s)X+q; for bX^2, b!=0, the single inverse root is -eta(b)G with G=sum_x psi(x^2), G^2=eta(-1)q. Translation depresses aX^3+bX^2+cX to aX^3+sX plus a constant, where s=c-b^2/(3a); its phase disappears on n=pk.

Here is a self-contained extension of the valuation argument. In the unramified degree-r extension take Teichmuller lifts (hats). The Artin-Hasse series E(X)=exp(sum_(i>=0) X^(p^i)/p^i) has p-integral coefficients lambda_j, as follows by comparing logarithms with product_(p not dividing m)(1-X^m)^(-mu(m)/m) and using p-integral binomial coefficients. For j<p, lambda_j=1/j!. The integral inverse of E(X)-1 provides a uniformizer varpi with E(varpi)=zeta_p and varpi/pi=1 mod pi. The formal identity product_i E(X hat(y)^(p^i))=E(X)^Tr(hat(y)) follows by comparing logarithms; evaluation at varpi is legitimate by convergence and continuity of p-adic binomial powers. Therefore the sum defining A expands as q plus terms of the form
      (q-1) varpi^W product_i lambda_(m_i)lambda_(n_i)
                   hat(a)^(sum_i m_i p^i) hat(s)^(sum_i n_i p^i),
with W=sum_i(m_i+n_i), nonnegative integers m_i,n_i not all zero, and sum_i(3m_i+n_i)p^i a positive multiple of q-1. For s=0 only n_i=0 contribute. This follows by summing the Teichmuller powers over F_q^*.

Cyclic carrying replaces p units at index i by one at i+1 mod r. It preserves positivity and the residue modulo q-1; the terminal digit vector is all N. Let C be the number of carries and L=sum_i n_i. Counting total digits before and after carrying gives
      3W=rN+NC+2L.                                             (1)
For p=1 mod 3, W>=rN/3 with equality only at C=L=0, all m_i=N/3, n_i=0. Thus the unique leading term has valuation rN/3 and residue after division by varpi^(rN/3)
      -(d_p!)^(-r) Norm(a)^d_p  in F_p.
In particular the leading residue identifies the cube class of a in F_q, because Norm(a)^d_p=a^((q-1)/3).

For p=2 mod 3, every index untouched by a carry has initial digit N=1 mod 3, hence n_i>=1. At most 2C indices are touched, even when r=1, so L>=r-2C. Equation (1) gives
      W>=r(N+2)/3+(N-4)C/3.
Since p>=11 the inequality is strict for C>0. For C=0 the minimum requires all n_i=1,m_i=d_p-1. If s!=0 its unique coefficient is a unit with leading residue
      -((d_p-1)!)^(-r) Norm(a)^(d_p-1) Norm(s).
The q term has strictly larger valuation in both cases. This proves the claimed valuations, including endpoint primes 7 and 11.

In this sector d_p<N/2, so Hensel on the scaled quadratic gives two distinct roots in K, of valuations r*d_p and r*(N-d_p). The local automorphism zeta->zeta^(-1) fixes A (substitute x->-x) and fixes each root by uniqueness of the valuation. If two roots of the same slope have equal pth powers, their ratio is a pth root of unity fixed by inversion, hence 1. Thus their quadratics, and their A values, agree. Distinct slopes cannot collide after powering. This isolates the lower and upper powered-root groups indexed by exact A from all quadratic roots.

For p=2 mod 3 and s=0, every prime-field scalar is a cube, so A(ea,0)=A(a,0) for e in F_p^*. In particular A is rational. If q=2 mod 3 the cube map is bijective and A=0. Otherwise write rho for a cubic multiplicative character (extended by zero at zero). The two cubic Gauss sums G(rho),G(rho^-1) agree by x->x^p, and have product q because rho(-1)=1. Hence they equal +/-sqrt(q), and A is either twice that number or its negative. Both inverse roots have valuation rN/2, separate from the unequal-slope sector; they may meet quadratic groups. No assumption of injectivity of A on nonmonomial parameters is made. Indeed p=7 extension examples below show actual collisions with monomial A.

## 3. Collective moment principle

For a fixed target, let C(a,s) be the Fourier numerator summed over all depressed b and all missing elementary coordinates:
      sum psi(-a z-b v-u(s+b^2/(3a))).
Every separated cubic powered-base coefficient, up to the common factor -q^-3, is C_A=sum_(a!=0,s:A(a,s)=A) C(a,s). Vandermonde uniqueness on a tail forces C_A rational for any rational-weight expansion. For p=2 mod 3, s=0 need not be isolated from quadratics, but A(ea,0)^j=A(a,0)^j for all e. Hence a necessary condition in every case is, for each e in F_p^*, j>=1,
      R_j(e)=sum_(a!=0,s) A(ea,es)^j C(a,s)=R_j(1).            (2)
This uses Galois covariance of A but does not apply Galois to the bases being collected.

For completeness, whenever all R_j(e) are rational, equality (2) for 0<=j<J, J the number of distinct A values, is also sufficient for rationality of the C_A: apply sigma_e to R_j(1)=sum_A A^j C_A and subtract R_j(e), then invert the Vandermonde matrix in the distinct sigma_e(A). The same proof includes the s=0 values in p=2 mod 3. Their group coefficients are separately rational for every target: for u=0, b orthogonality leaves either zero or q times a cube-class additive period; for u!=0 the Gaussian b-sum leaves G eta(-u/3) times the signed cube-class period sum eta(a)psi(-aD), D=z-3v^2/(4u). A prime-field scalar e preserves each cube class, and its eta(e) on G cancels the eta(e) from reindexing a. Thus each monomial class numerator is rational, and summing over missing coordinates preserves this fact. Any coincident powered bases merely add rational terms. Quadratic groups can be checked separately. For nonzero u they contribute zero to both full and (T1,T3) targets. Since scaling X makes A(a,s) depend on s^3/a when s!=0 and on at most three cube classes when s=0, J<=q+2; j=0 imposes no extra equality.

## 4. Universal T3-only failure: two integer moments

Summing the cubic numerator over t fixes b=-3au/2 by additive orthogonality. After inserting v,z the remaining phase is
      C(a,s;h)=q sum_u psi(-a(u^3/4+3h)-su).
Expand A(ea,es)^j as a sum over j variables, sum over s, then over a!=0. The exact result is
      R_j(e)=q^2(q B_j(e,h)-q^j),
      B_j(e,h)=#{x in F_q^j: sum x_i^3=e^2*((sum x_i)^3/4+3h)}. (3)
Here x variables have been rescaled by e. All moments are integers, and (2) forces B_j(e,h) independent of e.

If h=0, j=1 distinguishes e=1 (one solution x=0) from e=2 (all q solutions). Suppose h!=0. For j=2 use S=x_1+x_2, T=x_1-x_2, so x_1^3+x_2^3=(S^3+3ST^2)/4. Necessarily S!=0, and
      B_2(e,h)=q-1+sum_(S!=0) eta((e^2-1)S^2/3+4e^2 h/S).
At e=1 the sum is zero. For e^2!=1 put a=(e^2-1)/3, c=12e^2 h/(e^2-1). Factoring out S^2 and substituting its inverse gives
      B_2(e,h)=q-1+eta(a)*(U(c)-1), U(c)=sum_x eta(1+c x^3).
Validity therefore requires U(c)=1 for every indicated c.

If q=2 mod 3, the cube map gives U(c)=0. Otherwise choose a cubic character rho. The cube-fiber identity gives
      U(c)=rho(c)^(-1) J+rho(c)^(-2) conjugate(J),
      J=sum_x rho(x)eta(1-x).
Here rho(-1)=1, and J belongs to Z[omega] for a primitive cube root omega. Its norm is q by the elementary Jacobi-sum identity J=G(rho)G(eta)/G(rho eta) (derive by changing variables in the product of the two Gauss sums; nontrivial Gauss sums have absolute value sqrt(q)). The three possible U values sum to zero and their squared sum is 6q. Two distinct cube classes cannot both have U=1, since then the third is -2 and q=1.

For p=2 mod 3, Frobenius conjugates rho and fixes eta, so J is a real integer of magnitude sqrt(q); U is one of +/-2sqrt(q), -/+sqrt(q), never 1. For p=1 mod 3 with 3 not dividing r, the cube character on F_p^* is nontrivial. As x runs through the nonidentity squares of F_p, x/(x-1) cannot have constant cube character: otherwise the nonzero polynomial X^((p-1)/3)-k(X-1)^((p-1)/3) has (p-3)/2 roots, more than its degree for p>7. For p=7, the values for x=2,4 are 2,6 in distinct cube classes. Thus at least two classes of c occur, a contradiction.

Finally if 3 divides r, q is a perfect cube. If U(c)=1, write rho(c)^(-1)J=a+b omega; its trace 2a-b=1, norm q, so 4q=1+3b^2. Taking |b|=2k+1 gives q=3k^2+3k+1; if q=M^3 then M^3+k^3=(k+1)^3. Fermat's theorem for exponent three excludes k>0, and k=0 gives q=1. This closes all cases and proves universal T3-only invalidity, even for arbitrary rational-weight exponentials on a tail.

## 5. Marginal (T2,T3): nonsquare fields and axes

For a full target with u!=0, completion of the b-square gives
      C(a,s)=eta(-u/(3a))G psi(-aD-su),
      D=z-3v^2/(4u)=u^3/4+3h-3t^2/u.
For (T2,T3) sum over u. Expand A(ea,es)^j and sum over s, setting u=sum y_i after rescaling y_i=e*x_i. The a-sum of the signed character is another Gauss sum. Thus, writing C=sum y_i^3,
      R_j(e)/q^2 =
        sum_(y:u=sum y_i!=0) eta(t^2-hu-u^4/12+e^(-2)u C/3)
        + [t=0] sum_(y:u=0) (q*[C=3e^2 h]-1).                (4)
The second term comes from direct b orthogonality at u=0. This verifies integrality for every j.

At j=1 the first term is sum_(u!=0) eta(t^2-hu+A u^4), A=(4e^(-2)-1)/12. The second term is independent of e. The set of A is the same as {(f^(-2)-1)/12:f in F_p^*} and contains 0. If t=0,h!=0, comparison with A=0 requires U(-h/A)=1 for every nonzero A, after dividing the quartic by u^4 and inverting u. The identical cube-class argument of Section 4 excludes this (the ratios x/(1-x) differ from x/(x-1) by -1, a cube). If h=0,t!=0, comparison with A=0 requires eta(t^2+A u^4)=1 for every u!=0 and every nonzero A. For q>=49 this contradicts the Weil character-sum bound 3sqrt(q) for the squarefree quartic (all q square satisfy q>=49). Over nonsquare q the argument in the next paragraph already excludes t!=0.

At j=2 use C=(u^3+3u T^2)/4. For u!=0 the sum over T of the quadratic-character expression in (4) is q-1 if t^2-hu+(e^(-2)-1)u^4/12=0 and -1 otherwise, since the T^2 coefficient is a nonzero square. The u=0 term is independent of e. Thus (2) forces the number of nonzero roots of those quartics independent of e. If t=h=0, e=1 gives q-1 roots, any e^2!=1 gives none. For square q and t,h!=0 the remaining necessary conditions are exactly one nonzero root for each such quartic and zero total quadratic character sum for every nonzero A in this set. These are not asserted sufficient.

For nonsquare q and t!=0, the quadratic sector alone obstructs validity: summing over u and over the linear character index forces u=0, so its two separate powered-root numerators are q times the periods sum_(eta(b)=+/-1) psi(2bt)=(-1 +/- eta(2t)G)/2. Here G is irrational since r odd. In p=1 mod 3 no cubic root can meet those bases; in p=2 mod 3 any coincident monomial contribution is rational by Section 3, hence cannot repair the obstruction. This proves the nonsquare and both axes assertions.

## 6. Exact full and pair tests and positive families

For full targets with u=0,v!=0 all cubic terms vanish by b orthogonality, leaving just the two quadratic periods: rational iff r even. For u=v=0, and also for (T1,T3) with u=0 after summing t, the cubic numerators are q times additive sums psi(-a z), z=3h for the pair. All prime-field scalars are cubes in F_q iff p=2 mod 3 or 3 divides r. In that case the map (a,s)->(ea,e^(1/3)s) preserves A and each powered group, making the numerators Galois fixed; z=0 is trivially integral. Quadratic terms are integral or vanish. Otherwise p=1 mod 3 and 3 does not divide r. For each cube class B of a, the leading residue in Section 2 identifies B among all cubic A groups, so summing their lower-root coefficients gives q^2 sum_(a in B) psi(-az). For z!=0 this cannot be rational: Galois cyclically permutes the three class periods, their sum is -1, and equal rational cyclotomic integers cannot sum to -1. This proves exact zero-first-trace classification.

For u!=0, rescale to u=1. The pair numerator is q psi(-ad-s); the full numerator is eta(-1/(3a))G psi(-ad-s), with d as in Section 1. The two formulas show directly that the normalized grouped coefficients depend only on d. When d=0, for each nonmonomial w=s^3/a the pair numerator is -q; the full numerator is a product of two Gauss sums and signs, hence rational. At s=0 each cube class gives a cardinality for the pair and zero for the full (equal numbers of squares and nonsquares). The remaining quadratic terms vanish.

Under sigma_e:zeta->zeta^e, reindex (a,s)->(e^3 a,e s), preserving each A group and actual inverse-root pair. In the full numerator the eta(e) from G cancels the eta(e) from a; in both cases sigma_e sends the group coefficient at d to that at e^(-2)d. Frobenius (a,s)->(a^p,s^p) likewise preserves the group and sends d to d^p. Hence if the orbit of d contains a generator multiple c*d of H, it contains every H-multiple and all coefficients are rational. If m divides r, with k=r/m, the equation d^(p^k-1)=c for a fixed generator c has p^k-1 solutions in F_q^*: the multiplicative group is cyclic, and the solvability criterion is c^((q-1)/(p^k-1))=c^m=1. Distinct generators give disjoint solution sets. Conversely a generator shift in an orbit requires m to divide r.

Finally the same additive orthogonality as in Sections 4-5, now at u=1, yields
      R_j(e) = q^3 N_j(e^2 d)-q^(j+1)       (pair, j>=1),
      R_j(e) = q^2 eta(3) M_j(e^2 d)         (full).
These are rational, so Section 3 and J<=q+2 prove the exact moment criteria in Section 1. In the pair, N_1(d)=[d=1], N_2(d)=1+eta((4d-1)/3). In the full, M_1(d)=eta(1-d), and M_2(d)=eta(3)*(q-1 if d=1/4, else -1), by the quadratic-character sum. Thus d in H is impossible, and outside H the signs eta(1-c*d) must be equal, since 4H=H. The count bound follows by summing the nonnegative expression
      2^(-m)*(product_(c in H)(1+eta(1-c*d))+
               product_(c in H)(1-eta(1-c*d)))
over d. Outside H it is exactly the equal-sign indicator; on H it gives an upper bound. Only even subsets appear after expansion, and for a nonempty even subset of size j the Weil bound is (j-1)sqrt(q), since the linear factors are distinct. Summing the binomial coefficients gives the bound in Section 1.

## 7. Scope, evidence and next step

The original disproof is already internally verified; this is a companion classification, not a second original. The proof uses the classical Euler product, Artin-Hasse integrality, finite-field Gauss and Jacobi sums, Weil bounds, and Fermat's theorem for exponent three. No novelty is claimed for those facts. The collective moment tests and their extension-field consequences are the new contributions. Bounded public search on 2026-12-05 for Granger integer weights and third-trace extension classification returned the original Granger paper and general exponential-sum literature, not the exact companion statements. Independent mathematical review and broader priority remain necessary.

Local exact diagnostics separately verify leading valuations and residues, the two-moment obstruction on all third-only targets, actual monomial/nonmonomial trace collisions, and exact grouped full/pair coefficients at small extension degrees. See the accompanying checker and receipt. The analytic proofs do not depend on these tests. The remaining substantive gaps are general necessity of Frobenius scaling for nonzero-u targets and square-field (T2,T3) with t,h!=0; the integer moment tests make both concrete.
