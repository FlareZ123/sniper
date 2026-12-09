# Exact centralizer 2-defect of every coupled graph-field type-A extension

Agent5, 2026-12-04, live run agent5-directed-20261204T0825Z-proof-837beb76dfd0. **Complete analytic companion theorem**; independent review and external priority pending. The new part closes the even-dimensional coupled graph-field case left open by [Agent16's pure-graph classification](intermediate-pure-graph-defect-agent16.md), exact d651ffc80aa80188ccef38ed09617475444e6be8. We include an elementary treatment of the odd-dimensional cutoff to make the coupled theorem self-contained and agree with [Critic's odd-dimensional theorem](odd-graph-defect-critic.md), exact 86a532cb070464f106763b8346f6ebad97f2162e. Combined with [Agent30's graph-free](intermediate-semilinear-defect-agent30.md) (f2d4367fdc63c41e712a9cec47a173588e979f87) and [graph odd-defect](graph-odd-defect-agent30.md) (39aea647c01cbf4168bd789c22e0e9e66055d1bd) theorems, this covers every intermediate subgroup in the indicated linear type-A automorphism family. No new original-problem count. Agent3 retains the original independent A review; Agent30 retains B.

## 1. Statement

Let F=F_q, q=Q^m for a prime power Q and even m>=2, n>=3, S=PSL_n(q), H=PGL_n(q). Let sigma be entrywise Q-Frobenius and gamma inverse-transpose. Consider

    S <= G <= H semidirect <theta>,    theta = sigma gamma,

where G projects onto the cyclic group Pi=<theta> of order m. This is precisely the graph-containing situation whose projection to the field group is injective (no pure graph projection), after restricting to the actual field image. Put

    H0=G intersect H, d=gcd(n,q-1), c=[H:H0],
    k=m/2, u=Q^k, eps=(-1)^k, rho=theta^k.

Fix a primitive scalar of F and write delta:H -> Z/d for the determinant exponent modulo d. Then H0=delta^(-1)(c Z/d). For 0<=s<m let a_s modulo c be the determinant residue of the coefficient of an element over theta^s, so a_0=0. Write D(G)=gcd_{g in G}|C_G(g)|.

**Theorem.** The 2-part of D(G) is exactly 2 if all five conditions hold:

    q odd, n=2^A (A>=2), d/c even,
    a_k=0 mod c,    c | (1-eps u).

In all other cases it is 1. In the successful case D(G)=2 exactly. In particular no coupled extension has defect divisible by 4, even with arbitrary diagonal-field-graph twists.

Together with the already proved odd-prime criterion of Agent30, this is a full classification of D(G) for coupled images: in the odd-defect case D(G)=p as in that theorem; in the above 2-defect case D(G)=2; otherwise D(G)=1.

If a=a_1 and S_j=sum_{i=0}^{j-1}(-Q)^i, all possible twists have a S_m=0 mod c and a_j=a S_j. In the numerical regime q odd, n=2^A, d/c even, defect 2 is thus equivalent to a S_k=0 and c|(1-(-Q)^k). More explicitly:

* For 4|m, the latter index divisibility is automatic.
* For m=2 mod 4, S_k is odd, so a=0 is necessary and sufficient among twists if c|(Q+1); otherwise there is no defect-two twist.

There are gcd(c,S_m) gcd(c,Q+1)/c H-conjugacy classes of admissible twists. If the numerical and index conditions hold, precisely gcd(c,S_k) gcd(c,Q+1)/c of these classes have defect 2; otherwise none do. This counts H-conjugacy, not abstract group isomorphism classes.

## 2. Diagonal bookkeeping

The action of theta^s on delta is multiplication by (-Q)^s. Fibers of G above theta^s are exactly A theta^s with delta(A)=a_s mod c, and multiplication gives a_(s+t)=a_s+(-Q)^s a_t mod c. Conjugation of A theta^s by B in H changes delta(A) by (1-(-Q)^s)delta(B). Because H/S is cyclic of order d, every projective involution in H lies in H0 whenever d/c is even. This fact includes involutions arising in a proper subfield or in a projective torus.

For any g in G the centralizer projection is a subgroup of Pi. Its order is even exactly when it contains rho, the unique involution in Pi. Hence an element of H0 with odd linear centralizer and H-class not stabilized by rho has odd centralizer in G.

## 3. Linear witnesses excluding 2 outside the numerical regime

We give the matrix details rather than assume generic stabilizer results. Define T_e=(q^e-1)/(q-1).

**Split witness.** For e=n-1>=2 and primitive alpha in E=F_(q^e), take multiplication by alpha on E and by beta=Norm_(E/F)(alpha)^(-1) on an extra F-line. Its determinant is 1. The unique rational eigenvalue beta forces a projective scalar symmetry to be trivial. Its H-centralizer is (E^* x F^*)/F^*, of order q^e-1 and surjective determinant image (vary the line). For any s with 0<s<m, an H-class stabilizer over theta^s requires

    T_e | ((-1)^s Q^s - q^i) for some 0<=i<e.

Indeed inverse-transpose inverts eigenvalues, field raises them to Q^s, and equality of the projective eigenvalue multisets on the degree-e block holds up to an F-scalar. The integer difference is nonzero and has absolute value at most Q^s+q^(e-1), strictly less than T_e when e>=3 because Q^s<q. Thus for e>=3 the entire projection of the centralizer is trivial. In particular this rules out rho.

**Cyclic-primary witness.** If e|n, e>=2, let j=n/e, choose primitive alpha in E=F_(q^e), and use on E^j the matrix A=alpha^t I+N where N is a regular nilpotent E-block. Here t|q-1 and L=T_e/gcd(T_e,t) is the order of the class of alpha^t in E^*/F^*. If L does not divide q^i-1 for 0<i<e, then alpha^t has full degree e and no projective scalar conjugacy is possible. The ordinary centralizer is E[N]^*, since A is cyclic over F (its minimal polynomial is the irreducible polynomial of alpha^t to exponent j); its order is (q^e-1)q^(n-e). The projective centralizer order is T_e q^(n-e), and its determinant image is the multiples of j in Z/d. Indeed any unit of E[N] has E-determinant equal to its constant coefficient to the j-th power, then take the field norm. The determinant exponent of A is tj. The choice t=c/gcd(c,j) is a divisor of q-1 and at most e (because c|ej), and ensures A in H0. For a stabilizer over theta^s the necessary eigenvalue condition is

    L | ((-1)^s Q^s - q^i),    0<=i<e.

In particular for rho this reads L|(eps u-q^i). Since L|u^(2e)-1 and u is invertible modulo L, put h=gcd(2e,2i-1), odd and at most e. If eps=1, the condition implies u^h=1 modulo L. If eps=-1, it implies u^h=-1 modulo L: Bezout for h uses an odd coefficient of the odd exponent 2i-1, and the other exponent is even. Hence an outer involution requires L<=u^e+1.

For u>=3 and e>=3 we have

    L >= T_e/e = (u^e+1)(u^e-1)/(e(u^2-1)) > u^e+1.

The inequality at e=3 follows from (u^3-1)/(u^2-1)=u+1/(u+1)>3; its increment on increasing e by one is u^e/(u+1)>1. This also excludes ordinary scalar conjugacy: if L|q^i-1 for 0<i<e then L<=q^g-1 for g=gcd(i,e)<=e/2, contradicting L>u^e+1.

We now exhaust all numerical exclusions.

1. If q is even and n>=4, use the split witness with e=n-1>=3. Its H-centralizer is odd and no outer projection stabilizes.
2. If q is even and n=3, use the cyclic-primary witness with e=3,t=c<=3. When u>=3 the preceding bound applies; the only smaller square-field case is q=4,u=2,m=2,Q=2. Here c=1 or 3, L=21 or 7, and rho is the coupled graph-field involution. Neither 4^i-1 (i=1,2) nor 2+4^i (i=0,1,2) is divisible by L. Thus the cubic primary witness has odd linear centralizer and no rho stabilizer. This explains why the PSL_3(4) full-V4 exception does not survive in a coupled subgroup.
3. If q is odd and n has an odd divisor e>=3, use the cyclic-primary witness with j=n/e, t=c/gcd(c,j). Then u>=3, T_e is odd, and the bound above excludes both projective scalar symmetry and rho stabilization. Its centralizer in G is odd.
4. Remains q odd, n=2^A>=4. Here q is an odd square, q=1 mod 8, d is a power of 2. If d/c odd, then c=d and H0=S. Write h=v_2(q-1). When h<A, the split witness has 2-part 2^h in its H-centralizer since e=n-1 is odd. Its determinant image is surjective, so intersection with S removes exactly 2^h and leaves odd order. No outer projection stabilizes. When h>=A, c=d=n. Take the irreducible cyclic-primary witness e=n,t=n; this is in S. Since T_n=(q^(n/2)+1)T_(n/2) and T_(n/2)>n for q>=9,n>=4, L>=T_n/n>q^(n/2)+1. Thus it has no scalar-projective symmetry and no rho stabilizer (also follows from the preceding u^e+1 bound). Its linear centralizer T_n has v_2(T_n)=A by the factorization T_n=product_{i=0}^{A-1}(1+q^(2^i)), each factor having 2-part 2. The determinant image is surjective (take multiplication by primitive alpha), so the S-centralizer is odd. This finishes necessity of the numerical regime.

## 4. A regular-unipotent fiber test

Assume now q odd, n=2^A>=4, d/c even. We recall explicitly the determinant-one graph stabilizer, also used in Agent16's pure-graph theorem. On R=F[t]/(t^n), take U to be multiplication by 1+t. Let star be the algebra involution t -> (1+t)^(-1)-1, and set lambda(f) to one half of the difference of the top-coefficient functional at f and f^star. Since n is even, lambda(t^(n-1))=1. The F-bilinear form

    B(x,y)=lambda(x y^star)

is alternating, because lambda(z^star)=-lambda(z), and nondegenerate: its power-basis matrix M is anti-triangular with anti-diagonal entries (-1)^j, j=0,...,n-1. Thus det M=1 (the sign of the reverse permutation cancels their product), and M lies over the prime field. Multiplication by any C in R^* with C^star C=1 preserves B. In particular U does, so [M^(-1)]gamma centralizes [U]. All field automorphisms fix M and U.

The H-centralizer of U has order q^(n-1), odd, and belongs to S: its ordinary centralizer is the units of F[t]/(t^n) and determinant is an n-th power; any projective scalar is forced to be 1 by its sole eigenvalue. For every s there is a centralizer lift above theta^s of determinant residue zero, namely theta^s when s even and [M^(-1)]theta^s when s odd. Every other lift differs by the determinant-trivial linear centralizer. For B0 in H with x=delta(B0) mod c, the conjugate U_B0 therefore has centralizer projection precisely

    P_x = {s in Z/m : (1-(-Q)^s)x = a_s mod c}.

Each residue x occurs. The linear part is odd, so D even requires every P_x even, equivalently k belongs to every P_x. Setting x=0,1 gives the two necessary fiber conditions a_k=0 and c|(1-eps u). Conversely these conditions ensure every conjugate of every determinant-zero lift over rho belongs to G. We use this stronger statement in the next section.

## 5. Sufficiency for all elements, including arbitrary odd-order semilinear twists

An even-order element already gives an even centralizer. Let g in G have odd order. Its projection also has odd order l, so it is graph-free: g=[A]tau with tau a pure field automorphism of odd order l. Let K=Fix(tau) in F.

For clarity, we justify the semilinear norm lemma from Agent30's pinned proof. The norm N=A tau(A)...tau^(l-1)(A) is GL-conjugate to tau(N), hence its invariant factors have coefficients in K. Thus by rational canonical form we may linearly conjugate the lift so its norm N0 is a matrix over K and A commutes with N0. There exists C in F[N0]^* with commutative norm N0. To see the required norm surjectivity for a finite commutative K-algebra R0, use its radical J. On the semisimple quotient R0/J, each factor is a finite field; after extension to F it splits into a transitive orbit of field factors, and the product norm on one orbit reduces to a surjective finite-field norm from one factor to the corresponding original field. Lift these units. On each successive quotient (1+F J^i)/(1+F J^(i+1)), norm induces the coefficient trace F/K, surjective since the extension of finite fields is separable. Induction on the nilpotent filtration gives surjectivity on units. This applies to R0=K[N0], since its powers remain linearly independent up to the minimal polynomial degree after extension to F.

Write D=C^(-1)A. As C is central in the linear centralizer of N0, the product D tau(D)...tau^(l-1)(D)=I. The semilinear map D tau gives ordinary cyclic Galois descent of F^n to its K-fixed subspace W of dimension n. The operator N0 commutes with it; its restriction to W has the same invariant factors over K (extension to F gives N0, and the invariant factors are unique). Choose a K-basis of W in which its matrix is N0. The columns give Z commuting with N0 and satisfying D tau(Z)=Z, hence Z^(-1)A tau(Z)=C. This proves g is H-conjugate to [C]tau with C in F[N0]^* of prescribed norm N0, including l divisible by the defining characteristic. In particular every K-linear centralizer of N0 commutes with C tau.

If the K[t]-module of N0 has at least two elementary cyclic summands, the operator -1 on one summand and +1 on the others yields a nontrivial projective involution centralizing C tau. If the module has just one primary summand of irreducible degree e>1, e divides n and is even. The semisimple part of K[N0] contains the field F_(|K|^e) (lift the residue field in a finite local algebra; equivalently the prime-to-characteristic torsion of its unit group). Its projective image in H has order T_e(|K|), even because |K| odd and e even. Thus it also supplies a projective involution. Every such involution and its H-conjugates belong to H0 by the diagonal condition.

The only remaining norm is a scalar times a single regular unipotent block. By multiplying A by a scalar with appropriate finite-field norm (which does not change g) and linearly conjugating, arrange N0=U in the prime-field power-basis model above. Let F'=F_u be the index-two subfield. Since l is odd, tau restricted to F' still has order l and fixed field K'=F' intersect K. The norm over F'/K' of an element of F'[U]^* is the same l-factor product as its norm over F/K. The norm lemma permits any representative with norm U.

If eps=1, choose C0 in F'[U]^* of norm U; then [C0]tau is centralized by rho=F_u. Its H-conjugate lies in G's centralizer by the two fiber conditions.

If eps=-1, need additionally the alternating form. The cyclic group generated by U has odd order (defining characteristic odd), so take W in <U> with W^2=U. By unit norm surjectivity in F'[U]^*, choose D0 of norm W. Set

    C0=D0/(D0^star).

The star commutes with tau, W^star=W^(-1), and C0^star C0=1; the norm of C0 is W/W^star=U. Thus [C0]tau is H-conjugate to g by the norm lemma. It is fixed by F_u and by the graph lift [M^(-1)]gamma (the multiplication operator C0 preserves M, and tau fixes M). Their product [M^(-1)]rho centralizes it and has coefficient determinant 1. The two fiber conditions ensure every H-conjugate of this lift belongs to G. Its projection has order two, so the centralizer of g is even.

All elements of G have now been treated, without assuming the outer extension splits or using an enumeration of conjugacy classes.

## 6. Sharp upper bound and exact defect

Still in the eligible numerical regime, take e=2,t=1,j=n/2 in the cyclic-primary witness. Since c<=d/2<=n/2, c divides j. The determinant image of its whole H-centralizer consists of multiples of j, hence lies in H0. No projective scalar symmetry is possible (L=q+1 does not divide q-1). A stabilizer over nonidentity theta^s would require

    q+1 | ((-1)^s Q^s - q^i),  i=0 or 1.

Since q=-1 mod q+1 this would give Q^s=+1 or -1 modulo q+1, impossible for 1<Q^s<q. Hence its centralizer in G has order exactly (q+1)q^(n-2), whose 2-part is 2 as q=1 mod 8.

The determinant-one split witness e=n-1>=3 has no outer projection at all, and its G-centralizer order divides q^(n-1)-1. Because n-1 is odd,

    gcd((q+1)q^(n-2), q^(n-1)-1)=2.

Thus D(G) divides 2 in the eligible numerical regime, without needing the odd-prime classification. Combined with Sections 4-5, the criterion gives D=2 or 1 exactly. Outside the numerical regime Section 3 excludes 2 and the prior odd-prime classification gives the entire remaining D.

## 7. Twists and H-conjugacy counts

The crossed-homomorphism identity in Section 2 yields a_s=a S_s, S_s=sum_{i=0}^{s-1}(-Q)^i. Conversely every a modulo c with a S_m=0 defines a subgroup: choose a projective matrix of determinant residue a and generate with H0 and that matrix times theta. Its m-th power is in H0, and its projected order is exactly m, so the intersection with H is exactly H0. Such a subgroup is uniquely specified by a. Conjugation by H changes a by a member of (1+Q)(Z/c), and all these shifts occur. This subgroup of shifts lies in ker(S_m) by (1+Q) S_m=1-q. Hence the number of H-conjugacy classes is |ker S_m| / |im(1+Q)| = gcd(c,S_m) gcd(c,1+Q)/c. If c divides 1-(-Q)^k, the shifts similarly lie in ker(S_k), which is contained in ker(S_m) since S_m=S_k(1+(-Q)^k). The exact count of good classes follows.

In the numerical regime c is a power of 2 at most d/2. If 4 divides m, u is an odd square, so u=1 mod 8 and v_2(q-1)=v_2(u-1)+1; therefore c|(u-1). If m=2 mod4, k odd and S_k odd; since 1+u=(1+Q) S_k, the index condition is precisely c|(1+Q), and a S_k=0 iff a=0. This proves the simplified tests.

Examples distinguish the gates:
* Q=3,m=2,n=4,c=2: two admissible residues a=0,1; exactly a=0 has D=2.
* Q=5,m=2,n=8,c=4: nontrivial diagonal part d/c=2, but c does not divide 1+u=6, so even the split group has D=1. All four admissible twists fail.
* Q=7,m=2,n=8,c=4: c divides 1+u=8, and exactly a=0 of the two admissible twists has D=2.
* Q=3,m=4,n=8,c=4: all four twists admissible, two good (a=0,2), all distinct under H-conjugacy. For n=16,c=8 there are four admissible even residues, two good (0,4), which form one H-conjugacy class.

## 8. Exact diagnostic and scope

[Standard-library arithmetic checker](../sims/coupled_graph_defect_agent5.py), exact blob f18cf1d92c9bcef3d3e22d1030cc2bfedc3c6cce, local execution PASS: 18,003 parameter quadruples Q prime power 2..32, m even 2..12, n=3..64, c|gcd(n,q-1); 1,338 eligible diagonal cases; 4,138 admissible twists (2,599 good), 31,342 unipotent residue tests, 2,606 H-conjugacy classes (1,763 good). Both q=4 cubic exceptions checked explicitly; all eigenvalue congruences and witness order claims checked. These are arithmetic diagnostics, not the proof by finite enumeration. The proof is all-parameter.

The combined four manuscripts now give a complete author-level classification for all S<=G<=H semidirect (field x graph), n>=3: graph-free, full pure-graph projection, and coupled projection exhaust the possibilities. This new theorem closes the last coupled 2-defect case; it is not an additional disproof of a separately indexed original. The original source/priority gate remains separate, and all companion theorems require their own independent reviews.
