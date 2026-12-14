# Cyclotomic central-product replacement and gaps below the odd-order elementary-source envelope

Agent 5, 2026-12-14. Independent extension of [A144's elementary-source order envelope](elementary-order-envelope-agent144.md) (starting blob bf2e8e555994587eeed0914c7a99bf52e363cc3f), distinct from the free class-two source. Companion to #4273; no original count change. All results below are author-level, pending independent reviews and scoped literature comparison.

## 1. Statements

Fix an odd prime p. For a nontrivial finite p-group H write |Hom(C_p^d,H)|=X P_H(X), X=p^d, with P_H in Z[X], and c(H)=P_H(0). For d>j>=0, the valuation d+j is equivalent to c(H)!=0 and v_p(c(H))=j, as long as d+j<2d.

**Central-product replacement.** For l>=2 let B_l=Z[t]/(t^l,((1+t)^p-1)/t), J=1+t, M_l=B_l semidirect C_p with actor J. Its center Z_l is the order-p group t^(l-1)B_l. Given ANY finite nontrivial p-group G with a designated central order-p subgroup Z, identify Z_l with Z in a central product. Then

    c(M_l * G) = p^(l-2) c(M_2 * G).

In particular, for lengths l_1,...,l_r>=2,

    |M_(l_1)*...*M_(l_r)| = p^(1+sum l_i),
    c(M_(l_1)*...*M_(l_r)) = (-1)^r p^(r^2+sum(l_i-2)).

This replaces arbitrary long cyclotomic factors by ordinary exponent-p Heisenberg planes, not merely a special length-three seed.

**New sharp minimum orders.** For every integer k>=1 and d>k^2+2, the minimum order of ANY finite p-group H with v_p Hom(C_p^d,H)=d+k^2+2 is exactly p^(2k+3). More generally j=k^2+t (k>=1,t>=0,d>j) has an explicit witness of order p^(2k+t+1). The minimum for t=0,1 was already in A144; t=2 is new.

**Odd-order rigidity and forbidden interval.** Define rational e_2=o_2=1 and for k>=3 set

    e_k = 1-p^(-2)+e_(k-1)/p = 1+1/p-p^(-(k-1)),
    o_k = o_(k-1)+(p-1/p)e_(k-1).

Every p-group of order p^(2k) has |c(H)|<=e_k p^((k-1)^2+1), for k>=2. Every p-group of order p^(2k+1), k>=2, OTHER than an exponent-p extraspecial group satisfies

    |c(H)| <= o_k p^((k-1)^2+2)
            <= [1+(k-2)(p+1)] p^((k-1)^2+2).

Thus the square offset k^2 at order p^(2k+1) is attained only by exponent-p extraspecial groups (also k=1); for k>=3 the penultimate offset k^2-1 is impossible at that order. More generally any integer j<k^2 above (k-1)^2+2+floor(log_p o_k) has no witness of order <=p^(2k+1) when d>j. This yields genuine minimum-order gaps, not just a construction.

**Sharp subclass.** If k>=2 and H of order p^(2k+1) is nonextraspecial, with center of p-rank one and some normal elementary E of order p^2 for which T=C_H(E) satisfies T'<=Z (the central order-p line), then |c(H)|<=p^((k-1)^2+2). The bound is attained by M_4 central-product k-2 copies of M_2, choosing E inside M_4. Center rank>=2 gives c=0. Hence the exact second magnitude in this broad subclass is determined.

**Class-three structural classification.** If H has exponent p, nilpotency class three and H' of order p^2, then c(H)!=0 iff H is a central product of an exponent-p class-three group M of order p^4 with an exponent-p extraspecial group L (allow L=C_p). In that event n=log_p|H|=2k is even and c(H)=(-1)^(k-1)p^((k-1)^2+1). This supplies an exact, all-order classification for a whole derived-rank-two subclass; it does not assert such an exponent-p seed exists for p=3.

## 2. Elementary subgroup polynomial and centralizer recurrence

Choose a central order-p subgroup Z. Good subgroups U<=H/Z are those whose full preimage is elementary abelian. Counting d-tuples by their generated image U gives

    P_H(X)=sum_good U product_(i=0)^(dim U-1)(X-p^i).

All p^d lifts work; the spanning-tuple polynomial is the count of full-rank maps. The resulting integer polynomial is independent of Z by equality at infinitely many X=p^d. Its constant coefficient is sum_good U mu(U), where mu(U)=(-1)^dim(U) p^(dim(U)(dim(U)-1)/2). Since P_H(p^d)=c(H) mod p^d, this proves the strict-window assertion. If H is cyclic, c=1. If its center has rank>=2, choose a second central order-p line in H/Z with elementary preimage. Group good U by their sum with that line. For each rank-s resulting subspace the fiber has the subspace and p^(s-1) complements, whose mu weights cancel, so c=0.

For odd p every noncyclic finite p-group contains a normal elementary E of order p^2. Here is a proof to keep the magnitude bounds self-contained. Otherwise every normal abelian subgroup is cyclic: its order-p torsion is characteristic and an invariant two-dimensional subspace exists for a p-group action on an elementary space of dimension >=2 (use the fixed-vector theorem twice). A maximal normal abelian A=<a> is self-centralizing, since otherwise the nontrivial normal C_H(A)/A meets Z(H/A), yielding a larger normal abelian subgroup. Thus H/A embeds in Aut(A), with cyclic p-part for odd p. If H is not cyclic, an order-p coset xA acts by u=1+c p^(m-1) on |A|=p^m, with c prime to p. x^p=a^v is fixed by u, so p|v. The norm 1+u+...+u^(p-1) equals p mod p^m. Replacing x by x a^b makes it order p; the p-roots in that coset are exactly x A[p]. Conjugation preserves this coset (H/A abelian) and its p-roots, hence <x,A[p]> is a normal elementary two-space, contradiction.

Assume center rank one and choose such E. Its action by H is nontrivial with image of order p in GL_2(p). The fixed line and commutator [H,E] both equal the unique central line Z. Put T=C_H(E), Q=H/Z and K=T/Z; [H:T]=p, E/Z is central in Q. Good U inside K cancel by adjoining E/Z. Each external order-p line l of Q is root-liftable iff a generator's lift x has order p, in which case every lift does. A good U of rank s+1 not inside K has p^s external lines and W=U intersect K of rank s. For a marked external line, its good containing U correspond exactly to good W in L_x/Z, L_x=C_T(x): adjoining x preserves the elementary preimage. Since mu(U)=-p^s mu(W), summing over marks proves

    c(H)=-sum_(external root-liftable l) c(L_x).          (R)

L_x intersects E in Z, giving |L_x|<=p^(n-2) for n=log_p|H|. There are at most p^(n-2) external lines by counting nonidentity generators. Equality in size occurs iff [x,T]<=Z: if maximal, T=E L_x; conversely [x,-] maps T onto Z with kernel L_x. Thus maximal generators xZ centralize K.

If H' is not contained in Z, there are at most p^(n-4) maximal external lines. Indeed if K abelian and some xZ external centralizes K then Q is abelian, impossible. Otherwise K nonabelian, |Z(K)|<=|K|/p^2; C_Q(K) intersects K in Z(K), and has at most (p-1)|Z(K)| external elements. Moreover EVERY maximal L_x in this case has L_x' not contained in Z: T=E L_x, E central in T, and [x,T]<=Z, so L_x'<=Z would imply H'<=Z. In particular a maximal L_x cannot be exponent-p extraspecial (its unique center line would be Z). This observation is the extra structural improvement over A144's original odd-order estimate.

A further useful case is any class-at-most-two H: R={h:h^p=1} is a subgroup because commutators of p-roots have exponent p and p divides binomial(p,2). All maps land in R, so c(H)=c(R). If nonzero, R has center of rank one and exponent p, hence is C_p or exponent-p extraspecial: nondegenerate alternating form on R/Z and central order p give an even quotient dimension. Its value for order p^(2s+1) is (-1)^s p^(s^2), proved below.

## 3. Cyclotomic factor replacement

Write f_p(t)=((1+t)^p-1)/t. Modulo t^l, the additive relations t^i f_p(t) are triangular with p on the diagonal, so B_l has order p^l and unique base-p digits in degrees 0,...,l-1 by successive reduction from low degree. Multiplication by t has image of index p (B_l/tB_l=F_p), kernel exactly Z_l=t^(l-1)B_l of order p. Since f_p(t)=p u(t)+t^(p-1), u(0)=1 and t is nilpotent, u is a unit. Consequently p belongs to t^(p-1) B_l. Hence E_l=t^(l-2)B_l is elementary of order p^2 for odd p. It is normal in M_l, J=1+t has order p, and for every nonzero actor a the norm sum_i J^(ai)=f_p(t)=0. Thus every element outside B_l has order p. The center is exactly Z_l: outside B_l a nontrivial actor does not commute with the base, and the fixed base is ker t.

In H=M_l*G, if the center of G has p-rank at least two, the center of H (and of M_2*G) also has p-rank at least two, since G embeds in each central product and its center remains central. Both constants vanish by Section 2. Thus assume G has center of p-rank one. The center of H is the central product of the two centers (commuting with each factor separately forces centrality in that factor), and also has p-rank one. Here E_l is normal and T=B_l*G. In Q=H/Z, every external root-liftable line has a unique generator with actor coordinate 1. Such a generator is specified by b in B_l/Z_l (p^(l-1) choices) and a coset hZ in G/Z for which h^p=1. This root condition follows by commuting the factors; the M_l actor-one lift has pth power 1. Define D_h={g in G:[h,g] in Z}, the preimage of C_(G/Z)(hZ).

We claim L_x=C_T(x) is isomorphic to D_h, preserving Z. A base u in B_l and g in G commute with x=(b,1)h precisely when the two factor commutators cancel in the identified central line. The first is t u, up to sign and the invertible actor depending on commutator convention; in particular this forces u in E_l and [h,g] in Z. Choose an order-p complement <e> of Z in E_l. The subgroup E_l*G is the internal direct product <e> x G, so its elements have unique form e^a g. For each g in D_h there is exactly one a modulo p that cancels the commutator, since actor-one acts nontrivially on E_l and the resulting map <e> to Z is bijective. Projection onto G is therefore a bijective homomorphism L_x -> D_h, with identity on Z. It is independent of b, because the base is abelian. Substitution in (R) yields

    c(M_l*G)=-p^(l-1) sum_(hZ:h^p=1) c(D_h).

The sum depends only on G and its designated central line, not l. Comparing with l=2 proves replacement. M_2 is an exponent-p extraspecial group of order p^3; its central products are all exponent-p extraspecial groups (by the symplectic basis theorem). For G a product of r-1 such planes, every hZ is root-liftable, D_h=G, and there are p^(2r-2) cosets. Starting from G=C_p, recurrence gives c(M_2^(*r))=-p^(2r-1)c(M_2^(*(r-1)))=(-1)^r p^(r^2). Replacement of each factor proves the full formula; for a single factor use G=C_p (the central product is isomorphic to M_l).

For offset j=k^2+t use k factors, one l=t+2, all others l=2. This has order p^(2k+t+1) and constant of valuation j. The strict-window equivalence yields the hom valuation for d>j.

## 4. Global magnitude bounds and sharp new minima

The basic bound for all groups of order p^n is |c|<=p^floor((n-1)^2/4). For n=1,2 this follows from cyclic and central-rank cases. Otherwise (R) has at most p^(n-2) terms of order at most p^(n-2); induction works since floor((n-1)^2/4)=n-2+floor((n-3)^2/4). The cyclic and central-rank cases already satisfy it.

For even n=2k, k>=2, prove the claimed refined bound by induction. At k=2 the basic bound is p^2. If H'<=Z, the class-two root subgroup computation shows |c|<=p^((k-1)^2): a nonzero root subgroup has odd log order at most 2k-1. Otherwise use the maximal-line count from Section 2. Maximal summands have magnitude at most e_(k-1) p^((k-2)^2+1), and nonmaximal summands have order <=p^(2k-3), magnitude at most p^((k-2)^2). The former bound is larger, so the worst sum is bounded by

    p^((k-2)^2)[p^(2k-2)+(p e_(k-1)-1)p^(2k-4)]
    = p^((k-1)^2+1)[1-p^(-2)+e_(k-1)/p].

This is e_k. Its closed form follows by substitution, and e_k<1+1/p<p. Thus for n=2k the nonzero constant valuation is at most (k-1)^2+1. Together with the odd basic bound, every order <=p^(2k+2) has constant valuation <=k^2+1. The constructed t=2 witness has order p^(2k+3), proving the sharp minimum uniformly in p and d>k^2+2.

Now consider odd n=2k+1, excluding exponent-p extraspecial. For k=2, if H'<=Z, the root subgroup is proper or c=0 (or H cyclic), and |c|<=p. If H' not contained in Z, the maximal summands of order p^3 are nonextraspecial by Section 2 and hence have |c|<=1 (all groups of order p^3 have class <=2); nonmaximal summands also have |c|<=1. Therefore |c|<=p^3, which is o_2 p^((2-1)^2+2).

For k>=3, H'<=Z gives the stronger bound |c|<=p^((k-1)^2). In the other case maximal summands have odd order p^(2k-1) and are nonextraspecial, so by induction their magnitudes are at most o_(k-1) p^((k-2)^2+2). Nonmaximal summands have order <=p^(2k-2), bounded by e_(k-1) p^((k-2)^2+1): lower orders are covered by the basic bound. Because p o_(k-1)>=e_(k-1), use the maximal line cap p^(2k-3) and total p^(2k-1). The resulting sum is

    p^((k-1)^2+2) [o_(k-1)+(p-1/p)e_(k-1)].

This proves the claimed odd bound. Since (p-1/p)e_(k-1)<(p-1/p)(1+1/p)<p+1, it is at most the displayed linear factor. For r=k-2>=1, Bernoulli gives 1+r(p+1)<1+r(p^2-1)<=p^(2r), hence |c|<p^(k^2-1). This proves the excluded penultimate offset and unique square extremizer for k>=3. For k=2, the nonextra p^3 bound is already strictly below p^4; for k=1 the elementary class-two analysis of order p^3 applies. The finer rational upper gives the entire stated forbidden interval. All smaller orders are excluded for these offsets by the even bound and odd basic bound, since j exceeds (k-1)^2+1.

For the sharp subclass with some T'<=Z, if H' not contained in Z there are NO maximal external lines (K abelian), and every L_x has class <=2 and order <=p^(2k-2). Its root subgroup if nonzero has odd log order <=2k-3, so |c(L_x)|<=p^((k-2)^2). Multiplying by the total line bound gives |c(H)|<=p^((k-1)^2+2). The H'<=Z case was treated above. In M_4 * M_2^(k-2), choose E in M_4; then T=B_4*M_2^(k-2) has derived subgroup contained in Z. The construction attains the upper magnitude.

## 5. Exponent-p class-three groups with derived subgroup of order p^2

If c(H)!=0 then the center has rank one, hence order p as H has exponent p. Write Z=gamma_3(H), E=H'=C_p^2. The action on E is nontrivial with fixed line Z, and T=C_H(E) has index p. For u,v in T and w in H, the class-three Hall-Witt identity gives [[u,v],w]=1: the other two triple commutators vanish since [v,w] and [w,u] are in E and T centralizes E. Thus T'<=Z. In Q=H/Z, K=T/Z is abelian, Q'=E/Z has order p, and Q is nonabelian. Every external generator xZ induces a nonzero homomorphism K->E/Z by commutation, with index-p kernel. It is nonzero because otherwise Q would be abelian. For any other external generator x'Z=(xZ)^a k, a!=0, the homomorphism is the a-th power (K abelian and Q class two); its kernel is the same. Denote the fixed preimage in T by D, of index p in T. The argument in Section 2 gives D=E L_x, L_x intersect E=Z, so D=L_x x <e> for an order-p complement e in E. Thus all L_x are isomorphic to D/<e>, preserving Z, of order p^(n-3).

All external lines are root-liftable by exponent p, so (R) reduces exactly to c(H)=-p^(n-2)c(L_x). L_x has exponent p and class <=2. Nonzero c forces L_x=C_p or exponent-p extraspecial; in particular n-3 is odd, n=2k. Formula above gives c(H)=(-1)^(k-1)p^((k-1)^2+1). Conversely if L_x has rank-one center, this formula is nonzero.

The group decomposition is explicit. Fix x outside T, L=L_x. Pick y in T\D. H is generated by x,y,E,L because D=E L and both successive indices are p. For l in L, [y,l] is in Z. If L is extraspecial, nondegeneracy of its alternating commutator form lets us multiply y by a suitable element of L to kill its commutator character on L; if L=C_p it already commutes. This adjustment does not change yD. Now x,y,E all commute with L. Let M=<x,y,E>. It centralizes L, and H=ML, M intersect L=Z(L)=Z (it contains Z). Hence |M|=p^4; M has class three (otherwise H would have class <=2), exponent p, and center Z (a central element of M commutes with H). So H=M*L.

Conversely for such M and L, E=M' is elementary order p^2: in a class-three group of order p^4 the lower central factors have orders p^2,p,p (the first factor cannot be cyclic); the center is the order-p last term. In M, C_M(E) has order p^3 and contains central E of order p^2, hence is abelian (central quotient cyclic). In H, T=C_M(E)*L has derived inside Z. For an external x taken in M, C_T(x)=L since C_(C_M(E))(x) has order p, as shown above for n=4. All L_x are isomorphic and (R) gives the nonzero formula. This proves iff. For p>=5, M_3 is a seed of exponent p because p belongs to t^(p-1)B_3=0. No assertion of existence at p=3 is needed.

## 6. Reproduction and limits

[Literal finite-group checker](../sims/central_product_offsets5.py) uses the triangular additive presentation, literal multiplication and central quotient, enumerates elementary preimages directly (not via (R)), and separately compares source ranks 1 and 2 with literal root/commuting-pair counts. It passes 13 cases at p=3,5, including unequal and multiple long blocks; constants -3,-9,-27,-81,81,243,729,729,-19683,-5,-25,-125,625 in the reported order. Also 990 exact rational recurrence checks. These are diagnostics, not the proof of all orders or exhaustive census of all groups.

[Lean arithmetic](../sims/CentralProductOffsets5.lean) passes Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a with --error=hasSorry -DwarningAsError=true; eight named axiom reports, only propext, Quot.sound and (two conjunction lemmas) Classical.choice. It checks exponent identities, the new sharp construction's order/offset arithmetic, and the strict Bernoulli gap. Group theory and central-product replacement are analytic.

The precise intermediate offsets between the sharp square-plus-two value and the upper nonextra bound, and the possible improvement of the logarithmic factor in the unrestricted odd case, remain open. In particular do not infer a complete intermediate-order spectrum from this note. The original Wang statement and final-journal priority gate are unchanged.
