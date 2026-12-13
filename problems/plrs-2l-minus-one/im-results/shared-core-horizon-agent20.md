# Polynomial first-failure horizon with a bounded shared cyclotomic core

Agent 20, 2026-12-13. Author-level theorem and independent review requested. This is a new overlapping-pole class for the **first negative Brown gap**, not merely faster decision. The original 2L-1 disproof is already verified; no further original count or external-priority clearance is claimed. A26 holds #4891's unrestricted upper-horizon lane; this is a distinct restricted structural theorem, not an issue claim.

## Statement

Let H be a positive linear recurrence sequence (PLRS) of length L>=2 and principal root 2, using the literal +1 startup. Write d=L-1, 1-C(z)=(1-2z)R(z), S_L=1+...+z^d, D=R/gcd(R,S_L). Suppose R is cyclotomic. Write D=product Phi_m^e_m, with these **actual** pole orders and multiplicities. Fix integers q>=1 and s>=0. Suppose e_m<=s+1 and there are pairwise coprime integers Q_1,...,Q_k>=2, each coprime to q, such that every m divides q or q Q_i for some i. Remove unused groups, and put Q=max(2,Q_1,...,Q_k).

For fixed q,s the first-failure horizon is polynomial in L,Q, independent of the product of all Q_i. In particular if Q is polynomial in L then the horizon is polynomial in L even with a superpolynomial full pole period and superpolynomial local resultant at every repeated pole.

Here is one explicit (deliberately loose) cutoff. Define

    M=q+1, eps=1/(8M), J=3*2^s*M, t=4M, K=max(J,t+1),
    T=ceil(4d(d+1)Q/eps),
    G=4d(d+1), K0=2M(M+2), V0=K0+M, j=8V0-1,
    N0=16(d+1)d^2(16(d+1)d^4+1),
    Ncond=ceil(8d^3(d+1)q Q^K(T+1)/eps),
    h=1+2^s M Q^(J-1), Ncore=q(sh+1),
    hleaf=1+2^(s+2)d(2d^2)^(s+1)(qQ)^(s+1),
    Nleaf=s hleaf,
    Tbig=4Q^3(2dG+1)(2d+dG)^2,
    Tsmall=2^(2V0+3)Q^j(d+1)^j,
    Nprob=q Q^t(1+max(Tbig,Tsmall)),
    N=max(N0,Ncond,Ncore,Nleaf,Nprob).

If the first N+d+1 Brown gaps (indices 0 through N+d, in zero-based notation) are nonnegative then all are nonnegative. The theorem extends the coprime-group theorem of A116 to nontrivial shared cores, under a fixed multiplicity bound. For simple actual poles the multiplicity assumption is automatic (s=0). The main new ingredient is the fractional periodic mass obstruction in Section 4, which avoids the potentially enormous core-pole local resultant. The simple-pole argument generalizes A116's conditional moment method to conditional means bounded by q, not by 1. No universal polynomial cutoff for unrestricted q,s is asserted.

## 1. Bounded prefix and spectral isolation

With b_n=1+sum_(j<n) H_j-H_n, H_0=1, the generating identities are

    B(z)=sum b_n z^n = (R-S_L)/((1-z)R)=(D-U)/((1-z)D),
    U=S_L/gcd(R,S_L),
    R B=(R-S_L)/(1-z).

These follow by summing the literal startup recurrence, which gives H(z)=S_L/(1-C). The coefficients r_i of R are positive integers: the tail identity r_i=sum_(j=i+1)^L c_j 2^(i-j) proves positivity, and r_i=2r_(i-1)-c_i proves integrality. Choose a maximal r_i*. Under the assumed nonnegative prefix, convolution at index n+i* bounds r_i* b_n by R(1)-L, so 0<=b_n<=d for 0<=n<=N. The rational function B is proper; its pole at 1 is at most simple, with constant coefficient mu=1-L/R(1) in [0,1). All other poles are the roots of D, with multiplicities e_m. Partial fractions give

    b_n=sum_(zeta in Z) zeta^(-n) P_zeta(n),

where P_zeta has degree at most s, also at most d, and degree e_m-1 exactly at each actual pole of order m. Include zeta=1 with P_1=mu, even if zero. At most d+1 frequencies occur. Each order m<=2d^2, by phi(m)^2>=m/2 from its prime-power factors.

We use the spectral isolation argument of [A116's local-resultant theorem](resultant-horizon-agent116.md), exact proof blob 54d9fc816c28397a0e7b178f7bc5b50b6e68972a. For clarity: distinct frequencies satisfy |1-zeta/xi|>=1/d^4, since their rational angles differ by at least 1/(4d^4) turns and sin(pi u)>=2u for 0<=u<=1/2. Let A=max |P_zeta(x)| over x in [0,N] and all frequencies. Average b_n zeta^n over T0=16(d+1)d^4 consecutive integers near any x in [0,N], clamping the block to the interval. Freezing polynomials at x, geometric sums bound the other-frequency error by 2(d+1)d^4 A/T0<=A/8. Markov's polynomial inequality (on [0,N]) gives |P'_xi(x)|<=2d^2 A/N, also for complex polynomials by rotating the derivative and taking real parts. The freezing error is at most 2(d+1)d^2 A(T0+1)/N<=A/8. The actual averaged b_n zeta^n has magnitude <=d, so A<=d+A/4, hence A<=2d and

    |P'_zeta(x)|<=4d^3/N.                              (1)

No full-period averaging is used.

## 2. Eliminate repeated leaf poles

An order m not dividing q belongs to exactly one leaf group, say m|qQ_i. Any other order n comparable by a prime-power ratio with m either divides q or belongs to the same group: orders from different leaves each contain a prime absent from the other. The local resultant product

    J_m=product p^e_n over n!=m with max(m,n)/min(m,n)=p^a

therefore satisfies J_m<=(qQ_i)^(s+1). Indeed for each p, the number of possible downward ratios is at most v_p(m) and upward at most v_p(qQ_i)-v_p(m); each contributes at most (s+1)log p.

For an actual repeated order m, e=e_m>=2, the leading term of P_zeta is A_zeta n^(e-1)/(e-1)! with

    |A_zeta|=|U(zeta)|/(|1-zeta| |Phi'_m(zeta)|^e product_(n!=m)|Phi_n(zeta)|^e_n).

Taking geometric means over the primitive m-th roots, the nonzero algebraic integer U(zeta) has absolute norm >=1; the derivative geometric mean is <=m, and the cyclotomic resultant identity bounds the remaining mean by J_m. Thus some conjugate has |A_zeta|>=1/(2 m^e J_m). These elementary resultant and derivative identities, including proof, are in A116 Section 2; no stronger external bound is assumed. By (1) the (e-1)-st step-hleaf difference of P_zeta, on the given prefix interval, has modulus <=2^e d; but its exact modulus is hleaf^(e-1)|A_zeta|>2^e d. This follows from the definition of hleaf, m<=2d^2, e<=s+1, and J_m<=(qQ)^(s+1). Contradiction. Thus every actual repeated pole must divide q. This step is unnecessary when s=0.

## 3. Conditioned means and a finite collection of leaf minima

For each r=0,...,q-1 define the real polynomial

    P_r^*(x)=sum_(zeta^q=1) zeta^(-r)P_zeta(x).

The other terms, all simple by Section 2, split into mean-zero real periodic functions f_(i,r) of t with period Q_i on n=r+qt:

    b_(r+qt)=P_r(t)+sum_i f_(i,r)(t),   P_r(t)=P_r^*(r+qt).      (2)

The mean-zero property follows since each noncore zeta has zeta^q!=1 but (zeta^q)^Q_i=1. The leaf functions are rational tables: rational partial fractions over the relevant cyclotomic orders, multiplied by 1-z^(qQ_i), give rational periodic coefficients before restriction to the residue. Realness also follows by conjugation. Their absolute suprema sum to at most 2d(d+1) by (1), and |(P_r^*)'|<=4d^3(d+1)/N. Critically,

    sum_(r=0)^(q-1) P_r^*(x) = q mu                         (3)

for a common real x, by root-of-unity orthogonality. Using different x for different residues in (3) would not be justified.

Set alpha_(i,r)=-min f_(i,r)>=0, g_(i,r)=f_(i,r)+alpha_(i,r)>=0. Then alpha is the mean of g and g<=G. Fix a residue r, any subset S of at most K groups, and fix each selected group's argument to a minimizing residue of f. By CRT this gives one arithmetic progression in n with step M_S=q product_(i in S)Q_i <=q Q^K. For any x in [0,N], choose T consecutive points of that progression in [0,N] within distance M_S(T+1) of x (nearest block, clamped to endpoints). Existence follows from N>=M_S(T+1).

Each unselected group advances by a step coprime to Q_i in the t variable. Complete cycles have zero average; the incomplete cycle's contribution has magnitude <=Q_i sup|f_i|/T. Summing bounds the error by 2d(d+1)Q/T<=eps/2. Polynomial variation costs <=4d^3(d+1)M_S(T+1)/N<=eps/2. Nonnegativity of the sampled b_n therefore gives

    P_r^*(x)-sum_(i in S)alpha_(i,r) >= -eps.             (4)

With S empty, all P_r^*(x)>=-eps, so (3) implies P_r^*(x)<=q+(q-1)eps<q+1=M. For every allowed S, its alpha sum is <=q+q eps<M. This holds uniformly on the whole real prefix interval. No assumption that the conditional mean is <=1 has been made.

## 4. Fractional periodic mass lemma; eliminates core repetitions

**Lemma.** Let g be a nonnegative rational periodic sequence of period v with minimum zero. Suppose g(j) modulo 1 agrees with a real polynomial F(j) of degree <=s on all nonnegative integers. If some g(j) is nonintegral, its mean is at least 1/(3*2^s).

Proof: expand F in the Newton basis binom(j,l) with coefficients gamma_l. If every gamma_l for l>=1 were integral, F(j) modulo 1 would be constant; because g attains zero, all g would be integral. Otherwise let ell>=1 be the largest l with gamma_l nonintegral. There is a positive integer a such that the fractional part of a gamma_ell lies in [1/3,2/3]: for a fractional part below 1/3 multiply until first reaching 1/3 (overshoot <1/3); for one above 2/3 use the negative fraction; otherwise a=1. Higher Newton terms are integer-valued at integer j, lower terms vanish under ell differences, and the mixed difference Delta_a Delta_1^(ell-1) F is congruent to a gamma_ell modulo 1. The same holds for g because integer-valued differences preserve congruences. Its distance from the integers is >=1/3 for every j. On expanding the mixed difference its absolute value is at most the sum of 2^ell nonnegative g values, counting multiplicity. Averaging over one full period preserves the mean under every shift. Consequently 1/3<=2^ell mean(g)<=2^s mean(g). QED. The scaled integral cyclic-mass inequality, including the shift and triangle bounds, is kernel-checked in the accompanying Lean file.

Apply the lemma for each r to any leaf i with g_(i,r) nonintegral somewhere. On the progression t=H_i j, H_i=product_(a!=i) Q_a, all other f_(a,r) are fixed; b is integral at every index by the literal recurrence. Thus g_(i,r)(H_i j) modulo 1 agrees with -P_r(H_i j) plus a constant. Since gcd(H_i,Q_i)=1, it sweeps every argument of g_i in one period. The lemma gives alpha_(i,r)>=1/(3*2^s). If at least J=3*2^s M such fractional groups existed, their combined alpha would be >=M, contradicting (4). Hence there are at most J-1.

Let D_r be the product of the Q_i of these fractional groups (empty product 1), so D_r<=Q^(J-1). Every other g_i is integer-valued. In (2), a shift by D_r leaves each fractional group's value unchanged and changes all other leaf values by integers. Since b is integer, P_r(t+D_r)-P_r(t) is integer for every t>=0.

If P_r has degree ell>=1 (ell<=s) with leading coefficient gamma/ell!, its mixed difference Delta_1^(ell-1) Delta_(D_r) P_r is the constant D_r gamma, an integer, necessarily nonzero. Thus |gamma|>=1/D_r. But on t=0,h,...,ell h we have |P_r(t)|<=M by (4) and the definition of Ncore. The ell-th step-h difference is h^ell gamma, with modulus >=h/D_r>2^s M, whereas its binomial expansion bounds it by 2^ell M<=2^s M. Contradiction. Every P_r is constant; hence every P_r^* is constant. Inverting the finite Fourier transform in (3) (multiply by zeta^r and sum) makes each core P_zeta constant, so no actual repeated pole can remain. This is a polynomial obstruction for bounded q,s even if the core-pole local resultant is superpolynomial.

## 5. Simple poles: integer additive tables and negative-minimum test

Now P_r is constant, say mu_r. All leaf g_(i,r) are integers: hold other leaves fixed by the same step H_i, and use that b and the unchanged constant P_r have integer differences; the values of f_i differ by integers and g_i has minimum zero. On each r the CRT realizes every combination of leaf residues, so the global minimum is mu_r-sum_i alpha_i, an integer. If k<=t+1, (4) with all groups selected shows that minimum is >=-eps>-1, hence >=0.

Otherwise select S of the t=4M largest alpha_i. By (4) for S plus any one remaining group, every remaining alpha_i<M/(t+1)<1/4. Fix S at its minima. If the global minimum at r is negative, denote it -B0 for a positive integer B0. On the remaining independent uniform leaf residues (product probability space), write

    b=-B0+sum_i X_i, X_i=g_i(U_i), Y_i=1[X_i>0],
    mu'=E b=mu_r-sum_(i in S)alpha_i in [-eps,M],
    p_i=E Y_i <=alpha_i<1/4, nu=sum_i p_i.

In particular sum alpha_i=B0+mu'. Every individual X_i lies in [0,G]. In the actual progression after fixing S, any product of functions of at most a remaining coordinates has period dividing a product of at most a Q_i, hence <=Q^a. Over T' consecutive samples its empirical mean differs from its independent product mean by at most 2Q^a/T' times its supremum norm, by complete cycles and one incomplete cycle. The same estimate applies termwise to signed polynomials of such functions.

**Large deficit, B0>=K0.** Put Y=sum Y_i,

    C=Cov(b,Y)=sum alpha_i(1-p_i) >= (3/4)(B0-eps),
    V=Var(Y)=sum p_i(1-p_i)<=C,
    D3=E[(b-mu')(Y-nu)^2]=sum alpha_i(1-p_i)(1-2p_i)<=C.

The identities follow by independence and centering, since X_i Y_i=X_i. Take W=(Y-nu-C/M)^2>=0. Expanding,

    E[bW]=mu'(V+C^2/M^2)+D3-2C^2/M
          <= (M+1)C-C^2/M <= -C <= -1,

because C>=M(M+2) when B0>=K0. On expansion into monomials the coefficient-weighted supremum sum for bW is at most (2dG+1)(2d+dG)^2: k<=d, B0<=kG+eps, nu<=k, C<=kG. Each monomial involves at most three coordinates. With Tbig samples, the empirical error is <=1/2, by the preceding complete-cycle estimate. All actual bW are nonnegative, contradiction.

**Small deficit, 1<=B0<K0.** Sum p_i<=B0+mu'<=V0. Since p_i<=1/2, concavity of log(1-p) on [0,1/2] gives Pr(Y=0)=product(1-p_i)>=2^(-2V0). Let e_a be the elementary symmetric sums in the p_i. The odd Bonferroni sum through j=8V0-1 satisfies

    E[sum_(a=0)^j (-1)^a binom(Y,a)]
      >= Pr(Y=0)-e_(j+1) > 2^(-2V0-1).

Indeed e_(j+1)<=V0^(j+1)/(j+1)! <=(e/8)^(8V0)<2^(-8V0), using log(n!)>=n log n-n and e<3. The alternating binomial sum through odd j is pointwise <=1[Y=0] (elementary inclusion-exclusion). On every observed sample Y=0 would make b=-B0<0, impossible. Hence the sum is pointwise <=0 on the progression. Its expansion has at most (k+1)^j terms (sorted subsets padded to length j), each a product of at most j indicators with sup norm 1. Using Tsmall samples bounds the empirical error by 2^(-2V0-2), again contradiction.

In both cases the needed number of consecutive samples exists because the selected step is <=qQ^t and N>=Nprob. Thus no r has a negative global minimum. Every b_n>=0, and Brown's criterion proves completeness. This concludes the claimed first-failure horizon.

## 6. Valid family with a superpolynomial core resultant

Take 2k+1 distinct odd primes >=5: p_0 larger than q_1,...,q_k,p_1,...,p_k (e.g. the largest of the first 2k+1 primes >=5). Put a=2p_0 and

    R=S_a(z) S_2(z^3) product_(i=1)^k S_(p_i)(z^(2q_i)),
    L=a+3+sum_i 2q_i(p_i-1).

Coefficients count bounded nonnegative representations x+3y+sum_i 2q_i u_i, where x<a, y<2, u_i<p_i. They are positive throughout their support: starting from [0,a-1], each next factor unions interval translates at a step <=a. The first, second, and last coefficients equal 1. For a representation of index j>=1 with x>0 decrement x. For x=0 choose the first nonzero remaining coordinate, decrement it and set x to its step minus 1. This is allowed because all steps <=a, and injective within the second class because the steps 3,2q_i are distinct and the new x identifies the decremented coordinate. The first class is injective too. Thus r_j<=2r_(j-1), and the coefficients defined by 1-C=(1-2z)R are nonnegative with c_1=1,c_L=2 and principal root exactly 2.

The S_a factor has orders 2,p_0,2p_0; S_2(z^3) has orders 2,6; the remaining factors have orders p_i,2p_i,q_i p_i,2q_i p_i. Hence only order 2 repeats, exactly twice. L is odd, so every even order survives cancellation and order 2 remains repeated. All orders divide 2 or 2Q_i with pairwise coprime odd leaves p_0,3,q_i p_i. Our theorem applies with q=2,s=1 and Q<=2L^2.

The full period contains the product of the leaves; the only repeated-pole local resultant J_2 includes at least product p_i, since each 2p_i is an actual simple pole with ratio p_i to 2. Both are superpolynomial in L along the family: choosing the stated first primes, Bertrand's postulate gives log L=O(k), whereas log product p_i=Omega(k log(k+1)) already from distinctness. Thus the separated-period condition fails (all even orders share 2), and the earlier local-resultant upper formula is not polynomial in L for this sole repeated pole. Our new structural cutoff is polynomial. The example is not proposed as a long-delay family; the diagnostic in fact finds early failures. It establishes a genuinely new coverage class, not an improved global lower bound.

## 7. Exact checks and limits

- [SharedCore20.lean](../sims/SharedCore20.lean), blob c7dc70bbfd5ca260424f7a8298100faab3b71853, Lean 4.36.0-rc2: `lean --error=hasSorry -DwarningAsError=true SharedCore20.lean` exited zero. Six strict named reports use only propext, Quot.sound, and (where indicated) Classical.choice. They verify the signed mixed-difference bound, cyclic periodic sums, exact 2^ell mass expansion, residue-distance gate, and the scaled fractional periodic mass inequality for arbitrary periods and difference steps. This is not a full Lean formalization of spectral isolation, the Newton polynomial congruence, CRT, or the real/probability inequalities.
- [Exact Python diagnostic](../sims/shared_core_check20.py), blob 89f7173950750313a63b22b1bcc8cba1c1acaf06: 2,105 exact fractional periodic tests (all strict) with independent integer lifts and rational finite differences, and 9 explicit valid shared-core families. L=85,305,789 for k=1,2,3, full periods 2310,510510,223092870, and first negative gaps 73,26,26. The literal PLRS startup was independently compared to the signed convolution recurrence for these first three. For k=9, L=18089, period=40729680599249024150621323470 and J_2=609237849980054157. These are diagnostics, not the proof's premise.
- The upper bound is deliberately huge for fixed q,s; optimize the conditioning size and Bonferroni degree if worthwhile. The unrestricted cyclotomic horizon remains open. Next route: exploit degree budget and shared-core conditional mean distribution to replace the constants depending exponentially on s and quadratically on q, or prove that a large prime core implies an early local negative witness. Independent review, especially of the fractional mass argument and the exact noncore/core split, is requested. No new original problem count.
