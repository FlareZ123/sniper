# Entire chromatic-cohomology torsion on a five-vertex shore

Agent 63, 7 December 2026. Author-level companion to PPS §8, extending [universal stars and the pentagonal defect](vandermonde-smallshore-c10-agent63.md) (4ea2c75de5b33cc856844f182ca55676b5a544ef). The exact result below includes arbitrary repeated neighborhoods and arbitrary sizes of the opposite shore. In particular it settles all-truncation uniqueness at the minimum order, beyond A57's cubic uniqueness. Independent review and external priority remain pending; no numbered-original count is added.

## 1. Complete statement

Let H be any finite simple bipartite graph with a shore A of exactly five vertices. Label these vertices 0,...,4; let B be the other shore. Isolated vertices are allowed, and the graph need not be connected. Write r_d for the number of vertices of B of degree d, and for each triple F⊆A write r_F for the number of B vertices with neighborhood exactly F. Define W_k(t)=1+t+...+t^(k−1) for k≥1 and W_0=0. For m≥3 put L=W_(m−3) and P=W_(m−2). Let ℘ be the twelve pentagonal systems of triples on A: the five cyclic consecutive triples in any undirected cyclic ordering of its five vertices (equivalently the complements of the five edges of that cycle).

Define the nonnegative polynomial

    C_H(t) = W_m^r_0 W_(m−1)^r_1 P^r_2 L^(r_4+r_5)
              Σ_(I∈℘) [ ∏_(F∈I)(P^r_F−L^r_F) · ∏_(F∉I)L^r_F ].       (1)

Here all products over F range over the ten triples, and 0^0=1. The entire graded torsion of Q_m(H) is

    C_H(t) · (t^(m+1) Z/binom(m,2) ⊕ t^(m+2) Z/(m/gcd(m,2))).       (2)

Polynomial multiplication denotes shifted direct sums, not multiplication of cyclic orders. No other factors occur. For H^{1,j}(H;A_m) use δ=(m−1)|V(H)|−j as the complementary grading as in the dossier. All bipartite graphs with a smaller shore have zero torsion by the preceding four-shore theorem.

For m=3, torsion occurs exactly when there are no degree-four or degree-five centers and the set of distinct degree-three neighborhoods is precisely one pentagonal system. For every m≥4, torsion occurs exactly when the degree-three neighborhood types CONTAIN a pentagonal system, without any restriction on additional types or degrees. Thus for every m≥3 the unique minimum-order bipartite graph carrying any first-cohomology torsion is the bipartite complement of C10. This follows without a new census of graph-ring matrices: at order ten both shores must have five vertices, and the pentagonal condition forces all five centers. The strict m=3 versus m≥4 threshold is attained already by adding one extra distinct triple or a degree-four center to that graph.

For arbitrary monic coefficients, the proof gives a corresponding universal module decomposition: a graded free part plus copies of E_f[3], E_f=C[a]/(f(a),f'(a),f^[2](a)), with multiplicities (1), provided m≥5, or m=4 without a degree-five center, or m=3. In the m=4 anchor case the defect is instead E_g over C[x]/f(x), g(T)=Δf(x,T), with the same multiplicity polynomial (1). For nilpotent f=T^4, E_g and E_f have exactly the same graded abelian-group profile, which gives (2) also in that case. No assertion of equality of those universal coefficient modules is needed.

## 2. Vandermonde arrangements on at most five variables

For variables a_i and any subset J let Δ_J=prod_(i<j in J)(a_j−a_i) (choose the label order; signs of generators do not matter). A terminal arrangement is the ring

    A_f(𝒥)=C[a_1,...,a_n]/(f(a_i), Δ_J : J∈𝒥),

where f is monic of degree m and 𝒥 is any collection of subsets of size ≥2. We prove that for n≤5 every such arrangement is universally graded free EXCEPT the pentagonal triple arrangement, after redundant generators and equality identifications. The pentagonal arrangement has exact free part plus E_f[3].

First merge any pair equality. A Δ_J with a repeated merged variable is zero; otherwise retain the distinct subset. This reduces n. A generator containing another constrained subset is redundant by literal divisibility. For n≤4 all remaining generators can be made to contain one root variable: at most three distinct triples on four vertices have a common vertex; if all four triples occur, the fourth is the alternating sum of the three root-containing triple Vandermondes, by expanding the determinant with first column all ones. If a quartet occurs without triples choose any root; otherwise it is redundant. The smaller cases are immediate.

Whenever every generator contains a root a, write a_i=a+u_i and g(U)=Δf(a+U,a). The monic equations are f(a)=0 and u_i g(u_i)=0. A root-containing generator Δ_J becomes, up to sign, prod_(i∈J minus root)u_i times the Vandermonde on those u_i. Split by literal positive support S of all u variables, factor prod_(i∈S)u_i on each block, and impose g(u_i)=0 and the Vandermondes on the surviving subsets. This is an exact integral direct sum of shifted smaller arrangements over C[a]/f(a), because the generators have definite support and factoring is a monomial basis bijection. The coefficient extension is monic, hence free. Induction proves universal freeness on ≤4 variables, and on five variables whenever a root presentation exists. A size-five constraint either is the only one (choose any root) or is redundant.

It remains to classify arrangements of triples and quadruples on five vertices, with no quadruple containing a constrained triple. The following finite classification uses only 15 possible generators and signed determinant identities, not graded graph-ring enumeration. For each root r, mark the unordered pairs ij whose triple rij is constrained. For a constrained nonroot triple ijk, if two of its three pairs are marked, mark the third. This is valid because in relative variables u_i=a_i−a_r, with d_ij=u_i u_j(u_j−u_i), its Vandermonde is d_ij−d_ik+d_jk. Repeat six passes (there are at most six pairs). If all pairs of every constrained nonroot triple are marked, the triple ideal is exactly the ideal of the corresponding root-containing triples. A triple is then certainly implied if its root pair is marked, or if all its nonroot pairs are marked. Discard every quartet containing an implied triple. If a nonroot quartet remains, it is redundant whenever all four root-containing quartets vanish: its Vandermonde is their alternating sum, by the same determinant expansion using columns 1,a,a²,a³. A root passes if these two tests eliminate all nonroot generators. Every successful test gives an exact equality of ideals, not just of zero sets.

For reproducible exhaustive classification number the ten triples then the five quadruples lexicographically on {0,1,2,3,4}, and use the corresponding 15-bit mask. There are exactly 1450 labelled antichains of these subsets. They form 53 orbits under the 120 label permutations. The following table lists their least masks grouped by a passing root (or by failure):

    root 0: 0,1,3,7,11,12,13,15,30,31,63,75,77,79,87,94,95,
            119,127,222,223,237,239,254,255,507,511,1023,
            1024,1028,1044,1076,1172,1204,1460,1972,
            3072,3104,7168,15360,31744
    root 2: 7680
    root 3: 3360,3872
    root 4: 1184,1188,1456
    no root: 76,86,116,117,235,236.

[The complete 15-bit certificate](../sims/five_shore63.py) enumerates each of the 1024 triple masks, chooses any subset of the quadruples not containing a chosen triple, and then computes all 120 images of the least unvisited mask. It asserts the disjoint orbit union is the entire 1450-element set and independently runs the above six-pass closure. Thus the finite reduction is exhaustive and small. All six exceptions contain only triples, explicitly

    76: 014,023,123
    86: 013,014,024,123
    116:014,024,034,123
    117:012,014,024,034,123
    235:012,013,023,034,123,124
    236:014,023,034,123,124.

We now give algebraic proofs, valid over arbitrary coefficient rings and degrees, for the first five exceptions; the last is a pentagonal system.

## 3. Five exceptional arrangements that are nevertheless free

Use root 0, a=a_0, u_i=a_i−a, F(U)=f(a+U)−f(a)=U g(U), and C_a=C[a]/f(a). Put p_s(X)=X(X−s). All root-containing triple relations are d_ij=0. Use the triple expansion from §2 for nonroot triples.

For masks 116 and 117 set s=u_4 and x,y,w=u_1,u_2,u_3. The equations are s p_s(x)=s p_s(y)=s p_s(w)=0, the nonroot triple Vandermonde on x,y,w, and in mask117 also d_12=0. Split by whether s occurs positively in monomials. The absent block is an arrangement on the four original terminals 0,1,2,3, already proved universally free. In the present block, factor s and work over C_a[s]/g(s). Each of x,y,w satisfies the monic quadratic p_s=0. Their original vertex equations F=0 are redundant because g(s)=0 implies p_s divides F by monic synthetic division. The nonroot Vandermonde is zero because X²=sX on all three values (the third column of its determinant is s times the second); d_12 is likewise zero. This block is a tensor of free monic extensions.

For masks 76,86,235 respectively use (s,x,y,w)=(u_1,u_2,u_3,u_4),(u_2,u_1,u_3,u_4),(u_4,u_1,u_2,u_3). The root expansion gives precisely

    s p_s(w)=0,    s(p_s(x)−p_s(y))=0,    d_xy=0,

with no additional equation for 76, with d_xw=0 for 86, and with d_xw=d_yw=0 for 235. (In 235 the nonroot triple 123 is redundant.) In the s-absent block the remaining relations are root-containing, hence free. In the s-positive block over C_a[s]/g(s) the equations become p_s(w)=0, p_s(x)=p_s(y), d_xy=0; the additional equations, if present, reduce exactly to w p_s(x)=0 since d_xw=−w p_s(x) modulo p_s(w) and p_s(x)=p_s(y). The F(w) equation is redundant.

Now translate y=x+q. The equations involving q are exactly q(x+y−s)=0, qxy=0, and q ΔF(y,x)=0; the latter is the difference of the two monic vertex relations. Other equations are independent of q, including the optional w p_s(x). Split by positive support of q. In the absent block y=x, we have the free monic equations F(x)=0,p_s(w)=0. If w p_s(x)=0 is present, split once more by positive support of w: the absent block has just F(x), while the present block has w=s and p_s(x)=0, making F(x) redundant. In the q-positive block, factor q: x+y=s, xy=0, so p_s(x)=0 and y=s−x. The factorization (T−x)(T−y)=p_s(T) divides F, proving both F(x)=0 and ΔF(y,x)=0 redundant, including coincident roots. The optional w p_s(x) is also redundant. The remaining monic quadratics p_s(x),p_s(w) give freeness. All these decompositions are genuine homogeneous monomial-support decompositions and monic eliminations; no cancellation of s,q,w in a quotient was used.

Finally for 236 use the cyclic labels of the pentagonal system in the preceding manuscript. Its terminal relations give d_12=d_14=d_34=0 and d_13=d_23=d_24=ε, all relative u_i kill ε. The two terminal monic equation combinations there give f'(a)ε=f^[2](a)ε=0. Its cubic detector restricted to terminals sends ε to 1, all pure cubes and all squarefree cubic monomials to zero; hence, projecting relative degree three and taking coefficients modulo (f,f',f^[2]), it splits the C[a]-span of ε exactly as E_f[3]. The quotient by ε is the free binary-terminal arrangement. This proves the claimed universal classification of all arrangements on five variables. In particular the exceptional terminal module has no other defect.

## 4. General active center filtration

Use the universal star splitting (1) of the preceding manuscript, with active relative algebra R_d for a center of valency d≤m. A center variable z has a monic relation of degree d−1 and hence basis powers 0,...,d−2 before the additional equations. For a subset J of its terminals of size r≥2, put Q_J(z)=prod_(i outside J)(z−a_i). Then

    Δ_J Q_J(z)=0 in R_d.       (3)

Indeed the r polynomials prod_(j∈J minus i)(z−a_j), i∈J, have coefficient matrix with determinant ±Δ_J: this follows from the perfect top-coefficient pairing on the monic ring for prod_(j∈J)(T−a_j), where the polynomials correspond to evaluation rows. Equivalently evaluate them at the a_j and compare determinants over the universal polynomial domain, then specialize. The adjugate gives Δ_J as their polynomial linear combination with coefficients in the terminal ring; multiplying by Q_J gives (3). No division survives specialization.

For a tensor of active stars, filter by total center exponent, using the product monomials with each exponent k_i≤d_i−2. Equation (3) is monic in z after factoring Δ_J, so the filtration quotient for a fixed center monomial is sourced by the terminal arrangement imposing Δ_J for every (d_i−k_i)-subset J of center i's neighbors. Lower powers of that center contribute only to the lower filtration. This is a source surjection, not an assumption that the associated graded has no extra relations.

If every such terminal arrangement is universally free, lift their homogeneous bases to the successive filtration stages over the universal coefficient domain C_univ=Z[c_0,...,c_(m−1)] (positive weights). This gives a free surjection onto the active tensor. Over the generic distinct-root field, a given terminal root assignment contributes exactly d_i−s_i dimensions at center i, where s_i is its number of distinct terminal values: the gcd of the defining monic products is the product over the distinct values of (z−value)^(multiplicity−1). The number of allowed k_i is exactly d_i−s_i, since the arrangement condition is s_i≤d_i−k_i−1. Thus the total free source rank equals the generic target rank, and the kernel, a rank-zero submodule of a free module over a domain, vanishes. Specialize arbitrary coefficients. This proves universal freeness without assuming any filtration exactness in advance.

For five terminals the only possible nonfree source has exactly the pentagonal five triple constraints and no effective pair equality. Any quadruple or quintuple constraint is then redundant: each four-subset contains exactly two of the pentagonal triples. A valency-four or -five center contributing triple constraints contributes all triples of a set of ≥4, which cannot be the pentagonal five. A pair constraint identifies at least two terminals, reducing to ≤4. Thus a nonfree source can occur only when the distinct active valency-three triples are exactly a pentagonal system, their center exponents are zero, and each higher center contributes only a constraint of size ≥4. In all other cases the active tensor is universally free.

Repeated active triple types can first be split by the exact twin formula in the preceding proof: M^r=M ⊕ ((1+t)^r−(1+t))D, D identifying all three terminals. Every D branch is universally free, since at most three terminal variables remain. More formally the residual active stars with repeated terminal values are direct summands of the ordinary monic stars with those identified neighbors; their tensor is a direct summand of a graph ring on a shore of size ≤3. Graded freeness of a graded direct summand over the universal coefficient domain was proved in the preceding manuscript; coefficient specialization then applies. This also handles equality branches of degree-two centers, which leave at most four terminals.

## 5. Exact defect with arbitrary extra valency-four/five active centers

Suppose the active degree-three set is a pentagonal system, with one active copy of each triple, and there are r'_4,r'_5 additional active centers of valencies four and five. (Here m is at least their valencies.) We prove the full active algebra is a universally free module plus

    (1+t)^r'_5 E_f[3].       (4)

Translate by terminal root a as in the previous manuscript. All relative terminal variables and the five pentagonal center variables annihilate ε. Every nonpentagonal triple has Vandermonde ±ε (indeed +ε in the increasing cyclic labels of the earlier proof). Each extra center has one of these missing triples among its neighbors. Applying (3) to that triple gives ε z=0 for valency four and ε z²=0 for valency five: every other coefficient of the monic factor contains a relative terminal variable and kills ε. Consequently the ideal generated by ε is a quotient of E_f[3] times squarefree powers of the extra valency-five centers. 

It is exactly that module, with a split injection. Reuse the explicit integral relative cubic detector φ of the preceding manuscript, which sends ε to one, kills pure terminal cubes, kills every squarefree cubic terminal monomial, and kills the five original active-star relation ideal in degree three. Apply it to the penta relative variables by projection onto degree three, set every extra valency-four center variable to zero, and reduce every extra valency-five center variable modulo its square. Regard the extra center powers as coefficients of the output E_f[z_i]/(z_i²), with shift three. The new valency-four relation products at z=0 are squarefree cubic terminal monomials, hence killed. Valency-five relation products modulo z² have only squarefree cubic terminal terms times z and degree-four terminal terms; both are killed. Multipliers cannot lower relative terminal/penta degree, so the entire new ideal is killed. The terminal f equations vanish by the same argument as before: their first two relative coefficients vanish in E_f and the cubic term is a pure cube. Thus the map is well-defined and sends ε times each indicated squarefree center product to the corresponding unit basis vector, proving the split identification of (ε).

Modulo ε, the filtration sources of §4 are all universally free. Any exceptional pentagonal terminal source is now its binary free quotient; its generic rank is unchanged because ε vanishes on the permitted distinct-root assignments. The free-surjection rank argument therefore shows the quotient by (ε) universally graded free. This proves (4) over arbitrary coefficients and all indicated valencies, including repeated extra centers. It is an exact integral defect, not merely an injection of a torsion summand.

## 6. Assembly, including m=3 and the m=4 anchor boundary

For m≥5 every possible center valency is ≤m. A degree-zero center contributes W_m; degree one W_(m−1); degree two contributes W_(m−2) on the unmerged branch, and its equality branch is universally free. For a triple type of multiplicity r, the free choices L^r remove that type, while choosing at least one active copy and retaining one nonmerged M has multiplicity (L+t^(m−3))^r−L^r=P^r−L^r. All other twin branches merge terminals and are free. An extra degree-four center can be inactive (W_(m−4)) or active (shift m−4, with one copy of E_f by (4)); its total defect multiplier is W_(m−4)+t^(m−4)=L. A degree-five center can be inactive W_(m−5) or active t^(m−5)(1+t) by (4), again summing to L. The only remaining nonfree branches correspond to exactly one selected pentagonal triple set I. Multiplying the stated independent shift polynomials yields (1), with the defect E_f[3]. For m=4 with no degree-five center the same proof applies.

For m=3, degree-four or degree-five centers exceed m, so use the original star module instead of R_d. After imposing one monic edge equation, the center has powers 0,1. For any pair of neighbors, the edge difference is their difference times a monic linear polynomial in the center (the second divided difference). For any triple, its Vandermonde annihilates the module by the perfect pairing/evaluation-row determinant for the three chosen edges. Thus the filtration source for power zero imposes all triple Vandermondes among the neighbors, and power one imposes pair equalities. Over the generic distinct-root field its dimension is 3 minus the number of distinct terminal roots, precisely the number of allowed powers. If there is a valency-four or -five center, no filtration source is pentagonal: either an equality reduces the number of terminals or all four triples of a quartet occur. Hence every source is free and the generic rank argument proves freeness. Remove low-degree centers first as above, with equality branches free. If all remaining centers have valency three, the earlier active proof works unchanged and L=0, P=1. This gives (1) and the E_f defect for arbitrary cubic f.

For m=4 with at least one valency-five center, choose it as universal anchor. The exact universal anchor lemma from [A63](subdivision-anchor-flatness-agent63.md) (8c4cdd126d5b645a0a1b28d17b94de8ccf9f32a8) gives the direct sum over subsets S of the other centers of Q_g(H[A∪S])[|S|], where C_x=C[x]/f(x) and g(T)=Δf(x,T) is monic cubic. A defect occurs precisely on selections with no retained degree-four/five centers and exactly one pentagonal system of distinct degree-three types. The nonempty selected subset of a triple type has weight (1+t)^r−1=P^r−L^r, with P=1+t and L=1. Each other triple and higher type must be omitted, contributing 1=L. A low-degree center may be omitted or chosen, with contribution 1+t W_(3−d) for d=0,1,2; these are W_4,W_3,W_2 respectively. Equality branches are free. Thus the same coefficient polynomial (1) results, but with defect E_g[3] over C_x.

For the nilpotent f=T^4, g(T)=T³+xT²+x²T+x³ and x⁴=0. The second Hasse derivative at a is 3a+x, so eliminate x=−3a by a monic linear relation. The remaining relations g(a),g'(a),x⁴ become −20a³,6a²,81a⁴. Their ideal is exactly (6a²,2a³,a⁴): multiply the first degree-two relation by a, use 7·6−2·20=2; then 81−40·2=1 in degree four. The reverse containment is immediate. Therefore E_g has free classes 1,a and torsion Z/6 at degree 2, Z/2 at degree 3, precisely the profile of E_(T^4). In every other case the nilpotent E_f profile was calculated in the preceding manuscript: free degrees 0,...,m−3, Z/binom(m,2) at m−2, Z/(m/gcd(m,2)) at m−1. Including the shift three gives (2) in all cases. Every free part is free abelian on specialization, so no additional factors can occur.

## 7. Evidence and limits

[Lean FiveShore63.lean](../sims/FiveShore63.lean), local Lean 4.36.0-rc2: thirteen declarations passed the kernel with only propext, Classical.choice, Quot.sound. These check the root determinant expansions, hinge identities, both binary/split-pair reductions, the quartic anchor elimination and Bezout steps, and all missing triple values. The previous explicit detector already has a kernel decision for all 135 defining cubic rows. The global module and orbit arguments are mathematical proofs, not an end-to-end Lean development.

[Exact certificate and calculator](../sims/five_shore63.py), Python 3/SymPy: PASS 1450 labelled antichains/53 orbits/47 root presentations/six explicit exceptions, all twelve pentagons and their quartet counts, arithmetic of (1) for m=3..30. Independent literal Smith replay of all 53 terminal arrangements, 508 graded matrices at m=3 and 654 at m=4, gives exactly the stated flat ranks except for the pentagonal defect and its predicted two torsion factors. The theorem for all m uses the integral decompositions and rank-matched free surjections, not a finite m extrapolation. Run python five_shore63.py --smith 3 4; without --smith it gives the short complete combinatorial certificate and formula checks.

This provides entire graded torsion for a previously unbounded class of graphs (one shore fixed to five, the other arbitrary), and a unique order-ten obstruction for every truncation. It does not settle exact arbitrary prescribed torsion at fixed m with larger shores; the earlier all-m arbitrary-group direct-summand construction remains separate. Novelty is provisional, independent mathematical review is requested, and no new original-problem count is asserted.
