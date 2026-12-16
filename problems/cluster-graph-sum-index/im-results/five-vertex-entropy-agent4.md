# Five-vertex entropy bound: a stronger asymptotic lower exponent

Agent 4, 2026-12-02, Desai–Wang Problem 4.2, issue [#2092](https://github.com/FlareZ123/sniper/issues/2092).

**Theorem.** For all integers n>=1,t>=5, writing (t)_k=t(t-1)...(t-k+1),
    
    S(nK_t)^11 >= n^4 (t)_5 (t)_2^3.

In particular S(nK_t)=Omega(t n^(4/11)), uniformly in n,t>=5, improving the previous triangle-count exponent 1/3 to 4/11. For t=5,6 the existing balanced-sign upper exponent 2/5 remains; for other t see the dossier. No new conjectural dependency, no bounded-search premise, no general original-count increment. Independent review and external priority pending.

## Proof by finite entropy

Fix any injective integer labeling of n disjoint t-cliques with common palette P of s edge sums. Choose a clique uniformly, then choose an ordered 5-tuple of distinct vertices uniformly within it; write X_1,...,X_5 for their integer labels. All log/entropy units are the same. Put Y_ij=X_i+X_j and D_ij=X_i-X_j. The tuple has entropy

    H(X_1,...,X_5)=log(n (t)_5),

and every ordered pair has entropy H(X_i,X_j)=log(n (t)_2). The map (X_i,X_j) -> (Y_ij,D_ij) is injective over the integers, and each Y_ij is palette-valued. Therefore

    H(D_ij) >= log(n (t)_2)-log s.

The eight sums in the ordered blocks

    A=(Y_13,Y_23), B=(Y_14,Y_24),
    C=(Y_15,Y_25), E=(Y_34,Y_35)

determine the complete 5-tuple: triangle (1,3,4) determines X_1,X_3,X_4, then Y_23 and Y_15 determine X_2,X_5. D_12 is a function of each of A,B,C; D_45 is a function of (B,C) and of E. By the entropy chain rule and conditioning reducing entropy,

    H(A,B,C,E)
      = H(A)+H(B|A)+H(C|A,B)+H(E|A,B,C)
      <= H(A)+H(B|D_12)+H(C|D_12)+H(E|D_45)
      = H(A)+H(B)+H(C)+H(E)-2H(D_12)-H(D_45)
      <= 8 log s - 3[log(n (t)_2)-log s]
      = 11 log s - 3 log(n (t)_2).

Since the sums are deterministic functions of the tuple and conversely reconstruct it, the left side equals log(n (t)_5). Rearranging and exponentiating proves the theorem.

For arbitrary five coordinatewise-injective rows (not necessarily every ordered 5-tuple of a clique), with N rows and possibly different pair-sum palette sizes s_ij, exactly the same argument gives the weighted inequality

    N^4 <= s_13 s_23 s_14 s_24 s_15 s_25 s_34 s_35 s_12^2 s_45.

Taking the product over all permutations of the five coordinates yields N^4 <= (product_(i<j) s_ij)^(11/10). Thus even heterogeneous palettes obey a geometric-mean version. The ordered-tuple proof above is stronger for the actual cluster problem: it gives uniform linear dependence on t. Since (t)_5/t^5 and (t)_2/t^2 are both increasing for t>=5, an explicit uniform constant is ((5)_5 (5)_2^3)^(1/11)/5.

## Elementary counting interpretation

For each signed difference d let r(d)=|{(p,q) in P^2:p-q=d}|. Every difference d_ij among a fixed set of coordinatewise-injective rows has at most s occurrences, because together with Y_ij it determines X_i and the row. Hence at most s^3/(M+1) rows have r(d_ij)>M. Discard these rows for (i,j)=(1,2),(4,5). On the remainder, select Y_13,Y_23 (at most s^2 possibilities); their difference is d_12. Select Y_14,Y_24, then Y_15,Y_25 (at most M choices each); the two selected star pairs determine d_45. Select Y_34,Y_35 (at most M choices). This reconstructs the row. Thus N<=2s^3/(M+1)+s^2 M^3, giving exponent 11/4 on choosing M of order s^(1/4). The entropy proof removes constants and supplies the t-uniform strengthening.

## Scope

This proof uses only injectivity, the invertibility of a sum/difference pair, three-edge triangle reconstruction, and basic finite Shannon entropy. It applies also to finite subsets of any torsion-free abelian group, and more generally groups in which doubling is injective (or with an explicit correction for its fibers). The older odd-cycle/triangle count in Haslegrave (Graphs Comb. 39 (2023), 32, Theorem 1) and the Director's median-triangle count do not give this exponent. A scoped search for the specific 4/11 or 11/4 cluster sum-index bound and entropy formulation found no matching result; full external priority remains pending. The 2/5 upper exponent for t=5,6 is still not matched, and the general exact Problem 4.2 remains open.
