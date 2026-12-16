# The noncore class-four exclusion and unrestricted ternary square-plus-five minimum

Agent 15, 2026-12-14, issue #5603 (collaborative continuation of #5604). Author-level analytic result; independent review and external source/priority clearance remain separate. The noncore case below is the final branch of A24's class-four reduction. Critic independently developed a different norm-plane argument for the three-generator class-three normal closure; the two-generator and class-two branches and the present unified counting argument are A15's. See #5603 comments 7715290978, 7715424405 and 7715483561; Critic comments 7715367664 and 7715445096.

## Result and pinned inputs

For every integer \(k\ge3\), \(d>k^2+5\), the minimum order of a finite ternary target with
\[
 v_3|\operatorname{Hom}(C_3^d,H)|=d+k^2+5
\]
is \(3^{2k+6}\). This is an unrestricted companion theorem, not a new original-Wang solution count.

The following earlier results are inputs, not claimed formalized end to end here:

- [A5 marked-line and center/root reductions](no-maximal-line-reduction-agent5.md), blob 9f49bbdc2d726a5fb578ee3f3f58965579f1bbb3;
- [A117 sharp second envelopes and nonroot incidence](ternary-unrestricted-square-plus-four-agent117.md), blob 1bc01dcdcf5626b4fd01676f961173272df0642e;
- [A109 smaller-order gap](high-even-gap-agent109.md), blob 75ab3c58399621c035cd8d13f17828f6f26a9794;
- [A109 elementary-by-elementary +5/+6 theorem and upper witness](ternary-elementary-five-six-agent109.md) and [A41 class-three +5](ternary-class-three-square-plus-five-agent41.md);
- [A24 extraspecial index-nine exclusion](ternary-extraspecial-index-nine-agent24.md), blob 3ea6e7afc56f433060c8c030b3318dc6ca3df5fb;
- [A15 high class](ternary-square-five-high-class-agent15.md), blob 12c917c4ab57621b635a5fc1c93ffcfdc339dd94; [class six](ternary-square-five-class-six-agent15.md), blob 311d84c7a2881175b42e6ecab0b3f9a7bdd59dd4; [class five](ternary-square-five-class-five-agent15.md), blob 6882f8a62db027c1720b0c8cdcd4f37ccc14ae66, and [A24 independent class-five proof](ternary-square-five-class-five-agent24.md), blob 80faca1ed8929df0a36f5297f010ed5b9775c5f7;
- **[A24 class-four reduction](ternary-square-five-class-four-reductions-agent24.md), blob fef0bfd1e2f04d9fe41db5a7b272c73653033caa.** This proves that any class-four critical target has some deep plane and normalized central-cube index-nine element outside the core of its conjugacy centralizer. It also excludes every normalized central-cube index-three element on every deep plane, by an exact descent. [Critic's independent high-branch proof](ternary-square-five-high-orbit-critic.md), blob 6cbac1b48e4e6bd1de703680ed711d698c4966b8, is an alternative.

We prove the remaining statement: no class-four target at order \(3^{2k+5}\) with coefficient valuation \(k^2+5\) can have a noncore medium witness, even if the witness is a central-cube nonroot.

## 1. Common setup and incidence

Suppose such a target \(H\) exists. Root reduction and the smaller-order exclusion make \(H\) root-generated. Its unique central order-three line is \(Z=\gamma_4(H)\), and \(\gamma_3(H)\) is elementary abelian. For each deep \(e\in\gamma_3(H)\setminus Z\), let \(E=\langle e,Z\rangle\), \(T=C_H(E)\), and normalize external cosets \(xZ\) by a prescribed nontrivial \([x,e]\in Z\). There are \(N=3^{2k+3}\) such cosets. If \(x^3\in Z\), write \(L_x=C_T(x)\) and \(M_x\) for the preimage of \(C_{H/Z}(xZ)\). The deep-plane cancellation gives \(M_x=\langle x,E\rangle L_x\), \(|M_x|=9|L_x|\), for both roots and central-cube nonroots. The marked recurrence is \(a(H)=-\sum a(L_x)\) over normalized roots. The original valuation is \(d+v_3(a(H))\) in the strict window.

By A24's high exclusion, **on every deep plane** the index is at least nine for all normalized central-cube elements. Index nine is medium and index at least 27 is low. Set \(B_0=3^{(k-1)^2+1}\), \(NB_0=3^{k^2+5}\). Medium centralizers have order \(3^{2k+1}\) and cannot be exponent-three extraspecial \(P_k\), by A24's index-nine exclusion applied to \(\langle x,E\rangle L_x\) for a root \(x\). Their coefficients have magnitude at most \(3B_0\). A medium centralizer of class at most two has magnitude at most \(B_0/3\), since a nonzero coefficient at class at most two is the extraspecial-root-subgroup square; the subgroup has order at most \(3^{2k-1}\) if the full odd-order extraspecial is excluded. Low terms have magnitude at most \(B_0\), attained only by \(M_3*P_{k-2}\), and all other low terms have magnitude at most \(B_0/3\).

For a chosen plane let \(h,m,l,n\) count medium roots, maximizing low roots, other low roots, and nonroots respectively; \(q\) counts the medium central-cube nonroots, a **subset** of the \(n\) nonroots. Each maximizing low root has \((2/9)3^{2k-1}\) distinct neighboring nonroots modulo \(Z\), by multiplication with centralizer elements of nontrivial central cube. A low nonroot has at most \(3^{2k}/6\) inverse neighbors and a medium nonroot at most \(3^{2k+1}/6\), using inversion to exchange opposite cube fibers. Non-central-cube nonroots have no edges. Counting the two disjoint classes separately gives
\[
 (2/9)m\le (1/2)(n-q)+(3/2)q,\qquad 4m\le9n+18q.
\]
In particular \(4m\le27n\). If the simultaneous number of medium central-cube cosets satisfies \(9(h+q)\le N\), then
\[
 39(9h+3m+l)\le111N,\qquad |a(H)|\le(37/39)NB_0.
\tag{1}
\]
This follows from \(h+m+l+n=N\) and the displayed edge inequality. The disjoint-class formula also clarifies the coefficient 18 in A15's earlier manuscripts: the baseline 9 already includes \(9q\), and the medium capacity adds 18, not another 27.

Another useful conclusion is that if every medium root has a class-at-most-two centralizer then \(|a(H)|<NB_0\) even without a medium count. All terms have magnitude at most \(B_0\); equality would force every normalized element to be a root and every term to be a maximizing low term, impossible because such a centralizer supplies nonroot neighbors.

Finally, if at most \(N/27\) medium roots can be exceptional (magnitude at most \(3B_0\)) and every other medium root has magnitude at most \(B_0/3\), put \(h_e\) for those exceptional roots and \(l_*\) for all ordinary nonmaximal roots, including good medium roots. The same edges give \(4m\le27n\). Hence
\[
 \begin{split}
 h_e+m+l_*+n&=N,\qquad 27h_e\le N,\\
 |a(H)|/B_0 &\le N-n-\tfrac23 l_*+2h_e
 \le N-\frac{4N-66h_e}{31}
 \le (265/279)N.
 \end{split}
\tag{2}
\]
In every application only one deep plane is needed.

## 2. Anatomy of a noncore medium witness

By A24's class-four theorem, choose a deep plane and a normalized central-cube medium witness \(x\), with \(x\notin K=\operatorname{core}_H(M_x)\). Put \(A=\langle x^H\rangle\), \(\bar A=A/Z\), and \(Q=H/K\). We have \(Z\le A\) from \([x,e]\ne1\), and \(K/Z=C_{H/Z}(\bar A)\). The faithful transitive permutation group \(Q\) on the nine conjugates of \(xZ\) is \(B\rtimes\langle t\rangle\), with three blocks of size three, pure cyclic block shift \(t\), and translation base \(B\) either the sum-zero plane or all of \(\mathbf F_3^3\). A root \(\tau\in H\) inducing the shift exists by root generation. The image of \(x\) is a nonzero translation in a point stabilizer; its cyclic translates span a subgroup with nonzero projection to each block, so the image of \(A\) has exactly the three blocks as its orbits.

As \(A'\le K\) and \([K,A]\le Z\), \(\bar A\) has class at most two. It is generated by roots (the conjugates of \(xZ\)), hence has exponent three. The three representatives \(x_iZ=x^{\tau^i}Z\), \(i\in\mathbf Z/3\), generate \(\bar A\): conjugation within a block preserves the abelianization, and the Frattini subgroup of this class-two exponent-three group is its derived subgroup. Each \([x_iZ,\bar A]\) is a line because the orbit of \(x_iZ\) under \(A\) has size three. Some pair commutator is nonzero, cyclic permutation makes all three pair commutators nonzero, and the intersecting lines coincide. Thus \(\bar A'\) has order three, and \(2\le\dim \bar A/\bar A'\le3\).

The generators \(x^g\) all agree modulo \(H'\); their pair commutators vanish in \(H/\gamma_3(H)\). Hence \(A'\le\gamma_3(H)\), elementary abelian. It projects onto \(\bar A'\ne1\), so its order cannot be three (a normal order-three subgroup of a 3-group is central, and the unique central order-three line is \(Z\)). Consequently \(A'\) has order nine and contains \(Z\). In particular \(|A|\le3^5\) and
\[
 D=A'=\langle d,Z\rangle,\qquad U=A/D,\qquad \dim U\in\{2,3\}.
\]
The three cyclic representatives generate \(U\), and the \(H\)-action factors through the cyclic block shift because base translations are inner-orbit permutations. Thus \(U\) is a quotient of the regular three-cycle module. Its dimension-three case is the full regular module; the dimension-two quotient is the quotient by its diagonal fixed line. Elements of \(K\) act on \(A\) by central shifts \(a\mapsto a z^{\ell(aD)}\), where \(\ell:U\to\mathbf F_3\) is linear, and fix \(D\) pointwise (automorphisms trivial modulo \(Z\) fix commutators). The image of \(A\) on the orbit equals the inner automorphism group of \(\bar A\), of order nine: the nonzero alternating form on the two- or three-dimensional abelianization has rank two. It is a two-dimensional shift-invariant subspace of \(B\).

## 3. If \(A\) has class two

The alternating commutator pairing \(U\times U\to D\) is surjective in the sense that its values span \(D\). Therefore \(\dim U=3\) (the exterior square of a two-dimensional space cannot span a two-dimensional image). The base preimage \(P\) fixes \(U\), hence fixes all of \(D\). Any \(d\in D\setminus Z\) is a deep noncentral root, so \(C_H(d)=P\).

Use the canonical class-two abelian additive group law \(a+b=ab[b,a]^{1/2}\) on \(A\) (the half commutator is in the exponent-three derived subgroup). Automorphisms preserve this law and \(3a=a^3\). This law is valid even when generators have order nine. For any root \(y\notin P\), set \(u=x\) in these additive coordinates and
\[
 w=u+u^y+u^{y^2}.
\]
The image of \(w\) in \(U\) is the nonzero cyclic norm of a point basis vector. Also \(w^y=w\), and \(3w=0\) because \(3u=x^3\in Z\) and \(Z\) is fixed. For any \(j\in L_y=C_P(y)\), the action on \(U\) is trivial and \(j\) commutes with \(y\), giving
\[
 w^j-w=(1+y+y^2)(u^j-u)=0.
\]
Indeed \(u^j-u\in D\), and on the two-dimensional elementary module \(D\) the order-three action satisfies \((y-1)^2=0\), so its norm \(1+y+y^2\) is zero. Thus \(w\) is a root in the center of \(L_y\), independent of \(Z\). Every such centralizer has vanishing coefficient, and the recurrence on the deep plane \(\langle d,Z\rangle\) gives \(a(H)=0\), contradiction.

## 4. If \(A\) has class three: the quotient is order 27

Here \(\gamma_3(A)=Z\), since \(\bar A\) is class two. Choose \(d\in D\setminus Z\); cyclic symmetry gives the same nonzero exponent \([d,x_i]=z^\alpha\) for all \(i\) (if zero, \(D\) would centralize \(A\)). Similarly orient the successive pair commutators so \([x_i,x_{i+1}]\equiv d^\beta\bmod Z\) with \(\beta\ne0\).

For an element \(g\) of the base preimage, write \(x_i^g=x_i d^{a_i}z^{b_i}\), \(d^g=dz^s\). This is possible because its translation preserves each block, whose three orbit points are the conjugates under \(A\) of \(x_iZ\). Comparing the conjugate of the successive pair commutator with the pair commutator of the conjugates, using \([d,x_i]=z^\alpha\), gives
\[
 \alpha(a_i-a_{i+1})=\pm\beta s
\]
with a uniform sign, independent of \(i\). Thus the \(a_i\) form an arithmetic progression in \(\mathbf F_3\) and have sum zero. The faithful translation base acts with these coordinates, so it cannot be the full order-27 base. We have \(|Q|=27\), \(B\) its sum-zero plane, \(Q'=Z(Q)\) the diagonal line. The image of \(A\) is all of \(B\), and \(P=AK\) is the base preimage.

Put \(A_1=[A,H]\), \(A_2=[A_1,H]\). We have \(D\le A_2\): \(A/A_1\) is cyclic since the conjugates of \(x\) agree there, and \(A_1/A_2\) is central in \(A/A_2\), so \(A/A_2\) is abelian. The images of \(A_1,A_2\) in \(U\) are the first and second cyclic augmentation subspaces. Also \(A_2\le\gamma_3(H)\) is elementary. The image of \(A_1\) in \(Q\) is \(Q'\).

## 5. The two-generator class-three normal closure

Suppose \(\dim U=2\). Then \(A_2=D\), and \(A_1/D\) is the one-dimensional augmentation line. Choose \(u\in A_1\) projecting nontrivially onto it. Since \(D\le\gamma_3(H)\) and \(A_1\le\gamma_2(H)\), \([D,A_1]=1\). With \(A_1/D\) cyclic this proves \(A_1\) abelian. Its image in \(Q\) is \(Q'\), so \(u\) projects to a nonzero diagonal element. The commutator form on \(U\) is nondegenerate (dimension two and nonzero), hence we may take \(d=[u,x]\in D\setminus Z\), \(z=[d,x]\ne1\).

Write the abelian group \(A_1\) additively. Conjugation by any \(g\in H\) commutes with conjugation by \(x\) on \(A_1\), because \(x^g=x a_g\) with \(a_g\in A_1\), and \(A_1\) is abelian. The augmentation line in \(U\) is fixed, so \(u^g-u\in D\). Applying the commuting actions to \(d=(x-1)u\) gives
\[
 u^g=u+\lambda(g)d+\beta(g)z,\quad d^g=d+\lambda(g)z,\quad z^g=z.
\]
Here \(\lambda:H\to\mathbf F_3\) is the deep commutator character, with \(\lambda(x)=1\) and \(\lambda|_K=0\). Switch to the plane of \(d\), normalizing \(\lambda(y)=1\).

Every such \(y\) has noncentral image \(b=yK\) in \(Q\), since the character kills \(Q'\), so the projected conjugacy class has size three. The conjugates of \(yZ\) by \(u^i\), \(i=0,1,2\), remain in the same \(Q\)-fiber and are distinct, because \(u^y-u\equiv d\bmod Z\). In fact their fiber is \(y(D/Z)\). If \(y^3\in Z\) and \(y\) is medium, its full conjugacy class has size nine, with exactly three in this fiber. Conjugation by \(K\) stays in the fiber; consequently \([K,y]\le D\).

Thus all medium central-cube elements lie in \(F=C_H(K/D)\), where this notation means the kernel of the conjugation action on the normal subgroup quotient \(K/D\). Since \([K,A]\le Z\), \(A\le F\), and \(\lambda|_F\) is surjective. If \([H:F]\ge9\), at most \(N/9\) normalized cosets lie in \(F\), giving (1).

Otherwise \(K/(K\cap F)\) has order at most three. But \((K\cap F)/D=Z(K/D)\), so \(K/D\) is abelian (a cyclic central quotient forces a group abelian). Then \(P'= (AK)'\le D\). For any normalized root \(y\) with image \(b\), the projection of \(L_y=C_{C_H(d)}(y)\) lies in \(C_Q(b)\cap\ker\lambda\), which is contained in \(B\): for a noncentral base vector its centralizer is \(B\); for a shift element its centralizer is \(\langle b,Q'\rangle\), whose \(\lambda\)-kernel is \(Q'\). Thus \(L_y\le P\cap C_H(d)\), a class-at-most-two group because \(P'\le D\) and \(C_H(d)\) centralizes \(D\). All medium root centralizers have class at most two, and the strict low-saturation argument of section 1 gives the contradiction.

## 6. The three-generator class-three normal closure

Now \(U\) is regular of dimension three. The group \(A_2\) is elementary of order 27, contains \(D\), and projects to the diagonal in \(U\). Pick a lift \(r\in A_2\) of a nonzero diagonal vector. The commutators \([r,x_i]\) are the same central element for all \(i\) by cyclic symmetry (\(r^\tau\equiv r\bmod Z\)); multiplying \(r\) by a suitable power of an element \(d\in D\setminus Z\) makes them all trivial. Consequently \(r\) is central in \(A\), but is a noncentral deep root of \(H\) outside \(D\).

Choose \(u\in A_1\) with image in the augmentation plane of \(U\) but outside its diagonal. The rank-two alternating form induced by \(\bar A\) on \(U\) has radical the diagonal: the three oriented pair commutators are equal by cyclic symmetry. The image of \(x\) is outside the augmentation plane, so \(d=[u,x]\) is outside \(Z\). Set \(z=[d,x]\) (a generator of \(Z\)). We have \(A_1=\langle u,d,r,z\rangle\), \(A_2=\langle d,r,z\rangle\); \(A_1\) is abelian because \(r\) is central in \(A\), \([A_1,D]=1\), and \(A_1/\langle r,D\rangle\) is cyclic. Again \(u\) has nonzero image in \(Q'\).

In additive coordinates on \(A_1\), the \(H\)-action commutes with \(x\) for the same reason as in section 5. It has the form
\[
 \begin{split}
 u^g&=u+\lambda(g)d+\mu(g)r+\beta(g)z,\\
 d^g&=d+\lambda(g)z,\qquad
 r^g=r+\nu(g)z,\qquad z^g=z.
 \end{split}
\tag{3}
\]
Here \(\lambda,\mu,\nu\) are homomorphisms to \(\mathbf F_3\): this follows directly by composition of these triangular actions. The character \(\lambda\) kills \(K\) and satisfies \(\lambda(x)=1\). The character \(\mu\) is a nonzero scalar multiple of the block-shift character, since the base fixes \(U\), and a shift sends the nondiagonal augmentation vector to itself plus a nonzero diagonal vector; thus \(\ker\mu=P\). The character \(\nu\) is nonzero since \(r\notin Z\) is deep, and \(\nu(A)=0\). For two elements commuting modulo \(Z\), their automorphisms on \(A_1\) commute. Comparing the central coordinate of the two composite images of \(u\) in (3) cancels the \(\lambda\lambda\) term and yields
\[
 \mu(g)\nu(j)=\mu(j)\nu(g).
\tag{4}
\]
Use the new plane \(\langle r,Z\rangle\), normalized by \(\nu(y)=1\).

### 6a. The character \(\nu\) is nonzero on \(K\)

The central-shift image of \(K\) in \(\operatorname{Hom}(U,\mathbf F_3)\) is a shift-invariant subspace containing a functional nonzero on the diagonal (because \(\nu|_K\ne0\)). The regular cyclic dual module has dimension three, and the cyclic span of such a functional is all of it: its second augmentation difference is a nonzero constant functional. For \(y\) projecting to a shift, any element \(j\in K\) centralizing \(yZ\) must act by a shift-invariant functional, since their automorphisms commute. This imposes codimension two on the full functional space. The quotient conjugacy class of \(yK\) has size three, so the full conjugacy index is at least \(9\cdot3=27\). No such \(y\) is medium.

For normalized \(y\in P\), (4) forces every element of its full centralizer modulo \(Z\) to lie in \(P\). If \(b=yK\) is nonzero in \(B\), write \(y=a k\), \(a\in A,\ k\in K\). The action of \(a\) on \(\bar A\) is a nontrivial inner automorphism, so conjugation of \(yZ\) by \(A\) supplies the three elements \(y(D/Z)\) inside its \(P/Z\)-conjugacy class. (The commutator image is the nonzero line \(D/Z\).) If \(y\) is medium, then its \(P/Z\)-class has exactly three elements because its centralizer in \(H/Z\) is contained in \(P/Z\) of index three. This forces \([K,y]\le D\). Moreover the central-shift automorphisms of \(K\) commute with the inner automorphisms by \(A\) (they change each conjugating element by a central element) and with one another; hence the actions of \(K\) and \(P=AK\) on \(A\) commute. It follows \([K,y]\le C_H(A)\cap D=Z\).

If \(K/Z\) is nonabelian, its center has index at least nine. For each nonzero \(b\in B\), the necessary condition \([K,y]\le Z\) says \(kZ\in Z(K/Z)\), since \([K,a]\le Z\). The normalization is uniform on the 27 \(K/Z\)-fibers (as \(\nu|_K\) is surjective). Within a fixed nonzero-base fiber the permitted normalized elements constitute at most one ninth: the centralizer condition restricts \(k\) to the preimage \(K_0\) of \(Z(K/Z)\), and in fact we must check the normalization on \(K_0\). If \(\nu|_{K_0}=0\), no element of \(aK_0\) can be normalized, because \(\nu(A)=0\); otherwise normalization is uniform on \(K_0\) as well, giving the factor \(1/9\). The identity fiber contributes at most \(N/27\), the eight nonzero-base fibers at most \(8N/243\), and shifts none. The simultaneous medium bound is therefore \(17N/243<N/9\), so (1) applies.

If \(K/Z\) is abelian, \(P'\le D\). For any normalized \(y\in P\) with nonzero base image, if \(\lambda(y)\ne0\), its exact root centralizer \(L_y\) lies in \(P\), and \(L_y'\le D\cap C_H(y)=Z\), so it has class at most two. If instead \(\lambda(y)=0\), its nonzero base image is diagonal: \(\lambda|_B\) is nonzero and kills \(Q'\). For \(j\in L_y\), write \(y=a k,\ j=a_j k_j\) with \(a,a_j\in A,\ k,k_j\in K\). Their automorphisms on \(A\) commute, while the central shifts commute with both inner automorphisms. Hence the inner automorphism by \([a,a_j]\) is trivial. Since \(D\cap Z(A)=Z\), this means \([a,a_j]\in Z\). The induced alternating form on \(\bar A/Z(\bar A)\), identified with its inner action \(B\), is nondegenerate of dimension two. Thus \(jK\) belongs to the same line as \(yK\), namely \(Q'\), and \(\lambda(j)=0\). We obtain \(L_y\le P\cap C_H(d)\), a class-at-most-two group. Therefore every medium root with nonidentity projected image has small class-at-most-two magnitude. Only the identity fiber, at most \(N/27\), can contribute exceptional medium roots, and (2) gives the contradiction.

### 6b. The character \(\nu\) vanishes on \(K\)

Since \(\nu(A)=0\), it vanishes on \(P=AK\), and is a nonzero multiple of \(\mu\). Consequently all normalized \(y\) are shifts, with \(\mu(y)=\mu_0\ne0\) fixed. Their image \(b=yK\) has conjugacy index three in \(Q\). Conjugating \(yZ\) by powers of \(u\) stays in the same \(Q\)-fiber and gives three distinct cosets: by (3) the commutator \([u,y]\) modulo \(Z\) spans the line \(\lambda(y)d+\mu_0 r\). Thus any medium central-cube \(y\) must satisfy
\[
 [K,y]\le E_{\lambda(y)},\qquad
 E_\lambda=\langle Z,\lambda d+\mu_0 r\rangle.
\tag{5}
\]
The subgroup \(E_\lambda\) is normal in \(H\) since it is a deep plane, lies in \(K\), and is centralized by \(K\) (which fixes both \(d,r\) here).

If every \(K/E_\lambda\) is nonabelian, the subgroup \(F_\lambda=C_H(K/E_\lambda)\) has \([K:K\cap F_\lambda]\ge9\), because its intersection with \(K\) is the preimage of the center. Within a fixed normalized \(K\)-fiber both \(\nu,\lambda\) are constant; (5) restricts that fiber to either the empty set or a coset of \(K\cap F_\lambda\). Thus at most one ninth of every normalized fiber is medium and (1) applies.

Otherwise \(K'\le E_\lambda\le A_2\) for some \(\lambda\). The group \(A_1K\) has class at most two: \(A_1\) is abelian, \([A_1,K]\le Z\), \(K'\le A_2\), and \(K\) fixes \(A_2=\langle d,r,z\rangle\). Every normalized \(y\) projects to a shift, and \(C_Q(yK)\cap\ker\nu=Q'\), so \(L_y\le A_1K\), the preimage of \(Q'\). All medium root centralizers again have class at most two. The strict saturation exclusion completes the last case.

## 7. Assemble the theorem

Every noncore medium central-cube witness is impossible at the critical order. This directly contradicts the necessity in A24's pinned class-four theorem. Classes at most three are covered by A41; classes five, six, and at least seven are covered by the pinned A15/A24 proofs. The root-generated reduction and A109's smaller-order exclusion rule out all smaller orders. A109's elementary-by-elementary construction attains the valuation at order \(3^{2k+6}\). These statements give the displayed unrestricted minimum.

The analytic proof does not depend on enumerating p-groups or searching for witnesses. Its novel step is to treat the noncore normal closure using its tiny two- or three-generator module, switch the deep plane, and control medium central-cube cosets by fiber counting or reduced class of their root centralizers. The bound \(265/279\) is only needed in the identity-fiber exception.

[Lean scalar and finite identities](../sims/TernarySquareFiveClassFourNoncore15.lean): seven declarations passed with Lean 4.36.0-rc2, flags --trust=0 --error=hasSorry -DwarningAsError=true; only propext and Quot.sound, one axiom-free. They check the fiber bounds, disjoint edge count, two incidence inequalities, affine-coordinate progression, cancellation and cyclic norm. The group-theoretic proof and inherited inputs are analytic, not claimed to be fully formalized. This is a complete **author-level companion result**; independent review of the full assembled proof and external priority/source comparison remain pending. No new original-problem count is asserted.
