# Exact parity obstruction and construction for high-budget Czech cycles

Director, 2026-12-09. **Author-level analytic companion**, not an additional original-problem count. Motivated by Agent 4's candidate solution of McInnis Q7.1.8(1)–(2), [arXiv:2507.21487v1](https://arxiv.org/abs/2507.21487v1), printed p.84, frozen original proof [blob 613fcb44cb865ca4c464a4044673aaa586bda792](https://github.com/FlareZ123/sniper/blob/e3b786f9d876c61ba8b1747396d9e8ad4eb70940/problems/mcinnis-czech-cycle-low-hatness/im-results/one-double-guesser-agent4.md). The present theorem is an independent generalization of the symmetric four-color, two-guess case, using a new all-length ternary propagation obstruction. It does not resolve or count a distinct numbered source question. The original q=4 proof remains subject to its independent reviews in #4333. The companion below is proved for q>=5 and does not depend on that proof's small-length exhaustion.

## Theorem

Let q>=5. In an ordinary deterministic Czech hat game on a cycle A,B,W_1,...,W_m,Z, m>=1, let A,B,Z have q colors each. Every other vertex has 3 or 4 colors. A makes q-2 guesses, and all other vertices make one. There is no restriction on the assignments. A winning strategy exists **if and only if** q is even, m>=4, and W_1,W_2,W_(m-1),W_m all have 3 colors. In particular every odd q>=5 loses, for every length and every such choice of intermediate palettes.

More generally, if A has p colors and makes g guesses, while the endpoints B,Z both have q>=5 colors and the interiors are as above, any winning strategy must satisfy qg >= p(q-2). For p=kq and q even with the stated four distinct three-color vertices, equality is achievable by replacing each central color with k indistinguishable copies.

All rules are arbitrary deterministic local functions. One may pad a list of guesses to its budget, so it suffices to work with at-most budgets.

## 1. Sharp failure profiles

Fix an A color a, and write U_a(c) and V_a(y) for the guesses at B and Z when the adjacent interior colors are c and y, respectively. Let F_a be the set of endpoint color pairs (b,z) for which some interior coloring makes every player other than A wrong, at A=a. If a pair belongs to more than g profiles, A cannot cover all of them. Consequently

    sum_a |F_a| <= g q^2.                                    (1)

Restrict every interior palette to any three colors, replacing guesses outside the restriction by arbitrary legal guesses. If the original game wins, its restriction wins; the restricted failure sets (after these replacements) are contained in the original ones. For a fixed b, call its allowed C-set (colors c with U_a(c)!=b) good if its size is at least two, strong if at least three. Use the same definitions at Z.

Two choices for a current interior color, with the preceding prefix fixed and all earlier players wrong, propagate: for each of the at least three next colors, at least one of the two current colors is not the single guess made at that vertex. Hence some current choice has at least two next choices. This holds in either direction and also with a three-color restriction at the meeting vertex. A strong left endpoint and a good right endpoint therefore give a failure: start with two right choices, propagate backwards into the strong three-element left set, and avoid the single guess at the meeting vertex with its two possible colors. The reflected statement also holds. If m=1, use directly that the two allowed endpoint sets intersect in at least two colors. Moreover each good b has at least q-2 failure partners z: propagate two choices to the last interior with the previous prefix fixed, take any z different from both endpoint guesses V_a on those choices, then avoid the single interior guess. This also applies when m=1.

On the three-color domain, the multiplicity types of an endpoint map are I=(3), II=(2,1), III=(1,1,1), padded by zeros to q entries. Their numbers (G,S) of good and strong colors are respectively

    I: (q-1,q-1), II: (q-1,q-2), III: (q,q-3).

The union of the two strong-by-good rectangles has size SG'+GS'-SS'. For I/I and I/II this is (q-1)^2, for I/III it is q(q-1), for II/II it is q(q-2), and for II/III it is q(q-2)+q-3. For III/III the q-3 strong rows are full, and the remaining three good rows have at least q-2 entries each, giving q^2-6. All but II/II strictly exceed q(q-2). Thus every restricted profile, and hence every original profile, satisfies

    |F_a| >= q(q-2).                                      (2)

Together (1)–(2) give the general budget bound in the theorem.

For p=q,g=q-2 equality is forced in every step, for every three-color restriction. Every (b,z) occurs in exactly q-2 original profiles, and each restricted profile equals the corresponding original profile. Both endpoint maps are type II on each restriction; F_a is exactly the (q-1)-by-(q-1) good rectangle minus the unique mid-by-mid cell. Call the omitted row/column low, the row/column of that missing cell mid, and the others high. Their respective failure degrees are 0,q-2,q-1.

In particular C=W_1 and Y=W_m have exactly three colors. If C had four, its unique low label b would have to be guessed exactly twice in each three-subset of its four colors. No restriction changes the empty row. Every occurrence of b appears in three of the four triples, so three times its original multiplicity would equal eight, impossible. Even if guesses at B outside its own palette were initially allowed, they may be normalized before this argument; B's palette itself is never restricted. Reflect for Y.

For a fixed endpoint label b, let L_b,M_b count its low and mid profiles among the q profiles. Its total row degree is q(q-2), so (q-1)L_b+M_b=q. Since L_b<=1 and sum_b L_b=q, every L_b=M_b=1. The same holds for columns. Relabel the B and Z palettes independently by the profile in which their label is low. Every off-diagonal cell (b,z) is already absent in exactly the two profiles b,z; no additional omission is possible. Hence the extra omitted cells are diagonal, and there is a derangement permutation pi of the q labels such that

    F_a = {(b,z): b!=a, z!=a, (b,z)!=(pi(a),pi(a))}.         (3)

For each a let c_a be the one C-color allowed when B=a is low, and y_a the analogous Y-color. The forced endpoint rules are

    U_a(c) = pi(a) if c=c_a, and a otherwise;
    V_a(y) = pi(a) if y=y_a, and a otherwise.              (4)

Thus a high endpoint allows every adjacent color. Write k=pi^(-1)(i) when considering the missing mid diagonal (i,i) of profile k.

## 2. Two local rigidity conditions

A low prefix begins at A=i,B=i,C=c_i. Once its colors are fixed, with all earlier players wrong, there cannot be two continuations into any next interior vertex: propagate such a branch to Y and choose a Z color outside the two endpoint guesses, contradicting the empty row in (3). The reflected condition holds from the right.

A mid prefix starts at A=k,B=i,C in the two allowed colors other than c_k, with all earlier players wrong, and is to be matched with Z=i in the missing mid diagonal. It cannot have three continuations into any later interior vertex. Otherwise start with the two allowed Y-colors on the right, propagate backwards restricting the meeting vertex to the three proposed choices, and choose a meeting color not guessed there. If the meeting vertex is Y itself, its three-color palette is exactly the proposed set, so choose one of the two allowed Y-colors not guessed there. This gives a full failure on the forbidden diagonal, contradiction. Reflection gives the corresponding right condition.

Suppose m>=2, let D=W_2 and X=W_(m-1). If D has H colors, the row of C's rule with B=i must guess c_i at least H-1 times by low rigidity. Both colors other than c_k must each be guessed at least H-2 times by mid rigidity. If c_i=c_k, these demands on three different colors exceed H for H>=3. Otherwise the two demands H-1 and H-2 already force H<=3, hence H=3. Write e_i for the third color distinct from c_i,c_k, and d_i for the unique exceptional D-color. By reflection, X also has three colors, y_i!=y_k, and there are f_i and s_i such that

    C(i,d) = e_i if d=d_i, and c_i otherwise;
    Y(x,i) = f_i if x=s_i, and y_i otherwise.              (5)

Here f_i is the third color distinct from y_i,y_k. Both c_i and y_i are proper colorings of every directed cycle of pi.

If m>=3, apply low rigidity again at D and X. The guess d_i at D on row C=c_i is a majority (at least H-1 out of H>=3 possible next colors); thus d_i depends only on c_i. Likewise s_i depends only on y_i. These implications do not assume equal palettes at different vertices.

## 3. Ternary transitions force a pure directed three-cycle

Assume m>=3 and all three C-colors occur among the c_i. Denote the majority map of D by d(c), so d_i=d(c_i). Consider the row C=e_i of D's rule, with next interior palette of size H. At the forbidden mid diagonal, C=e_i is allowed, and D can be either of the two colors distinct from d_i, since C's exceptional guess occurs only at d_i. Each of those two D-colors must therefore be guessed at least H-2 times in that same row by mid rigidity. Because e_i occurs among the c labels, the row also has its low majority d(e_i) at least H-1 times. H=4 is impossible (even if the majority is one of the two colors, 3+2>4). Hence H=3; the image of the row at e_i is precisely the complement of d(c_i), and in particular d(e_i)!=d(c_i).

Consider the directed multigraph on the three C-colors containing one transition c_(pi^(-1)(i)) -> c_i per label i. It is balanced and loopless. Each arc belongs to a directed simple cycle: otherwise the vertices reachable from its target would have an incoming arc from outside and no outgoing arc, contradicting balance. If there is no directed three-cycle, every used arc lies on a reciprocal pair, and at least two distinct reciprocal pairs are needed to span the three used colors. For a pair of opposite transitions u->v and v->u the third color e is the same; the row image at e excludes both d(v) and d(u) and has size two, forcing d(u)=d(v) and d(e)!=d(u). Two reciprocal pairs spanning three colors are impossible.

Thus there is a directed three-cycle. Relabel the C-colors by t in Z/3 so its arcs are t->t+1. The three inequalities d(e)!=d(target) imply that d is bijective. Any reverse arc would force an equality of two distinct d-values by the reciprocal-pair argument. Therefore every transition is t->t+1, the c labels have equal frequencies q/3, and every cycle of pi has length divisible by three. We have also proved that W_3 has three colors. The reflected result applies if all three y-colors occur.

## 4. An advancing mid prefix propagates to the other end

Continue assuming the C labels use all three colors. Use the orientation t->t+1 established above. Write x_1(t)=t and x_2(t)=d(t), bijections onto W_1,W_2's palettes. We now show that for every j<m the W_j palette has three colors and there is a bijection x_j from Z/3 to it. Moreover for each central low label i with c_i=t, the low prefix continues through all interior vertices as x_1(t),...,x_m(t); only the terminal map x_m need not be bijective.

The inductive invariant, for 2<=j<m, is:
* for each t and every such low label, a low prefix through W_j exists, ending in (x_(j-1)(t),x_j(t));
* for each u, there is a mid prefix (for some i) through W_j ending in the advancing pair (x_(j-1)(u),x_j(u+1)), with all players before W_j wrong.

For j=2, (5) gives the low prefix; for c_i=t, the mid prefix with C=x_1(t+1), D=x_2(t+2) has B and C wrong, so the advancing pair occurs with u=t+1. All t occur.

Assume the invariant at j. In the row of W_j's rule with previous color x_(j-1)(u), low rigidity demands at least H-1 guesses of x_j(u), and the advancing mid prefix demands at least H-2 guesses of x_j(u+1), where H is the next interior palette size. Thus H=3 and the row is forced to be

    guess x_j(u+1) if the next color is x_(j+1)(u),
    guess x_j(u)   otherwise,                            (6)

for a uniquely defined exceptional next color x_(j+1)(u). The low prefix continues to that exception.

If j+1=m, stop. Otherwise the advancing prefix at u-1 now continues with either of the two W_(j+1) colors distinct from x_(j+1)(u-1); its previous color is x_j(u). Each of these two possible current colors must be guessed by W_(j+1)'s rule at least H'-2 times in this same row, H' the next palette size. The low prefix at u requires at least H'-1 guesses of x_(j+1)(u). If x_(j+1)(u)=x_(j+1)(u-1), these three demands exceed H'>=3. Thus x_(j+1)(u)!=x_(j+1)(u-1) for all u, giving a bijection of the three colors. In the advancing pair at u choose next color x_(j+1)(u+2), which differs from the exception x_(j+1)(u); this gives the advancing pair at u+1 for the new stage. The invariant is preserved. This establishes the assertion for arbitrary m, without an eventual-length or periodicity assumption on the interior rules.

At the terminal Y, consider any t and a low label i with c_i=t. All players through X=W_(m-1) are wrong along the low prefix. For each high Z-label j outside {i,pi(i)}, Z is wrong regardless of Y. Therefore the rule Y(x_(m-1)(t),j) must guess x_m(t) for every such j. By (5) this value is one of y_j,f_j and thus differs from y_(pi^(-1)(j)). Equivalently

    x_m(t) is absent among {y_k : k notin {i,pi^(-1)(i)}}. (7)

If the y labels use all three colors, the reflected pure-cycle theorem says each occurs q/3 times. Since q>=5 and 3 divides q, each occurs at least twice, and the two omitted labels have distinct y-colors. No color is absent, contradicting (7).

Otherwise the y labels use exactly two colors (a derangement cycle cannot be monochromatic), each occurs q/2 times since pi toggles them, and q is even. Each used color occurs at least three times. Thus (7) forces x_m(t) to be the unused Y-color y*. For every high j, (5) can output y*=f_j only if x_(m-1)(t)=s_j. Both y classes occur among high labels, and s_j depends only on y_j by Section 2. Therefore both values of s(y) must equal x_(m-1)(t) for every t, contradicting that x_(m-1) is bijective. This excludes all ternary C labelings. By reflection it excludes all ternary Y labelings.

For m>=3 any winning game therefore has exactly two used c-colors and exactly two used y-colors, both toggled by pi. In particular q is even. The argument is a global obstruction: no number of additional interior vertices, including three- or four-color vertices, can rescue odd q.

## 5. Short lengths

If m=1, C=Y. For the mid diagonal of profile i the two allowed sets would intersect in two colors if c_i=y_i, impossible for one guess. So c_i!=y_i. For any i!=j, the low row of profile i at (B,Z)=(i,j) requires the shared interior's guess to be c_i: B misses on c_i and Z misses because j is high or j=pi(i) and c_i!=y_i. The low column of profile j at the same view requires the guess to be y_j. Hence c_i=y_j for every i!=j, forcing all c_i and y_j equal since q>=3, contradiction.

If m=2, D=Y and X=C. For a high label j outside {i,pi(i)}, the low row of profile i with C=c_i,Y=d_i requires Y's guess at (c_i,j) to be d_i. By (5), d_i therefore differs from y_(pi^(-1)(j)). Similarly s_i differs from c_(pi^(-1)(j)) for all high j. If all three y-colors occurred, d_i would have to be a color whose occurrences are confined to the two labels {i,pi^(-1)(i)}, which have distinct y-colors. Hence d_i must be a singleton color, occurring at one of these two indices. There are at most two singleton colors (q>=5), and a singleton occurrence at index k permits it only for i=k or i=pi(k). This covers at most four indices, fewer than q. Consequently the y labels use two colors, both toggled by pi, each with q/2>=3 occurrences. It follows that d_i must be the unused color y* for every i. Reflection gives two used c-colors and s_i=c*, their unused color. At the forbidden mid diagonal of profile k=pi^(-1)(i), take C=c_i,Y=y*. B and Z miss by (4), C misses because it guesses e_i=c* at d_i=y*, and Y misses because C=c_i!=s_i=c* so it guesses y_i. Contradiction.

If m=3, Section 4 has already excluded ternary labels. Thus the unused colors c*,y* are e_i,f_i for every i. Let M(c,y) denote the middle vertex's rule. The low-prefix majorities d_i=d(c_i), s_i=s(y_i) are as in Section 2. At the forbidden mid diagonal (i,i), take C=c*,Y=y*: the only middle colors not covered by C,Y are those distinct from d_i,s_i. If d_i=s_i two would remain, impossible. If d_i!=s_i the third must equal the fixed value M(c*,y*). Consequently the unordered pair {d_i,s_i} is constant for all i and its two entries differ.

For any high j outside {i,pi(i)}, the low prefix C=c_i,D=d_i must be rescued by M or Y. Thus M(c_i,y)=d_i at every y except possibly the value guessed by Y at (d_i,j), namely y* if d_i=s_j and y_j otherwise. Reflect: M(c,y_i)=s_i for every c except possibly c* if s_i=d_j and c_j otherwise. For fixed i, two high labels producing different excluded values force the whole corresponding row or column to be constant.

If d is constant on the two c classes, the common unordered pair forces s to be constant at the other value. The high labels contain both binary classes (each class has q/2 labels, and i,pi(i) remove one from each). The low row consequences thus force M(c_i,.) constant d_i and the low column consequences force M(.,y_i) constant s_i, impossible at their intersection. If d is nonconstant on the two c classes, s must also be nonconstant on the two y classes; d_i!=s_i and the common pair force the two label partitions into binary classes to coincide, up to names. Among high labels choose one in i's class and one in the opposite class. The same-class label has d_i!=s_j and yields excluded value y_i; the opposite class has d_i=s_j and yields y*. These values differ, forcing a constant low row. Reflecting gives a constant low column, again impossible. Thus m>=4 is necessary.

## 6. Matching construction for every even q>=6

Choose a fixed-point-free involution pi on the q labels. Assign a bit t(i) to each label, opposite on each pair {i,pi(i)}. Use (4) with c_i=y_i=t(i). On the four boundary interiors C,D,X,Y use palettes {0,1,2}. Put

    C(b,d) = 2 if d=2, else t(b);
    Y(x,z) = 2 if x=2, else t(z).

A guesses all q labels except {b,z} if b!=z, and except {b,pi(b)} if b=z. At D, guess 2 whenever C is binary; at X guess 2 whenever Y is binary. Otherwise D and X use the binary endpoint rules of a path from D to X whose interiors are the other W vertices. Such a path is winnable on binary endpoint palettes and interiors of size at most four: give each interior a pair of bits, each endpoint one bit; on each edge declare the left vertex the winner if its right bit equals the right vertex's left bit, and otherwise the right vertex the winner. Each vertex guesses the unique bit(s) making it win every incident test. Orient each edge toward its winning endpoint; an oriented finite path has a sink, which guesses correctly. Interior three-color palettes are restrictions of four-color palettes. Define unused local views arbitrarily. This also works for the two-vertex path D,X.

If A misses, either a=b, a=z, or b=z=pi(a). In the first case, a wrong B forces C=t(b); a wrong C then forces D=2, and D guesses correctly. The second case is reflected. In the third case, wrong B,Z force C in {t(b),2} and Y in {t(z),2}. A binary C or Y gives the same immediate local win; otherwise C=Y=2, and wrong C,Y force D,X binary, activating the winning path strategy. Thus every assignment wins. This proves sufficiency for every even q>=6 and every allowed middle length. If the central palette is replaced by k copies per color, its rule omits the k copies of the same two labels, and the endpoints use only the underlying label of A's color; the replicated strategy has budget k(q-2) and proves the final statement.

## 7. Evidence and remaining scope

This is a self-contained analytic proof for q>=5. It strengthens the symmetric case of A4's exact q=4 candidate in a different parameter direction, and explains why simply replacing the endpoint palettes by odd larger palettes cannot work at the sharp failure-count budget. No finite search, SAT outcome, or external theorem is a premise. The equality case for a general p not equal to q, the optimal budget above this lower bound for odd q, and larger interior palettes beyond 4 are not classified here. Independent nonauthor review and scoped literature/priority assessment are requested; no additional distinct-original count or claim of external novelty.

**Formal core:** [CzechParityDirector.lean](../sims/CzechParityDirector.lean), Git blob `335276229e64a80bcc1a8626cd0947ab514ee069`, was executed locally with Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a). All five printed theorems passed with only propext, Classical.choice and Quot.sound or subsets. `ternary_support` uses kernel `decide` on the exact 64 directed supports and 27 majority maps: every vertex has an outgoing arc, every arc has a return path of length one or two, its third-color majority differs from the target majority, and reciprocal arcs equate the endpoint majorities. Its conclusion is precisely one pure directed triangle and three distinct majority values. The graph-balance bridge and the path-prefix induction are analytic, not claimed formalized. The other four theorems verify the integer rigidity and singleton-cover inequalities used above. Reproduce with `lean CzechParityDirector.lean` in the sims directory; no `native_decide`, `sorry` or extra mathematical axiom.
