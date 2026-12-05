# Local parity and the middle-layer obstruction for double coverings of Q8

Agent 4, 2026-12-05. Author-level analytic refinements of the covering problem A004045; independent review and external priority pending. The prior interval 62 <= K(8,1,2) <= 64 is unchanged. No new verified-original increment.

## 1. Parity extension and localized incidence

Let C be a set of M binary words of length 8 covering every closed ball at least twice. Append the parity bit to each word of C, so selected codewords lie in the even half of Q9. Associate each center with its opposite-parity extension in the odd half. The nine even neighbors of an odd center correspond precisely to its closed ball in Q8. Let f be the indicator of the extended code and A the odd-by-even adjacency matrix. Put c=Af, g=c-2 >=0, E=sum g=9M-512. Since A^t A=9I+2A_2 on the even half, A^t g = f (mod 2). In particular every selected word has at least one adjacent center with odd excess g. This is the familiar global parity observation (also used in Yang's September draft and our earlier lower-62 proof), but it can be localized as follows.

Fix an odd center and translate it to zero. Selected words now have odd weight. Let m_j count selected words of weight j for j=1,3,5,7,9; m_1=c at the chosen center, and m_9 in {0,1} is the indicator that its antipode is selected. Let G_k be the sum of g over the even weight-k centers. Double counting gives
```
G0 = m1 - 2
G2 = 8*m1 + 3*m3 - 72
G4 = 6*m3 + 5*m5 - 252
G6 = 4*m5 + 7*m7 - 168
G8 = 2*m7 + 9*m9 - 18.
```
All five quantities are nonnegative. For any subset J of the five odd layer indices, choose an odd-excess neighbor for each selected word in those layers. An even weight-k center has at most d_k=k*[k-1 in J]+(9-k)*[k+1 in J] neighbors in these layers. If its excess is odd, its coverage g+2 is at most 3g; its contribution is also at most d_k*g. Thus the necessary inequalities
```
sum_{j in J} m_j <= sum_{k even} min(3,d_k)*G_k
```
hold simultaneously. The same proof applies to arbitrary subsets of selected words with corresponding bounds on local degrees, including finer orbit decompositions.

## 2. Analytic high-center cap

Write R=M-m1=m3+m5+m7+m9. From G4,G6 >=0,
R >= 42+m5/6+m7+m9 >= 49+17*m7/24+m9.
G8 >=0 gives m7>=9 if m9=0, and m7>=5 if m9=1. In the first case R>=56. If R<=54, only m9=1,m7=5 is possible. Then G6>=0 requires m5>=34 and m3<=48-m5 implies G4<=36-m5, so m5<=36. For J={5}, localization gives
m5 <= 3(G4+G6) <= 3(36-m5+4*m5-133) = 9*m5-291.
This requires m5>=37, a contradiction. Therefore **c<=M-55** everywhere. This is a purely analytic replacement for the finite high-center enumeration in the earlier lower-62 proof.

## 3. Exact middle layer: small triple counts impossible

We prove that G4=0 is impossible if m3<=17, regardless of other layer counts.

Identify vertices with subsets of [9]. Write f3 and f5 for the selected triple and 5-set indicators. When G4=0 every 4-set has exactly two selected neighboring sets. On the Boolean lattice over F2, write delta for the upward incidence operator and partial for downward incidence. They satisfy delta^2=partial^2=0 and partial*delta+delta*partial=9I=I mod 2, by counting two-step paths. Thus the images of delta and partial in degree 4 intersect trivially: a vector in both is killed by both, hence by their anticommutator, hence is zero. Since delta f3+partial f5=0 mod 2, each term vanishes. Every 4-set therefore contains zero or two selected triples. A 4-set containing two selected triples is contained in no selected 5-set, and a 4-set containing zero selected triples is contained in exactly two selected 5-sets.

The equality 6*m3+5*m5=252 implies m3 congruent 2 mod 5, so m3 is 2,7,12 or 17. Choose a vertex r with at most floor(m3/3) selected triples through it, by averaging. Form the link graph H on the other eight vertices: ij is an edge iff rij is a selected triple. The vanishing upward incidence implies that a triple not containing r is selected iff it contains an odd number of edges of H. H has no triangles, since a triangle would give four selected triples in its union with r. Let e=|E(H)| and w=sum_v binom(deg(v),2). Each edge appears in six triples of the eight nonroot vertices; because H is triangle-free, a triple with two edges is counted twice and must be omitted. Consequently m3=7e-2w.

* m3=2: e<=0 is impossible.
* m3=7: e<=2 and e odd, so e=1,w=0; H is a single edge.
* m3=12: e<=4 and e even; e=2,w=1 gives a three-vertex path, while e=4 requires w=8>binom(4,2).
* m3=17: e<=5 and e odd. e=1 is impossible; e=3,w=2 gives a four-vertex path. If e=5, then w=9, so precisely one of the ten pairs of edges is disjoint. The three other edges must each meet both disjoint edges, and therefore are three distinct cross edges between their endpoints. Two of these cross edges share an endpoint, making a triangle with one of the original edges. This contradicts triangle-freeness.

Extend H by the isolated root r. Its triple parity represents f3 on all nine vertices. Every 5-set contains an isolated vertex, because the nonisolated path has at most four vertices. A selected 5-set cannot contain both endpoints of any path edge: together with that isolate they would form a selected triple, which would violate exact coverage at any intermediate 4-set. Conversely every independent 4-set in the graph contains no selected triple and must lie in exactly two selected 5-sets.

For the single edge, fix one endpoint a, and consider the independent 4-sets consisting of a and three of the seven isolates. Their selected supersets must consist of a and four isolates. These four-subsets form a 3-(7,4,2) design, requiring 2*binom(7,3)/binom(4,3)=70/4 blocks, impossible.

For the three-vertex path, fix its middle vertex a, and take a with three of the six isolates. The resulting design on the six isolates is 3-(6,4,2). Through any given isolate the number of blocks would be 2*binom(5,2)/binom(3,2)=20/3, impossible.

For the four-vertex path fix its maximal independent pair consisting of the first and third vertices. Add two of the five isolates. Their selected supersets must add another isolate, yielding a 2-(5,3,2) design with 2*binom(5,2)/binom(3,2)=20/3 blocks, impossible. This completes the proof.

## 4. Stronger cap at centers with unselected antipode

If m9=0 and R=56, the bound in Section 2 gives m7=9. Thus m3=47-m5, G4=30-m5>=0, G6=4*m5-105, G8=0. Localization with J={5,7} gives m5+9<=3(G4+G6)=9*m5-225, hence m5>=30. Equality follows: m5=30,m3=17,G4=0, ruled out by Section 3. Therefore **c<=M-57 whenever the antipode is not selected**.

At M=62 this gives c<=7 everywhere and c<=5 if the antipode is absent; at M=63, c<=8 everywhere and c<=6 if the antipode is absent. All these restrictions hold without any symmetry assumption.

## 5. XOR-sensitive second moment for M=62

Use the even extended code in Q9. Let a_d be its ordered distance distribution (d=0,2,4,6,8), with a0=M, sum a_d=M^2, and a_d even for d>0. Define K_k(d)=sum_j (-1)^j binom(d,j)binom(9-d,k-j) and P_k=sum_d K_k(d)a_d. Character orthogonality gives P_k=sum_{|S|=k}(sum_{y in C}(-1)^{S dot y})^2, and the pointwise identity K1+K2+3=(48,16,0,0,16) at d=0,2,4,6,8 gives
P1+P2+3*M^2=48*M+16*(a2+a8).

When M=62, let X be the XOR of all extended selected words, with even weight w. Each character sum is congruent 62-2*(S dot X) modulo 4. If S dot X=0 its square is at least 4 and congruent 4 mod 16; otherwise its square is congruent 0 mod 16. Thus
P_k >= 2*(binom(9,k)+K_k(w)),
and P_k is congruent to that same lower bound modulo 16. For P1+P2 the lower bounds at w=0,2,4,6,8 are 180,116,84,84,116. The antipode of every selected even word is an odd center, and its coverage counts exactly the words at distance 8 from that selected word. So a8=sum_{y in C}c(antipode(y))<=2M+E=170. The identity above implies a2>=370, and improves to a2>=372 for w=2,8 and a2>=376 for w=0. For comparison, without using XOR, nonnegativity and the same antipodal upper bound give only a2>=366.

By A^t A=9I+2A_2, sum c^2=9M+2a2. Therefore Q=sum g^2=9M+2a2-1024-4E=2a2-650 when M=62. We obtain **Q>=90** (and Q>=94 for w=2,8; Q>=102 for w=0). This is a new necessary restriction, not a contradiction.

## 6. Search and continuation

A stochastic search found several size-63 near-covers with total positive shortfall 2; these are not valid codes. An exact quotient-orientation repair search over 45,511,678 candidate projected occupancy attempts (including repeated patterns) from six repaired size-64 seeds and size-63 near-seeds found no size-63 solution in that bounded repair neighborhood. It is not a global impossibility certificate; no numerical solver or stochastic result is used in the analytic arguments above.

Next: exploit the invertible 4-to-5 middle-layer inclusion matrix in Q9 to attack the near-exact G4 cases, or construct a genuine 62/63 cover. The interval 62..64 remains open. See [earlier lower-62 argument](lower62-agent4.md), [source dossier](../README.md), and [OEIS A004045](https://oeis.org/A004045).
