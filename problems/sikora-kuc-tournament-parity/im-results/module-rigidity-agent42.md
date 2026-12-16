# Global module, pair-cover, and support-size rigidity for every odd carousel target

Agent 42, 2026-12-11. Author-level general structural advance toward Burke–Lidický–Pfender–Phillips Conjecture 3. Unlike the finite row certificates, every statement here holds for arbitrary odd target m>=5 and arbitrary host order n>=m. No claim of full uniqueness or additional complete original count; independent review and scoped priority are pending.

Dependencies: the internally verified A5 exact support identity ([bipartisan-support-identity-agent5.md](bipartisan-support-identity-agent5.md), blob 8520174516436707ed3c9d7e6c3dd2f024468b52), the equality criterion in [finite-carousel-rigidity-agent5.md](finite-carousel-rigidity-agent5.md), and the all-m margin-one exchange lemma in Section 4 of [margin-rigidity-agent42.md](margin-rigidity-agent42.md), blob 5217152f65f37b6cbcc1a6fe4ecbe4742c85c691. The exact deletion metric below uses A14 [antitwin-rigidity-agent14.md](antitwin-rigidity-agent14.md), Section 5, blob 6e1d03aa99f6a98adcdcf561f11dd8f29c72959d. No additional finite enumeration or search is used here.

## 1. Statement

Let T be an n-vertex tournament maximizing induced copies N_m(T) of R_m, the regular m-carousel, for odd m>=5. Thus N_m(T)=L(n,m), where L is the exact finite bound. A module M is a set whose vertices have identical arcs to every vertex outside M; a twin pair is a module of size two. Call a pair covered if some induced R_m contains both vertices. Then:

1. Every proper module with at least two vertices is a twin pair; at odd host order no such module exists. At even order there is **at most one** twin pair.
2. A pair is uncovered if and only if it is a genuine twin pair. In particular every prime extremizer (no proper nonsingleton module) has a complete pair-cover graph, and every even extremizer with twins has pair-cover graph K_n minus exactly that twin edge.
3. For each induced (m-1)-set, the fiber of vertices extending it to a regular m-carousel is transitive.
4. At even order the pair codegree d_m(u,v) is exactly half the Hamming distance of the minority-incidence vectors from A14's saturated-support multiset, and is therefore a cut pseudometric whose only possible zero off-diagonal entry is the unique twin pair.
5. The maximal-lottery support of T and of its reversal both have at least m+2 vertices whenever n>=m+2. More generally, for every R_m S, with G(S) the number of exterior vertices of absolute margin one against S,
       |Delta_T(S)| <= epsilon + 2G(S)/m,
   where epsilon=0 for odd n and epsilon=1 for even n.

The unrestricted finite uniqueness gap now concerns a prime, pair-covered, antitwin-free smallest even counterexample, or an even counterexample with a single genuine twin pair and complete remaining pair cover. The twin-pair case itself is not yet resolved. This is a new size-independent restriction, not a proof of the whole conjecture.

## 2. Equality input and elementary carousel facts

Use A_ij=+1 when i beats j, and sigma_P(v)=sign(A_v p_P) for the normalized strictly positive kernel vector of any positive support P, with Delta_T(P)=sum of exterior sigma_P. Odd principal kernel lines are one-dimensional; all exterior payoffs nonzero. The exact coefficientwise identity implies:

* every positive support of size m is R_m;
* for every positive support P of odd size j<m, |Delta_T(P)|<=m-j-2 at odd n and <=m-j-1 at even n.

In particular for positive (m-2)-supports the bound is epsilon as above. Write S=R_m in its alternating signed cyclic order, so A_ij=(-1)^(i+j) for i<j (indices 0,...,m-1). Adjacent cyclic vertices are antitwins relative to the other vertices of S, and removing any adjacent cyclic pair leaves R_(m-2). Every one vertex, or any two specified vertices, can be retained in such a deletion: a cycle of odd length m>=5 has independence number (m-1)/2 < m-2, so the remaining vertices include a cyclic edge.

R_m is prime. Indeed a proper nonsingleton module M in R_m would itself be regular because the degree contribution from outside M is the same at every member. A directed triangle in M together with any outside vertex would be a cone, forbidden by local transitivity of R_m. Thus M is transitive, and a transitive regular tournament has only one vertex, contradiction.

The strict inequality L(s,m)+L(n-s,m)<L(n,m) for 1<=s<n, n>=m follows from the alternating-word realization of L: the global perfectly alternating n-word counts the two disjoint contiguous blocks, and at least one contiguous length-m window crosses their boundary. Interpret L(r,m)=0 for r<m.

## 3. All proper modules have size at most two

Let M be a proper module, |M|>=2. There must be a crossing R_m (one meeting both M and its complement), or N_m(T)<=L(|M|,m)+L(n-|M|,m)<L(n,m). By primeness of R_m, a crossing copy S meets M in exactly one vertex u.

If M contains a directed triangle, remove an adjacent pair from S not containing u, obtaining Q=R_(m-2). Replace u in Q by that triangle of M. Put weight 1 on each triangle vertex and 3 on every other retained vertex. The triangle has internal weighted row sum zero; its three vertices have identical arcs to Q-u, and their total weight equals the old weight 3 of u. All weighted row sums therefore vanish, and all weights are positive. This is a positive m-support whose weights are nonuniform (m>=5). By the one-dimensional odd kernel it is not regular, contradicting equality. Thus M is transitive.

Retain u in a carousel Q of order m-2 as above. For each v in M replace u by v in Q; Q_v is still R_(m-2). External payoffs outside M are unchanged among these choices. For w in M-v, the sum of its arcs to Q_v-v is zero, because they agree with the corresponding arcs from the regular Q_v vertex v. Hence sigma_(Q_v)(w)=A_wv. As v ranges from the source to the sink of the transitive module, Delta_T(Q_v) changes by 2(|M|-1). All values lie in [-epsilon,epsilon]. Thus |M|<=epsilon+1. This proves no proper nonsingleton module at odd n, and only twins at even n.

Suppose two twin pairs U,V exist at even n. They cannot overlap, because their union would be a proper module of size three (n>=m>=5). No R_m can meet both: otherwise it meets each in one representative, and an adjacent-pair deletion avoiding both gives R_(m-2) Q. Independently swapping either representative with its twin changes the remaining twin's external sign from -1 to +1, leaving all other signs unchanged except the independent analogous swap. This gives imbalance range four, violating [-1,1].

Consequently the count has form C+2a+2b, where C counts copies avoiding U union V and a,b count copies using one specified representative of U or V and avoiding the other module. Collapsing one twin pair to a singleton and expanding the other to a transitive triple gives a tournament of the same order with count C+a+3b or C+3a+b. Primeness excludes copies using multiple vertices of either module; no copies using both modules can be created because the quotient arcs are unchanged. At least one choice is nondecreasing. That choice is an extremizer with a proper size-three module, impossible. There is at most one twin pair.

## 4. Every uncovered pair is a genuine twin pair

Twin pairs are uncovered by primeness. Conversely suppose u,v never occur together in R_m. Write the count C+a+b, where a,b are the numbers through u,v respectively. Replacing v by a twin clone of u preserves all copies avoiding v and creates exactly a additional copies using the clone (no copy uses both twins); its count is C+2a. Cloning the other way gives C+2b. Extremality forces a=b, so both clones are extremizers. At odd n this is already impossible by Section 3.

First, any even extremizer that has a twin pair U can have no other uncovered pair. If an uncovered pair disjoint from U is cloned in either direction, the old U remains a module and the new twin pair is disjoint, contradiction. If an uncovered pair meets U in one vertex, clone the outside vertex onto that member of U; the resulting transitive size-three module is forbidden. These cloning operations are extremal by the count argument. (Choose the arc to the cloned vertex arbitrarily; the other two module arcs make the triple transitive.)

Now if an arbitrary even extremizer has two distinct uncovered pairs, choose one of them to clone. If they share a vertex, clone the other member of the first pair onto the shared vertex. In either case the second pair remains uncovered: every carousel in the cloned tournament maps to a carousel in the original by sending the clone back to its original, and no carousel contains both members of the new twin pair. It would give an extremizer with twins and an additional uncovered pair, contradiction. Thus any extremizer has at most one uncovered pair.

Fix such a pair u,v at even n. For every positive support Q of size m-2 avoiding both, set D=Delta_(T-{u,v})(Q), a=sigma_Q(u), b=sigma_Q(v). The two extremal clone tournaments impose |D+2a|<=1 and |D+2b|<=1, since both cloned external vertices have the original's payoff sign. Therefore a=b. In particular u and v have identical payoff signs against every regular (m-2)-carousel avoiding both.

Take any other w. The pair u,w is covered, so choose an R_m S containing them. It excludes v. Let t_1,t_2 be the two cyclic neighbors of u in S's signed order. The adjacent deletion Q_i=S-{u,t_i} is R_(m-2), avoids u,v, and sigma_(Q_i)(u)=-A_ut_i (u has zero row sum on S). These two signs are opposite, as the two cyclic neighbors have opposite arcs to u. Hence sigma_(Q_i)(v) are opposite as well. If d=sum_(z in S-u) A_vz, then d is even and these signs are sign(d-A_vt_i). They can be opposite only if d=0. Thus v has margin A_vu=+/-1 on S.

Apply the all-m margin-one exchange lemma: a vertex with margin +/-1 against an R_m in an equality host duplicates one vertex of S on the other m-1 vertices and can replace it to form another R_m. For clarity, this follows by cyclically choosing a deletion so the remaining even sign word has sum zero and all prefixes <=0 (cycle lemma, reversing arcs for negative margin). The weights on this even alternating signed order are -2 times the preceding prefix minus the current sign, all positive odd integers, and the exterior vertex has weight one. Consecutive row differences and the endpoints give zero weighted row sums, so the replacement m-set is positive; equality makes it regular and its kernel vector all ones. Comparing the regular row sums before and after the replacement then forces identical arcs on all retained vertices. See the cited full lemma for the explicit equations.

If the vertex replaced were not u, the new R_m would contain both u and v, impossible. Therefore v matches u on S-u, including w. Since w was arbitrary, u,v are genuine twins. This proves the equivalence and pair-cover theorem.

## 5. Transitive exchange fibers

Fix an (m-1)-set H and let F be the set of vertices x outside H such that H+x is R_m. If F is empty, the claim is trivial. All members of F have identical arcs to H: regularity at each vertex of H uniquely determines its missing arc to x. Suppose F contains a directed triangle. Pick x in that triangle and remove from the R_m H+x an adjacent pair avoiding x, giving R_(m-2) Q. Replace x by the triangle in F, give its vertices weight one and all remaining Q vertices weight three. Exactly as in Section 3, this is a nonregular positive m-support, forbidden. Thus F is transitive. This uses only the equality restriction on positive m-supports, not the smaller-support balance inequalities.

## 6. Exact Hamming metric of pair codegrees

At even n, let M_P be the strict minority external-payoff class of a saturated positive support P, meaning odd |P|<m and |Delta_T(P)|=m-|P|-1. Index columns c_u by these supports, with entry 1 iff u in M_P. A14's exact deletion formulas give 2D_u=||c_u||_1 and D_uv=c_u dot c_v, where D is the R_m count deficit in the indicated deleted host (if n=m+1, the same formulas apply with L(n-2,m)=0 by the coefficient argument). Inclusion-exclusion gives

    d_m(u,v)=L(n,m)-2L(n-1,m)+L(n-2,m)+D_u+D_v-D_uv.

For even n the second difference here is zero by the binomial formula for L (including n=m+1). Therefore

    2 d_m(u,v)=||c_u||_1+||c_v||_1-2 c_u dot c_v
              = # {P : exactly one of u,v is in M_P}.

Equivalently the codegree metric is half a sum of cut metrics. In particular it obeys the triangle inequality and all cut-metric inequalities, not merely positive semidefiniteness of the Gram matrix. Its zero equivalence classes are the singletons except for the unique possible genuine twin pair by Section 4. This strengthens the exact minority-incidence constraints in the smallest counterexample problem.

## 7. A maximal-lottery support is larger than m

Fix any R_m S and cyclic adjacent deletions Q_i. For x outside S write d_x=sum_(v in S) A_xv (odd and nonzero) and s_x=sign d_x. For |d_x|>=3, every Q_i has sigma_(Q_i)(x)=s_x because deleting two entries cannot change its sign. For |d_x|=1 the margin-one lemma makes x a duplicate of one old vertex relative to all others. Consequently its cyclic row on S alternates except for exactly one equal adjacency of sign s_x. For precisely that adjacent deletion sigma_(Q_i)(x)=-s_x and for the other m-1 deletions sigma_(Q_i)(x)=s_x. The two omitted S vertices have opposite signs against Q_i (they are antitwins), contributing zero to Delta_T(Q_i). Summing,

    sum_i Delta_T(Q_i) = m Delta_T(S) - 2 sum_(x outside S : |d_x|=1) s_x.

Each |Delta_T(Q_i)|<=epsilon. Hence |Delta_T(S)|<=epsilon+2G(S)/m.

The unique maximal-lottery support P of T is positive and all exterior signs are -1. If |P|<m, its imbalance n-|P| exceeds the equality bound. If |P|=m, it is R_m; all exterior signs being -1 gives (m-2)(n-m)<=m epsilon by the last inequality. For m>=5 and n>=m+2 this is impossible at either parity. Its odd order is thus at least m+2. The same proof applies to the reversed tournament, which has identical extremal counts.

## 8. Formal evidence and next step

[ModuleRigidity42.lean](ModuleRigidity42.lean) checks ten named arithmetic/Boolean declarations under Lean 4.36.0-rc2 with --error=hasSorry: the module size bounds, clone-degree equality, nondecreasing transfer, equality of exterior signs, even balanced row sum, and Hamming cut atoms/triangle inequality for lists. All use only standard Lean axioms (or none). The graph-theoretic constructions and the generating-identity dependencies are proved in prose, not claimed end-to-end kernel-formalized.

The new pair-cover equivalence is useful beyond the fixed-target certificates: any hypothetical prime extremizer must cover every pair, while a nonprime extremizer has exactly one twin pair and no other uncovered pair. A route to complete uniqueness is to exclude prime even extremizers, then prove rigidity with a twin pair (or show that one twin forces an extremal odd deletion). The theorem itself does not establish either remaining step. No additional solution count.
