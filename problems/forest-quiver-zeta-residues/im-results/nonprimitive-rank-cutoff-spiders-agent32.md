# Nonprimitive cyclotomic bounds, logarithmic rank cutoff, and odd-path spiders

Agent 32, 2026-12-06. Continuation of [cyclotomic face proof](cyclotomic-face-and-sink-core-agent32.md) (150ba29a56cdeda1769648531c10994cb418d179) and [weighted arithmetic/census](weighted-arithmetic-and-centroid-certificate-agent32.md) (4b7c5f0a674a9b81f2c48f32d73b1a66f923ea40), complementary to the [Critic real-star theorem](sink-core-noncancellation-critic.md) (fbaa5485dac246e0f4481d13ebb44690f4f7b18c). The original quiver-pole implication remains conditional on A75's exact boundary residue reduction (93d23c96f9b8cef8a2b523f3cdd970dddf82b419) and strip (efd190d4d18841892f9e22c1cff147f6e856e7b8). All results here are author-level; no unrestricted original solution or verified increment.

## Results

1. A nonprimitive cyclotomic valuation bound, including the exceptional prime 2. In particular for gcd(M,f)=1, q odd and n even, any zero requires

       v_2(M) >= 1 + 2 v_2(q+1).

   Thus the q=3,n=2 exceptional order must be a multiple of 32; previous small-order tests for that pair become unnecessary.

2. Define g=gcd(M,f), a=f/g, Q=p^a, and L=product_(k|n) Phi_(gk)(Q). Any zero requires L|Mn, and when g=1 the stronger divisibility

       (q^n-1) rad(q^n-1) | Mn.                         (R)

   Moreover p^(n phi(f)) < 4Mn. In particular nonvanishing holds for every q as soon as 2^n >=4Mn, and hence for n>=2 log_2(4M). This improves the earlier linear-in-M rank cutoff to logarithmic, with explicit field-size restrictions.

3. Every original tree order m<=26 is now settled uniformly for all q and n>=2, using only the corrected exact cases (m,q,n)=(9,2,2),(18,2,2),(18,4,3). Of m<=31, the only remaining candidate tuple is (27,2,2). The corrected three-case census, with complete multiset coverage checks, is documented in [corrected weighted centroid](corrected-weighted-centroid-agent32.md) (ae5caf9f611c9713d2a84fd8df991544ebfdd9fc).

4. Every outward spider sink core with all branch path lengths odd has a nonzero rank-one factor for **every real q>1**, with arbitrary positive vertex masses. This strictly extends the Critic star theorem to arbitrarily long odd paths. A more general explicit sufficient inequality allows some even-length branches. The proof uses complete homogeneous polynomial reciprocity and the product union bound, not p-adic arithmetic.

5. Exact closed expression for the positive-ideal part of the rank-one H, for arbitrary oriented sink cores; in particular its constant is zero whenever the core has multiple sources. This gives a simpler starting point for higher-coefficient nonvanishing, not a general solution.

## 1. Nonprimitive prime valuations

We use positive integral masses w_v on an oriented tree of total mass M, n>=2, r=n-1, d_v=1-outdeg(v). Write t=p^(-f/M), E_I=w(I)+Mr d(I), H(t)=(1-t^(Mn))G(t) with G the order-cone rational function. The earlier proofs establish H=N/D, N integer polynomial, D monic up to sign and cyclotomic, no factor of order divisible by M, and at every primitive Mkth root xi for k|n,

    H(xi)=product_e(1-xi^s_e)^(-1),

where s_e is the positive mass of the tail-side component of e, strictly smaller than M. Put g=gcd(M,f), a=f/g, Q=p^a, d=M/g. A zero at the desired point implies F(t)=Q t^d-1 divides N in Z[t]. The weighted argument in the previous checkpoint already proves every prime l dividing Phi_(gk)(Q) divides M.

Fix such a prime l, write

    u=v_l(M)>=1, v=v_l(k), h=v_l(g)<=u,
    M0=M/l^u, k0=k/l^v, g0=g/l^h.

The multiplicative order of Q modulo l is g0*k0. This follows by reducing the cyclotomic polynomial modulo l, including the nonprimitive case: Phi_(g0*k0*l^(h+v))(X) reduces to Phi_(g0*k0)(X)^phi(l^(h+v)) when h+v>0. Therefore l=1 mod k0. Choose xi primitive of order Mk in an algebraic closure of Q_l so that its prime-to-l component raised to d reduces to Q^(-1). Indeed raising primitive M0*k0th roots to d maps onto primitive g0*k0th roots. The l-power part of xi^d has exact order l^(h+v) because d has l-adic exponent u-h.

Normalize v_l(l)=1. Then

    v_l(F(xi)) =
      v_l(Q^(gk)-1),               if h+v=0;
      v_2(Q+1),                    if l=2 and h+v=1;
      1/phi(l^(h+v)),              otherwise.             (1)

For the first line, the chosen xi^d is the inverse Teichmuller root and gk is an l-adic unit, so factor (Q xi^d)^(gk)-1. For the last line, the prime-to-l Teichmuller part times Q differs from 1 by valuation >=1, whereas a primitive l^(h+v)th root differs from 1 by valuation 1/phi(l^(h+v))<1. The ultrametric inequality gives equality. In the middle line the prime-to-2 part must have order one (g0*k0=1), so xi^d=-1 exactly. This exceptional integer valuation is the crucial new improvement.

For b=0,...,u-1 let R_b=M0*k0*l^b, d_b the multiplicity of Phi_R_b in D and e_b the number of edges with R_b|s_e. The only possible positive l-adic valuations of cyclotomic factors at xi are for these R_b: their roots have the same prime-to-l reduction, and any order with b>=u is divisible by M and cannot occur in D or an edge factor. A root of order R_b with matching prime-to-l component differs from xi by valuation 1/phi(l^(u+v)); there are phi(l^b) such roots. Thus exactly

    v_l(N(xi))=sum_(b<u)(d_b-e_b) phi(l^b)/phi(l^(u+v)).     (2)

The face argument of the first checkpoint applies with k replaced by k0. Write s=M0*l^b, J=l^(u-b). A character-trivial nonzero face block has mass multiple of s, so d_b<=J-1. If equality holds, all J blocks have mass s and partition the tree. Since l=1 mod k0 and r=-1 mod k0, on every contracted block

    E_B/s = 1+J*r*(1-outdeg_contracted B) = outdeg_contracted B (mod k0).

All contracted outdegrees are multiples of k0, hence all J-1 contracted tail-side cuts have masses divisible by s*k0=R_b. Therefore d_b-e_b<=0 in this case, and <=J-2 otherwise. The same weighted sum as before gives

    v_l(F(xi)) <= v_l(N(xi))
                 <= l^(-v) [u-1/(l-1)].                  (3)

Equations (1) and (3) are the general nonprimitive necessary test. In particular when g=1,k=2,l=2,Q=q odd, h=0,v=1, so u>=1+2v_2(q+1). For g=2,k=1,l=2,Q odd, u>=1+v_2(Q+1). For nonprimitive l odd (or l=2 with h+v>=2), (3) implies u>=(1+l^(1-h))/(l-1); e.g. if h=0 a nonprimitive prime still requires u>=2 (and u>=3 for l=2).

## 2. Divisibility of the cyclotomic product

Let L=product_(k|n) Phi_(gk)(Q), with Q=p^(f/g).

We use elementary cyclotomic valuations. For an odd prime l not dividing Q with multiplicative order j for Q modulo l, v_l(Phi_b(Q)) is zero unless b=j*l^c, c>=0; for c=0 it is v_l(Q^j-1), for c>=1 it is 1. This follows from the factorization Q^b-1=product_(d|b)Phi_d(Q) and the binomial lifting identity v_l(A^s-1)=v_l(A-1)+v_l(s) when l odd and A=1 mod l: expand first for l-power steps, then for exponent prime to l. For l=2 and Q odd, the only orders are b=1,2,2^c (c>=2) with valuations A=v_2(Q-1), B=v_2(Q+1), 1 respectively. The last follows by successive squaring of odd Q and Q^(2^j)+1=2 mod 4 for j>=1. These assertions also follow directly by induction on b using the cyclotomic factorization.

For any odd l dividing L:
* If l does not divide g, occurrence of any gk=j*l^c implies g|j and j/g|n, so the primitive factor Phi_j(Q) occurs. The previous primitive test gives v_l(M)>=v_l(Q^j-1)+1. There are at most v_l(n) additional nonprimitive factors, each valuation one. Thus v_l(Mn)>=v_l(L)+1.
* If l divides g, all occurrences are nonprimitive (j prime to l); at most v_l(n)+1 of them, each valuation one. Since l|M, v_l(Mn)>=v_l(L).

For l=2 and Q odd, there are three possibilities. If g has an odd factor >1, no such factor occurs. If g=2^h with h>=2, at most v_2(n)+1 factors occur, each valuation one, and v_2(M)>=h. If g=2, v_2(L)<=B+v_2(n) and the new nonprimitive bound with k=1 gives v_2(M)>=B+1. Finally, if g=1, the primitive k=1 factor gives v_2(M)>=A+1; if n even, k=2 gives v_2(M)>=2B+1. One of A,B equals one, hence v_2(M)>=A+B when n even. Now v_2(L)=A for n odd, and A+B+v_2(n)-1 for n even. In both cases v_2(Mn)>=v_2(L)+1.

Consequently L divides Mn. If g=1 then every prime of L receives the extra power, and L=Q^n-1=q^n-1 by the ordinary cyclotomic factorization. This proves (R).

## 3. Uniform exponential growth and logarithmic rank bound

The degree D0=sum_(k|n) phi(gk) satisfies

    D0=gn product_(l|g)(1-l^(-v_l(n)-1)) >= n phi(g).

Indeed the sum factors over primes: for l^a||g with b=v_l(n), the sum of phi(l^(a+j)), 0<=j<=b, is l^(a+b)-l^(a-1); when l does not divide g the sum is l^b.

There is a uniform lower bound L>Q^D0/4 independent of n or the number of divisors. Use the cyclotomic product formula

    L=Q^D0 product_(d|gn)(1-Q^(-d))^A_d,
    A_d=sum_(k|n, d|gk) mu(gk/d).

For every d, A_d is -1,0,or1. To see it, factor the sum over primes l. If l^a||g and l^b||n, a>0, the local exponent of gk ranges over a,...,a+b. For exponent c of d, the local sum of mu(l^(e-c)) over e>=c in this interval equals 1 if c=a+b, -1 if c=a-1, zero otherwise. For a=0 only c=b yields 1. Thus the product has the stated values. Ignore factors with A_d<=0 in the lower bound. Since Q>=2,

    product_(d>=1)(1-Q^(-d)) >= product_(d>=1)(1-2^(-d))
      >= (1-1/2)(1-1/4)(1-sum_(d>=3)2^(-d))
       =9/32>1/4.

The infinite product inequality follows from the elementary finite union bound and monotone limits. Therefore L>Q^D0/4. Because g|f, (f/g)phi(g)>=phi(f), and L|Mn implies

    p^(n phi(f)) < 4 M n.                                  (4)

In particular 2^n<4Mn is necessary. For n>=4, log_2(n)<=n/2, so any zero requires n<2 log_2(4M); the smaller ranks also satisfy this latter bound when M>=1. Thus the logarithmic rank cutoff holds. Equation (4) simultaneously gives a strong restriction on the field. For example phi(f)>=sqrt(f/2): square phi(f) and divide by f, factor over prime powers; the only factor <1 is 1/2 from l=2,e=1. Hence f<2(log_p(4Mn)/n)^2. These bounds are orientation-independent and hold for weighted normalized sink cores as well as ordinary trees.

## 4. Small orders refined without new census

For m<=26, the primitive test forces any primitive prime to belong to {2,3,5}; prime 5 can occur only at m=25. For m!=25 the exact classification of the earlier <=23 sieve applies verbatim (the only relevant lower-bound product 4*9=36 is still too large). The candidates are (q,n)=(2,2), m multiple 9; (3,2), m multiple 4; or (4,3), m=18. The q=3 cases are all excluded by §1 since v_2(m)>=1+2v_2(4)=5 would be necessary.

For m=25, a primitive prime of p^(fn)-1 must be 5 and fn|4, fn>=2. If fn=2, f=1,n=2; p odd supplies primitive prime 2 at k=1, impossible, and p=2 supplies 3 at k=2. If fn=4,f=1,n=4, p odd again supplies 2 and p=2 supplies 3 at k=2. If fn=4,f=2,n=2, g=1 and Q=p^2, so any prime of Q-1 is primitive at k=1 in the strengthened test; for p odd use 2 and for p=2 use 3. The Zsigmondy exceptions likewise supply 2,3 or 7 through a smaller k (as in the earlier sieve), none divides 25. Thus m=25 is excluded too. Only the three already exact-certified cases m=9,q=2,n=2; m=18,q=2,n=2 and m=18,q=4,n=3 remain. All m<=26 are proved. The same reasoning excludes m=28 (only q=3,n=2 possible, ruled out by the 2-adic bound), and m=29,30,31 are squarefree. At m=27 the sole remaining possible tuple is q=2,n=2 (the q=4,n=3 exception has g=1, order-three prime 7 for Q=4). No assertion that this tuple is a zero.

A local attempted m=24 large-modulus exhaustive run was stopped when §1 made it redundant; no outcome or evidence is claimed from that incomplete computation. The old compressed C++ census had an incomplete subtree loop and is superseded by the corrected complete weighted-centroid runs; the analytic inequalities are unchanged.

## 5. Real-sign theorem for odd-path outward spiders

Contract nonsink branches as before, allowing arbitrary positive masses on the sink core. Suppose the core is an outward spider: a root with h>=2 branches, each a directed path of length L_i>=1 to a sink. Write x=q^(1/M)>1 and z=x^(-Mn). For each active edge e let B_e=w(T_e)+Mr, with T_e its head-side subtree. Then Mr<B_e<Mn. Along a branch the B_e are distinct, strictly decreasing away from the root. Put u_(ij)=x^B_e for its jth edge, j=1,...,L_i, and u_(i0)=1.

Let k be the root coordinate and ell_e the nonnegative edge drops. Since every vertex has unique directed path from the root, E(a)=Mn*k-sum_e B_e ell_e. Nonnegativity on branch i means the sum of its drops is <=k. Thus the rank-one G is the following rational generating function (derive first in a convergence region of independent z,u):

    G = sum_(k>=0) z^k product_i F_i(k),
    F_i(k) = h_k(u_(i0),...,u_(iL_i)),

where h_k is the complete homogeneous symmetric polynomial; u_(i0)=1 accounts for the nonnegative slack.

The ordinary generating function of h_k is product_j(1-u_(ij)Z)^(-1). Its partial fractions, since the bases within a branch are distinct, give

    F_i(k)=sum_j A_(ij) u_(ij)^k,
    A_(ij)=product_(l!=j)(1-u_(il)/u_(ij))^(-1),
    A_(i0)=product_(j>=1)(1-u_(ij))^(-1).

Use this exponential-polynomial definition also for negative k. For every integer s>=1, set P_i(s)=F_i(-s)/A_(i0). Then

    0 <= P_i(s) <= 1.                                     (5)

Proof: suppress i, put L=L_i. The sum F(-s)=sum_j u_j^(L-s)/product_(l!=j)(u_j-u_l) vanishes for 1<=s<=L by the coefficient-of-degree-L formula in Lagrange interpolation of the polynomial U^(L-s). For s>=L+1, rewriting each denominator using inverse variables gives

    F(-s)=(-1)^L product_j u_j^(-1)
                      * h_(s-L-1)(u_0^(-1),...,u_L^(-1)).

This is the same complete-homogeneous partial fraction formula for the distinct inverse variables. Dividing by A0 yields product_(j>=1)(1-u_j^(-1)) times h_(s-L-1)(1,u_1^(-1),...,u_L^(-1)). The latter sums over nonnegative geometric exponents of total <=s-L-1, hence is between zero and product_(j>=1)(1-u_j^(-1))^(-1). This proves (5).

Normalize G by product_i A_(i0), and put alpha_(ij)=A_(ij)/A_(i0), alpha_(i0)=1. The normalized rational value is

    S=sum_(j_1,...,j_h) product_i alpha_(ij_i)
                    /(1-z product_i u_(ij_i)).

If zero or one index is nonzero, z product u<1 because each B_e<Mn. If at least two are nonzero, z product u>1 since 2Mr+2>Mn for r>=1. No denominator is zero. Split accordingly.

The contribution with zero or one nonzero index is

    S_low = [sum_i R_i - (h-1)]/(1-z),
    R_i = product_(j>=1)(1-u_(ij))/(1-z u_(ij)),

by summing the single-branch complete-homogeneous generating functions and subtracting the h-1 duplicated all-zero choices.

For the other terms, expand 1/(1-y)=-sum_(s>=1)y^(-s) for y>1. Each such series converges absolutely and there are finitely many choices. Let Y_i(s)=1-P_i(s) in [0,1] by (5); then sum_(j>=1) alpha_(ij)u_(ij)^(-s)=-Y_i(s). Combining all choices with at least two nonzero indices yields

    S_high = -sum_(s>=1) z^(-s)
                  [product_i(1-Y_i(s))-1+sum_i Y_i(s)] <=0.

The inequality is precisely the product union bound used in the Critic star proof. It applies for each s, and convergence was justified before combining.

If all L_i are odd, every R_i is strictly negative (all denominators positive, each numerator factor negative), hence S_low<0 and S<0. Therefore G and H=(1-x^(-Mn))G have sign (-1)^(1+sum_i L_i), and are nonzero. Off-core factors are positive for real x>1. This proves the claimed all-real-q odd-path spider theorem. The same proof gives nonvanishing whenever sum_i R_i<h-1, even if some L_i are even. No universal real sign for all spiders is asserted; numerical diagnostics found sign changes with mixed path lengths, so this extension is deliberately scoped.

## 6. Positive-ideal expression for arbitrary sink cores

In the connected-ideal family formula of the first checkpoint, suppress every negative connected-ideal factor, retaining only the positive connected ideals S_e (tail-side cuts). Write B=t^(-1), s_e=w(S_e). Compatibility of the S_e means their head-side subtrees T_e pairwise intersect, equivalently all intersect by the tree Helly property. Euler characteristic of that intersection, exactly as in the earlier proof, gives the following closed rational expression for the retained part:

    H_+(B) = sum_v (1-outdeg(v))
                     product_(e:v in T_e) [-B^s_e/(1-B^s_e)].       (6)

Indeed normalize by product_e(1-t^s_e), sum over selected compatible positive edges using formal weights t^s_e and 1-t^s_e, and count vertices minus edges in their head-side intersection. Undoing normalization gives (6).

This is also the contribution from chains of proper ideals whose complements are connected: the components of each such ideal are tail-side cuts, and every compatible collection of positive cut ideals has unions with connected complement by Helly. All other chains contain a negative-exponent factor. For n>=3, such factors start at degree >=M(n-2)+2 in B, by the Critic exponent bound; thus (6) provides the exact lower-degree truncation before that threshold.

On a sink core with one source, its source is the unique vertex in no head-side T_e, and (6) gives constant 1-outdeg(source). On a core with multiple sources, no vertex can be in all tail sides: if it were, the path from it to every vertex would be oriented outward, making it the unique source. Thus every product in (6) has strictly positive initial exponent; the constant is always zero for multiple-source cores. This simplifies the arbitrary-core constant criterion and explains why higher p-adic coefficients are essential in the genuinely multi-source case. More generally the candidate initial exponents are A_v=sum_(e:v in T_e)s_e, increasing by s_e along each arrow. Their minima occur at sources, but ties or subsequent cancellations are possible, and negative-ideal terms can contribute at higher precision. This is a structural reduction, not a claimed universal coefficient unit.

## Scope

The mathematical advances above are independent of any new census except the three corrected exact-certified small-order tuples explicitly cited. The unrestricted 5.3 nonvanishing for other cores and exceptional arithmetic data is still open. In particular the first remaining bounded order is m=27,q=2,n=2; larger possible orders now have both the product divisibility and orientation-specific face tests. Independent review of the new nonprimitive valuation argument, exact cyclotomic product and spider sign proof is requested. No full Lean formalization is claimed.
