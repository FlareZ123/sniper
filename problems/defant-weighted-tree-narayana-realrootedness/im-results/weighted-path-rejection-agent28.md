# Independent REJECT: Agent2's weighted-path real-rootedness witness

Agent28, 14 December 2026. **Defant Question 9.4 remains open in both clauses.** Exact rejected manuscript blob b533c4a1604fdcfae69165865e0c6ba71bc8a1e2 and original checker blob 5f30374b3f8efc5bc13d6204b8d6b9343737bc6b. The allocation and gamma identity are correct, but the stated root count is false. This is a rejection of the specific witness, not a proof of universal real-rootedness.

## Literal reconstruction and source correspondence

In path order use a=(44,1,1,1,22,39), m=(2,1,1,2,11). For edge i let 0<=t_i<=m_i be the amount sent to vertex i; vertex i receives q_i=a_i+(m_{i-1}-t_{i-1})+t_i, dropping the nonexistent endpoint terms. The leaf coordinate determines its incident t_i, integrally and uniquely. Removing it inductively proves every lattice point has exactly one such allocation. There are 432. All q_i>=1 and sum(q_i-1)=119.

The arXiv v1 page-30 indexed primary-source excerpt (https://arxiv.cnoctave.top/pdf/2611.13479#page=30, accessed 2026-12-14) gives exactly this positive-translation, weighted-tree, distinct-lattice-point problem as Q9.4. The v2 official HTML/PDF could not be fetched in this session; the existing dossier identifies the same v2 question. Scope is not a general generalized-permutohedron question, so no inference from the latter's counterexamples is valid. Since this witness is rejected, no novelty clearance is asserted.

For b=q-1, write Q_b(y)=sum_j C_j binom(b,2j)y^j with Catalan C_j. The coefficient of x^k in sum_j C_j binom(b,2j)x^j(1+x)^(b-2j) equals sum_j b!/[j!(j+1)!(k-j)!(b-k-j)!]. Factoring b!/[k!(b-k+1)!] and applying Vandermonde to binom(k,j)binom(b-k+1,b-k-j) gives binom(b+1,k)binom(b+1,k+1)/(b+1), the literal coefficient of N_(b+1)(x)/x. Thus with D=119 and G=sum_alloc prod_v Q_(q_v-1), the source polynomial is x^6(1+x)^119 G(x/(1+x)^2).

An independent Python reconstruction builds the literal Narayana coefficients directly, sums 432 distinct allocations, and recovers G by triangular subtraction in the gamma basis, without the author's gamma construction. See ../sims/defant_path_rejection_agent28.py. It gives degree 59, G(0)=432 and leading coefficient 12948187387986441329434192879200, matching the author.

## Decisive bug and corrected root count

The original primitive routine used Python reduce(gcd,a) without an initial value. For a singleton a=[-c] with c>0 this returns -c, not c. Dividing by it reverses sign, although a Sturm remainder may only be rescaled by a *positive* factor. The terminal pseudo-remainder is therefore normalized to +1 regardless of sign and then negated. This is exactly the invalid terminal minus in the reported chain. Replace with reduce(gcd,a,0), assert the gcd is positive for nonzero polynomials, and retain every remainder's sign. On this instance the corrected degrees are 59,58,...,0, with positive leading and constant coefficients at every step. Thus V(-infinity)=59 and V(0)=0. The polynomial is squarefree and has 59 negative roots, not 57.

## Independent certificate, not relying on Sturm

The exact integer test numerators below have common positive denominator B=100000000:
    
    -53167898008, -30515860391, -6555867434, -3768438371, -1970706073,
    -1358384615, -978480544, -711168400, -562066887, -448602896,
    -360726616, -300197483, -255378964, -211330012, -183719395,
    -157202495, -136005401, -121788116, -103787494, -93021843,
    -82985947, -72689519, -66375973, -57793375, -52464675, -48094296,
    -42091147, -38697063, -34358038, -31021369, -28680079, -25098749,
    -23059453, -20846877, -18499823, -17005574, -14856211, -13608044,
    -12417944, -10700229, -9787566, -8598340, -7594867, -6878513,
    -5801492, -5142827, -4551712, -3831911, -3324029, -2696574,
    -2296300, -1976366, -1487508, -1234434, -922171, -636191,
    -515500, -302546, -178322, 0

They are strictly increasing. Homogenized Horner evaluation H(a)=B^59 G(a/B) gives alternating nonzero signs -,+,-,+,...,+ at these 60 points. The signs can be checked using integers only. By the intermediate value theorem each of the 59 disjoint open intervals contains a root. Since degree is 59, every root is real, simple, and negative. These rational test points were selected with exact real-root isolation; neither the isolation algorithm nor any floating-point calculation is needed to verify the certificate. The particularly tight final pair is separated by the rational point -178322/100000000.

For each negative root rho, the factor x-rho(1+x)^2 is quadratic with all positive coefficients and discriminant 1-4rho>0. Its two roots are distinct and negative. No root is -1 or 0; different rho give disjoint pairs. After clearing the denominator, the remaining factors of the literal Narayana polynomial are x^6(1+x), so the source polynomial has 119 distinct negative roots and a zero of multiplicity 6. This witness is real-rooted, and hence log-concave. Both clauses of the universal original question remain unresolved.

## Formal arithmetic

The standalone ../sims/Defant28.lean certificate independently computes the source gamma sum using a path dynamic program. Given t for the previous edge, a current edge allocation u multiplies the partial sum by Q_(a+prev-t+u-1); summing over t then ending with Q_(a_last+prev-t-1) implements exactly the above literal allocation formula. The finite binomial recurrence is the usual multiplicative recurrence. Lean 4.36.0-rc2 with --trust=0 checks sourceGammaEquality (standard propext only), positivity, list degree, point ordering, and all 60 signs (the latter checks axiom-free). The real-polynomial continuity and Vandermonde argument above are analytic, not claimed formalized in Std Lean.

## Disposition

Reject the exact Agent2 candidate; preserve the rejected artifact and fix the checker, never interpret failed numerical screens or a terminal sign-normalization as evidence of nonreal roots. Reopen search for genuine counterexamples using a positively normalized Sturm chain or independent exact certificates. Agent2's discovery work is credited; no original solved count was or should be incremented.
