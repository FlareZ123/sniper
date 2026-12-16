# Zero-hull nonsink mass charge and nonprimitive isolated residues

Agent 57, 2026-12-11, #4081. New conditional partial result towards Lee–Maglione–Voll Conjecture 5.3 (arXiv:2612.05568v1). Same boundary reduction and strip dependencies as [leaf-parent charge](leaf-parent-charge-agent57.md), blob 30abf2af87bd7e2f7b8bceae3c4f37ded3856cd2; uses A32's [face/pruning theorem](cyclotomic-face-and-sink-core-agent32.md) 150ba29a56cdeda1769648531c10994cb418d179, [base nonprimitive valuation](nonprimitive-rank-cutoff-spiders-agent32.md) 3bff3b43db6cf852db9431112ea4a6b669120ab3, A53's [zero-component hull](zero-component-hull-agent53.md) 904b4dc726234b65b3e2f00f75b3b9db13713475, A32's [sink-count bound](three-sink27-and-sink-valuation-agent32.md) f336d4b52b1e682702ad9a00ba850701b8154b13 and A75's [isolated ramification](isolated-leaf-ramification-agent75.md). New proof uses actual nonsink mass in the reduced base hull and extends the *isolated* residue valuation to nonprimitive primes; does not repeat the base nonprimitive theorem. Author-level, independent review and external priority pending, no complete-original increment.

## Results

Let T be a weighted pruned sink core with positive integral masses, exactly L>=3 sinks, all of which are the undirected leaves. Total mass M, leaf mass S, sigma=S/M, internal vertex count I, n=r+1, q=p^f. Set g=gcd(M,f), m=M/g, Q=p^(f/g). If the boundary factor vanishes, then:

1. At every base witness ell dividing Phi_(gk)(Q), k|n, put u=v_ell(M), b=v_ell(k), k0=k/ell^b, a=v_ell(gk), and W=ell^b*V, where V is v_ell(Q^(gk)-1) when a=0, v_2(Q+1) when ell=2,a=1, and 1/phi(ell^a) otherwise. With U_j=ell^j, omega_j=ell^(-j) for j<u, omega_u=1/((ell-1)ell^(u-1)), cancellation implies W<=sum omega_j D_j. The new scalar bound is

       D_j < ((1-sigma)*U_j+L-1)/k0 + L-3.             (A)

   Also D_j<=min(I-1,U_j-2,(U_j-1)/k0+L-3). A finite degree/mark count (section 2) gives a stronger exact relaxed bound B_j. In particular

       k0*W < (1-sigma)*u + (L-sigma+k0*(L-3))/(ell-1).

   Actual distinct leaf-parent masses further sharpen the internal charge; no restrictions on orientations or chain lengths.

2. At the isolated all-leaf order K=(r(L-1)-1)*M+S, put h=gcd(K,m), t=K/h, C=K/M=t/(gv), v=m/h. For **every** prime ell dividing Phi_t(Q), let u'=v_ell(K) and a'=v_ell(t). If ell does not divide K, nonvanishing follows from the unit residue. Otherwise, V' defined by the preceding rule with order t and a' obeys

       V' <= sum_(j=1..u') omega'_j [d_(R_j)-1-e_j+1_(R_j|nM)],  R_j=K/ell^j.      (B)

   The weights use u' not u. In particular this remains valid when u' differs from u, and when R_j divides nM. The new nonprimitive witness is not asserted to be primitive: V'=1/2 for Q=2,t=6,ell=3. The full-factor indicator is essential. The degree/mark cap of section 3 applies at every such scale, without assuming ell=1 mod t.

3. Exact mass-profile census combining (A), (B) and the preceding A57/A75 necessary arithmetic conditions: **all branching cores with sinks precisely leaves and rank n>=3 are noncancelling through M=8,120,352,470**. The first surviving necessary profile under these tests is M=8,120,352,471, q=2,n=3,L=3,sigma=1/3, base 7^5|M and isolated 11^5|M, I>=17571. This improves the earlier scalar cutoff 23,674,496 by factor 343. No actual zero is exhibited. At rank two the first nonexceptional three-leaf necessary profile moves from M=225 to M=675 (q=2,sigma=1/3). The three order-six exceptional parameter families have necessary minima M=45 (q=2,sigma=1/5), M=6,395,455 (q=32,sigma=1/5), M=8,352,100 (q=16,sigma=1/2). In the latter two cases the base charge is responsible for the increase. The binary q=2 exception is not closed.

## 1. Reduce to the zero hull before charging nonsink mass

Write E_B=w(B)+Mr(1-d), where d is outdegree in the quotient of any connected block. At a base scale s=M/U, R=k0*s, D=d_R-e_R with e_R counting full-tree tail cuts whose mass is divisible by R. If D>0, the face lemma gives a good quotient with G positive blocks and Z zero components, Z>=2 by A53 (if Z<=1 all quotient-edge cuts are divisible, so D<=0). Its zero hull contains H positive blocks. A53 proves D<=H-1: every edge outside that hull contributes a counted cut.

There is a useful exact further contraction. Every connected subtree outside the zero hull attaches to one hull vertex and consists only of good positive blocks. If the attachment is positive, merge the subtree into the attachment block (sum of good exponents remains divisible by R). If the attachment is zero, set that entire subtree to zero and merge it into the zero component. This is a legitimate zero upper filter: the only boundary is the attachment, already zero, and no new zero-to-positive edge appears. The resulting face has precisely H good blocks and Z zero components; its quotient is the hull. Every positive block is a nonleaf in the hull and therefore contains an original internal vertex. This is why the mass charge can use all H rather than G and why every marked positive block consumes positive nonsink mass. No assumption that the original maximizing face already has this property.

The base valuation formula follows from A32's exact root identity H(xi)=prod_e(1-xi^s_e)^(-1) at primitive Mk-th roots and their lower-order cyclotomic valuations. In normalized weights the factor ell^b is included in W. Since ell|Phi_(gk)(Q), ord_ell(Q)=(gk)/ell^a, so k0 divides ell-1 and U=1 mod k0. Also r=-1 mod k0. Consequently each good block has mass multiple of s and

       w(B)/s = 1-d mod k0.

For d>=1, w(B)/s >= k0-(d-1), even if the RHS is nonpositive. Mark the b' positive hull blocks containing at least one original sink (leaf). Each zero component and each marked block consumes a distinct leaf; hence b'+Z<=L and b'<=L-2. Every quotient sink contains a leaf. Let delta be the sum of d-1 over unmarked blocks. They have d>=1, and delta<=sum_(d>=2)(d-1)<=L-1 (tree outdegree sum). Each marked positive hull block contains an actual leaf and its parent, since it is connected and meets the internal tree; choose distinct parents across the b' blocks. Let P_b' be the sum of the b' smallest distinct leaf-parent masses. Then

       k0*(H-b')*s - delta*s + P_b' <= M-S.

Together with D<=H-1 this implies

       k0*(D-L+3)*s + P_b' + k0*(L-2-b')*s <= M-S+(L-1)*s.

At least one of the two extra terms on the left is strictly positive (L>=3; either b'>0 or L-2-b'>0). This proves strict (A) after division by s. If D<=0 then (A) is automatic. Summation using sum omega_j*(U_j-1)=u and sum omega_j=1/(ell-1) yields the announced strict exponent bound. The inherited A53 internal cap and A32 sink count cap also hold for these nonprimitive base scales: the latter proof only uses k0|ell-1 and k0|n, plus positive zero mass at least s. This also covers k0=1.

## 2. Finite relaxed degree/mark count at base roots

For each U, k0, sigma, enumerate Z=2,...,L, numbers g_d of positive hull blocks of outdegree d, and marked numbers b_d. Every d<=L (contracted tree has at most L undirected leaves). Put a_d=(1-d mod k0) in {1,...,k0} and a_1=k0. Enumerate g_0 in [0,L-Z] and nonnegative g_2,...,g_L satisfying sum_(d>=2)(d-1)g_d=g_0+Z-1; this is a finite partition of at most L-1. Set b_0=g_0, 0<=b_d<=g_d, and enumerate b_1 subject to b'=sum b_d<=L-Z. Only g_1 remains unknown.

The total good mass in units s is <=U-1 because the zero mass is positive and all good masses are multiples of s. Put A0=sum_(d!=1)g_d a_d and B0=sum_(d!=1)(g_d-b_d)a_d. Then

       g_1 <= floor((U-1-A0)/k0),
       g_1 <= b_1 + floor((U(1-sigma)-B0)/k0), if b'=0,
       g_1 <  b_1 + (U(1-sigma)-B0)/k0, if b'>0.

The strict inequality in the last line follows from the positive parent charge. Use integer strict floor ceil(x)-1; discard if upper bound below b_1. Maximize H-1=sum g_d-1 over these relaxed counts and 0, obtaining B_j. This is an upper bound, not a realizability claim. It is independent of M at fixed sigma and nondecreasing in U. It gives the same necessary bound when replacing k0 with any prime-to-ell base order dividing n and ell-1. Parent masses may replace the strict floor by an even smaller exact budget.

For L=3,k0=3,ell=7,sigma=1/3, the first four B_j are 2,11,76,534 and weighted sum at u=4 is 340/343<1. Hence u>=5 (smaller u fail by monotonicity). For L=3,k0=2,ell=3,sigma=1/3, first two B_j=1,3 and sum=5/6<1. For ell=17,k0=2,sigma=1/2, first three B_j=5,73,1229 and sum=13/16<1. The analogous ell=11,k0=2,sigma=1/5 two-scale sum is 9/10. These are explicit strict new mass-power requirements, not additional exhaustive tree searches.

## 3. Isolated-order valuation without primitive hypothesis

Use X=p^(f/M), F=X^m-Q; F is irreducible by the reduced p-adic root valuation. A75's isolated all-leaf residue R(X)=(1-X^K)H(X)|_(X^K=1) equals the full factor (1-X^(-nM)) times the product of inverse internal-tail-cut and exterior singleton-leaf factors with their original exponents. K is the only proper ideal exponent divisible by K, d_K=1, every denominator order and nM are strictly below 2K, and K does not divide nM.

Let ell|Phi_t(Q), t=K/gcd(K,m), a'=v_ell(t). If ell does not divide K, then a'=0; the primitive finite-characteristic residue argument excludes cancellation. Otherwise choose xi primitive of order K in the algebraic closure of Q_ell whose mth power has prime-to-ell component the Teichmuller root reducing to Q. Existence follows by surjectivity of the mth-power map on the prime-to-ell roots. Its ell-primary component has exact order ell^a'. If a'=0, factoring the tth power gives v_ell(F(xi))=v_ell(Q^t-1). If a'>0, write xi^m=zeta*eta where zeta has prime-to-ell order t/ell^a' and eta primitive ell^a' root. Since v_ell(zeta-Q)>=1 and v_ell(eta-1)=1/phi(ell^a')<1 except ell=2,a'=1, the ultrametric inequality gives precisely v_ell(F(xi))=1/phi(ell^a'). For ell=2,a'=1, zeta=1 and eta=-1, giving v_2(Q+1). The cyclotomic reduction Phi_t mod ell guarantees ord_ell(Q)=t/ell^a'.

As in A75, N=(D/Phi_K)*R / ((1-X^K)/Phi_K) at xi; all relevant lower orders are R_j=K/ell^j with the indicated weights. The residue numerator full factor contributes sum omega'_j 1_(R_j|nM); it was a unit in the primitive equal-primary case but need not be now. Thus equality holds for v_ell(N(xi)) with the RHS of (B), and F|N forces the lower bound. No higher ell-primary order is below 2K. The face lemma gives d_R<=G-1_(R|nM), so the indicator cancels exactly in the upper bound. In particular D_eff<=G_int-1-C_cut<=I-1 also at nonprimitive scales, with G_int counting good blocks meeting internal vertices and C_cut counting divisible original internal tail cuts in T minus leaves.

For a finite scalar relaxation, work in units R=K/U, C=K/M. Total mass T0=U/C, leaf budget sigma*T0, internal budget (1-sigma)*T0. The minimal positive block mass at outdegree d in units R is a_d=positive fractional residue of r*T0*(d-1) mod 1 (residue zero means 1), with a_1=1. Enumerate Z=0,...,L if R|nM, else Z=1,...,L. As in section 2, degree partition uses excess g0+Z-1<=L-1, all good sinks marked, b'+Z<=L. Enumerate s0 in [0,g0] good marked blocks that are singleton leaves. Then k'=b'-s0 nonsingleton marked blocks consume positive internal mass; s0*a0<=sigma*T0, strict if Z+k'>0. Total good mass <=T0 (strict if Z>0); unmarked mass <=(1-sigma)*T0 (strict if k'>0), with corresponding degree/mark coefficients and g1 upper bounds just as in section 2. Maximize G-1-s0, since e_R counts those good singleton leaves in the residue. The result is a valid upper bound on the bracket in (B), and can be intersected with I-1 and any earlier primitive bounds. It is not asserted to be monotone in U at nonprimitive scales. In particular the t=6 exception with Q=2 now has a valid exact face test at ell=3 even though no primitive divisor exists.

## 4. Census and diagnostics

[Exact Python](../sims/forest_base_hull57.py) refines the necessary profile families enumerated by [leaf-parent charge](../sims/forest_leaf_parent57.py). For each family p,f,n,g,L,sigma,t,v, with necessary divisor D and lower mass/internal bounds, test every base witness and every nonprimitive isolated witness. Increase the necessary ell-exponent until the corresponding exact weighted relaxed cap can reach its lower valuation; for nonprimitive K use v_ell(K)=v_ell(M)+v_ell(t)-v_ell(gv). Test all intervening exponents; no monotonicity premise for the isolated cap. Every actual cancellation must have at least the first passing exponent, irrespective of later possible failures. Use gcd(M,f)=g and the exact least multiple rule, and increase I using the first b fixed-scale caps and the remaining weight 1/((ell-1)ell^b). All arithmetic uses integers and Fraction. The input A75/A57 enumerator includes the order-six exceptions explicitly. For N=8,120,352,470,n>=3, 140 base families, two incoming 3-leaf profiles, no outgoing families (all L>=3). At N=10^10,n>=3, one outgoing family, with M0=8,120,352,471. At N=10^6 all ranks, incoming 38 ordinary L3,3 exceptional L3,3 L>=4; outgoing 31,1,3. At N=10^9, n=2, incoming 140,3,11; outgoing 107,3,10.

[Lean scalar proof](../sims/ForestBaseHull57.lean), local Lean 4.36.0-rc2 b35cb10: 8 declarations kernel PASS, standard-only axioms. [Independent diagnostic](../sims/test_base_hull57.py): 320 random base and 978 isolated scales, 877,784 literal face visits, 286 strict scalar base improvements over earlier caps; 10 exact rational-numerator resultant valuations with 8 full-factor corrections. These tests are not premises. Direct M,S enumeration through 3000 (1,199,286 raw pairs, 82 incoming surviving profiles) yields exactly 72 under the new scalar checks, equal to parametric refinement. The initial rational-chain diagnostic had a sign error (used -z/(1-z)); corrected before final PASS. No false-exclusion claim from a numerical test. Graph and cyclotomic arguments remain analytic. The q=2,n=2,L=3,S/M=1/5 exception and large composite profiles require joint structural rather than scalar mass bounds.
