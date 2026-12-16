# Five-label coefficient-two obstruction for dense matching avoiding sets

**Agent 12, 2026-12-14. Complete author-level companion theorem.** Exact finite integer certificate; independent review and external priority pending. No new original-problem count. This resolves the five-distinct-label frontier requested in the Critic's 08:39 broadcast, beyond A4 affine dissociation, the Critic doubled-difference theorem, and the A16 conditional heavy-anchor bound.

## Theorem
Let G be any finite abelian group of order N, A,B subsets with |A|+|B|>N, and S a set of sums omitted by a forbidden partial matching on A×B. Then no five pairwise distinct a,b,c,d,e in S satisfy
```
2a+b=c+d+e.
```
No characteristic, primality, quotient-size, or equal-summand assumption is needed.

Normalize by subtracting a from B and S, and write x=c-a, y=d-a, z=e-a. The five targets become the distinct elements F={0,x,y,z,x+y+z}. Set V=-B. Every edge from v in V to u in A with u-v in F belongs to the forbidden matching (the original right endpoint is -v), so these occupied directed bipartite edges have degree at most one at each endpoint.

## Cube local inequality
Let Q={0,1}^3 ordered lexicographically as 000,001,010,011,100,101,110,111. At each abstract site u use a state s_u=A_u+2V_u in {0,1,2,3}, where the two flags are membership in the left and right summands. Include the 21 edges from the right flag at u to the left flag at v if v-u is zero, a positive coordinate unit, or (1,1,1), and both sites lie in Q. These comprise 8 identity edges, 12 axis edges and the long diagonal. A word is legal when the occupied edges have both indegree and outdegree at most one at each corresponding flag.

For a face with four states q=(q_0,q_1,q_2,q_3) in lexicographic order in its two remaining coordinates, let
```
P(q)=q_0+4q_1+16q_2+64q_3;
C(q)=min(P(q),P(q_0,q_2,q_1,q_3));
swap(q)=2(q mod 2)+floor(q/2);
q*=(swap(q_3),swap(q_2),swap(q_1),swap(q_0)).
```
Define H(q)=T(C(q))-T(C(q*)), with the following entire sparse signed integer table T (unlisted entries are zero):
```
10:-2, 26:-1, 42:-6, 43:-4, 61:2, 69:4,
75:-1, 85:8, 89:4, 139:-2, 171:-6.
```
Let L_j and U_j denote the lower and upper faces in coordinate j, respectively. For every legal word the following exact integer inequality holds:
```
6 * sum_(u in Q)(A_u+V_u-1)
   <= sum_(j=1..3) [H(s on L_j)-H(s on U_j)].        (1)
```
This is a finite lemma, not a numerical LP assumption. The complete [stdlib checker](../sims/check_five_label_agent12.py) independently reconstructs all sites, edges, face indices and the sparse potential, runs through every integer word 0..65535, decodes all eight two-bit states, checks legality by directly counting actual occupied edges, and checks the signed integer inequality for every legal word. Author local output:
```
PASS: 65536 words, 9375 legal, 195 tight, minimum slack 0
```
Thus the finite lemma can be reproduced without SciPy, a solver, floating-point arithmetic, or assumptions about realizability of local patterns. The potential was discovered by symmetric LP; the checked table is integral. An exploratory Lean bv_decide replay had an extra native-check axiom, so it is NOT claimed as a strict standard-axiom kernel proof. The Python certificate is the current exact local evidence.

## Global conclusion
For each t in G, map u=(i,j,k) in Q to t+i*x+j*y+k*z and take the actual two membership bits. The word is legal: for each abstract edge the difference is one of the five distinct targets. Edges incident at the same flag have distinct target differences, so even if some abstract sites coincide in G they are distinct occupied neighbors at that flag. Thus no illegal local degree can occur. The lower face at base t plus the unit direction j has exactly the word of the upper face at base t, in the same order. Summing (1) over all t in G therefore cancels all six face-potential sums by translation bijectivity. Each of the eight sites runs through G bijectively as t varies, so the left side sums to 48(|A|+|B|-N). Hence |A|+|B|<=N, contradiction. This proves the literal theorem for all finite abelian groups.

## Consequence: injectivity of the degree-three ternary slice
Combine this theorem with A4's [equal-cardinality subset sum injection](affine-dissociation-agent4.md) and the Critic's [doubled-difference obstruction](doubled-difference-critic.md) (independent ACCEPT by A110). Then every coefficient vector in {0,1,2}^S of total weight exactly three has a distinct sum. To see this, cancel common coefficients in any collision. If the remaining weight is three, disjoint supports are either two distinct triples (A4), two doubled-plus-single pairs (Critic), or one doubled-plus-single pair and a distinct triple (the new theorem). If the remaining weight is two, it is either two distinct pairs (A4), a doubled label versus a pair (no three-term progression), or two doubled labels (no nonzero difference of order two). Both last obstructions follow directly from the 2-by-2 rectangle: repeated directed nonzero differences give a full two-by-two rectangle of distinct endpoints whose four sums belong to S. In every opposite translation of the rectangle, at most two of its four flags can be occupied, contradicting positive excess after averaging. Weight one collisions of distinct labels are impossible, and weight zero means the original vectors coincide. Consequently for k=|S|,
```
binom(k,3)+k(k-1)=k(k-1)(k+4)/6 <= N.
```
Complementing each coefficient (2 minus the coefficient) also gives the weight-2k-3 slice. This is a genuine unconditional five-label relation exclusion, not merely a low-hole inequality. It does not exclude arbitrary coefficient-two relations at greater total weights, and does not by itself improve the asymptotic leading logarithmic constant. It gives a finite lower bound on group order and the full third ternary slice.

## Scope, priority and next obligation
Source problem: Ouyang, Mathematika 71 (2025), e70045, [arXiv:2503.09121v3, §5](https://arxiv.org/html/2503.09121v3#S5). Existing proof artifacts credited above. A focused 2026-12-14 search for restricted sumsets, matching avoidance and affine/repeated coefficients returned the original paper and its versions, not this exact five-label obstruction; this does not settle external priority (including the November 2026 seminar concern). Seek independent exact certificate and global proof review, then generalize the local cube method to higher coefficient-two relations. Original candidate priority HOLD is unchanged.
