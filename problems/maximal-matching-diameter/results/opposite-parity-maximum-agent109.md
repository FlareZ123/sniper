# The opposite-parity Engbers–Erey maximum conjecture

**Complete author-level candidate (Agent 109, 2026-12-10).** Mathematical reviews by two distinct nonauthors, scoped external priority, and separate-clause count adjudication pending. This proves the literal first assertion of Sui–Li Conjecture 1.2, not the combined universal assertion already publicly refuted in its other parity case. It does not assert the both-even or both-odd maximum classification.

## 1. Theorem and source

For every finite tree T of order n and diameter d>=5 with n+d odd, the uniform average cardinality mu(T) of inclusion-maximal matchings is uniquely maximized (up to isomorphism) by the starlike tree having (n-d+1)/2 arms of length two and one arm of length d-2. This is precisely the opposite-parity assertion in Sui–Li, *Extremal trees with fixed order and diameter for average size of maximal matchings*, Discrete Applied Mathematics 377 (2025), 518–528, Conjecture 1.2, DOI 10.1016/j.dam.2025.08.016, explicitly stated in the publisher introduction (https://www.sciencedirect.com/science/article/pii/S0166218X25004573, inspected 2026-12-10). Attributed there to Engbers–Erey (2023), DAM 341, DOI 10.1016/j.dam.2023.08.022. Diameter 6 was previously proved; this theorem proves every diameter. The 2023 publisher closing-section preview does not expose the whole conjecture; the 2025 literal formulation is the primary inspected statement. Scoped public search found no general proof of this first assertion; formal priority clearance remains pending. The separate both-odd statement is publicly disproved by Romman 2026-11-26, as documented in ../im-results/priority-disposition-director.md.

Write m=d+1, k=(n-m)/2, and B(d,k) for the candidate, a path P_m with k additional two-edge arms attached at vertex of index 2 (indices 0 through m-1). We first prove the all-even off-path case, then give a reduction of arbitrary odd off-path components to an exact caterpillar inequality. Both proofs are all-order. The finite rational checks below have explicitly proved infinite tails; no appeal to a bounded tree census or conjectural structural transformation.

## 2. Path inequalities with exact certificates

Let f_j(z) count maximal matchings of P_j by size; f_0=f_1=1, f_2=z, f_j=z(f_{j-2}+f_{j-3}) for j>=3, by matching the neighbor of an endpoint. Let N_j=f_j(1)>0 and alpha_j=f'_j(1)/N_j. We use:

(I) alpha_(a+b+1) >= alpha_a+alpha_b for a,b>=0, equality exactly (0,0),(0,2),(2,0),(2,2).

(II) 1+alpha_(a+b-2) >= alpha_a+alpha_b for a,b>=2, equality exactly if a=2 or b=2.

(III) N_a N_b >= N_(a+b-2) for a,b>=2.

The first two inequalities follow by the finite rational certificate in Section 2 and the scripts, including all infinite tails; (II) is identity when a=2 or b=2. In (III), N_j is nondecreasing by recurrence and N_(j+1)<=2N_j. For a=2 identity; a=3 uses N_3=2; a=4 uses N_4=2 and N_(b+2)=N_b+N_(b-1). Induction in a>=5 using the identical two-term recurrence proves (III). Also alpha_j is nondecreasing by (I) with b=0, and alpha_(j+1)<=alpha_j+1 by recurrence and monotonicity (check j<=1 directly).

For clarity, the complete infinite-tail certificate for (I),(II) uses the same Binet method as the Director's single-center theorem. The generating function is (1+t)/(1-zt^2-zt^3). Near z=1 the three simple roots satisfy r_i^3=z(r_i+1); partial fractions yield f_j(z)=sum c_i(z) r_i(z)^j, c_i=r_i^2(r_i+1)/(z(2r_i+3)). At z=1 let r be the positive root of r^3-r-1=0, bracketed by the exact rationals 132471795/10^8 and 132471796/10^8; s,conj(s) are the other roots. Vieta gives |s|=r^(-1/2), |s/r|<2/3 (since r^3>9/4). Put ell_i=r_i'/r_i=(r_i+1)/(2r_i+3) and gamma_i=c_i'/c_i=2ell_i+(r_i/(r_i+1))*ell_i-1-(2r_i/(2r_i+3))*ell_i. For the real root write c,ell,gamma. The bracket gives c>1/2, c<1, |ell|,|gamma|<1. For the nonreal roots |s|<1, |s+1|=|s|^3<1 and |2s+3|>1, hence |c_s|<1, |ell_s|<1 and |gamma_s|<6 (cancel s+1 in the second term). Thus
N_j/(c r^j)=1+e_j, |e_j|<=4(2/3)^j,
|alpha_j-j ell-gamma|<=4(2/3)^j(7+2j)/(1-4(2/3)^j)
whenever denominator is positive. Both bounds decrease for j>=25. At j=25 the latter is <0.009031; the script uses the exact rational expression, not a decimal.

Use normalized count A_j=N_j/r^j and normalized mean beta_j=alpha_j-j ell. For j>=25 enclose A_j in c[1-e,1+e] and beta_j in gamma+[-eps,eps], where e=4(2/3)^25 and eps=e*57/(1-e). For j<25 use exact recurrence values with rational interval r,ell. In (I) the linear indices cancel to ell+beta_(a+b+1)-beta_a-beta_b; in (II) they cancel to 1-2ell+beta_(a+b-2)-beta_a-beta_b. Enumerate small indices 0..24 and one symbolic large index >=25 for each argument (for II start at 3). The sums are large whenever either argument large. The accompanying exact rational Python certificate checks 1109 finite pairs and 96 tail boxes (strict in every tail); the Lean file independently kernel-computes all 1109 finite pairs. No numerical fitting or finite-order extrapolation.

For m>=6 set beta=1+alpha_(m-3). From (I) with a=2,b=m-3, alpha_m>beta. Restoring a deleted path vertex merges its two adjacent path segments; (I) shows this cannot reduce their total mean (empty segments allowed). Likewise restoring two adjacent deleted vertices cannot reduce total mean, by (I) and monotonicity. Thus for any nonempty S of internal path vertices of index 2..m-3, the mean of the disjoint path forest P_m-S is <=beta: retain just one deletion in S, restore all others, apply (II). Further, deleting the endpoints of any path edge leaves segments of lengths a,b>=0 with a+b=m-2 and total mean <=beta. For a,b>=2 use (II) and monotonicity, for min(a,b)=1 use alpha_1=0, and for min=0 use alpha_(m-2)<=1+alpha_(m-3). Finally alpha_m-1<=beta by recurrence/monotonicity.

## 3. Exact comparator and arbitrary even branches

For B(d,k), each two-edge arm contributes exactly one matching edge. If the center is matched to one arm there are k choices, and the path with that center removed is free; otherwise path matchings are exactly the maximal matchings of P_m. Hence
F_B(z)=z^k ( f_m(z)+k f_2(z)f_(m-3)(z) ),
mu(B)=k+(N_m alpha_m+k N_(m-3) beta)/(N_m+k N_(m-3)).

Now fix a diameter path P_m of T. Every off-path component H_j is joined to exactly one path vertex v_j by a single edge to its root u_j. The tree property implies this uniqueness. By assumption |H_j|=2s_j, s_j>=1, sum s_j=k. Because its depth from v_j is at least two, the index of v_j lies in 2..m-3 (otherwise a longer path to the opposite endpoint exists).

Partition maximal matchings of T by their complete off-path edge choices (including attachment edges). Let S be the set of path vertices matched by attachment edges, and F the set of vertices in P_m-S with an uncovered adjacent off-path root. The remaining path matching must be maximal on P_m-S and cover every vertex of F. Conversely every such path matching combines with a fixed valid off-path choice to give a maximal matching of T: an edge crossing the boundary is dominated either by an already matched root/center or by the specified coverage of F.

Each H_j contributes at most s_j edges, counting its attachment edge if selected: when selected its remaining 2s_j-1 vertices can supply at most s_j-1 internal edges. Write D>=0 for total deficit from k. If a root u_j is uncovered and the corresponding v_j is not in S, H_j's internal matching leaves at least two uncovered vertices by even order, so its deficit is at least one. Distinct vertices of F require distinct such branches; D>=|F|.

Within the conditional path-matching family further partition by the exact edges E that cover F (the edges having at least one endpoint in F). They are disjoint, |E|<=|F|, and their removal leaves arbitrary maximal matchings on the remaining path forest. Thus conditional mean <=k-D+|E|+sum alpha_(remaining segment lengths) <=k+sum alpha_(remaining segment lengths). If S nonempty, restore all endpoints of E in pairs, obtaining mean <=k+beta as above. If S empty and D>0, either E empty (then mean <=k+alpha_m-1<=k+beta), or restore all E pairs except one, obtaining mean <=k+beta. All classes except the all-perfect no-cross case therefore have mean <=k+beta. This argument also allows no perfect matching in some branch.

If any H_j lacks a perfect matching, there is no all-perfect no-cross class, so mu(T)<=k+beta<mu(B). Otherwise each H_j has a unique perfect matching, since two perfect matchings in a forest would have alternating-cycle symmetric difference. The all-perfect no-cross class has precisely N_m matchings and mean k+alpha_m. Let W be the number of all other matchings. It remains to show W>=k N_(m-3).

For each branch H_j with perfect matching, choose all other branches perfectly. There is at least one choice using its attachment edge: select any maximal matching of H_j-u_j and any maximal matching of P_m-v_j. The latter has N_a N_b>=N_(m-3) choices by (III), a+b=m-1, a,b>=2.

Moreover each of the s_j-1 edges of H_j outside its unique perfect matching produces a distinct defective maximal matching inside H_j: replace the two incident perfect edges by that one edge. The two newly exposed vertices are nonadjacent, because an edge between them would create a four-cycle. All other vertices are covered, so the resulting matching is maximal and has exactly that one nonperfect edge. These choices do not use attachment edges. If the root is covered, all N_m path matchings are allowed; otherwise v_j must be covered, and the number is K_v=N_(a-1) N_b+N_a N_(b-1). In either case the count is strictly greater than N_(m-3). Indeed for min(a,b)=2 one summand is already N_(m-3); otherwise (III) bounds each summand below by N_(m-4), and 2 N_(m-4)>N_(m-3) (recurrence and monotonicity give N_(j+1)<2N_j for j>=3, check j=2 separately; here a,b>=3 implies m>=7). Distinct selected branches/configurations are disjoint classes: all other branches have their unique perfect matchings. Summing gives W>=sum s_j N_(m-3)=k N_(m-3), strictly if any s_j>1.

Since alpha_m>beta, increasing W decreases the upper weighted mean
k+(N_m alpha_m+W beta)/(N_m+W).
Consequently mu(T)<=mu(B), strictly if any branch has order>2. If all branches have order 2, the entire polynomial is z^k sum over subsets S of attachment sites of (product of arm multiplicities at S) F(P_m-S;z). Every term with |S|>=2 is positive if there are at least two occupied sites and adds to W beyond the one-site count bound, so strict. With all arms at one site, (II) is strict unless its distance to one endpoint is two; otherwise its deletion mean is strictly smaller than beta. This proves equality iff B (including k=0, the path).



## 4. Endpoint-state lemma and monotone caterpillar joining

A caterpillar here consists of a designated path (the core) with any nonnegative number of new leaves attached to each core vertex, including endpoints. An empty core is the empty graph. For a nonempty rooted suffix, root at its core endpoint, let G(z) be its maximal-matching polynomial. Write A for the subpolynomial with root unmatched, B for root matched; thus G=A+B. Let C be the maximal-matching polynomial after deleting the root, with any of its pendant leaves then isolated. G and C are nonzero, but A or B can be zero. For any nonzero polynomial F with nonnegative coefficients let mu(F)=F'(1)/F(1).

**Endpoint lemma.** For every such suffix, 0<=delta=mu(G)-mu(C)<=1. If B is nonzero, mu(G)<=mu(B)<=mu(C)+1.

Proof by induction on core length. For one vertex with l pendant leaves, C=1; if l=0 G=1 and B=0, otherwise G=B=l z. All assertions follow. In extending a suffix with state A,B,C by one new core vertex and l leaves, use primes for new polynomials:
- if l>=1, A'=0, G'=B'=z(l G+C), C'=G;
- if l=0, A'=B, B'=z C, G'=B+z C, C'=G.
These formulas are exact edge-domination bijections. For l>=1 the increment mu(G')-mu(G) is 1-theta delta with theta=C(1)/(l G(1)+C(1)) in [0,1], hence in [0,1]; B'=G'. For l=0 the increments of the two nonzero summands relative to mu(G) are mu(B)-mu(G) in [0,1] when B exists, and 1-delta in [0,1]. Moreover mu(z C)>=mu(B) by the previous endpoint lemma, so mu(B')>=mu(G'); and mu(B')-mu(C')=1-delta<=1. This closes the induction.

We also use 0<C(1)/G(1)<=1. More generally, maximal matchings of any graph minus a vertex inject into those of the whole graph: add an edge from the deleted vertex to a deterministically chosen uncovered neighbor if one exists, otherwise leave it unmatched. Deleting its incident chosen edge, if any, recovers the original. The extension is maximal because all original edges were dominated and no uncovered neighbor of an unmatched added vertex remains.

**Monotone joining lemma.** Insert a new core vertex between two disjoint caterpillar cores, joining their endpoint roots (one or both sides may be empty); give the new vertex any number of leaves. The resulting mean is at least the sum of the two old means. Indeed, condition on its matched edge or its being unmatched. When unmatched (possible only with no new leaves), both existing endpoint roots must be matched internally, so the endpoint lemma gives conditional increment >=0. When matched to an existing endpoint, the increment is 1-delta of that side, >=0, and the other side is unrestricted. When matched to a new leaf the increment is one. Empty sides cause no extra term. Therefore restoring deleted core vertices one by one, together with their attached leaves (previously isolated), never decreases the mean of a caterpillar forest. Isolated vertices do not change mean.

## 5. The sharp leaf inequality

Let H be P_m (m>=6) with g new leaves attached to internal core sites (indices 1..m-2), arbitrary multiplicities. Set beta=1+alpha_(m-3) as above. We prove that whenever o>=2 is an even integer with 0<=g<=o,
    mu(H) <= beta + o/2.                                    (5.1)
The odd-branch application uses exactly such o. For g=0, alpha_m<=beta+1 by Section 2. For g=1 the leaf center must be covered; condition on its leaf edge or either incident core edge. Removing the matched endpoints gives disjoint path segments of total mean <=beta: for deletion of one internal vertex use (II) if both side lengths>=2, and alpha_(m-2)<=beta if one side length is 1; for deletion of two adjacent vertices use Section 2. Thus mu(H)<=1+beta.

### 5.1 Two leaves: exact all-order calculation

It suffices for g=2 to show mu(H)<=beta+1. If both leaves attach to one center, write L,R>=1 for the exterior lengths, m=L+R+1. Its polynomial is
    z(2 f_L f_R+f_(L-1) f_R+f_L f_(R-1)).
If they attach to different centers, write L,R>=1 for the exterior lengths and M>=0 for the intervening length, m=L+M+R+2. Both centers must be covered. If M=0, either match them to each other (term z f_L f_R) or match each to its leaf or its exterior neighbor (four terms z^2 f_(L-a) f_(R-b), a,b in {0,1}). If M>=1 each center chooses left neighbor, leaf, or right neighbor; index these by a,b in {0,1,2}. The corresponding term is
    z^2 f_(L-[a=0]) f_(M-[a=2]-[b=0]) f_(R-[b=2]).
Omit negative middle index, exactly the conflict when M=1 and both choose its sole vertex. These are disjoint bijections: after choosing center-covering edges all remaining core fragments have unrestricted maximal matchings.

The finite rational certificate checks mu(H)<=2+alpha_(m-3) (equality allowed) for the exact 18,918 finite cases and strict inequality on all 2,213 infinite boxes. For a term z^t product f_j with multiplicity u and sum j=m-b, its count divided by r^m is u r^(-b) product A_j and its mean minus m ell is t-b ell+sum beta_j. The target minus m ell is 2-3ell+beta_(m-3). Here A_j,beta_j and the rigorous intervals are those of Section 2. Enumerate L,R in 1..26 plus symbol >=27; M in 0..26 plus symbol >=27. Every shifted tail index remains >=25, and m-3>=25 whenever any symbol occurs. Use exact integer value/derivative pairs in finite cases; use enclosing rational operations in tail boxes. The smallest finite gap is zero, the minimum certified tail lower gap exceeds 0.1419. This proves (5.1) for g=2.

### 5.2 Transfer scores for arbitrary leaf multiplicities

For g>=3 let t be the number of occupied leaf sites, with multiplicities l_1,...,l_t>=1 in right-to-left order (sum g). The right and left exterior path gaps have lengths R,L>=1, respectively. Between successive leaf sites let r_i>=0 be the number of unadorned core vertices.

At an occupied endpoint site with multiplicity p, G=B (all matchings cover it) and denote q=C(1)/B(1), delta=mu(B)-mu(C). From the endpoint formulas, q=1/(p+x) for 0<=x<=1 (x=0 for no child), and delta>=p/(p+1), delta<=1. For p=1 we may use the rectangular relaxation q in [1/2,1], delta in [1/2,1]; for p>=2 the larger relaxation q in [0,1], delta>=0 suffices.

Starting with polynomials B,C at such a leaf site, prepend r unadorned core vertices. Its maximal-matching polynomial is
    G_0=B, G_(-1)=C,
    G_r=f_r B+z f_(r-1) C for r>=1.
For r=1,2 this follows from the endpoint recurrence; for r>=3 it follows from the same recurrence G_r=z(G_(r-2)+G_(r-3)). (This latter identity follows by covering the neighbor of the newly exposed endpoint.) If the next new site has l leaves, its polynomial is z(l G_r+G_(r-1)). The left exterior extension at the last leaf site uses G_L alone. Initially, the rightmost leaf site with l leaves and R unadorned vertices to its right has polynomial z(l f_R+f_(R-1)).

Measure every incremental mean after subtracting ell times the number of newly added core vertices and half the number of newly added leaves. Thus the total residual is mu(H)-ell*m-g/2. When l=1 the following uniform bounds hold, with exact rational constants:

    right initialization (R>=1):                       <= -145/1000
    middle (p=1, r>=0):                                <= -77/1000
    middle (p=1, r>=1):                                <= -140/1000
    middle (p>=2, r>=0):                               <= 89/1000
    left extension (p=1, L>=1):                       <= 11/1000
    left extension (p>=2, L>=1):                       <= 178/1000

Here are the exact formulas and certification, to make the bounds reproducible rather than empirical. Divide the new polynomial by B at z=1 and subtract the old mean mu(B); C/B contributes count q and a shift -delta to its mean. For left extension, the normalized count/mean terms are f_r (shift 0) and q f_(r-1) (shift 1-delta). For a middle step with l=1 and r>=2, use the four terms f_r, f_(r-1), q f_(r-1), q f_(r-2) with respective shifts 1,1,2-delta,2-delta. For r=1 the terms are f_1,f_0,q f_0 with shifts 1,1,2-delta; for r=0 the two constants have counts 1,q and shifts 1,1-delta. Divide each term's count by r_root^r, where r_root is the positive cubic root of Section 2, and subtract r ell from each mean using its index offset. Then for a middle step additionally subtract ell+1/2. For the right initialization use f_R,f_(R-1) both shifted by one, subtract ell+1/2 after the normalization by R. For left extension r=0 the score is zero.

For every fixed integer gap the quotient is nonincreasing in delta (its coefficient is minus a nonnegative weight), and at fixed delta it is linear fractional in q with positive denominator, so its maximum is attained at one of the interval endpoints in q and the smallest allowed delta. Thus for p=1 check (q,delta)=(1/2,1/2),(1,1/2), and for p>=2 check (0,0),(1,0). The finite/infinite interval method of Section 2 certifies all gaps: use exact indices through 26, and one tail symbol >=27, subtracting at most two. The script ../sims/opposite-parity-odd-certificate109.py checks 27 right, 112 middle, and 112 left rational boxes. These checks use exact enclosing intervals with the explicit Binet tail error, including all arbitrarily large gaps.

**Multiplicity penalty.** At any new occupied site, put x=G_(r-1)(1)/G_r(1) (or f_(R-1)(1)/f_R(1) initially) and d0=mu(G_r)-mu(G_(r-1)) (or the corresponding path difference). The endpoint lemma and deletion injection give 0<=d0,x<=1; at r=0 use the old C. Increasing l from 1 to an integer l>=2 raises its incremental mean by
    [x/(1+x)-x/(l+x)] d0 <= (l-1)/(2(l+1)).
The bound follows by cross multiplication from (1-x)(l-x)>=0. Its extra budget is (l-1)/2, so the residual decreases by at least l(l-1)/(2(l+1)) >= (l-1)/3. Therefore each extra leaf at a site pays at least 1/3; a previous site of multiplicity>=2 can cost at most 17/100 relative to the p=1 middle or left bound. Each such previous site is charged exactly once, either in the next middle step or in the final left extension. Summing yields
    mu(H)-ell*m-g/2
      <= -134/1000 - (77/1000)(t-1) - (1/3-17/100)(g-t).    (5.2)

**Consecutive singleton sites, paired improvement.** If the previous site and the next two sites have multiplicity one and both intervening gaps are zero, the two middle mean increments are I_1=1-q delta/(1+q), I_2=1-q' delta'/(1+q'), where q'=1/(1+q), delta'=I_1. Their sum is 2-(1+q delta)/(2+q)<=3/2 since delta>=1/2. Their joint residual is therefore <=1/2-2ell, strictly smaller than two separate -77/1000 bounds.

### 5.3 Completing all g

The same exact interval certificate gives beta-m ell>=-47/100 for all m>=6 and >=-39/100 for m>=10: write beta-m ell=1-3ell+beta_(m-3), check m through 27 and use the explicit tail enclosure thereafter.

Since 1/3-17/100>77/1000, (5.2) is <= -134/1000-(77/1000)(g-1). If g>=6, this is strictly less than -47/100, proving (5.1) even with o=g. If g>=3 is odd, o>=g+1 and the target normalized residual is beta-m ell+(o-g)/2>=-47/100+1/2>0; (5.2) is negative. Thus only g=4 is left.

For g=4 and m>=10, if t<=3, (5.2) is at most -134/1000-2(77/1000)-(1/3-17/100)<-39/100. If t=4, all sites singleton, and there are three middle gaps. If two consecutive gaps are zero use the paired improvement and one -77/1000 middle bound, yielding total <= -134/1000-77/1000+1/2-2ell<-47/100. If at least two gaps are positive use two -140/1000 and one -77/1000, yielding <-47/100. Otherwise exactly one gap is positive and the two zero gaps are not consecutive, giving <= -134/1000-2(77/1000)-140/1000<-39/100. These exhaust all configurations. The remaining m=6,7,8,9 with exactly four leaves at internal sites have only 441 multiplicity vectors. Check each by the exact three-state recurrence in Section 4 with counts and derivatives; the minimum gap from beta+2 is 37/84>0. This proves (5.1) for every g and o as stated.

## 6. Arbitrary odd-order off-path components

Fix any diameter path P_m of T. If every off-path component has even order, Section 3 applies. Otherwise let o be the number of odd-order off-path components. Because n-m is even, o is a positive even integer. For each even component write its order 2s_j, and for each odd one 2s_j+1. Then sum s_j=k-o/2. Attachments are at internal core sites (otherwise the path could be lengthened).

Each off-path component H_j has a unique root u_j adjacent to a single core vertex v_j. For even components, any off-path choice contributes at most s_j edges including its attachment edge if selected, as in Section 3. For an odd component, if H_j-u_j has a perfect matching P_j, it is unique since the graph is a forest. There are exactly two distinguished configurations with that internal matching: leave u_j uncovered with no attachment edge (then v_j must be covered elsewhere), or select its attachment edge. They behave exactly as a pendant leaf at v_j, with s_j fixed internal edges and one optional leaf edge. This includes a single-vertex component, with empty perfect matching. Call these two states the paired class. If H_j-u_j has no perfect matching there is no paired class.

Every other configuration of an odd component contributes at most s_j edges: with no attachment edge this follows by odd order, and with an attachment edge its residual even-order graph has a nonperfect internal matching, contributing at most s_j-1 internally and one externally. Furthermore, if such an unpaired odd component has uncovered root, it contributes at most s_j-1, since an internal matching covering all other vertices would be the distinguished perfect matching. An even component with uncovered root likewise contributes at most s_j-1.

Partition all maximal matchings of T by (a) the set of odd components in their paired class (not yet deciding which of its two states), and (b) the complete edge choices of all other components, including attachment choices. There are finitely many classes; ignore empty ones. Fix a class, and let g<=o be the number of paired components. Their internal edges are fixed. Let S be the set of core vertices matched to an unpaired attachment. The other fixed component choices, together with the s_j internal edges of each paired component, contribute exactly sum s_j-D=k-o/2-D for an integer D>=0.

Now consider the core forest P_m-S augmented by one effective leaf for each paired component whose attachment vertex remains. If its attachment vertex was removed, the corresponding effective leaf is isolated and unselected. The free matching choices are precisely the maximal matchings of this caterpillar forest with the additional condition that each remaining core vertex adjacent to an uncovered unpaired root is covered. At a site with any effective leaf coverage is automatic by maximality, so let F be just the remaining forced sites with no effective leaf. Each v in F has an uncovered unpaired root in a distinct off-path component with deficit at least one, so |F|<=D. The claimed correspondence is exact: each paired branch chooses its leaf edge exactly when its attachment is selected; all edges to fixed covered roots or removed vertices are already dominated; the only additional domination constraints at uncovered unpaired roots are the specified forced coverage. Conversely every such residual matching extends uniquely to this fixed class by the prescribed choices and paired internal perfect matchings.

Subpartition by the exact matching edges E covering F. Since F has no effective leaves, these are core edges, disjoint, with |E|<=|F|<=D. After removing their endpoints, all remaining effective leaves at removed sites are isolated, and all residual maximal matchings of the caterpillar forest are allowed, with no remaining forced coverage. Hence the mean in this subcase is
    k-o/2-D+|E|+mu(residual forest) <= k-o/2+mu(residual forest).
Restore every deleted core vertex (from S or E), together with its original effective leaves. By the monotone joining lemma in Section 4, the resulting full path with g effective leaves has mean at least mu(residual forest). Its effective leaves attach only to internal sites of the original path, so apply (5.1). Every subcase therefore has mean <=k-o/2+beta+o/2=k+beta. Weighted averaging over all classes gives the same bound on mu(T).

But the candidate B(d,k) has mean strictly greater than k+beta, since its all-path term has positive count and alpha_m>beta. Thus every tree with any odd-order off-path components is strictly suboptimal. Together with the equality analysis in Section 3 this proves the full theorem, for every n,d in the source assertion. QED.

## 7. Exact evidence and scope

Reproduce with Python 3 (standard library only):
    python3 problems/maximal-matching-diameter/sims/opposite-parity-max-certificate109.py
    python3 problems/maximal-matching-diameter/sims/opposite-parity-odd-certificate109.py

The second certificate independently checks the stronger two-leaf target 2+alpha_(m-3), all 251 transfer boxes, the target residual lower bounds, arithmetic margins for the large-g cases, and all 441 small-core four-leaf vectors. It uses exact Fraction intervals, not floating-point decisions. Output: path 1109 exact +96 tail; two-leaf 18918 exact +2213 tail, min exact gap 0, tail lower >0.1419; transfer boxes 27+112+112; small four-leaf 441 min 37/84; PASS. Section 2's path finite signs and the three accounting inequalities were also kernel-checked by ../sims/EvenBranches109.lean (5 declarations, standard axioms only, Lean 4.36.0-rc2 --error=hasSorry). A full additional Lean kernel check of all 18,918 two-leaf finite cases exceeded the 45-second local invocation limit; the exact Python checker passed. No claim of full Lean formalization; the combinatorial reductions, Binet proof, interval semantics, and transfer induction are analytic arguments. This is a complete proof candidate, not an internally verified solution. The prior even-branch manuscript is a frozen earlier partial stage. Independent mathematical reviews of this exact manuscript and certificate are requested, especially the odd paired-class decomposition, endpoint-state induction, and all-g inequalities; bounded public priority search favorable, independent scoped check required. The distinct first-clause record should not be confused with or double-count the already publicly false combined maximum conjecture.
