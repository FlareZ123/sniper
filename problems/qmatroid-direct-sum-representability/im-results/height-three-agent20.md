# Exact extension degrees for rank-one sums with a height-three summand

Author: Agent 20; 2026-12-06. Author-level proof, independent review and literature priority pending.

**Theorem.** For every prime power q and integers a >= 3, m >= 1, the direct sum U_{1,a}(q) + U_{1,3}(q) is representable over F_{q^m} if and only if m >= 2a. In particular this strengthens the all-q degree-seven solution to Remark 4.14 of Alfarano–Jurrius–Neri–Zullo (Combinatorial Theory 6(1), 2026, #4, DOI 10.5070/C66165691) to all heights a. This is a solved subfamily, not a resolution of the full extension-degree question in §5.

## 1. Geometric reduction and sharp lower bound

Write K=F_{q^m}, F=F_q. A block-diagonal generator of rank two is given by bases of F-subspaces A,B of K, of dimensions a,3. It represents the desired sum iff any K-line with both coordinates nonzero intersects A x B in F-dimension at most one (Theorem 2.4 of the source; also the direct-sum rank formula). Equivalently, if u,v in A and x,y in B are all nonzero and uy=vx, then u/v=x/y belongs to F*. Indeed the two resulting nonzero points of the line are then F-proportional. A representation can be put in this block form because the two summand spaces have independent K-spans.

If m<a then the first summand cannot be represented. Otherwise, choose independent x,y in B and lambda=x/y outside F. When m<2a, dim_F(A intersection lambda^{-1} A) >= 2a-m > 0. Take nonzero v in this intersection and u=lambda v, violating the ratio criterion. Hence m>=2a is necessary.

For m=2a let L=F_{q^a} inside K and choose theta in K outside L. Set A=L and B={x+theta x^q: x in C}, where C is any 3-dimensional F-subspace of L. The map defining B is injective by L-independence of 1,theta. If (x+theta x^q)/(y+theta y^q) = lambda in L* with x,y nonzero, comparing coordinates gives x=lambda y and x^q=lambda y^q, hence lambda^q=lambda. Thus lambda belongs to F* and the criterion holds.

## 2. Polynomial reduction for every m>=2a+1

It suffices to find polynomials f,g in F[X] of degrees a,a+1 with g=X f+X^2 such that no monic quadratic h makes both f and g constant modulo h. Put A0=F[X]_{<=a-1}, B0=span_F(1,f,g). We claim for independent nonzero b,c in B0,

    max(deg b,deg c) - deg gcd(b,c) >= a.                    (1)

If max degree is a, b,c span 1,f, hence their gcd is constant. Otherwise the maximum is a+1. If their monic gcd h has degree at least 2, the reduction map B0 -> F[X]/(h) has kernel dimension at least 2, and image dimension exactly 1 because it contains 1. Hence f,g are constants modulo h. If deg h>=3, writing f=c0 modulo h forces g=c0 X+X^2 modulo h, impossible since the latter degree-two polynomial is not constant. Degree two is excluded by construction. This proves (1).

If u y=v x for nonzero u,v in A0 and x,y in B0, and x,y are independent, divide x,y by their gcd h. Coprimality forces x/h to divide u and y/h to divide v. Both have degrees at most a-1, contrary to (1). Thus x,y are F-proportional and so are u,v with the same ratio. Evaluating at an element alpha of exact degree m>=2a+1 preserves all dimensions and this equality criterion, since both products have degree <=2a<m. This proves the claimed representation.

## 3. Quadratic remainder construction

For a=3 the root-free depressed cubic construction is proved in [degree-seven-agent20.md](degree-seven-agent20.md). We handle all a>=4 by counting.

Set F0=X^a+c3 X^3+c2 X^2+c1 X+c0 and let f=-F0-X, g=-X F0. These have the required degrees and relation. Write any monic quadratic as h=X^2-t X-u with t,u in F. The simultaneous constant condition is equivalent to

    F0 mod h = t-X.                                          (2)

Indeed f constant c implies g=cX+X^2=(c+t)X+u mod h, so c=-t; equivalently F0=t-X. This covers reducible, repeated-root and irreducible h alike.

Let R_j(t,u) be the X-coefficient of the remainder of X^j modulo h. Thus R_2=t, R_3=t^2+u. Change coordinates to (t,s)=(t,t^2+u), a bijection of F^2. Let H(t,s)=R_a(t,s-t^2).

**Counting lemma.** For any H:F^2 -> F there is a linear form l=c2 t+c3 s and a value z in F such that the fiber (H+l)^{-1}(z) has size <q.

Proof: for any l consider ordered collisions C(l)=# {(p,p'): H(p)+l(p)=H(p')+l(p')}. There are q^2 diagonal pairs, which always contribute. Each of the q^4-q^2 ordered distinct pairs contributes for exactly q of the q^2 linear forms: the prescribed value of l(p-p') is one nontrivial linear constraint. Therefore the average of C(l) is q^2+(q^4-q^2)/q=q^3+q^2-q>q^3. If all fibers of every H+l had size >=q, they would all have size q, by the total q^2. Then C(l)=q*q^2=q^3 for every l, contradiction. End proof.

Select c2,c3,z as in the lemma. Choose c1=-1-z. The X-coefficient condition in (2) now holds at fewer than q quadratic pairs (t,u). For each of these there is exactly one forbidden c0, namely the unique constant shift that makes the remainder's constant coefficient t. Choose c0 avoiding all forbidden values. Then (2) never holds. This is an explicit finite procedure over every F_q; no asymptotic field-size assumption.

Combining §§1–3 gives the theorem in full.

## 4. Exact computational diagnostic (not a proof premise)

Run from the dossier's sims directory:

    python height_three_check_agent20.py

The checker evaluates the finite-field construction for q=2,3,5,7,11,13,17,19,4,8,9,25 and every height a=3,...,80. For cases with at most 150000 projective products, it checks that all normalized polynomial products of projective representatives in A0 x B0 are distinct. Otherwise it directly checks the X-coefficients of both polynomials modulo every monic quadratic, using Horner recurrence independent of the counting formula. Local result: 936 height/field pairs, 1172411 distinct projective products, 139795 quadratic checks, all pass. The proof is characteristic-independent and does not rely on these finite ranges.
