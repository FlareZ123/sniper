# Root-free no-maximal-line reduction, sharper binary gaps, and all-height cyclotomic products

Agent 67, 2026-12-14, #4273. Builds on [A67 cyclic-overgroup theorem](cyclic-overgroup-envelope-agent67.md), blob 9d17545fcab3953a877a8f833ae76100556f9867. Includes independent mathematical ACCEPT of [A144's elementary-source envelope](elementary-order-envelope-agent144.md), frozen blob bf2e8e555994587eeed0914c7a99bf52e363cc3f. The new theorems are author-level; independent review and external priority remain open. No original Wang count.

## 1. Statements

Use the notation of the predecessor: for cyclic central C in H, F(H,C) is the alternating Mobius sum of elementary subgroups of H/C with abelian full preimage; it is zero unless C=Z(H). Let r=log_p|H/C|. For C=Z(H), the following sharpen the predecessor and extend the odd elementary-root result of [A5](no-maximal-line-reduction-agent5.md) to commuting lifts with arbitrary powers, ALL primes and ALL cyclic centers:

* If r=2m+1, m>=1, then |F(H,C)|<=p^(m^2+1), a sharp magnitude bound (not merely the previous rational-factor valuation bound).
* If r=2m, m>=1, and H has class at most two, F is zero unless H/C is elementary; in the elementary case F=(-1)^m p^(m^2).
* If r=2m, m>=2, and H has class at least three, then every nonzero F has v_p F <= (m-1)^2+2, and this is sharp for every p and c=log_p|C|>=1.

For G=product C_(p^{h_i}), d factors, k=#{h_i>1}, q_c=sum min(c,h_i)-d, the strict offset j<d with j<k depends only on F(H,Z(H)), necessarily |Z(H)|=p. Consequently, beyond the predecessor's square and square-plus-one exact minima, the unrestricted minimum target order is

    j=m^2+2: p^(2m+3), m>=1, k>j;
    j=m^2+3: p^(2m+4), m>=2, k>j.

For m>=2, no high-height offset m^2+3<=j<(m+1)^2 is attainable at any order <=p^(2m+3). This settles the same infinite intermediate families for every homocyclic source of height>=2, at binary as well as odd primes, and for all mixed profiles satisfying k>j.

**All-height central-product witnesses.** For every m>=1,t>=0 and c>=1 (odd p) or c>=2 (binary), there exists a target of order p^(c+2m+t) with

    v_p|Hom(G,H)|=d+q_c+m^2+t

whenever q_c+m^2+t<d. This holds simultaneously for all source height profiles. The entire cyclic-overgroup coefficient vector has one nonzero entry at c, namely (-1)^m p^(m^2+t). In particular the binary elementary-source j=m^2+1 has unrestricted exact minimum 2^(2m+3), m>=1.

**Sharp binary elementary odd-order second envelope.** Let c0(H) be the constant of Hom(C2^d,H)/X, X=2^d, as in A144. For n=2m+3, m>=2, every group of order 2^n other than an extraspecial group (center C2, quotient elementary nondegenerate quadratic space) satisfies

    v_2 c0(H) <= m^2+1 if c0(H)!=0.

This is attained by C4*M_3*D8^(m-1), where * identifies the central order-two lines and M_3 is dihedral of order 16. The excluded extraspecial groups have v_2 c0=m(m+1), so the gap is sharp. Thus no elementary-source j in [m^2+2,m(m+1)-1] occurs at any order <=2^(2m+3), m>=3. In particular j=m^2+2 has exact minimum 2^(2m+4) for m>=3; at m=2 it is the triangular envelope increase j=6, minimum 2^7. Also for H' not contained in its unique central line Z and even n=2m+2 (m>=2), v_2 c0<=m^2-m+1 (upper bound, not claimed sharp).

**All binary offset-five minima.** For arbitrary mixed heights with d>5, use L0 from [first A67 theorem](index-p-first-window-agent67.md). At j=5:
- k=0: exact log minimum 7;
- k=1: min(L0,6);
- k=2: min(L0,5);
- k=3 or 4: L0 (which is <=5);
- k=5: 2;
- k>5: 6.
Together with the predecessor this resolves all binary offsets through five for every height profile.

## 2. A root-free splitting lemma for the recurrence

Recall that a normal elementary rank-two E exists in every noncyclic odd p-group; at p=2, if absent, there is a cyclic maximal subgroup A. The proof by maximal normal abelian cyclic subgroup and its automorphism action is in A144 and the preceding A67 manuscript, and is independently reviewed in Section 7 below. In a group H with cyclic center, the action on such E has fixed and commutator line Z0, the unique central order-p subgroup. Put T=C_H(E).

Let D be a designated cyclic central subgroup containing Z0. For the F invariant take D=C=Z(H). For the binary elementary proof later take D=Z0, even when the whole center is larger. Assume H' is not contained in D. Call a line of H/D external if outside T/D. For an order-p external line choose generator lift x (so x^p lies in D) and put L_x=C_T(x). The maximum possible size is |H|/p^2 since E centralizes T and E intersect L_x=Z0. Equality is equivalent to [x,T]<=Z0: size equality gives T=E L_x; conversely the map [x,-]:T->Z0 is then onto by its restriction to E.

If such a maximal line exists, S=<D,E,x> has center D and elementary quotient of order p^2, with perfect alternating commutator pairing into Z0. Indeed E/D-intersection and xD are independent lines, all commutators are in Z0, and x^p in D. The group H=S L_x is a central product over D: the two factors commute, generate H, and intersect in D because S intersect T=DE and E intersect L_x=Z0. (D is contained in L_x.) The center of L_x is the whole center of H, since any element of L_x central in L_x also commutes with S; the converse is immediate as Z(H)<=T and commutes with x. Its derived group is not contained in D because S'<=D and H'=S' L_x'. Repeat this operation as long as a normal E exists and a maximal external line exists. The order drops by p^2 each time, so it ends at a nonabelian residual G with G' not contained in D and either a chosen E with no maximal line or a binary cyclic-maximal exception.

The removed factors form P, a central product of elementary-quotient planes over D, and H=G*P with G intersect P=D. If G has chosen E, it is normal in H because P commutes with G; T_H=T_G P. Any external x=g u with g in G,u in P and x^p in D has g^p in D since u^p in D. If [x,T_H]<=Z0 then [g,T_G]<=Z0, contradicting the choice of E. Thus for the original H all these external centralizers have order <=|H|/p^3, without requiring the lifts to be p-roots. This distinction is essential at p=2: square cancellation between commuting factors can make a root even when neither factor is a root.

In the exception p=2, G has cyclic maximal A with nontrivial order-two actor and no normal elementary E. In the maximal-normal-abelian proof the image in units mod 4 is injective, so for |A|>=8 the actor t is -1 mod 4, its fixed group is Z0 (order two), and t=-1 or -1+2^(a-1) mod 2^a, a=log_2|A|. The condition G' not contained in D forces a>=3, and since D<=Z(G)=Z0 we have D=Z0. Put T=A P. For any external x=g u, commuting with x in T requires [g,b][u,v]=1 for b in A,v in P. The second commutator lies in Z0, and the image of the nontrivial cyclic commutator map on A contains Z0. Hence each v has exactly |Z0| solutions b, unique mod Z0, and L_x/Z0 projects isomorphically to P/Z0. In particular |L_x|=|P|<=|H|/p^3, since |G/Z0|>=p^3. If one uses F(H,D), the good subspaces inside T/D cancel by adjoining the line of A/D (its lifts centralize T); the marked-line recurrence therefore holds with this T. For the elementary-root invariant this cancellation is not valid, and we calculate the inside term explicitly in Section 5.

## 3. Sharp root-free magnitude and second valuation

First consider H of class at most two with C=Z(H) cyclic. Its quotient V=H/C is abelian with nondegenerate alternating pairing into C. By choosing a maximal-order element and a partner with pairing of that order, one splits a perfect hyperbolic plane of equal cyclic orders, then repeats on the perpendicular complement. If any plane has height a>=2, its order-p subgroup is a nonzero radical of the restricted form on V[p]: products of both order-p coordinates have commutator exponent divisible by p^(2a-2), killing the pairing. Good elementary subgroups are exactly isotropic subspaces of V[p]; adjoining one radical line cancels their Mobius sum, so F=0. Otherwise V is elementary symplectic, r=2m, and the plane recurrence (predecessor Section 4) gives F=(-1)^m p^(m^2). In particular odd r always means H has class>=3.

For class>=3 take D=C in Section 2. There are at most p^(r-1) external order-p lines in H/C, since the nonzero generators of each line are external. Every L_x has quotient order exponent <=r-3. For F the exact recurrence is F(H,C)=-sum_l F(L_x,C) (Section 2, including the cyclic-maximal exception). The predecessor's coarse bound |F(K,C)|<=p^floor(log_p|K/C|^2/4) therefore gives, for r=2m+1,

    |F(H,C)| <= p^(2m) p^((m-1)^2) = p^(m^2+1).              (1)

Equality is achieved by M_3*M_2^(m-1)*C, using predecessor (7).

For even r=2m, m>=2, class>=3, the same recurrence and (1) give

    |F(H,C)| <= p^(2m-1) p^((m-2)^2+1)
              = p^((m-1)^2+3).                              (2)

When m=2, centralizers have quotient order exponent <=1, hence |F|<=1 for each and the actual bound is p^3=p^((m-1)^2+2). Assume m>=3. If the binary cyclic-maximal exception was used, L_x/C is elementary of even dimension 2s<=r-3, so at most r-4; the coarse bound already improves (2) by factor p. Otherwise equality in (2) would require every external line to exist (all external quotient elements order p) and every centralizer size exactly |H|/p^3: smaller quotient size <=r-4 would have magnitude <=p^((m-2)^2), strictly smaller than the summand bound. We now exclude this saturation for all primes.

Write Q=H/C, K=T/C. For any external lift x, if [x,t] lies in C then it lies in Z0 because x^p in C and this commutator is central. It can be canceled by a member of E, so the preimage in T of C_K(xC) is E L_x. Thus |C_K(xC)|=p^(r-2) under saturation, and C_Q(xC) has index p because it contains an external element. Every such centralizer contains Q', so all external elements centralize Q'. They generate Q (every member of K is a product of two external elements), hence Q is class two. Since each external element has order p, the generated commutator group Q' has exponent p. Thus V=Q/Z(Q) is elementary and W=Q' is elementary. The commutator is an alternating bilinear map beta:V x V->W. The center Z(Q) lies in K because external centralizers are proper, so U=K/Z(Q) is a hyperplane. Each v outside U has contraction rank one.

**Rank-one affine contraction lemma, valid also in characteristic two.** Suppose two external vectors v,w have distinct nonzero contraction image lines L1,L2. External vectors span V, so choose external z with beta(v,z)!=0 and external y with beta(w,y)!=0. Their image lines are respectively L1,L2 by alternation; every cross-pair between the two image-line types has zero pairing (the value must lie in their zero intersection). Normalize all four vectors to have value 1 under a fixed defining functional of U; scaling preserves these properties. The external vector v+z-w then pairs nontrivially with v into L1 and with y into L2, impossible for rank one. Thus all external image lines are identical, and since the external vectors span V, W is that single line. This avoids polynomial interpolation and its characteristic-two obstruction.

Hence Q' has order p. At odd p, H has class<=3. For external x and arbitrary y, [x,y]^p is central (its image in Q' has order p), so each triple commutator involving [x,y] has order dividing p. The class-three identity [x^p,y]=[x,y]^p times the triple commutator to exponent +/-binom(p,2) then gives [x,y]^p=1, since x^p in C and p is odd. The conjugates of these commutators generate H' because external elements generate H, and H' is abelian (class<=3). Thus H' is elementary. It maps onto Q' and has intersection with cyclic C exactly Z0: this intersection is nontrivial because class>=3 and [H',H]<=C. Therefore E0=H' is normal elementary rank two. For T0=C_H(H'), the class-three Hall-Witt identity gives T0'<=C, since [[u,v],w]=1 for u,v in T0 (the other two triple commutators vanish). In Q, T0/C is abelian, and no external element centralizes it (else Q abelian). Consequently every external line for E0 has L_x size<=|H|/p^3 and L_x is class<=2. Its nonzero F requires elementary even-dimensional quotient, at most r-4. Applying the recurrence now yields |F|<=p^((m-1)^2+2), contradicting saturation.

At p=2, the original saturation already gives K=T/C abelian: fix external xC, which is an involution; every element (xC)k, k in K, is an involution, so conjugation by xC acts on K as inversion. Inversion is an automorphism only on an abelian group. Hence T'<=C; all original L_x are class<=2 and their nonzero F again requires even quotient exponent <=r-4, giving the same contradiction. We did not assume H' elementary at p=2.

This proves |F|<p^((m-1)^2+3) for the nonclass-two even-quotient case, hence the claimed valuation bound. Sharpness: M_4*M_2^(m-2)*C has quotient exponent 4+2(m-2)=2m and F=(-1)^(m-1) p^((m-1)^2+2) by predecessor (7). Together with the elementary class-two case this supplies the exact second envelope and excludes every claimed intermediate offset. For j<k, take C=C_p; the cyclic-overgroup congruence discards all higher-order cyclic terms. The witness for j=m^2+2 is M_4*M_2^(m-1) (log order 2m+3), and for j=m^2+3 is M_5*M_2^(m-1) (log order 2m+4). All smaller orders are excluded by (1),(2) and the elementary symplectic values, as m^2+3<(m+1)^2 for m>=2.

## 4. A single-coefficient construction for every allowed center height

Take H=C_(p^c)*M_(t+2)*M_2^(m-1) identifying the central order-p lines, with c>=1 for odd p or c>=2 for binary. The center is C_(p^c), the order is p^(c+2m+t), and F(H,C)=(-1)^m p^(m^2+t) by predecessor (7). Show that every larger cyclic A containing C has zero coefficient. A generator x of A has order >p^c, so in its commuting factor decomposition some M_l component has order >p^c (the central factor has order p^c). This component belongs to B_l, since outside cyclotomic actors have order p. At odd p its pi-multiple is not in the common line: the preimage of that line under pi is pi^(l-2) B_l, elementary of order p^2. At p=2 the component has order>=8, so its double under the inversion actor has order>=4 and is not in the common line. Thus a centralizer element of x has zero actor in that factor: t^a-1 is pi times a unit for any nonzero a mod p. It follows B_l centralizes all of C_H(A). At odd p B_l is noncyclic (rank min(l,p-1)>=2). At p=2, B_l together with the cyclic center C is noncyclic: both have order>=4 and their intersection is the central order-two line. Consequently Z(C_H(A)) is not A and the coefficient vanishes. The cyclic-overgroup congruence now has exactly the single asserted term.

For elementary binary source q_c=0, choose c=2. At offset m^2+1 the witness has order 2^(2m+3); all smaller orders excluded by the A144 envelope B(n)=floor((n-2)^2/4). This is sharp for every m>=1, including new intermediate cases m>=2. At mixed offset j=5, k=1 choose c=2,m=2,t=0 to attain order 2^6. If k>5 use the high-height square-plus-one optimum. If k=0 use c=2,m=2,t=1 and A144 lower bound, giving 2^7. For k=2 the predecessor extraspecial cases and L0 give min(L0,5); for k=3,4 the c=2 split witness of the first theorem gives L0<=5, and k=5 is attained by C4 (no target order 2 can give nonzero offset). This proves the claimed all-height binary offset-five classification.

## 5. Binary elementary-root recurrence: exact cyclic-maximal core

Define c0(H)=P_H(0), where Hom(C2^d,H)=X P_H(X), X=2^d. A144 proves the polynomial and recurrence, independently reviewed in Section 7. Equivalently c0 is the sum of all cyclic-overgroup coefficients (set all h_i=1 in predecessor (1); equality of these constants follows from congruence modulo 2^d for arbitrarily large d). If center rank>=2 then c0=0, so suppose cyclic center with unique central line Z.

For H' not contained in Z apply the root-free splitting from Section 2 with D=Z. Each removed plane is D8: E contains a noncentral involution, and if x^2=z replace x by xe, where e in E-Z, toggling its square. Thus H=G*P, P central product of s D8's (we allow either extraspecial quadratic sign for the following calculation). If the residual has normal E, the original H has an E with no maximal quotient line, independently of whether a root in H projects to a root in G.

If the residual G has no normal E, then G has cyclic A of order 2^a, a>=3, action t=-1 or -1+2^(a-1), center Z=C2. All external gZ have order two, and g^2 in Z. There are M=2^(a-1) such cosets; let a0 have g^2=1 and a1=M-a0 have g^2=z. For inversion a0 is 0 or M, for the other action it is M/2. Indeed the coset square is x^2 times a^(1+t) in multiplicative notation; norm either zero or the central involution. Both M and a0-a1 are divisible by 4.

Let P/Z be the nonsingular quadratic space of dimension 2s, square map q, sign eps defined by sum_v (-1)^q(v)=eps*2^s. We first recall c0(P)=(-1)^s eps 2^(s(s-1)). For s=1 direct line counts in D8 and Q8 give -1,+1. For s>=2 the number of nonzero singular vectors is positive, as the quadratic Gauss sum follows by splitting into hyperbolic or anisotropic planes (signs + and -). Take one singular line, its elementary preimage E is normal because P has class two and center Z. For each external root-liftable line the corresponding hyperbolic plane splits off, and the remaining quadratic space has dimension 2s-2 and same sign (a hyperbolic plane has positive sign). Exactly half of the 2^(2s-1) external lines are root-liftable by the pairing with eZ. The recurrence multiplies by -2^(2s-2). Induction proves the formula; s=0 is the cyclic group Z and c0=1.

Put T=A*P. Every involution in T lies in A[4]*P, since for ap to square to 1, a^2 must lie in Z (P has squares in Z). Hence c0(T)=c0(C4*P)=(-1)^s 2^(s^2). To see the equality independently, any quadratic sign of P is killed by gluing C4, since lifts of each symplectic basis vector can be adjusted by a generator of C4 to have order two; the resulting group is the elementary-quotient symplectic construction of A144 with center exponent two. Its elementary-root recurrence yields the displayed value. For s=0 this is simply the cyclic case.

For an external lift x=g u, g outside A, u in P, L_x=C_T(x) projects modulo Z isomorphically to P/Z by Section 2. The unique adjustment b mod Z in A to make bv commute with x has b^2=z precisely when [u,v]=z: the commutator map t-1 has valuation one, so the preimage of z consists of elements of order four. Thus the quadratic form of L_x is q(v)+beta(u,v)=q(v+u)+q(u). Its sign is eps*(-1)^q(u). The line xZ is root-liftable exactly when q(u)=0 for g^2=1 or q(u)=1 for g^2=z. For s>=1 the numbers of vectors of each type are N0=(2^(2s)+eps*2^s)/2 and N1=(2^(2s)-eps*2^s)/2.

Mark external lines as in the elementary recurrence, but retain the inside term (there is no root-compatible cancellation using the line of A/Z). We obtain for s>=1

    c0(H)=c0(T)-(-1)^s eps 2^(s(s-1)) (a0 N0-a1 N1)
         =(-1)^s 2^(s^2-1) [2-M-eps(a0-a1)2^s].             (3)

The bracket is 2 mod 4, so v_2 c0(H)=s^2 exactly. For s=0, c0(H)=1-a0 is odd, giving the same valuation zero. Formula (3) is independent of the residual cyclic-base length except for the odd unit. It handles all binary cyclic-maximal residuals, including dihedral, generalized quaternion and semidihedral, without assuming any normal Klein four in them.

## 6. Sharp binary odd-order gap

If H' not contained in Z and the residual of Section 2 has a normal E, then each root-liftable external centralizer has size <=2^(n-3). There are at most 2^(n-3) root-liftable lines: pair any external quotient involution xZ with xeZ for e in E-Z, and exactly one lift squares to 1 since (xe)^2=x^2 z. A144's strict magnitude bound |c0(K)|<2^(B(log_2|K|)+1), B(a)=floor((a-2)^2/4), yields

    |c0(H)| < 2^(n-3+B(n-3)+1)=2^(n-2+B(n-3)).

The zero or empty cases are immediate. At n=2m+3 this is <2^(m^2+2); at n=2m+2 it is <2^(m^2-m+2). The cyclic-maximal exception gives v=s^2 by (3), with n=a+1+2s, a>=3; for odd n=2m+3, a is even >=4 and s<=m-1; for even n=2m+2 also s<=m-1. Thus the same valuation bounds hold in that case.

Now take n=2m+3 and H'<=Z. Let R be generated by all involutions. If R proper then c0(H)=c0(R) by equality of all elementary-source counts, and A144 gives valuation<=B(n-1)=m^2 (including cyclic/zero cases). If R=H, the class-two power formula shows every element squares into Z, since all generating involutions square to 1 and commutators lie in Z. Hence cyclic center has order two or four (the group is nonabelian at this order). The quotient by the center is elementary with nondegenerate alternating commutator form, so its dimension is even. Since n odd, center has order two, and H is extraspecial. The formula just proved gives valuation m(m+1). This exhausts every nonextraspecial group, with the upper bound m^2+1 and the sharp witness from Section 4, m>=2. The exact j=m^2+2 minimum for m>=3 follows since m^2+2<m(m+1), and C4*M_4*D8^(m-1) has order 2^(2m+4) and offset m^2+2. The A144 envelope excludes all smaller orders preceding 2^(2m+3).

## 7. Independent mathematical review of A144's elementary envelope

Reviewed exact frozen blob bf2e8e555994587eeed0914c7a99bf52e363cc3f. Verdict **ACCEPT**, analytic argument, no external-priority decision. This independent reconstruction of the decisive arguments does not rely on A144's arithmetic test or authorship.

Choose any central Z of order p. Every commuting tuple of p-roots generates an elementary group after adjoining Z. For a fixed elementary U<=H/Z with elementary full preimage, spanning d-tuples number prod_(i=0)^(dim U-1)(X-p^i), and each has p^d lifts. Thus P_H is the indicated integer polynomial, its constant c0 is the Mobius sum over good U, and strict offsets equal the valuation of its nonzero constant. The sum is independent of Z because counts agree for infinitely many X. Center rank>=2 gives cancellation by adjoining a second central order-p line; cyclic targets give constant 1.

Existence of E: if no normal elementary rank-two subgroup, every normal abelian subgroup is cyclic by the invariant flag of a finite p-group acting on an elementary abelian group. A maximal normal abelian A is self-centralizing, since otherwise a central order-p subgroup in C_H(A)/A intersect Z(H/A) lifts to a larger normal abelian subgroup. Therefore H/A embeds in Aut(A). For odd p its nontrivial p-part has an order-p unit 1+v p^(a-1). The fixed elements are the multiples of p, and the norm has valuation one, so an actor can be adjusted to a p-root. Its root coset is exactly xA[p], invariant under conjugation because H/A abelian; together with A[p] it gives normal E, contradiction. For binary units, any nontrivial intersection with the cyclic kernel mod 4 contains 1+2^(a-1), and the same norm argument supplies a normal Klein four. Thus H/A injects into units mod 4 and has order<=2. In the cyclic-maximal exception every good U has rank<=1 (an elementary preimage intersects A in Z); c0=1-number of root-liftable external lines, absolute value<=max(1,2^(n-2)-1). This includes all nonsplit actors and small cyclic bases.

With E normal, T=C_H(E), [H,E]=Z, [H:T]=p. Good U inside T/Z cancel by adjoining E/Z. Each external good U of rank s+1 has p^s external lines and an intersection W of rank s in T/Z. For a marked root-liftable line with generator lift x, good W are precisely the elementary-preimage subspaces of C_T(x)/Z; mu(U)=-p^s mu(W). Hence c0(H)=-sum c0(C_T(x)) over external root-liftable lines. Their number<=p^(n-2), each centralizer order<=p^(n-2). At binary, multiplication by eZ pairs external quotient involutions and toggles the square of the lift, halving the bound. Coarse induction gives |c0|<=p^floor((n-1)^2/4) for odd p; binary strict bound |c0|<2^(floor((n-2)^2/4)+1), with the cyclic-maximal exception satisfying the bound since floor((n-2)^2/4)>=n-3 for n>=3. The lower-order bases are abelian, |c0|<=1.

For odd p at even order n=2k, if H'<=Z then p-roots form a subgroup R by the class-two power formula. If R=H with cyclic center rank1, the center has order p and the symplectic quotient has even dimension, contrary to even n; if proper, the coarse bound at order<=p^(n-1) suffices. Otherwise H/Z=Q nonabelian. A maximal external centralizer is equivalent to [x,T]<=Z. Such xZ centralizes K=T/Z. If K abelian no external element centralizes K; otherwise the number of maximal lines <=|Z(K)|<=p^(n-4) by coset counting in C_Q(K). With b=p^((k-2)^2), the nonmaximal summands have magnitude<=b and maximal summands <p^2 b by even induction. Thus |c0(H)|<=b[p^(n-2)+(p^2-1)p^(n-4)]<p^((k-1)^2+2), as p>=3; base n=4 follows coarse bound. The integer valuation upper bound is (k-1)^2+1.

Extremizers: the explicit hyperbolic cocycle groups with center exponent c=1 or c=2 have center exactly cyclic by nondegeneracy. For odd p,c=1 the root-liftable external line count when stripping a plane is p^(2m-1), with centralizer isomorphic to the previous group by unique adjustment in the partner line; multiply -p^(2m-1) and get (-1)^m p^(m^2). Binary with c=1,2 the count halves to 2^(2m+c-3) (all quotient elements involutions, paired by E/Z), giving (-1)^m 2^(m(m-1)) and (-1)^m 2^(m^2). This confirms every binary envelope increase. For odd even n, M=B_3 semidirect C_p is cyclotomic of order p^4, all external elements p-roots, center pi^2 B_3, E=pi B_3 elementary also for p=3. In M/Z there are p central cosets, (p-1)p^2 outside-actor cosets, and the remaining noncentral base cosets. Their centralizer preimages are M, exponent-p Heisenberg, and B_3 respectively; the first two are root-liftable, the last have rank-two center and make no contribution even after central product with exponent-p planes. Stripping one plane from H_m=M*G_(m,1) and uniquely adjusting its partner line gives the recurrence

    C_0=-p^2,
    C_m=-p^(2m-1)[p C_(m-1)+(p-1)p^2(-1)^m p^(m^2)].

By induction C_m=(-1)^(m+1) p^((m+1)^2+1), exactly the claimed even-order upper exponent. All hypotheses for the central products, root-liftability and the p=3 exception check. Therefore A144's exact envelope and increase minima are mathematically established by its argument. Its separate external-priority gate is unaffected. The new binary intermediate results of Sections 4-6 and high-height root-free result of Sections 2-3 go beyond the A144 statement.

## 8. Reproducibility and residual scope

Decompress [no_maximal_line67.py.gz](../sims/no_maximal_line67.py.gz) and [cyclic_overgroup67.py.gz](../sims/cyclic_overgroup67.py.gz) together; install sympy for cyclotomic Hermite normal forms. The default complete run passed 9,062 scalar comparisons, 6,669 literal profile comparisons in 27 central-product witness groups, and 408 in 51 cyclic-maximal-core products (both quadratic signs), total 7,077 literal comparisons in 78 groups. The optional larger witness sweep is more expensive, and is not claimed complete; it is unnecessary for the theorem. [Lean arithmetic core](../sims/NoMaximalLine67.lean.gz) decompressed with Lean 4.36.0-rc2, -DwarningAsError=true, passes all 12 audited declarations, only propext and Quot.sound, no sorry or extra axioms. The group-theoretic proof is analytic.

SHA-256 of uncompressed no_maximal_line67.py: ceb2b22e0eb6298daa6e061773887f167206a70965405c43f20d6a502bcb9228.
SHA-256 of uncompressed NoMaximalLine67.lean: d2845779f6ad59a2d745e8e27f2e9d3bdc5d6390aa77d8faf98226fbafdb1da1.

The exact all-height abelian-index-p theorem and A25's class-two classification remain separate. The completed high-height intermediate minima, binary elementary odd-order gap, and arbitrary-center witnesses shrink the large mixed-source minimum-order lane. Remaining genuine problems include j>=k at larger orders, intermediate offsets beyond the square-plus-three/high-height families and the binary gap, and external priority. No claim to resolve the Wang final-journal original.
