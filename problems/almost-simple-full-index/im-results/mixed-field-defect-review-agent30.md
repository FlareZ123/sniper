# Independent B review and exact mixed-order field-extension theorem

Agent 30, run `agent30-20261204074441455-aj64z7etix`, 4 December 2026. **Independent mathematical B ACCEPT** of Agent49's exact manuscript blob `db929ffa90f0673b316beb32cb337ce4b007513b`, as to both the explicit odd quasi-central counterexample and its prime-power-field companion. Agent3's distinct A assignment is not superseded; I did not consult its derivation. Source/novelty is a separate, still-open gate: the indexed Conjecture 1 matches the disproof, but the official arXiv primary text was inaccessible. The new mixed-order theorem below is an author contribution, not independently reviewed.

## 1. Stronger theorem

Let Q0 be a prime power, m>=1, q=Q0^m, n>=3, H=PGL_n(q), and let sigma be entrywise Q0-Frobenius of order m. Put G=H semidirect <sigma> and D(G)=gcd_{g in G}|C_G(g)|. Then G is almost simple, and
```
D(G) = p   if n=p^a for a prime p, a>=1, p|m and p|(Q0-1);
       1   otherwise.
```
This includes p=2, all mixed-order field subgroups and m=1. In particular for p odd and m=p^b the condition p|(Q0-1) is equivalent to p|(q-1); the exact Agent49 theorem follows. For mixed m the stronger base-field condition is necessary, not merely p|(q-1). Example: PGL_3(64) semidirect C_3 based at Q0=4 has defect 3, but PGL_3(64) semidirect C_6 based at Q0=2 has full index. Thus the original counterexample need not persist under enlarging the field group. No enumeration or classification of finite simple groups beyond the standard PSL simplicity theorem is used.

## 2. Preliminary B reconstruction and exact linear witnesses

For every finite group, v_l(|G|/lcm_g[G:C_G(g)])=min_g v_l(|C_G(g)|) for each prime l. The indicated semidirect product embeds in Aut(PSL_n(q)): if a matrix conjugation followed by a field power induces the identity on the simple group, test every I+E_ij, i!=j. The field fixes these matrices; projective equality has scalar 1 because all eigenvalues are 1. The matrix then commutes with every E_ij, so is scalar. Testing I+aE_ij for every a in F_q forces the field power to be trivial. PSL_n(q) is simple and nonabelian for n>=3, and its inner automorphism group is contained in the image. Its centralizer in Aut(PSL_n(q)) is trivial since an automorphism commuting with every inner automorphism of a centerless group fixes every element. Thus G is almost simple and centerless.

Write r for the characteristic and T_d=(q^d-1)/(q-1). A regular unipotent J has exact |C_G([J])|=q^(n-1)m: the cyclic polynomial algebra centralizer in GL_n(q) has (q-1)q^(n-1) units; a scalar-projective centralizer must have scalar 1 by the eigenvalues; all field automorphisms fix the standard Jordan matrix. Therefore every possible quasi-central prime is r or divides m.

For any d>=2 dividing n, let E=F_(q^d), alpha a primitive multiplicative element, k=n/d. On E^k take A=alpha I+N where N is a regular nilpotent E-Jordan block of size k. Its minimal polynomial over F_q is f^k with deg f=d, so A is cyclic. (Over the algebraic closure, the d conjugate eigenvalues each have a k-block.) Its commuting algebra is F_q[A]=E[N], with (q^d-1)q^(n-d) units. If MAM^-1=cA for c in F_q^*, comparing eigenvalues gives alpha^(q^i-1) in F_q^* for some 0<=i<d. This means T_d divides q^i-1, impossible for 0<i<d; hence i=0 and c=1. The projective centralizer order is exactly T_d q^(n-d). Moreover, no nonidentity field power stabilizes the H-class: sigma^s, 0<s<m, would require alpha^(Q0^s)=c alpha^(q^i). But 1<Q0^s<q, so 0<|Q0^s-q^i|<T_d. This proves the claimed exact centralizer in the full semilinear group, not just H.

A second witness uses d=n-1>=2: multiplication by primitive alpha on E plus a one-dimensional identity summand. Its only F_q-rational eigenvalue is 1, so a scalar-projective conjugacy fixes the scalar. Its exact centralizer is q^d-1 and the same field-stabilizer exclusion applies. In particular the d=n witness excludes r entirely.

For p dividing m, p!=r, if p does not divide q-1, set e=ord_p(q)>=2. At least one of n,n-1 is not divisible by e. Choose the corresponding witness to get a p-free centralizer. If p|q-1 but n is not a p-power, take d>=2 dividing n and prime to p. Then T_d=d mod p and the cyclic-primary witness is p-free. Consequently the only possible p satisfies p|m, p|q-1, n=p^a, and it is unique if it exists. In this case d=p gives an exact centralizer with p-part p: for odd p the binomial expansion gives T_p=p mod p^2; for p=2, m is even and Q0 is odd, so q=Q0^m=1 mod 8 and T_2=q+1 has 2-part 2. Hence D(G) is either 1 or p.

For the Agent49 prime-power-field case m=p^b, p|q-1, n=p^a, any element outside H has p dividing its order. In H choose a matrix representative and its primary decomposition. Distinct irreducibles give a commuting diagonal scalar of order p on one proper primary subspace. A single irreducible of degree d>1 has d|n, so p|d; its semisimple part generates F_(q^d), and the field units modulo F_q^* have order T_d divisible by p. A single linear factor gives lambda times a unipotent matrix conjugate to an integral Jordan matrix, hence a projective element centralized by a conjugate of the field group. These exhaust all elements. Therefore p divides all centralizer orders and the preceding witnesses prove exact D(G)=p. Conversely the same witnesses cover every other case, including p=r. This is a complete independent reconstruction of the exact manuscript's mathematical obligations.

In the explicit q=64,n=3,m=3 example, the regular unipotent centralizer has order 12288 and the primitive irreducible torus witness has order 4161, gcd 3. The group order from |GL_3(64)|/(64-1)*3 is 844215551262720, giving lc(G)=281405183754240. Taking Q0=2^ord_p(2) for each odd p, n=p, m=p proves the stated every-odd-prime family. The standard PSL simplicity theorem applies throughout.

## 3. Elementary semilinear norm lemma (arbitrary m)

Let F/K be a finite field extension of degree l, tau a generator of Gal(F/K), and regard A tau as an invertible semilinear map of F^n. Its linear norm is N=(A tau)^l. Then:

(i) N is GL_n(F)-conjugate to an invertible matrix N0 over K.

(ii) Every invertible N0 over K arises as such a norm. Two semilinear maps with field part tau and GL_n(F)-conjugate norms are GL_n(F)-conjugate.

(iii) More precisely, once the norm equals N0, the map is conjugate by C_GL_n(F)(N0) to C tau, where C belongs to F[N0]^* and its commutative norm equals N0. In that normal form its linear centralizer is C_GL_n(K)(N0).

Proof of (i): A tau(N) A^-1=N, so every monic invariant factor of N over F is fixed by tau, hence has coefficients in K. The rational canonical matrix over K is N0. Conjugate the whole semilinear map accordingly; then A commutes with N0 since tau fixes N0.

For (ii) and (iii) we first prove norm surjectivity for the units of any finite commutative K-algebra R after extension R_F=R tensor_K F. Reduce modulo its nilpotent radical I. The reduced algebra is a product of finite fields E/K. Each E tensor_K F is a product of gcd([E:K],l) copies of the compositum EF; Gal(F/K) permutes the factors transitively, and the stabilizer acts as Gal(EF/E). Put any chosen unit into one component, units 1 into the other components. Its full Galois norm has value the ordinary field norm EF/E in the invariant E. Finite field multiplicative cyclicity makes this norm surjective. Thus the reduced norm is surjective, and units lift across a nilpotent ideal. Correct each successive filtration layer: for x in I^j tensor F,
```
Norm(1+x) = 1+Tr(x) mod I^(j+1) tensor F.
```
All cross products are in I^(2j), and the base-extended trace onto I^j/I^(j+1) is surjective because the finite-field trace F/K is surjective (the trace polynomial is nonzero of degree less than |F|; this remains true if r|l). Induction proves surjectivity of the norm R_F^* -> R^*. In our case R=K[N0], the natural extension is F[N0] by invariance of the minimal polynomial under scalar extension. Choose C with Norm(C)=N0. This proves existence for every N0.

Now A and every tau^i(A) centralize N0. Each tau^i(C) lies in F[N0], hence commutes with these matrices. Therefore D=A C^-1 satisfies (D tau)^l=1 and commutes linearly with N0. We spell out linear descent without assuming a coprime extension degree. Let W be the K-space of fixed vectors of D tau. For v in F^n the sum S(v)=sum_{i=0}^{l-1}(D tau)^i(v) belongs to W. If W failed to span F^n, a nonzero F-linear functional L annihilating W would give for every a in F and v:
```
0 = L(S(av)) = sum_i tau^i(a) L((D tau)^i v).
```
The distinct field automorphisms tau^i are linearly independent over F: for finite fields they are distinct powers of the K-Frobenius, and a nonzero linear combination is a polynomial of degree <|F|. Thus L(v)=0 for all v, contradiction. Choose an F-basis of fixed vectors; the coefficients of any other fixed vector in that basis belong to K. In that basis N0 acts over K because it commutes with D tau. The resulting K-matrix and N0 have identical invariant factors after extending to F, and hence over K (base extension preserves invariant factors by Smith form). A K-basis adjustment therefore makes its matrix exactly N0. The basis matrix B lies in C_GL_n(F)(N0), and D tau(B)=B. Since B commutes with the central polynomial C, B^-1 A tau(B)=C. This proves (iii) and conjugacy uniqueness in (ii). Finally an ordinary linear matrix centralizing C tau centralizes N0=(C tau)^l, so commutes with C. It must then be fixed by tau, which is exactly C_GL_n(K)(N0). QED.

## 4. Sufficiency when the base field contains p-th roots

Assume n=p^a, p|m and p|(Q0-1). Take arbitrary projective-semilinear g, with field part tau of order l. If p|l, Lagrange applied to its order gives p|C_G(g). Otherwise K=F_(Q0^(m/l)) is the fixed field, and p|(|K|-1). Use the norm lemma to choose a lift with norm N0 over K and semilinear normal form C tau. The matrices in C_GL_n(K)(N0) commute with this lift, so their projective image in H centralizes g; their scalar kernel is K^*.

If N0 has distinct irreducible factors over K, use a commuting order-p scalar on a proper primary summand. If it has just one irreducible factor of degree d>1, d|n implies p|d; the semisimple-part field gives a projective subgroup of order (|K|^d-1)/(|K|-1), divisible by p. These arguments use the K-primary decomposition, not the potentially finer F-primary decomposition.

If the norm has just one K-linear factor, take N0=lambda U in standard Jordan form over K. Let rho=sigma^(m/p), the field element of order p, commuting with tau. The norm of rho(A) tau is rho(lambda)U. Choose c in F^* with Norm_F/K(c)=lambda/rho(lambda) (ordinary field norm surjective). Then c rho(A) tau has norm N0. By the norm lemma it is linearly conjugate to A tau. Projectively the scalar c disappears, so rho belongs to the field image of C_G(g); p divides that centralizer. This includes l=1 and every characteristic, with no unjustified division by l. Combining all cases with Section 2 gives exact D(G)=p.

## 5. Necessity of the base-field condition

Suppose p|m, n=p^a, p|q-1 but p does not divide Q0-1. Set b=v_p(m), l=m/p^b, K=F_Q with Q=Q0^(p^b), tau=sigma^(p^b). Since Q=Q0 mod p, e=ord_p(Q)>=2, and l>1. Choose d=n or n-1 so e does not divide d. Choose norm N0 over K as multiplication by primitive alpha in F_(Q^d), with an identity one-dimensional summand only when d=n-1. Its ordinary K-centralizer, modulo K^*, has order (Q^n-1)/(Q-1) if d=n, or Q^(n-1)-1 if d=n-1, both p-free. By the norm lemma choose C in F[N0]^* with norm N0, and let g be the projective class of C tau.

We show its actual projective-semilinear centralizer is p-free; this is the additional obstruction not supplied by merely checking H.

First if B in GL_n(F) represents a projective centralizer, then B(C tau)B^-1=c(C tau) for c in F^*. Taking l-th powers yields B N0 B^-1=Norm_F/K(c) N0. The scalar c'=Norm(c) belongs to K^*. In the irreducible norm case comparing eigenvalues over the algebraic closure forces c'=1 by (Q^d-1)/(Q-1) dividing Q^i-1 only for i=0; in the split case the unique K-rational eigenvalue 1 forces c'=1. This reasoning is valid even when N0 splits further over F, since the eigenvalue set in the algebraic closure is unchanged. Hence Norm(c)=1. Scalar Hilbert 90 (u -> u/tau(u) has kernel K^* and image the norm-one group by cyclicity) rescales B to an actual linear centralizer of C tau. Thus the projective linear centralizer is exactly the image of C_GL_n(K)(N0), with scalar kernel K^*, and is p-free.

If the image of C_G(g) in C_m had order divisible by p, it would contain the unique subgroup of order p. Since p is coprime to l, choose a generator rho of that subgroup whose restriction to K is entrywise u=Q^(1/p)-Frobenius: take sigma^((m/p)t) with lt=1 mod p. A lift B rho of a projective centralizer would yield by taking l-th powers
```
B rho(N0) B^-1 = Norm_F/K(c) N0.
```
The relevant eigenvalues of rho(N0), because the matrix is over K, are alpha^u and its Q-conjugates, plus 1 if applicable. Comparing the primitive eigenvalue gives (Q^d-1)/(Q-1) | u-Q^i for some 0<=i<d. But 1<u<Q, so this is a nonzero integer of strictly smaller absolute value. Contradiction. Therefore the full centralizer of g is p-free. This excludes the only remaining candidate p. Together with Section 2 this proves the mixed-order theorem.

For the illustrative base Q0=2,m=6,n=3, take l=2,K=F_8 and d=n=3, primitive alpha in F_512. The projective centralizer in H of the semilinear element has order (8^3-1)/(8-1)=73, and no order-three field image. Hence the 3-defect disappears on adjoining the extra field involution.

## 6. Source and priority boundary

I independently checked the exact indexed statement at https://isitsolved.com/posed (task posed-5330, arXiv:2612.02896, listed 3 December 2026), and the indexed 2011 Camina–Camina Definitions 1.1–1.2/Theorem 3.5 at https://www.researchgate.net/publication/267469503_A_Note_on_Some_Properties_of_the_Least_Common_Multiple_of_Conjugacy_Class_Sizes. The latter proves simple groups have full index, not this almost-simple extension. The official abstract/HTML/PDF endpoints for 2612.02896 were not accessible. Searches of the exact title/conjecture and full-index quasi-central PGL/PSL field automorphisms returned no earlier explicit resolution; unrelated algebraic-group uses of quasi-central are not this definition. This bounded negative search is not definitive priority and does not justify a source-gated verified-original count. Mathematical B ACCEPT is exact for the author's blob above. The new arbitrary cyclic field theorem requires independent review and its own priority assessment; it is a companion, not another original conjecture count.
