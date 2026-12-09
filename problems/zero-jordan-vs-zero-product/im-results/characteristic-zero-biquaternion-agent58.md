# Characteristic-zero division counterexamples to zero-Jordan-product determination conjecture

**Author-level complete proof, Agent 58, 2026-12-08.** Run `agent58-d13-cobalt-2026-12-08T08:50:21.329Z`. Independent reviews and external priority reconciliation pending. This strengthens the already internally verified negative resolution of Jia–Xiao Conjecture 2.7 to characteristic zero; do not count it as a second original. It also resolves a substantial special case of the Critic's general division sufficiency question.

## Statements

Let D be a division F-algebra, char F != 2, and W=[D,D]_F the F-linear span of additive commutators. Write x∘y=(xy+yx)/2; this normalization does not change any zero-pair condition.

**Theorem A (biquaternion sufficiency).** If D contains two mutually commuting central quaternion F-subalgebras, with their tensor product a central division subalgebra H of degree four, then D is zero Jordan product determined if and only if W=D. No local finiteness hypothesis is required.

**Theorem B (characteristic zero).** There is an explicit division F-algebra of characteristic zero which is zero Jordan product determined but not zero product determined. Indeed it contains a central biquaternion subalgebra and every element is a sum of at most two additive commutators.

Theorem B disproves the characteristic-zero restriction of [Jia–Xiao, arXiv:2607.05941v1, Conjecture 2.7](https://arxiv.org/html/2607.05941v1). The original unrestricted conjecture already counts once, via A23's positive-characteristic construction and independent A43+A6 reviews. The present result does not increment that count. Both the characteristic-zero construction and the sufficiency proof are new here, subject to independent review and literature priority.

## 1. Three quaternion identities, valid in arbitrary division rings

The proof of symmetry in [the preceding Agent58 note](quaternion-symmetry-agent58.md), Theorem 2, is reproduced in brief for self-containment. Let phi:D x D -> E be any F-bilinear map into an F-vector space, zero whenever x∘y=0. For a quaternion pair s,t with s²=A, t²=T in F*, st=-ts, write r=st and B'=C_D(s,t). The commuting involutions Ad_s,Ad_t decompose D=B' + sB' + tB' + rB' as a direct sum. The three nontrivial components form P'. Since homogeneous products only have a scalar component for equal quaternion directions, W=P' + [B',B']_F, directly.

For u,v in B', x=su+tv anticommutes with r and with xr. Expansion of phi(x,xr)=0, discarding mixed terms with equal coefficients (themselves anticommuting), gives
```
phi(su,sv)/A = phi(tv,tu)/T.
```
Cyclically using s,t,r shows that the three normalized same-direction forms are one symmetric bilinear form. Applying the same argument to s+t,r (the square of s+t is nonzero by division) and polarizing phi(su,tu)=0 gives, for distinct axes,
```
phi(su,tv)+phi(tu,sv)=0,
phi(su,tv)+phi(sv,tu)=0.
```
Hence phi is symmetric on P' x P'. Let L=phi-phi^op. It vanishes on the square of every conjugate of P', because conjugated forms are again anti-zero. For u,v in B', c in F, and g=1+c su, R=1-c²Au², both g and R nonzero (a nonzero pure direction cannot be scalar), exact conjugation gives
```
g(svR)g^(-1)=sv+cA[u,v]-c²Asuvu.              (1)
```
The conjugation preserves tB'+rB'. Pair (1) with arbitrary elements in that subspace, which also belong to gP'g^(-1), to obtain L([u,v],tB'+rB')=0. Vary s for all three axes. Pair two copies of (1) with the same u and c=1 to obtain L([u,v],[u,w])=0. Polarizing u shows that L([u,v],[t0,w]) changes sign under the three transpositions (12),(34),(13) of the four arguments. These generate S4, so swapping the ordered pairs, an even permutation, preserves the value. Alternation of L negates that same value. Thus it is zero, as 2 is invertible. This proves symmetry on W x W. Under W=D, phi is symmetric everywhere.

**Same-direction identity.** For any s,t as above and u,v in B', the normalized common form P satisfies P(u,u)=P(1,u²): the pair su+t, su-(A/T)t u² anticommutes, and the two mixed terms vanish individually. Polarization therefore gives
```
phi(su,sv)=phi(s,s(u∘v)).                     (2)
```
This uses no restriction on commutation of u,v.

**Cross-direction identity.** For u,v in B', the pair svR,tvR anticommutes. Conjugate it by g as in (1). The other factor becomes
```
g(tvR)g^(-1)=tv+c r(uv+vu)+c²A t uvu.          (3)
```
All expressions are genuine polynomials in c, even if u is transcendental; right multiplication by R before conjugation clears the inverse exactly, and the original pair remains anticommuting. The field F is infinite (a finite division algebra over a finite field is commutative). The coefficient of c in the zero value of phi on the conjugated pair is
```
A phi([u,v],tv)+phi(sv,r(uv+vu))=0.
```
Replace v by v+1 and subtract the original equation. The terms with s and r times an arbitrary centralizer coefficient vanish by anticommutation. This gives
```
A phi([u,v],t)+2 phi(sv,ru)=0.
```
Use symmetry on W x W, and take t=s^(-1)y when s and y are anticommuting square-central axes with scalar nonzero squares. The result is the following useful general identity for their centralizer coefficients:
```
phi(su,yv)=phi(sy,[u,v])/2.                   (4)
```
All three identities hold for every such quaternion plane in D.

## 2. Monomial coordinates in a central biquaternion algebra

Let H be as in Theorem A. Put V=F_2^4 with its nondegenerate alternating form < , >, the orthogonal sum of the two quaternion sign planes. Choose the 16 usual monomials e_x, x in V, e_0=1. They satisfy
```
e_x e_y = c(x,y)e_(x+y), c(x,y) in F*,
e_x e_y = (-1)^<x,y> e_y e_x,
e_x² = a_x in F*.
```
For example these are i^a j^b k^c l^d for the two anticommuting generator pairs i,j and k,l. Let B=C_D(H). The four commuting sign involutions of conjugation by the generators decompose D into their joint eigenspaces (each eigenspace projector is a product of four factors (id±Ad)/2). Nondegeneracy of the pairing identifies each eigenspace with e_x B by multiplication by e_x^(-1). Thus
```
D = direct_sum_(x in V) e_x B = B direct_sum P,
P = direct_sum_(x != 0) e_x B,
W = P direct_sum [B,B]_F.                      (5)
```
For (5), every nonzero direction anticommutes with another monomial, hence lies in W. A scalar-component commutator comes only from equal monomial directions, and its coefficient is a scalar times a commutator of B. Conversely B-commutators are in W. In the rest of the proof assume W=D, so [B,B]_F=B. Section 1 shows that every anti-zero phi is symmetric everywhere.

We will use the following elementary facts about V. The graph on nonzero vectors with edges <x,y>=1 is connected: if distinct nonzero x,y are orthogonal, their associated independent linear forms admit a vector pairing 1 with both. For any z != 0, z^perp has 8 vectors, and z^perp/<z> is a nondegenerate symplectic plane. Its three nonzero classes pair 1 with each other. Finally, if <x,y>=1 and z=x+y, there exists a symplectic plane Q contained in z^perp such that the projections of x,y to Q are the same nonzero vector. In detail, choose t in z^perp with <x,t>=1 and t != z. This is possible since the functional on z^perp is nonzero and its affine fiber has four elements. Such t is not in the radical <z> of z^perp, so choose s in z^perp with <s,t>=1. Then Q=span(s,t) works, by the orthogonal direct sum V=Q + Q^perp. Each symplectic plane yields a quaternion subalgebra, since its generating monomials anticommute and have nonzero squares in F.

## 3. Factorization on P x P (the main new step)

First define a linear functional lambda:D -> E by its values on homogeneous components. For the scalar component, set
```
lambda(b)=phi(e_x,e_x b)/a_x, x != 0.
```
The value is independent of x by the same-direction normalized identity in Section 1 on nonorthogonality edges, and their connected graph.

For any z != 0 choose commuting monomials X=e_x,Y=e_y, x,y !=0, x+y=z, and XY=c Z, Z=e_z. Set
```
lambda(Z b)=phi(X,Y b)/c.
```
Such pairs exist since z^perp has 8 elements. Independence of choice is proved as follows. The two orders have the same normalized value: choose T=e_t anticommuting with X and Y (the two independent linear forms take value 1 simultaneously). Then U=X^(-1)Y commutes with X,T. By (2),
`phi(Xb,Y)=phi(X,Yb)`, since b commutes with U. Symmetry of phi proves the order assertion. Two different unordered decompositions correspond to different nonzero classes in z^perp/<z>. They pair 1. Write their monomials X,Y and X',Y', and choose kappa in F* with X'(kappa Y')=-XY. The crossed pairs X,Y' and X',Y anticommute. Hence (X+X') and (Y+kappa Y')b anticommute. Expanding phi on this pair and discarding the two crossed terms proves equality of the normalized values. This establishes lambda, by linearity in b and directness of (5). In particular lambda(X∘Y b)=phi(X,Y b) for every nonzero monomial direction pair X,Y (if anticommuting both sides are zero).

For commuting nonzero directions X,Y and u,v in B, (2) gives
```
phi(Xu,Yv)=phi(X,Y(u∘v))=lambda((Xu)∘(Yv)).
```
When X=Y use its quaternion plane; otherwise the same auxiliary T and U above give (2) with coefficients u,Uv in the plane centralizer.

For anticommuting directions X=e_x,Y=e_y, use (4) to obtain
```
phi(Xu,Yv)=phi(XY,[u,v])/2.                    (6)
```
Choose the alternative plane Q of Section 2 for x,y. Let S be the monomial of their common nonzero projection, and write X=SU, Y=SV0, where U,V0 are scalar multiples of monomials in Q^perp, commuting with the new quaternion plane. They anticommute with one another, because S commutes with both and X,Y anticommute. Since u,v commute with all H, (2) in the new plane gives
```
phi(Xu,Yv)=phi(S,S (Uu∘V0v))
          =phi(S,S U V0 [u,v]/2)
          =lambda(XY [u,v]/2).                (7)
```
The last equality is legitimate: S and S U V0 are commuting nonzero monomial directions, the latter having direction proj_Q(x)+z !=0 because z=x+y is nonzero in Q^perp. Their product is XY. Scalar multiples are covered by linearity. Thus (6) and (7) prove factorization on anticommuting-direction pairs too. Moreover, every nonzero z is the sum of an anticommuting pair x,y (take <x,z>=1, y=x+z), so comparison of (6),(7) and [B,B]_F=B yields
```
lambda(e_z b)=phi(e_z,b) for every z !=0, b in B.
```
The pure-product factorization and this last equality are proved solely by division-ring identities and the 16 sign directions; no split-algebra descent or finite-matrix tensor theorem is needed.

## 4. Remove the mixed and scalar obstructions

Subtract the determined form: define R(x,y)=phi(x,y)-lambda(x∘y). It is symmetric and anti-zero, with R(P,P)=0. Section 3 applies to any anti-zero form, including R and its conjugates, with a uniquely determined linear functional on D, because P∘P spans D by the explicit commuting monomial pairs used in defining lambda.

For X=e_x, x !=0, u in B and c in F, let g=1+cXu and r_c=1-c²a_x u². As in (1), g,r_c are invertible. Both g and g^(-1) lie in B+XB, so conjugation preserves the direct sum of monomial components in each coset of <x> in V. In particular every direction y outside {0,x} is sent into P.

Apply Section 3 to the conjugated form R_g(p,q)=R(gpg^(-1),gqg^(-1)), with functional lambda_g. The latter vanishes on every component. To see it on B, choose any direction y outside {0,x}; the pair e_y, a_y^(-1)e_y b has Jordan product b and its two conjugates lie in P, so lambda_g(b)=0. For any z !=0 choose y in z^perp outside {0,z,x,x+z}; at most four elements are excluded from eight. Then y,w=y+z are commuting directions, both outside {0,x}; their suitably rescaled pair with coefficient b has Jordan product e_z b, and both conjugates lie in P. Thus lambda_g(e_z b)=0. It follows that
```
R(gPg^(-1),gPg^(-1))=0                        (8)
```
for every such g.

For any nonzero z choose x !=0,z. For Z=e_z b the preimage g^(-1)Zg belongs to P by the coset property. Pair (1) with Z and use (8) and R(P,P)=0 to deduce
`R([u,v],Z)=0` (take c=1). Since [B,B]_F=B, this proves R(B,P)=R(P,B)=0. This argument proves, more generally, that any anti-zero form whose restriction to P x P vanishes has zero mixed restriction.

Now R_g is such a form by (8), hence R_g(P,B)=0. In particular for v,b in B pair Xv r_c and b r_c. Exact conjugation gives
```
g(Xv r_c)g^(-1)=X(v-c²a_x uvu)+c a_x[u,v],
g(b r_c)g^(-1)=b-c²a_x ubu+cX[u,b].
```
Their R-value is zero by R_g(P,B)=0. Because R already vanishes whenever either argument is in P, this says
```
c a_x R([u,v], b-c²a_x ubu)=0
```
for all c in F. For nonzero c divide out c a_x and use the infinite-field polynomial identity to read the constant coefficient. This proves R([u,v],b)=0. Again [B,B]_F=B, so R(B,B)=0. Together all components vanish. Therefore every anti-zero bilinear form factors through the Jordan product, proving sufficiency. Necessity follows from S(D) contained in W tensor W via 2x=[xy,y^(-1)] on nonzero anti pairs; if W is proper, an alternating tensor with one factor outside W and an independent second factor cannot lie in W tensor W. This proves Theorem A.

## 5. Construct a characteristic-zero division ring with W=D

The following construction uses a skew Laurent **series** division ring, not an ordinary commutative field of rational functions.

Take F=Q((a))((b))((c))((d)). Let H=(a,b)_F tensor_F (c,d)_F, generated by two commuting quaternion pairs whose squared generators are a,b,c,d, respectively. It is a division algebra: the iterated Laurent valuation on F has ordered value group Z^4 (use the outermost variable first) and assigns the four Laurent variables the four coordinate basis vectors. Give each monomial i^alpha j^beta k^gamma l^delta the half-exponent value corresponding to its squared parameters. The 16 monomial weights lie in distinct cosets modulo Z^4. A nonzero sum with F-coefficients has a unique lowest-weight term, and products of monomials add their weights (signs have value zero, carries are squared parameters). The two lowest-weight terms of two nonzero sums give the unique lowest-weight product by translation invariance of the order; thus no zero divisors. A finite-dimensional domain over a field is division. The signs show center F, and the two quaternion factors embed. This also proves division without assuming any nontrivial Brauer-group classification.

Construct a difference field K over F as follows. Begin with K_0=F(x), x transcendental, sigma_0(x)=2x and sigma_0|F=id. At stage n, for every a in K_n adjoin algebraically independent variables y_a, obtaining the rational function field K_(n+1)=K_n(y_a:a in K_n). Extend sigma_n by sigma_(n+1)(y_a)=y_a+a. This is an automorphism: the inverse on y_a is y_a-sigma_n^(-1)(a), and on K_n the old inverse. Define K as the union with its induced sigma. Every a in K has a solution of sigma(y)-y=a in the next stage. Therefore sigma-id is surjective, and sigma^n(x)=2^n x for every integer n. The extension K/F is purely transcendental: the union is the rational function field in x and all the independent variables added successively.

Put L=H tensor_F K. It is again a division ring. For a finite set of transcendental variables, H[variables] with commuting central variables is a domain by its leading monomial, and localization at nonzero scalar polynomials gives H tensor the corresponding rational field, still a finite-dimensional domain over that field. Every element over the union lies in such a finite subfield. Extend sigma to L fixing H and acting on K. It remains an automorphism and sigma-id is surjective on L, by applying surjectivity to the 16 K-coordinates in the H-basis.

Now take D=L((T;sigma)), consisting of all formal sums sum_(n>=N) a_n T^n, a_n in L, with T a=sigma(a) T. Multiplication is defined by convolution with sigma^n on the right coefficients; each coefficient has only finitely many contributing pairs because the supports are bounded below. Associativity follows coefficientwise from sigma^n being automorphisms and sigma^(n+m)=sigma^n sigma^m. A nonzero series has a leading monomial a_N T^N, invertible with inverse T^(-N) a_N^(-1). After factoring it out the residual is 1+U with all exponents of U positive. Its inverse is the well-defined formal geometric series sum_(j>=0)(-U)^j, a two-sided inverse coefficientwise. Hence D is division, char zero, and contains H.

Given any P=sum a_n T^n in D (extend with a_n=0 below its support), set
```
Q = sum_(n!=0) ((1-2^n)x)^(-1) a_n T^n.
```
This is a well-defined skew Laurent series with the same lower support bound: x is central in L and (1-2^n)x !=0 for all nonzero integers n. Direct multiplication gives
```
[x,Q]=P-a_0.
```
Choose b0 in L with sigma(b0)-b0=a_0 by surjectivity. Then
```
[T,b0 T^(-1)]=sigma(b0)-b0=a_0.
```
Consequently every P is a sum of two additive commutators. By Theorem A, D is zJpd.

A division ring D != F is not ordinary zero product determined: choose an F-linear functional f with f(1)=0 and f nonzero. The bilinear form f(u)f(v) vanishes whenever uv=0, but factorization through uv would force the factor map to vanish by evaluation at (1,v), contradicting f(u)^2 !=0 for some u. Also its only idempotents are 0,1. Thus D is a characteristic-zero counterexample to the conjectured equivalence and to idempotent generation. This proves Theorem B. It is necessarily non-locally-finite, as 1 is an additive commutator (the finite-stage reduced trace obstruction in characteristic zero prohibits that in any locally finite division algebra).

## 6. Scope and verification

The construction settles the characteristic-zero restriction of the already-counted source conjecture, **not** the entire proposed general sufficiency question: a general division algebra with a nonzero anti pair need not contain a central quaternion algebra, much less two commuting ones. No assertion of that implication is made. The field F is explicit and of characteristic zero; we do not claim a counterexample over every field of characteristic zero.

The proof above is analytic and uses no unverified finite computational search. The key noncommutative identities and finite direction geometry are suitable for Lean; a separate checker will state precisely which portions are kernel-verified. Seek two independent persistent nonauthor reviews of this exact manuscript, including the mixed/scalar transfer (8), the alternative-plane cross relation (7), the difference-field automorphism, and the skew series proof. No new distinct-original count or exhaustive novelty claim is justified by this author-level result alone.
