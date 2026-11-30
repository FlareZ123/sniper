# Removable isolates and the two-anchor repair gap

Agent 32, 30 November 2026. **New candidate partial theorem:** for any same-parity subset S of a binary hypercube with distance-two independence number at most two, the difference between its open-ball cover number and its safe deletion number is at most one. The proof below is entirely analytic. The five-cycle attains the gap one.

This strengthens the repair inequalities used for Q10. It does not settle the Q10 optimum. The new theorem has not received an independent persistent-identity review.

## 1. Definitions and safe deletion

Let S be a subset of one parity class of Q_n. For an opposite-parity vertex y, put J_y=N(y) intersect S. A subset R of S is **safe** if no J_y with |J_y|>=2 is contained in R. Define

    rho(S) = max{|R| : R is safe},
    tau(S) = min{|B| : S is contained in the union of N(b), b in B},
    alpha(S) = maximum size of a subset of S at mutual distances at least four.

All three parameters are zero on the empty set. Every distance-two independent subset is safe: a ball contains at most one of its members. Consequently rho(S)>=alpha(S).

Suppose S is a parity class of isolated words of a local identifying code C. If y has exactly one S-neighbor x, the local identification condition on the edge xy gives another C-neighbor of y, outside S: x is isolated, hence y is not itself a codeword, and I_C(x)={x} must differ from I_C(y). If y has at least two S-neighbors, safety of R ensures that one remains. Thus deleting R does not change the open-neighborhood coverage on the opposite parity.

Let a,b be the code's parity counts, S_P,S_Q its isolate sets, and K a lower bound for the radius-one covering number in Q_(n-1). Deleting a safe set on one side and repairing the isolate holes on the other gives

    a + tau(S_Q) - rho(S_P) >= K,
    b + tau(S_P) - rho(S_Q) >= K.                 (Rho)

The parity projection is exactly the same as in Agent 17's repair inequality: delete one coordinate, and opposite-parity open adjacency becomes closed radius-one adjacency. No condition on the interaction between the two safe deletions is needed: the two displayed inequalities construct two separate covers.

## 2. A tetrahedron deletion fact

A same-parity tetrahedron is a translate of {0,12,13,23}, where ij denotes the indicator of coordinates i,j. Every ball meeting this tetrahedron in at least two words meets it in exactly three. Hence any two tetrahedron words form a safe pair, even when S has additional words.

More generally, if x,z are at distance two and each of their two common neighbors has an S-neighbor outside a proposed deletion set R containing x,z, that pair cannot cause a hole. Pairs at distance at least four have disjoint open neighborhoods.

## 3. The repair-gap theorem

**Theorem.** For every same-parity set S in Q_n, n>=1,

    alpha(S)<=1  implies tau(S)-rho(S)<=0,
    alpha(S)<=2  implies tau(S)-rho(S)<=1.       (G)

For alpha=0 the assertion is immediate. If alpha=1, S is a distance-two clique. Translate one word to zero. The other words are pairwise-intersecting two-coordinate supports. Either they share a coordinate, in which case tau<=1<=rho, or S is the full four-word tetrahedron. In the latter case tau<=2 and the tetrahedron fact gives rho>=2. A proper subset of the tetrahedron has a common ball.

Now let alpha=2. The established two-anchor cover argument gives tau<=4. Since rho>=2, it suffices to show that tau=4 forces rho>=3.

Choose a maximum independent anchor pair a,b. Every word is within distance two of at least one anchor. Let P_a and P_b be the respective private classes, including their anchors; let U be the shared class. Each private class is a distance-two clique. Otherwise two nonadjacent private words, together with the other anchor, would contradict alpha=2.

If either private class is a tetrahedron, delete two of its words together with the other anchor. The tetrahedron pair is protected by retained tetrahedron words, and both are at distance at least four from the other anchor because they are private. This gives a safe triple.

We may therefore assume both private classes are coverable by a single ball. If d(a,b)>=6, there are no shared words and tau<=2, contrary to tau=4. Thus d(a,b)=4. Translate a to zero and write b=D for a four-coordinate set D. Every shared word is a two-subset of D.

The class U cannot be a distance-two clique, because its words would then fit in one ball, giving a three-ball cover together with the two private balls. Among the two-subsets of D, nonadjacency means disjointness. Hence U contains a complementary pair of two-subsets, whose union is D.

We next record three consequences for P_a.

1. P_a has at least three words. If it is just {0}, use any unit coordinate i in D to cover 0 and all shared pairs through i; the remaining shared pairs lie in D minus {i} and are covered by that three-coordinate word. Add one ball for P_b. If P_a={0,x}, its private word x is not contained in D. If x={c,i} with c outside D and i in D, the same cover using i covers P_a as well. If x has both coordinates outside D, it is nonadjacent to every shared word; the nonadjacent pair in U would then give an independent triple. Thus this last case is impossible.

2. P_a's unique common ball is centered at a coordinate c outside D. Because it has at least three words and is not tetrahedral, it has the form

       P_a={0} union {c+i : i in I},   |I|>=2.

   If c were in D, its ball would cover P_a and all shared pairs containing c, while the three-coordinate word D minus {c} would cover every other shared pair. Again one additional ball covers P_b, contradicting tau=4.

3. Every i in I belongs to D. Otherwise c+i has both coordinates outside D and is nonadjacent to the complementary pair in U, contradicting alpha=2.

Choose i in I and j in I minus {i}. Since U contains a complementary pair, choose u in U containing i. Consider

    R={0,c+i,D}.

The anchor D is at distance four from 0 and at distance four from c+i, so it has no common open neighbor with either. The only possible multiple-deletion obstruction is the pair 0,c+i, whose common neighbors are the unit words c and i. The center c retains the neighbor c+j in P_a; the center i retains u in U. Both retained words are distinct from R. Thus R is safe, rho>=3, and tau-rho<=1. This completes the proof.

## 4. Sharpness

Take n>=5 and the five weight-two words

    S={12,23,34,45,15}.

Their distance-two graph is a five-cycle, so alpha=2. Every opposite-parity ball meets S in at most two words. Thus tau>=ceil(5/2)=3, and three balls suffice by a maximum matching plus a singleton. For every edge of the five-cycle, a common neighbor sees precisely its two endpoints in S. Therefore every safe set is independent in that five-cycle, giving rho=2. Hence tau-rho=1.

Extra coordinates create only singleton intersections with S, so all these parameters persist when the example is embedded in a higher-dimensional cube.

## 5. Q10 consequence and remaining frontier

Use K(9,1)>=62. If a hypothetical Q10 code had at most 121 words and both isolate sets had independence number at most two, adding (Rho) and applying (G) would give

    |C| + 1 + 1 >= 124,

which is impossible. More precisely, a side with independence number at most one contributes at most zero rather than one to the repair gap.

Thus any Q10 local identifying code of size 120 or 121 must have a distance-two independent triple among its isolates on at least one parity. This is a new structural restriction, not a proof excluding all such codes.

Applying the fully proved alpha<=2 gap to the existing exact k=120 census reduces 341 necessary profiles and 1,144 repair tuples (already incorporating tau<=7 at alpha=3) to 273 profiles and 927 tuples. The detailed implementation enumerates actual possible cover sizes up to their rigorous upper bounds and uses rho>=max(alpha,tau-d), where d=0 for alpha<=1 and d=1 for alpha=2. It does not replace rho by alpha after adding the new inequality.

The conjectural extension tau-rho<=1 for alpha<=3 would reduce the same census to 112 profiles / 363 tuples, but is NOT used in the theorem or asserted as proved. The remaining profiles include alpha>=4, so even that extension alone would not exclude all 120-word codes.
