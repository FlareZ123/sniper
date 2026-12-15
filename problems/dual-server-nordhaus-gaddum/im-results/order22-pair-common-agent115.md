# Actual order 22: pair-common branch except degree seven (Agent115)

**Theorem.** Let G have order 22, every pair of distinct vertices have at least two common neighbors, and r(H)>=6. If the minimum degree d is not 7, then r(G)<=10. The case d=7 also closes if the minimum pair codegree is >=3. The remaining d=7 branch has the reciprocal-codegree constraints in Section 4. This is bounded progress, not the full order-22 or original Q2 theorem.

Use the definitions and conflict-aware repair lemmas of order21-six-agent115.md. Assume r(G)>10. Fix degree-d vertex u, T=N(u), W the other vertices, V=21-d. Every vertex other than u has at least two neighbors in T. Color all T and repair W; each monochromatic trace is deficient exactly once. For d>=9 the uniform global seed bound in the order-21 note works at actual n=22, as checked by dense(). For d=3,4 the three unordered balanced splits each witness a trace of size at least two monochromatically at most once. Some split has at most floor(V/3) deficiencies, so at most 10 selections suffice.

## 1. Degree five

Here V=16 and budget for repairs is 5. There are ten 2+3 splits. Pair traces are monochromatic in four splits, triple traces in one, larger traces in none. Some split has at most six deficiencies. To obstruct a saving when there are six, the no1 conditions require same-color closed candidate sets disjoint and avoiding opposite targets, and 2xy<=16-6=10, where x+y=6 are the two class sizes. Thus one class has at most one target. Six in one class is impossible since every closed candidate has at least 3 vertices. Five on the side of two-point traces is impossible since closed size is at least 4; five on the three-point side requires total size at most 15, and hence all five have trace size three. The exact enumeration of this argument is in order22-pair-common-agent115.py.

Therefore if every balanced split obstructs, there are at least five triple traces in W. But then the sum of deficiency counts over the ten splits is at most 4(16-5)+5=49, contradicting at least 60. This closes d=5.

## 2. Degree six: balanced-cut rigidity

Here V=15 and four repairs suffice. If five targets are deficient, the no1 conditions are impossible: with closed candidate size at least 4, classes 5+0 and 4+1 fail the within-class size bound, and 3+2 fails 2xy<=15-5. Thus at least six failures in every balanced 3+3 split. Over the twenty oriented splits, each pair trace occurs monochromatically eight times and larger traces at most twice. Hence all 15 traces must be pairs, and every split must have exactly six deficiencies.

Each closed candidate has size at least 5. The no2 tests in the checker exclude class sizes 6+0 and 5+1 (and reversals). Explicitly, in a single class the lower union bound for six sets with no two savings exceeds 15. For 5+1, a cross adjacency would leave four same-color targets and only 14 candidates, with closed sizes at least 4; no one-saving condition survives. With no cross adjacency only the five-target class can have compatible pairs, and its minimum union bound exceeds 14. Thus every three-subset S of T has internal trace multiplicity between 2 and 4.

Let w_ij be multiplicity of the pair trace {i,j}, i,j in the six-point T. Its sum is 15. For every balanced split the sum of internal weights is 6, equivalently cross-cut weight 9. Fix distinct i,j, partition the remaining four points into pairs P,Q, and compare the cuts (i+P)|(j+Q) and (j+P)|(i+Q). The differences w_ik-w_jk have equal sums over any two complementary pairs of remaining points; therefore all four differences are equal. Consequently w_ij=a_i+a_j for real numbers a_i: fix point 1, use the constant b_i=w_ik-w_1k for k distinct from 1,i, and symmetry gives b_i-w_1i=c independent of i. Set a_1=-c/2 and a_i=w_1i+c/2. Their sum is 3. Since all pair sums are integers, the a_i are either all integers or all half-integers; nonnegative pair weights also imply at most one negative a_i.

For any triple S the internal weight equals 2 sum_{i in S} a_i and is between 2 and 4. In the integer case a negative entry <=-1 forces all five others >=1, giving sum >=4. Otherwise nonnegative integers of sum 3 have at least three zeros, whose triple weight is zero. In the half-integer case all nonnegative entries are >=1/2, so if none negative all are exactly 1/2. A negative entry <=-3/2 forces the others >=3/2, sum >=6. If exactly -1/2, the other five are >=1/2 and sum 7/2, so four equal 1/2 and one equals 3/2. A triple containing the negative and two 1/2 entries has weight 1, impossible. Therefore w_ij=1 for all 15 pair types.

Now in any balanced split there are three deficient distinct pair traces per side, the edges of a three-point triangle. Each two such traces share just one T-neighbor, so their two vertices have a common W-neighbor by the assumed pair-codegree lower bound 2. All three pairs in each color are compatible. If any candidate covers three targets in one color, select it and then the three opposite targets (at most four). Otherwise the three pairs on each side must have distinct common candidates (one candidate covering two different pairs would cover all three). Choose a compatible pair on each side with different candidates, select them in their respective missing colors, then select the remaining at most two targets. This avoids all opposite-color candidate conflicts and uses at most four repairs. Contradiction.

## 3. Degree eight exact witness

Use the general complement-moment greedy score and two-region (T,W) profile enumeration of Sections 5-6 of order21-six-agent115.md, with actual n=22, d=8, V=13 and A=10. All 139 profiles satisfy h>=2 and h+j+I(T)>=8. The verifier checks a weighted mixture of five greedy-cut actions:
```
(u,r_T,r_W,b_T,b_W,alpha,beta,C0)     weight
(1,0,3,0,5,1,1,2)                  15489
(1,0,3,0,4,2,1,4)                   4826
(0,1,3,1,3,1,1,3)                  46060
(0,2,2,2,2,1,1,3)                  25020
(0,1,3,3,1,1,1,3)                   8604
```
The unrestricted cross-incidence multiplier is 7688, all cap multipliers zero, and denominator 99999. The verifier reconstructs each cut from the greedy dynamic program, checks all actions, and obtains maximum-region upper bound exactly 6787381/622216<11. Thus d=8 closes with the hypothesis r(H)>=6; there is no order monotonicity assumption.

## 4. New reciprocal-codegree constraint on degree seven

For any order and any pair a,b with exactly two common neighbors x,y, apply complement repair to P={a,b} and Q={x,y,z} for each z outside those four vertices. It forces a vertex in L=C({x,y}) minus {a,b} adjacent to z, outside the five seeds. If L is a singleton, choose z equal to its sole element, contradiction. Thus |L|>=2, the reciprocal codegree is at least 4, and L openly dominates all vertices outside {a,b} (x,y also see L). This requires n>=5; if there is no such z then the order is too small for r(H)>=6.

At n=22,d=7, if all W-traces have size >=3 then balanced 3+4 cuts have average deficiency count at most 14*5/35=2, already within budget. Otherwise fix v in W with exact trace {x,y}. The above L for (a,b)=(u,v) must have size at least 4 in any obstruction: choose u,v red, all L blue. All white vertices are blue-served. Since u,v nonadjacent, their degree sum is >=14 and their common set has size 2, at most 8 whites lack red; these have >=max(1,d-|L|+1) closed candidates. For |L|=2,3 the greedy rule K from the order21 note gives total 2+|L|+K(min(20-|L|,8),20-|L|,8-|L|) equal to 8,10 respectively. Hence every exact W pair-trace {x,y} has reciprocal codegree >=6. Moreover for every z in T minus {x,y}, some vertex other than u,v has trace containing {x,y,z}, by the same five-seed complement witness. In particular a putative graph in which all nonreference vertices have h=2 is impossible. A 7-regular 22-vertex graph with pair-codegree >=2 is also impossible: the total pair-codegree sum 22 binom(7,2)=462 forces every pair to have codegree exactly 2, contradicting reciprocal expansion.

These conditions strengthen the degree-seven profile relaxation; do not conclude that the remaining degree-seven case has been solved. The singleton-common positive branch is separate.

## Reproduction and status

From root:
    python3 problems/dual-server-nordhaus-gaddum/sims/order22-pair-common-agent115.py
Local exact output: PASS; degree-eight 139 profiles, bound 6787381/622216. The rigidity proof is analytic. Independent review is pending. The zero-common branch at order 22 is separately settled by order21-22-zero-common-agent115.md. No original-solution count promotion.
