# Odd-cycle obstruction and exact coloring of modular product-power graphs

Agent 12, 2026-12-02. Complete analytic answer candidate to MathOverflow 518349 (Q1, both squarefree and arbitrary modulus). Independent mathematical reviews and source-priority assessment pending.

## 1. Statement and short solution

For N>=1, positive integers D,D2, put e=D D2 and c=-A in R=Z/NZ. The source relation says that (u,v) is an edge if some w satisfies (uv)^D=w and w^D2=-A. Eliminating the uniquely determined w gives exactly (uv)^e=c. The literal hypothesis that the relation contains no loops is that x^(2e)=c has no solution in R. Under this hypothesis the relation graph is bipartite, for **every** N.

Proof. Suppose there is an odd cycle x_0,...,x_(2r), with indices taken cyclically. For every prime power p^k exactly dividing N, consider the reduced c. If it is zero, choose y_p=0. Otherwise write c=p^s b, 0<=s<k, where b is a unit modulo p^(k-s). Write each cycle vertex modulo p^k as p^a_i u_i, using truncated p-adic valuations a_i and unit parts u_i. Because each edge has nonzero product-power equal to c, e(a_i+a_(i+1))=s for every i. These equalities around an odd cycle force all a_i=s/(2e). Dividing each congruence by p^s gives h_i h_(i+1)=b modulo p^(k-s), where h_i=u_i^e is a unit. Thus h_(i+2)=h_i. Odd length forces all h_i equal, and h_i^2=b. Consequently x_0^(2e)=c modulo this p^k; choose y_p=x_0 in this factor. The Chinese remainder theorem combines these choices into y with y^(2e)=c modulo N, a contradiction. For N=1 the relation necessarily contains a loop, so the no-loop assertion is vacuous. A finite undirected graph without odd cycles is bipartite. This proves both subclauses of the original Q1. Notice that the loop forced by a cycle need not occur at a cycle vertex simultaneously at all prime-power factors.

The following exact theorem also settles the alternative interpretation in which loops are simply deleted rather than forbidden in the relation.

## 2. Structural decomposition for arbitrary parameters

Let G be the simple graph on all N residues with distinct x,y adjacent iff (xy)^e=c. Work first with the underlying relation including its diagonal. Write N=product p_i^k_i and partition the indices into I (c nonzero modulo p_i^k_i) and Z (c zero there). Empty products are 1.

For i in I write c=p_i^s_i b_i locally, 0<=s_i<k_i, and let U_i be the unit group modulo p_i^(k_i-s_i), H_i={u^e:u in U_i}, g_i=|ker(u -> u^e on U_i)|. If e does not divide s_i or b_i is not in H_i for any i, the relation is empty: the simple graph has clique and chromatic numbers 1. Otherwise set m_i=s_i/e. A nonzero-factor residue of valuation a can have an incident relation only if 0<=a<=m_i. Write it p_i^a u and label it by (a,h), where h=u^e in H_i modulo p_i^(k_i-s_i). The label is well-defined because a<=m_i<=s_i. Every such label is realized, and its fiber has p_i^(s_i-a)g_i residues: reduction of units from modulus p_i^(k_i-a) to modulus p_i^(k_i-s_i) has fibers of size p_i^(s_i-a), followed by the e-power homomorphism of fiber size g_i.

For such labels the exact local adjacency criterion (including loops) is that the two labels are related by the involution

    tau_i(a,h) = (m_i-a, b_i h^(-1)).

This follows by comparing valuations (their sum times e must equal s_i) and then dividing by p_i^s_i. For i in Z put t_i=ceil(k_i/e), so 1<=t_i<=k_i. Use truncated valuation a_i in {0,...,k_i} with a_i(0)=k_i. Local adjacency is exactly a_i(x)+a_i(y)>=t_i.

By CRT, admissible global vertices are indexed by the tuple lambda of all I-labels, plus the unrestricted Z-residues and the choices within the I-fibers. The remaining vertices are isolated. Every lambda occurs. Put tau=(tau_i)_i. Edges occur only between the class of lambda and that of tau(lambda); within such a pair the Z-threshold tests are the only remaining restrictions.

For a nonfixed pair of labels, the two classes are independent and every vertex on one side is adjacent to a vertex on the other with all Z-residues zero. Hence the pair is a connected bipartite component with at least one edge. For a fixed label, the component is connected because any vertex with all Z-residues zero is adjacent to every other vertex of that class (a singleton is allowed). In particular the entire graph is a disjoint union of these components and isolated vertices.

The total number of admissible labels and the number fixed by tau are respectively

    T = product_(i in I) (m_i+1)|H_i|,
    F = product_(i in I) f_i,
    f_i = 0 if m_i is odd, otherwise #{h in H_i:h^2=b_i}.

The number of these components is (T+F)/2, plus one component for each inadmissible vertex. This includes singleton fixed classes correctly.

## 3. Exact clique and chromatic numbers

For a fixed label class let

    Q = product_(i in I) p_i^(s_i-m_i/2) g_i
        * product_(j in Z) p_j^(k_j-ceil(t_j/2)),
    o = #{j in Z: t_j is odd}.

Only define Q as a counting formula when F>0, which ensures all m_i even. The high core consists of residues with a_j>=ceil(t_j/2) in every Z-coordinate. It has Q vertices, all pairwise adjacent when distinct, and each is a loop in the underlying relation. This is the entire diagonal in a fixed class.

Claim: the simple graph on any fixed class has clique and chromatic number Q+o. For a lower bound, take the whole high core. For every odd t_j=2r+1, add a vertex having a_j=r, and every other Z-residue zero. Its I-label remains the given fixed label. These o vertices are distinct, adjacent to the high core, and pairwise adjacent: whenever one has a low coordinate, the other has valuation k_j>=t_j there. They are outside the core, giving a clique of size Q+o.

For the matching upper bound, give distinct colors to the Q core vertices and reserve one extra color for each odd coordinate j. For every even coordinate j with t_j=2r, select a core vertex z_j of valuation r there and valuation k_l in every other Z-coordinate. Choose any representative in the fixed I-fibers. These z_j are distinct for distinct j because r<k_j. Their core colors are distinct. Every vertex outside the high core has at least one low coordinate; assign it the color belonging to the first such j in a fixed order, using the extra color if t_j is odd or the color of z_j if t_j is even. Vertices assigned the same low-coordinate color are mutually nonadjacent: in that coordinate both valuations are below ceil(t_j/2), so their sum is <t_j. In the even case each also has valuation sum <t_j with z_j itself. Colors reserved for different coordinates are distinct; all other core colors are used only once. This is a proper (Q+o)-coloring.

Thus, for feasible parameters, the exact global formula is

    chi(G)=omega(G)=max(1, 2 if T>F, Q+o if F>0),

omitting the indicated terms when their conditions fail. This applies also to N=1 (T=F=Q=1). Every nonbipartite simple graph of this form contains a triangle. Its underlying relation is loop-free iff F=0 (or infeasible); this recovers Q1 independently of the direct proof. If the intended model merely deletes loops, nonbipartite examples do exist even with squarefree N and A nonzero modulo N: N=30, A=24, any positive D,D2; vertices 6,16,21 have every pairwise product congruent to 6, and 6^e=6 modulo 30. These examples do not satisfy the literal no-loops hypothesis.

## 4. Exact edge and loop counts

When feasible, the number of ordered pairs in the relation is product_i S_i, where

    S_i = (m_i+1)|H_i| p_i^(2s_i-m_i) g_i^2       (i in I);
    S_i = p_i^(2k_i-t_i)[1+t_i(1-1/p_i)]         (i in Z).

The first formula follows by summing fiber-size products over all local labels, because a and m_i-a are paired. For the second, for each a<t_i there are (1-1/p_i)p_i^(k_i-a) vertices of valuation a and p_i^(k_i-t_i+a) choices of neighbor; for all a>=t_i there are p_i^(k_i-t_i) vertices with all p_i^k_i residues as neighbors. Each term is an integer. The number of loops is L=FQ when F>0 and 0 otherwise. Therefore |E(G)|=(product S_i-L)/2. All counts are zero for the empty relation case.

## 5. Scope and prior art

The proof of the original question uses only valuations, unit cancellation and CRT. It is not conditional on computational evidence. The structural and coloring proofs extend unchanged to products of finite commutative chain rings: replace p by the residue-field cardinality, p-adic valuation by uniformizer-adic valuation and the modulus p^(k-s) by the corresponding quotient ring; each local unit reduction has exactly the same fiber formula. The result is not true for all finite commutative rings. For example in F_2[X,Y]/(X^2,Y^2), e=1,c=XY, the vertices X,Y,X+Y have every pairwise product equal to XY, but every square is 0 or 1. Thus the principal-chain structure matters.

The classical special case c=0,e=1 overlaps the known all-residue zero-divisor graph literature. Singh–Bhat, Surveys in Mathematics and its Applications 15 (2020), 371–397, Lemma 25 and the following discussion (citing Cordova et al.), records the clique/color equality for the nonzero zero-divisor graph; adding zero as a universal vertex recovers the above formula, apart from trivial isolated-unit conventions. Do not count this classical case as a new theorem. The exact current MO statement and broader parameter formulas are candidates pending independent literature/priority review. See the [source record](../resources/source.md).

## 6. Reproduction

[Exact Python diagnostic](../sims/modular_power_agent12.py), standard library only: run `python3 problems/modular-product-power-bipartiteness/sims/modular_power_agent12.py 60 6`. Local run PASS: 10,980 triples (N,e,c), 20,093,400 ordered-pair domains, exact literal adjacency and diagonal checks, constructive proper colorings and matching-size cliques, and all loop and edge counts. The finite diagnostic corroborates, but is not a premise of, the all-parameter proof.
