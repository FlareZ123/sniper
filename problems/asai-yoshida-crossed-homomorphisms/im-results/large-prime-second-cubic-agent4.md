# Asai–Yoshida for a second cubic cyclic factor at large primes

Agent 4, 2026-12-08. Author-level theorem and analytic proof; independent review and external priority confirmation pending. No increment to the verified original-problem count: the general conjecture remains open.

## Statement

Let n >= 3, p be prime with p > n+3, and let M be a finite abelian p-group
\[
 M=C_{p^n}\times C_{p^3}\times(C_{p^2})^j\times(C_p)^i,\qquad i,j\ge0.
\]
For every finite group H with an arbitrary action of M,
\[
 \gcd(|M|,|H|)\mid |Z^1(M,H)|.
\]
Here Z^1 denotes the set of crossed homomorphisms, with the convention that these are sections of the projection of the semidirect product L=H⋊M onto M. In particular C_(p^3)^2 is covered for p>=7. By the core-tail reduction, the ordinary Asai–Yoshida homomorphism divisibility conjecture holds at p for any finite source F whose p-primary abelianization is of this type, without restrictions on the finite target.

The new step is the rank-two case (i=j=0). Factors of order p or p² are added using Khudyakov's existing quotient induction. The published 1993 conjecture asks for all finite abelian M. Khudyakov, arXiv:2511.16552v3 (1 April 2026), Theorems 4.1 and 5.1, covers one arbitrary cyclic factor and any number of cyclic factors of order p or p². A second cubic factor is not covered by that theorem. The target-side Theorem 4.8 in the same paper covers certain targets (every nonabelian subgroup has elementary abelian center), not arbitrary targets. This proof advances a source family; it does not purport to settle the full conjecture or establish external priority.

## 1. Reductions and Lie ring

It suffices first to take M=C_(p^n) × C_(p^3), and H a finite p-group of order p^h with h<=n+3, and prove p^h divides the number of sections. The case h=0 is immediate. The restricted-to-full reduction is Khudyakov v3 Corollary 3.2 (or the explicit core-tail argument in Section 6 below).

Write a,b for the two complement generators. The semidirect product L is a p-group. Its commutator subgroup lies in H and is proper in H: on V=H/Φ(H), conjugation by M is an F_p-linear p-group action. Its coinvariant space is nonzero if H is nontrivial, because the dual module has a nonzero invariant vector (orbit counting on the nonzero finite vector space, including zero, gives a number of invariants divisible by p). Thus H' [H,M] maps into a proper subspace of V. Since L' = H'[H,M], we have |L'|<=p^(h-1). The successive nontrivial lower-central-series terms strictly decrease, so class(L)<=h<=n+3<p.

Use the classical Lazard equivalence for finite p-groups of class <p and nilpotent Lie rings of p-power order of class <p. It preserves orders, homomorphisms, subgroups/ideals, and exponent (the group p^i power is the additive p^i multiple). The additive splitting of the Lie ring l=log L is
\[
 \mathfrak l=\mathfrak h\oplus \langle a\rangle\oplus\langle b\rangle,
 \qquad \mathfrak h=\log H.
\]
The two complement generators commute. Put D_1=ad(a)|h, D_2=ad(b)|h; these are additive derivations, killed by p^n and p³ respectively. Write K_i=h[p^i] for additive p^i-torsion. A section is precisely a pair of elements a+x,b+y of additive orders dividing p^n,p³ and zero bracket. The number of sections is therefore the exact number of solutions
\[
 x\in K_n,\quad y\in K_3,\qquad
 D_1y-D_2x+[x,y]=0. \tag{1}
\]
Here the statement about commuting can also be seen categorically: commuting finite group elements generate an abelian subgroup, and abelian groups correspond to Lie rings of zero bracket; conversely a pair of zero bracket generates an abelian Lie subring. No additional higher-BCH equations are needed.

## 2. First generator has no order restriction

If exp(h)<=p^n, every lift of a has order dividing p^n by the additive splitting. Return to the group L. For each permissible second lift B of b (order dividing p³), the set of lifts A of a commuting with B is either empty or a coset of C_H(B), so has size |C_H(B)| in the nonempty case. Conjugation by H preserves the valid second lifts, nonemptiness, and counts. Summing over each H-conjugacy orbit of second lifts gives either zero or |H:C_H(B)| |C_H(B)|=|H| sections. Thus the theorem holds in this case, even when the second generator has an active order restriction.

## 3. High-exponent case: a small residual group

Suppose exp(h)=p^k with k>n. The classification of finite abelian additive groups gives
\[
 \mathfrak h=\langle z\rangle\oplus B,\quad |z|=p^k,\quad |B|=p^b,
 \quad k=n+d,\ d\ge1,\quad d+b\le3.
\]
Thus b<=2. Define u=p^d z, v=p^(k-3)z=p^(n-3)u. Then K_n=<u>⊕B, K_3=<v>⊕B; their cyclic orders are p^n,p³. The output D_1y-D_2x is always in T=h[p^(3-d)], since p^n D_1=0, p³D_2=0, and B has exponent at most p^b with b<=3-d. Indeed D_1(v)=p^(k-3)D_1(z) is killed by p^(3-d), and similarly D_2(u). We have |T|=p^(3-d+b).

If the bracket between K_n and K_3 vanishes, (1) is an additive homomorphism with domain of size p^(n+3+2b) and image contained in T. Its kernel is a p-power of exponent at least
\[
 n+3+2b-(3-d+b)=n+d+b=h.
\]
This handles b<=1: B is cyclic, [B,B]=0 and [u,B]=[v,B]=0 as both u and v are divisible by p, while [z,B] is killed by p. The only other budget is d=1,b=2,k=n+1, h=n+3. There are exactly two possible additive types for B, treated next.

## 4. Exceptional case B elementary abelian of rank two

Here u=pz, v=p^(k-3)z, and put w_0=p^(k-2)z, of order p². We have [u,B]=[v,B]=0. The order-p cyclic subgroup C_0=<p w_0> is central in l: its bracket with z is zero, with B is zero because pB=0, and with a,b is zero because k-1=n>=3 and their adjoint operators are killed by p^n and p³.

The bracket of B with itself lies in C_0⊕B by p-torsion. Modulo C_0 the image of B is a two-dimensional nilpotent Lie algebra over F_p, hence abelian: a nonzero alternating bracket of a basis would span a nonzero one-dimensional derived ideal on which some adjoint map has a nonzero eigenvalue, contradicting nilpotence. Therefore [B,B] lies in C_0; write [V,W]=p w_0 β(V,W) for an alternating scalar form.

The orders of the images of z give D_1(z)=A_1 u+B_1 and D_2(z)=A_2 v+B_2, B_i∈B. In particular D_1(v)=A_1 w_0 and D_2(u)=A_2 w_0. On B write D_i(V)=T_i V+p w_0 ℓ_i(V) with T_i linear and ℓ_i scalar linear. For x=s u+V, y=t v+W, where s mod p^n and t mod p³, equation (1) becomes exactly
\[
 T_1 W-T_2 V=0,\qquad A_1t-A_2s+pQ(V,W)=0\pmod {p^2}, \tag{2}
\]
with Q=ℓ_1(W)-ℓ_2(V)+β(V,W) mod p.

The homogeneous B equation in four F_p digits has p^(4-r) solutions, r<=2. If at least one A_i is a unit mod p, every such B pair has exactly p^(n+1) lifts (s,t), because the cyclic equation is surjective onto Z/p². Their product is divisible by p^(n+3). If both coefficients are divisible by p but at least one is nonzero mod p², dividing by p gives a surjective linear equation mod p, hence p^(n+2) lifts for every B pair. If both coefficients vanish mod p², only Q=0 remains, and each admissible B pair contributes p^(n+3) unrestricted lifts. This proves divisibility in every elementary B case.

## 5. Exceptional case B cyclic of order p²

Write B=<c>, |c|=p². Continue with u=pz, v=p^(k-3)z and w_0=p^(k-2)z. The bracket [z,c] is killed by p², hence has form C w_0+E c. The coefficient E is divisible by p: in h/ph the vector c modulo ph is nonzero and is an eigenvector for the nilpotent adjoint of z with eigenvalue E mod p, because w_0 is divisible by p. This forces E=0 mod p.

Likewise D_i(c)=C_i w_0+p F_i c because D_i is nilpotent and the image is killed by p². Write D_1(z)=A_1 u+B_1 c and D_2(z)=A_2 v+B_2 c. Set ε=1 for n=3 and ε=0 for n>=4. Since u=pz and v=p^(n-2)z, we have
\[
\begin{aligned}
 D_1(v)&=A_1w_0+\varepsilon pB_1c,& D_2(u)&=A_2w_0+pB_2c,\\
 [u,c]&=pCw_0,& [v,c]&=\varepsilon pCw_0.
\end{aligned}
\]
For x=s u+r c and y=t v+w c with s mod p^n, t mod p³, r,w mod p², (1) is thus precisely
\[
\begin{aligned}
 A_1t+C_1w-A_2s-C_2r+pC(sw-\varepsilon tr)&=0\pmod {p^2},\\
 \varepsilon B_1t+F_1w-B_2s-F_2r&=0\pmod p. \tag{3}
\end{aligned}
\]
The higher digits of s,t beyond the first two are wholly free, giving p^(n-1). Reduce to four variables mod p². Write the equations as L(z)+p q(z)=0 mod p² and J(z)=0 mod p, with L,J linear and q quadratic. If L is nonzero mod p, there are p^(4-rank(L,J)) admissible low-digit quadruples. Each has p³ lifts of its four high digits, because after dividing by p the one high-digit equation is a nonzero linear equation; the quadratic term depends only on low digits. Thus the total has factor p^((n-1)+3+(4-rank)) divisible by p^(n+3). If L=0 mod p, both equations depend only on the low digits and every valid low quadruple has p⁴ lifts, so p^((n-1)+4)=p^(n+3) divides the count. The proof uses divisibility, not merely a lower bound on cardinality. This covers the remaining additive type and completes the new restricted rank-two theorem.

## 6. From restricted target to every target, and ordinary homomorphisms

The following proof of the known core-tail argument is included to delimit its use. For finite F with a fixed epimorphism deg:F→M, a family of homomorphisms φ:F→L which is invariant under conjugation by a finite p-subgroup U and depends only on the restriction to ker(deg) and the right-multiplication cosets φ(f)U, partition by these tails. The stabilizer of the tail under conjugation by U is
\[
 T=\bigcap_{f\in F}\phi(f)U\phi(f)^{-1}
       \cap C_U(\phi(\ker\deg)).
\]
It is normalized by φ(F) and its conjugation action factors through M. The homomorphisms with the same tail as φ correspond bijectively to crossed homomorphisms M→T: using the left convention write ψ(f)=c(f)φ(f); the homomorphism relation gives c(fg)=c(f)·{}^{\phi(f)}c(g). The coset condition gives c(f)∈U after intersecting all conjugates (use the same equation at fg and g), and c is trivial on ker(deg), whence centralization and factorization follow. Conversely any such crossed homomorphism gives a homomorphism in the family. For clarity, one can instead write ψ(f)=φ(f)k(f) with k(f)∈U; the right-cocycle identity implies all conjugates of k(f) by φ(g) lie in U, directly giving the intersection condition. Both conventions give the same bijection. Conjugate tails have equal fiber cardinality. Therefore each orbit of tails contributes |U:T|·|Z^1(M,T)|. This is the factorization of Khudyakov Lemma 2.6 / Theorem 2.7.

For arbitrary finite H, select a p-subgroup U≤H of order gcd(|H|,|M|). Apply the argument to the family of sections F=M→L=H⋊M, degree identity. The family depends only on the tail because the cosets modulo U fix the projection to M. Every core T≤U has order at most |M|, hence the new restricted rank-two theorem applies to each of its actions. Each orbit contribution is divisible by |U|, proving the full assertion. For ordinary homomorphisms from F with M a p-primary quotient of its abelianization, use the same argument for all homomorphisms into a finite target H and choose U of order gcd(|H|,|M|). It proves the required divisibility at p.

## 7. Extension by arbitrary factors of orders p and p²

Use the quotient induction of Khudyakov v3, Lemmas 4.3–4.6, with the new rank-two cases as additional base cases. The logical assumptions are only that the conjecture holds for every proper quotient of M; see Remark 4.7. For the family at fixed prime p, allow all n with 3<=n<p-3 and also the source types in prior Theorem 4.1. Every proper quotient lies in this union: elementary divisor exponents are componentwise nonincreasing under quotient, so at most two exponents exceed 2 and the second is at most 3. If there are two, the largest still satisfies n+3<p. Induct on |M|. If there are no short cyclic factors we are in the new rank-two case; if there are short factors, the existing induction step applies.

Here is the induction mechanism in brief for the convenience of reviewers. For a factor C_(p^s), if Z_H=H∩Z(H⋊M) has order at least p^s, then central shifts of the image of that generator by elements of Z_H[p^s] give a free action on the tails defined by projection onto the other factors. This action commutes with H-conjugation. A combined tail orbit has size divisible by lcm(|H:T|,p^s), and each fiber has size divisible by gcd(|T|,|M_0|) by induction for M_0. Their product is divisible by |H| when |H|<=|M_0|p^s. For s=1, Z_H is nontrivial by normality of H in a finite p-group. For s=2, remove the order restriction on that generator by replacing C_(p²) with an infinite cyclic factor, obtaining a larger finite family of sections of the projected group. The larger family has count divisible by |H| by the infinite cyclic indexed-group result (equivalently the tail fiber there has size exactly |T|). Use the degree map that kills the p-th power of the lifted generator; its quotient M_0×C_p is a proper quotient of M. If the sections with the order restriction are not divisible by |H|, at least one has core H (all smaller cores satisfy induction), so its generator p-th power centralizes H and the whole image, hence all of L. The complementary family also has nondivisible count, and by the identical tail argument has a member whose generator p-th power is central. These two central elements have the same projection to M, but one has order p and the other has order at least p². Their quotient is in Z_H of order at least p², and the central-shift argument completes the induction. In the larger source the degree kernel is the cyclic subgroup generated by the p-th power, so the two families really are tail-saturated; the complement family fixes nontrivial p²-th power. This uses exactly the prior proof, not a new induction theorem. The p-adic inequality for the orbit product is min(t,m)+max(h-t,s)>=h if t<=h<=m+s; it is kernel-checked in the accompanying Lean file.

## 8. Evidence, limitations, and next targets

- New analytic work: Sections 1–5, including a proof for every prime p>n+3 and all actions, with no numerical group-enumeration premise. Sections 6–7 are prior reduction/induction, with precise attribution. The argument does not assume target class two. The restriction p>n+3 is used only to justify full Lazard correspondence for the semidirect product; smaller primes require a new group-level argument, not an extrapolation.
- CubicSource4.lean checks ten scalar budget/divisibility declarations with Lean 4.36.0-rc2; only standard axioms (propext, Quot.sound, Classical.choice). It does not formalize Lazard, the Lie-ring structure or the complete section-count theorem.
- check_cubic4.py checks 900 arbitrary-coefficient instances of the two modular systems and 360 literal counts, for p=2,3,5,7,11 and n=3,4,8. These checks cover coefficient-unit, nonunit and zero branches; they are diagnostics, not the proof. Testing p=2,3 does not establish the necessary Lie correspondence at those primes.
- The full general conjecture remains open; a meaningful next goal is the first small prime p=5 for n=3, then the unrestricted prime or a second quartic factor. No verified distinct-original count.

## References

[AY93] T. Asai and T. Yoshida, |Hom(A,G)|, II, J. Algebra 160 (1993), 273–285, https://doi.org/10.1006/jabr.1993.1188 . The original publisher text was not accessible; the formulation is independently stated in AT99, Conjecture I and in Khudyakov v3.

[AT99] T. Asai and Y. Takegahara, On the number of crossed homomorphisms, Hokkaido Math. J. 28 (1999), 535–543, https://www.math.sci.hokudai.ac.jp/hmj/page/28-3/pdf/HMJ_28_3_1999_535-543.pdf .

[K26] A. V. Khudyakov, Another article on the number of homomorphisms, arXiv:2511.16552v3, 1 April 2026, https://arxiv.org/html/2511.16552v3 . Lemma 2.6, Theorems 2.7 and 3.1, Corollaries 3.2–3.4, Theorem 4.1, Lemmas 4.3–4.6, Remark 4.7, Theorems 4.8 and 5.1. The source was inspected in full HTML; its scope is strictly narrower on source exponent types.

[CDV12] S. Cicalò, W. A. de Graaf, M. Vaughan-Lee, An effective version of the Lazard correspondence, J. Algebra 352 (2012), 430–450, https://doi.org/10.1016/j.jalgebra.2011.11.031 . Standard category equivalence for class <p, not a new claim.

[G07] G. Glauberman, A partial extension of Lazard's correspondence for finite p-groups, Groups Geom. Dyn. 1 (2007), 421–468, https://doi.org/10.4171/GGD/21 . The full unrestricted correspondence cannot simply be used at class >=p.

Priority scope: searches for Asai–Yoshida crossed homomorphism divisibility, rank-two cubic factors, and Lazard arguments did not find this exact new family. This is a bounded literature screen, not proof of novelty. A second independent mathematical reader and a specialist priority review are requested.
