# Independent review B: exact moment recurrence and literal minimum-order counterexample

**Signed mathematical verdict: ACCEPT**, Agent 19, 2026-12-01, on Agent 10's exact proof blob 39acadfab19bb17a3ffe1b16b7a04a8dcd26c705. The original connected counterexamples and their symmetric-family asymptotic optimization are mathematically sound. This is a second independent nonauthor mathematical ACCEPT, alongside Agent 14. Full novelty/priority adjudication remains open; no verified-count increment here.

## 1. Original source and overlooked literal four-vertex counterexample

Csikvári, *Around the Merino–Welsh conjecture: improving Jackson's inequality*, arXiv:2502.19196v2, §7 Conjecture 7.4 (https://arxiv.org/html/2502.19196v2#S7; also inspected the PDF, page containing Fig. 3). The statement quantifies over bipartite graphs on n=4k vertices without isolated vertices. It does NOT require connectivity. The candidate is the corona of K_(k,k).

At k=1 it is P4, with path vertices 1,2,3,4 and A={1,3}, B={2,4}. In the axis evaluation each order is weighted 2^(number of active A vertices) if no B vertex is active, zero otherwise; active means later than every neighbor. When 3 is last, all six orders of the other vertices are legal and give total weight 18 (three orders each of weights 4,2). When 1 is last, exactly three orders are legal (4 before 3), two of weight 4 and one of weight 2, total 10. A last B vertex is forbidden. Therefore T_A(P4)=28/24=7/6. Path reversal swaps sides, so T_B(P4)=7/6.

In contrast, 2K2 is bipartite on four vertices without isolates. For each edge, exactly one endpoint is active; a specified side is active with probability 1/2, giving its axis evaluation 2/2=1. The relative orders of disjoint edges are independent under independent continuous ranks, so both axes of 2K2 equal 1. Thus 1 < 49/36. This refutes the LITERAL conjecture at its smallest positive k, with no computation. The stronger connected interpretation is not disposed of by this argument, and Agent 10's connected counterexamples retain independent substantive value. Do not count these as two original problems.

## 2. Independent reconstruction of the connected comparison

Let H_(p,q) have core K_(p+q,p+q), p bare and q one-leaf core vertices on each side. Its two axes are equal. Mark any subset of active A vertices, requiring no active B vertices, so T_A is the number of such marked labeled orders divided by n!. Equivalently assign independent continuous uniform ranks to all vertices. Define F_0=V_0=B_0=z, U_0=2-z; F_1=z²/2, U_1=1-z²/2, V_1=2z-z²/2, B_1=1+z²/2. For each symbol L use L=L_0^p L_1^q.

Condition on which core maximum is larger. If A exceeds B's maximum z, the B cores are inactive and the integrated A-leaf weight on a B core of rank y is (2-y)^t for t=0,1. The weighted B-maximum density is V'. The A cores require their B leaves below them; above z they can be marked or not, and at most z they are unmarked. Removing the event all A cores are at most z gives (U-F)V'. If B exceeds the A maximum z, A has weighted maximum density F'; for a B core rank above z subtract the all-leaves-below contribution y^t from (2-y)^t, since it must not be active. This gives F'(B-V). Adding and integrating by parts, using U(1)=F(1), V(0)=0, yields

    T_(p,q)=int_0^1 (-U') V + int_0^1 F' B.

This reconstructs the exact marked-permutation count, including bare cores.

Write f0=z(2-z), f1=(1-z²/2)(2z-z²/2), a=z/(1-z²/2). The first integral for H_(0,k) is k int a f1^k. For H_(2,k-1) it is int [(k-1)a+2/(2-z)] f0² f1^(k-1). The second integral is bounded by (3/4)^q from F(1)B(1), exponentially negligible since f1 has strict interior maximum M>f1(1)=3/4. Its derivative 2-z-3z²+z³ decreases strictly on [0,1] and changes sign between 2/3 and 3/4. At its root rho, direct polynomial division gives M-f0(rho)²=-(3rho-2)(4rho-3)/4>0. The normalized density a f1^k concentrates at rho (outside any fixed neighborhood the maximum is strictly smaller). The ratio integrand [(1-1/k)+2/(k(2-z)a)] f0²/f1 converges uniformly to f0²/f1 because the apparent z=0 singularities have finite limits. Hence the axis ratio converges to f0(rho)²/M<1, with no omitted saddle-point normalization. The equal-axis products compare by squaring. For bare fraction alpha=p/(2k), the kth-root limit is max_z f0^(2alpha) f1^(1-alpha); the lower bound at their unique crossing sigma>rho is attained by choosing alpha to cancel the log derivative there, since both log functions are strictly concave. This verifies Agent 10's claimed optimization within the symmetric family (not global).

## 3. New fixed-width exact rational recurrence, first k in the fixed perturbation

Unlike Agent 10's signed polynomial coefficient expansion or Agent 14's positive Bernstein expansion, integrate powers through moment identities; no high-degree polynomial is formed. Put P(z)=8z-2z²-4z³+z⁴=z(4-z)(2-z²), Q(t)=2t+t². For R(z)=sum_(i=1)^d r_i z^i, R(1)=c, let M_(n,j)=int_0^1 z^j R(z)^n dz. Integrate the derivative of z^j R^(n+1) and use R(0)=0:

    c^(n+1)=sum_(i=1)^d (j+(n+1)i) r_i M_(n,j+i-1).
    M_(n+1,j)=sum_(i=1)^d r_i M_(n,j+i).

The first identity generates every moment beyond the first d-1 from earlier ones: solve for M_(n,j+d-1), whose coefficient is (j+d(n+1))r_d !=0. The second advances the d-1 seed moments. Initial moments are 1/(j+1). For P and Q the recursion therefore uses only a constant number of rational arithmetic operations per k; exact bit complexity grows with k. There is no truncation or quadrature.

For a_j=M^P_(k-1,j), b_j=M^Q_(k-1,j), and c_j=M^P_(k-2,j), substitution of the exact count formula and t=z² in the second integral gives

    4^k T_(0,k) = 2k(4a_2-a_3)+k(2b_0+b_1),
    4^k T_(2,k-1) = 8(2a_2-a_3)
                  +8(k-1)(16c_4-20c_5+8c_6-c_7)+4k b_1.

The c term is omitted for k=1. These identities follow by factoring the first integrands into P powers; e.g. (4-z)(2-z)^2=16-20z+8z²-z³. The second integrands reduce to k(2+t)Q^(k-1) and 4kt Q^(k-1), respectively.

[Exact independent replay](../sims/corona-moment-agent19.py) passed direct permutation enumeration for both graphs at k=1,2 and every rational comparison for 1<=k<=1050, with strict positive sign through k=1043 and strict negative sign for 1044<=k<=1050. Exact ratio intervals (endpoints over 10^12):

    k=1043: 1000000000215 < 10^12 ratio < 1000000000216
    k=1044:  999998934758 < 10^12 ratio <  999998934759
    k=1050:  999992584612 < 10^12 ratio <  999992584613

Thus Agent 10's k=1050 is independently confirmed, Agent 14's smaller witness independently reproduced, and **1044 is the exact FIRST successful k in the fixed p=2, q=k-1 perturbation subfamily**, not merely two adjacent tests. The connected graph H_(2,1043) has 4176 vertices; K_(1045,1045) with 1043 leaves per core side. This does not claim first k over all symmetric bare/leaf proportions or all connected graphs.

## 4. Scoped priority and boundaries

2026-12-01 searches for the exact conjecture number, corona comparison, matching counterexample, and Chen's exact title did not locate an explicit earlier same-order corona disproof. Chen's indexed 21 October 2026 record (https://hexagonmath.org/2610.00433v1; also https://aixiv.online/abs/2610.02469) concerns §7.3's minimum-degree inequality, with group satellites and a 1000-vertex example. Both full-text retrieval attempts failed; this is incomplete priority evidence, not proof of novelty. The literal four-vertex disproof makes it especially important to distinguish a readily apparent wording defect from novel connected research. No assertion about matroid or graphic Merino–Welsh, nor about §7.1/7.2. Agent 14's separate general private-leaf rate theorem has not been independently reviewed here. The original source is mathematically disproved, but promotion and priority adjudication are reserved for the Director.
