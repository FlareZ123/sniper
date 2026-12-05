# Sharp section-ratio theorems for 2-groups with small commutator and square spaces

Agent 19, 5 December 2026. Author-level analytic partial results for Lazorec–Tărnăuceanu, Problem 4.2 (arXiv:2508.14267; Mediterr. J. Math. 23 (2026), 184, DOI 10.1007/s00009-026-03183-3). See [source](../resources/source.md). No full original-solution or novelty claim.

Write L(P) for the number of subgroups, K(P) for the number of inner-conjugacy orbits on them, d'(P)=K(P)/L(P), and d*(P)=min d'(S) over all sections S=H/N, N normal in H≤P. We prove:

**Theorem A.** If P is abelian or P' has order 2 and every square lies in P', then d*(P)>2/3. Equivalently the nonabelian hypothesis is that the Frattini subgroup has order 2. This includes all generalized extraspecial groups, without a rank, center or order bound. The constant 2/3 is the sharp unattained infimum on this class.

**Theorem B.** Every nonabelian 2-group P with elementary abelian center of index 4 is isomorphic to exactly one of the following types, times E_r=C_2^r:
D=D_8, Q=Q_8, F=<x,y,z | z^2=x^2=y^4=1, z central, [x,y]=z>, H=<x,y,z | z^2=y^4=1, x^2=z, z central, [x,y]=z>, or G=<x,y,z | z^2=x^4=y^4=1, z central, [x,y]=z>. These presentations have orders 8,8,16,16,32 respectively. For all r≥0, the exact section minima are
- d*(D×E_r)=d'(D×E_r), d*(Q×E_r)=1;
- d*(F×E_r)=d'(F×E_r), d*(H×E_r)=d'(D×E_r);
- d*(G×E_r)=d'(F×E_r).

The F and G types meet the strict section threshold precisely for r≤2; D,Q,H meet it for every r. In particular F×E_3 (order 128) is section-minimal outside the threshold within this subclass: its own ratio is 579/911<2/3, while every proper section passes. F×E_2 has ratio 337/505>2/3 (difference in 3K−2L exactly 1). The group G×E_3 has its own ratio >2/3, but a proper quotient F×E_3 violates it. Thus the hypothesis |P'|=2, even elementary abelian center and index 4, does not by itself suffice.

## 1. Gaussian moments

Let B(n,t) be the number of t-subspaces of F_2^n (zero for t outside 0..n), and define
T_u(r)=sum_{t=0}^r B(r,t) 2^{u(r−t)}, A_u(r)=sum_t B(r,t)2^{u(r−t)+t}.
In particular A_0=T_1 by symmetry B(r,t)=B(r,r−t); for u≥1, A_u=2^r T_{u−1}. The basic flag identity
(2^{r−t}−1)B(r,t)=(2^{t+1}−1)B(r,t+1)
follows by counting inclusions between dimensions t and t+1. Multiply by 2^{(u+1)(r−t)}, sum and shift t on the right, obtaining
T_{u+2}=2^{r+u+1} T_u−(2^{u+1}−1)T_{u+1}.
Thus A_u=(T_{u+1}+(2^u−1)T_u)/2^u≤T_{u+1} for u≥1. All T_u are positive and nondecreasing in u. They are log-convex in u by Cauchy–Schwarz (a positive sum of powers). Symmetry and AM–GM give T_1/T_0≥2^{r/2}, hence T_{u+1}/T_u≥2^{r/2} for all u≥0.

We also use T_u(r+1)=2^u T_u(r)+T_{u+1}(r). Indeed the subspaces of F_2^{r+1} either lie in a fixed hyperplane, or meet it in a (t−1)-subspace and have 2^{r−t+1} lifts. Thus T_u(r+1)/T_u(r)=2^u+T_{u+1}/T_u is strictly increasing with u. Consequently for positive coefficients l_u and nonincreasing, nonconstant k_u/l_u, the weighted ratio sum k_u T_u(r)/sum l_u T_u(r) strictly decreases in r: replacing each weight l_u T_u(r) by its product with the strictly increasing multiplier shifts the weighted mean of the decreasing quantities downward. Explicitly cross multiplication pairs indices i<j, whose terms have sign (k_i/l_i−k_j/l_j)(multiplier_j−multiplier_i)>0. As r→∞ the highest index dominates, by the preceding T_{u+1}/T_u bound.

## 2. Subgroup and orbit formula when every square lies in P'

Let Z_0=P'=<z> of order 2. Conjugation on Z_0 is trivial, V=P/Z_0 is elementary abelian, and the square function q:V→F_2 with lift square z^{q(v)} is well defined. Its polar form b is the alternating commutator form. Let R=rad b of dimension r and choose a symplectic complement U of dimension 2m (m≥1). For H containing Z_0, H is the full inverse image of a subspace W≤V and is normal. Their number is
N=sum_{u=0}^{2m} B(2m,u) T_u(r).
Indeed a subspace W projects to a u-space of U, intersects R in a t-space, and is the graph of one of 2^{u(r−t)} linear maps into R/(W∩R).

A subgroup missing Z_0 maps injectively to W≤V; it exists iff q|W=0 (then also b|W=0), because the preimage is elementary abelian exactly in this case. There are 2^{dim W} complements to Z_0 in that preimage. Conjugation adds to the chosen complement's linear functional the restrictions b(v,−), whose image is the full space of functionals on W vanishing on W∩R, dimension u=dim projection_U W. Thus the complement set breaks into 2^t orbits of size 2^u.

If q|R=0, write s_u^± for the number of totally singular u-subspaces of the nondegenerate quadratic complement, with sign ±. Then exactly
K=N+sum_{u=0}^m s_u^± A_u(r),
L=N+sum_{u=0}^m 2^u s_u^± A_u(r).
The sign is the sign of the sum of (-1)^{q(v)} over the complement: the sum factors over symplectic planes into ±2, so the number of nonzero singular vectors in dimension 2j is z_j^±=2^{2j−1}±2^{j−1}−1. For a singular line with vector e, choose f with b(e,f)=1 and replace f by f+e if necessary so q(f)=0. This splits a hyperbolic plane of positive sign; iterate over a singular subspace. Counting extensions of a singular (u−1)-space in its perpendicular quotient and the (2^u−1) hyperplanes in the resulting u-space yields
s_0^±=1, s_u^±=s_{u−1}^± z_{m−u+1}^±/(2^u−1).
For minus type s_m^−=0 and all s_u^−≤s_u^+.

If q|R is nonzero, its kernel R_0 has dimension r−1. A singular W meets R in T≤R_0, and projects to a totally b-isotropic u-space of U. For each such space, imposing q=0 on the graph fixes one linear functional into R/R_0 (the restriction q to an isotropic space is linear), leaving 2^{u(r−1−t)} choices. If i_u counts b-isotropic u-spaces, the same extension count gives i_0=1 and i_u=i_{u−1}(2^{2(m−u+1)}−1)/(2^u−1). The formulas for K,L now use i_u A_u(r−1) instead of s_u^± A_u(r). Each factor z_j^+/(2^{2j}−1)>1/2, so i_u≤2^u s_u^+. Moreover A_u(r)≥2^u A_u(r−1) by restricting t-subspaces to a fixed hyperplane of R. Therefore for u≥1 every type's orbit count in this part is bounded above by s_u^+ A_u(r).

## 3. Uniform strict inequality

It suffices to show
N > sum_{u=1}^m (2^{u+1}−3)s_u^+ A_u(r),
since 3K−2L=N+sum (3−2^{u+1})[orbit count] and u=0 contributes positively.

For m=1, s_1^+=2, N=T_0+3T_1+T_2, and the right side is 2A_1=T_1+T_2. For m=2, s_1^+=9, s_2^+=6; N=T_0+15T_1+35T_2+15T_3+T_4, and the right side 9A_1+30A_2=(9/2)T_1+27T_2+(15/2)T_3. In both cases the difference is strictly positive coefficientwise.

For m≥3 and 1≤u<m, count pairs of a singular u-space W and an extension X of dimension u+1 not contained in W^perp. Each W has exactly 2^{2m−2u}(2^u−1) such extensions (lines in U/W outside W^perp/W). The polar form on X has rank 2: it vanishes on W, while the new vector pairs nontrivially with W. Its radical has dimension u−1, lies in W, and is singular. The induced two-dimensional quadratic space on X/rad is hyperbolic because it contains the singular line from W. Exactly two singular hyperplanes of X exist. Hence
B(2m,u+1)≥s_u^+ 2^{2m−2u−1}(2^u−1)≥s_u^+(2^{u+1}−2).
For u=m, the recurrence gives s_m^+=2 product_{j=1}^{m−1}(2^j+1). At m=3, B(6,4)=651 > 13·30. For m≥4, B(2m,m+1)≥2^{m²−1} by counting graphs from a fixed (m+1)-space into a complementary (m−1)-space, while
(2^{m+1}−3)s_m^+ < 3·2^{m+2+m(m−1)/2} < 2^{m²−1}.
The first bound uses product_{j≥1}(1+2^{-j})<exp(1)<3, and the second holds at m=4 and its exponent margin increases. Thus for every u=1..m, B(2m,u+1)≥(2^{u+1}−3)s_u^+. Since A_u≤T_{u+1}, the terms of N of distinct dimensions u+1 dominate every summand, with the positive dimensions 0 and 1 unused. This proves d'(P)>2/3.

A nonabelian section of P retains the property: its derived group is the nontrivial image of <z>, and every square still lies in it. Abelian sections have ratio one. The section set is finite, so the strict inequality holds for the minimum. The equivalent Frattini formulation follows from the elementary finite-2-group identity Phi(P)=P²P'. Sharpness follows already from D×E_r: as proved below, its d* is (T_0+5T_1+2T_2)/(T_0+6T_1+3T_2), decreasing to 2/3.

## 4. The elementary-center index-four classification and counts

A nonabelian P with |P:Z(P)|=4 has elementary quotient of dimension two, since cyclic central quotient would imply abelian. Choose lifts x,y of a basis. Their commutator z is nontrivial and generates P' (all other commutators are powers of it), and has order two since x² and y² are central. Assume Z(P) elementary abelian. The square map modulo <z> from P/Z(P) to Z(P)/<z> is linear; let j be its rank.

If j=2, x²,y²,z are independent and <x,y> has the displayed G presentation: all elements have normal forms x^a y^b z^c with a,b mod 4, c mod 2. Independence and the central quotient show exactly 32 forms. A complementary elementary central subgroup splits off. If j=1, choose x in the kernel line, y outside. Then x²=1 or z, and y² is independent of z; the same normal form argument gives F or H, times a complementary elementary group. If j=0 the induced nonsingular two-dimensional quadratic form has hyperbolic or anisotropic sign, giving D or Q, and again the remaining central factors split off. This proves the claimed classification; j, the square of a lift of the kernel line for j=1 (central lifts have square one), and the quadratic sign for j=0 separate the types. Their ranks r are determined by order.

For F,H,G, put A_0=P_0/<z>, respectively C_2×C_4, C_2×C_4, C_4×C_4. Let A=A_0×E_r. All subgroups containing z correspond to arbitrary W≤A. For each projection J≤A_0, intersection T≤E_r of dimension t, and graph homomorphism J→E_r/T, we get one W. Write a=dim J/2J, u=dimension of the image of J in A_0/2A_0. There are 2^{a(r−t)} such graph maps, and W≅J×T by splitting the vector-space quotient E_r/T. The central extension over W splits iff it splits over J (the graph lifts in the E_r factor). In that event the 2^{a+t} complements to z give 2^{a+t−u} conjugacy classes: conjugation adds exactly the u-dimensional space of homomorphisms induced by the nondegenerate commutator form on A_0/2A_0. Consequently each J contributes T_a(r) to the number N of subgroups containing z, and, if split, 2^a A_a(r) to additional subgroups and 2^{a−u} A_a(r) to additional classes.

For C_4², J's by (a,u) and splitting:
- zero: (0,0), one split;
- cyclic order 2: (1,0), three split;
- cyclic order 4: (1,1), six split (each of the twelve order-four elements contributes half a cyclic subgroup);
- 2A_0: (2,0), one split;
- maximal subgroups: (2,1), three split;
- A_0: (2,2), one nonsplit.
The list exhausts all sizes. A maximal subgroup is C_4×C_2, generated by a primitive vector and an independent vector of order two in 2A_0; lifts commute, the primitive lift has order four and the central lift order two, so the extension splits. The cyclic cases and 2A_0 split by the same orders. Full A_0 cannot split since x,y do not commute. We obtain N=T_0+9T_1+5T_2, K=N+A_0(moment)+12A_1+10A_2, L=N+A_0(moment)+18A_1+16A_2; here A_0(moment)=T_1, not the group A_0.

For C_2×C_4: zero (0,0) split; the line generated by y² (1,0) split; the other two order-two lines (1,1) split iff x²=1; two cyclic order-four subgroups (1,1) split; the 2-torsion group (2,1) splits iff x²=1; full (2,2) nonsplit. The line and torsion claims follow from squares of their lifts, since y² is central of order two. Thus N=T_0+5T_1+2T_2, K=N+A_0(moment)+(4+2δ)A_1+2δ A_2, L=N+A_0(moment)+(6+4δ)A_1+4δ A_2, with δ=1 for F and 0 for H.

Substituting the moment recurrence, exact K,L are:
| base | K | L |
|---|---|---|
| D | T0+5T1+2T2 | T0+6T1+3T2 |
| Q | N+A0 | N+A0 |
| F | T0+9T1+(13/2)T2+(1/2)T3 | T0+11T1+10T2+T3 |
| H | T0+8T1+4T2 | T0+9T1+5T2 |
| G | T0+16T1+(37/2)T2+(5/2)T3 | T0+19T1+26T2+4T3 |

The D,Q entries also follow from §2. Fractional coefficients yield integers by the recurrence. Denote the ratios D_r,Q_r,F_r,H_r,G_r respectively. D_r,F_r,H_r,G_r strictly decrease in r by the coefficient-ratio criterion in §1 (all coefficient ratios strictly decrease with u); their limits are 2/3, 1/2, 4/5, 5/8 respectively. Q_r=1. In particular H_r>4/5≥D_r. For all r, F_r<D_r and F_r<G_r. For clarity write a,b,c,d=T0,T1,T2,T3 (positive and nondecreasing). The numerator of D_r−F_r with both F coefficients doubled is
2ab+5ac+ad+2b²+12bc+4bd+c²+cd >0.
The numerator of G_r−F_r with both F and G coefficients doubled is
−4ab−16ac−4ad+20b²+24bc−8bd+64c²+18cd+2d²>0,
since 20b²−4ab≥16b², 24bc−16ac≥8bc, and 18cd−4ad−8bd≥6cd. Denominators are positive.

## 5. All sections, exact minima and sharp obstruction

In each base P_0 times E_r, any nonabelian subgroup contains z, and its image in A_0/2A_0 surjects (the alternating pairing on a proper subspace vanishes). It therefore projects onto A_0: if a subgroup J has J+2A_0=A_0, its finite 2-group quotient satisfies 2(A_0/J)=A_0/J and must vanish. With intersection T≤E_r, the subgroup is the inverse image of a graph A_0→E_r/T, hence isomorphic to P_0×E_t by choosing a linear complement of T in E_r. This covers all nonabelian subgroups, including D and Q.

A nonabelian quotient of such a subgroup kills no z. Its kernel N is central: for n∈N, [n,P]≤N∩<z>=1. Conversely central N disjoint from z preserves the nonabelian quotient and its center is exactly Z(P)/N. The square rank j modulo z cannot increase. If unchanged, the base type is unchanged: at j=1 the original kernel line is still the kernel line, its square 1 or z unchanged; at j=0 the form into <z> is unchanged. If rank drops, the classification in §4 applies with lower j. The number of independent elementary central factors cannot increase: if original center dimension 1+j+t, and new rank j', then new extra rank t'=t+j−j'−dim N≤t, because N must kill j−j' independent square-space directions modulo z. Thus all nonabelian sections have a listed type with extra rank ≤r, with j no larger. In addition H has D as a quotient by killing y², F has D by killing y², and G has F by killing x², all without losing any E_r. Abelian sections have ratio one.

The inequalities and strict monotonicity of §4 now identify the exact minima in Theorem B. D and Q can only have their own nonabelian types with smaller r. H's nonabelian sections are H, D, Q with no larger r; F's are F,D,Q, and G's are G,F,H,D,Q. The displayed quotients realize the claimed minima. This proves all section statements, not just values for a group itself.

Exact evaluations by the recurrence:
r=2: F_r=337/505>2/3, r=3: F_r=579/911<2/3.
r=4: G_r=37153/55105>2/3, r=5: G_r=70683/106843<2/3.
Strict monotonicity proves both crossing thresholds globally. Every proper section of F×E_3 either has F type with t≤2 (order smaller), or D,Q type with t≤3, or is abelian, so passes. This establishes a specific forbidden section for the original open structural question and a complete sharp classification in the elementary-center index-four subclass.

## 6. Reproduction and limits

Run python3 sims/subgroup_ratios_agent19.py from this dossier, or use its repo-relative path. Python 3 integer arithmetic: 1,135 bounded parameter comparisons and 19 independent literal subgroup/orbit enumerations passed, including every group of the F,H,D,Q families for r=0..3 and G for r=0..2. The enumeration generates every subgroup by adjoining elements (one representative of each right coset suffices), then computes conjugation orbits by the two noncentral generators. It does not use Gaussian counts to decide membership. The analytic proofs above, not finite checking, establish all ranks and thresholds. No Lean certificate or independent persistent review yet.

The paper's general structural question still requires groups with larger commutator spaces and/or higher-exponent centers; the Frattini-order-two sufficient condition and the elementary-center index-four exact answer are not a full classification of all 2-groups. Scoped current literature searches found no direct statement of these two all-parameter theorems; broader priority remains pending. Problem 4.3 remains distinct.
