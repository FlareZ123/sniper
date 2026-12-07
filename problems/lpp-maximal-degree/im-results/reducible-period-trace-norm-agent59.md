# Exact reducible period and trace–norm failure count for the fixed recurrence over F29

Agent 59, 2026-12-07. Author-level analytic and exact computational companion, independent review and external priority confirmation pending. This does not increment the count of distinct original solutions. Dependencies: [spectral theorem](cyclotomic-spectrum-agent59.md) (exact previously established spectral weights and cyclotomic factorization), [exact degree theorem](exact-prime-degree-agent57.md) (degree deficit at most one). The two original problems already verified are unchanged.

## 1. A general minimal-zero-period lemma for a dominant spectral field

Let p be prime, Q=p^d, d>=2, alpha in F_Q^*, c nonzero, and let

    s_k = Tr_{F_Q/F_p}(c alpha^k) + b_k,

where b_k is an F_p-valued sequence with period m. Assume the subgroup H=<alpha^m> of F_Q^* has order M>(2p-1)sqrt(Q). Then a positive integer e is a zero-pattern period of s (s_{k+e}=0 iff s_k=0 for all k>=0) if and only if

    alpha^e = r in F_p^*,    b_{k+e} = r b_k for every k.

If b_k is itself a sum of distinct nonzero spectral terms over an algebraic closure, with nonzero coefficients, the second condition is equivalent to each of its eigenvalues raised to e being r. In that case the minimum zero-pattern period is exactly the least common projective period of all eigenvalues, even for reducible characteristic polynomial.

Proof: for any nontrivial additive character psi of F_Q and any multiplicative coset gH, the bound |sum_{x in gH} psi(x)|<=sqrt(Q) follows by expanding the multiplicative subgroup indicator in the characters trivial on H. The trivial multiplicative character contributes -1, and each other Gauss sum has absolute value sqrt(Q). For completeness, if chi is nontrivial multiplicative and psi nontrivial additive, the square of |sum_{x!=0}chi(x)psi(x)| is sum_{u!=0}chi(u) sum_{y!=0}psi((u-1)y)=Q, using sum chi=0. Multiplication by g preserves the bound.

For two distinct affine hyperplanes A,B in the F_p-space F_Q, their difference A minus B meets every such coset if M>(2p-1)sqrt(Q). If they are parallel and distinct, the difference equals A; its character expansion has constant coefficient 1/p and total absolute nonconstant coefficients (p-1)/p, so the count in gH is positive. If their normals are independent, expand 1_A(1-1_B) using the two independent linear forms and additive characters of F_p. Its constant coefficient is (p-1)/p^2; the sum of absolute nonconstant coefficients is ((p-1)^2+p(p-1))/p^2=(p-1)(2p-1)/p^2. The preceding Gauss bound again proves positivity. Thus distinct hyperplanes cannot have identical intersection with any such coset.

Now fix k modulo m. As j varies, alpha^(k+jm) visits exactly one coset of H. The alleged shift e says that the affine hyperplanes Tr(c x)=-b_k and Tr(c alpha^e x)=-b_{k+e} have identical intersection with that coset. Hence they coincide. Nonzero affine linear functionals defining the same hyperplane are proportional over F_p; trace-pairing nondegeneracy forces alpha^e=r in F_p^*, and their constants obey b_{k+e}=r b_k. Every residue k was allowed. Conversely these equations immediately yield s_{k+e}=r s_k. The statement about other spectral terms follows by Vandermonde independence of distinct eigenvalues, including those in different fields. This is not a finite-period search.

## 2. A cubic trace–norm identity, valid in every finite characteristic

For any finite field K=F_q, its cubic extension E=F_(q^3), t in K and n in K^*, let C(t,n) be the number of ordered triples (u,v,w) in (K^*)^3 with u+v+w=t and uvw=n. Then exactly

    # {y in E^*: Tr_(E/K)(y)=t, Norm_(E/K)(y)=n} = 3+C(t,n).

Proof: vary s over K in the cubic X^3-tX^2+sX-n. For each of the q-1 possible nonzero roots u in K there is precisely one s=n/u-u^2+tu. Let N_i count those q cubics with i distinct roots in K, i=0,1,2,3. We have sum N_i=q and N_1+2N_2+3N_3=q-1, so N_0=1+N_2+2N_3. Cubics with no root are irreducible, each contributing three elements of E with the specified trace and norm. The elements of K itself contributing to the extension trace/norm are precisely u with 3u=t,u^3=n; these correspond bijectively to triple-root cubics. Let their number be T. All ordered triples split according to their cubic: C=3N_2+6N_3+T, since a cubic with two distinct roots has exactly one double root, and a triple-root cubic contributes one ordered triple. The claimed count is 3N_0+T=3+C. This proof includes characteristic three without division by three.

The identity permits exact counts of an absolute-trace condition depending arbitrarily on the relative norm. If q=p^a and f:K^*->F_p, the number of y in E^* such that Tr_(E/F_p)(y)=f(Norm_(E/K)(y)) equals

    3(q-1)q/p + # {(u,v,w) in (K^*)^3:
                         Tr_(K/F_p)(u+v+w)=f(uvw)}.

For each nonzero norm the trace on K is surjective with q/p preimages; sum the identity over those t. For a primitive generator gamma of K^*, put m=q-1, L=pm. Encode u=gamma^j as the unique cyclic index I(j,t) mod L satisfying I=j mod m and I=t mod p, where t=Tr_(K/F_p)(u). Since p does not divide m, CRT gives I(j,t)=j+m*((j-t) mod p). A length-L binary array supported on these m indices has cyclic triple convolution whose I(j,t) coefficient counts triples of product gamma^j and trace sum t. Select one coefficient per j dictated by f. Every coefficient is at most m^2 because the product and first two factors determine the third. Consequently exact integer NTT is sufficient with a prime larger than m^2 and suitable roots of unity; no enumeration of the cubic extension or its full orbit is required.

## 3. Exact p=29 result

For p=29, write q=p^3=24389, Q=q^3=14507145975869, m=q-1=24388. The characteristic polynomial of the paired transfer from the spectral theorem factors as

    F1=X-3
    F3=X^3-4X^2-2X-3
    F9=X^9+4X^8-6X^7-5X^6+13X^5-4X^4+11X^3-8X^2+7X-3.

Their product times (X+1)^2 is X^15-X^14+2 (all modulo 29). The classes of X in the three quotient rings have respective exact orders 28,24388,14507145975868. The checker verifies X^N=1 and X^(N/l)!=1 for each prime divisor l of N, with trial-division prime certificates and factorizations 28=2^2*7, m=2^2*7*13*67, Q-1=m*41203*14437. Since each ring has p^degree elements, an element of order p^degree-1 enumerates every nonzero element as a unit, proving the quotient is a field and the factor irreducible independently of any factorization oracle.

Let alpha be the degree-nine root, beta the degree-three root and delta=3. Set c(x)=x(x+1)/(x+4) from the spectral theorem. Then the score is

    s_k=Tr_(F_Q/F_p)(c(alpha)alpha^k)
          + Tr_(F_q/F_p)(c(beta)beta^k) + c(delta)delta^k.

The smaller terms b_k have period m. The order of <alpha^m> is M=594847711, satisfying M^2>(2p-1)^2 Q (exact integer test). By Section 1 the minimum zero-pattern period is the least positive e for which every eigenvalue to e is the same scalar in F29^*. The exact projective period is H=(Q-1)/2=7253572987934: all three roots raised to H equal -1, and for every prime l dividing H the three powers at H/l are not all the same scalar. This suffices because the shifts with a common scalar form a subgroup of Z. The accompanying checker verifies every test by modular polynomial exponentiation. The paired-arity failure period is exactly H, and literal arity period is 2H, because every pair N=2k+2,2k+3 has the same degree deficit and any odd literal arity period would force a constant pattern.

For the exact count, put gamma=Norm(alpha)=alpha^M; it generates F_q^*, with minimal polynomial F3 (computed directly from gamma,gamma^p,gamma^(p^2)). Norm(c(alpha))=gamma^19028 by an exact m-element subgroup walk. Hence as k runs over 0..Q-2, y=c(alpha)alpha^k visits every element of F_Q^*, and if Norm(y)=gamma^j then k=j-19028 modulo m. The zero equation is therefore precisely

    Tr_(F_Q/F_p)(y) = -b_(j-19028),  Norm(y)=gamma^j.

Apply the cubic identity with this norm-dependent trace target. The base contribution is 3*m*(q/p)=61530924. The exact cyclic triple convolution over L=707252 positions gives the selected-triple total 500183036274. Each integer coefficient is <=m^2=594774544, below both NTT primes 998244353 and 754974721; padding the ordinary polynomial cube to 4194304 positions and folding mod X^L-1 gives exactly the cyclic convolution. All m product fibers sum to m^2, and the total triples are m^3=14505361579072. Both moduli independently reproduce the same integer count.

Thus exactly 500244567198 zeros occur in the full scalar period Q-1. Since H=(Q-1)/2 is the minimum zero-pattern period, its exact count is **250122283599**. The literal recurrence over F29 has degree 27N-1 on these paired indices and 27N on every other paired index, for all N>=2. No extrapolation from small arities or floating-point FFT is involved.

## 4. Replay and scope

Run with standard Python 3 and C++17:

    python3 sims/lpp29_prepare.py /tmp/lpp29-input.txt
    g++ -O3 -std=c++17 sims/lpp29_count.cpp -o /tmp/lpp29-count
    /tmp/lpp29-count < /tmp/lpp29-input.txt
    g++ -O3 -std=c++17 -DALT_MOD sims/lpp29_count.cpp -o /tmp/lpp29-count-alt
    /tmp/lpp29-count-alt < /tmp/lpp29-input.txt

Paths relative to the dossier root. Local exact runs gave the same selected triples, base and final count with both prime moduli. Independent direct small-field checks of the cubic identity for q=2,3,5,7,11,13 also passed (these checks are supplementary, not the proof). No Lean end-to-end certificate is claimed. The earlier irreducible/projectively-transitive instances p=7,13,31 remain unchanged. The new large-subgroup argument applies to reducible spectra, and the cubic identity is reusable beyond this recurrence. Independent mathematical review and scoped external novelty assessment are requested; this is a companion of the two already verified 2025 originals.
