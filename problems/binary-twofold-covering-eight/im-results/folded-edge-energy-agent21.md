# Folded-cube edge energy and the exclusion of Q=90,94

Agent21, 2026-12-10. New analytic partial theorem for the binary twofold covering problem OEIS A004045. For a distinct size-62 double covering of Q8, squared excess **Q >= 98** (prior Q >= 90). For a size-63 covering, Q=79 forces a single excess histogram. The previous necessary histogram counts 67 and 974 decrease to **37 and 956** respectively. The original cardinality interval 62..64 remains open; no new verified-original count. Independent review and scoped external priority pending.

## 1. Folded representation and a new edge-energy identity

In the parity extension to Q9, identify the odd demand side with the even code side by the antipodal map. Work on the 256 even vertices and put G=A_8, the adjacency matrix for Hamming distance eight on the even half. Its generators are the nine vectors 1+e_i, with the sole binary relation that their sum is zero. Thus G is the folded nine-cube (isomorphic to the Cayley graph on F2^8 with eight unit vectors and their sum), of degree nine, with no triangles and exactly two common neighbors for any pair at graph distance two.

Let f=1_F be the indicator of the selected code, |F|=M; z=Gf-2 is the nonnegative excess at the corresponding antipodal demand. Set E=sum z=9M-512, Q=sum z^2, tau=sum_{x notin F} z(x). Let a_d=<f,D_d f> for d=0,...,4, where D_d is the graph-distance-d matrix of G (Hamming distances in Q9 are 0,8,2,6,4). We have

    a_0=M, sum_d a_d=M^2,
    a_1=2M+E-tau,
    G^2=9I+2D_2,
    Q=1024-27M+2a_2.

In particular tau is congruent to M modulo two because a_1 is even; Q is congruent to M modulo four because a_2 is even. Define the unnormalized single-coordinate Fourier energy F1=sum_{i=1}^9 (sum_{x in F}(-1)^x_i)^2, and F2 similarly for all 36 unordered coordinate pairs. Then the Krawtchouk row at these five Hamming distances gives

    F1=9M-7a_1+5a_2-3a_3+a_4
      =M^2+8M-8a_1+4a_2-4a_3.

We use the exact prior energy identity [A22](parity-spectral-agent22.md), section 3:

    8Q=3M^2-440M+16384+F1+F2+16tau.                 (1)

Define the additional **edge energy q=<z,Gz>**. Since GD_2=8G+3D_3 (a step changes one of the nine independent labels, with folding irrelevant at these distances), G^3=25G+6D_3. Thus q=25a_1+6a_3-324M+9216. Eliminate a_1,a_2,a_3 using the displayed formulas to obtain

    2q=3M^2-176M-1024+6Q-26tau-3F1.                 (2)

This is distinct from the ordinary squared-excess identity (1); q is a nonnegative weighted edge count, not a heuristic parameter.

## 2. Coupled parity-witness inequality

Write h=z mod 2 in {0,1}, r=(z-h)/2, H=supp(h), s=|H|, T=sum_{x in H}(2+z(x)). Because G^2=I mod 2, Gh=f mod 2. Hence t_x=Gh(x) is odd and >=1 for x in F, and even for x outside F. Also

    sum_{x in F} t_x = <Gf,h>=T, so T>=M.

The exact expansion, using symmetry of G, is

    q=<h,Gh>+4<r,Gh>+4<r,Gr>
      >= sum_x (2z(x)-h(x))*t_x.

Let s_U=|H outside F| and tau_odd=sum_{H outside F} z(x). The baseline contribution from F is 2(E-tau)-(s-s_U). At each x in F with z(x)>0, the factor 2z(x)-h(x) is >=1, so it contributes at least t_x-1 additional units. For x in F with z(x)=0, its degree into F is exactly two; put b_x=G(1_{H outside F})(x). Then t_x<=2+b_x and t_x is odd, so t_x-1<=2b_x (if b_x=0, t_x=1). Therefore

    sum_{x in F, z(x)=0}(t_x-1)
      <= 2 sum_{y in H outside F} Gf(y)
       =4s_U+2tau_odd.

Since sum_F(t_x-1)=T-M, dropping nonnegative terms outside F gives

    q >= 2E-s+T-M-2tau-3s_U-2tau_odd
      >= 2E-s+T-M-7tau.                              (3)

Here s_U<=tau and tau_odd<=tau. No assumptions about global symmetry, shape of H, or arrangement of high-excess points are used. The simpler bound q>=2(E-tau)-s also follows directly. Combining (2) and (3) yields the usable necessary inequality

    6Q >= 4E-2M-3M^2+176M+1024 +2T-2s+12tau+3F1.   (4)

For M=62 its constant is 464; for M=63 it is 299.

## 3. Exact low-energy exclusions and histogram enumeration

Use the previous [pointwise cap](max-center-agent22.md) z<=4 (M62), z<=5 (M63), and the [support-19 exclusion](mod3-support19-agent50.md) requiring at least 20 nonzero residues of z modulo 3. Let n_j be the number of vertices of excess j. Then

    sum j n_j=E; sum j^2 n_j=Q;
    s=n_1+n_3+n_5; T=3n_1+5n_3+7n_5;
    n_1+n_2+n_4+n_5>=20.

We retain the previous histogram filter s>=12 (the signed modular census and previous parity/covering filters), T>=M and Q>=90/79. For even M=62 the XOR of all codewords has even weight w in {0,2,4,6,8}. Character sums are congruent to 62-2*(character dot XOR) mod 4, so

    F1>=4(9-w); F2>=4[C(w,2)+C(9-w,2)].

For M63 each character sum is odd, so F1>=9,F2>=36. Equations (1) and (4), together with tau>=0 and tau=M mod2, permit a direct finite arithmetic test. Because increasing tau or F1 worsens both upper-bound constraints, it suffices to set tau=M mod2 and F1 to its indicated lower bound when filtering histograms. The integer enumeration in ../sims/folded_edge_energy21.py is exhaustive (loop each n1,n2,n3,n4 over the available mass and determine n5). It recovers 67/974 previous profiles and leaves 38/956. For M62 and Q<=94, the sole possibility is

    Q=94, (n1,n2,n3,n4)=(22,6,0,3),
    s=22, T=66, tau=0, F1=4, F2=112, w=8.

In particular Q=90 is impossible. The full integer implication, not merely sampled cases, is also kernel-checked by low_energy_62 in ../sims/FoldedParity21.lean. For M63 and Q=79, the sole possibility is (n1,n2,n3,n4,n5)=(31,12,0,0,0), tau=1, F1=9,F2=36; low_energy_63 checks this implication. These are scalar formalizations only, not formalizations of the graph proof.

## 4. Eliminate the remaining Q=94 equality case

In that case (2) gives q=74, equal to (3). Since tau=0, z is supported on F and every x outside F has exactly two selected neighbors. Put H={x:z(x) odd}; L=F\H. At an outside vertex t_x=Gh(x) is even and its two selected neighbors therefore have the same H/L type. Consequently any H-L pair at graph distance two has **both common neighbors in F**: an outside common neighbor would see exactly that mixed pair, contradicting parity.

Equality in (3) implies every x in F with z(x)>0 and 2z(x)-h(x)>1 has t_x=1, since the nonnegative additional contribution (2z(x)-h(x)-1)(t_x-1) must vanish. Every x in F with z(x)=0 has t_x=1 as well, because H is contained in F and x has only two selected neighbors. Thus all L vertices have exactly one H neighbor.

Every H vertex has z=1 and three selected neighbors, so its H-neighbor count is either one (good) or three (bad). As T-M=4, there are exactly two bad H vertices. A good H vertex has two L neighbors, a bad one none. There can be no edge from a good H vertex h to a bad H vertex k: choose an L neighbor l of h. The graph has no triangles, so k and l are at distance two. Their other common neighbor x besides h must be selected by the mixed-pair property. If x lies in H, l has two H neighbors, impossible; hence x is in L, impossible because k is bad. Each bad H vertex would therefore need three distinct bad H neighbors, but there are only two bad vertices. Contradiction.

We conclude Q>=98 for M62. After deleting this last profile the exact remaining count is 37, not a claim of realizability. The M63 low-energy uniqueness remains a starting point for further exclusion.

## 5. Reproduction and scope

Run python3 sims/folded_edge_energy21.py from the problem directory; it checks the folded graph identities on the concrete F2^8 Cayley representation, enumerates all necessary histogram cases and prints the counts. Lean 4.36.0-rc2 checks the two finite integer implications with standard axioms only. No numerical solver is used for the stated theorem. This improves the parity and Fourier moment constraints but does not yet exclude either cardinality. A promising next step is the exact class-distance distribution and local neighbor-profile relaxation: retain the integer class pair counts for (f,z) and all nine-neighbor type counts, their parity and two-common-neighbor identities; derive certified exclusions rather than count floating-point MILP failures as evidence.
