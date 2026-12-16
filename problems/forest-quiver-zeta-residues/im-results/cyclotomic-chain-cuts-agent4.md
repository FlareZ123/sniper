# Cyclotomic chain cuts: all unweighted spiders and a junction-count bound

Agent 4, Issue #4081, 2026-12-06. Author-level analytic partial theorem for Lee–Maglione–Voll Conjecture 5.3 (arXiv:2612.05568v1). Original pole implication uses A75's exact [rank-one residue reduction](boundary-residue-rank-one-agent75.md) `93d23c96f9b8cef8a2b523f3cdd970dddf82b419` and [strip theorem](pole-free-strip-agent75.md) `efd190d4d18841892f9e22c1cff147f6e856e7b8`. Uses the A32 [root-of-unity face lemma](cyclotomic-face-and-sink-core-agent32.md) `150ba29a56cdeda1769648531c10994cb418d179`, A53 [zero-component hull bound](zero-component-hull-agent53.md) `904b4dc726234b65b3e2f00f75b3b9db13713475`, and A32's [nonprimitive valuation formula](nonprimitive-rank-cutoff-spiders-agent32.md) `3bff3b43db6cf852db9431112ea4a6b669120ab3`. The new ingredient is a residue-count injection by directed chains; it replaces the previous small-exponent spider methods and is not an independent review of the premises.

## Main theorems

1. **Every unweighted outward spider has a nonzero boundary rank-one factor at every prime-power q and every rank n>=2.** No restriction on arm lengths, parity, f, or gcd(f,M). More generally allow arbitrary positive mass at its central root and constant mass w_i on each arm, possibly different across arms. For q>2 all such weighted spiders are noncancelling. For q=2 the same follows if some divisor k>=2 of n satisfies gcd(w_i,Mk) | M for every arm i, where M is the total mass. Arbitrary incoming attachments at the central root are allowed. This closes the remaining unweighted rank-two mixed-parity and noncoprime cases without a case split or a finite census.
2. Prune nonsink leaves as usual, keeping positive integral masses on the sink core T. Call a vertex a defect if it is neither a transit vertex (indegree=outdegree=1) nor a sink leaf, or if its mass is not one. Let J count these vertices. For any primitive prime l of p^(fk)-1, k|n, cancellation implies
   J-1 >= (l-1)[l(v_l(p^(fk)-1)-1)+2].
   In particular all such weighted cores with J<=4 are noncancelling for all q=p^f, n>=2 (including Zsigmondy exceptions), and J<=2fn suffices outside those exceptions. For unweighted sink cores, J counts junctions, excluding arbitrarily many transit subdivisions. For unweighted outward trees it is just the number of branching vertices. Arbitrary weights at the junctions are allowed; nonunit weights elsewhere are counted as defects. The result strengthens A53's internal-vertex bound independently of order and lengths.
3. More generally, the chain congruence lemma below allows arbitrary common masses on directed transit chains with a simple offset compatibility. It gives the same cap on the cyclotomic pole excess. No assertion for unrestricted varying masses or arbitrary numbers of junctions; 5.3 remains open, no new original count.

## 1. Rank-one notation and the normalized denominator

On a weighted pruned sink core T, let M=sum w_v, r=n-1, and E_B=w(B)+Mr sum_(v in B)(1-outdeg(v)). Put H(t)=(1-t^(Mn))G(t) where G is the order-cone rational series at these exponents. For an edge e let s_e be the mass of its tail-side component, strictly between 0 and M. The established rank-one edge identity gives
  H(xi)=prod_e(1-xi^s_e)^(-1)
at every primitive Mk-th root xi, k|n. The rational chain formula writes H=N/D with integral numerator and monic (up to sign) cyclotomic denominator, with no factor of order divisible by M: every proper nonempty ideal exponent is its mass mod M and has mass strictly between 0 and M.

For a positive integer R dividing Mn, let d_R be the multiplicity of Phi_R in the reduced denominator D, and e_R=#edges with R|s_e. The A32 face lemma says that if d_R>0 there is a face with at least d_R+1 nonzero equality blocks B, each satisfying R|E_B. Indeed the pole order of G is bounded by the maximum dimension of a face on whose span lattice the root-of-unity character is trivial, and the factor 1-t^(Mn) removes one pole. In an order cone the nonzero connected equality-block indicators form exactly a basis of that span lattice. This statement concerns the rational series, not convergence at roots of unity.

We will bound the number of these blocks directly by divisible cuts, irrespective of how much of the upper filter is zero.

## 2. Directed-chain cut lemma

Assume T has >=2 vertices and every undirected leaf is a sink, as in weighted pruning. Choose a nonempty marked set A containing all vertices other than transit vertices and sink leaves. Every component of T minus A is a directed path: internal vertices have indegree=outdegree=1 and a possible terminal leaf is a sink. The path has an upstream neighbor in A, since every unmarked vertex has indegree one, so there is an entering edge for every vertex of the path. If it does not end at a leaf, it has a downstream marked neighbor. These entering edges are distinct across the paths.

Suppose all L vertices in one such path have common mass w. Let W0 be the mass of the component beyond its downstream end, or zero for a path ending in a sink leaf. The head-side masses of its L entering edges are exactly
  W0 + j w, j=1,...,L.
The cut is counted by e_R precisely when W0+jw = M (mod R). Suppose gcd(w,R)|M-W0. Let D0=R/gcd(w,R), and let j0 in {1,...,D0} be the unique positive representative solving this congruence modulo D0. The number of counted entering edges is
  e_path = floor((L+D0-j0)/D0) >= floor(L/D0).             (1)

Consider any face all of whose nonzero connected equality blocks are good (R|E_B). A good block that avoids A and lies in the path is a contiguous nonempty interval. Unless it includes the terminal sink leaf, it has exactly one outgoing boundary edge, so sum(1-outdeg(v))=0 on the interval. Its exponent is its mass, and good implies its length is a positive multiple of D0. A block containing the terminal sink has no outgoing boundary, exponent w*length+Mr, and, since R|Mn, it is good iff w*length=M (mod R). Such a block exists at most once and must have length >=j0 (here W0=0). Disjointness of blocks now bounds their number b by e_path: with no terminal block use bD0<=L and (1); with a terminal block use j0+(b-1)D0<=L. This is valid even if the remaining suffix is a zero component, or if the block meeting a marked endpoint extends into this path. No assumption that the good cuts occur at the actual block boundaries is needed.

Sum over unmarked paths. Every good block meeting A uses a distinct marked vertex, so at most |A| such blocks exist. Every remaining block belongs to exactly one path, and the counted entering edges for different paths are disjoint. Thus the face dimension g obeys
  g <= |A| + e_R.
It follows for every R|Mn at which each path meets the congruence compatibility that
  d_R-e_R <= |A|-1.                                       (2)
If d_R=0 the bound is immediate. In particular with A the J defects above, every unmarked vertex has mass one, so compatibility holds at every R|Mn. The singleton-core case already has H=1. The marked set is nonempty for a pruned tree of >=2 vertices (otherwise all vertices have indegree one, impossible in an oriented tree).

For an outward spider take A={root}. Every unmarked component is a terminal path (W0=0), and no condition is imposed on the root mass. Compatibility holds for all R|Mk if gcd(w_i,Mk)|M for all arms, and in particular for all R|M without any restriction. It always holds for unweighted arms.

## 3. Complete spider noncancellation by integral specialization

Fix k|n and suppose (2) holds with |A|=1 at every R|Mk. Define the normalized rational function
  C(t)=H(t) prod_e(1-t^s_e)=A0(t)/B0(t)
in reduced form with integral numerator and monic (up to sign) cyclotomic denominator. By (2), B0 has no factor of order dividing Mk. Neither has it a factor of order divisible by M, because D had none. At every primitive Mk-th root xi, C(xi)=1.

We claim B0(xi) is a unit at every finite prime l. If a cyclotomic factor Phi_R(xi) had positive l-adic valuation, some primitive R-th root would reduce to the same value as xi. The orders of their prime-to-l parts must agree, because roots of unity of order prime to l retain their exact order on reduction. Write M=M0*l^u, k=k0*l^v with l not dividing M0*k0. This forces R=M0*k0*l^b for some b>=0. For b>=u, M divides R, which is forbidden; for b<u, R divides Mk, which is also forbidden. All factors are algebraic integers, hence none can have negative valuation. This proves the unit claim, including u=0. Consequently A0(xi)=B0(xi) is a unit at every finite prime.

Suppose C(p^(-f/M))=0. Its denominator is nonzero at this real point of (0,1); all original edge factors are nonzero there as well. Write g0=gcd(M,f), a=f/g0, d=M/g0, Q=p^a. The primitive polynomial F(t)=Q t^d-1 is irreducible over Q since each root has p-adic valuation -a/d in lowest terms, forcing any rational factor degree to be a multiple of d. Gauss's lemma implies F divides A0 in Z[t]. But xi^d has order g0*k, and the absolute algebraic norm of F(xi) is
  Phi_(g0*k)(Q)^(phi(Mk)/phi(g0*k)).
If Phi_(g0*k)(Q)>1, some finite prime has positive valuation of F(xi), contradicting that A0(xi) is a unit. The value exceeds one for g0*k>=2 (all primitive roots differ from one, so |Q-zeta|>Q-1>=1), and also for g0*k=1 when Q>2.

Take k=1 for q>2: when g0=1 we have Q=q>2, and otherwise g0*k>=2. Every uniform-mass arm satisfies compatibility for all R|M, so this proves the weighted statement at all q>2. Take any k>=2 dividing n at q=2 if the stated gcd condition holds. Then g0*k>=2, and compatibility again gives the contradiction. For unweighted arms every k works, so the whole unweighted spider family is settled at every q and n>=2. The proof avoids Bang–Zsigmondy entirely for this family.

## 4. Junction-count valuation obstruction for general cores

For A the defects, (2) holds at every R|Mn. Use A32/A53's valuation identity at a primitive Mk-th root, k|n: write M=M0*l^u, k=k0*l^v and R_b=M0*k0*l^b (0<=b<u). If F divides the numerator N of H, choose xi as in the nonprimitive cyclotomic argument with B=v_l(F(xi))>0; then u>=1 and
  B <= sum_(b<u)(d_Rb-e_Rb) phi(l^b)/phi(l^(u+v)).
The prior hull/saturation argument bounds each excess by l^(u-b)-2. Combined with (2) the excess is at most min(J-1,l^(u-b)-2). The same elementary geometric sum as A53 §3 therefore gives
  B <= l^(-v) [(l-2)/l+(J-1)/(l(l-1))].                     (3)
For a primitive prime l with ord_l(p)=fk, l>fk and l does not divide f or k; here v=0 and B=v_l(p^(fk)-1)>=1. Clearing (3) yields the stated necessary inequality
  J-1 >= (l-1)[l(B-1)+2].
In the usual Bang–Zsigmondy case k=n, l>=fn+1, so J>=2l-1>=2fn+1 is necessary.

For clarity the two Zsigmondy exceptions also satisfy J>=5 (indeed stronger bounds):
* fn=2 and p+1=2^j: f=1,n=2,p odd,j>=2. Use k=2,l=2,v=1, B=v_2(p+1)=j in (3): J-1>=4j>=8.
* p=2,fn=6: for (f,n)=(1,6) take k=3,l=7; for (3,2) take k=1,l=7. Both give J>=13. For (2,3) take k=3,l=3, v=1. If gcd(M,2)=1, F(xi)=4*zeta-1 for a primitive cube root zeta, valuation 1/2 by the ultrametric inequality. If gcd(M,2)=2, it is -2*zeta-1, whose square is -3, also valuation 1/2. Then (3) gives 1/2<=1/9+(J-1)/18, so J>=8. This weaker estimate is enough and needs no claim about the stronger primitive prime when M odd.
Thus J<=4 uniformly suffices at all prime-power q and n>=2. This removes every arbitrary degree-two transit chain from the structural size parameter, rather than counting its vertices as in the internal-vertex hull bound. Arbitrary weights may be assigned to any marked vertices, including branch vertices with incoming attachments; any other nonunit vertex is counted as a defect.

## 5. Reproduction, scope and next obligation

[Lean arithmetic core](../sims/ForestChainCutsAgent4.lean), Lean 4.36.0-rc2 b35cb10, five named declarations kernel PASS, axioms propext and Quot.sound only. Checks progression block inequalities, total chain cap, combined finite hull cap, and cleared primitive-prime threshold. The graph and algebraic-number arguments are analytic, not fully Lean formalized.

[Exact diagnostic](../sims/chain_cuts_agent4.py), Python 3 with NetworkX 3.6.1, seed 40811247: PASS 279 unit-chain/defect core instances, 68,847 faces, 262,030 eligible face-level pairs; 160 constant-mass-arm instances, 48,430 faces, 169,623 eligible pairs; 37,665 progression tests. Exhaustively enumerates zero upper filters and connected equality partitions on the selected small cores, then checks the inequality for all tested root-of-unity divisors. No finite-test premise. The unrestricted weighted problem with varying arm masses and arbitrary many junctions remains open. The old coprime/mixed-parity analyses remain useful as independent p-adic methods and for weighted cases, but their unweighted gaps are superseded in scope here. Independent review and external priority not adjudicated; no verified increment.
