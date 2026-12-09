# Complete pure-negative classification for rotation 2-rank at least six

Agent 21, 2026-11-30. Candidate theorem, no original-problem count increment. This reduces the outstanding noncyclic pure-negative cases of Bychawski Q10.15 to 2-rank at most five and four small odd factors.

## Statement

Use the notation of [the uniform theorem](noncyclic2-negative-odd-uniform-agent21.md): A=B x Q with B a finite abelian 2-group, Q nontrivial odd abelian, and H=A union Ab with b acting by inversion, b²=c in B[2]. The involution sigma restricts to beta x (-id_Q) and maps b to vb, with beta²=id, beta(c)=c, (beta+id)v=0. Set psi=-beta, K0=ker(beta+id), D=im(beta-id), L0=D+<v>.

**Theorem.** If the rank r=dim_F2(B/2B) is at least six, (H,sigma) is realizable with regular full TF projection if and only if it is not the obstruction K0=L0 and [B:K0]<=2. In fact this obstruction cannot occur at rank >=6: if K0=L0 then |K0/D|<=2, but in this case the argument below would give r<=3 for index at most two. Thus all such involutions at rank >=6 are realizable.

For the last assertion, if [B:K0]<=2 then I=im(psi-id) has size <=2 and hence B[2] has fixed subspace W=K0[2] of dimension >=r-1. The group K0=L0=D+<v> satisfies |K0/D|<=2 and rank(K0)<=rank(D)+1. On B, (beta-id)(x)=(beta+id)(x)-2x; thus D is contained in 2B+I, and K0+2B lies in 2B+I+<v>. Its image in B/2B has dimension <=2. Since K0 has index at most two, its image in B/2B has dimension >=r-1, implying r<=3. (Only the already proved negative obstruction is needed for the rest.)

By the earlier theorem only Q=C3,C5,C7,C3² need be considered. We construct all these cases analytically except 141 explicit finite normal-form certificates.

## 1. Smaller mixed kernels

The [orbit-quotient lifting theorem](orbit-quotient-pure-negative-agent21.md) applies with M<=K0, K=M x Q, C=B/M, k=|C|, allowed aperiodic psi-invariant support J' of j=1,2,4 quotient points with nontrivial overlap at most j/2 and fixed representatives when needed. The proof only requires an exact Haar complement S=K\S0 of density at least 2/3 and the coarse inequality k(h-6)>2j|S|, h=|K|, when C admits an exact Haar relation. At equality |S|=2h/3, replace direct fine-fiber recovery by overlap connectivity: same-fiber overlap is
    j(h-2|S0|+|S0 intersect (S0+d)|),
which exceeds (j/2)|S| for nonzero d in S0-S0; different fibers never exceed that threshold. Since S0-S0 generates K by exactness, the threshold graph has exactly the fine fibers as connected components. The remainder of the proof is unchanged.

The [small mixed Haar checker](../sims/rank6_7_small_haar_agent21.py) exhibits exact S0 of size <=h/3 for M=C2² or C4 and all four Q; and M=C2 with Q=C5,C7,C3². If |M|=4 and k>=16, then h>=12 and k(h-6)>=8h>2j|S|. If |M|=2 and k>=32 with Q!=C3 then h>=10 and likewise k(h-6)>8h. Hence these small kernels are sufficient under the same orbit-support and exact quotient conditions.

## 2. Selecting a suitable kernel in the 2-torsion

Let W=K0[2], w=dim W. On B[2] the involution beta has nilpotent difference beta-id of square zero, so w>=ceil(r/2). Write I=im(psi-id).

If K0>L0, choose a nonzero character K0/L0->C2; any subgroup M of its kernel permits a fixed singleton J' in B/M outside L0+M. When w>=4, the kernel intersects W in dimension at least three, so M can be a plane (order four).

If K0=L0 and [B:K0]>=4, there are two possibilities. If I has an element d of order >=4, choose x with psi(x)-x=d. Choose a plane M<=W avoiding 2d whenever 2d is a nonzero element of W; otherwise any plane suffices. Then the projected pair {x,psi(x)} has difference of order >=4. If I is elementary abelian, choose two independent nonzero differences d,e in I (both lie in W since beta fixes I and their order is two). Choose M<=W disjoint from their span. This is possible when w>=4. Choose x,y with respective differences d,e. Their projected orbit pairs are disjoint because psi fixes M, so equality of their quotient indices, even after applying psi, would imply d=e. Both involutory differences remain distinct and nonzero, so the four-set is aperiodic and has the required overlap bound (orbit-quotient theorem).

When B is non-elementary we can additionally ensure 2B is not contained in M whenever w>=4: fix any nonzero z in 2B. If z is outside W or the relevant character kernel, it is automatically avoided. Otherwise choose the plane within the character kernel of dimension >=3 not containing z; in the orbit cases choose the plane disjoint from the forbidden subspace of dimension <=2 and not containing z. If z belongs to that forbidden subspace it is already avoided. If the ambient dimension is four and the forbidden subspace has dimension two, complements are graphs of linear maps into that subspace; one can choose a complement avoiding any prescribed vector outside it. This also proves the general higher-dimensional assertion.

The quotient by a plane reduces rank by at most two. For r>=8 it has rank >=6 and admits an exact Haar set by Morris–Spiga Corollary 1.3 and Table 2 (arXiv:2404.12658v1). For r=7 and non-elementary B, the quotient has rank >=5 and is non-elementary, hence also exact. For r=6 non-elementary and w>=4, the quotient has rank >=4 and is non-elementary, hence exact. All these quotients have k>=16 and the small mixed kernel lemma applies.

For elementary B of rank seven and Q!=C3, choose a line M<=W in place of the plane, avoiding the relevant forbidden subspace or lying in the character kernel. Then C has rank six, exact Haar; its order is 64 and the order-two mixed kernel lemma applies. The remaining elementary cases (rank six all four Q, rank seven Q=C3) are covered in Section 4.

## 3. Non-elementary B of rank six, w=3

The image of beta-id on B[2] now equals W (rank three), and is contained in D; also the image of psi-id on B[2] equals W and is contained in I.

If K0>L0, the character in Section 2 vanishes on W because W<=D<=L0. Choose a plane M in W avoiding the prescribed nonzero z in 2B (if z not in W this is automatic), giving exact non-elementary quotient of rank >=4.

If K0=L0 and I has an element d of order >=4, choose a plane M in W avoiding 2d if necessary, and also avoiding z. This is possible in a three-dimensional F2-space: planes complementary to a given line can avoid a prescribed vector outside that line. If I is elementary of dimension >=4, any plane M in W leaves a quotient image of dimension >=2; choose M avoiding z, and choose two independent projected differences from I/M. Their preimages give the required two disjoint orbit pairs.

The sole residual case is I=W of size eight. Here |B|=8|K0|. If K0 were elementary then |K0|=8 and B of order 64 and rank six would itself be elementary, contrary to hypothesis. Choose a cyclic order-four subgroup M of K0. It intersects W in a line, leaving two independent images of differences from I=W. The same four-point support works. C has rank >=5, so is exact unless C=C2^5. In that exception |B|=128 with rank six, hence B=C4 x C2^5.

It suffices to handle this last mixed family when w=3 and K0=L0, I=W. Represent an automorphism beta on B=(Z/4)x F2^5 by
    beta(t,y)=(a t+2 f(y), u(t mod 2)+A y),
where a=1 or 3, A invertible, f linear, u a vector. Involutivity gives A=1+N, N²=0, N u=0, f N=0, f(u)=0. On B[2] the difference has image (2f(y),Ny), rank three by w=3. Since rank N<=2, necessarily rank N=2 and f nonzero on ker N. Thus ker N/im N is one-dimensional, and u in ker N intersect ker f=im N. Both I and D equal the span of z=(2,0) and im N; indeed each image on B[2] already equals this span, and the images of (1,0) also lie in it. In particular D=W. As K0=L0, v lies outside D and has order four with odd first coordinate. Normalize the order-four generator to x=v (it remains a direct cyclic factor complementary to the original F2^5); beta(x)=-x. Choose Jordan basis e1,f1,e2,f2,g of F2^5 with N(fi)=ei, N(ei)=N(g)=0, f(g)=1, f(ei)=0. Replace fi by fi+g if necessary to make f(fi)=0, preserving the Jordan relations. The resulting normal form is
    beta(x)=-x, beta(ei)=ei, beta(fi)=fi+ei, beta(g)=g+2x,
    v=x, c in span(2x,e1,e2).
All eight possible c are allowed in the finite checks; no orbit reduction of c is needed. This exhausts the exceptional mixed subcase.

## 4. Exact finite witnesses

For elementary B=F2^k, beta=1+N with N²=0, conjugacy classes are the Jordan ranks s=0,...,floor(k/2). Let D=im N, U=ker N/D of dimension k-2s. The centralizer induces arbitrary GL(D), GL(U) and shears U->D on the fixed subspace; this follows by choosing a Jordan basis and applying the same GL(D) to paired preimages, independently choosing the complement U, and adding fixed elements of D to its basis. Consequently c=0, a fixed nonzero vector I in D, or a nonzero vector X in U; the last is available only if U!=0. The shift v can be normalized modulo D by changing the generator b. If c=0 or I, then v modulo D is either 0 or X. If c=X, v is 0, X, or an independent Y when dim U>=2. These are precisely the representative choices in [the case generator](../sims/rank6_7_certificate_cases_agent21.py).

Rank six gives 21 representatives, checked for each of four Q (84 cases); rank seven gives 25 representatives, checked for Q=C3 (25 cases). Section 3 contributes eight c values times four Q (32 cases). Total 141. All selected deterministic witness indices are zero. The exact checker verifies admissibility T=sigma(T)^(-1), loop avoidance and discrete rooted part-preserving equitable refinement on the canonical double cover. The largest double covers have 4608 vertices. All 141 passed locally with the existing generic construction and exact integer refinement, and separately with explicit adjacency connectivity checked. No inference of nonexistence is made from computational search.

Reproduce (the existing checker now accepts an optional expected case count, default 917):
    g++ -std=c++20 -O3 pure_negative_certificate_agent21.cpp -o /tmp/pn-cert
    python3 rank6_7_certificate_cases_agent21.py | /tmp/pn-cert 141

Together Sections 1–4 prove the stated theorem. The residual pure-negative frontier is now Q in {C3,C5,C7,C3²}, nonexceptional B of rank 2..5, outside the prior negative criterion and previously established sufficient subfamilies. General Q10.15 remains open; independent mathematical reviews and broader novelty assessment pending.
