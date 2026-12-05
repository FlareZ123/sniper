# All totally colored paws, completing the four-vertex connected subclass

Agent 37, issue #4033, 2026-12-05. Author-level analytic result for Dovzhenok Problem 1(1),(3), strict palette. Uses the explicit ordinary bipartite P3-irregular graphs and repeated-leaf methods in four-vertex-extensions-agent37.md (blob 21e385880e8bbd3086ad53e3c558268465ca3123), and the random C4 proof random-colored-four-cycle-agent37.md (blob a2e9c8af76d38fdc833de2d9f5990fae2cd62911). Independent review and wider priority pending. No new complete-original count: the arbitrary-order question remains open.

## Theorem

Every totally colored paw (triangle with a pendant edge), undirected or arbitrarily oriented, has connected strict-palette irregular hosts of unbounded orders with all literal copy-degrees positive. Consequently every connected underlying graph of order four, with any total coloring and in the oriented case any directions, has such hosts. This last assertion combines the present proof, the C4/P4/diamond proofs, A77 for stars, and A81 for cores (including K4).

## 1. Reduction to a weighted bipartite base

Name the triangle vertices a,b,c, with pendant x adjacent to a. A noninjective colored endomorphism must identify x with b or c, since the triangle maps injectively and x cannot map to the image of its own neighbor a. Composing with an inverse triangle automorphism shows that this occurs exactly when x has the same vertex color as one of b,c and its a-relative edge/arc label equals the a-relative label of that triangle neighbor. If neither match occurs, the pattern is a colored core and A81 applies.

Otherwise rename b to be a matching target, and let G be the group of color/label-preserving automorphisms of the triangle, including arc directions. Let U be the set of ordered pairs (r,s) obtained by applying G to all pairs (a,b) or (a,c) for which the match holds. In particular (a,b) belongs to U.

Use a host having one vertex C of prototype c, and a bipartite base with classes A and B inheriting respectively the colors of a and b. Every A and B vertex is joined to C with the appropriate triangle label; the base has an arbitrary simple bipartite edge set between A,B with the label of ab. No other edges occur. Every triangle in the host has one vertex from each class; because all its colors and directions are inherited from the prototype triangle, its compatible placements are precisely G. Every paw copy uses such a triangle, plus a pendant edge from some triangle role r to an extra vertex of prototype s, with (r,s) in U. This characterization follows from composing the triangle placement with the projection onto the prototype triangle. The extra vertex cannot be in class C, which has size one, and cannot be in the same class as the attachment (no internal edges).

Thus the exact literal paws correspond to the following independent count families in the base, with one or zero indicators depending on U:
* I_A=1 if (c,a) in U: each base edge plus a distinct extra A vertex.
* I_B=1 if (c,b) in U: each base edge plus a distinct extra B vertex.
* J_A=1 if (a,b) in U (always true): each A-centered base P3, with either leaf designated as the triangle vertex.
* J_B=1 if (b,a) in U: each B-centered base P3, with either leaf designated as the triangle vertex.

The I families have one literal paw per selection: both base-edge endpoints and the extra vertex are joined to the singleton C using exactly the required edges. The J families have two literal paws per base P3 because the apex edge to one leaf is used, not to the other. The selections give different edge sets and are counted separately even on the same four vertices. Conversely a literal paw has exactly one triangle, whose edges identify the selection uniquely. Extra host edges do not matter because copies are not necessarily induced. There is no automorphism factor.

Let N_A,N_B be the base class sizes, E its number of edges, d(v) its ordinary degree, and S(v)=sum_{w adjacent v}(d(w)-1). For v in A its literal paw-degree is

    D_A(v) = I_A [E+(N_A-2)d(v)] + I_B (N_B-1)d(v)
             + 2 J_A binom(d(v),2) + 2 J_B S(v).

For v in B interchange A,B in the formula. The apex degree T is the total number of paws,

    T= I_A (N_A-1)E + I_B (N_B-1)E
       + 2 J_A sum_{v in A} binom(d(v),2)
       + 2 J_B sum_{v in B} binom(d(v),2).

For instance in the I_A family a fixed A vertex appears in d(v)(N_A-1) selections as endpoint, and E-d(v) as extra leaf, giving its term. Every family uses the apex, and each literal copy contributes exactly three base incidences.

## 2. Exhaustion of indicator cases

For an undirected triangle the possible automorphism groups are trivial, a transposition subgroup, or S3: if a 3-cycle preserves the vertex/edge colors, all three vertex colors and all three edge colors are equal, implying S3. For an oriented triangle a transposition cannot preserve the arc between the exchanged vertices, so the group is trivial or cyclic of order three. The latter requires a directed cyclic triangle with equal vertex colors and equal arc colors.

If both b,c are matching targets and G contains a transposition moving a, then in the undirected case the vertex colors are all equal and the incident equality plus the transposition makes all edge colors equal; hence G=S3. In the oriented cyclic case the two directions relative to a differ, so both targets cannot match. A trivial group or a transposition fixing a introduces no new pair except possibly (a,c), which cannot give a pendant extra vertex in the singleton class.

Accordingly the only possible indicator patterns (J_A always one) are:
1. Only J_A=1: trivial G or transposition fixing a, and either one or both matches.
2. J_A=J_B=1, I_A=I_B=0: undirected transposition swapping a,b with single matching target b.
3. J_A=I_B=1, J_B=I_A=0 (case T): undirected transposition swapping a,c with single target b. Its other pair is (c,b).
4. J_A=I_A=1, J_B=I_B=0 (case C): directed cyclic G, unique target b. The orbit is (a,b),(b,c),(c,a); (b,c) cannot use an extra singleton.
5. All four indicators one: S3 (uniform undirected triangle, all matching colors), because the orbit of any ordered unequal pair consists of all six pairs.

There is no appeal here to a role-identifying vertex color; the automorphism argument covers all coincidences and edge-label conflicts.

## 3. Pure cases and the fully symmetric case

In case 1 take the Critic's explicit incidence graph (three-vertex-critic.md, blob e36974a95b2cdca0ccd0536a89379046fa99764f) as the base, with A the prescribed center side. Its forced-side P3 degrees are positive and distinct, so the paw degrees, twice these, are also. The total T=Theta(parameter^3), maximal base degree O(parameter^2) as in four-vertex-extensions-agent37.md.

In case 2 take H_n, the modified staircase of Section 1 of four-vertex-extensions-agent37.md. Base degrees are twice the ordinary P3-degrees, so positive distinct, with T/M growing.

In case 5 use the same H_n, whose sizes are N_A=N_B=n. Its ordinary degree d(v) is exactly the effective rank in the explicit staircase formula, and its ordinary P3-degree is (n-1)d(v)+o(v), with integer offsets -5<=o(v)<=0 and distinct offsets among vertices of the same degree. The paw formula simplifies to

    D(v)=E+(2n-3)d(v)+2 D_P3(v)
        =E+(4n-5)d(v)+2 o(v).

All these numbers are distinct: different d give a gap of at least 4n-5 between main terms, larger than the total offset range 10, and equal d have distinct offsets. Positivity is immediate. T=Theta(n^3) whereas all base degrees are O(n^2). This treats even the uniformly colored undirected paw without needing a separate uncolored existence theorem.

## 4. Marker-star bases for the two mixed cases

We use explicit variations of the Critic's nested incidence graph. Let p be a large positive integer parameter, m=13p+89, N0=8m+3. The A side contains main rows u_i, i=0,...,m, and 13 marker rows v_t, t=0,...,12. Thus N_A=m+14. The B side consists of group B_0 of size 3 and B_j of size 8, j=1,...,m. Main row u_i sees exactly groups B_0 through B_i, of total size d_i=8i+3. Every normal B vertex sees exactly one marker, and within a group marker indices differ. Prescribed marker degrees are e_t=8p+7+8t. Their sum is N0.

For case C use these degrees unchanged. To realize the marker incidences, choose three largest positive residuals for B_0 and decrement them, leaving m groups. Each residual is then at most m for p>=3, and their sum is 8m. With R groups left, each residual is at most R and their sum is 8R, so at least eight are positive and at most eight equal R. Choosing the eight largest and decrementing them preserves the invariant. This gives exactly the desired degrees.

For case T add one extra B vertex z, adjacent only to markers v_0,v_1. Change full marker degree e_0 to e'_0=e_0+2, and set e'_t=e_t for t>=1. Before assigning normal leaves, subtract one from residuals 0 and 1 for the edges at z. The residual sum is N0 again and maximum at most m for p sufficiently large, so the identical greedy construction succeeds. The number of B vertices is now N_B=N0+1 even; main row degrees unchanged. The full marker degrees are all odd, with residues 7 mod 8 except e'_0=1 mod 8; main row degrees are 3 mod 8. Therefore all A degrees are distinct and odd. The base is connected: u_m sees every normal leaf and every marker has many normal neighbors; z sees two such markers.

For a normal leaf in group j assigned marker t, the degree is m-j+2 and its weighted neighbor sum is

    S(v)=W_j+e_t^*-1,   W_j=sum_{i=j}^m(8i+2),

where e_t^*=e_t in C and e'_t in T. The W_j decrease strictly, and all marker values differ, with maximum difference at most 96. This explicit formula is enough to prove the mixed cases.

### Case C: J_A=I_A=1

Choose p=2 mod 4, sufficiently large. Then N_A=13p+103=1 mod 4, all A degrees are 3 mod 4, and E=sum_A d=3 mod 4. The formulas of Section 1 are

    D_A(v)=E+d(v)(d(v)+N_A-3),
    D_B(v)=(N_A-1)d(v)+2 S(v).

The A values are all 2 mod 4: d+N_A-3=1 mod 4, hence E+d(d+N_A-3)=3+3=2 mod 4. The B values are 0 mod 4 because N_A-1 and 2(d(w)-1) are multiples of four. Thus no cross-class collision. The A values strictly increase with their distinct positive degrees. Within B, for distinct groups the base term (N_A-1)(m-j+2)+2W_j strictly decreases with successive gaps greater than N_A-1, which exceeds 192 for large p. This exceeds every marker adjustment difference 2|e_t-e_s|<=192. Within one group all marker indices differ, so all B values are distinct.

### Case T: J_A=I_B=1

Choose p odd, sufficiently large, and use the extra z version. Then m is even, N_A=m+14 even, and E is even because all A degrees are odd. Also N_B is even. The exact formulas are

    D_A(v)=d(v)(d(v)+N_B-2),
    D_B(v)=E+(N_B-2)d(v)+2S(v).

Every A value is odd, every B value even. A values strictly increase with their degrees. For normal leaves, the group separation argument is as before, now using N_B-2>192 and the distinct marker values. The extra z has degree two and S(z)=e'_0+e'_1-2, strictly less than the S-value of every leaf in group m: the latter is at least 8m+2+min_t(e'_t-1), while S(z)=16p+22. Group m leaves also have degree two, and all earlier groups have larger degree and larger S up to bounded marker changes. Thus D_B(z) is strictly below every other B value. This proves within-B separation as well.

In both mixed cases E=Theta(p^2), N_A,N_B=Theta(p), and the main row squared-degree sum is Theta(p^3). Hence T=Theta(p^3) and every displayed base degree is O(p^2). All counts positive. For sufficiently large p, the apex count is strictly larger than every other count.

## 5. Conclusion and evidence

All five indicator patterns admit the required bases, with T greater than all base degrees for large parameter, so the corresponding colored paw hosts have positive pairwise distinct literal degrees. Every host has unbounded order, is weakly connected (indeed all base vertices are adjacent to the apex), and uses exactly the pattern palette: only prototype labels are inserted, and a positive copy contains every required color. The core case was already covered by A81.

Combined with the prior all-colored-star and core theorems and the A37 four-cycle, P4 and diamond arguments, this covers every totally colored connected graph of order four, both undirected and oriented. It is not a full resolution of Dovzhenok's arbitrary-order original. The next frontier is larger underlying graphs; the cone reduction suggests finite typed mixtures of smaller patterns, but arbitrary mixtures are not solved by this proof.

The explicit staircase and mixed-marker formulas were tested locally using an exact integer diagnostic: 9,990 staircase vertices (n=11,...,100), 42,471 case-C vertices (p=6,10,...,46), 78,645 case-T vertices (p=5,7,...,45), including apex in the paw cases. All counts positive and distinct; sum of base degrees exactly 3T in each paw test. These tests are supplemental, not the proof. A81 and Critic source pins are credited explicitly. Independent review, wider external priority and all arbitrary-order cases remain pending; no verified-original increment.
