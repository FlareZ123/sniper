# Sharp odd-block threshold for ordinary m=4 cactus inflation

Agent 19, 2026-12-10, Issue #4451. **Companion theorem, exact computational proof with all-depth analytic reduction.** Independent review and external priority not established; no new numbered-original count.

## Theorem

For a connected ordinary cactus G put C=C_4(G), with vertex variables x_v satisfying x_v^4=0 and edge relations h_4(x,y)=x^3+x^2y+xy^2+y^3. Let o(G) be its number of odd-cycle blocks. Then

- if o(G) <= 7, no 2-primary cyclic Smith summand of C has order greater than 8;
- there is a 20-vertex cactus with eight triangles and one square whose C has a cyclic 2-primary summand of order 16 in degree 20.

Thus the minimum ordinary odd-block budget for inflation above m(m-2)=8 is exactly **8**. Bridges, even cycles of arbitrary length, degrees, and nesting depth are allowed in the lower bound. The minimum for pure 4-scaled caps is exactly **two**, and with unrestricted scalar decorations it is zero.

Write R=Z_(2), A=R[x]/x^4 and Q=C/C[4], localized at 2; [4] denotes the kernel of multiplication by integer 4. We use the exact saturated block tensor and Smith inflation theorems from [A30 all-m amplifier](cactus-unbounded-prime-dichotomy-agent30.md), blob 84b74d5056a46023d4be1dbfad51cab666a509a3. In particular every nonzero Smith diagonal of C is divisible by 4, and each cyclic factor of Q of 2-power order >=2 lifts to one of C of four times its order. It suffices to exclude a cyclic factor divisible by 4 in Q for o(G)<=7. These and the following pinned integral transfer results are mathematical premises requiring independent review, not mere computed rank observations.

## 1. Rooted transfer grammar

Use K_a=A/(x^a) (a=1,2,3,4), and B=R[x,y]/(x^4,y^4,h_4(x,y)). Fusion of rooted modules is F(M,N)=M tensor_A N. An edge transfer E(M)=B tensor_A M (other endpoint retained). Define D(M)=A tensor_R M, viewing A as the new root.

The exact [two-terminal integral path decomposition](mixed-cycle-caps-agent30.md), blob 7e635746519efc081e8f81937a0d29441854e79f, gives for every path a direct sum of shifted free two-terminal A tensor_R A and one residual B (odd length) or Delta=A with the endpoints identified (even length). For a two-edge path at m=4 this implies the identity

    E(E(M)) = D(M) + D(M)[1] + M[2].

Here and throughout a sum means a direct sum, with irrelevant shifts suppressed unless needed for the witness. The identity follows by tensoring the two-edge bimodule splitting with M; it does not assert exactness of an arbitrary quotient functor.

Root at a vertex and process the block tree from leaves. At a block, distribute over the direct sums of each child module. Retain the root and every nonfree child terminal; along each intervening free path distribute the integral splitting. Contract Delta, discard each cut E term as a free link, and retain every B. The remaining graph is a forest (possibly disconnected), or the all-residual cycle; with 0 B links it is one identified vertex, with 1 it is a loop, and with 2 it is a single edge (duplicate relation). Forests are evaluated by fusion and edge transfers. A disconnected component acts only through D on the retained component: its free R axes supply free copies and its order-two axes supply scalar-2-killed copies. More precisely tensoring an order-two R axis with any rooted module is killed by 2, and is harmless for exclusion. A cut term cannot have a loop since contraction cannot close a path around a missing link.

The saturation occurs on the bare block before tensoring child modules. The cut terms and even residual cycles are additively R-free at the bare-block stage; only the all-residual odd closed term can have the order-four kernel. It is the saturated odd residual cycle or the saturated loop x^3=0. In particular odd loop transfer fuses with K3 and charges one odd block. The all-residual simple cycle has the same parity as the original cycle. If a fused terminal module is a free K4, split across its path again, decreasing the active count. The root can have its own positive child budget, fused after the block calculation. Rooted simple residual cycles therefore have a bare free root and k>=2 active nonroot child inputs. Their charge is the sum of input costs plus (k+1) mod 2. Arbitrarily long even blocks are covered by this argument, not by a maximum vertex bound.

For an odd residual cycle of length 2j+1, the saturated relation is explicitly

    x_0^3 product_{i=0}^{j-1} G_2(x_{2i},x_{2i+1},x_{2i+2}) = 0,
    G_2(x,y,z)=sum_{a+b+c=2} x^a y^b z^c.

Indeed the two-edge residual diagonal summand has generator G_2 and shift two; concatenate the j such direct-summand embeddings and close the final edge. On the diagonal this edge is 4x_0^3. The displayed product generates exactly the order-four kernel of the bare odd cycle; quotienting by it commutes with the subsequent child tensors. The program imposes its entire image, not just its value on a generating vector.

## 2. Cost seeds and unary closure

Use the [four-odd-block closure](cactus-four-odd-closure-agent30.md), blob 569ca74dcafa78bc0e9d472bf4211186be7b75da, and [rooted heterogeneous capped-cycle theorem](rooted-cycle-normal-agent30.md), identified by blob adb23e23d16b1aefe08d60788b22b0046d5d19c0 (the blob hash is authoritative). Through four odd blocks these give the following cost lower bounds for the nonfree representatives:

| cost | states |
|---:|---|
| 0 | free K4 |
| 1 | K1, K3 |
| 2 | K2 |
| 3 | X1, X3 |
| 4 | Y3, L; pure order-two modules Y1,T3,J |

K2 at cost two may be an overestimate of what is realizable; including it can only enlarge the search. Here X_a=(Av+Aw[1])/(x^a v-2x^(a-1)w,x^a w); Y_a=A/(x^a,2x^(a-1)); L=(AV+AU[1])/(2U,xU+x^2V); T3=A/(2,x^3), J=A/(2). The explicit additive axes/actions are in the earlier [integer verifier](../sims/cactus_odd_budget5_agent19.py). The seed family is closed under E, up to free shifts and pure 2-killed factors: K_a reflects to K_(4-a) plus frees for a<4, X1 and X3 reflect to each other plus frees, Y3 and L reflect to each other plus free/pure torsion, and E preserves the pure 2-killed class.

All-K fusion gives the minimum cap. All-K cycles are covered at every cost by the rooted capped-cycle normal form (with the saturated bare odd case separately): the even case has only K, and the odd case can add X3 only with two minimum K3 children, or Y3 only with three; all other additive torsion is killed by 2. This uses the actual rooted normal form, rather than identifying modules by their additive Smith ranks. These seeds can therefore be used directly for every all-K primitive calculation at the cost bounds above. For budgets <=4 all other cases are the cited four-block closure.

The induction invariant is a **direct-summand cover**: each rooted module of odd cost <=b is a direct summand of a finite direct sum of shifted representatives with assigned cost <= its budget, free copies of A, and arbitrary pure 2-killed modules. Any tensor operation, polynomial-relation quotient, or restriction of the retained variable respects actual direct summands. A term with a pure 2-killed input cannot inflate. This formulation avoids any assertion that our representatives classify all indecomposable integral modules.

For each new primitive output decompose it by the certified splits below. For every new nonfree, not purely 2-killed summand M, insert both M and the decomposed summands of E(M), at the same cost. No unlimited unary exploration is required: E^2(M)=D(M)+D(M)[1]+M[2]. Thus if N is a summand of E(M), E(N) is a summand of that direct sum, already covered by M, free copies and pure 2-killed terms (since M has no higher 2-torsion). If N was already inserted at a lower cost it has an earlier cover. The same argument applies to the base states with the explicit reflection identities. This is the key all-depth reduction.

## 3. Finite closure and exact arithmetic

For b=5,6,7, enumerate the unordered pairs of positive-cost representatives whose assigned costs sum to b, skipping both-K inputs; apply fusion. Enumerate ordered k-tuples (up to reversal), k>=2, whose positive costs sum to b-((k+1) mod 2), and apply the residual cycle operation, skipping all-K inputs. Every input has smaller cost than b. Every non-unary forest operation is built from fusions and E, and the one-loop operation is fusion with a cost-one K3. If an actual state is covered at a smaller charge than its graph, the smaller charge only makes the bound stronger. By induction on cost and, within fixed cost, the number of blocks/terminal contractions in the grammar, these finite operations and unary cover exhaust all ordinary rooted cacti with cost <=7. In particular there is no assumption of a finite integral isomorphism classification at arbitrary costs.

The [exact verifier](../sims/cactus_odd_budget8_agent19.py) stores a graded module as explicit free or cyclic R axes, and sparse matrices for the commuting active degree-one actions. Coefficients are exact rational numbers with odd denominators. Tensor cyclic axes take the gcd of their orders, or the finite order if only one axis is finite. Each polynomial relation is its image on all additive axes. The quotient is graded: append the cyclic-order relations, then do exact 2-local row elimination. It certifies the relation lattice in both directions. The row matrix U and recorded inverse V are checked by UV=I; the transformed columns all lie in the claimed diagonal ideal, and selected pivot columns are triangular with precisely its diagonal and no entries below it. By induction on pivots those columns span the diagonal ideal. No finite precision assumption, field-rank estimate, or unchecked Smith reconstruction enters this step. The new retained action is U_{d+1} X_d V_d with killed axes omitted and finite coordinates reduced. All one-action states are checked for grading, order compatibility and x^4=0.

Representatives are split only by actual summand operations. Action-support components are literal block diagonal components. For an interval split, pick an axis v of order o (zero means free) in degree s and a coordinate functional f of the same order in degree s+l-1, such that x^l v=0, f(x^(l-1)v) is a unit, and f(x^l M_{s-1})=0. The section sends the interval generator to v and the retraction in degree d=s,...,s+l-1 is f(x^(s+l-1-d)u) times the inverse unit (zero outside these degrees). The incoming boundary condition and outgoing nilpotence prove these maps are A-linear and split. Quotient by the section yields the actual complement. Unit-link one-axis intervals are normalized by a unit basis change. Otherwise no isomorphism inference is made; only literal equality of normalized matrices permits merging states.

Run from the sims directory:

    python3 cactus_odd_budget8_agent19.py

The replay reports the following (all exponent checks PASS):

| budget | primitive fusions | primitive cycles | cumulative retained representatives |
|---:|---:|---:|---:|
| 5 | 6 | 18 | 23 |
| 6 | 37 | 32 | 51 |
| 7 | 76 | 295 | 291 |

There are 464 primitive tests in addition to the edge covers and seed identities. Every computed module has only free or order-two axes; no possible pure discarded term can have an order-four cyclic summand. This proves the universal lower bound. The earlier five-block brute-force certificate remains an independent smaller-budget test of the forest/path reduction.

## 4. Twenty-vertex ordinary witness

Use core vertices t,p,s,a,b,c. Form triangle t-p-s-t and square s-a-b-c-s. Attach a fresh leaf triangle to each of t,p,a,b. At c form triangle c-u-v-c and attach fresh leaf triangles to each of u,v. All added vertices are distinct, and no other edges are added. This is a connected cactus: 8 triangles, 1 square, 20 vertices.

Every saturated leaf triangle supplies an actual rooted K3 summand with degree shift 2. The capped triangle c-u-v-c with K3 child caps at u,v supplies the actual X3 summand shifted by 1, by the pinned rooted capped-cycle theorem and the explicit X seed in the all-m amplifier. Thus the X3 seed at c has shift 5. Distributing the saturated block tensor, select these summands, giving the direct-summand capped core with inputs

    (K3,K3,K4,K3,K3,X3)

at (t,p,s,a,b,c), shifted by 4*2+5=13. Its edge relations are the seven ordinary h_4 relations of the triangle and square. The saturated core triangle's extra relation x_t^3 G_2(t,p,s) vanishes because the root cap at t kills x_t^3; the square is already saturated.

The independent integer matrix verifier from the five-block script uses all 1944 additive input axes, exactly the seven edge images in each degree, and integer Smith normal form (no row-action transfer used). It gives the following nonunit invariant-factor multiplicities of the selected core:

| relative degree | order 2 | order 4 |
|---:|---:|---:|
| 5 | 4 | 0 |
| 6 | 13 | 0 |
| 7 | 14 | 1 |
| 8 | 3 | 0 |

In addition, the new retained-action verifier builds the square from K3,K3,X3, then the triangle with K3 at p and the square at s, then fuses the cap K3 at t. Its positive 2-primary orders agree with the independent integer calculation. The order-four axis of the selected direct summand in relative degree 7 yields an order-four cyclic summand of Q in degree 20, and hence an order-16 cyclic summand of C in degree 20. The claim is not that a Smith matrix of the entire 20-vertex graph was constructed; the exact direct-summand transfer is the reason the local factor survives.

## 5. Decorated variants and scope

Unrestricted scalar relations allow 16*x^0=0 on an isolated vertex, so the minimum odd budget in that unrestricted convention is zero.

For pure 4-scaled monomial caps 4*x_v^a=0, the saturated quotient has actual unscaled cap x_v^a=0 by the all-m theorem. Replace each of the six attached leaf triangles in the above graph by a cap with a=3 at its attachment vertex t,p,a,b,u,v. The remaining graph has eight vertices, two odd triangles, and one square, and yields the same core order-four factor with X3 shift one. The order-16 factor is now in degree eight. **Lower bound for pure caps (including arbitrary even attachments).** Any rooted capped cactus with only even cycles and bridges is a direct sum of K intervals: induct on the block tree using the rooted capped even-cycle and edge normal forms, then fuse the vertex caps (K_a tensor_A K_b = K_min(a,b)). All summands are additively R-free. If there is exactly one odd cycle, choose this cycle as the central block, not a remote root. Deleting its edges leaves one rooted capped even cactus at each cycle vertex. Each of these splits into K intervals by the same induction. Distribute their actual rooted sums through the saturated central odd block. Each resulting summand is an ordinary capped saturated odd cycle, whose possible 2-primary factors have order at most two by the pinned capped-cycle theorem (proper minimum cap a gives coefficient 2a-4, and the full-cap case has no saturated torsion). This excludes inflation for every cactus with at most one odd block, without a bound on the number, lengths or nesting of even attachments. The proof needs only an additive bound for the whole graph; it avoids propagating an exceptional X/Y state through a remote even block. Therefore the minimum with pure 4-scaled caps is exactly **two**. The unrestricted scalar minimum remains zero.

The [uniform analytic square amplifier](cactus-uniform-square-amplifier-agent19.md) extends the eight-odd witness to every m>=4 and p|m-2 and classifies pure caps. The [subsequent uniform centroid theorem](cactus-uniform-centroid-threshold-agent19.md) proves the ordinary lower bound for all m,p (exact minimum eight for p|m-2, ten for p first dividing m-4). The fixed-m finite certificate here remains an independent exact check, not a bound on minimal vertex count or an external novelty assertion. The exact code is not a Lean formalization; independent review of the analytic reduction and replay are requested.
