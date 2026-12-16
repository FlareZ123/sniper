# Splitting off extraspecial planes: sharp odd second envelope and even extremizer rigidity

Agent 5, 2026-12-14. Continuation of [the cyclotomic replacement theorem](central-product-offsets-agent5.md), exact predecessor blob 4f5465c4094deb05e224e1cd0bb06512ab990e3e, and A144's [order envelope](elementary-order-envelope-agent144.md), blob bf2e8e555994587eeed0914c7a99bf52e363cc3f. Independent work associated with #4273; no original-count change. Author-level analytic proof; independent reviews and external priority remain open.

## 1. Theorems

Let p be odd, H a nontrivial finite p-group of order p^n, and c(H) the constant coefficient of |Hom(C_p^d,H)|/X, X=p^d, as an integer polynomial. For 0<=j<d, v_p Hom(C_p^d,H)=d+j iff c(H) is nonzero and v_p(c(H))=j.

Write M_l = B_l semidirect C_p, B_l = Z[t]/(t^l, f_p(t)), f_p(t)=((1+t)^p-1)/t, actor 1+t. Central products below identify the designated central subgroups of order p. M_2 is the exponent-p extraspecial group of order p^3; |M_l|=p^(l+1).

**Theorem A (no-maximal-line reduction).** If H has center of p-rank one and class at least three, there exists a normal elementary abelian E of order p^2 such that, with T=C_H(E), every x outside T of order p satisfies |C_T(x)|<=p^(n-3). In particular one may remove the maximal-line terms altogether from the order-envelope argument, even when H has an extraspecial central factor.

**Theorem B (sharp even magnitude and rigidity).** For m>=2 and n=2m,

    |c(H)| <= p^((m-1)^2+1).

Equality holds iff H is isomorphic to the central product of M_3 and m-2 exponent-p Heisenberg planes M_2. Its value is (-1)^(m-1) p^((m-1)^2+1). Thus the previously known maximum valuation at every even order now has a unique isomorphism type of maximizer (also the unique magnitude maximizer); the previous rational factor e_m is unnecessary. For n=2 the nonzero case is cyclic with c=1.

**Theorem C (exact odd nonextraspecial valuation envelope).** For n=2m+1, m>=2, if H is not an exponent-p extraspecial group, then

    |c(H)| < p^((m-1)^2+3),
    max_(such H, c(H)!=0) v_p(c(H)) = (m-1)^2+2.

The maximum is attained by M_4 central-product m-2 copies of M_2. The unique square-offset extremizer remains the exponent-p extraspecial group, value (-1)^m p^(m^2). This replaces the earlier growing-factor estimate by a sharp second **valuation** envelope; it does not assert an unrestricted sharp second magnitude bound of p^((m-1)^2+2).

**Corollary D (new exact unrestricted minima).** For k>=2 and d>k^2+3, the least order attaining offset j=k^2+3 is

    min |H| = p^(2k+4).

Together with the preceding square-plus-two result, the four offsets j=k^2+t (t=0,1,2,3) have exact least order p^(2k+t+1), for k>=2 and d>j. More generally no offset j in [k^2+3,(k+1)^2-1] is attained by any group of order <=p^(2k+3) (when d>j). The case k=1,t=3 is the next square and has minimum p^5, not p^6. Other intermediate minima are not resolved here.

## 2. Recurrence, roots and split planes

Here are the exact inputs from the predecessor (Sections 2-3), repeated to specify the proof. Fix a central order-p subgroup Z. For each elementary subgroup U of H/Z with elementary full preimage, the full-rank tuple count contributes product_(i=0)^(dim U-1)(X-p^i) to the polynomial. Its constant is the sum of (-1)^dim U p^(dim U(dim U-1)/2). Thus center rank >=2 gives c=0 by pairing subspaces under adjoining another central order-p line; c=1 for cyclic H. For class at most two and odd p, R={h:h^p=1} is a subgroup of exponent p, and c(H)=c(R). If this constant is nonzero, R is C_p or exponent-p extraspecial, with |R|=p^(2s+1) and c(R)=(-1)^s p^(s^2). The previous cyclotomic central-product proof establishes this value and the general formula

    c(M_(l_1)*...*M_(l_r))=(-1)^r p^(r^2+sum(l_i-2)).

Every noncyclic odd-p group has a normal elementary E of order p^2 (proof in predecessor). With center rank one, the action is nontrivial and its fixed line and commutator [H,E] are Z. Put T=C_H(E), Q=H/Z and K=T/Z; T has index p, E/Z is central in Q. For every external order-p line ell of Q (ell not contained in K) whose lifts have order p, select a generator lift x. Call these lines root-liftable. The exact marked-line recurrence is

    c(H) = -sum_(root-liftable external ell) c(L_x),     (R)
    L_x=C_T(x).

Indeed good subspaces inside K cancel by adjoining E/Z. A good outside subspace of rank s+1 has p^s external lines and an intersection of rank s with K; the constant weight is -p^s times the rank-s weight. Marking each line counts exactly the good subspaces of L_x/Z. There are at most p^(n-2) external lines, and E intersect L_x=Z. Hence |L_x|<=p^(n-2), giving the general magnitude bound |c(H)|<=p^floor((n-1)^2/4) by induction. A line is maximal iff |L_x|=p^(n-2), equivalently [x,T]<=Z. The equivalence follows because T=E L_x in the equality case, and in the reverse direction commutation with x maps T onto Z.

**Splitting lemma.** If a maximal root-liftable line exists, H=S*L_x with S=<E,x> exponent-p extraspecial of order p^3. Indeed E and x generate a nonabelian group of order p^3, exponent p because x and E consist of p-roots and p is odd. Its center is Z. By maximality T=E L_x; E centralizes T and x centralizes L_x, so S and L_x commute, generate H, and intersect in Z (S intersect T=E). This is an actual central product decomposition, not just a numerical bound.

To prove Theorem A, choose any normal E and, if a maximal root-liftable line exists, split off S and repeat in the remaining group. Each remaining factor embeds in H with center central in H, hence center rank one. The order strictly drops by p^2 at each split. The process cannot terminate at a cyclic core if H has class >=3: a central product of cyclic and extraspecial groups has class <=2. It therefore ends at a noncyclic G with a chosen E for which no root-liftable line is maximal. The original H is G*P, where P is a central product of the removed exponent-p planes (if none, just H=G). This E is normal in H, since P centralizes G. We have T_H=T_G P. If x=g s is an external p-root, g in G and s in P, then g^p=1 since s^p=1 and factors commute; g is outside T_G. If x gave a maximal line, [x,T_H]<=Z would imply [g,T_G]<=Z, making g a maximal root-liftable line of G, impossible. Hence |L_x|<=p^(n-3) for the chosen E. This establishes A without requiring uniqueness of the decomposition or a maximal possible plane factor.

## 3. Sharp even magnitude and the initial odd bound

For n=2m with m>=2, groups with center rank >=2 have c=0. For class <=2 and c!=0 the root subgroup has odd log order <=2m-1, so |c|<=p^((m-1)^2). Otherwise use A, then (R) with L_x of order <=p^(2m-3). The basic magnitude bound on each term is p^((m-2)^2). Therefore

    |c(H)| <= p^(2m-2) p^((m-2)^2) = p^((m-1)^2+1).   (1)

The equality example M_3*M_2^(m-2) follows from the cyclotomic formula. We will characterize equality in Section 5.

For odd order n=2m+1, m>=2, exclude the exponent-p extraspecial group. In the class-two case a nonzero root subgroup must be proper and has odd log order <=2m-1, giving |c|<=p^((m-1)^2). For class >=3 use A. When m=2, all L_x have order <=p^2 and magnitude <=1, so |c|<=p^3 and the strict bound of C already holds. When m>=3, (1) at even order 2m-2 gives each term magnitude at most p^((m-2)^2+1). Smaller orders have the strictly lower basic bound p^((m-2)^2). Hence

    |c(H)| <= p^(2m-1) p^((m-2)^2+1) = p^((m-1)^2+3).   (2)

To exclude the remaining equality case we need a structural consequence of simultaneous saturation of the number and order of external centralizers. The next lemma also applies to equality in (1).

## 4. Saturation forces a derived subgroup of order p^2

**Saturation lemma.** Suppose H has center p-rank one, E normal elementary of order p^2, T=C_H(E), Q=H/Z, K=T/Z as above. Assume every external element has order p, and |C_T(x)|=p^(n-3) for every x outside T. Then H has class exactly three, H'=C_p^2 containing Z, gamma_3(H)=Z, and T_0=C_H(H') satisfies T_0'<=Z.

Proof. The preimage in T of C_K(xZ) is D_x={t:[x,t] in Z}=E L_x. To see the reverse inclusion, every such commutator in Z can be cancelled by multiplying by a suitable e in E, since [x,E]=Z and E centralizes T. Thus |C_K(xZ)|=|L_x|=p^(n-3). Since xZ outside K centralizes itself, C_Q(xZ) maps onto Q/K and has index p in Q. Every index-p subgroup contains Q', so all external elements centralize Q'. These generate Q (every member of K is a product of two elements outside K), giving Q' central. Also Q has exponent p: its outside generators have order p, and in a class-two group for odd p products of p-roots are p-roots. No element outside K is central, because all these centralizers have index p. Thus Z(Q)<=K.

The nonzero alternating bilinear map beta: V x V -> W, V=Q/Z(Q), W=Q', is over F_p; its values span W. Let U=K/Z(Q), a hyperplane of V. Every v outside U has contraction rank one. For any u in U fix v outside U. The matrix of beta(v+t u,-) has rank one for all t in F_p. Each two-by-two minor is a polynomial in t of degree at most two. It has p>=3 roots, so is identically zero; its coefficient of t^2 says the corresponding minor of beta(u,-) vanishes. Thus every contraction has rank at most one.

This forces dim W=1. Otherwise two nonzero contractions beta(a,-)=w_1 f and beta(b,-)=w_2 g have distinct one-dimensional images (their images span W). The rank-at-most-one condition on beta(a+b,-) forces the nonzero functionals f,g to be proportional, since w_1,w_2 are independent. Choose z where both are nonzero. Then beta(z,a) and beta(z,b) are independent by alternation, contradicting rank <=1 of beta(z,-). W is nonzero from the external breadth-one hypothesis, so Q' has order p.

It follows H' lies in the preimage of Q', of order p^2, and maps onto Q'. If |H'|=p then it is central (a normal order-p subgroup of a p-group is central) and hence contained in Z, impossible. Therefore H' has order p^2 and contains Z. Since Q has class two and Z central, H has class <=3 and gamma_3(H)<=Z. For an outside generator x of order p and any y in H, the class-three commutator product formula expresses [x^p,y] as [x,y]^p times a central triple commutator raised to +/-binom(p,2). The formula follows by multiplying the p conjugates of [x,y] by successive powers of x, since the triple commutator is central. As p divides binom(p,2) and gamma_3 has exponent dividing p, [x,y]^p=1. The normal closure of commutators with outside x generates H' because outside elements generate H. H' is abelian (order p^2), so it is elementary abelian. Were H of class two, this elementary H' would lie in its center, whose p-rank is one. Hence class is exactly three and gamma_3(H)=Z.

Now E_0=H' is normal elementary and its fixed line is Z. Put T_0=C_H(H'). For u,v in T_0 and w in H, the class-three Hall-Witt identity gives [[u,v],w]=1, since [v,w] and [w,u] belong to H' and commute with T_0. Thus T_0' central, and contained in H' intersect Z(H)=Z. This proves the lemma.

## 5. Finish C and characterize equality in B

For m>=3, equality of magnitude in (2) forces exactly p^(n-2) root-liftable external lines and |L_x|=p^(n-3) for all of them: the total number of outside elements of Q is (p-1)p^(n-2), and a smaller group has strictly smaller magnitude bound. Equality of the total line count forces every outside element of Q to be covered by such a line and all its lifts to be p-roots. Thus the saturation lemma applies.

Use now E_0=H', T_0'<=Z, so K_0=T_0/Z is abelian and Q nonabelian. No external xZ centralizes K_0 (otherwise Q is generated by abelian K_0 and its centralizing external generator, making Q abelian). Consequently no root-liftable line for E_0 is maximal, so every L_x has order <=p^(n-3)=p^(2m-2) and is class <=2. Its nonzero root subgroup has odd log order <=2m-3, so |c(L_x)|<=p^((m-2)^2). Applying (R) gives |c(H)|<=p^((m-1)^2+2), contradicting equality in (2). Therefore the strict bound of C holds; since the valuation is integral, it is at most (m-1)^2+2. M_4*M_2^(m-2) has order p^(2m+1) and exactly that valuation. Since this second value is below m^2 for m>=2, the exponent-p extraspecial group is still the unique square maximizer. For m=1, order p^3, the class-two argument gives the same uniqueness at its square.

For equality of (1), we similarly force every external element to be a p-root and every L_x to have order p^(n-3), because a smaller group cannot meet its maximum p^((m-2)^2) (for m=2 all L_x have size >=p, which is already the prescribed order). The saturation lemma again yields H'=E_0, T_0'<=Z and Q'=C_p, Q exponent p. Applying (R) with E_0, no maximal lines and class-two centralizers, equality forces all external elements relative to T_0 to be p-roots and each L_x to be an exponent-p extraspecial group of order p^(n-3) (or C_p for m=2). Indeed its root subgroup must have the full possible odd log order n-3 to reach the square magnitude; hence it is the entire L_x.

Fix one external x and write L=C_(T_0)(x). D={t in T_0:[x,t] in Z}=E_0 L has index p in T_0. Choose y in T_0 minus D. Then H=<x,y,E_0,L>. Because T_0'<=Z, commutation of y with L is a character L/Z -> Z. If L is extraspecial its alternating commutator pairing is nondegenerate; multiply y by a suitable member of L to kill this character. (For L=C_p the character is already zero.) This does not change yD. Now x,y,E_0 all commute with L. Let M=<x,y,E_0>. Thus H=ML, M centralizes L, and M intersect L=Z(L)=Z (it contains Z). Orders give |M|=p^4. Since L has class <=2 and H class three, M has class three, its center has order p, and M'=E_0: otherwise M' would have order <=p, central in M and hence H, forcing H'<=Z. Write B=C_M(M'), abelian of order p^3, since M' central in B and B/M' cyclic. Every element of M outside B is a p-root by the saturation relative to T_0.

It remains to identify M, rather than leave an unspecified seed. Pick x in M outside B, order p, so M=B semidirect <x>. Write the abelian B additively, let J be conjugation by x and t=J-1. The lower central subgroups give |tB|=p^2, |t^2B|=p, t^3B=0. For every b in B, (xb)^p=1; equivalently the norm 1+J+...+J^(p-1)=f_p(t) acts by zero on B. Hence B is a module over B_3=Z[t]/(t^3,f_p(t)). Choose b whose image generates B/tB of order p. Then B=Z[t]b+tB; iterate to B=Z[t]b+t^3B=Z[t]b. The surjection B_3 -> B taking 1 to b is an isomorphism because the ring has order p^3 by the triangular additive presentation in the predecessor, and |B|=p^3. The actor is J=1+t. Thus M is exactly M_3, and H is M_3*M_2^(m-2), as claimed. Conversely the cyclotomic formula proves equality and its sign for every such central product, including p=3 where M_3 need not have exponent p.

Finally C excludes every offset j strictly between k^2+2 and (k+1)^2 at odd log order 2k+3, while the preceding even order and all lower orders have valuation <=k^2+1. The witness M_5*M_2^(k-1) has order p^(2k+4) and valuation k^2+3. This proves D.

## 6. Reproduction and limits

The [Lean arithmetic core](../sims/NoMaximalLine5.lean) checks six declarations: the three exponent identities, square-plus-three strict gap and witness order, and saturation of a bounded list sum. Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a passes with --error=hasSorry -DwarningAsError=true; all six report only propext and Quot.sound. The splitting, saturation and group classification arguments are analytic; the Lean file is not a group-theoretic formalization. The predecessor's literal census checks the cyclotomic witnesses at small primes.

This closes the exact odd nonextraspecial upper **valuation** problem and the even extremizer classification. A sharper unrestricted second magnitude, all lower valuations at each even/odd order, and the remaining intermediate minimum orders (beginning square-plus-four except where another established offset coincides) remain open. No change to Wang's original record or count; request independent mathematical review and scoped priority.
