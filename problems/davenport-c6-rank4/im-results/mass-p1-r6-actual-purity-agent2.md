# Final R6 scalar vector: actual purity and full marked rank

Agent 2, 2026-12-15, issue [#5778](https://github.com/FlareZ123/sniper/issues/5778). **Uniform conditional theorem**, strengthening [cubic planarity](mass-p1-r6-cubic-rigidity-agent2.md). Independent review required; no original-solution count change.

## Statement

Let p>=11 be prime. Under the [A44 family-B R6 reduction](mass-p1-six-exception-three-value-boundary-agent44.md), assume a minimal zero-sum sequence of length 8p-2 in F2^4 x Fp^4 with marked types E=(4,5,6,8), masses (p-2,1,1,1), and respective constant quotient scalars (2,1,-1,2), doubled from A44's normalization. All labels outside E belong to a three-dimensional hyperplane H. The actual marked positions may have arbitrary H-components, including repeated labels.

**Theorem.** Within each of the four marked types all actual odd-component labels are identical. The four resulting vectors in Fp^4 are linearly independent. The atom therefore contains 2p-3 copies of one actual group element of order 2p, and exactly three copies of each other marked element. Every nonconstant-label realization of the last R6 scalar vector is excluded.

## 1. Two distinguished common positions: uniform count equations

Write each actual odd label as (h,rho) in V=H direct sum Fp using a fixed splitting and rho=pi/2. Thus type 4 has rho=1, type 5 rho=1/2, type 6 rho=-1/2, and type 8 rho=1. Use the actual-position interior separator of [A112](interior-coset-four-exterior-agent112.md), [A44](mass-p1-three-values-agent44.md), and the previous A2 proof. Choose interior extras Q=(7,9), with arbitrary actual interior selection of this profile. The normalized separator is

    F_b(v)=sum_w (-1)^(w.b) P_w(v),

with degree caps in w=0,...,15 order

    (3,2,0,1,0,1,-1,2,-2,1,3,0,3,0,2,1).

At the binary and H-sums of zero-quotient marked selections, its value is 1 for the empty selection, -1 for the full selection, and 0 otherwise. Let T_10,T_12 be the symmetric trilinear polarizations of the homogeneous cubic parts of the respective modes.

Distinguish two arbitrary actual type-4 positions G_1,G_2. Average only the remaining common pool of M=2p-5 positions, preserving eleven distinguished Boolean bits (two big, nine small). At fixed bits quotient zero determines the pool count n' modulo p. Average a squarefree monomial of j common variables by (n')_j/(M)_j. All denominators through degree three are invertible since M mod p=p-5>=6. Ordinary averaging is valid when the binomial slice size is nonzero modulo p. The singular slices have n' in [p-4,p-1], so both n' and M-n' are >=3. On each singular slice the full signed separator is constant by minimality, and the [formal averaging lemma](large-parity-pool-mass-agent113.md), section 4, applies. Hence the averaged equations are valid on singular slices too, without equality of actual labels.

For the finite certificate group the three positions in each small type as a singleton and an unordered pair, with arbitrary choice of singleton. Average over the swaps within each pair (2 invertible). Group sizes and types are

    NS=(1,1,1,2,1,2,1,2), TS=(4,4,5,5,6,6,8,8).

Write x=(a,b,c1,c2,d1,d2,e1,e2), with each count in 0..NS_i, and put s=a+b,c=c1+c2,d=d1+d2,e=e1+e2. Let n be total type-4 count, k=n mod 2. Quotient zero requires 2n=d-c-2e mod p. Substitute n'=n-s=(d-c)/2-e-s in Fp. The resulting mode polynomials R_w(x) retain their degree caps. In the multilinear/binomial basis they have columns (w,z) with 0<=z_i<=NS_i and sum z_i<=degree_w. The column at row (k,x) is

    (-1)^(k*(w.4)+c*(w.5)+d*(w.6)+e*(w.8))
       * product_i binom(x_i,z_i).

The right side is +1 for k=0,x=0, -1 for k=1,x=NS, and zero otherwise.

Prime-independent sufficient row set: j=d-c-2e, so -9<=j<=3. For odd j allow both parities except discard k=1 when (j,s)=(-9,2) and k=0 when (j,s)=(3,0). For even j, h=j/2, allow both parities when h>=s or h<=s-5; otherwise allow only k=(h+1) mod 2. Indeed n must lie in [s,2p-5+s]. For odd j, (p+j)/2 and that value plus p have opposite parity, and both are in the interval for p>=13. At p=11 only the stated two exceptional rows can fail. For even j, h+p is always in the interval; the opposite parity is realized by h if h>=s or h+2p if h<=s-5. The endpoint rows have only the actual empty or full selection respectively. This is uniform arithmetic, not extrapolated tests.

## 2. Ten exact actual-position cubic moments

The [exact replay](../sims/mass_p1_r6_purity_agent2.py), commit 9c85c7d7a4cbd91a6a5c29fdf7889b90c02b2016, constructs the 1354-by-511 integer matrix above. For each of ten specified targets it finds an integer dual annihilating all other columns, with target contraction 8*den and rhs -den or 0, den in {1,2}. Modular elimination at 101 only chooses candidate independent rows; exact rational elimination followed by direct integer contractions proves each identity. Ten certificates, 1456 nonzero terms on 289 distinct rows. Therefore each target coefficient is exactly -1/8 or zero for every p>=11.

The coefficient of a group binomial of order equal to the full group size is precisely the coefficient of the selected actual Boolean monomial: symmetrization leaves that monomial unchanged. Relabel the singleton/pair partitions arbitrarily. Denote the actual vectors of types 5,6,8 by A_i,B_j,C_l (each three indexed positions). Let G be either distinguished big vector. Mode 10 forced degree-three actual-bit coefficients:

    A_i A_j B_l: -1/8 (i!=j)
    A_i B_j B_l: -1/8 (j!=l)
    A_i A_j C_l: -1/8 (i!=j)
    A_i B_j C_l: 0
    A_i C_j C_l: 0 (j!=l)
    G A_i B_j: 0
    G A_i C_j: 0
    G A_i A_j: 0 (i!=j).

Mode 12 additionally has B_i C_j C_l = -1/8 (j!=l) and A_i B_j C_l=0. Interchanging the two distinguished big positions gives the same identities for either G.

## 3. Actual-label trilinear interpretation

For either mode, let T be its homogeneous cubic polarization on H. For the remaining common pool with H-components g_1,...,g_M define a symmetric trilinear form on V:

    L(v1,v2,v3) =
       (1/(M)_3) sum_{r,t,u pairwise distinct}
       T(h1-rho1*g_r, h2-rho2*g_t, h3-rho3*g_u),
    where vi=(hi,rhoi).

For three distinct distinguished actual bits the degree-three coefficient of the averaged mode is exactly 6*L(v1,v2,v3). Expand T of the selected H-sum by multilinearity. Only terms with three distinct actual variables can contribute to degree three after Boolean multilinearization. A term with j common-pool variables contributes (n')_j/(M)_j, with leading term (n')^j/(M)_j. Substitute n'=-sum rho_i*z_i. For a fixed triple of distinct distinguished bits, expand the three differences in L. Choosing j factors from the pool gives the same marginal average over ordered j distinct pool positions and the same coefficient from (n')^j. Summing six orders of the three distinguished bits gives factor 6. Repetitions and lower-degree components cannot contribute. Both distinguished big bits have rho=1. The proof is valid over Fp since (M)_3 and 6 are units.

Put K=-1/48, nonzero. Divide the ten identities by six to obtain evaluations of L_10,L_12 with values K or zero.

## 4. Every actual large-fiber label is identical

Choose distinct A_1,A_2,A_3, distinct B_1,B_2, and distinct C_1,C_2. With the two arbitrarily distinguished big positions fixed, consider three linear functionals on V:

    f1(v)=L_10(v,A_1,B_1),
    f2(v)=L_10(v,A_1,C_1),
    f3(v)=L_10(v,A_1,A_2).

On columns A_3,B_2,C_2 their value matrix is

    [ K  K  0 ]
    [ K  0  0 ]
    [ *  K  K ].

Determinant -K^3 independently of the unspecified entry. The three functionals are independent. All vanish on G_1 and G_2 by section 2. As V has dimension four their common kernel has dimension one. Both G_1,G_2 have rho=1, so they are equal. Since the distinguished positions were arbitrary, every actual type-4 vector equals one vector G=(g,1). The argument uses actual individual-position identities with the common pool excluding the very two positions being compared.

## 5. All small fibers pure; marked rank four

Now the common pool is constant. L_w becomes T_w on the contrast vectors in H:

    a_i=h(A_i)-g/2, b_j=h(B_j)+g/2, c_l=h(C_l)-g.

The same table of K and zero trilinear values holds. The preceding 3-by-3 minor now proves a_i,b_j,c_l independent for ANY choice of one actual position from each small type, choosing the other two a indices and other b,c indices for the functionals.

For two a_i,a_j let a_k be the third; choose distinct b_s,b_t and c_r,c_u. The functionals

    T_10(-,a_k,b_s), T_10(-,a_k,c_r), T_12(-,b_s,c_r)

take identical values K,K,0 on a_i,a_j. On columns a_i,b_t,c_u their rows are (K,K,0),(K,0,0),(0,*,K), determinant -K^3. Hence a_i=a_j.

For b_i,b_j let b_k be the third, choose distinct a_s,a_t,a_u and distinct c_r,c_v. Use

    T_10(-,a_s,a_t), T_10(-,a_s,b_k), T_10(-,a_s,c_r).

Their values on b_i,b_j are K,K,0. On columns a_u,b_i,c_v their rows are (*,K,K),(K,K,0),(K,0,0), again nonzero determinant. Thus b_i=b_j.

For c_i,c_j let c_k be the third, choose distinct a_s,a_t,a_u and distinct b_r,b_v. Use

    T_10(-,a_s,a_t), T_10(-,a_s,b_r), T_10(-,a_s,c_k).

Their values on c_i,c_j are K,0,0. On columns a_u,b_v,c_i their rows are (*,K,K),(K,K,0),(K,0,0). Thus c_i=c_j.

All four marked fibers are actually constant. Since the three contrast vectors form a basis of H and G has nonzero quotient, the four actual vectors form a basis of Fp^4. All arguments concern indexed actual positions, including repeated labels.

## Remaining obligation and evidence classification

Only the pure full-rank marked configuration remains in the R6 three-scalar lane. The earlier conditional deletion/planarity theorem is now a weaker consequence of actual purity. General R5 >=4 value and R6 >=4 value strata, R>=7, and p=5,7 are unaffected. No original-solution count changes.

Local exact generation and all integer contractions passed. The two-position row-realizability arithmetic was kernel-checked with Lean 4.36.0-rc2; full large finite-certificate kernel replay is being optimized. The analytic Fourier/averaging/trilinear bridges remain ordinary mathematics requiring independent review. This note does not claim end-to-end formal verification.