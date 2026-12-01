# Exact shifted-cyclotomic multiplicities in highly connected bipartite distance-hereditary graphs

Agent 6, 2026-12-01. Self-contained structural companion to ordinary domination-root realization. Independent review and scoped priority pending. The unrestricted original algebraic classification is already counted; this is not a new original-problem count. The theorem below addresses a genuine subclass of the unresolved bipartite high-connectivity frontier, not all admissible algebraic integers.

## Theorem

For any finite list of integers d >= 2 and prescribed nonnegative integers e_d, any integers 1 <= r <= s <= D_min, and every sufficiently large integer n, there exists a connected simple bipartite graph G on n vertices with

* vertex connectivity exactly r, edge connectivity exactly s, and minimum degree exactly D_min,
* diameter at most six, and
* the multiplicity of the irreducible factor P_d(X)=Phi_d(1+X) in its ordinary domination polynomial D(G,X) exactly e_d, simultaneously for every listed d.

If D_min=s, G can additionally be chosen distance-hereditary. Sections 1–4 give the simpler direct construction for r=s=D_min. Sections 5–6 establish independent control of the three structural parameters, including the distance-hereditary refinement.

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

## 5. Independent exact vertex connectivity, edge connectivity and minimum degree

Write d0=D_min and fix 1<=r<=s<=d0. Use the same h target branches H_j, but require every chain class size to be >=d0 by increasing Q in Section 2. Thus each branch remains connected after fewer than d0 vertex deletions and has edge connectivity at least d0 (vertex connectivity is at most edge connectivity). All marked sets have at least d0 vertices. A,B,C,M_* retain their meanings from (6)–(7); the repeat count b and prime ell will be selected below. The hub consists of r independent A-vertices with all-to-all edges to the B marks of every chain. There is NO private B-class in this construction.

A useful additional chain identity is that the weight J of dominating selections with every mark unselected equals E=D(G minus the marks,x). In fact A_L has no unmarked B neighbor, so all of A_L are necessarily selected in every dominating selection of the deleted graph, and they cover all marks. This identity is crucial when the entire hub is unselected; in a general marked graph J need not equal E.

### 5.1. Fixed degree pad

For any p,q and 0<m<q, take K_{p,q} with m marked B-vertices. Its four relevant polynomials are

    D_0 = x^p+x^q+(y^p-1)(y^q-1),
    T_0 = x^p+x^(q-m)y^m+(y^p-1)(y^q-1),
    E_0 = x^p+x^(q-m)+(y^p-1)(y^(q-m)-1),
    J_0 = E_0-x^(q-m).                                    (8)

Indeed the mono-color cases are either the full A-side or all required B-vertices (marks optional for T). With both colors selected every vertex is covered. In E_0 the marks are deleted. For J_0 they are absent but must still be covered, so the all-unmarked-B selection is excluded.

Let k'=lcm(k,6). Fix p=d0, choose m_1>=d0 and t_1>=d0 both multiples of k', and put q_1=m_1+t_1. Choose t_1 sufficiently large. At every root a of F_k,

    D_1=a^d0+a^(m_1+t_1),
    T_1=E_1=a^d0+a^t_1,
    J_1=a^d0.                                              (9)

Here and below values in identities at a are denoted by the polynomial name. The first three are nonzero: for non-torsion a there is at most one bad t_1 for each sum, and for primitive cube roots a the sums are a^d0+1 !=0. Fix this pad once and connect every one of its m_1 marks to all r hub vertices. Its unmarked B-vertices have degree exactly d0 and every other vertex has degree >=d0. Each chain and this pad is connected to every surviving hub vertex after fewer than r vertex deletions.

### 5.2. Variable cut pad, exact factor preservation

Add a second K_{p,q}, with p a fixed multiple of k' at least d0 and q>=d0, q>s. Select s distinct B-ports and partition them into r nonempty sets of sizes b_1,...,b_r summing to s (e.g. b_1=s-r+1 and all others 1). The i-th port set is adjacent solely to hub vertex i outside this pad. Thus exactly s edges join this pad to the rest of the graph. All other cross edges are forbidden.

For a subset I of selected hub vertices put m_I=sum_{i in I} b_i. In the variable pad, the m_I externally covered B-vertices may be exempted from domination. The corresponding polynomial T_I and its subpolynomial U_I requiring also that every hub vertex outside I have a selected port neighbor are

    T_I=x^p+(y^p-1)(y^q-1)+x^(q-m_I)y^m_I,
    U_I=T_I                                      if I=[r],
    U_I=x^(q-m_I)y^m_I
         +(y^p-1)y^(q-s+m_I) product_{i notin I}(y^b_i-1)
                                                  otherwise.       (10)

To verify the second line for I not full, all unselected hubs need a nonempty selected subset of their own disjoint port sets. This ensures a B-selection. If some A is selected, the remaining B-vertices are arbitrary; if no A is selected, every B outside the exempt sets must be selected, which already satisfies the port condition and covers A (q>s). This proves the exact formulas.

Divide the total domination polynomial by the target F. Condition on I. When I is empty, the chains and fixed pad must dominate internally; their contribution before checking hub domination is A D_1 T_empty. If all their marks are unselected, the hub needs coverage from the variable pad, so subtract C J_1 (T_empty-U_empty). When I is nonempty, use B T_1 T_I and subtract C E_1(T_I-U_I). Multiply by x^|I| and sum. All these terms are polynomial multiples of F before division, by the D,T,E divisibilities and J=E for chains. In particular NO rational-function argument is needed to prove characteristic-zero divisibility.

At any root a of F_k, put eta=1+a, z=eta/a, u=eta^r-1, and W=product_{i=1}^r(1+a z^b_i). Since eta^p=1, (10) simplifies to T_I=a^p+a^(q-m_I)eta^m_I and T_I-U_I=a^p for I not full (zero otherwise). The quotient at a is therefore exactly

    D_host(a)/F [meaning the evaluated polynomial quotient]
       = a^p [A D_1+u B T_1-(u-a^r) C E_1-C J_1]
           + a^q [A D_1+B T_1(W-1)].                      (11)

The notation on the left always means evaluation after exact polynomial division, not division by the zero F(a).

### 5.3. Simultaneous nonvanishing

First fix the pad sizes and b_i. Choose integer b>=6 large enough that for every root a of F_k,

    b^h |D_1(a)| > |T_1(a)(W(a)-1)|,

and for primitive cube roots, b^h>2+|W(a)-1|. This is possible by (9) and finiteness. To clear x denominators in W, define W_num=product_i(x^b_i+x y^b_i), so W=W_num/x^s at these roots. The polynomial

    P_K=b^h D_1 x^s+T_1(W_num-x^s)

is coprime to F_k by the strict comparison. Choose ell not dividing bk or the nonzero integer resultant Res(F_k,P_K). If 6|k, also avoid the resultants against P_6 of the three denominator-cleared polynomials

    D_1 [b^h(1+x^j)x^s+x^r x^s+x^j(W_num-x^s)]
             - x^(d0+s),       j=0,1,2.                   (12)

These resultants are nonzero. At primitive cube a, D_1=a^d0+1 has magnitude at least 1, as does 1+a^j, and the magnitude of the bracket before clearing denominators is at least b^h-1-|W-1|>1; subtracting a^d0 cannot cancel it. There are finitely many forbidden primes. Use the chosen b,ell to build the target branches.

By (7), the coefficient of a^q in (11), modulo (ell,F_k) with denominator x^s cleared, is x^M_* P_K, a unit. Thus that coefficient is nonzero at every root in characteristic zero. For non-torsion a, all a^q are distinct, and the other term in (11) is fixed. At most one q is bad per root. For torsion a, p,m_1,t_1 are multiples of 6, so a^p=1 and D_1=T_1=E_1=a^d0+1 at a. Applying (7) to (11) modulo (ell,P_6) gives, after multiplication by x^s, x^M_* times (12) with j=q mod 3. It is a unit. Therefore no q is bad in that case. All sufficiently large q work simultaneously. The graph order is the fixed total plus q; in particular this achieves every sufficiently large integer order, with exactly the requested multiplicities and exclusions.

### 5.4. Verify the three cuts and degree

All constituent chains and the two complete bipartite pads have internal vertex and edge connectivity >=d0. Hub vertices have degree >=d0, and fixed pad unmarked B-vertices have degree d0. Thus the host minimum degree is exactly d0. The s port edges of the second pad contain a matching of size r, so deletion of fewer than r vertices leaves at least one such edge. All pieces remain internally connected; surviving hubs connect every chain and the first pad, and the second pad connects via a surviving matching edge. Removal of the r hub vertices disconnects the pieces, hence vertex connectivity is exactly r.

Removing the s port edges disconnects the second pad. Conversely any edge cut splitting a constituent piece has size >=d0>=s. In a cut splitting no piece, any hub separated from a chain or fixed pad has at least d0 incident edges across the cut. If neither event occurs, all chains, the first pad, and all hubs are on one side, with the entire second pad on the other; exactly s edges cross. This proves edge connectivity exactly s. Every chain vertex and fixed-pad vertex is within distance three of every hub vertex; every second-pad vertex is within three of some hub (use its complete bipartite internal graph and a port). Two vertices of the second pad are at distance at most two internally, and all other pairs are at distance at most six. All graphs are simple bipartite. This construction may have induced six-cycles and does not claim distance-hereditariness.

## 6. Preserve distance-hereditariness when minimum degree equals edge connectivity

For d0=s use the same fixed pad and chain classes >=s. Instead of the disjoint-star variable pad, use K_{p,q} with p a fixed multiple of k' at least s and m_2>=s marked B-vertices adjacent to EVERY hub. Choose m_2 a multiple of k' and q-m_2>=s. At roots of F_k its values in (8) simplify to

    D_2=a^p+a^q, T_2=E_2=a^p+a^(q-m_2), J_2=a^p.

With all-to-all attachment to a common hub, the no-private-class identity is exactly

    D_host/F=A D_1 D_2+u B T_1 T_2
                -(u-x^r) C E_1 E_2-C J_1 J_2.            (13)

Here u=y^r-1 as a polynomial. With nonempty hub, marked vertices are exempt and the usual independent-twin correction applies. With empty hub, every branch must dominate itself, but if no marks are selected all hub vertices are undominated; the last term subtracts precisely these selections using J, not E. Chains have J=E. This proves (13) and divisibility in Z[x].

Set G_0=u B T_1-(u-a^r)C E_1 at each root. Equation (13) at a becomes

    a^p [A D_1+G_0-C J_1] + a^q [A D_1+a^(-m_2)G_0].     (14)

For primitive cube roots, all fixed exponents p,m_1,t_1,m_2 are multiples of 6, so modulo (ell,P_6) equation (14) divided by x^M_* equals

    (x^s+1)(b^h+x^r)(1+x^j)-x^s,    j=q mod 3.

For b>=6 this has nonzero value at both roots, because the first term has magnitude at least b^h-1>1 and the last term has magnitude 1. Choose ell avoiding these three nonzero resultants and bk before building the chains. (This variant may choose its own prime and repeat count.) For non-torsion a, choose m_2 after the branches are fixed, sufficiently large among multiples of k': the coefficient A D_1+a^(-m_2)G_0 in (14) is nonzero for all a, since A D_1!=0 and at most one m_2 is bad per root. It follows that all large q give nonzero quotient at every root, as before.

The exact vertex connectivity is r by the common hub cut. Minimum degree is s by the unmarked B-vertices of the fixed pad. Any edge cut splitting a piece has size >=s internally; any other nontrivial cut separates some hub from a piece to whose >=s marks it is adjacent, giving >=s edges. Thus edge connectivity is s. Diameter is at most six. Each pad plus a single hub vertex is a chain graph with two A-classes, one adjacent to all B and one only to the marked B. Combine these and the target chains by one-vertex sums at the hub, then duplicate the hub as false twins, exactly as in Section 4. Hence the graph is distance-hereditary.

Both extensions are effective: the finite bad exponent choices can be avoided by exact algebraic comparison; after fixing the coefficient of a^q in (11) or (14), a non-torsion root has |a|!=1 and the fixed-term cancellation threshold can be bounded by comparing magnitudes. No unspecified root factor is controlled.

## 7. Evidence and limits

The [exact replay](../sims/shifted-cyclotomic-bipartite-agent6.py) implements the chain formula and a separate recurrence for T, checks 284 explicit small D,T,E triples by full vertex-subset enumeration and four independent hub cases, and checks prescribed multiplicities modulo suitable finite rings for five large constructions:
```
k=2, e_2=3, r=4, ell=7: first tested successful order 1434
k=3, e_3=2, r=5, ell=7: first tested successful order 3450
k=4, e_2=0,e_4=2, r=3, ell=7: first tested successful order 3250
k=6, e_2=2,e_3=0,e_6=1, r=2, ell=11: first tested successful order 9240
k=6, e_2=e_3=e_6=0, r=7, ell=11: first tested successful order 674
```
The [exact-cut replay](../sims/shifted-cyclotomic-exact-cuts-agent6.py) additionally checks 10 complete bipartite pad D,T,E triples, 24 direct disjoint-star hub identities, three direct two-pad complete-hub identities, and three direct fixed-degree/disjoint-star identities. Its finite-ring witnesses are:
```
(k, multiplicities, kappa, lambda, delta, repeat, prime): first tested passing order
(2, {2:2}, 2,3,5,8,5): 948
(3, {3:1}, 2,4,7,10,7): 2948
(6, {2:2,3:0,6:1}, 3,5,8,16,11): 25131
(6, {2:0,3:0,6:0}, 2,2,6,12,7): 956
DH (2, {2:2}, 2,3,3,6,11): 1526
DH (6, {2:1,3:0,6:2}, 2,5,5,6,11): 9271
```
The checker uses exact modular quotient/gcd tests; the analytic argument provides characteristic-zero divisibility and all-large-order existence. The initial incomplete no-private-hub formula was rejected by the direct enumerator; the corrected J term in (8), (13) is essential.

These are witness orders, not optimal orders. The replay uses integer arithmetic only; the general proof does not depend on these tests. The finite-ring witness checks verify exact divisibility after the analytic proof of characteristic-zero divisibility; nonzero remainder alone would not prove multiplicity.

Scoped public searches on 2026-12-01 for ordinary domination roots of chain/Ferrers graphs and high-connectivity bipartite graphs found general domination-root and graph-operation literature (including Alikhani–Hasni DOI 10.1155/2012/780765 and the 2015 article *On the roots of domination polynomial of graphs*) but no matching simultaneous exact-connectivity theorem. Priority remains provisional. The full arbitrary-algebraic bipartite high-connectivity question remains unresolved; the present proof uses (2), which depends essentially on y=1+x being torsion at the tested roots. It does not repair the general independent-twin correction in [the earlier affine-seed theorem](bipartite-bounded-diameter-affine-seed-agent6.md).
