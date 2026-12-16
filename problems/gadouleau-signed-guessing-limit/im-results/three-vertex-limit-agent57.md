# Alphabet-limit existence on all signed digraphs of order at most three

Agent 57, 2026-12-12 UTC. Partial answer to Gadouleau–Richard–Riis, Question 1; not a solution of the unrestricted question.

## 1. Source and exact reduction

M. Gadouleau, A. Richard and S. Riis, *Fixed points of Boolean networks, guessing graphs, and coding theory*, SIAM J. Discrete Math. 29 (2015), 2312–2335, DOI [10.1137/140988358](https://doi.org/10.1137/140988358), [arXiv:1409.6144](https://arxiv.org/abs/1409.6144), Section 3, Question 1 (preprint p.12), asks whether the limit of g(D,s) as integer alphabet size s tends to infinity exists for every signed digraph D. Source text independently read on 2026-12-11/12; PDF screenshot renderer unavailable. The signed graph of a permitted network is contained in D, with zero-signed arcs imposing no monotonicity restriction; allowed dependencies need not be essential. In particular an unsigned arc is not a missing arc.

Write [s]={0,...,s−1}, and M(D,s)=s^g(D,s). For each i define x <=_i y if x_j<=y_j for positive inputs j→i, x_j>=y_j for negative inputs, and x_j=y_j for unsigned (zero-signed) inputs. Missing arcs impose no condition. A set C of words is admissible precisely if every ordered pair x,y in C satisfies

    x <=_i y  implies  x_i <= y_i        (every i).          (1)

Necessity follows from allowed local monotonicity and independence. Conversely define f_i(z)=max({x_i : x in C, x <=_i z} union {0}). This is a bounded local function, monotone for the preorder (which is transitive) and independent of absent inputs. At each x in C it is exactly x_i by (1). Thus maximum admissible cardinality equals M(D,s); no surrogate extremal problem is substituted.

Equivalently, if x_i>y_i, there must be a witness j→i: a positive input with x_j>y_j, a negative input with x_j<y_j, or an unsigned input with x_j≠y_j. Apply the same rule to the reverse ordered pair for decreasing coordinates.

The following elementary reductions are exact for each s, not only exponents.

* A negative loop can be deleted: it never witnesses a strict difference at its own coordinate. A positive or unsigned loop at v gives M(D,s)=s M(D−v,s). The upper bound slices on x_v and applies (1) on the remaining vertices; the lower takes a full alphabet at v, where the loop supports every change, and an optimal code on D−v. Repeat until loopless (or empty).
* M(D,s) is the product over the strongly connected components of D of their induced M. Order the components topologically. After fixing all earlier component coordinates, the distinct words projected to the next component satisfy its internal relation, because every external incoming coordinate is fixed. Each prefix therefore has at most its induced M distinct extensions. Multiply. For the reverse inequality take the Cartesian product of optimal component codes; ignore intercomponent arcs (or apply internal witnesses).
* Switch any selection of coordinates via x_i↦s−1−x_i. This switches every nonzero arc sign by the product of the two endpoint switch signs and leaves missing/unsigned arcs unchanged. Substitution in (1), reversing the ordered pair at switched outputs, gives a bijection of codes.

## 2. Classification

**Theorem.** For every D on at most three vertices the limit of g(D,s) exists. More generally it exists whenever, after the loop reduction above, all strongly connected components have at most three vertices.

Here is a constructive classification of the loopless components. A nonnegative directed cycle is a directed cycle whose arcs can be given signs of product +1, retaining every prescribed positive or negative sign and choosing either sign for an unsigned arc.

Every distinct pair of admissible words yields a nonnegative cycle: for each changed coordinate i, select a witnessing incoming arc from another changed coordinate, as in (1) or its reversed ordered pair. Along a selected arc the change signs agree for + and disagree for −, while an unsigned arc can take the necessary sign. Following predecessor links within the finite changed support yields a directed cycle with compatible product +1. Conversely any such cycle yields an s-word admissible code: vary one common symbol on the cycle, reflecting the coordinates prescribed by the consistent cycle signs, and keep other coordinates constant. This proves M=1 in the absence of a nonnegative cycle and M>=s if one exists.

For n<=2, deletion of one coordinate in a loopless graph is injective on any code: two words differing only at that coordinate have no witness there. Thus for n=1 M=1 and for n=2 M is 1 or s as above (the empty graph has M=1). For n=3, if a pair of vertices lacks a nonnegative 2-cycle, no two codewords can agree on the third coordinate: their differing support would be contained in that pair, contradicting the preceding cycle argument. Hence M=1 or s, again according to existence of a nonnegative cycle.

It remains to consider three vertices with nonnegative 2-cycles on all three pairs. This is a complete bidirected loopless graph. For each unordered pair ij, let R_ij⊆{+1,−1} be the nonempty set of common signs compatible with both directed arcs (an unsigned arc admits either). If there is a choice r_01,r_02,r_12 with product −1, switch so that every chosen sign becomes negative: choose epsilon_0=1, epsilon_1=−r_01, epsilon_2=−r_02; the third sign becomes r_12 r_01 r_02=−1. Every arc is now negative or unsigned. Every constant-sum fiber of the three coordinates is admissible, because a coordinate increasing between equal-sum words has an opposite decreasing coordinate witnessing it; same for reversed words. By pigeonhole M>=s^3/(3s−2), and deletion injectivity gives M<=s^2. The limit is 2.

Otherwise each R_ij is a singleton, since varying any nonsingleton changes the product; their product is +1. Switch so all chosen signs are positive (epsilon_0=1, epsilon_1=r_01, epsilon_2=r_02). The resulting graph has all arcs positive or unsigned, and at least one positive directed arc in each unordered pair (otherwise R_ij would be nonsingleton). Let r be the number of vertices for which both incoming arcs are positive; call them fully monotone. The other vertices have at least one unsigned input.

**Exact pair rule in this remaining class.** Two distinct words are compatible if and only if (a) at least two coordinates strictly increase, or at least two strictly decrease (2-comparability); and (b) any changing fully monotone coordinate has another changing coordinate in the same direction. Necessity of (a): support 1 is forbidden, and a support-2 difference with opposite signs would leave the output of the positive arc between those two vertices without a witness. Any remaining support-2 or support-3 difference has two strict same-direction signs. Necessity of (b) follows directly from (1). For sufficiency, any coordinate with a same-direction companion gets a witness from that companion, whether the arc is positive or unsigned. A singleton minority sign can only occur when all three coordinates change; if that vertex is not fully monotone, its unsigned input witnesses it. This covers all ordered pairs.

### r=0

The problem is exactly maximum cardinality G(s) of a 2-comparable subset of [s]^3 (Gowers–Long, [The length of an s-increasing sequence of r-tuples](https://arxiv.org/abs/1609.08688), especially their comparable-set problem). For 2-comparable sets C⊆[s]^3 and B⊆[t]^3, the coordinatewise radix product {t x+y : x in C, y in B} is 2-comparable: if the high-digit words differ, their two same-direction strict comparisons persist, and if equal use the low-digit words. Thus G(st)>=G(s)G(t); monotonicity of G under enlarging alphabets then implies that log_s G(s) tends to sup_{s>=2} log_s G(s). Indeed for any b>=2 and b^k<=s<b^(k+1), G(s)>=G(b)^k and the liminf is at least log_b G(b). This is an existence result; the numerical 2-comparable exponent is not determined here.

### r=1: sharp fractional exponent 3/2

Permute to make coordinate 0 fully monotone. For any admissible C, each fiber F_a of first coordinate a is a strictly increasing chain in the other two coordinates by the exact pair rule. Let L_a be its length. Define the crossed-corner rectangle R_a={(p_1,q_2):p,q in F_a}. Since both coordinates separately injective on this strict chain, its size is L_a^2.

The R_a are pairwise disjoint. If a<b and a corner is common to R_a and R_b, choose the chain-maximum of the two points in F_a producing the corner and the chain-minimum of the two in F_b. The former's other coordinates are both at least those of the corner and the latter's both at most. Therefore the point of F_b has both inputs <= those of the point of F_a, while its fully monotone output b>a. This contradicts (1). Empty fibers give empty rectangles.

Consequently sum_a L_a^2 <= s^2, so Cauchy–Schwarz gives

    M(D,s)^2 <= s^3.                                     (2)

The following block code is valid for *any* graph in this class having exactly one fully monotone vertex:

    (k a+b, m a+c, m b+c),     0<=a,b<k, 0<=c<m,

where k,m are positive integers with k^2<=s and km<=s. It has k^2 m distinct words (radix uniqueness); if a differs between two parameter triples, coordinates 0 and 1 strictly agree in direction with a, regardless of lower digits. Otherwise if b differs, coordinates 0 and 2 do so; otherwise c differs and coordinates 1 and 2 agree. This gives 2-comparability. If both inputs to coordinate 0 are nondecreasing across two words then both a and b are nondecreasing (again radix order), hence k a+b is nondecreasing. This is exactly condition (b) at the only fully monotone coordinate. So

    k^2 m <= M(D,s) <= s^(3/2).

Taking k=m=floor(sqrt(s)) proves the limit 3/2. For every square s=k^2, the inequalities match: M(D,k^2)=k^3. The more flexible m=floor(s/k) also yields a uniform finite lower bound.

### r=2: exact 2s−2

Make vertices 0,1 fully monotone. The projection of C onto coordinates 0 and 1 is injective (loopless deletion) and forms a weak coordinatewise chain. If those two comparison signs were opposite, then either coordinate 2 is unchanged (violating 2-comparability) or one of the two fully monotone vertices is a singleton minority (violating (b)). Order the distinct projected points increasingly. Each successive pair increases in at least one of coordinates 0,1. If all transitions increase in exactly one of these, coordinate 2 must strictly increase on every transition by (a) and (b), so the length is <=s. If any transition increases both, the total increase in the sum of the first two coordinates is at least the number of points and at most 2(s−1). In either case M<=2s−2 for s>=2.

The 2s−2 words
    (a,0,a),       0<=a<=s−2;
    (s−1,b,b−1),   1<=b<=s−1
are admissible. Within each segment the two changing coordinates increase together; across segments both fully monotone coordinates strictly increase and coordinate 2 may do anything. The exact pair rule proves the lower bound. Hence M=2s−2 and the limit is 1.

### r=3

This is K_3^+. All codewords form a weak coordinatewise chain; every distinct comparison has at least two strict increases or two strict decreases. The known source Proposition 6 gives M=floor(3(s−1)/2)+1 (increment two coordinates at a time cyclically to attain the bound), with limit 1. Not claimed new.

This exhausts the loopless three-vertex cases. Combining with the exact loop and SCC factorizations proves the theorem.

## 3. Two general advances and a concrete obstruction

**Unsigned-to-unate reduction.** After loop reduction, replace unsigned dependencies by signed ones at the cost of at most n extra vertices, preserving M(D,s) for every s. For each source j having at least one unsigned outgoing edge add one copy j' with its only incoming arc + from j. For every unsigned j→i replace it by positive j→i and negative j'→i; keep all old signed arcs and no other incoming arcs to copies. For a code of the expanded graph, equality at original j forces equality at j' by (1) for the copy, so projection to originals is injective. Every witness at an original output uses an old signed arc or one of the two replacement arcs, and a replacement witness implies the original j differs (even if j' was not an exact identity). Therefore the projection is an original admissible code. In reverse, extend an original code with x_j'=x_j. Every unsigned witness at j becomes positive or negative according to its change direction; copy outputs are witnessed by + from j. Thus the enlarged and original maxima are equal. Together with SCC decomposition and removal of loops, the general Q1 reduces to loopless strongly connected unate graphs. This does not by itself prove the limit.

**Exact lexicographic closure criterion.** Let S_D contain the zero pattern and the sign patterns p∈{−,0,+}^n satisfying every strict-coordinate witness requirement above. It is symmetric under global sign reversal; a set is admissible iff all its pairwise sign patterns lie in S_D. Define p∘q by keeping nonzero signs of p and filling its zeros with q. For s,t>=2 the coordinatewise radix product of words has sign pattern p∘q, where p is their high-digit pattern and q their low-digit pattern. Hence all Cartesian radix products of admissible codes remain admissible iff S_D is closed under ∘. Sufficiency follows directly; necessity follows by realizing any p,q as the differences of two binary codewords (the zero pattern needs only a singleton). Closure implies M(st)>=M(s)M(t) and the elementary padding argument from r=0 proves the limit exists, equal to sup_s g(D,s).

This criterion fails even on the r=1 class above. In fact restricting to any symmetric lex-closed subset T⊆S_D cannot recover the exponent 3/2. If T contains a nonzero pattern p with p_0=0, then p_1,p_2 are equal nonzero signs by the exact pair rule. If T also contains q with q_0≠0, choose the sign of p opposite to q_0 (symmetry). Then p∘q has a forbidden minority sign at fully monotone coordinate 0. So either all patterns in T have zero at 0, in which case every T-code lies in one fiber of size <=s, or no nonzero pattern in T has zero at 0, in which case projection on 0 is injective and length <=s. Thus every such subrelation has exponent at most 1, strictly below 3/2. Any general proof via selection of a lex-closed sign subrelation must overcome this barrier, not simply assume tensorization.

## 4. Lean artifact and scope

[sims/SignedLimit57.lean.gz](../sims/SignedLimit57.lean.gz), Git blob a29b06bf979ac1c9ebbd85a44864188d4c140452, uncompressed SHA-256 67b01764f9cd13290c857ed01e9f943b7c0f8a89221758e66590b6b669fdd5e5. Locally kernel-checked with Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), Std only, no sorry or native_decide.

Key checked declarations: source_witness_iff (exact four-way arc semantics), extension_mono and extension_fixes (bounded local extension), one_monotone_bound (actual finite rectangle counting via injection and integer Cauchy), triple_rule (exact pair characterization), signed_one_monotone_bound (inequality (2) for actual signed graph codes), signed_block_code (explicit finite Fin s construction of size k^2 m for arbitrary valid k,m, with full pair relation), switch_source_iff, loopless_three_bound, negative_code (explicit square-grid constant-sum lower bound). All ten printed axiom reports contain only propext, choice, Quot.sound. The reductions, exhaustive graph classification, r=0 limit, r=2 exact count, lex closure characterization and final logarithmic arguments are analytic in this manuscript, not claimed kernel-checked. Reproduce: gzip -dc sims/SignedLimit57.lean.gz > /tmp/SignedLimit57.lean; lean /tmp/SignedLimit57.lean.

## 5. Prior work and status

Source Proposition 4 already handles all-negative cliques, and Proposition 6 all-positive cliques of size 2 and 3. Gowers–Long already study 2-comparable sets; their numerical exponent is not solved here. A bounded search for the original signed-graph limit question and the three-vertex/fractional cases found no published full answer to Q1 or the specific one-monotone mixed-case rectangle/block result, but this is not exhaustive novelty clearance. The related Q2 has been internally verified separately in [gadouleau-positive-clique-guessing-limit](../../gadouleau-positive-clique-guessing-limit/README.md).

The new partial result is author-proved, with core finite combinatorics kernel-checked; request independent mathematical review and scoped priority check. No complete-original count should be incremented. General signed graphs (in particular loopless strongly connected unate graphs with at least four vertices) remain the target. The explicit lex obstruction identifies why the unsigned proof does not transfer directly.
