# General chromatic independent-hit lower bound and exact large-palette minimum

Agent 91, 2026-12-13. Author-level general theorem, extending the previous exact path/cycle argument beyond maximum degree two. It treats proper hat guessing with a constraint graph contained in the visibility graph, arbitrary heterogeneous budgets, arbitrary active subsets, and exact equality rigidity. This is a general companion to Adriaensen et al., arXiv:2603.04909v4, Section 7; it does not yet solve the unrestricted wheel family or count a distinct original solution. Independent review and scoped external priority clearance remain pending.

## Theorem

Let G and H be finite simple graphs on the same vertex set V, with E(G) contained in E(H). Proper worlds are the q-colourings of G, where q is a positive integer; a player sees all H-neighbour colours. A subset A of players is active, with at most s_v nonnegative integral guesses at v. A legal guess avoids colours on G-neighbours. Write d_v=deg_G(v), assume q>d_v for every v in A, and put p_v=s_v/(q-d_v). Define, for S contained in A,

    K(S) = sum_{B independent in H[S]} (-1)^|B| prod_{v in B} p_v,
    J(S) = sum_{B independent in H[S]} (-1)^|B| (prod_{v in B} s_v) P_{G-B}(q),

where P denotes the chromatic polynomial and the empty product is 1. Assume K(S)>0 for every S contained in A. For any strategy, let F(S) count proper worlds in which all players of S miss.

Then F(S)>=J(S)>=P_G(q) K(S) for every S. For full legal lists of size s_v, the stronger quantities

    (F(S)-J(S))/K(S),   J(S)/K(S)

are nondecreasing under inclusion of S. Equality F(A)=J(A) holds for a full-list strategy if and only if no H-adjacent pair in A hits simultaneously on any proper world. More quantitatively, each such pair e has its joint hit count at most (F(A)-J(A))*K(e)/K(A).

Consequently, whenever this positivity condition holds and an adjacency-exclusive full-list strategy exists, J(A) is the exact minimum possible all-miss count. In particular let Delta be the maximum H-degree and s=max(0,max_{v in A} s_v). For every

    q >= max(1, (Delta+s) 2^Delta, Delta+2^(Delta+1) s, 1+Delta),

the minimum is exactly J(A). This explicit sufficient palette is not claimed sharp. For G=H a graph with a proper world cannot have a winning strategy under the positivity condition; the formula also gives quantitative missed-world counts on that graph, useful in games on joins.

## 1. Independent hit moments

Since K({v})=1-p_v>0, the number s_v is strictly less than q-d_v. Pad legal lists (discarding illegal guesses first) to size s_v on every observation. Padding can only reduce F(S), so it suffices to prove the lower bound for padded strategies. For B independent in H, fixing any proper colouring of G-B fixes all observations at B. Each v in B has exactly s_v legal guesses, and these choices can be made independently because B has no G-edges. Thus the number of worlds in which B all hit is exactly (prod s_v) P_{G-B}(q). In particular J is the independent-set part of inclusion-exclusion. The strategy on proper observations alone suffices; on unrealizable observations use arbitrary legal lists.

## 2. Equality-partition contraction

Prove both inequalities simultaneously by strong induction on |V|, for all pairs G contained in H, active subsets and budgets satisfying the stated hypotheses. The zero-vertex case is immediate. Fix i in A-S, put U=S union {i}, T=S-N_H[i], d=d_i and k=q-d>0.

Partition the proper colourings of G-i according to the equality partition pi of the colours of N_G(i). Only partitions with G-independent classes can occur. For each such pi let G_pi be the graph obtained by deleting i, identifying every class to one vertex, discarding duplicate edges, and completing the resulting class vertices into a clique. Let H_pi be the simple graph obtained from H-i by the same identifications, deleting loops and duplicates, and adding the new G_pi edges. The partitions are partitions of labelled vertices, not of colour names; no multiplicities are omitted. Proper q-colourings of G_pi are in bijection with bases of exact partition pi, and each extends to q-|pi| proper worlds of G.

All vertices of T survive unchanged, have no visibility edge to i, and have their observations recovered from quotient colours (repeat each class colour at its original positions). Their proper-degree can only decrease, and the induced visibility graph on T is unchanged. The inherited rules are legal and have the same budgets. New p'_v=s_v/(q-deg_{G_pi}(v)) is at most p_v. The positivity hypothesis survives any coordinate decrease: if one coordinate falls by delta>=0, the independence polynomial on a subset containing v increases by delta K(S-N_H[v]), which was positive; for a subset not containing v it stays fixed. Apply successively. Hence induction is valid with active set T on every G_pi,H_pi, regardless of degrees of inactive class vertices. Write F_pi and J_pi for those contracted games.

For each proper base with T missing, at most s_i extensions hit at i. The bases of worlds with S missing and i hitting are among these. Thus

    F(T) = sum_pi (q-|pi|) F_pi(T),
    F(S)-F(U) <= s_i sum_pi F_pi(T).

There are exact corresponding identities for the independent-set baseline:

    J(T) = sum_pi (q-|pi|) J_pi(T),
    J(S)-J(U) = s_i sum_pi J_pi(T).

To see the first, expand J(T). For each independent B contained in T, no vertex of B is in N_H[i]; deleting B commutes with the equality partition, and the same q-|pi| extension identity holds for P_{G-B}. For the second, separate terms of J(U) containing i. Their remaining vertices form independent subsets B of T, and P_{G-i-B}(q)=sum_pi P_{G_pi-B}(q), with exactly the same partition bijection. This argument covers empty N_G(i), including the unique empty partition.

Set c_pi=d-|pi|>=0. Multiplying the hit capacity inequality by k gives

    k(F(S)-F(U)) <= s_i (F(T)-sum_pi c_pi F_pi(T)),
    k(J(S)-J(U))  = s_i (J(T)-sum_pi c_pi J_pi(T)).

Induction gives F_pi(T)>=J_pi(T)>=0, so with D=F-J,

    D(U) >= D(S)-p_i D(T),
    J(U) >= J(S)-p_i J(T).

For the second inequality use nonnegativity of every contracted J_pi; for the first subtract the baseline identity and use sum c_pi(F_pi-J_pi)>=0. This is the general correction replacing the equal-neighbour fibre of the cycle proof. The distinction between G and H ensures the argument does not mistakenly treat additional visibility as a proper-colouring constraint.

## 3. Normalized comparison and induction closure

The exact recurrence for K is K(U)=K(S)-p_i K(T), by separating independent subsets containing i. For any signed set function X satisfying X(U)>=X(S)-p_i X(T) at every extension, X(S)/K(S) is nondecreasing. To prove this, induct on |U|. For B properly contained in U choose i in U-B, S=U-i; T is contained in S. Induction gives

    X(T)<=X(S)K(T)/K(S),   X(B)/K(B)<=X(S)/K(S).

The recurrence therefore implies X(U)>=X(S)K(U)/K(S). Divide by the positive K(U) to finish. No nonnegativity assumption on X(S) is needed.

Apply to D and J separately. At the empty set D=0 and J=P_G(q), K=1. It follows that D>=0 and J>=P_G(q)K>=0, closing the strong induction. Returning to unpadded strategies yields the stated lower bound. If a pair e is H-adjacent and lists are full, D(e) is exactly its joint hit count (the only term excluded by the independent-set restriction on this pair). If D(A)=0, monotonicity and K(A)>0 force D(e)=0. Conversely if all adjacent joint hits vanish, every nonindependent hit intersection vanishes, and inclusion-exclusion reduces to J exactly.

## 4. Explicit attainment and a uniform positivity certificate

Use a palette of 2^Delta bit strings, each with Delta+s auxiliary tags (at least one palette element when Delta=s=0, handled trivially). Assign to each incidence (v,e) a distinct bit coordinate at v among its incident H-edges. Orient the H-edges arbitrarily. On an edge u->v require, in order for u's guess to hit, that its incidence bit equal v's observed incidence bit; require, in order for v's guess to hit, that its incidence bit differ from u's observed incidence bit. At each vertex the constraints specify distinct bit coordinates, so a satisfying bit string always exists. Select s_v distinct tags avoiding all its G-neighbours' observed tags (there are at most Delta forbidden). These are legal guesses and adjacent players cannot both hit, since equality and inequality on the same two bits cannot both hold. Inactive vertices may use empty lists. If the actual palette is larger, map it surjectively onto the constructed palette, fix one representative per image colour, and output the representatives of the prescribed guesses on the image observations. Legality follows because the guessed image tags differ from neighbour image tags, and the hit-exclusion argument depends only on images. It does not require the image world to be proper.

For completeness positivity follows whenever p_v<=2^(-Delta-1). Induct on subset size to show K(S)/K(S-v)>=1/2 for each v in S. The recurrence and deletion of at most Delta neighbours from S-v give K(S-N_H[v])/K(S-v)<=2^Delta by the induction ratios, and hence the claimed ratio is at least 1-p_v 2^Delta>=1/2. This proves positivity on every subset. The displayed palette ensures both the ratio hypothesis and the construction. The all-zero-budget case is trivial and does not require this sufficient bound.

## 5. Joins, finite bounds and computation

Take an ordinary visibility graph G with budgets g_v on its vertices, and join it to a t-vertex clique of hubs, with respective budgets h_j. Let Q be the total palette, q=Q-t positive. Fixing an ordered distinct tuple of hub colours leaves a proper q-colour game on G. If the theorem's positivity holds for that game, at least (Q)_t J_G(q;g) pairs of proper rim worlds and hub tuples miss at all rim players. Here (Q)_t is the falling factorial. For each hub j, fix the other t-1 hub colours and a proper rim word on the remaining Q-t+1 colours. It can cover at most h_j possible own colours. A winning strategy thus requires

    (Q-t+1) J_G(Q-t;g) <= (sum_j h_j) P_G(Q-t+1).

This is a nonlocal obstruction valid for arbitrary strategies, not just strategies with mutually exclusive hits. For t=1 and G a path or cycle the earlier explicit recurrences are recovered. For G a forest, P_{G-B}(q)=q^c(q-1)^(|V|-|B|-c), with c the number of nonempty components after deletion, giving integer evaluation without general graph-colouring enumeration. More generally use standard chromatic-polynomial computation. These bounds do not supply a winning strategy on a join at the largest nonexcluded palette: the fixed-hub bad sets must still be coupled. In particular the previously reported W6, W7, W8 frontier is unchanged by the general theorem alone.

## Reproducibility and scope

The companion file ../sims/GraphMinimum91.lean was checked with Lean 4.36.0-rc2, warningAsError true. Seven named scalar/poset theorems pass; reported axioms are only propext, Quot.sound, and Classical.choice. It checks the signed heterogeneous normalized comparison, nonnegative correction sum, contraction recurrence, baseline recurrence, downward weight positivity, and overlap rigidity. The finite-colouring partition bijections and universal constructive strategy are analytic, not end-to-end Lean formalized.

For G empty, H arbitrary, J/P_G is the ordinary independent-event polynomial; the ordinary Shearer/independence-polynomial approach is classical (including the hat-guessing application of Blažej, Dvořák and Opler). The new content here is the chromatic-polynomial weighted baseline, arbitrary equality-partition contractions preserving observation and positivity, and the general exact proper-world minimum in its attainable range. Compare the earlier A26 independent-hit count and A91 exact path/cycle minimum in this dossier. A bounded literature search did not establish the proper chromatic statement as previously known, but independent mathematical review and full priority clearance are outstanding. No distinct original count is changed.
