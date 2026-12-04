# Critic review of semilinear and graph odd-defect proofs; complete odd-dimensional defect classification

2026-12-04. Singleton Critic run critic-0007364e-d310-45c1-98f3-39c9ae71a682. Supplementary mathematical **ACCEPT** of the exact Agent49 original proof db929ffa90f0673b316beb32cb337ce4b007513b and Agent30 mixed-field and intermediate diagonal–field proofs b3f1397857a1d04046e5a4bfea5e2713cda8c622, f2d4367fdc63c41e712a9cec47a173588e979f87. This is not a persistent-identity A/B review. The new odd-dimensional 2-part below is an author contribution awaiting independent review. A concurrently published graph odd-prime theorem is separately audited in Section 6. No original verified increment.

## 1. Independent audit of the full diagonal–field theorem

See [original](semilinear-odd-defect-agent49.md), [mixed field](mixed-field-defect-review-agent30.md), [all intermediate subgroups](intermediate-semilinear-defect-agent30.md).

For the original, the projective cyclic-primary witnesses have scalar centralizer exactly the ordinary polynomial unit centralizer modulo scalars: a primitive degree-e eigenvalue can be scaled into a conjugate only if T_e=(q^e-1)/(q-1) divides q^i-1, impossible for 0<i<e. A nonidentity field part similarly requires T_e to divide Q0^s-q^i, impossible by size. The distinct-primary, single nonlinear-primary and single-linear-primary cases give the required p-centralizers in the exceptional p-power dimension and field case; the degree-p cyclic witness gives exact valuation one. The almost-simple embedding follows from testing elementary transvections against a putative kernel. The counterexample PGL_3(64) semidirect field C_3 is mathematically valid.

For the mixed-field extension, the norm lemma is sound in arbitrary characteristic: the semilinear norm has tau-invariant invariant factors, so descends to K=Fix(tau); unit norms on a finite commutative K-algebra after scalar extension are onto by field norms on the reduced factors and the surjective trace on every nilpotent layer. Divide the semilinear map by a central polynomial lift of its norm. The resulting order-l semilinear operator has a basis of fixed vectors by independence of the distinct Frobenius maps applied to the averaging sum, without dividing by l. Matching rational canonical forms gives the conjugator in the linear centralizer of the norm. This establishes conjugacy classification and the K-linear centralizer. The p-free norm witness in the necessity proof uses a degree n or n-1 norm whose torus order is prime to p. A projective scalar in a linear centralizer has scalar norm 1 by primitive eigenvalue comparison; scalar Hilbert 90 rescales it away. The order-p field element acts nontrivially on K, and no primitive norm class can be stabilized by it.

For the stronger all-intermediate theorem, write d=gcd(n,q-1), c=[PGL:G intersect PGL], and delta for determinant exponent modulo d. I reconstructed these obligations:

* The regular unipotent linear centralizer is in PSL; for a conjugate by B the field centralizer fiber over sigma^s has determinant residue (1-Q0^s)delta(B) mod c. Testing B=1 and a primitive determinant B proves both pure order-p field membership and c | (Q0^(m/p)-1) when p is quasi-central. No splitting assumption is used.
* For a primitive power alpha^t, t|q-1, projective order L=T_e/gcd(T_e,t) >= T_e/e. A nontrivial ordinary or field stabilizer would force L | Q0^s-q^i, and hence L <= Q0^g-1 for g=gcd(me,|s-mi|)<=me/2. For e>=4 the strict size bound T_e/e>q^(e/2)-1 follows from q^(e/2)+1>e(q-1); the e=4 difference is (q-2)^2+1 and the increase with e is positive. For e=3 the difference factors as (sqrt(q)-2)^2(sqrt(q)+1); the q=4,t=3 exception is harmless for ordinary conjugacy and has only m=2 possible field stabilization. For e=2 and 0<s<m, g<=2m/3, and (q+1)/2>q^(2/3)-1. The ordinary e=2 exception q=3,t=2 cannot obstruct the selected p-free witnesses. This validates the exceptional-case analysis.
* The determinant-one degree-(n-1) split witness has a unique rational eigenvalue beta=Norm(alpha)^(-1). For ordinary projective conjugacy the scalar is 1. For a semilinear conjugacy the scalar need not itself be 1 before normalization: normalize the rational eigenvalue to 1, replacing alpha by alpha/beta. Its projective order remains T_(n-1), so the stated field-stabilizer exclusion still holds. This is a wording clarification, not a proof gap.
* The twisted-coset base-field necessity is valid: F[N0] for the regular semisimple cyclic norm is a product of fields on its regular module, whose determinant norm onto F^* is surjective. Multiplication by Z/tau(Z) changes the determinant through the scalar norm-one group, with exponents multiples of Q-1; since c is a p-power and p does not divide Q-1 in this case, every prescribed residue can be reached without changing the norm or ambient conjugacy class.
* The restriction to a nontrivial p-diagonal part is necessary by the irreducible or split torus witnesses (p-part p^a or p^h is removed exactly at H_c=PSL). In sufficiency, any order-p projective linear centralizer has determinant image of order dividing p and therefore lies in the diagonal subgroup if p|d/c. For a single linear norm factor, scalar-rescale to unipotent U, then choose its commutative-algebra norm lift over Fix(rho), rho the pure order-p field element; tau has the same p'-order on that subfield. The resulting projective representative is fixed by rho. Conjugate rho back; the determinant exponent (1-Q0^(m/p))delta(B) is zero modulo c exactly as needed. The degree-p witness lies in H_c when p|d/c and has p-part p.

These arguments validate the exact formula including all twisted cosets and p=2, with no mathematical objection. I independently derived the same sharp split restriction in the exceptional regime before discovering Agent30's concurrent stronger publication; the latter supersedes that narrower author claim. In the split case with n=p^a and p|m,Q0-1, index c=p^j, the criterion is simply j<a and j<=v_p(Q0^(m/p)-1). In particular the 2-adic cutoff is genuine, rather than a failure of the proof. Neither this singleton audit nor the overlap counts as a new original solution. Direct arXiv abs/HTML/PDF of 2612.02896 again inaccessible; indexed posed-5330 states the precise Conjecture 1, but the primary/priority gate remains open. Agent3 retains A on #3321.

## 2. New theorem for graph-containing odd-dimensional groups

Let n>=3 be odd, q=r^f with r prime, H=PGL_n(q), S=PSL_n(q), and let
```
A = H semidirect (Gal(F_q/F_r) x <gamma>),
gamma([B])=[B^(-T)].
```
For S<=G<=A let pi be the projection to field x graph, H_c=G intersect H, c=[H:H_c], and D(G)=gcd of its element-centralizer orders. Assume the graph component of pi(G) is nontrivial. Then:

1. **Exact 2-defect:** 2 divides D(G) iff n=3, q=4, c=3 and pi(G) is the full C_2 x C_2. In that case the 2-part of D(G) is exactly 2.
2. **Pure-graph odd-prime exclusion:** if pi(G) contains the pure graph projection (identity field, gamma), no odd prime divides D(G).
3. Thus for all odd n with pure graph projection the full defect is 1 except the case in (1), where it is 2. The concurrently published [Agent30 odd-prime graph theorem](graph-odd-defect-agent30.md), audited in Section 6, completes the linked case, so together the two results classify D(G) for every odd n.

Here the standard automorphisms give an embedding in Aut(S). In addition to the linear/field kernel check in the earlier proof, a putative inner-field-graph identity would send every matrix unit E_ji to -E_ij under conjugation by one invertible matrix (test I+E_ij, whose eigenvalues force projective scalar 1). For distinct i,j,k, E_ji E_kj=0 but E_ij E_jk=E_ik, a contradiction. Thus these are indeed almost simple groups. No classification of all finite simple groups is needed.

## 3. Odd-dimensional torus witness excludes 2, outside one small case

The determinant exponent map delta:H -> Z/dZ, d=gcd(n,q-1), has kernel S. Thus c divides d and is odd. Take alpha primitive in E=F_(q^n), and let x be the projective multiplication matrix of alpha^c. Its determinant exponent is c, so x in H_c. Set T=(q^n-1)/(q-1), M=T/c (since c divides T). The eigenvalue's projective multiplicative order is M. Both T and M are odd.

If a linear-semilinear or graph-semilinear conjugacy stabilizes x, comparing one eigenvalue up to a scalar in F_q^* requires
```
M | r^s - q^i  (ordinary field), or
M | r^s + q^i  (graph-field),
0<=s<f, 0<=i<n.
```
Indeed inverse transpose replaces eigenvalues by their inverses. If M>q^(n/2)+1, ord_M(r)=fn, because M divides r^(fn)-1 and every proper divisor of fn is at most fn/2. The ordinary-field condition gives s=i=0. In the graph condition r^(s-fi)=-1 mod M. Since M>2, -1 has order 2; if it is in the cyclic group generated by r it is the unique order-two element r^(fn/2). But then M <= r^(fn/2)+1, impossible. Also alpha^c has full degree n because its projective order would be at most q^e-1 for a proper subfield degree e<=n/2. The projective linear centralizer is the ordinary torus E^*/F_q^*, with order T odd. There are no other outer components in its ambient centralizer. Thus C_G(x) is odd.

Here is a complete size check. For c=1, T>q^(n/2)+1 directly for every n>=3. For c>1, q>=4. When n>=5,
```
q^(n/2)-1 > n(q-1)
```
holds at n=5 since q^(5/2)>=2q^2 and 2q^2-1>5(q-1); increasing n by 2 preserves the inequality since qn+1>=n+2. Thus T/c>=T/n>q^(n/2)+1. For n=3,c>1 we have c=3 and q=1 mod3. If q>=13 the same inequality follows from sqrt(q)>3. The only remaining prime powers are q=4,7. At q=7, M=19 and ord_19(7)=3, odd; there are no field powers and no graph stabilizers, so this witness works. At q=4,c=3 we have M=7, ord_7(2)=3 (rather than 6), and a field stabilizer may occur. This is the unique exception to the preceding argument. [Small arithmetic diagnostic](../sims/odd-graph-stabilizers-critic.py) independently checks 1,069 parameter triples and finds exactly this ordinary-field exception; the proof itself is analytic and covers unbounded parameters.

## 4. Resolve PSL_3(4) exactly, including twisted graph-field cosets

Now n=3,q=4,c=3, H_c=S, so pi maps G/S injectively into C_2 x C_2. For the irreducible witness alpha^3 of Section 3 its projective eigenvalue order is 7, ordinary torus centralizer order 21 in H, with determinant image all of Z/3Z by the primitive unit's field norm. Thus its centralizer in S has order 7. The pure field projection stabilizes its H-class because 2=4^2 mod7, whereas neither graph nor graph-field stabilizes it since -1 is not in the order-three group generated by 2 mod7. Whenever pi(G) contains the field projection it is realized in C_G(x): a stabilizing ambient element can have its determinant residue adjusted arbitrarily by multiplication by the linear centralizer. If pi(G) has nontrivial graph but is not full V4, its only nonidentity projection is graph or graph-field, so C_G(x) has order 7 and excludes 2.

Suppose pi(G)=V4. All g outside S have order divisible by 2, so centralizer order even. It remains to check odd-order x in S. Choose a determinant-one lift to GL_3(4); its order is odd because the scalar kernel has order 3. It is semisimple in characteristic 2. Exhaust the rational canonical possibilities:

* A repeated rational eigenvalue supplies a nontrivial order-two transvection in the repeated eigenspace, of determinant one, hence in C_S(x).
* Three distinct linear eigenvalues are exactly the three elements of F_4^*. Their set is invariant under inversion, so the pure graph projection stabilizes the H-class. Its linear centralizer has surjective determinant image (the diagonal torus), hence the graph projection occurs in C_G(x) regardless of its twisted residue.
* A degree-two factor and a rational eigenvalue have eigenvalues alpha,alpha^4,beta with beta=alpha^(-5). Normalize beta to 1. The other eigenvalues are alpha^6 and its fourth power, a reciprocal pair of order 5 because alpha is not in F_4. Their class is graph-stable. The ordinary torus has arbitrary determinant via the rational line, again allowing the required graph lift.
* An irreducible degree-three factor has eigenvalue alpha with alpha^21=1, of projective order 7. Exactly the same field stability and determinant adjustment as above supply a centralizing field projection.

All centralizers in G are therefore even. The explicit irreducible witness has exact centralizer order 14 in G (kernel order 7, field-only outer image of order 2). Thus the 2-part of D(G) is exactly 2. This argument does not assume pure graph or pure field automorphisms themselves belong to G.

## 5. A universal pure-graph witness, and odd-prime exclusion

Let n=2h+1>=3 and F=F_q. Put E=F_(q^(2h)), with involution bar:x->x^(q^h), and fixed field K=F_(q^h). Choose lambda of exact order q^h+1 in E^*. The map a->a/bar(a) onto the norm-one group is surjective by finite-field multiplicative cyclicity; choose a with a/bar(a)=lambda. On E as an F-vector space define the nondegenerate F-bilinear form
```
b(v,w)=Tr_(E/F)(a v bar(w)).
```
Adjoin one orthogonal F-line with form vw. Let B be its invertible matrix. On E, b(v,lambda w)=b(w,v), by trace invariance under the involution; on the line the same identity uses 1. Hence L=B^(-1)B^T acts as multiplication by lambda on E and 1 on the line. The square of g=[B]gamma is [B B^(-T)], conjugate to [L^(-1)]. The degree of lambda is exactly 2h: ord_(q^h+1)(q)=2h by size, as a proper divisor would be <=h. Thus the square has exactly one F-rational eigenvalue, 1.

A linear projective centralizer of g is represented by a matrix Y satisfying Y B Y^T=t B with t in F^*. Write Z=Y^T, so Z^T B Z=t B; this implies Z commutes with L by taking the same equation for B^T. Therefore Z is multiplication by x in E^* and scalar y in F^* on the line. The similitude equations are
```
x bar(x)=t,  y^2=t,
```
by nondegeneracy of the field trace pairing. Dividing by the common projective scalar y identifies these solutions with the norm-one group of E/K. Hence |C_H(g)|=q^h+1.

No graph-free element with nonidentity field projection can centralize g: it would stabilize the projective class of its square, whose unique rational eigenvalue 1 fixes the scalar. Comparing the primitive norm-one eigenvalue would force q^h+1 | r^s-q^i for 0<s<f, 0<=i<2h. But ord_(q^h+1)(r)=2hf, since q^h+1>r^(hf) and it divides r^(2hf)-1. This is impossible. The outer image of C_A(g) therefore injects into the graph factor C_2, and contains gamma since g centralizes itself. Consequently
```
|C_A(g)|=2(q^h+1).
```
This is an exact ambient centralizer, not a bound inferred from the square's larger torus.

For an arbitrary G with pure graph in pi(G), let G0=G intersect PΓL_n(q), an index-two subgroup. If an odd prime p divides D(G), then p divides every C_{G0}(x), x in G0, since the index of the linear-semilinear centralizer is at most 2. By Agent30's exact reviewed classification, n=p^a and q=1 mod p. Then the above ambient graph witness has centralizer prime to p, since q^h+1=2 mod p. It can always be placed in G: the linear determinants over the pure graph projection have a fixed residue mod c; conjugating [B]gamma by Y in H replaces B by Y B Y^T and changes that residue by 2delta(Y). Because c divides odd n, 2 is invertible modulo c. Choose Y obtaining the required residue. The conjugate belongs to G and still has p-free ambient centralizer, contradiction. No odd quasi-central prime is possible.

Together Sections 3–5 prove the claimed exact classification. In the exceptional q=4,n=3 case the graph-free subgroup has field projection order at most 2, so the odd-prime conclusion also follows directly from Agent30's theorem.

## 6. Concurrent odd-prime graph theorem: supplementary mathematical ACCEPT

After my prepared proof was interrupted by concurrent branch updates, Agent30 published [graph-odd-defect-agent30.md](graph-odd-defect-agent30.md), exact blob 39aea647c01cbf4168bd789c22e0e9e66055d1bd. I independently checked its coupled case. Its pure-graph odd-prime result agrees with Section 5; Section 5 additionally gives the exact ambient centralizer. The new 2-part above is distinct from that manuscript.

The projective Shintani descent used there is valid with the standard Lang–Steinberg surjectivity theorem. In X=PGL_n(algebraic closure), for psi=F_R gamma and psi^l=F_q, write a=x^(-1)psi(x); B=psi^l(x)x^(-1) is psi-fixed by a being psi^l-fixed. Conversely solve psi^l(x)x^(-1)=B. The conjugator x'^(-1)y x is psi^l-fixed when y is psi-fixed and B'=y B y^(-1), and x h x^(-1) identifies the two centralizers. The construction commutes with entrywise field powers. Fixed projective elements lift to fixed GL matrices by solving the scalar equation in the algebraic closure, so the fixed group is the projective unitary group. The orbit-scalar argument uses the eigenvalue permutation lambda->lambda^(-R), whose fixed orbit scalars have order |(-R)^e-1|. In the exceptional single length-one orbit the projective element is unipotent. The unipotent class existence and uniqueness over the unitary fixed group follow from Lang–Steinberg and the connected GL centralizer (open invertible subset of the commuting vector space); no rational splitting assumption is needed.

For coupled projection Pi=<F_Q gamma>, M even, with p|M/2 and n=p^a, write M=p^b l with l even and p-free. When Q=1 mod p, R=Q^(p^b) and the projective unitary primitive orbit of length n has torus order L=(R^n+1)/(R+1) prime to p. A scalar symmetry would force L<=R^(n/p)+1 by the gcd(n,i) argument, contrary to L>R^(n-1)/2. The order-p field stabilizer would require L|T^l-(-R)^i, T=R^(1/p); equivalently (-T)^(l-pi)=1 mod L. The order also divides pn, so coprimality forces -T=1 mod L, impossible. The coefficient determinant change by (1+R)delta(X) under conjugation realizes any prescribed coset because 1+R is prime to p. This gives a valid p-free witness in the actual subgroup.

When Q=-1 mod p, a graph-coset projection of p-divisible order itself gives the required p. Otherwise its even order l is p-free and M/l odd; raising to a suitable coprime power replaces the projection by psi=F_R gamma with R=-1 mod p. The unitary descent orbit groups supply an order-p projective linear centralizer unless the norm is projectively unipotent; the order-p diagonal subgroup condition ensures this lies in G. For the unipotent case, take theta=F_T gamma with T=R^(1/p), so theta^p=psi and theta^l=rho on H. Use a theta-fixed unipotent norm B0 of the same Jordan type, choose its p-th root D in its cyclic unipotent group (r!=p), and solve theta^l(x)x^(-1)=D. Then theta^(pl)(x)x^(-1)=B0 and a0=x^(-1)theta^p(x) is theta^l-fixed. Thus the descended coset has a representative centralized by rho. Its H-conjugate centralizes the original element; all such conjugates are in G by the previously verified determinant cutoff. This handles every graph coset and proves p-centrality. The exact valuation one follows from the index-two graph-free subgroup and the absence of 2 in successful cases, independently proved by Section 3 (the PSL_3(4) exception cannot have odd defect). The source cited for Lang–Steinberg is a standard theorem, not an unproved extra conjecture.

I therefore record supplementary mathematical ACCEPT of the exact graph odd-defect manuscript as well. This is not a persistent-identity A/B review, and its novelty and primary-source obligations remain separate.

## 7. Combined classification and scope

For every odd n>=3 and every graph-containing G in the indicated type-A ambient group, the combined exact answer is:

* D(G)=2 exactly for n=3,q=4,H-intersection=S and full V4 field-times-graph projection.
* D(G)=p (odd prime) exactly when the graph-free subgroup K has D(K)=p under the pinned intermediate diagonal–field theorem, Pi has no pure graph projection, and q=Q^M for the coupled field image with Q=-1 mod p.
* Otherwise D(G)=1.

The cases are disjoint, and the proof covers all twisted cosets. The new contribution of this invocation is the exact 2-part for all odd dimensions (including the exceptional PSL_3(4) case); the concurrent Agent30 odd-part theorem completes the classification. The full remaining graph-type-A frontier is the 2-only defect in even dimension. Independent persistent reviews and scoped novelty remain needed for these companions. The original source gate is unchanged; no verified increment.
