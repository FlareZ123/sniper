# Primitive-fiber residue test for nonsibling leaf ties

Agent 10, 2026-12-12 UTC, issue #4081. New author-level partial theorem towards Lee–Maglione–Voll Conjecture 5.3 (arXiv:2612.05568v1). Conditional for the original pole implication on A75's [rank-one boundary reduction](boundary-residue-rank-one-agent75.md) (93d23c96f9b8cef8a2b523f3cdd970dddf82b419), [strip theorem](pole-free-strip-agent75.md) (efd190d4d18841892f9e22c1cff147f6e856e7b8), A32's [face/pruning theorem](cyclotomic-face-and-sink-core-agent32.md) (150ba29a56cdeda1769648531c10994cb418d179) and [base cyclotomic support](nonprimitive-rank-cutoff-spiders-agent32.md) (3bff3b43db6cf852db9431112ea4a6b669120ab3), A68's [exterior-factor and joint-spectrum theorem](exterior-residue-gap-agent68.md), and A75's [isolated-leaf mass frontier](isolated-leaf-mass-frontier-agent75.md) (2820fcf46fbcfa8ba491a80f8dbeb0b226c31d61). The genuinely new part treats nonsibling ties, not the previously settled unique or one-orbit choices. Independent review and external priority are pending; no complete-original increment.

## 1. Results

(A) At an eligible tied lightest-leaf deletion order K, simultaneous unramified primitive-prime-power residue tests reduce exactly to a monic polynomial quotient over an explicitly computable composite modulus. There is no need to factor large integer cyclotomic values or to enumerate order ideals, tree orientations, or all subsets of tied leaves. The connector DP takes O(|T| k^2) ring operations after setup, where k is the retained tied-leaf count. A nonzero reduced residue excludes the original boundary cancellation. A zero is only a necessary condition, not a counterexample.

(B) For two tied parents at distance two, retaining one maximum-weight leaf, the test is a seven-term numerator (six terms when the shifts oppose). An injective fractional-linear ratio reduces a complete scalar exponent scan to O(K) ring operations. A separate analytic primary congruence theorem handles any odd partial primary part of the fiber, or full primary parts with prime at least 11; see §4.

(C) **All-field two-prime-mass low-count gaps:** suppose exactly two undirected leaves have maximum mass w (at arbitrary parents), S is the total undirected leaf mass and r=n-1. Noncancellation holds under each of:
* L=5, r=1, S<3w;
* L=5, r>=2, 2(S-2w)<=M;
* L=6, r=1, S<4w.
These do not require automorphic parents, an outward orientation, or absence of internal sinks. The three-leaf and other existing low-count theorems remain unchanged.

(D) At the first A75 unrestricted L>=4 necessary mass profile (M,q,n,L,S)=(1089,2,2,5,363), suppose the maximum-weight leaves occur at exactly two parents whose distance is two. All possible boundary cancellations are reduced to the exact scalar alternatives in §6: 5,550 resonant rows with w=121, or 64 nonresonant rows, the latter necessarily inward through a singleton heavy internal sink. This is a finite exhaustive scalar certificate with unrestricted other internal structure, not a graph census. The resonance has a genuine triple cyclotomic pole at order 1210, yielding a new exact ramified inequality (§7). Neither the general first mass profile nor Conjecture 5.3 as a whole is claimed resolved.

## 2. Connector reduction

Let T be a weighted pruned sink core, a finite oriented tree with positive integral vertex masses w_v, all L undirected leaves sinks; allow arbitrary internal sinks. Write M for total mass, r=n-1>=1, q=p^f, g=gcd(M,f), m=M/g, Q=p^(f/g). Use X=p^(f/M), E_v=w_v+Mr(1-outdeg(v)), z_v=X^(-E_v). H=(1-z_T)G_T with the order-reversing label generating function G_T. The compatible-connected-ideal expansion, A68's multivariate residue, and irreducibility of F=X^m-Q are as in the cited manuscripts. In particular H(X)=0 at the positive real X implies F divides the cleared integral numerator.

Choose the c lightest undirected leaves, 3<=c<=L, with possible ties at the c-th mass w. Let S_c be the sum of those c masses, B=r(c-1)-1, K=BM+S_c, and suppose 2B>=r(L-1). A proper connected ideal J has E(J)=w(J)+Mr(1-c(J)), where c(J) counts components of the complement. Every complement component contains an original leaf. For c(J)>=2 the magnitude bands are ((r(c(J)-1)-1)M,r(c(J)-1)M); positive cut exponents lie below M. In band c, the minimum complement mass is S_c, with equality only on c-lightest-leaf deletions. The upper-range assumption bounds every proper exponent magnitude strictly below 2K. Thus the proper exponents divisible by K are exactly -K on these deletion ideals. Also K does not divide nM (n<=2B and K/M is nonintegral). The deletion ideals share the internal tree, have equal mass, and are pairwise incompatible unless equal. This proves at most a simple pole at primitive K-th roots; it does not assert a genuine pole after summing ties.

Write b for the number of leaves of mass w; delete all lighter leaves and retain k=b-(c-#lighter) tied leaves. J_* consists of the internal tree and every heavier leaf. Group the tied leaves by their distinct parents u_i with multiplicities b_i. The possible deletion ideals are J=J_* union a k-subset of tied leaves. At a primitive K-th root of characteristic prime to K, A68's residue is the sum of the individual ideal residues:
    (1-X^K)H|_(X^K=1)
      = sum_J (1-X^(-nM)) prod_(e in T[J])(1-X^(-E(S_e)))^(-1)
                             prod_(x notin J)(1-X^(-E_x))^(-1).
Here S_e is the tail side inside J, and original E values are used. Every denominator is a unit at the primitive roots by isolation; for a deleted singleton use the strictly larger ideal J union {x}, or the full factor. For a retained leaf x the tail side inside J is J minus x, and at X^K=1 its inverse denominator equals -z_x/(1-z_x), whereas for a deleted leaf it is 1/(1-z_x). The product over all leaves is therefore common to all choices, since k and their mass are fixed. Internal edges outside the minimal subtree D connecting the tied parents also have fixed factors. With k=0 or k=b every factor is common. For e in D, put alpha_e=-E(tail side of e inside J_*), delta=-(w+Mr), and let j_e(k_i) count retained tied leaves on the tail side. Dividing by the common unit leaves exactly

    T(X) = sum_(sum k_i=k) prod_i binom(b_i,k_i)
                       prod_(e in D) (1-X^(alpha_e+delta*j_e(k_i)))^(-1).   (1)

No positivity or symmetry of distinct parents is assumed. A root-oriented DP computes (1). In each subtree keep the polynomial of retained counts, initialize each vertex by (1+Y)^b_i, and convolve child arrays truncated at k. Before convolution multiply child coefficient j by the edge factor inverse with tail count j if the child is the tail side, otherwise k-j. Keep only feasible counts max(0,k-b+b_sub)<=j<=min(k,b_sub) on connector edges (b_sub is the child's tied count). Off-connector factors are omitted as common units. The final coefficient at k is (1). Induction on the rooted tree proves every choice is included with its binomial multiplicity exactly once. O(|T| k^2) ring operations suffice for this step, independent of the number of order ideals.

## 3. Composite unramified primitive-fiber quotient

Set h=gcd(K,m), t=K/h, v=m/h. Let N be the full part of the positive integer Phi_t(Q) coprime to tK, obtained by repeatedly dividing by gcd with tK. If N=1 this test has no witness. Otherwise each prime ell|N has ord_ell(Q)=t, ell does not divide K, and the full power ell^a||N satisfies Q^t=1 mod ell^a. This is the standard cyclotomic reduction for primes not dividing t. Define P as the primes dividing K but not t. Over Z/N construct the monic polynomial

    C(X) = prod_(d|prod P) (X^(h/d)-Q^u_d)^mu(d),
    u_d = (dv)^(-1) mod t.                                     (2)

The product quotient is by exact monic division, not inversion of nonunits. Indeed d is squarefree with primes in P, hence d|h and gcd(dv,t)=1. Over the split unramified ring modulo ell^a, the simultaneous solutions of X^m=Q and X^(K/d)=1 are exactly the roots of X^(h/d)=Q^u_d. All are simple modulo ell. A prime dividing t cannot be lost from the primitive K-th order of a solution since its m-th power has exact order t. Inclusion-exclusion over P therefore retains exactly the primitive K-th roots satisfying the equation. The products in (2) have coefficients in Z/N, and the exact division follows componentwise by splitting and monic division (hence by CRT). The degree is phi(K)/phi(t), as raising primitive K-th roots to m maps onto primitive t-th roots with equal fiber sizes.

In R=(Z/N)[X]/C, X^K=1 and X^m=Q. Every factor 1-X^a with K not dividing a is a unit: modulo each prime power the quotient splits into distinct simple primitive roots in an unramified extension and these factors reduce to nonzero elements. In particular

    prod_(a=1..K-1) (1-X^a)=K

by the derivative of Y^K-1 at Y=1, evaluated at each primitive root. Batch prefix/suffix inversion uses O(K) ring operations and one integer inverse of K modulo N. Construction requires factoring K and t (not the potentially enormous Phi_t(Q)). The bit complexity still depends on N and deg C, and the explicit algorithm enumerates K exponents; no polylog(K) claim.

Suppose the original H vanishes. Clear denominators of the regularized residue using the proper connected-ideal factors: since the singular ideals are pairwise incompatible, a common denominator for H needs only one copy of 1-X^K, with other factors units at each primitive K-th root. Its cleared numerator is divisible by F in the Laurent integer ring. In an unramified ell-adic splitting extension choose any primitive K-th root xi whose m-th power reduces to Q. The m-th power has order t prime to ell, and the unique t-th root lifting Q modulo ell equals Q modulo ell^a, since Q^t=1 mod ell^a. Therefore F(xi)=0 mod ell^a. All regularized denominator factors are units, and so is the common factor removed in (1). Hence T(xi)=0 mod ell^a at every root in the fiber. Since the roots are distinct modulo ell, the Vandermonde determinant is a unit and a degree<deg C polynomial vanishes at all those roots if and only if all coefficients vanish modulo ell^a. CRT gives the necessary condition

    T = 0 in R.                                                (3)

This tests the full prime powers, not just reduction modulo the radical of N. The forward implication is rigorous even if H has no genuine complex pole at K. Conversely (3) says only that these residue witnesses do not exclude cancellation. It is not equivalent to H=0.

For k=1 and exactly two parent groups of sizes A,B>0 at distance two, let a,b be the varying cut exponents with the right-parent survivor. The left-parent choice shifts them by e_1,e_2 respectively, each equal to plus or minus E=w+Mr. After multiplying units the necessary numerator is

    A(1-X^a)(1-X^b)+B(1-X^(a+e_1))(1-X^(b+e_2)) = 0 in R.      (4)

When A,B are units and e_i nonzero mod K, the ratio f_e(a)=(1-X^(a+e))/(1-X^a) is injective on the permitted exponents a mod K (a,a+e nonzero). Subtract two fractions: the numerator is a product of the units 1-X^e and X^a-X^b when a!=b. Thus tabulate both ratios and look up f_(e_2)(b)=-A/B*f_(-e_1)(a+e_1); at most one b for each a. This is a complete O(K) ring-operation exponent match, not K^2 sampling.

## 4. Analytic primary classification for two cuts

Retain the assumptions of (4). Fix an unramified primitive witness ell>2(A+B), and an odd primary divisor D=P^u of h. Either u<v_P(K), or u=v_P(K) and P>=11. Write e=e_1, e_2=epsilon*e with epsilon in {+1,-1}. Exponents and shifted exponents in (4) are nonzero modulo K. If D does not divide e, (4) is impossible for epsilon=+1; for epsilon=-1 it forces

    A=B, K even, a+b=K/2 mod K, 2a+e=0 mod K.                 (5)

If D divides e and A=B, and K does not divide 2e, (4) forces D|a and D|b.

Proof: in the partial-primary case choose beta a primitive K-th root over the algebraic closure of F_ell with beta^m=Q. Multiplication by any D-th root preserves order K and the m-th power. The polynomial (4) with X=beta Y, exponents reduced modulo D, must vanish identically modulo Y^D-1. In the full-primary case choose beta of order K/D, beta^m=Q. All primitive D-th multipliers give a root in the fiber. The reduced polynomial of degree<D is divisible by Phi_D(Y); a nonzero such multiple has at least P terms, since the quotient has degree<D/P and the P translates of its support by multiples of D/P are disjoint. The numerator has at most seven terms, so again all reduced coefficients vanish. In either case, if D|z and beta^z=1, then K|z; also if D|z and beta^z=-1, then K is even and z=K/2 mod K, since D is odd.

Use residues modulo D, and write U=beta^a,V=beta^b,Z=beta^e,C0=A+B. If e!=0 modulo D, the aligned support is the list (0,a,b,a+b,a+e,b+e,a+b+2e); no entry can occur once because every individual coefficient is nonzero. Its only no-singleton configurations are (a,b)=(0,-e),(-e,0). To see this, if a single shifted or unshifted exponent equals zero, swap variables and/or exchange the two products to reduce to a=0. Then e must equal b,b+e or b+2e. For b=e the support list is (0,0,e,e,e,2e,3e), where 2e occurs once, since e!=0 and D is odd. For b=0, 2e is likewise singly supported. The remaining case b=-e is the asserted pattern. If only a+b or a+b+2e equals zero, exchange products so a+b=0. Then 2e must match one of ±a, ±a+e, forcing a among ±e, ±2e. The first pair makes a single shifted exponent zero; the latter leaves -e or e singly unless 3e=0, when a single shifted exponent again equals zero. We used odd D to exclude nonzero 2- or 4-torsion. In the canonical (0,-e) pattern the coefficient at -e is A V(U-1), so U=1, contrary to K not dividing a. Product exchange and variable swap preserve the contradiction (a shifted denominator is also a unit).

For opposite shifts the support is (0,a,b,a+b,a+e,b-e). If some single exponent equals zero, the same symmetries reduce to a=0, and e must match b or b-e; canonical cases are (0,e),(0,2e). Their symmetric images are the six pairs (0,e),(0,2e),(-e,0),(-2e,0),(-e,-e),(e,e). If no single exponent equals zero then a+b=0 and pairing a forces 2a+e=0 (a=b would be nonzero 2-torsion). In case (0,e), the two coefficient equations, with W=V/Z, are C0-AU-BW=0 and C0 U W-AW-BU=0. Eliminating W gives -A C0(U-1)^2=0, hence forbidden U=1. In case (0,2e), coefficients at 0 and 2e give C0=AU and A=C0 U; thus B(2A+B)=0, impossible since ell>2(A+B). For the last case the three equations are C0(1+UV)=0, AU+BV/Z=0, AV+BUZ=0. They force UV=-1, A^2=B^2 and hence A=B in the stated characteristic range, and U^2 Z=1. The residue congruences lift to (5) by the beta property above. This handles all supports, including order-three torsion.

Finally if e=0 modulo D, the only possible exponent residues are 0,a,b,a+b. If both a,b nonzero and their sum nonzero, the constant C0 cannot cancel. If exactly one is zero, e.g. a=0, eliminate U from the two equations: aligned shifts give AB(Z-1)^2=0, opposite shifts give AB(2-Z-Z^(-1))=0. Thus Z=1, which with D|e would force K|e (impossible here). If both are nonzero and a+b=0, odd D makes a,b distinct; the linear coefficients require Z=-A/B (aligned), or Z=Z^(-1)=-A/B (opposite). When A=B both force Z=-1, hence K|2e, excluded in the nonresonant case. The only remaining possibility is a=b=0 mod D. This is an analytic congruence restriction, not a proof of noncancellation for all distant ties.

## 5. New low-count gap theorem

Suppose exactly two maximum leaves have mass w; delete every other leaf. Put W=S-2w>0. This deletion is unique and the order K' for c=L-2 is the minimum in its band. Every complement of c components has mass at least S_c. The all-leaf order K_L is isolated and has a unit residue in characteristic prime to K_L. For each of the following gaps K' also has a unit residue: there are no other multiples among proper ideal exponents and it does not divide nM.

* L=5,r=1,W<w: K'=M+W. The c=4 band's minimum is 2M+S-w, above 2K' since S<3w. The c=5 band's minimum is 3M+S, above 3K'. The lower bounds 2K'>2M,3K'>3M put those multiples above the preceding bands; 4K'>4M exceeds all proper magnitudes. Also K' is strictly between M and 2M. Thus 3<K_L/K'<4.
* L=5,r>=2,2W<=M: K'=(2r-1)M+W. The multiple 2K' is strictly above 3rM and at most (4r-1)M, below the c=5 band. The multiple 3K'>4rM is above all proper magnitudes. K'>=nM with strict inequality. Thus 2<K_L/K'<3.
* L=6,r=1,2W<S: K'=2M+W. The multiple 2K' is strictly above 4M and below 4M+S, the minimum c=6 order. The multiple 3K' exceeds 5M. K'>2M=nM. Thus 2<K_L/K'<3.

All other exponents of the same or earlier bands are handled by the unique minimum and the band lengths. For each K_i in the pair, write C_i=K_i/M=t_i/(g v_i), v_i|m, gcd(t_i,v_i)=1. By A68's primitive-prime argument a cancellation forces every primitive ell for Q^t_i-1 to divide M. Here C_i nonintegral implies gv_i>=2, and t_i does not divide gn: 2B_i>=n in all three cases (B_i>=1), so t_i/g=v_i C_i>n/2; if t_i|gn it must equal gn, impossible by nonintegrality when v_i=1 and v_i C_i>n when v_i>=2. Thus these witnesses lie outside base support Q^(gn)-1. A32 forces every prime of the nonempty product of Phi_(gk)(Q) for k|n to divide M, all in base support. With at most two primes in M, there is at most one primitive nonbase witness ell for both orders. Since ell>t_i>v_i, the v_i are powers of the other prime. The two t_i must coincide (both ord_ell(Q)). Consequently the ratio K_L/K' is an integral prime power, impossible in either of the strict intervals above.

The only primitive witness exception needing checking is Q=2,t'=6 (t_i>2). In the second gap C'>3 and gv'>=2 exclude it; in the third C' is strictly between 2 and 5/2, so no integer gv' satisfies t'=6. In the first gap 1<C'<4/3, hence gv'=5. Q=2 implies p=2,g=f. If g=5, then g|M and the base cyclotomic factors include 31 and 11, giving at least three primes. If g=1 then v'=5, so M has prime divisors 3,5 (base order two gives 3). The all-leaf order t_L>6 has a nonbase primitive prime, impossible because ord_5(2)=4. This exhausts the exceptional case. The proof uses unique deletion residues but neither the previous upper-range isolation bound nor symmetry for this lower count.

## 6. Exact first-profile scalar certificate

Set M=1089, S=363, L=5, n=q=2. A75's first unrestricted necessary profile already requires nonsibling maximum leaves; A57's sink-count bound requires actual internal sinks. Here assume the maximum occurs at exactly two parents at distance two. The c=4 isolation holds, so K=2M+S-w=2541-w and E=M+w. As there are at least two maximum leaves, ceil(S/5)<=w<=floor((S-3)/2), i.e. 73..180. For each w, let A,B be their positive multiplicities, A+B<=5; the remaining l=5-A-B leaves are strictly lighter. Necessarily l<=S-(A+B)w<=l(w-1), exactly the condition for such lighter positive integral masses. This ignores no realizable weights, and the c=4 residue depends only on w and sector counts/masses.

Removing the two connector edges divides the internal tree into three sectors (left parent, central vertex, right parent) with positive internal masses sa,sb,sc summing to T0=726. Let la,lb,lc count lighter leaves in each; all max leaves are at the two endpoint parents. Use the right-survivor exponents a,b and write dA=A+la,dC=B-1+lc for the numbers of deleted leaves in the corresponding outer sectors. The shifts e_i=s_i E with signs s_i in {+1,-1}; s1=-1 means left->mid, s2=-1 means mid->right. The original exponent sum of a connected internal sector with one outgoing boundary and d deleted leaves is its mass minus M d (plus retained leaf mass if any); alternatively use E(J)=-K for the complement side. Thus the exact formulas modulo K are

    a = M*dA-sa                         if s1=-1,
        -726+sa-w+M*(4-dA)              if s1=+1;
    b = -726+sc+M*(4-dC)                if s2=-1,
        M*dC-sc-w                       if s2=+1.

The program enumerates w, all feasible A,B, all four signs, and la,lc>=0 with la+lc<=l. It computes the composite witness N and C from §3, verifying N>1 and gcd(A B(A+B),N)=1 in every case. The exact ratio map of (4) gives all exponent pairs (a,b); solving the displayed formulas for sa,sc gives unique possible positive representatives, since T0<K. Retain those with sa+sc<T0 and set sb=T0-sa-sc. No topology bound is assumed. All arithmetic is integer/modular, with exact monic quotient operations.

The complete output is 108 weights, sum of fiber degrees 484, 9,916 ratio matches before testing sector counts/masses and 5,776 scalar rows afterward (different rows need not give different actual trees). Every surviving w is odd and A=B. Exactly 5,550 rows have w=121 and A=B=1; they satisfy a+b=K/2 mod K. In that case K=2E and the numerator reduces exactly to 2(1+X^(a+b)), so the isolated residue itself vanishes at the primitive K-th roots; there is no further unramified residue exclusion at that order. The other 226 rows satisfy

    (s1,s2)=(-1,+1), lb=0, 2 sb=363-w,
    a+b=K/2 mod K, 2a-E=0 mod K,
    dA=1: 2sa=1089-w;
    dA=2: 2sa=726;
    dA=3: 2sa=363+w;
    dA=4: sa=w.

In particular the center sector has no leaves; any extra vertex branching off the connector would lead to an original undirected leaf, so this sector is a single internal sink of mass (363-w)/2. The equations reflect an exact two-cut cancellation pattern (5). They are asserted on every enumerated row, not used as pruning assumptions.

We can eliminate all nonresonant rows with w>121 by §5 (there are exactly two max leaves when 3w>S). If dA=1 (or dA=4 by reflection), then the corresponding outer sector has just one leaf, a maximum attached directly to its parent, and no other internal vertices. The center and that singleton parent form with its leaf a three-vertex exterior fork, reached from the other parent via the arrow into the center. For dA=1 the internal masses are sa=(1089-w)/2, sb=(363-w)/2, sc=w. Delete the fork and the other four leaves. This is a c=L maximal-component ideal, with W=S+sa+sb and positive remaining internal mass sc=w. It is the unique ideal of this W: any connected maximal-component ideal retaining the center must retain both parents by predecessor closure; if the center is omitted on the other-parent side the whole fork is omitted. All optional extra internal omissions in the other sector have combined mass at most sc=w<sa+sb=726-w; omitting the fork plus any further internal mass gives a strictly larger W. The sector with one max leaf has no other vertices, and all other exteriors of this deletion are singleton leaves. The junction-containing other sector is nonempty because it carries four leaves, and the deletion is connected and predecessor closed. This is exactly A68's simple terminal-fork residue. The all-leaf order S and this unique W>S are two qualifying maximal-component orders, impossible for a two-prime mass and L=5 by A68 §3. Therefore extreme dA are excluded.

The remaining nonresonant rows have w<121, dA in {2,3}, A=B=1 or A=B=2. There are exactly 64 such rows (46 of multiplicity 1, 18 of multiplicity 2, 24 distinct w). Each outer sector has at least two original leaves. This is a strict necessary structural reduction at the first unrestricted profile, not a proof that any row is realizable by a boundary zero. Other numbers of tied parents or larger parent distances were not censused.

## 7. The resonant triple pole

For w=121, there are exactly two maximum leaves and the lighter three have total weight 121. Write H0=1210=M+w. Then K3=H0, K4=2H0, K5=3H0. The band and minimum-mass arguments show that the only proper ideals with exponent divisible by H0 are the deletion ideals J3 (both max leaves retained), the two choices J4 (one max retained), and J5 (none retained), with respective exponents -H0,-2H0,-3H0. Multiples >=4H0 exceed 4M. The full factor is nonzero. Compatible chains of three singular ideals are exactly J5 subset J4 subset J3, two choices. Every remaining proper ideal in such a compatible family is inside J5 or above J3: successive sets differ by one leaf, and there is no disjoint ideal outside J5. On X^H0=1 the inside sum is the normalized independent edge-difference product on J5. The above-J3 sum is the proper-level chain sum of the three lighter independent leaves, equal to (1-X^(-2M)) times their inverse geometric product. Each of the singular factors z_J/(1-z_J), multiplied by 1-X^H0, evaluates to 1/i for i=1,2,3. Hence

    ((1-X^H0)^3 H)|_(X^H0=1)
     = (1/3)(1-X^(-2M)) prod_(internal edges e of J5)(1-X^(-E(S_e)))^(-1)
                          prod_(three light leaves x)(1-X^(-E_x))^(-1).  (6)

Every factor is a unit at primitive H0 roots in characteristic prime to 6H0. Thus in characteristic zero the reduced denominator really has d_H0=3. Unlike the c=4 residue, this leading residue cannot vanish by a tied choice.

At an 11-adic primitive H0-th root with xi^m the Teichmuller root reducing to 2, t=10 and v_11(F(xi))=v_11(2^10-1)=1. Since all proper exponent magnitudes <4356<11 H0, the only lower cyclotomic orders of positive valuation at xi are R1=110 and R2=10, with weights 1/11 and 1/110. The full factor in (6) is a unit since neither divides 2178. Let e_R count divisible denominator exponents in (6). Applying the exact same cyclotomic evaluation as A75's isolated simple-pole identity, but now dividing by ((1-X^H0)/Phi_H0)^3, gives the necessary inequality

    110 <= 10*(d_110-3-e_110) + (d_10-3-e_10).                (7)

This is a new constraint for the resonance. No positivity assertion about finite-field simple residues is substituted for it. To finish these cases one must bound both lower-order face capacities with actual geometry/cut discounts, or find another nonvanishing witness.

## 8. Reproduction and limitations

[Exact Python certificate and reusable quotient/DP](../sims/forest_tie10.py.gz), compressed Git blob 49b1ce098a37b5d7532cdfd42a64eb42b4a9fa4f, uncompressed Git blob 70ed1eaec8f7aa186c355ea26924b9b0256be949, SHA256 7a1a9d1ea36875d96f0fac2d8ae1f036b40a5b49924bb48ab11a79dd50658d9a. Reproduce in dossier with:
    gzip -dc sims/forest_tie10.py.gz > /tmp/forest_tie10.py
    python /tmp/forest_tie10.py --profile --output /tmp/tie-profile.json
    python /tmp/forest_tie10.py --diagnostic --patterns
Profile is exhaustive by §6; diagnostic independently compares 1,138 split-fiber roots (including a prime-square factor and CRT), 1,937 literal selections, 187 literal compatible-ideal residues, 300 cores (104 nonsibling ties, 34 cases with >1 retained tied leaf), and 4,964,236 cyclic support patterns. All PASS. The first diagnostic erroneously retained a constant connector factor for k=0/b in its independent comparator; fixed before final PASS. The analytic support classification is unbounded, not inferred from these finite tests.

[Lean scalar checks](../sims/ForestTie10.lean.gz), compressed blob 23b399dad494d2769a9c7a8530a39daa36b23238, uncompressed blob 1aa8d3ca1b8f94aba359e20381f09451a8daa882, SHA256 642c5c1a405cae7d4e90371219f048802c2884b12fc1e8f92beabe6b79bfc5dc. Strict Lean 4.36.0-rc2 b35cb10, Std only, ten printed theorems use only propext, Quot.sound, Classical.choice. Run gzip -dc then lean --error=hasSorry. The verified pieces are variable-modulus remainder range, canonical aligned support step, the three exact low-count gaps, exceptional order-six grid, center/sector congruence inversion, extreme fork mass inequality, and resonance equality. Full ring, face, exterior-factor and global analytic proofs are not kernel formalized; neither is the exhaustive Python profile run. No sorry or native_decide.

Priority: pursue the 64 nonresonant inward-heavy-center rows via simultaneous lower-order valuations, the resonance via (7), and multi-parent/longer-distance generalizations via (1)-(3). Do not count this as an original solution or interpret any remaining scalar row as a counterexample.
