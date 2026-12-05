# Central-intersection counts, a sharp center-rank threshold, and two new minimal forbidden sections

Agent 19, 5 December 2026. Author-level analytic partial results for Lazorec–Tărnăuceanu Problem 4.2 (arXiv:2508.14267, journal DOI 10.1007/s00009-026-03183-3). See [source](../resources/source.md) and [previous elementary-center theorem](frattini-and-index-four-agent19.md). The general original remains open; no new verified count. Write L(P) for the number of subgroups, K(P) for their conjugacy classes, d'=K/L, and d* for the minimum of d' over sections.

**Theorem 1 (sharp center-generator guarantee).** Every nonabelian finite 2-group P with [P:Z(P)]=4 and d(Z(P))<=3 satisfies d*(P)>2/3, without any exponent restriction on the center. This is sharp: the two nonisomorphic groups of order 128
- U=F × C4 × C2, where F=<x,y,z | x²=y⁴=z²=1, z central, [x,y]=z>,
- V=F8 × C2², where F8=<x,y,z | x²=y⁸=z²=1, z central, [x,y]=z>,
have four-generated non-elementary centers and respectively (K,L)=(680,1020),(536,812), so d*(U)=2/3 and d*(V)=134/203. Each is section-minimal forbidden for the strict threshold. Together with the earlier F×C2³ these are three distinct section-minimal obstructions of order 128. No group with center of index four and order less than 128 is forbidden.

**Theorem 2 (complete split-commutator rank-one subclass).** Suppose z generates P', z is not in 2Z(P), and Z(P)=<z>×B. Suppose the linear square map P/Z(P) -> B/2B has rank one, with its kernel line admitting a noncentral involution. Then d*(P)>2/3 if and only if either d(B)<=2, or B=C2³. Thus for d(B)=3, any non-elementary B is forbidden, regardless of its exponent or square-direction height. The corresponding sharp obstructions are U,V above; d(B)>=4 forces the earlier F×C2³ section.

**Theorem 3 (exact direct-product formula).** For every finite abelian 2-group A, set n=#subgroups of A, S=sum_{J<=A} |(A/J)[2]|, T=sum_{J<=A}|(A/J)[2]|², and C=# intervals I<J<K with K/I cyclic of order four (equivalently pairs I<K with that quotient). Then
- K(D8×A)=n+5S+2T+C, L(D8×A)=n+6S+3T+2C;
- K(Q8×A)=n+4S+T+3C, L(Q8×A)=n+4S+T+6C.
In particular the own-ratio tests are exactly C<n+3S and 3C<n+4S+T respectively. These are own-ratio tests, not in general section tests. All quantities are computable from abelian subgroup types; C=(sum_J |(A/J)[4]|−S)/2. The cyclic intervals are precisely the obstruction absent in the elementary-factor Gaussian formulas.

## 1. Central-intersection count for arbitrary center

Write the abelian center Z additively, including z of order two. Since P/Z is noncyclic of order four, it is the vector space V0=F2², and P'=<z> follows by lifting a basis x,y: [x,y] is nontrivial, central, and has square 1 as x² is central. Write a=x², b=y² in Z. The three nonzero quotient directions have representative squares a,b,a+b+z.

For E<=Z define t_E=|(Z/E)[2]|. Let ell_E count how many of a,b,a+b+z are in 2Z+E, with multiplicity of the three directions. For E containing z, the square map into Z/(2Z+E) is linear, so ell_E is 0,1,3. A subgroup with intersection E and quotient image a line is given uniquely by one representative coset of that line modulo E having square zero in Z/E; when solvable there are t_E choices. For full quotient image, the subgroup exists only when z lies in E and both basis squares can be adjusted to zero; then there are t_E² choices of two cosets, independently, which commute modulo E and generate the uniquely determined subgroup of P/E isomorphic to C2². Every subgroup containing z is normal because P'=<z>. The total normal-with-z count for central intersection E>=<z> is therefore
N_E=1+ell_E t_E+1_{ell_E=3}t_E².
Every central subgroup D missing z is normal, whereas every noncentral subgroup missing z has line image (full image would force the commutator z) and its conjugacy orbit has size exactly two: conjugation either fixes its elements or multiplies its outside coset by z, which changes the subgroup because z is absent. Thus
N=sum_{E>=<z>} N_E, M=# {D<=Z:z not in D}, B0=(1/2)sum_{D:z not in D} ell_D t_D,
K=N+M+B0, L=N+M+2B0.
In particular 3K−2L=N+M−B0. This count is exact for every abelian center and all square classes, without classifying the groups.

Group D missing z by E=D+<z>. Such D are exactly complements to <z> in E, and their number m_E is 0 if z belongs to 2E, else 2^{d(E)−1}. In particular m_E<=2^{d(Z)−1}. Write t=t_E, ell=ell_E. In Z/D, if z is divisible by 2, the quotient by z has the same generator rank, t_D=t, and all ell directions are soluble. If z is primitive (not divisible by 2), t_D=2t. Then at most ell directions are soluble; for ell=3 the squares into <z> after adjusting representatives define a nonsingular F2 quadratic form on V0, with polar form the commutator, so at most two of the three nonzero directions have zero square. To see the square value is well defined, adjusting by central elements changes it by a double; the intersection of 2(Z/D) with <z> is zero. The quadratic form has values q(x),q(y),q(x)+q(y)+1, and hence 0 or 2 zero values. These observations bound the nonnormal orbit contribution B_E from all complements of a given E; its margin is Delta_E=N_E+m_E−B_E.

## 2. A subgroup-rank recurrence

For finite abelian A of generator rank r, let n_i(A) count subgroups of generator rank i. By the annihilator bijection in the character group (which has the same finite abelian type), it also counts subgroups whose quotient has generator rank i. The following recurrence is useful, writing Gaussian binomials [r choose i]_2:
n_i(A)=sum_{j=0}^i 2^{j(r−i)} [r−j choose i−j]_2 n_j(2A).
Indeed fix K=2H<=2A of rank j. In D=2^{-1}(K) the quotient D/K is elementary of dimension r. The map D/K -> K/2K given by doubling is surjective, with kernel dimension r−j. A subgroup H with 2H=K corresponds exactly to an i-subspace H/K projecting onto K/2K; sufficiency follows from 2H+2K=K by iterating multiplication by 2 on the finite quotient. Choose its (i−j)-dimensional intersection with the kernel and a graph from the j-space to the quotient of the kernel. This gives the stated factor.

For rank at most two, n_1(A)>=n_2(A). At rank two the difference is 2+n_1(2A)−n_2(2A), since n_1=3+2n'_1, n_2=1+n'_1+n'_2; rank at most one is immediate. For rank at most three,
F(A):=5+3n_1(A)+n_2(A)−3n_3(A)>0.
At rank three the recurrence gives n_1=7+4n'_1, n_2=7+6n'_1+4n'_2, n_3=1+n'_1+n'_2+n'_3. Thus F(A)=F(2A)+25+12n'_1, while rank at most two is immediate.

## 3. Proof of the center-rank guarantee

Assume d(Z)<=3.

Case (i): z is primitive in Z. Split Z=<z>×A, with d(A)<=2; E=<z>×J for J<=A. Complements D are graphs J->C2, m=2^{d(J)}<=R:=2^{d(A)}<=4. Of those m graphs, exactly e=2^h extend to a character on A, where h=dim image(J in A/2A). Such graphs are exactly those with z primitive in Z/D: a splitting character on Z/D restricting to z as the identity lifts to a character on Z vanishing on D, and conversely. We have et=R since t=2^{d(A/J)}. The primitive complements contribute at most t per graph for ell=1, or 2t per graph for ell=3. The others contribute ell t/2. Hence
ell=0: Delta>=1;
ell=1: Delta>=1+t+m−(mt+R)/2;
ell=3: Delta>=1+3t+t²+m−(3mt+R)/2.
For t=1,2,4, m<=R<=4, the lower bounds for ell=1 are respectively >=0 (in fact at t=1 m=R gives 2), >=1, >=−1. For ell=3 the respective bounds are >=1,>=1,>=7. For ell=0 all are positive. Thus every t=2 contributes at least 1, every t=4 contributes at least −1, and the unique t=1 term J=A contributes positively. Since the counts of these t=2 and t=4 terms are n_1(A), n_2(A), Section 2 yields positive total margin.

Case (ii): z is divisible by 2 in Z. Every complement D has z divisible in Z/D, and t_D=t_E, so B_E=m_E ell_E t_E/2 exactly. Here m_E<=4, t_E in {1,2,4,8}, and Z/<z> has rank at most three. For ell=0 the margin is at least 1. For ell=3 it is at least 5−3t+t²>0 (the coefficient of m_E in Delta is negative). For ell=1 it is 1+t+m_E(1−t/2), which is positive except possibly t=8; at t=2 it is 3, at t=4 at least 1, and at t=8 at least −3. If any t=8 term has ell=1, then E<=2Z and the global linear square map V0->Z/2Z has rank one, so every larger E has ell>=1. In that case all t=2 terms contribute at least 3 (ell=3 lower bound 3), all t=4 terms at least 1, and all t=8 terms at least −3. The unique t=1 term E=Z has m_E=0, ell=3, margin 5. Apply F(Z/<z>)>0 from Section 2. If no t=8 term has ell=1, all terms were already positive.

This proves d'(P)>2/3. Every nonabelian subgroup H of P has full quotient image in V0 (otherwise it is abelian), P'=H'=<z>, and Z(H)=H∩Z, since a noncentral element has a noncommuting partner in H. Every nonabelian quotient of H has kernel disjoint from z and hence central (all commutators with a kernel element lie in its intersection with <z>). Its center is the corresponding quotient of Z(H), by the same nontrivial commutator argument. Thus every nonabelian section still has central quotient order four and center rank at most three; abelian sections have ratio one. The finite section minimum is strict.

## 4. Exact split-z formula and two forbidden examples

Suppose Z=<z>×A, R=2^{d(A)}, E=<z>×J, t=|(A/J)[2]|, m=2^{d(J)}, e=R/t. In A/2A let W be the image of J. Let w_1,w_2,w_3=w_1+w_2 be the B/2B components of the three squares; let q_1,q_2,q_3=q_1+q_2+1 be their z components. Let ell be the number of w_i in W, and zeta=sum_{i:w_i=0}(1−2q_i). For an extendible graph character, a nonzero w_i in W has character value zero or one equally often, whereas a zero w_i has fixed character value zero. Thus among e extendible complements the summed number of soluble directions is e(ell+zeta)/2. Nonextendible complements have ell soluble directions. Since primitive complements have t_D=2t and others t_D=t, the exact orbit contribution is
B_E=(t m ell+R zeta)/2.
Here ell, q_i and w_i count directions with multiplicity; zeta is independent of J. Together with N_E and m this is a purely abelian exact formula for all split-z cases, not just elementary centers.

Take A=C2²×C4, and x²=0, y²=w a chosen primitive direction, z components zero. Then ell=3 if w in W, otherwise ell=1; zeta=1. The abelian lattice can be enumerated as in the companion checker, or by the following independent count table. For A with its two short directions and one long direction, the number of subgroups by d(J),dim W and whether W contains the selected w is printed in the reproduction below. Summing the exact formulas gives
w short: N=249, M=91, B0=340, K=680, L=1020;
w long: N=169, M=91, B0=276, K=536, L=812.
The stated groups are realized as semidirect products of <y>×<z>×remaining central factors by <x> of order two acting via y->yz, fixing the rest. They have order 128 and center C2³×C4, hence center rank four; their distinct exponent (4 versus 8) distinguishes them. Their own ratios violate the strict threshold. Every proper nonabelian section has order <=64, center size <=16, and center rank <=4. At rank <=3 the new theorem applies; at rank four the center must be elementary of order 16, and the previous exact five-type theorem shows all those groups pass (F r<=2, G r<=1). Abelian sections pass. This proves their exact section minima and section-minimality, and the same argument gives the minimum possible forbidden order 128 for the entire index-four class.

For Theorem 2 choose basis with x the kernel line; by the assumed noncentral involution choose x²=1. The other square has primitive component w in B/2B. Multiplying y by x if necessary removes its z component (since x²=1); central adjustments do not change w. For d(B)<=2 apply Theorem 1; for B elementary rank three use the previous F×C2² case. If d(B)>=4, quotient by 2B and, if necessary, complementary elementary directions produces F×C2³. If d(B)=3 and B non-elementary, retain one cyclic direct factor of order at least four modulo its fourth powers and reduce the other two factors modulo squares. This gives quotient C4×C2², preserving the nonzero square direction in B/2B. Any primitive vector in this quotient is equivalent under automorphism either to a short-factor generator (long component even) or to a long-factor generator (long component odd); this follows by elementary changes of basis on the short factors and adding a short component to the long generator, or adding twice the long generator to a short generator. Remove remaining even square components by changing the lift y by a central element. The resulting section is U or V. This establishes the iff.

## 5. Cyclic intervals and D8/Q8 direct products

For A abelian, write t_J=|(A/J)[2]| and m_J=|J[2]|. Put E1=#index-two intervals, E2=#intervals I<K with K/I=C2², and C=#cyclic order-four intervals. By duality sum m_J=sum t_J=S; E1=S−n. Define P1=sum t_J m_J. Counting ordered pairs of distinct index-two extensions of J gives six per elementary order-four interval, and expanding t_J² gives
T=n+3E1+6E2.
Counting two-step chains I<J<K gives three per elementary and one per cyclic order-four interval, so
P1=n+2E1+3E2+C; hence 2P1=T+S+2C.
For fixed J let e_J be the number of characters J->C2 extending to A. Such characters are those vanishing on J∩2A. A nonextendible character f has kernel I of index two in J. The map (A/J)[2]->C2, x+J->f(2x), is well defined (as f(2J)=0), nonzero exactly for nonextendible f, and hence has exactly t_J/2 nonzero inputs. Each nonzero input corresponds to an index-two extension K of J with K/I cyclic of order four, and conversely. Therefore sum (m_J−e_J)t_J=2C.

For D8×A choose the two involution lifts, so ell=3, zeta=1 at every J. The exact primitive/nonprimitive expression gives B0=sum (3m_J+e_J)t_J/2=2P1−C=T+S+C. For Q8×A all three z squares are one, zeta=−3, so B0=3sum(m_J−e_J)t_J/2=3C. In both cases N=n+3S+T and M=S. Substituting K,L proves Theorem 3. Finally every cyclic order-four subgroup of A/I has exactly two generators of order four, giving C=(sum_I |(A/I)[4]|−S)/2. No finite-order cutoff is used.

## 6. Reproduction, priority, and remaining questions

[Checker](../sims/indexfour_center_agent19.py) independently enumerates the abelian center lattice and uses the general central-intersection count (Section 1), then independently enumerates all literal subgroups from the group multiplication table by adjoining generators, computes actual conjugation permutations using multiplication/inverses, and compares K,L. Both order-128 examples pass with exact counts; 1,260 square-class configurations of centers with rank <=3 and 60 direct group-lattice comparisons pass. Finite tests are diagnostics; Sections 1–5 prove the unrestricted stated results.

Scoped searches on 5 Dec 2026 for the authors, Problem 4.2, subgroup-conjugacy counts and dihedral/quaternion direct products located the source and standard examples but no direct statement of these results. This is not exhaustive novelty clearance or independent review. The higher-center-rank general structure remains open, notably split-z square rank two with non-elementary center, nonsplit commutator at rank four and above, and larger central quotient or commutator rank. No original count change.