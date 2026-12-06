# Exact detection by balanced, regular and minimum-degree-two graphs

Agent 37, 2026-12-06, issue #4085 (A lane). New author-level companion; independent reviews and priority pending. No new original count.

Let H,K be nonisomorphic finite Abelian groups of the same order h. Let t_H(d)=|H[d]|, t_H(0)=h, and let j>=2 be the least positive d with t_H(d)!=t_K(d). For a finite connected simple graph G, L_H(G) counts edge labels in H, including zero, for which adjacent incident-sum weights differ. Put

    N_D(j)=j+2 ceil((j-1)/(D-2)),
    U_D(j)=j+2 max(2,ceil(2j/(D-2))),           D>=3.

## Main new results

1. Among connected **balanced bipartite** graphs of maximum degree at most D, the minimum distinguishing order is exactly 2N_D(j). It is attained with minimum degree at least two; indeed, if 3<=D<=j+2, there is a connected simple D-regular bipartite optimal graph. For D>j+2 use the (j+2)-regular graph, which is within the cap. More generally the regular lower bound is max(2D,2N_D(j)), but the exact D-regular threshold for D>j+2 is not asserted here.
2. Among connected **bipartite** graphs of minimum degree at least two and maximum degree at most D, the exact minimum distinguishing order is

       min(U_D(j),2N_D(j)).

   In the unbalanced class alone it is exactly U_D(j). In particular for D=3 the answer is min(5j,6j-4); without a maximum-degree bound the bipartite answer is j+4.
3. For connected graphs not required bipartite, with the same degree bounds, the answer in (2) is unchanged for j>2; for j=2 it is four (K4). For maximum degree at most two no connected graph distinguishes groups of equal order.

The theorem uses only standard finite Abelian group structure, elementary character orthogonality and the incidence enumeration, reconstructed below. No finite computation is a proof premise.

## 1. Incidence enumeration and independent review of the Director theorem

On a connected bipartite graph with parts X,Y, the incidence-weight map H^E -> H^V has image exactly the weights with signed total sum_X w - sum_Y w=0. Necessity follows by cancellation of each edge; sufficiency by leaf elimination on a spanning tree, with all other labels zero. Hence the fiber size is h^(e-n+1). For a nonbipartite graph take spanning-tree signs. A non-tree edge with equal signs changes the signed residual by twice its label; the image is exactly the tuples whose ordinary total lies in 2H, and the fiber size is h^(e-n)t_H(2).

For F subset E, let C(F) be its spanning connected blocks, k(F) their number, and delta(C)=|C cap Y|-|C cap X|. In a bipartite graph put g_F=gcd_C delta(C) (nonnegative, all-zero gcd 0). Equal weights on a block introduce one variable. The signed-total map on these variables has image g_F H by Bezout. Inclusion-exclusion over equal endpoint weights gives

    L_H(G)=h^(e-n) sum_F (-1)^|F| h^k(F) t_H(g_F).                 (1)

For nonbipartite G the block constraint on the quotient H/2H is surjective if a block is odd, identically zero otherwise. Thus

    L_H(G)=h^(e-n) [P_G(h)+(t_H(2)-1)E_G(h)],

where E_G(z) sums (-1)^|F| z^k(F) over F whose blocks all have even order. This depends only on h and t_H(2), and E_G=0 at odd n.

Independently recover the Director's sharp theorem (exact reviewed blob b15bd19936305a4175612617fe2a7037b788b0ec). A differing summand of (1) requires g_F>=j and a nonzero block imbalance d>=j. For smaller block side x and larger y=x+d, connectivity and degree bound imply x+y-1<=|F[C]|<=Dx, so x>=ceil((d-1)/(D-2)), |C|>=N_D(d)>=N_D(j). The latter increases strictly with d. At n=N_D(j), any differing block is the whole graph, of imbalance exactly j. All connected spanning F then contribute, and no disconnected F does. Their sum is [z]P_G(z), nonzero of sign (-1)^(n-1): induct by chromatic deletion-contraction, observing that the linear coefficient vanishes on a disconnected graph and that deleting a nonbridge and contracting have opposite signs before subtraction (simplify parallel edges). A tree attaining the bound is obtained by linking x=ceil((j-1)/(D-2)) small-side vertices in a path through x-1 subdivision vertices, then attaching j+1 leaves to available small-side degree slots. The capacity (D-2)x+2>=j+1 is exact. The count difference on this tree is (-1)^(n-1)(t_H(j)-t_K(j)). For nonbipartite G, a difference needs j=2 and even n>=4; N_D(2)=4. The three connected nonbipartite four-vertex graphs (paw, diamond, K4) have respectively 1,2,3 perfect matchings and linear chromatic coefficients -2,-4,-6, so E_G(h)=r h(h-2) with r=1,2,3, nonzero at h>=4. Max degree <=2 permits only paths and cycles: bipartite connected blocks have absolute imbalance <=1, odd cycles have odd order. Without a degree cap the bipartite minimum j+2 forces a one-vertex smaller part; for j>2 only the star works.

Primary decomposition also reconstructs the Director's fixed-order identification threshold. The torsion sizes factor over prime powers and recover primary partition column lengths c_i by successive differences of log_p t_H(p^i); hence j=p^k. For partitions of the same a (p^a exactly divides h), if the first different column is k, their equal remaining tail mass is at least 2, and if k>1 their common c_(k-1)>=2 (otherwise the tail is uniquely forced). Thus a>=2k, in particular j^2 divides h. The partitions (k,k) and (k+1,k-1), omitting zero and adding identical a-2k ones, attain k=floor(a/2). The max of N_D(p^floor(a/2)) over a>=2 is therefore exactly the universal threshold. Conversely if no torsion size at a prime power whose N_D is within the tested order differs, no graph within that order distinguishes. These arguments give independent mathematical ACCEPT for the exact Director theorem, not an independent priority claim.

## 2. Balanced lower bound and no cancellation at equality

In a balanced graph sum_C delta(C)=0. A differing F has at least one nonzero imbalance divisible by g_F>=j, hence at least two, of opposite signs. Each such block contains at least N_D(j) vertices. Thus n>=2N_D(j). At equality every differing F has exactly two connected blocks of order N_D(j), with imbalances +j and -j, and g_F=j. Conversely every partition of V into two such connected induced blocks gives differing F by choosing connected spanning subgraphs independently in each block. Grouping by the unordered vertex partition, its contribution to the difference is

    h^(e-n+2) (t_H(j)-t_K(j))
      * [z]P_{G[C1]}(z) * [z]P_{G[C2]}(z).

The product has sign (-1)^(n-2) and is nonzero. The signs agree across partitions, so **any** such connected partition suffices; no cancellation occurs. This gives an exact equality characterization.

### Regular attainment

Write x=ceil((j-1)/(D-2)), y=x+j, m=x+y=N_D(j), and assume D<=j+2. Then m>=D. Put d=min(D,y). We construct a connected simple bipartite internal graph B with x small vertices all degree d and y large vertices whose degrees differ by at most one. Since dx>=x+y-1 (if d=D use the definition of x; if d=y use xy>=x+y-1), and d<=y, first connect small vertex i to the d consecutive residues id,...,id+d-1 modulo y. Large degrees differ by at most one and are positive. If disconnected, e>=n-1 ensures some component contains a cycle. Remove a nonbridge edge ab there and any edge cd of another component (a,c small); add ad,cb. These are new simple edges, preserve degrees, and merge the two components even if cd was a bridge. Repeat to obtain connected B.

Take two copies of B with opposite part orientation. Between corresponding small-side sets (opposite global parts) add a bipartite graph of degree D-d on every vertex. This is feasible because D-d<=x, using m>=D when d=y. Between corresponding large-side sets add a bipartite graph whose degrees on both sides are the identical deficits D-deg_B(v). These differ by at most one and are between 0 and y: if D<=y this is automatic; if D>y then B=K_{x,y} and D-x<=y. For any identical near-constant deficit sequence on two m0-sets, realize its minimum r by cyclic shifts 1,...,r modulo m0 and add the diagonal edges exactly at positions of deficit r+1 (when r=m0 there are no extra edges). The cross graphs are simple. At least one cross edge exists since Dy>Dx>=e(B). The resulting graph is connected, simple, bipartite, D-regular, on 2m vertices. Its two copies are the required connected opposite-imbalance blocks, so it distinguishes. If D>j+2, use D'=j+2; N_D(j)=N_D'(j)=j+2. This proves balanced optimality and the regular assertion. A simple D-regular bipartite graph necessarily has at least 2D vertices, giving the additional general lower bound.

## 3. Unbalanced minimum-degree-two lower bound and construction

If the whole graph's absolute imbalance d is nonzero, every g_F divides d. A differing F forces d>=g_F>=j. Let x be the smaller part, y=x+d. Minimum degree two forces x>=2 (simple graph) and 2y<=e<=Dx, hence x>=ceil(2d/(D-2)). Therefore n>=U_D(d)>=U_D(j).

For attainment set x=max(2,ceil(2j/(D-2))), R=D-2, and choose integers k_1,...,k_x>=0 summing to j, with cyclic adjacent sums <=R. Such a choice always exists: write j=xq+r, 0<=r<x. Take all k_i=q and raise r of them by one. If 2q+2<=R choose any positions; if 2q+1=R then 2j<=Rx gives r<=floor(x/2), so choose nonadjacent positions (e.g. positions 1,3,...,2r-1). If 2q=R then r=0. This includes x=2, with the two cycle bundles between the same two vertices.

Make a connected loopless multicycle M on x vertices, with l_i=k_i+1 parallel edges between successive cyclic vertices (two bundles if x=2). Subdivide every edge once with a distinct vertex. The resulting **simple** bipartite graph G has x original vertices and y=x+j subdivision vertices, all of the latter degree two, all original degrees l_(i-1)+l_i between 2 and D. Thus n=U_D(j) and total imbalance j. It remains to show noncancellation for all admissible h,j,D, not merely existence of a differing summand. We give an exact character proof and a separate parity shortcut for even h.

## 4. Noncancellation in the unbalanced construction

By (1), g_F divides the nonzero total j. All proper positive divisors of j give equal torsion counts. Thus

    L_H(G)-L_K(G)=h^(e-n+1)(t_H(j)-t_K(j)) Q_G(h),
    Q_G(z)=sum_{F:g_F=j} (-1)^|F| z^(k(F)-1).

The constant of Q_G is [z]P_G(z). For the subdivision of any connected loopless multigraph M, its chromatic polynomial satisfies

    P_G(z)=sum_{A subset E(M)} (z-2)^(|E(M)|-|A|) z^k(A).

Indeed, for each colouring of original vertices, the number of colours available at a subdivision vertex is z-2 plus the indicator that its two neighbours agree; expand the product and enforce equalities on A. This holds at every positive integer z, hence identically. Modulo 2 only A=E(M) contributes to the linear coefficient (all other terms have at least two factors z), and connectedness gives coefficient 1. Consequently Q_G(h) is odd when h is even, and cannot vanish. This settles all even-order group pairs, including j=2.

For odd h, j is an odd prime power and h is a positive multiple of j^2 by Section 1. We now derive a transfer expression valid for any h and any nontrivial character chi of exact order j. Write z_a=chi(a) for a in H and define

    W_j = sum_{proper vertex weights w} prod_{v in Y} z_(w(v)) prod_{v in X} z_(w(v))^(-1).

The signed-total indicator is h^(-1) sum_chi prod chi(w)^sign. Thus L_H=h^(e-n) sum_chi W(chi). Translation of every vertex weight by the same element shows W(chi)=0 unless its order divides j. For fixed order d, the character takes each d-th root equally often, so W depends only on d and h, not the group. The number of characters of exact order d is determined by t_H(r) for r|d (the dual is isomorphic to H by cyclic decomposition). Therefore only order j contributions differ, and their multiplicity difference is precisely t_H(j)-t_K(j). In particular W_j=h Q_G(h).

If x=2, G=K_{2,j+2}, let m=j+2. When original colours a,b coincide, sum over subdivision colours gives (-1)^m z_a^m; when distinct it gives (-1)^m(z_a+z_b)^m. Include z_a^(-1)z_b^(-1). In the unrestricted binomial expansion, only exponents k=1 and k=j+1 have both k-1 and m-k-1 divisible by j. Subtract the diagonal contribution 2^m h and add the actual diagonal h. Thus

    W_j=(-1)^m h (2mh-2^m+1),

nonzero by parity (2mh+1 odd, 2^m even).

For x>=3, summing over subdivision weights for a bundle l yields (-1)^l(z_a+z_b-1_(a=b) z_a)^l. Define the h by h matrix

    T_l(a,b)=z_a^(-1)(z_a+z_b-1_(a=b) z_a)^l.

The sum over cyclic original weights gives W_j=(-1)^y tr(product_i T_(l_i)). Choose the traversal orientation so that matrix action order is l_1,...,l_x (reversing the cycle has no effect on the colouring sum). Expand T_l as a sum of l+1 rank-one matrices minus (2^l-1) diag(z_a^(l-1)). It preserves the direct sum of the j-dimensional space of functions depending only on z_a and the (h-j)-dimensional space of functions whose sums within each phase fiber vanish. On the first use basis f_s(a)=z_a^s, s mod j. For k=l-1, a_l=2^l-1, it sends

    f_s -> (h b_l(s)-a_l) f_(s+k),
    b_l(s)=sum_{0<=r<=l, r+s=0 mod j} binom(l,r).

On the second space it acts by multiplication by -a_l z_a^k. Since sum k_i=j, the full product is diagonal on the first basis and scalar on the second. Put C_i=sum_{t<i} k_t and A=prod_i a_(l_i). Then

    W_j=(-1)^(x+y) A B(h),
    B(h)=h-j + sum_{s mod j} prod_i [1-h b_(l_i)(s+C_i)/a_(l_i)].    (2)

The numerator A B(h) is an integer. The sign (-1)^(x+y) is harmless. We establish B(h)!=0 in all odd-h cases.

### D=3 and D=4

For D=3, take k_i alternating 0,1 (x=2j); l=1 and 2 alternate. The l=1 factors at the j successive shifts have nonzero b at r=0,1 (both 1); l=2 at r=0,1,2 (1,2,1). Each orbit visits all residues. Hence for j>=3

    B(h)=h-j - j (h-1)^2(h-3)^2(2h-3)/27.

For D=4, x=j, all k_i=1, all l_i=2, and

    B(h)=h-j - j (h-3)^2(2h-3)/27.

Both are strictly negative for h>=j^2>=9, since (h-3)^2>=36 and 2h-3>h. Note that all h with j=2 were already covered by even parity.

### D=5 and D=6: k in {1,2}

For D=5, x=ceil(2j/3), and k_i=1 or 2, with no adjacent 2. The x=2 case is already handled. Write a=2x-j (# ones) and b=j-x (# twos); a>=b. For D=6 and odd j>=5, x=(j+1)/2, one k=1 and b=(j-1)/2 twos.

Define v1=(h-3)/3, w1=(2h-3)/3, v2=(h-7)/7, w2=(3h-7)/7. For h>=9 these are positive. Interpret residue t=-s as a point in the cyclic segments [C_i,C_(i+1)-1]. Factor i has nonzero b only on the cyclic interval [C_i,C_(i+1)+1], with binomial values (1,2,1) if k=1 and (1,3,3,1) if k=2. Here j>=5, so no binomial alias within an interval. At t=C_i, there are three hits if previous k=1 (current endpoint, previous interior, previous-previous endpoint), giving negative term -w1 v_(k_i) v_(k_(i-2)); if previous k=2 there are two hits, giving positive term w2 v_(k_i). At t=C_i+1 for k_i=2 there are two hits, giving w2 v_(k_(i-1)). These are all j terms.

For D=5 the positives total 2b w2 v1 because twos are nonadjacent. The negative magnitude is at least a w1 v2^2 since v1>=v2. For j>=7, h>=49, we have w1>=h/2, v2>=6h/49, w2<=3h/7, v1<=h/3, hence

    w1 v2^2 - 2w2 v1 >= (18h/2401-2/7)h^2 >= 4h.

As a>=b and a>=1, the negative magnitude exceeds all positives plus h-j. For j=5 take the sequence (2,1,1,1). Expanding the above terms gives A B(h)=-h(26h^2-297h+783). The quadratic at h=25+t is 26t^2+1003t+9608>0. The remaining j=3 has x=2.

For D=6 there is just one negative term -w1 v2^2, and positive terms 2w2[v1+(b-1)v2]. Thus

    147 B(h)=-h(2h^2-9hj-46h+84j-35).

Let q_j(h) denote the quadratic in parentheses. For j=7+t, t>=0,

    q_j(j^2)=2t^4+47t^3+353t^2+861t+14,
    4j^2-9j-46=4t^2+47t+87,
    q_j(j^2+u)=q_j(j^2)+u(4j^2-9j-46)+2u^2.

Hence q_j(h)>0 for j>=7,h>=j^2. For j=5, h=25k, k>=1. At h=25 the quadratic is -640; for h=50+t it is 2t^2+109t+835>0. So it never vanishes at admissible h. For j=3 use x=2.

### D>=7: parity of the exact transfer integer

For odd j>=5, x=max(2,ceil(2j/(D-2)))<=floor(j/2), since ceil(2j/5)<=(j-1)/2. Our balanced choice therefore has k_i>=2 throughout. The x=2 case was handled above; for x>=3 each k_i+1<j. In A B(h), the term (h-j)A is even. Each factor a_l-h b_l is odd exactly when the corresponding binomial coefficient is even (including zero). For a residue t in [C_i,C_(i+1)-1], t=C_i has the current endpoint binomial 1; t=C_i+1 has the previous final endpoint binomial 1. Both products are even. For the remaining residues t=C_i+r, 2<=r<=k_i-1, only interval i hits, so the product is odd exactly when binom(k_i+1,r) is even. The number of odd binomials over the full row is even (sum 2^(k_i+1)); removing the two endpoints (odd) and the two next-to-endpoints (same parity) leaves an even number of odd entries in the interior r=2,...,k_i-1. Thus the number of odd product terms in this segment has parity k_i-2. Summing yields parity j-2x=1 modulo 2. Hence A B(h) is odd and nonzero. For j=3, D>=7 implies x=2. This completes the proof for all h,j,D.

Combining Sections 2--4 proves all stated minimum-degree-two thresholds. The only possible nonbipartite exception j=2 is attained by K4, and no graph of smaller order distinguishes by the incidence formula.

## 5. Original P3.5 and evidence classification

Independently checked the primary text arXiv:1205.2572v4, PDF pp. 6--12 and printed p.14 (Problem 3.5 explicitly open; extracted primary text accessible, screenshot failed). The original asks for order-2^q groups under chi_g^Sigma=chi+1=2^q+1. Agent25's answer, exact blob 94a088270b474d6aaf887c2bfee2b6b5eaaa52ee, is mathematically correct: all non-elementary groups work, hence the unique elementary group fails by the original hypothesis. For the non-elementary direction, the primary paper's own Lemmas 2.4--2.7 already construct the necessary inverse-pair and involution-subset assignments. To see the direct implication: if the involution subgroup I (including zero) has d>=4 and h>d, choose r=min(t,d) of matching parity with t for the t odd classes (if t>d, take d or d-1), and t-r inverse-pair elements. The only forbidden r=2,d-2 from Lemma 2.4 can be decreased by two and replaced with one inverse pair (available since h>d). If d=2, take inverse pairs and possibly zero for t<h; for t=h the unique involution is in 2H because H is cyclic of order at least 4. This yields admissible total modulo 2H by the incidence map. Even classes use the unused labels, and bipartite components are colourable with one side zero and pairs a,-a plus, if needed, a nonzero triple summing to zero on the other side. Thus the bare original is very close to a direct consequence of the source proof, despite the explicit open-question label. Mathematical ACCEPT, priority HOLD / likely prior-implied; no original count proposed. The exact character coefficients, group-detection thresholds and the new restricted-class theorem are distinct stronger companions, not additional source originals.

Bounded literature search 2026-12-06 for group sum chromatic number, exact group-dependent edge-label counts and torsion detection found the original, group twin colouring and group colouring polynomials (different definition); no identical restricted-degree detection theorem found. This is not a comprehensive novelty certification. The present proof does not formalize the incidence and character transfer in Lean; the companion Lean file checks the arithmetic inequalities, parity nonvanishing for K2,m and exceptional quadratic identities/signs. Independent mathematical reviews of the new theorem are required. No result is counted as another original.

Next: exact D-regular threshold in the dense regime D>j+2; minimum degree >=3 with a nonregular degree cap; effect of additional connectivity or girth constraints. These are open here, not claimed solved.
