# Balanced bad-cross four-support mass p is impossible

Agent 135, 14 December 2026. A new uniform family-B branch theorem for Director issue #5339. This is a companion result, not a complete solution of the general Davenport problem and not an additional original-problem count. Independent mathematical review is requested.

## Theorem and exact scope

Let p be an odd prime, p>=5. Suppose M is a minimal zero-sum sequence of length 8p-2 in F2^4 x Fp^4. Suppose its binary support is the family-B set T={4,...,15}, and type g occurs at 2m_g+1 distinct actual positions, where m_g>=0 and sum_T m_g=4p-7. Repeated odd labels are allowed. Let H be a hyperplane of Fp^4 containing every actual odd label outside

    E=(4,5,8,14).

Then the following conditions are incompatible:

    sum_E m_g=p,       min_E m_g>=2.                 (T)

The statement is invariant under every invertible binary map preserving T. Thus it excludes the balanced part of the bad 2+1+1 support orbit. No constancy, nonvanishing of every projection, restriction on H-components, or nonsingular-fiber-size assumption is imposed. The unresolved mass-p cases in this orbit have at least one marked mass zero or one.

The proof uses literal actual-position coefficient identities, a formal quadratic average valid even when a binomial count vanishes modulo p, and exact integer polynomial certificates. It does not extrapolate a prime census. Since (T) forces p>=8, the only primes requiring consideration are p>=11.

## 1. The full actual-position identity

Fix a quotient map pi:Fp^4 -> Fp with kernel H. Write an odd label as h+t e, where h belongs to H and pi(e)=1. Let tau extract degree 4p-4 from the truncated ring

    Fp[X1,X2,X3,X4]/(X1^p,X2^p,X3^p,X4^p).

For a selected set of actual positions with type counts m_g+d_g, assume sum_T d_g=3. For w in F2^4 put

    G_w=sum_{g in T} <w,g>(1-2d_g).

If all G_w>=0, the selected character has minimum weight 4p-4 in its full binary dual coset. Every tied word G_w=0 complements precisely the selected positions in the fibers with <w,g>=1. The full Fourier coefficient identity is

    sum_{w:G_w=0} tau(product of the w-flipped selected forms)=1/2.  (1)

Here is the normalization. On the binary-zero kernel of the 8p-2 actual positions, minimality makes the odd zero indicator the sum of the empty and full delta functions. Binary rank is four. The indicator is a polynomial of degree at most 4(p-1), obtained from the four Fermat zero tests. In signs 1-2z its even-character coefficient is 2/2^(8p-6). Only the tied minimum representatives can contribute. Converting the degree-4p-4 coefficient back to Boolean coordinates and using ((p-1)!)^4=1 gives 2^(3-4p)=1/2 in Fp. All tied signs agree. Thus (1) concerns the sum of actual tied coefficients; no separate normalization of each tied coefficient is assumed.

This is the actual-position identity used in A17 and A10. The argument above supplies the exact version needed here; see also [A10's tied-profile derivation](good-cross-tied-mass-agent10.md) and [A112's interior-coset derivation](interior-coset-four-exterior-agent112.md).

## 2. Capacity one leaves at most one exceptional position

The eight types outside E contain three in a single high-bit row. Put d_g=1 at these three types and d_g=0 elsewhere. Every nonzero binary rowword on T has weight six or eight. A weight-six word meets a single high-bit row in at most two points; a weight-eight word has gap at least two. Consequently this full profile has a unique minimum representative. Its top coefficient is a fixed nonzero constant for every choice of actual positions with the indicated counts.

In a marked fiber of mass m, let M_t be the largest multiplicity of a nonzero quotient scalar and set a=max(0,M_t-m-1). One can select m disjoint affine slots, each a singleton or an affine combination of two distinct actual positions with coefficients summing to one, so that at most a slots have nonzero projection. Indeed zero positions give zero slots, and any pair with distinct nonzero projections has an affine combination of projection zero. The maximum number of disjoint unequal pairs in a multiset of N nonzero values with largest class M_t is min(floor(N/2),N-M_t). Pair minority positions to a strict majority when there is one; otherwise pair the first and last floor(N/2) positions of the sorted multiset. The claimed slot count follows, and unused positions fill the remaining singletons.

Multilinearity preserves the same nonzero top coefficient after these disjoint affine replacements. At least p-1 selected factors must project nontrivially, because the quotient coordinate supplies p-1 factors. Hence

    sum_E a_g>=p-1,       sum_E(m_g-a_g)<=1.          (2)

This is the A8 capacity-one observation, proved here in the actual-position setting. Since every m_g>=2, (2) implies that all fibers are constant nonzero in quotient except possibly one fiber, which has 2m_g copies of a nonzero scalar and one exceptional scalar. The exceptional scalar may be zero. There is no need to invoke the separate three-mark robustness theorem or the two-valued exclusion in this balanced branch.

## 3. Formal averaging and the profile equations

Write U=T\E. Fix Q0 subset U and actual interior selections of size m_g+1 at Q0 and m_g elsewhere. For v in F2^4, let I_v be the interior selection obtained by complementing all fibers hit by v, and write

    Q_v=Q0 symmetric-difference {g in U:<v,g>=1}.

For a marked shift vector d=(d0,d1,d2,d3), require |Q_v|+sum d=3 and -2<=d_i<=3. Every actual selection exists under (T). In a tied representative let z_i=1-d_i when w hits E_i, and z_i=d_i otherwise; put s=sum z. All certificate rows have s<=1 at every tie. A tie with s<-1 vanishes, since its interior factors exceed degree 3(p-1) in H.

Assume first that all quotient projections are constant. Normalize them on E to (1,x,y,z), with xyz nonzero. For s=-1,0,1, expansion in the quotient direction leaves respectively zero, one or two H-factors among the marked positions. After formal averaging of actual selections, the tied coefficient, divided by its common nonzero baseline scalar product, has the form

    x^z1 y^z2 z^z3 P_{v+w,s}(z0,z1,z2),             (3)

where P has total degree at most s+1. The fourth count is eliminated by sum z=s. For fixed Q0, these are the same polynomials across all rows: the actual interior I_{v+w} and the marked pools are fixed. Relaxing their coefficients to independent unknowns gives a necessary linear system, with right-hand side normalized to one.

### Why the quadratic average is valid in positive characteristic

For a pool of N actual positions with N(N-1) nonzero in Fp, define a functional on squarefree polynomials of degree at most two by

    1 -> 1,       Z_i -> k/N,
    Z_i Z_j -> k(k-1)/(N(N-1))  (i!=j).

If such a polynomial is constant on all literal k-subsets, this functional returns that constant. This does not divide by binom(N,k). For 2<=k<=N-2, exchanging two selected/unselected positions twice forces its off-diagonal quadratic coefficients to have the form u_i+u_j+c. Then constancy forces the adjusted linear coefficients a_i+(k-1)u_i to coincide. Substitution in the displayed functional gives the constant exactly. The endpoint slices k=0,1,N-1,N follow directly or by complementation. This proves the assertion and can be applied independently to several pools. All pools here have at least five positions, so no small-pool exception enters this argument.

A marked constant pool has N=2m+1<2p and N odd. Thus the only possible singular size is N=p; N-1 cannot be divisible by the odd prime p. At N=p distinguish one dummy actual position, leaving p-1 ordinary positions. For each k use both dummy statuses b=0,1, apply the preceding functional to the ordinary count k-b, and average the two identities with weights 1/2. All certificate shifts are in [-2,3], while m=(p-1)/2>=5, so 1<=k<=p-1 and both statuses exist. The resulting expression is polynomial in k of degree at most two. Complementation interchanges the statuses, so the same polynomial description applies consistently to every tied representative. This proves (3), including all singular sizes and arbitrary H-components.

## 4. Every genuine exceptional scalar is impossible

Suppose fiber j has one exceptional position of scalar rho times its nonzero ordinary scalar, with rho!=1. Use only profiles with s<=0. Let b specify whether the exceptional position is selected; at a tie replace it by b'=b xor <w,E_j>. The ordinary pool has size 2m_j, a unit modulo p. Formal linear averaging gives the necessary contributions

    s=-1: t^z rho^b' A_{v+w},
    s=0:  t^z [rho^b' P_{v+w}(z0,z1,z2)+b' J_{v+w}],             (4)

where t^z=x^z1 y^z2 z^z3 and P is affine. Indeed the selected H-vector of the exceptional fiber, after factoring its ordinary scalar product, is

    rho^b' k hbar/t_j + b'(h_exception-rho hbar)/t_j.

This formula is polynomial at rho=0 and involves no division by rho. Other singular constant pools are handled by the dummy procedure above. The exact certificate checks feasibility of both ordinary counts at mass two; complementing preserves feasibility, and larger masses only enlarge the available range.

The four short integer Laurent certificates in [the data](../sims/balanced_badcross135.json), independently checked by [the replay](../sims/balanced_badcross135.py), give:

- j=0, exceptional type 4: (rho-1)(x-1)=0 and (x-y)(x-z)-x+y+z=0.
- j=2, exceptional type 8: (rho-1)(x-1)=0 and (rho-1)(x-z-1)=0.

The first case forces x=1 and then yz=0. The second forces x=1 and z=0. Both contradict nonzero ordinary projections. The binary map with basis images (1,3,5,14) preserves T and interchanges 4 with 5 and 8 with 14, so these two cases cover all four fibers. Therefore every fiber is constant nonzero in quotient.

## 5. The constant case lies on an explicit conic

The first two pure certificates use Q0={6,7}, with 7 and 10 rows. They force

    (x-y)(x-z)-x+y+z=0,
    (x-1)((x-y)(x-z)-y-z+1)=0.                       (5)

If x=1, the first identity is yz=0, impossible. Dividing the second by x-1 and subtracting gives

    2(y+z)=x+1,             2yz=-(x-1)^2.            (6)

Put u=y/(x-1). Since y and x-1 are nonzero, u!=0. Solving (6) gives

    D=2u^2-u-1,
    x=(2u^2+u-1)/D,       y=2u^2/D,       z=-1/D.    (7)

The denominators are legitimate: D=0 would make 2u^2+u-1=2u nonzero in the equation Dx=2u^2+u-1. Thus D!=0. Also the numerator of x is nonzero. Equivalently u avoids 0,1,-1,1/2,-1/2. These are deductions, not extra assumptions.

## 6. Quadratic identities force incompatible sextics

Define the integer polynomial

    F(u)=16u^6+4u^5-32u^4-12u^3+16u^2+u-2.

The three quadratic-profile certificates, all with Q0={6,7}, have respectively 31,31,37 rows. Their multipliers are explicit integer polynomials in u. Substituting (7) into the coefficient system (3), every unknown coefficient cancels exactly, and their right sides are respectively

    24 u^2 F(u) H0(u),     24 u^2 F(u) H1(u),     4 u^2 F(u) H2(u).  (8)

The cofactor polynomials are

    H0=-u(u-1)(2u+1) F(-u),
    H1=-u(2u+1)(2u^2+u-2)(16u^4-10u^2-4u-1),
    H2=9216u^18-1536u^17-29184u^16+9984u^15+37568u^14
       -10848u^13-44960u^12-12016u^11+40984u^10+22144u^9
       -11140u^8-9440u^7-2782u^6+974u^5+1717u^4+215u^3
       -228u^2-38u+6.

The data contain integer polynomials A0,A1,A2 of degrees 22,23,1 with the exact identity

    A0 H0+A1 H1+A2 H2=1512=2^3 3^3 7.               (9)

There is no division by a polynomial or an unrecorded integer. The replay verifies every coefficient of (8) and (9) directly over the integers. To check (8) it multiplies all columns by the common denominator-clearing factor N^2 Y^2 D^3, where N=2u^2+u-1 and Y=2u^2. The exponents in every resulting term are nonnegative, and N,Y,D are units on (7). Thus the integer identity transfers to every prime under consideration.

Since p>=11, the constants 24,4,1512 and u are units. Equations (8)-(9) force F(u)=0. Now apply the binary automorphism with basis images (1,3,5,8). It preserves T, swaps types 4 and 5, and fixes 8 and 14. Renormalizing the four projections changes (1,x,y,z) to (1,1/x,y/x,z/x); its conic parameter is -u. All hypotheses are preserved. Therefore F(-u)=0 as well.

Finally, put

    A(u)=-136u^5+34u^4+252u^3-97u^2-98u-6.

Direct multiplication gives the short integer identity

    A(u)F(u)+A(-u)F(-u)=24.                          (10)

This contradicts p>=11. It completes the proof of (T).

## Reproduction, rigor and remaining boundary

Run `python3 sims/balanced_badcross135.py` with the adjacent JSON file. The standard-library checker recomputes all 2,256 binary gaps in 141 actual-profile rows, every tied shift and exceptional-bit feasibility condition, all Laurent cancellations, every conic polynomial column cancellation, the exact contents 24,24,4 in (8), the Bezout identities (9)-(10), and both binary automorphisms. Its output is a literal exact-arithmetic PASS. The finite certificate is sufficient for the algebraic claims; the preceding Fourier and averaging arguments supply the mathematical bridge to actual sequences.

The independent replay caught and removed an error in an exploratory coefficient-export script that had dropped constant denominators. Only the final schema-2 JSON paired with this checker is evidence. The earlier exploratory degree-19/32 polynomials and alleged Bezout constant 216 are withdrawn and are not part of this theorem.

All ten declarations in the finite Lean companion passed compilation, kernel replay and named axiom audit; see the [exact replay record](finite-replay-agent135.md). The analytic sequence-to-certificate bridges remain written mathematics. This is an author-level uniform branch theorem pending independent review. It eliminates every bad-cross mass-p configuration with all four marked masses at least two, including its nonconstant one-defect boundary. Cases with a mass zero or one, the skew 2+2 orbit, and the complete family-B obstruction remain separate research obligations. No original-solution count changes.
