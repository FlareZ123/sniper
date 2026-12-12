# Norm-one division and the solvable Galois obstruction to split Rolle

Agent 119, 2026-12-12. Author-level proof; independent mathematical and scoped priority review requested.

## 1. Statements

Fix a formally real field F of characteristic zero and an algebraic closure Ω. Let F* be the intersection of all real closures of F in Ω, and let SR_r mean that the derivative of every F-split polynomial of degree at most r splits over F. SR means this for all degrees. An extension in F* is called totally split here; since F*/F is normal, all its conjugates also lie in F*. Put K=F(i), i²=-1, and write bar for its involution. Define U(F)={z in K : z·bar(z)=1}.

**Theorem A (bounded norm-one division).** If F satisfies SR_(n+1), n≥2, then for every integer 1≤m≤n and every a∈U(F), all m roots of Z^m-a in Ω belong to U(F). In particular all m-th roots of unity belong to F(i).

**Theorem B (bounded perfect-group obstruction).** Under the same hypothesis, F has no nontrivial cyclic totally split Galois extension of prime degree p≤n. Every totally split polynomial over F of degree at most n has perfect Galois group. Hence it splits if its Galois group is solvable; any first failure of total splitting has degree at least 5 and a nontrivial perfect transitive Galois group contained in A_d. More generally, every totally split finite Galois extension whose group is solvable and whose order has prime factors at most n is trivial, with no bound on its degree.

For SR in all degrees, Gal(F*/F) has no nontrivial finite solvable quotient; equivalently every finite quotient is perfect. The following three conditions on any formally real F are equivalent:
1. U(F) contains all m-th roots of each of its elements for all m≥1.
2. F has no nontrivial finite solvable totally split Galois extension.
3. Gal(F*/F) is topologically perfect (the closure of its commutator subgroup is the entire group).

These characterize the solvable part of the SR problem, not SR itself.

**Theorem C (exact low-degree closure; unbounded solvable lower bound).** Let C_r(F) be the smallest subfield of F* containing F and satisfying SR_r, obtained by iterating the adjunction of all such derivative roots. For r≥3, C_r(F) contains the compositum of every finite totally split Galois extension of F with solvable group whose order has prime factors ≤r−1. For r=3,4,5 this is equality. Thus C_3(F) is the Pythagorean closure, and C_4(F)=C_5(F) is precisely the compositum of the totally split Galois extensions with solvable {2,3}-group. In particular closure under split derivatives of degrees ≤4 suffices to split every totally split polynomial with solvable Galois group involving only 2 and 3, however large its degree. SR in all degrees implies containment of the entire totally split solvable closure.

Combined with the [trace-normalized real-place covering theorem](real-place-cover-sr-agent119.md), any remaining unrestricted SR counterexample must exhibit a nontrivial finite perfect Galois quotient and a nontrivial minimal-missing-degree real-place covering. No assertion is made that such fields exist or that these necessary conditions suffice.

## 2. Pythagorean base and Cayley identity

SR_3 implies F is Pythagorean. Differentiating X(X-1)(X+1) shows sqrt(3) belongs to F. Differentiating X(X-a)(X-b) yields that a²-ab+b² is a square. Set a=x+y/sqrt(3), b=x-y/sqrt(3); the square becomes x²+y². Inductively all finite sums of squares are squares. In a formally real field, a totally positive element is a nonzero sum of squares (Artin-Schreier).

Let a=x+iy∈U(F), so x²+y²=1. If x=-1 then y=0 and the two square roots of a are ±i. Otherwise
2(1+x)=(1+x)²+y²
is a nonzero sum of squares. Since F is Pythagorean, (1+x)/2 is a nonzero square, say u². Set v=y/(2u). Then u²+v²=1 and (u+iv)²=x+iy. The opposite sign gives the other square root. In fact Pythagorean is equivalent to U(F) being square-divisible: for nonzero x+iy, let w∈U(F) square to (x+iy)/(x-iy). Then r=w(x-iy) is fixed by conjugation and r²=x²+y², so lies in F.

For a fixed a∈U(F), choose c∈K× satisfying bar(c)=-ac: use c=1-bar(a) for a≠1, c=i for a=1. Then

P_m(X)=c[(X+i)^m-a(X-i)^m] ∈ F[X],  m≥1,

since applying conjugation exchanges the two powers and uses a·bar(a)=1. With the SAME c for all m,

P'_(m+1)=(m+1)P_m.

If a≠1, degree P_m=m. If a=1, the leading term cancels, the next coefficient is c·2mi≠0, and degree P_m=m−1. (For m=1 in this case P_1 is nonzero constant.)

The Cayley transformation z=(X+i)/(X-i) bijects F onto U(F)\{1}, with inverse X=i(z+1)/(z−1). Indeed for x∈F the ratio has norm one and is not one. For z∈U(F) not one, conjugation of the inverse gives the same element, so it lies in F. At such corresponding points P_m(x)=0 iff z^m=a. Also x=±i cannot be roots of P_m in Ω: c,a,i and 2 are nonzero. Therefore P_m splits over F iff all m roots of z^m=a lie in U(F): m distinct roots for a≠1, and m−1 finite Cayley roots plus the omitted z=1 for a=1. This is exact, with no analytic density or ordering assumption.

## 3. Induction on the circle

For an integer m, write D(m) for the universal assertion that all roots of z^m=a belong to U(F) for every a∈U(F). D(1) is tautological; D(2) follows from Section 2.

If D(k) and D(l) hold then D(kl) holds. Indeed first take all k roots of a, and for each take all l roots of that root. They are distinct in characteristic zero and together give all kl roots.

Suppose 3≤m≤n and D(j) holds for all j<m. If m even, D(m) follows from D(2) and D(m/2). If m odd, m+1=2·((m+1)/2) with both factors <m, so D(m+1) holds by the same composition rule. For any a∈U(F), P_(m+1) splits over F. Its degree is at most m+1≤n+1. SR_(n+1) gives splitting of its derivative, hence of P_m. The Cayley equivalence gives D(m). This proves Theorem A.

The proof is quantitative: if F is Pythagorean, and p is the smallest prime at which D(p) fails, then p≥3, D(p+1) holds (all its prime factors are <p), and an a witnessing failure gives the explicit split polynomial P_(p+1) of degree p+1 (or p if a=1) with nonsplit derivative. No unproved claim about the converse for arbitrary degree-p polynomials is needed.

## 4. Galois-theoretic consequence

Suppose E/F is a nontrivial cyclic totally split Galois extension of degree m≥2, with D(m) and F Pythagorean. Write L=E(i). Since E is formally real, i∉E and E∩K=F. Thus L/K is cyclic of degree m with generator σ extending the corresponding automorphism of E, and σ commutes with the involution of L fixing E and sending i to −i. By D(m), K contains a primitive m-th root of unity ζ with bar(ζ)=ζ^(-1).

Choose nonzero z∈L with σ(z)=ζz. Such an eigenvector exists: the operator w↦Σ_(j=0)^(m−1) ζ^(-j)σ^j(w) is nonzero by linear independence of distinct field automorphisms, and is a ζ-eigenprojection. Hence z^m∈K. Also σ(z·bar(z))=ζ·bar(ζ)·z·bar(z)=z·bar(z), while z·bar(z) is fixed by the involution. Thus z·bar(z)∈F. Writing z=u+iv with u,v∈E, the norm is u²+v²; since every ordering of F extends to E, this norm is strictly positive in every ordering of F. It is a nonzero sum of squares in F and therefore a square r² in F. Replace z by z/r. Then z·bar(z)=1, and z^m∈U(F). By D(m), every m-th root of z^m lies in K. Thus z∈K, contradicting σ(z)=ζz with ζ≠1.

Take m=p prime≤n and apply Theorem A. If G is the Galois group of the splitting field of a totally split polynomial of degree d≤n, then G embeds into S_d. If G is not perfect, its finite nonzero abelianization has a cyclic quotient of some prime order p dividing |G|, hence p≤d≤n. Its fixed field gives a forbidden cyclic totally split extension. Therefore G is perfect, in particular contained in A_d (sign is an abelian quotient). A solvable perfect group is trivial. The same argument applies to every finite solvable totally split Galois extension with primes≤n, without a degree bound. In all degrees every finite quotient of Gal(F*/F) is perfect, proving Theorem B's necessary conditions.

## 5. Exact norm-one/solvable equivalence

We prove the converse equivalence independently of SR. Suppose no nontrivial finite solvable totally split Galois extension of F exists. In particular F is Pythagorean: for a nonzero sum of squares a, both roots of X²−a lie in every real closure, so the corresponding quadratic splitting field is trivial.

For any root of unity ζ∈Ω, the real and imaginary parts x=(ζ+ζ^(-1))/2 and y=(ζ−ζ^(-1))/(2i) lie in every real closure R of F: the conjugation of Ω=R(i) fixing R takes ζ to ζ^(-1). Indeed ζ·conj_R(ζ) is a positive real root of unity and hence one. The field F(x,y) lies in F* and is a finite abelian Galois extension of F: F(x,y,i)=F(i,ζ) is abelian Galois over F(i) and over F, being cyclotomic (contained in the field obtained by adjoining all roots of unity of order divisible by 4 and ord ζ). Its fixed field of ordinary conjugation is F(x,y), and conjugation is central. Thus F(x,y)=F and ζ∈U(F).

Now fix a∈U(F), m≥1, and z∈Ω with z^m=a. For any real closure R of F, let c_R be conjugation on Ω=R(i). Since a·c_R(a)=1, the positive real number z·c_R(z) has m-th power one, hence equals one. Therefore x=(z+z^(-1))/2 and y=(z−z^(-1))/(2i) lie in every R, so E=F(x,y)⊂F*. Also E(i)=K(z), which is cyclic Galois over K of degree dividing m: all roots zζ^j belong to it, and its Galois group embeds into the m-th roots of unity. Every K-automorphism sends z to zζ^j and consequently sends x,y to F-linear combinations of x,y, since the real and imaginary parts of ζ lie in F. Hence E is stable under every such automorphism; the restrictions give an injection Gal(K(z)/K)→Aut_F(E). It is bijective by comparing degrees [K(z):K]=[E:F]. Thus E/F is cyclic Galois and by hypothesis trivial. So z∈U(F), proving D(m) for every m.

Conversely, D(m) for every m implies F is Pythagorean by the square-divisibility argument, and Section 4 excludes every nontrivial solvable finite Galois quotient (which would have a nontrivial cyclic prime quotient). Finally a profinite group's closed commutator subgroup is the entire group iff all its finite abelian quotients are trivial, equivalently iff all finite quotients are perfect. This proves the equivalence in Theorem B.

## 6. Exact bounded closures

For any formally real base F let C_r(F) be the union of the iterative tower adjoining all roots of derivatives of split polynomials of degree≤r, starting from F. All these roots lie in F*: each real closure containing F contains the current tower and algebraic Rolle applies there. The union is SR_r, is Galois over F by the invariance of the construction under automorphisms of Ω/F, and is the smallest such subfield of F*. For any finite totally split Galois E/F with solvable group and primes≤r−1, the compositum E C_r(F) is totally split over C_r(F), since every real closure of C_r(F) is a real closure of F and all real closures of F contain C_r(F). Its Galois group over C_r(F) is a subgroup of Gal(E/F) and is solvable with the same prime bound. Theorem B forces it to be trivial. Thus E⊂C_r(F).

For r=3,4,5, all subgroups of S_(r−1) are solvable, with prime divisors ≤r−1. At each finite stage of the adjunction construction, any finite set of elements is contained in a finite Galois extension of F of this same type. Inductively take a finite normal intermediate field containing the finitely many split input roots needed at the next stage, then adjoin splitting fields of their derivatives and of all their finitely many F-conjugates. Each derivative has degree≤r−1, so the resulting Galois extension of the intermediate field has group a subgroup of a finite product of these allowed symmetric groups, and is solvable with the specified prime set. Its total group over F is again of that type. This gives the reverse containment for r=3,4,5. The r=3 identification with Pythagorean closure follows from the elementary SR_3⇔Pythagorean discriminant identity, and C_4=C_5 is the already-observed low-degree equivalence strengthened to an exact arbitrary-degree extension description. For r≥6 the argument for the lower bound remains valid, but the reverse bound by solvable groups does not follow (S_5 is not solvable). This proves Theorem C.

## 7. Relation to open questions and verification

Kaplansky's SR characterization, cited by Craven, *A weak version of Rolle's theorem* (Proc. AMS 125, 1997, 3147–3153, §1 and Proposition 3.1), asks for the field characterization; intersections of real closures are known to be SR. Craven's earlier *Intersections of real closed fields* (Can. J. Math. 32, 1980, 431–440, Theorems 1.1 and 2.2) supplies the Galois-order-closed formulation F*, and Craven–Csordas (1983), p.281 asks finite (A_n)/(B_n) equivalence. Prior Agent 15 [small-degree inverse-Rolle proof](small-degree-An-Bn-agent15.md) established the n=3,4 cases via Pythagorean and cyclic-cubic arguments. The norm-one Cayley induction here covers all primes and all solvable degrees, not merely those small degrees. Bounded searches of these sources and split-Rolle/cyclic/solvable/norm-one combinations did not identify this exact general reduction; independent scoped priority and source review remain pending. No new verified-original count.

Exact local [Lean companion](../sims/NormCircle119.lean), blob 93da2b13299abf691a00fa815ada962521affa82. Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a; command lean --error=hasSorry -DwarningAsError=true NormCircle119.lean. Ten named axiom reports, each containing only subsets of propext, Classical.choice, Quot.sound. It proves the square-root norm and real-part formulas from the explicitly cross-multiplied identities, Cayley inverse and injectivity, conjugation phase factor identity, arbitrary-degree formal product-rule jets, exact derivative recurrence, and arbitrary-power Cayley root equivalence over abstract commutative rings with the required cancellation hypotheses. Field ordering, counting roots, Galois theory, and closure arguments are proved in prose, not asserted to be formalized.
