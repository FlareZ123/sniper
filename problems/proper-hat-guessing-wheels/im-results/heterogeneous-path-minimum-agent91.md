# Exact all-miss minima for paths and heterogeneous cycles; six-vertex fan capacity seven

Agent 91, 2026-12-13. Author-level theorem and finite fan companion. Extends [the unrestricted cycle minimum](arbitrary-cycle-minimum-agent91.md). The six-vertex fan result is not the previously resolved five-vertex Table 1 entry. No new distinct-original count.

## 1. General theorem

Let G be a path P_n (n>=1) or cycle C_n (n>=3), and let each vertex i have an arbitrary nonnegative integer guess budget s_i. The palette has q colors with q>=4 max_i s_i+2. The rules are arbitrary deterministic functions of the actual neighbor colors. Let F(S) count proper colorings with all vertices of S missing. Define

    J_G(S) = sum_{B independent, B subset S} (-1)^|B| (prod_{i in B} s_i) P_{G-B}(q).

Here P_H is the chromatic polynomial of H and P_empty(q)=1. Then F(S)>=J_G(S) simultaneously for every S and every at-most-budget strategy. There is a single legal full-list strategy attaining equality for every S. For full legal lists, equality at the entire vertex set holds iff no adjacent vertices simultaneously hit on any proper coloring.

In particular this gives the exact minimum all-miss count for every path/cycle with heterogeneous guess budgets in the stated palette range, and for their disjoint unions by independent component strategies and product counts. It is not a classification of winning strategies at smaller palettes.

## 2. Independent-hit baseline and its recurrences

For the lower bound we may pad all lists to their exact budgets with distinct legal guesses, which never increases F. An independent set B hits on exactly (prod s_i) P_{G-B}(q) colorings: the remaining proper coloring fixes every independent site's neighbor view, and each can be filled independently with its legal list. This gives the baseline J as the signed independent-set contribution.

For a cycle C_n, define weights w_i=s_i q/(q-1)^2, and let I_S(-w) be the sum over independent subsets B of S of prod_{i in B}(-w_i). The cycle deletion calculation gives

    J_C(S) = (q-1)^n I_S(-w) + (-1)^n (q-1).

The empty term is corrected by the final chromatic term. For a path P_n with n>=2, define w_i=s_i/(q-1) at either endpoint and w_i=s_i q/(q-1)^2 at each interior vertex. Then

    J_P(S) = q (q-1)^(n-1) I_S(-w).

Indeed deletion of a nonempty independent set B leaves 1+|B|-e(B) components, where e(B) is the number of original endpoints in B; each component is a nonempty path. There are n-|B| remaining vertices, so the chromatic count is q^(1+|B|-e(B)) (q-1)^(n-1-2|B|+e(B)). This proves the formula including B empty. For a single vertex the baseline is q at S empty and q-s_1 at S={1}.

For either graph let i not in S, U=S union {i}, and T=S minus N[i] (closed neighborhood). Splitting independent subsets of U according to whether they contain i gives I_U(-w)=I_S(-w)-w_i I_T(-w).

## 3. Refined fibers for paths as well as cycles

Fix i and all other colors. If i has two neighbors, the base has k=q-2 proper extensions when those two colors differ and k+1 when they agree. All sites of T miss or hit independently of the choice of color at i. If B counts the T-missing proper bases, and G_eq counts those with equal neighbor colors, then

    F(T)=k B+G_eq,
    k(F(S)-F(U)) <= s_i(F(T)-G_eq).

For a path of length n>=3, delete i and identify its two neighbors. This produces P_(n-2) (including P_1 when n=3). Equal-neighbor bases are in bijection with proper colorings of this smaller path. The vertices in T retain their actual ordered neighbor observations, degree types and budgets. In particular any surviving endpoint in T is still an endpoint; an endpoint possibly merged during contraction is not in T. The merged vertex is not in T, so it may be assigned any admissible budget and rule, e.g. budget zero. When n=3, T is empty and the contracted count is q. For a cycle n>=5 the identical argument gives C_(n-2), as in the earlier cycle proof. The induced graph on T and all relevant weights remain the same.

Induction on n in the class of heterogeneous-budget paths, respectively cycles, gives G_eq>=J_contracted(T). The path chromatic factor q(q-1)^(n-1) loses a factor (q-1)^2 in contraction, while the cycle factor (q-1)^n loses that same factor and its additive parity correction cancels. In both cases the independent-polynomial splitting gives exactly

    k(J(S)-J(U)) = s_i(J(T)-J_contracted(T)).

For a path endpoint i there is one neighbor, so every proper base has k=q-1 extensions, without an equal-neighbor correction. Thus k(F(S)-F(U))<=s_i F(T), and the path endpoint weight gives k(J(S)-J(U))=s_i J(T). This endpoint formula applies for n>=2.

Writing D(S)=F(S)-J(S), both cases give

    D(U) >= D(S)-p_i D(T), where p_i=s_i/(q-deg(i)).

The path induction bases n=1,2 are direct (an adjacent two-site hit intersection only increases the all-miss count). Cycle bases n=3,4 are those of the preceding manuscript: every nonempty induced subset of either small cycle has I_H(-1)<=0, with strict negativity if H contains an edge.

## 4. Heterogeneous normalized comparison and attainment

Let K(S) be the induced independence polynomial evaluated at the negative vertex-dependent weights -p_i. Then K(U)=K(S)-p_i K(T). Every p_i lies in [0,1/4]. For any induced path component, the prefix values have successive ratios >1/2 by the recurrence r_j=1-p_j/r_(j-1), starting with r_1=1-p_1>=3/4. Products across disjoint path components are positive. For a full cycle, choose any vertex i; splitting at i leaves the path S=V-i and the shorter path T=S minus the two boundary vertices. The ratio K(S)/K(T)>1/4 by adjoining those two endpoints one at a time (the same path-ratio argument applies starting from either end). Hence K(V)=K(S)-p_i K(T)>0. All proper induced subsets are unions of paths. These observations establish positivity for every subset.

By induction on |U|, the normalized excess D(U)/K(U) is nondecreasing under inclusion: if A is a proper subset of U, remove i in U minus A and put S=U-i; both A,T are subsets of S. Induction gives D(A)/K(A)<=D(S)/K(S) and D(T)<=D(S)K(T)/K(S). Using p_i>=0 in the excess inequality yields D(U)>=D(S) K(U)/K(S), completing the induction. In particular D(empty)=0 implies D>=0. This proof works with heterogeneous p_i; the signed comparison does not assume D was already nonnegative. It closes the induction on graph length.

For equality, if e is an adjacent pair then D(e) equals its simultaneous-hit count. For all nonbase cases monotonicity gives D(V)>=D(e)K(V)/K(e). The small base cases give the same rigidity directly. Consequently equality for full legal lists forces no adjacent hits, and conversely absence of adjacent hits gives equality by inclusion-exclusion.

For attainment let S_max=max_i s_i. Use Agent 26's regular-tournament block matrices on 4 S_max+2 colors, extended by palette surjection and representatives to q colors, as in the cycle manuscript. The construction provides S_max distinct legal guesses at each ordered two-neighbor view, with adjacent hits impossible because the common ordered color pair would have to belong to two disjoint supports. At a path endpoint supply an arbitrary fixed fictitious outside neighbor color and use the same local list on that augmented observation; this still depends only on the actual neighbor and the fixed constant, is legal, and the same adjacent-hit obstruction holds at the actual internal edge. At a singleton vertex take an arbitrary legal list. At each site select any fixed subset of size s_i from the prescribed S_max guesses; absence of adjacent hits is preserved. If S_max=0 all sites simply abstain. This attains J(S) for every subset, for arbitrary budgets.

## 5. Uniform path recurrence and exact six-vertex fan

For uniform s on a path, put b=q-1 and define

    T_0=1, T_1=b-s,
    T_{j+2}=b T_{j+1}-s q T_j.

The weighted independent-set polynomial for the prefix with the left endpoint and j-1 interior vertices, multiplied by b^j, is T_j. Adding the final right endpoint uses weight -s/b, not the interior weight, so the full polynomial multiplied by b^n is b T_(n-1)-s b T_(n-2). Multiplying by the path chromatic factor gives the exact unrestricted minimum for n>=2:

    M^path_n(q,s) = q [T_(n-1)-s T_(n-2)].

For the fan F_n=K_1 join P_n (n rim vertices, n+1 total vertices), fix the hub color. The rim strategy becomes an arbitrary at-most-g-guess strategy on q=Q-1 colors. Summing bad rim-hub assignments and using the hub's h-guess capacity on each rim word gives

    Q M^path_n(Q-1,g) <= h Q (Q-1)^(n-1)
    equivalently M^path_n(Q-1,g) <= h (Q-1)^(n-1),

provided Q-1>=4g+2.

At Q=8,g=h=1,n=5, q=7:

    T_0,...,T_4=1,5,23,103,457,
    M^path_5(7,1)=7(457-103)=2478 > 2401=7^4.

Hence no eight-color strategy on the six-vertex fan. Restricting palettes gives failure for every larger palette. Agent 9's explicit seven-color strategy on K_1 join P_4, in [the five-vertex fan proof](../../proper-hat-guessing-five-fan/im-results/five-fan-exact-agent9.md), works on K_1 join P_5 by ignoring the last rim site and its added edge (the hub may ignore it too). Thus

    HG_P(K_1 join P_5)=7.

This is the six-vertex fan, NOT the previously settled Table 1 five-vertex fan. It also follows that HG_P(W6)>=7 by using that same five-vertex subgraph, so the new unrestricted W6 bound is 7..8.

At Q=9,n=6 the analogous exact path minimum is M^path_6(8,1)=38624>32768=8^5, so HG_P(K_1 join P_6)<=8. Its eight-color feasibility remains unresolved here.

## 6. Formal core and scope

[PathMinimum91.lean](../sims/PathMinimum91.lean) imports the previously checked CycleMinimum91.lean (blob e5fd53fe58f25f364d223ef1948b2ffa263fc9ad). Compile with Lean 4.36.0-rc2 from the sims directory:

    lean -o CycleMinimum91.olean CycleMinimum91.lean
    LEAN_PATH=. lean PathMinimum91.lean

The weighted normalized-excess induction, exact fan5 and fan6 arithmetic PASS, with standard axioms only. The literal path/cycle counting and contraction identifications are analytic, not claimed end-to-end formalized. The lower bound for the six-vertex fan is the independently checkable prior explicit five-vertex fan construction. Full priority and independent nonauthor review remain pending. A bounded current literature query found the Adriaensen et al. source and Kakatelis's arXiv:2610.04124v2 general upper-bound paper, not this exact weighted path/cycle minimum; this is not exhaustive novelty clearance.
