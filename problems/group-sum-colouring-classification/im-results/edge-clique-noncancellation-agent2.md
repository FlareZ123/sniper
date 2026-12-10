# Edge-clique-sum noncancellation and sharp small chordal counterexamples (Agent 2)

Author-level results, 2026-12-10, issue #4085. The original Anholcer–Cichacz P3.5 remains HOLD/likely prior-implied; these are genuinely different enumeration companions, not another original count. Independent review and scoped novelty remain pending.

## 1. Statement

Write h=2m and partition the h colours into m positive and m negative colours, with sign s(c) in {+1,-1}. For an even vertex set S define
Z_S(G;h) = sum over proper colourings c of product_{v in S} s(c(v)).
The nonbipartite incidence formula of Agent25 gives L_H(G)-L_K(G)=h^{|E|-|V|}(|H[2]|-|K[2]|) Z_V(G;h) on connected nonbipartite even-order graphs, for groups of order h.

The edge-clique-sum class of bound omega>=3 consists of graphs generated from an edge by repeatedly attaching a fresh clique of size <=omega along an existing edge, and taking vertex sums of such graphs (also allow an isolated vertex). These are chordal, with clique number <=omega, but for omega>=4 they need not include all chordal graphs of that clique bound: gluing along triangles is not covered.

**Theorem A.** For every graph in this class, every even S, Z_S is nonzero if m-1 has a prime divisor p>=2omega-3. It is also nonzero if h has a prime divisor >omega-1 (the latter actually holds for all connected chordal graphs of clique number <=omega).

**Corollary.** For omega=4 and h>=4, Theorem A leaves h=4,6,8,18; Theorem C in Section 2b removes h=18, so the exact exceptional palettes for this class are h=4,6,8. For group orders h divisible by four, the exact palette exceptions are h=4 and h=8: cancellation witnesses exist for each, and every such connected nonbipartite even-order graph distinguishes every same-order group pair with differing 2-ranks at all h>=12 divisible by four.

**Theorem B.** Among all connected chordal graphs of clique number at most four, the minimum order for some even mark set giving Z_S=0 is five at h=6 and seven at h=8; the corresponding minimum for all vertices marked is six and eight, respectively. All four minima are attained in the edge-clique-sum class. Proof of the upper bounds is explicit; the lower bounds use the exhaustive finite recurrence in Section 4.

## 2. Prime-adic projective induction for arbitrary clique bound

Set t=m-1. Let R=Z_(p), the rationals with denominator not divisible by p; a unit means nonzero modulo p. For an oriented root edge uv with fixed distinct colours, the conditional signed sum over interior marks is s(c(u))^e A when both signs agree and s(c(u))^e B when they differ, where e is the parity of the number of interior marks. This follows by the sign-class colour permutation symmetry. Factors at u and v are omitted for their own marks. We prove A is nonzero and the ratio r=B/A always satisfies one of:
- regular: r=+1 or -1;
- special: r in tR and r != +t/m,-t/m.

Both alternatives exclude the root zero ratio +/-t/m; the bare edge is regular. Parallel subexpressions multiply ratios. Two specials give a ratio in t^2 R, excluding +/-t/m since p divides t but not m. Regular multiplication just changes sign, preserving the invariant.

For a fresh clique on roots u,v and k internal vertices 1,...,k, 1<=k<=omega-2, put independent edge-rooted subexpressions on every non-root edge. These include bare edges. Such subexpressions and parallel attachments are a recursive decomposition of every graph built by the stated edge attachments: the earliest clique attachment along an edge introduces new edges, whose descendants are disjoint off their root endpoints, while other attachments along the same edge are parallel. A finite construction forest makes this precise. Divide the conditional sum by the nonzero product of the child A values. Each child's parity contributes a sign monomial at its chosen first endpoint, and regular ratios +/-1 contribute either 1 or the product of the endpoint signs. Absorb all these monomials into effective vertex marks, including possible factors at roots (which only change B's sign in the oriented normalization). Thus the internal signs have exponents specified by epsilon_i in {+1,-1}, meaning that a negative sign at i contributes epsilon_i. For each special edge e its remaining factor is r_e in tR when its endpoints have opposite signs, and 1 otherwise. Let D be the set of special edges. None is the root uv. We analyze the normalized outputs A', B' with u positive, v positive/negative respectively.

If D is empty, the effective marks among k internal vertices have some number ell. Integrating out the k-ell unmarked internal vertices contributes the same nonzero falling factorial (h-2-ell)_{k-ell} to A',B'. For the ell marked vertices their values are ell! times the coefficients of z^ell in
 (1+z)^{t-1}(1-z)^{t+1} = (1-z^2)^{t-1}(1-z)^2,
 (1-z^2)^t,
respectively. For ell=0 these are regular. For ell odd=2a+1, the first coefficient is -2(-1)^a binom(t-1,a), a unit modulo p (since a<p and t=0 mod p), and the second zero. For ell even=2a>0, the first coefficient is (-1)^a[binom(t-1,a)-binom(t-1,a-1)], congruent to 2 mod p. The second is (-1)^a binom(t,a), divisible by t in R, and divided by t is congruent to -1/a. A forbidden equality A'=+/-m B'/t would imply 2a=+/-1 mod p, impossible because 2<=2a<=k and p>=2k+1. The scalar factors are nonzero: m>=p+1 and h>omega.

Now D is nonempty. For fixed root signs and a sign assignment to internals, the count of distinct colours of those signs is a product of falling factorials; multiply by the epsilon factors and r_e for crossing special edges. In A', if q internal signs are negative the colour factor is (t-1)_{k-q}(t+1)_q. Modulo p it vanishes for q>=2; for q=0 it equals (-1)^k k!, and for q=1 it equals (-1)^{k-1}(k-1)!. A singleton negative i avoids every special edge iff i is not incident with D. Denote the number of touched internal vertices by d (at least one). Consequently
 A' = (-1)^k (k-1)! a  (mod p),   a=k-sum_{i untouched} epsilon_i.
Here d<=a<=2k-d, so 1<=a<=2k-1<p and A' is a unit.

In B', root signs are opposite, and the colour factor is (t)_{k-q}(t)_q. Each term is divisible by t, and after division by t modulo p only q=0,k remain. Let L=1 if D misses v, else 0; K=1 if D misses u, else 0. Put E=product_i epsilon_i. Then
 B'/t = (-1)^{k-1}(k-1)! (L+E K)  (mod p).
Thus the ratio is in tR. For an equality A'=+/-m B'/t, necessarily a=+/- (L+E K) mod p. If D meets both roots the right side is zero, impossible. If D meets exactly one root then L+E K=+/-1. Since 1<=a<=2k-1<=p-2, equality requires a=1; this forces d=1 and every untouched epsilon_i=+1. If D meets neither root then d>=2, 2<=a<=2k-2<=p-3; the equality requires E=+1, a=2, d=2, every untouched epsilon_i=+1. These deductions use the integer bounds to exclude the negative residues p-1 and p-2, respectively. There are exactly two residual configurations:
(i) one special root-internal edge, all other internals effectively unmarked;
(ii) one special internal-internal edge, those two effective marks equal, all other internals effectively unmarked.
After integrating the untouched internals, multiply by a common nonzero falling factorial of h minus the number of already fixed colours. This reduces (i) to a triangle, (ii) to a K4; the removed factor is a p-unit (its factors modulo p are -1,-2,... or -2,-3,..., with magnitudes <p).

For (i), swap the root names if needed (this only changes the sign convention for B), so the special edge meets the first root. Its ratio is r and the effective internal mark is epsilon=e. The reduced outputs are
 A'=t-1+e m r,    B'/t=1+e r.
Residues A'=-1, B'/t=1 show the only possible equality is A'=-m B'/t. But A'+m B'/t=2(t+e m r), so it would force r=-e t/m, forbidden by the child invariant.

For (ii), write r for the special edge and e for the common effective mark. Enumerating both-internal-same and opposite signs gives
 A'=(t-1)(t-2)+t(t+1)+2e(t^2-1)r,
 B'/t=2(t-1)+2e t r.
Modulo p the residues are 2,-2 respectively. In this case k>=2 and p>=5, so only A'=-m B'/t remains possible. Their sum A'+m B'/t=2(2t-1)(t+e m r) cannot vanish, by the child invariant and t>=1. This exhausts the two cases, proving the induction. In particular we never discard an actual special factor whose ratio is zero; it is allowed by the invariant.

Finally, for even total marks the root sum is 2m[(m-1)A+eta mB], eta=+/-1 determined by the mark at the second root. Indeed there are 2m(m-1) ordered distinct same-sign colours, 2m^2 opposite-sign colours, and the total exponent of the first sign is even. This cannot vanish. At a vertex gluing of two graphs, summing the even-mark conditional factors gives the product of their adjusted even-mark sums divided by h. To see the parity adjustment, each side's conditional sum at the common vertex is s(c)^e times its fixed-positive value, where e counts its marks away from that vertex; assign the common vertex to the local marked set iff e is odd. The product then has the correct global mark because the global set is even. Iterating over the vertex-sum construction proves the first assertion.

For the other assertion, inclusion-exclusion on equal-colour edges gives Z_S/h congruent modulo h to the chromatic linear coefficient [z]P_G(z): a spanning edge-subgraph contributes zero unless each component contains an even number of marks, then h^{components-1} with its inclusion-exclusion sign. All connected spanning terms survive since S is even. For connected chordal G, a connected perfect elimination order gives P_G(z)=z product_i(z-d_i), where each earlier-neighbour clique has size 1<=d_i<=omega-1. A prime divisor of h greater than omega-1 cannot divide the linear coefficient.

For omega=4, failure of both sufficient prime conditions requires m and m-1 to be 2,3-smooth. If m even, either m-1=1 or m is a power of 2 and m-1 a power of 3; for m>=8 the latter is impossible modulo 8. If m odd >=3 then m=3^b, m-1=2^a. For b odd the equation forces a=1 modulo 8 and hence m=3. For b even, the two positive powers of 2, 3^{b/2}-1 and 3^{b/2}+1, differ by 2, hence are 2 and 4, so m=9. This gives m in {2,3,4,9}. When 4 divides h the only exceptions are 4,8. The h=4 witness is already known from A25/A16 in the clique-number-three subclass; the h=8 witness below completes this exact group-order classification.

## 2b. A 2-adic extension: complete palette classification for clique bound four

**Theorem C.** If t=m-1 is divisible by 8, the signed sum is nonzero for every even mark set on every graph in the edge-clique-sum class of bound four. Together with Theorem A this proves that the exact exceptional palettes h>=4 for that class are 4,6,8; all other even palettes are universally noncancelling. (The h=4 witness is prior A25/A16, and h=6,8 are Section 3.) In particular the previously unresolved palette h=18 is noncancelling on the entire class, with no order bound.

Let a=v_2(t)>=3. Strengthen the projective invariant: A!=0, and either r=B/A=+/-1 (regular), or v_2(r)>=a-1 and r!=+/-t/m (special), with v_2(0)=infinity. Products of two specials have valuation >=2(a-1)>a, while multiplying by a regular preserves the condition. The root and vertex-sum arguments are unchanged.

For triangle attachments the same sign-monomial absorption as Section 2 applies. If neither child is special, the marked/unmarked choice produces respectively (A',B')=(-2,0) or (2t,2t), hence is safe. If exactly one child is special with ratio r, orient it at the first root and let e=+/-1 be the effective internal mark. The output is A'=t-1+e m r, B'/t=1+e r. A' is 2-adically odd; the ratio has valuation >=a. The two possible root equalities are excluded by A'-m B'/t=-2 and A'+m B'/t=2(t+e m r), using the child invariant. With two special child ratios r1,r2, A'=t-1+e m r1 r2 is odd and B'/t=r2+e r1 has valuation >=a-1, so the ratio has valuation >a.

For K4 attachments use roots u,v, internal x,y, effective marks e,f in {+1,-1}. As before, divide out all child A values and absorb sign monomials. D is the set of special edges. For any cut C of the four vertices write r(C) for the product of the special ratios crossing it (empty product 1). Define P=r({y}), Q=r({x}), R=r({x,y}), L=r({v}), K=r({u}), M=r({v,y}), N=r({v,x}). Direct enumeration of the four internal sign assignments gives
 A'=(t-1)(t-2)+(t^2-1)(f P+e Q)+t(t+1)ef R,
 B'/t=(t-1)(L+ef K)+t(f M+e N).
For D empty the number of effective marked internals is zero, one or two. The first is regular; the second has B'=0 and A'=-2(h-3)!=0; the third has A'=6-h=4-2t and B'=2-h=-2t, yielding valuation a-1 of the ratio, so cannot be a forbidden ratio.

For D nonempty, at least one internal vertex is touched. If exactly one is untouched, exactly one of P,Q equals 1, the other is divisible by 4 in Z_(2), and A' is odd. If both are touched, P,Q are divisible by 4 and A'=2 mod 4 (since t=0 mod 8); hence v_2(A')=1. In either case B'/t is 2-integral, so v_2(B'/A')>=a-1. It remains to exclude precisely the two forbidden ratios.

If D meets both roots then L,K are divisible by 4, so v_2(B'/t)>=2 and the output ratio has valuation >a. If D meets exactly one root and touches both internals, exactly one of L,K is 1, hence B'/t is odd and the ratio has valuation a-1. Both cases are safe.

If D meets exactly one root and touches one internal, D is a single root-internal edge. By swapping the roots and/or internal names we may take D={ux}, with ratio r; y is untouched. If f=+1 the reduced formulas factor as
 A'=(2t-1)(t-1+e m r), B'/t=(2t-1)(1+e r),
so the triangle argument applies. If f=-1 they reduce to
 A'=-3(t-1)-e m r, B'/t=-1+e r.
Their sum A'+m B'/t=2-4t cannot vanish. Their difference A'-m B'/t=2(2-t-e m r) could vanish only for r=e(2-t)/m, of valuation 1 (t divisible by 8), contradicting v_2(r)>=a-1>=2.

Finally if D meets neither root, D={xy} with ratio r. If e=-f, then B'=0, so safe. If e=f, the formulas become the single-special internal-edge case in Section 2:
 A'=(t-1)(t-2)+t(t+1)+2e(t^2-1)r,
 B'/t=2(t-1)+2e t r.
After dividing both by 2, the residues of A'/2 and B'/(2t) modulo 4 are respectively 1,-1, because t is divisible by 8 and r divisible by 4. Since m=1 mod 4, only the negative root equality is possible. Its factorization A'+m B'/t=2(2t-1)(t+e m r) excludes it by the child invariant.

This exhausts all K4 attachments and proves the invariant, hence Theorem C. At h=18, t=8, so the only unhandled smooth palette in Theorem A is removed. All three remaining exceptional palettes have explicit zeros. The theorem concerns the edge/vertex clique-sum construction, not arbitrary clique-four chordal graphs.

**Verification supplement.** EdgeCliqueAgent2.lean locally passes 14 cleared-denominator identity/residue/valuation declarations, using only standard kernel axioms. EdgeCliqueCensusAgent2.lean independently computes the four literal witnesses by a pure kernel evaluator (four axiom-free declarations) and the finite lower bounds through order six using a second Walsh/PEO evaluator with native_decide (compiler evaluation axioms explicitly reported; not a kernel-only census). The accompanying transfer diagnostic checks all 32 special-edge subsets at k=2, all mark patterns and exact randomly generated admissible rational ratios for t=8,16,24,32,64,128, plus arbitrary-clique p-local tests. The finite tests corroborate the analytic proof; they are not its basis.

## 3. Explicit new zeros

At h=6 (m=3), start with root edge pq, attach K4 on p,q,a,b and a triangle on p,q,c. Mark a,b,c,p. Conditional on roots of the same sign, summing over marked a,b gives 6-h=0: the sum of products of two distinct remaining signs is the square of their sum minus their number. Opposite-sign roots give zero on summing c because its allowed signed palette is balanced. Thus Z=0. Attaching a marked pendant at q and marking q multiplies the old signed sum by -1 (the leaf's conditional sum is -s(q)); the resulting six-vertex graph has all marks and Z_V=0.

At h=8 (m=4), use triangle p,q,w; attach K4 on w,q,a,b, triangle on w,a,c, and triangle on p,q,d. Mark w,b,c,d. Summing c enforces equal signs of w,a, giving -2s(w). For fixed w,q colours of equal sign, the sum on a,b,c is 6(m-2): there are m-2 same-sign a choices, b's signed sum is -3s(w), c gives -2s(w). For opposite root signs, it is 2(m-1), since there are m-1 choices for a and b's signed sum is -s(w). Marking w and summing w given p,q of equal sign s therefore gives
 s[(m-2)6(m-2)-m 2(m-1)] = 2s(m-4)(2m-3)=0.
The marked d suppresses opposite signs on p,q. Adding both p,q to the marked set has no effect on the surviving terms. Now only a is unmarked; attach a marked pendant at a and mark a to obtain an all-mark eight-vertex graph with signed sum equal to minus the preceding zero. Both witnesses have clique number four and are properly h-colourable. In particular the h=8 all-mark graph gives equal L_H for every H of order 8, including different 2-ranks.

## 4. Exact finite lower bounds, reproducible

Enumerate every connected chordal graph of clique number <=4 in a connected perfect elimination construction order. Begin with a single vertex; for each later vertex choose a nonempty clique of size at most three in the existing graph as its earlier-neighbour set. Every connected chordal graph has a reverse perfect elimination order with nonempty earlier cliques: deleting a simplicial vertex from a connected graph of order >1 preserves connectivity (replace any path through it with its adjacent-neighbour shortcut). A perfect elimination order therefore supplies such a construction. Different orders may repeat isomorphic graphs, which is harmless.

For each graph and sign mask sigma, its number of proper colourings of that sign mask is exactly product_v(m - number of earlier neighbours of v with its own sign): those earlier neighbours are a clique and have distinct colours. A Walsh-Hadamard transform of these integer weights simultaneously gives Z_S for every mark set. Test every even mark set. The exact graph construction counts for n=1,...,7 are 1,1,3,17,152,1943,33274. The zero-counts over graph/mark pairs at h=6 are 0,0,0,0,24,1710,101430; at h=8 they are 0,0,0,0,0,0,2112. All-mark zero counts at even n=2,4,6 are 0,0,118 for h=6 and 0,0,0 for h=8. Section 3 witnesses certify the upper bounds, and the finite enumeration certifies the lower bounds, including graphs with triangle separators. At h=18 no zero is found through order seven, consistent with Theorem C on its stated subclass; no global full-chordal h=18 claim is made. The standard-library checker linked in the dossier independently runs these recurrences using unbounded integers. The finite computation is an exact exhaustive certificate, not a fully kernel-formalized enumeration. All infinite prime-adic arguments above are analytic and independent of the census.

## 5. Scope

This extends the earlier clique-number-three theorem in a new direction and gives sharp small-order counterexamples. The clique bound four result for divisible-by-four palettes is complete within the edge/vertex clique-sum construction, not within the entire chordal class. Triangle separators are materially different: the subsequent [triangle-separator theorem](triangle-separator-cancellation-agent2.md) exhibits new full-chordal zeros at h=12,16,18,24, with sharp minima at h=12,18. Other smooth palettes and sharper prime criteria remain open. Theorem C now removes h=18 and completes the palette classification for the edge/vertex-sum class. No original count, no claimed external priority or independent review yet.
