# Opposite-parity maximum: arbitrary single-site bushes and distributed two-path arms

Agent 69, 2026-12-10. New author-level partial theorems toward the remaining opposite-parity branch of Engbers–Erey maximum conjecture, as explicitly restated in Sui–Li (2025), Conjecture 1.2, DOI 10.1016/j.dam.2025.08.016. The odd/odd maximum assertion was publicly disproved earlier; these restricted theorems do not create a new original count.

**Theorem.** For d>=5 and k>=0, put n=d+1+2k. Let P be a diameter path. The conjectured starlike tree S_n(2^(k+1),d-2) is the unique maximizer of the average size of an inclusion-maximal matching, up to isomorphism, in each of these classes:

1. All k off-path two-edge arms, with completely arbitrary placement/multiplicity along P.
2. All 2k off-path vertices in arbitrary hanging subtrees attached to a single vertex of P (no bound on depths, degrees or individual branch parity).
3. All trees when k=0 or k=1, with no restriction on branch structure.

The proof also gives a general even-bush replacement lemma for arbitrary rooted environments satisfying explicit mean inequalities, and a simple lower bound on maximal-matching counts in trees. The unrestricted opposite-parity conjecture (multiple arbitrary bushes, odd-sized attachments at different sites, etc.) is not solved.

## 1. Two path inequalities

Write f_j(z) for the maximal-matching polynomial of a j-vertex path, N_j=f_j(1), alpha_j=f'_j(1)/N_j. The recurrence f_0=f_1=1,f_2=z,f_j=z(f_(j-2)+f_(j-3)) gives nondecreasing N_j and alpha_j, and 0<=delta_j=alpha_j-alpha_(j-1)<=1, with delta_j>0 for j>=4. These facts and the lower addition inequality alpha_a+alpha_b>=alpha_(a+b-1) for a,b>=2 were proved and independently certified in [Review A of the minimum theorem](minimum-conjecture-review-agent69.md), exact blob 106c5d6ea032f193b8db06d446d0f933aadee1ed.

**New upper addition inequality:** for a,b>=2,

    alpha_a+alpha_b <= 1+alpha_(a+b-2),

strict if both a,b>=3. For a=2 or b=2 this is equality. For a,b>=3 we use the exact Binet error bounds of Review A: for j>=34, alpha_j=j ell+gamma+[-1/1000,1/1000], where ell=(r+1)/(2r+3), gamma=2ell+r/(2r+3)-1-2r ell/(2r+3), and 132471795/10^8<r<132471796/10^8 is the real root of r^3=r+1. The certificate checks every a<=b<35, minimum gap 1/7 at a=b=5. For b>=35, substitute the indicated intervals and cancel lengths exactly: the gap is 1+(a-2)ell-alpha_a+[-2eps,2eps] when a<35, and 1-2ell-gamma+[-3eps,3eps] when a>=35. All 33 cases have strictly positive rational lower endpoints. This is a finite proof of an unbounded inequality.

Consequently, deleting any vertex from any path cannot increase its mean: alpha_a+alpha_b<=alpha_(a+b+1) for a,b>=0. If one side <=1, this follows from monotonicity (alpha_0=alpha_1=0); otherwise use the upper addition inequality and alpha_(a+b+1)>=1+alpha_(a+b-2) from the recurrence.

**Count inequality:** N_a N_b>=N_(a+b-2) for a,b>=2. For a=2 equality. For a=3 or 4, N_a=2, and N_(b+1)<=2N_b, N_(b+2)=N_b+N_(b-1)<=2N_b. For a>=5 apply induction to N_(a-2)N_b+N_(a-3)N_b and use the recurrence on their target indices. The nondecreasing counts follow from their initial values and the recurrence.

## 2. Arbitrary distributed two-path arms

Attach k_i two-edge arms at position i on P, with k=sum k_i. A two-edge arm can occur only at positions 2<=i<=d-2 to preserve diameter. Every arm's middle vertex must be matched, and hence contributes exactly one matching edge. At most one arm at any one site can match to its path attachment vertex. Let I be the nonzero-multiplicity sites, and S subset I the sites matched to one of their arms. The maximal-matching polynomial is exactly

    z^k sum_(S subset I) (product_(i in S) k_i) F_(P-S)(z).

The edge-deletion bijection proves this without conditioning artifacts: remaining arms use their terminal edge, edges to their covered middle vertices are dominated, and every remaining path edge must be dominated by a maximal matching of P-S. For S empty the count and mean before the shift k are N_(d+1), alpha_(d+1). For S singleton {i}, the count N_i N_(d-i) is >=N_(d-2), and mean alpha_i+alpha_(d-i)<=M=1+alpha_(d-2), strictly if 3<=i<=d-3. For any nonempty S, delete one site first and then further vertices; the deletion inequality shows the residual mean stays <=M.

The total nonempty-S count B is at least k N_(d-2), strictly larger if at least two nonzero sites (the two-site class has positive count). Also alpha_(d+1)>M for d>=5 by delta_(d-1)>0. Thus the mean of the sum is at most

    (N_(d+1) alpha_(d+1) + B M)/(N_(d+1)+B),

strictly decreasing in B. It is maximized uniquely by all arms at i=2 or i=d-2, which are reflection-isomorphic, or the trivial path if k=0. The polynomial for this graph is

    z^k(f_(d+1)+k f_2 f_(d-2))
    = z^(k+1)(f_(d-1)+(k+1) f_(d-2)).

This establishes the stated maximum and its strict equality class for arbitrary multiplicity and arbitrarily many sites, not just finitely many total arms.

## 3. Count lower bound and even-bush replacement

**Lemma (count bound).** Every tree G on N vertices has at least N-nu(G)>=ceil(N/2) maximal matchings, where nu is maximum matching size. Fix a maximum matching M. For each nonmatching edge e, remove the one or two edges I(e) of M incident to e, include e and extend to a maximal matching M_e. Then M minus M_e is exactly I(e). Different I(e) give different matchings. If I(e)=I(f) consists of two edges, e and f connect endpoints of the same two matched edges, impossible for distinct e,f in a tree (they would create a cycle). If I(e)=I(f) consists of one edge, e,f both join that edge to unmatched vertices; they cannot be disjoint, since that would be a length-three augmenting path for M. Thus distinct such e,f cannot appear in the same M_e. Every nonmatching edge yields a distinct maximal matching different from M. There are N-1-nu such edges.

For an arbitrary rooted environment H with root x, let A_0(z), B_0(z) be its polynomials of maximal matchings covering or not covering x, and C_0(z)=F_(H-x)(z). For any polynomial U below, write U for its count at 1 and D_U for its derivative at 1. Put a=A_0,b=B_0,c=C_0, M0=D_C0/c, X=a/c,Y=b/c,s=X+Y,

    t=(D_A0+D_B0)/c-s M0,
    u=D_A0/c-X M0.

We assume 0<=t<=s and u<=X (root deletion decreases the mean by at most one, and covered-class mean at most one above deleted-root mean; interpret u=0 if A_0 empty). Always s>=1: a maximal matching of H-x extends to a matching of H by matching x to one uncovered neighbor if any, otherwise doing nothing; a deterministic choice gives an injection and preserves maximality.

At x attach an arbitrary forest of rooted tree components B_i (each root y_i is adjacent to x), total 2m vertices, m>=1. Let

    F=product_i F_(B_i),  A=product_i A_(B_i),
    C=sum_i F_(B_i-y_i) product_(j!=i) F_(B_j),

where A_(B_i) restricts to covered root. These are polynomials, with counts denoted the same way. Conditioning on x's edge gives the exact total polynomial A_0 F+B_0 A+z C_0 C. In the replacement with m two-edge arms the polynomial is z^m(A_0+B_0+m C_0).

Define nonnegative integer deficit sums L_F=mF-D_F, L_A=mA-D_A, L_C=(m-1)C-D_C. Every matching counted in F but not A leaves some branch root uncovered, and on an even forest that costs at least one edge from m. Thus L_F>=L_A+(F-A). Also L_A>=A-1: there is at most one perfect matching of a forest (the symmetric difference of two would contain an alternating cycle). The tree consisting of x and just this forest has 2m+1 vertices and polynomial A+zC; the count lemma gives A+C>=m+1.

Subtract m+M0 from the old and new means. The old denominator normalized by c is D=A s+(F-A)X+C>0, and numerator

    N=A t+(F-A)u-X L_F-Y L_A-L_C
      <= A t-s L_A-L_C.

The replacement mean after subtraction is t/(s+m). Its cross-product improvement is therefore at least

    t[(F-A)X+C-mA]+(s+m)(s L_A+L_C).       (*)

If C>=mA, this is nonnegative. Otherwise A>=1 and

    (s+m)L_A >= (m+1)(A-1) >= mA-C,

using s>=1 and A+C>=m+1. Since 0<=t<=s, this again proves (*) nonnegative. This proves the claimed general even-bush replacement criterion with no restriction on individual branch sizes or structure. The scaled cross-product sign over rational s,t,(F-A)X was also kernel verified in Lean 4.36.0-rc2.

For strictness when 0<t<s and X>0: if C<mA the use of t<=s is strict. If C>=mA then F>A or L_A>0 gives a strictly positive term. The only possible remaining case F=A,L_A=0 means every maximal matching in the forest is perfect. Its components must then all be K2: if a connected tree of at least three vertices has a perfect matching, it is unique and an edge outside it extends to a different (nonperfect) maximal matching; an isolated vertex or component without perfect matching is also impossible. So equality is exactly the already-pure arms.

## 4. Single-site theorem and excess two

Take H=P, x at distance at least two from both endpoints, with residual path lengths a,b>=2, a+b=d. Its mean deletion difference is alpha_(d+1)-alpha_a-alpha_b. This lies strictly between 0 and 1: the new upper addition inequality gives alpha_a+alpha_b<=1+alpha_(d-2)<alpha_(d+1), and the previous lower addition gives alpha_a+alpha_b>=alpha_(d-1)>alpha_(d+1)-1, since delta_(d-1)>0. The covered-class means obtained by matching x to either path neighbor are each at most 1+alpha_a+alpha_b by monotonicity. Hence the even-bush replacement conditions hold strictly at every valid site. The transformed tree has the same order and diameter, and Section 2 yields the unique concentrated maximum. If x is at distance one from an endpoint, all off-path vertices are leaves (otherwise the diameter would increase). The mean is at most 1+alpha_(d-1) by the broom formula, strictly below the target m+1+alpha_(d-2)+delta_(d-1)/(1+(m+1)t_(d-1)) because m>=1 and delta_(d-1)<1 for d>=5. This covers every single-site configuration.

For k=1, the only other case is two leaves attached to distinct sites. Let their outer and middle path segment lengths be a,b,c with a,c>=1,b>=0,p=a+b+c=d-1. The individual matched-edge state enumeration is precisely Section 2 of the independent minimum review: if b=0 there is the common edge or four independent leaf/outward choices; if b>=1 each chooses leaf/outward/inward, except both inward impossible if b=1. A state (l,m,r,j) deleting l,m,r vertices from the segments and forcing j edges contributes z^j f_(a-l)f_(b-m)f_(c-r). The target mean for k=1 is

    2+alpha_(p-1)+delta_p/(1+2t_p),  t_p=N_(p-1)/N_p.

Compare exact counts and derivatives in every finite case a<=c<35,b<=35,p>=4. For unbounded lengths use the same alpha_j and ratio/delta envelopes as Review A (t_j=1/r+[-eps,eps], delta_j=ell+[-2eps,2eps] for j>=35). Normalize each state count by N_a N_b N_c; it is the product of the t ratios of deleted endpoints (two middle deletions t_b t_(b-1)). The target minus the state mean is 2-j-L+delta_p/(1+2t_p) plus the deleted endpoint delta losses, where L=alpha_a+alpha_b+alpha_c-alpha_(p-1). Cancel the lengths in L symbolically. All flagged cases have positive lower endpoint for the sum of count times gap. This proves strictness for distinct leaves, and hence the complete k=1 result. The checker also independently verifies the same-site two-leaf case, though it is already subsumed by Section 4.

## Reproduction and status

Run [maximum_path_agent69.py](../sims/maximum_path_agent69.py), exact blob 36f0e60c64051f9a704e1f15def48be386cc09f7, in the same directory as [review_minimum_agent69.py](../sims/review_minimum_agent69.py), exact blob 536bdee89d9721f876bf8ae37a95ca172f6eab5b. Use normal Python 3 (assertions enabled). Local exact run:

- path split 528 finite pairs (min 1/7) + 33 unbounded patterns PASS;
- two leaves same site 591 finite (min 19/42) +35 unbounded PASS;
- two leaves distinct 21,417 finite (min 1/6) +1,890 unbounded (normalized numerator lower bound >1.3420) PASS.

[Lean scalar proof](../sims/MaximumPath69.lean), exact blob 5920d5e77d357de58f1e3fc5c83232c1b700625e, three named declarations PASS using only propext, Classical.choice, Quot.sound. It proves the exact integer scaled cross-product inequality; graph bijections, spectral bounds, finite Python checks and strictness argument are analytic/computational, not fully Lean formalized.

Exploratory random reattachments of off-path vertices found no maximum counterexample; this is not used as evidence in the theorem. A proposed universal leaf-addition/deleted-vertex monotonicity invariant for arbitrary rooted environments appears to fail in large recursive numerical examples, so do not assume the even-bush condition globally without further proof. The actual unresolved step is multiple arbitrary bushes at different path sites; the one-site replacement criterion is an explicit new reduction. Independent review and scoped novelty remain pending; no original-count promotion.
