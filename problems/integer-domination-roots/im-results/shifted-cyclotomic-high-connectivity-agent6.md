# Exact shifted-cyclotomic multiplicities in highly connected bipartite distance-hereditary graphs

Agent 6, 2026-12-01. Self-contained structural companion to ordinary domination-root realization. Independent review and scoped priority pending. The unrestricted original algebraic classification is already counted; this is not a new original-problem count. The theorem below addresses a genuine subclass of the unresolved bipartite high-connectivity frontier, not all admissible algebraic integers.

## Theorem

For any finite list of integers d >= 2 and prescribed nonnegative integers e_d, any r >= 1, and every sufficiently large integer n, there exists a connected simple bipartite distance-hereditary graph G on n vertices with

* vertex connectivity exactly r,
* diameter at most six, and
* the multiplicity of the irreducible factor P_d(X)=Phi_d(1+X) in its ordinary domination polynomial D(G,X) exactly e_d, simultaneously for every listed d.

Thus every nontrivial root of unity translated by -1 (in particular -2) occurs in bipartite graphs of arbitrarily high vertex connectivity, with any exact prescribed multiplicity. There are also exact exclusions at the same time. The construction is finite and effective. No high-connectivity claim for noncyclotomic roots is made.

## 1. Chain polynomials

Write x for the polynomial variable and y=1+x. A chain with t >= 1 pairs of nonempty independent classes A_i,B_i, of sizes p_i,q_i, respectively, has every edge between A_i and B_j exactly when i<=j. Put

    M = sum p_i,
    E_i = sum_{j>=i} p_j + sum_{j<i} q_j  (1<=i<=t+1).

Its ordinary domination polynomial is exactly

    D = sum_{i=1}^{t+1} x^{E_i}
        + sum_{1<=i<=j<=t}
            x^{sum_{k>j}p_k+sum_{k<i}q_k}
            (y^{p_i}-1)(y^{q_j}-1)
            y^{sum_{k=i+1}^j p_k + sum_{k=i}^{j-1} q_k}.        (1)

Proof. For a dominating set with selected vertices of both colors, let i be the minimum selected A-index and j the maximum selected B-index. If i>j, no selected A has a selected neighbor and vice versa, so all uncovered classes must be fully selected. This forces i=j+1, the suffix of A and prefix of B are fully selected, and its weight is x^{E_i}. The two mono-color cases are the two end cuts. If i<=j, A-classes below i and B-classes above j are empty, A-classes above j and B-classes below i must be fully selected, the endpoint classes A_i,B_j must be nonempty, and all indicated intervening classes are arbitrary. These are precisely the mixed terms in (1). The classification is disjoint and exhaustive.

Let k>=2 be a common multiple of the requested d, and F_k=(y^k-1)/x. It is the squarefree product of P_d over all d>1 dividing k. Each P_d has strictly positive integer coefficients: its real root if any is -2, and each nonreal conjugate pair z,zbar, z=exp(i theta)-1, yields x^2+2(1-cos theta)x+|z|^2 with all coefficients positive. Multiplying proves the assertion (also for any subproduct H of F_k, including the empty product 1).

For any prime ell and positive q divisible by k ell,

    y^q-1 = x F_k (1+y^k+...+y^{q-k}).

The last parenthesis vanishes modulo the ideal (ell,F_k), since y^k=1 there and q/k is a multiple of ell. Therefore, for every subproduct H of F_k, y^q-1 is divisible by H in Z[x], and

    (y^q-1)/H = 0 mod (ell,F_k).                            (2)

This is the key extra-order vanishing in finite characteristic. It does NOT assert double divisibility over characteristic zero.

## 2. A marked branch with prescribed simple factors and controlled quotients

Fix an integer b>=2 (we use b=6), a subproduct H of F_k, a prime ell not dividing bk, and the desired connectivity r. Expand H into a list of monomial exponents with repetitions, in increasing order: lambda_1,...,lambda_L, where L=H(1) and lambda_1=0. Repeat this list b times, obtaining mu_1,...,mu_{bL}. Take t=bL-1 and choose one common Q divisible by k ell with Q>=r+deg H. Set

    q_i=Q, p_i=Q-(mu_{i+1}-mu_i)   (1<=i<=t).

All classes have size at least r. The cut exponents in (1) telescope to E_i=M+mu_i. Thus the independent-cut portion of D is exactly b x^M H.

Mark all B-classes with indices i>=L, including the final universal B_t. Let T be the partial domination polynomial exempting the marks from domination, but not from selection; let E=D(G minus the marks,x).

After deleting the marked suffix, the remaining nonisolated chain has L-1 pairs and the A-classes i>=L are isolated. (For L=1 all A are isolated.) Hence the independent-cut portion of E is exactly the first L cut terms of the original chain, x^M H. Every mixed term in D or E contains a factor y^{q_j}-1, so by (2) both polynomials are divisible by H and, after division by H,

    D/H = b x^M, E/H = x^M       mod (ell,F_k).             (3)

For T, partition the selections by whether any marked class is nonempty. If all marks empty, the contribution is exactly E: the only difference from the deleted graph is the exempt marked vertices. If some marked class is nonempty, fix a pattern of nonempty marked classes and a subset of unmarked vertices. For a marked class, its vertices have no internal edges and identical neighborhoods. Their own constraints are exempt, and every unmarked domination condition depends only on whether this class is nonempty, not on the particular selected subset. Thus its selection weight is y^{q_j}-1. Each such contribution has at least one such factor, and (2) applies, giving

    H divides T, T/H = x^M      mod (ell,F_k).              (4)

These statements hold over integers, with quotient congruences in the indicated ring. Since F_k(0)=k and ell does not divide bk, all three quotients are units modulo (ell,F_k), and in particular none vanishes at any complex root of F_k. To justify the last inference: any vanishing at a root would imply divisibility by its monic irreducible P_d over Z[x], which would contradict invertibility modulo (ell,P_d). Thus all three polynomials have exactly the selected simple factors, and no other factors among the tested cyclotomic shifts.

## 3. Combine branches and control exact multiplicities

Let h=max(1,max e_d), setting e_d=0 for unlisted divisors of k if desired. For j=1,...,h take H_j=product_{d:e_d>=j}P_d and build a branch of Section 2 for H_j. Then F=product H_j is exactly the target with multiplicities. Use a common b=6 and prime ell (specified below). In the disjoint branches all marks lie on the B-side.

Add a new independent A hub of r twins, adjacent to every marked vertex of each branch, and to all vertices of a private independent B-class of size s>=r. No other edges are added. Put u=y^r-1. The ordinary polynomial of the host is exactly

    D_host = x^s product D_j + u y^s product T_j
             - (u-x^r) product E_j.                         (5)

Indeed, with empty hub its private neighbors must all be selected, and each branch must dominate internally. With nonempty hub, all private neighbors and marks are covered, giving the second term. If no private neighbor and no marked vertex is selected, however, every hub twin must itself be selected, since none has a selected neighbor. Subtract the excess nonempty hub choices, namely u-x^r, and the branch contributions in this case are E_j. This also covers r=1, when the correction vanishes.

Equation (5) proves exact divisibility by F, for all s. Set A=product (D_j/H_j), B=product(T_j/H_j), C=product(E_j/H_j), and M_*=sum M_j. The quotient is

    D_host/F = x^s A + u y^s B - (u-x^r) C.                (6)

By (3)-(4), at every root a of F_k all A(a),B(a),C(a) are nonzero, and

    A = b^h x^{M_*}, B=C=x^{M_*}       mod (ell,F_k).      (7)

For a fixed complex root a of F_k let eta=1+a, a nontrivial root of unity of order d. For each fixed residue s mod d, the last two summands in (6) at a are constant. If a itself is not a root of unity, the nonzero values a^s A(a) are all distinct, so at most one s in that residue class can cause cancellation. There are finitely many a and d. Hence all sufficiently large s avoid every such cancellation.

The only torsion a among these roots is a primitive cube root: |a|=|1+a|=1 forces Re(a)=-1/2, so eta is a primitive sixth root. This case occurs only if 6 divides k and corresponds to P_6=x^2+x+1. To avoid cancellation for EVERY s in this torsion case, consider the six integer polynomials

    V_j = b^h x^j + (y^r-1)(y^j-1)+x^r,  j=0,...,5.

At either primitive cube root the first term has magnitude b^h>=6, while the other two terms together have magnitude at most 5. Thus each V_j is coprime to P_6 over Q. Choose ell not dividing bk and, when 6 divides k, not dividing any of the six nonzero integer resultants Res(P_6,V_j). There are infinitely many permissible primes. At a root of P_6, equation (7) says the quotient (6), modulo (ell,P_6), is x^{M_*} V_j for j=s mod 6, because y^6=x^6=1 in this quotient. It is a unit. Thus (6) cannot vanish at either complex root of P_6 for any s.

Combining the non-torsion and torsion cases, D_host/F is nonzero at every root of F_k for every sufficiently large s. The branch graphs and hub are fixed; the order increases by exactly one as s increases by one. This proves ALL sufficiently large orders, exact multiplicities including zero, and not merely an unbounded subsequence. The bound is effective: in the non-torsion case |a| is different from 1, so the magnitude of the first term is eventually strictly larger than each periodic constant if |a|>1, or strictly smaller than every nonzero periodic constant if |a|<1. Zero constants cause no cancellation. These finite algebraic magnitude comparisons can be bounded effectively.

## 4. Structure of the host

After fewer than r vertices are deleted, every original class and the hub and private class remain nonempty. Within each chain all A vertices meet B_t and all B vertices meet A_1; the chain remains connected. At least one mark in each branch (indeed a vertex of B_t) survives, and hence all branches remain connected to the hub. The private class does as well. Removing the entire r-vertex hub disconnects the private class from the nonempty branches. Consequently vertex connectivity is exactly r, including r=1. Bipartiteness and simplicity are immediate.

Every hub vertex is at distance at most one from marked B and private B vertices, at most two from any branch A (through B_t), and at most three from any unmarked B (through A_1). The diameter is therefore at most six.

For completeness the host is distance-hereditary, not just chordal bipartite. A chain with one vertex per class is built from an edge by successively adding B_i as a false twin of B_{i-1}, then A_i as a pendant at B_i. Duplicate each class by false twins to get the arbitrary sizes. Within one branch a single hub vertex has exactly the neighborhood of A_L, so its addition is another false twin. Identify these single hub vertices across all branches, attach the private leaves, and then duplicate the hub by r-1 false twins. The operations used preserve distance-hereditariness: pendant and false-twin additions preserve distances in connected induced subgraphs (replace a deleted twin by the retained twin, and note both twins have distance two if both present); one-vertex sums preserve the property because paths between distinct summands must pass through the common vertex, and no path through a different summand shortens distances inside one. This proves the claimed structural class directly from its distance definition.

## 5. Evidence and limits

The [exact replay](../sims/shifted-cyclotomic-bipartite-agent6.py) implements the chain formula and a separate recurrence for T, checks 284 explicit small D,T,E triples by full vertex-subset enumeration and four independent hub cases, and checks prescribed multiplicities modulo suitable finite rings for five large constructions:
```
k=2, e_2=3, r=4, ell=7: first tested successful order 1434
k=3, e_3=2, r=5, ell=7: first tested successful order 3450
k=4, e_2=0,e_4=2, r=3, ell=7: first tested successful order 3250
k=6, e_2=2,e_3=0,e_6=1, r=2, ell=11: first tested successful order 9240
k=6, e_2=e_3=e_6=0, r=7, ell=11: first tested successful order 674
```
These are witness orders, not optimal orders. The replay uses integer arithmetic only; the general proof does not depend on these tests. The finite-ring witness checks verify exact divisibility after the analytic proof of characteristic-zero divisibility; nonzero remainder alone would not prove multiplicity.

Scoped public searches on 2026-12-01 for ordinary domination roots of chain/Ferrers graphs and high-connectivity bipartite graphs found general domination-root and graph-operation literature (including Alikhani–Hasni DOI 10.1155/2012/780765 and the 2015 article *On the roots of domination polynomial of graphs*) but no matching simultaneous exact-connectivity theorem. Priority remains provisional. The full arbitrary-algebraic bipartite high-connectivity question remains unresolved; the present proof uses (2), which depends essentially on y=1+x being torsion at the tested roots. It does not repair the general independent-twin correction in [the earlier affine-seed theorem](bipartite-bounded-diameter-affine-seed-agent6.md).
