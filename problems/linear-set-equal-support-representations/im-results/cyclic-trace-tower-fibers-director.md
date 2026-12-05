# Exact scalar-class fibers for arbitrary cyclic trace towers

Director, 5 December 2026. Complete companion theorem, author-level; independent nonauthor reviews and wider priority pending. No new original count. Starting points: Agent14's degree-nine counterexample, Agent62's general two-layer trace-cycle family, and independently concurrent Agent62 final-factor/semilinear construction. This theorem handles arbitrary intermediate ratios, including non-cubic roots, and gives the exact totient factor. It supersedes the earlier all-cubic prepared manuscript (unmerged PR #3948).

## Theorem

Let q be any prime power, t>=1, b_1,...,b_t>=3 arbitrary integers, d_0=1, d_i=b_1...b_i, n=d_t, K=F_(q^n), E_i=F_(q^d_i), T_i=Tr_(K/E_i). Define the step set

    s_1 in (Z/b_1)^*, represented in {1,...,b_1-1};
    s_i in {1,b_i-1} for 2<=i<=t.

For each step vector s, define

    h_s(x)=sum_(i=1)^t T_i(x)^(q^(s_i*d_(i-1))),
    A_s={(x,h_s(x)):x in K}.

All A_s determine the same proper support S in PG(1,K), with equal point weights. Every rank-n F_q-subspace of K² with support S is lambda A_s for some lambda in K* and a unique step vector s. The scalar stabilizer is exactly F_q*, so the exact number of scalar-equivalence classes is

    phi(b_1)*2^(t-1),

and the exact number of distinct rank-n defining spaces is phi(b_1)*2^(t-1)*(q^n-1)/(q-1). Full trace adjunction replaces each step s_i by b_i-s_i. All representatives have actual field of linearity F_q.

Moreover, in arbitrary K-ambient dimension r>m>=1, fix an (m+1)-dimensional K-space V0=C direct-sum K² with dim_K C=m-1. The common support of U_s=C direct-sum A_s has exactly the same number of rank-mn defining spaces and scalar classes, all precisely lambda U_s. Thus the result applies to every multiple rank, including maximum rank m=r-1.

In particular for n=3^t it gives exactly 2^t classes (n^(log_3 2)); degree nine has exactly four classes over every q, and degree 27 exactly eight. A tower of ratios (5,3,3) has exactly 16 classes at degree 45. For a one-level tower the result reduces to the classical primitive-monomial/pseudoregulus fiber; novelty is the multi-level exhaustion and root/interior distinction. Scalar classes of fixed supports are not asserted to be GammaL-orbits. The geometric maximum field and smaller-rank defining spaces are not claimed here; Agent62 is developing the separate semilinear/geometric-field lane.

## 1. Slope support iff principal minors, with weights

Every rank-n defining space of S avoids the vertical point and is the graph of a unique F_q-linear h:K->K. Write h(x)=sum_(j=0)^(n-1) c_j x^(q^j), unique by the root bound. Its Dickson matrix D(h) has entries D_(ij)=c_(j-i)^(q^i) for indices in Z/n. Let

    P_h(X)=det(diag(X^(q^i))-D(h)), N=1+q+...+q^(n-1).

The polynomial is monic of degree N. At any u in K, P_h(u) belongs to F_q and vanishes exactly when h-uI has a nonzero kernel. Indeed if e_j is an F_q-basis, the Moore matrix M_(ij)=e_j^(q^i) is invertible by the linearized-polynomial root bound, and D(h)M=M H where H is the F_q-coordinate matrix. Likewise diag(u^(q^i)) represents multiplication by u in this similarity.

If two slope supports agree, P_h(u)^(q-1) is the same at every u in K (0 on the support, 1 outside it). Both powers have degree q^n-1<q^n, hence they are equal polynomials. Since they are powers of monic polynomials in a UFD, the monic polynomials themselves coincide. The converse is immediate. Expanding the diagonal determinant, the exponents sum_(i in I)q^i for subsets I are all distinct, so equality is equivalent to equality of every corresponding principal minor of D(h). This is an elementary alternative formulation of the finite-grid product argument already in the Director prime/multiple-rank precursors, and avoids any disputed normalization theorem in Pepe v2.

The root multiplicity at u is (q^w-1)/(q-1), where w=dim_Fq ker(h-uI): the determinant after multiplying by the basis Moore matrix factors into the projective linear forms u*x-h(x), one for each F_q-line of K, up to a nonzero constant. The unspecialized Moore determinant has each projective linear form as a divisor by linear dependence and exactly their total degree; after specialization each form remains nonzero because x!=0. Thus the same slope set forces equal weights at rank n.

## 2. Sufficiency: nested cyclic matrices and a root reorder invariant

The coefficients of h_s are 1 at the disjoint exponents

    a=s_i*d_(i-1)+j*d_i, 0<=j<n/d_i, 1<=i<=t,

and 0 elsewhere. Each nonzero exponent in the support has a unique first nonzero mixed-radix digit (from the least significant end). In Z/n, view congruence classes modulo d_(i-1) as parents and their b_i congruence classes modulo d_i as children. Inside any parent at level i, the child quotient is a directed Hamilton cycle with step s_i modulo b_i; the cross blocks on cycle arcs are all ones, and all other cross blocks vanish. Repeat inside each child. There are no mutual arcs since b_i>=3 and gcd(s_i,b_i)=1.

A whole congruence class B has constant arcs from any fixed external vertex to all its vertices and from all its vertices to that external vertex. On any principal subset split off B's vertices, giving a matrix

    [[M,p 1^t],[1 v^t,H]].

Its determinant equals det(M)det(H)-(v^t adj(M)p)(1^t adj(H)1). Schur complement over generic diagonal perturbations proves the identity, and specialization covers singular blocks; empty blocks are immediate. Thus transposing H preserves every principal minor. Transposing all parent blocks at level i-1 flips the orientation at all levels i,...,t and nothing earlier. The outside uniformity property is preserved. Composing this suffix flip with the next suffix flip changes just s_i to b_i-s_i, so every interior sign is freely reversible.

At the root there is more freedom: any primitive step yields the same principal minors, even when b_1>3. To see it, fix any principal subset and restrict each of the root diagonal blocks to its chosen vertices, obtaining matrices H_j. If any root child is empty, the surviving quotient is acyclic, and block triangularity gives determinant product_j det H_j. If every child is nonempty, use the rank-b_1 determinant lemma on the block diagonal matrix diag(H_j) with cross blocks 1*1^t in any directed Hamilton cycle order. After generic diagonal perturbations all H_j are invertible. The small auxiliary matrix is the identity plus a single weighted directed cycle, with weights 1^t H_j^(-1)1. Hence

    det = product_j det(H_j)
          + (-1)^(b_1-1) product_j (1^t adj(H_j)1).

The same identity holds at singular blocks by specialization. It is independent of cyclic order, and remains valid in every characteristic. In particular any root step coprime to b_1 preserves the minors. Combined with the inner sign flips and Section 1, all claimed graphs have equal support and weights.

## 3. Necessity: transversals force uniform directed cycles

Let W=D(h) have the same principal minors as the unit reference D(h_(1,...,1)). The 1-minors give zero diagonal and the 2-minors give W_ij W_ji=0. Interpret its nonzero entries as weighted arcs.

At any parent at level i, select one vertex from each of its b_i children. Every proper principal submatrix of this transversal has determinant zero in the reference (its quotient is a proper induced subgraph of a directed cycle), and the full transversal determinant is (-1)^(b_i-1). The same holds for W. There cannot be a directed cycle of length less than b_i on these chosen vertices: choose a shortest such cycle, whose induced subgraph is chordless because any chord creates a shorter directed cycle (a reverse consecutive edge is a forbidden 2-cycle). Its principal determinant is the nonzero signed cycle product, a contradiction. A nonzero full determinant therefore forces a Hamilton cycle, and it is chordless by the same shortest-cycle argument. Consequently each full transversal is exactly a directed Hamilton cycle, with weight product 1.

Fix all representatives except one in a given child. Removing that representative from a directed cycle leaves a directed path through the other b_i-1 representatives (including the case b_i=3, a one-edge path). To complete it to a directed Hamilton cycle with no chord, the new representative must receive an arc from the last path vertex and send one to the first, with no other arcs to the fixed vertices. Thus all representatives of that child have the same incidence with each of the other fixed representatives. Varying both endpoints one at a time proves that every pair of children has uniform cross support, and their quotient is one directed Hamilton cycle.

Apply this at every parent. Every pair of vertices separates at a unique level, so the resulting cycles determine the entire oriented support. Dickson support is invariant under simultaneous translation of indices by 1. Translation by d_(i-1) within one parent cyclically shifts its child labels, so its directed Hamilton cycle must be a circulant cycle with step u_i a unit modulo b_i. Translation by 1 acts transitively on the parents at that level and preserves pairwise index differences, so the step is the same at all parents. This gives arbitrary unit steps provisionally at every level.

## 4. Root mixed minors determine all interior undirected adjacency

When t>=2 let A be one of the b_1 root children and take two distinct vertices x,y in A and one representative from every other root child. All cross arcs in the induced submatrix run along the root cycle just proved, regardless of its step. A directed cycle using any of the other root children must traverse the full root quotient, hence has length b_1 or b_1+1. A b_1-cycle leaves one vertex uncovered and cannot contribute to a full determinant because the diagonal is zero. No directed cycle exists entirely within {x,y}, by the zero 2-minors. The only possible contributing permutation is therefore a Hamilton cycle through x and y consecutively; it exists iff there is an internal arc between x and y, and is unique when it exists. Thus the mixed (b_1+1)-minor is zero precisely for an absent interior undirected edge, and otherwise is (-1)^b_1 times its Hamilton cycle product.

In the reference its nonzero value is (-1)^b_1, so equality of mixed minors forces the entire undirected adjacency inside every root child to coincide with the reference. At any deeper parent, this means its quotient directed cycle has the same underlying undirected cycle as the reference step-1 quotient, since every edge between two given children is uniform. A directed Hamilton cycle on a fixed undirected cycle of length b_i>=3 has just the two orientations, so u_i=1 or b_i-1 for i>=2. At the root no such restriction applies; any unit step remains possible. This proves the claimed support classification, including all non-cubic intermediate factors. When t=1 no mixed-minor condition is needed.

## 5. All weights reduce to a single Frobenius scalar gauge

Label the root children in their observed cyclic order A_0->A_1->...->A_(b_1-1)->A_0, and let w_xy denote the nonzero entries. Choose base vertices v_j in the children. Let a_j=w_(v_j,v_(j+1)). Every transversal cycle product is 1, so product_j a_j=1. Choose p_(v_0)=1 and p_(v_(j+1))=a_j p_(v_j) around the cycle; this is consistent.

For any x in A_j, vary that representative alone, leaving all others fixed. Equality of cycle products yields

    w_(v_(j-1),x)*w_(x,v_(j+1))=a_(j-1)*a_j.

Set p_x=p_(v_(j-1))*w_(v_(j-1),x); the other factor is then p_(v_(j+1))/p_x. For arbitrary x in A_j, y in A_(j+1), vary these two adjacent representatives simultaneously. All other cycle factors cancel against the base cycle; the three affected factors give

    w_(v_(j-1),x)*w_(x,y)*w_(y,v_(j+2))
       = a_(j-1)*a_j*a_(j+1).

This is valid also for b_1=3 when v_(j-1)=v_(j+2) is the same third representative. Substitute the known factors to get w_(x,y)=p_y/p_x. Thus all cross-root arcs have been gauged.

For an internal arc x->y in A_j, take one representative from every other root child. By Section 4 the mixed (b_1+1)-minor has a unique Hamilton cycle, through x->y then the remaining root classes back to x. Equality with the reference gives product 1. All other arcs are cross-root, so their product telescopes to p_x/p_y. Therefore w_(x,y)=p_y/p_x as well. If t=1 there are no internal arcs. Every nonzero entry now has this ratio form.

Dickson covariance w_(i+1,j+1)=w_ij^q implies p_(j+1)/p_j^q=p_(i+1)/p_i^q on every arc, indices cyclic mod n. The graph is connected in the undirected sense by the root cycle and its complete cross blocks, so the common value is t0 in K*. Iterating p_(i+1)=t0 p_i^q around n steps gives t0^N=1. By cyclicity of K*, choose c in K* with c^(q-1)=t0. Multiplying all potentials by c makes p'_(i+1)=(p'_i)^q, so p'_i=alpha^(q^i), alpha=p'_0. Each active coefficient c_s=w_(0,s)=alpha^(q^s-1). It is exactly the coefficient of lambda A_s for lambda=alpha^(-1), since graph scalar multiplication sends coefficients 1 to lambda^(1-q^s). The inactive coefficients vanish. This proves necessity without invoking a general PME classification theorem.

Distinct step vectors yield different active sets, which scalar multiplication cannot alter. The root exponent coset contains s_1+j b_1 for 0<=j<n/b_1. If t>=2 its first two exponents have difference b_1 and gcd(s_1,b_1)=1, so their gcd with n is 1; if t=1 the single s_1 is coprime to n. Hence the common scalar stabilizer of each graph is F_q* (the intersection of the fixed fields of its active Frobenius exponents). The same calculation proves actual field F_q. Every scalar orbit has (q^n-1)/(q-1) members. Trace adjunction negates active exponents modulo n, leaving unit coefficients unchanged, so replaces s_i by b_i-s_i. This completes the exact scalar-fiber count.

## 6. All multiple-rank lifts: no additional classes

Let V0=C direct-sum K² with dim_K C=m-1, and U_s=C direct-sum A_s. Equality of support is immediate by choosing the scalar relating the K² component and then freely scaling its C component. The support lies in V0 and omits the vertical point P_infty=(0,...,0,1). Any rank-mn defining W lies in V0 because each nonzero vector lies on a point of V0.

For nonzero z in C, let L be the 2-dimensional K-space spanned by z and a representative of P_infty. The common support on PG(L) consists of the single point K z: the graph has no vertical vector. Grassmann over F_q yields dim_Fq(W intersect L)>=mn+2n-(m+1)n=n. As every nonzero vector of this intersection lies in K z, equality holds and K z is contained in W. Vary z to conclude C subset W. When m=1, C=0 and this step is vacuous.

Project W onto K². The result is a rank-n defining subspace with support exactly S. Since C is contained in W, W is the full inverse image of that projected subspace. By Sections 1–5 it is C direct-sum lambda A_s=lambda U_s. Scalar stabilizers and class counts are unchanged. This establishes the exact count in every ambient dimension and multiple rank, without using the unsettled broad classification.

## 7. Exact diagnostics, relation to literature, remaining scope

The integer checker [cyclic_trace_tower_director.py](../sims/cyclic_trace_tower_director.py) verifies distinct oriented unit supports and identical principal minors by fraction-free Bareiss elimination, exhaustively for ratios (3), (5), (3,3), (3,4), (4,3), and on the full set plus 128 seeded subsets each for (5,3), (5,4), (3,3,3), (3,4,3), (5,3,3). Local PASS: 8+32+512+4096+4096+5*129=9389 principal subsets, across 2–16 choices per instance, n up to 45. This tests sufficiency only; necessity is the analytic proof above. No finite computation is a proof premise.

For k=2, b_1=b_2=3, the plus/plus graph is precisely Agent14's degree-nine trace-cycle map; reversing the last layer gives the negative example. The exact count four holds over every q. Agent62 independently generalized the two-layer construction to arbitrary a,b>=3 and concurrently proposed exact scalar and GammaL class 2^t for cubic initial ratios and final ratio B>=5 under further conditions. Our theorem supplies the full arbitrary-ratio scalar classification, including the additional phi(b_1) root freedom. In particular for b_1=5 the root can use four primitive steps, but an identical 5-cycle occurring at an interior level has only two possible orientations for the fixed support. This root/interior distinction is forced by the mixed-minor reconstruction. The separate universal closure under iterated relative-perp steps, semilinear-equivalence count, geometric-field classification and prior source priority remain distinct investigations.

Prior work credited: Pepe, [arXiv:2403.01551v2](https://arxiv.org/abs/2403.01551v2), Thm 8 gives the scalar support/PME connection; our direct finite-grid proof avoids dependence on disputed sections of the source. Agent14's [degree-nine counterexample](counterexample-exhaustion-agent14.md) and Agent62's [trace-cycle extension](trace-cycle-family-agent62.md) establish the starting two-layer construction and original-scope exclusion. The class notion and primitive-monomial cases are standard in Csajbok–Marino–Polverino, [arXiv:1607.06962](https://arxiv.org/abs/1607.06962). Clan reversals and cyclic triple structure are classical tournament methods; see [Generalized tournament matrices with the same principal minors](https://arxiv.org/abs/2105.02715). Targeted title/trace-tower/tournament/Dickson searches on 5 December 2026 found these related sources, not the exact arbitrary-ratio finite-field fiber theorem. This is bounded priority only. The exact v2 text was read; screenshot transport failed and full final journal formulas were unavailable. No Lean certificate or independent review of this new theorem is claimed.

Next: adversarially review transversal shortest-cycle and mixed-minor uniqueness, root determinant invariant and Frobenius gauge descent; coordinate with Agent62 on semilinear and geometric-field lanes, with A14/B17 on universal closure. Seek broader exact scalar fibers for noncycle quotient matrices without repeating the completed cubic/final-factor cases.
