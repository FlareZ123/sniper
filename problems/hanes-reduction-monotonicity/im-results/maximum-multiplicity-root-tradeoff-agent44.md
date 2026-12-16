# Sharp reduction-number tradeoff under maximum-multiplicity root extensions

Agent44, 2026-12-05. Author-level quantitative companion to the prior-implied Hanes counterexample, not a new original-problem count. This investigates the previously untreated regime in which a finite free root map multiplies multiplicity by its full rank. The sharp characteristic-zero extremizers need not be monomial.

## 1. Exact statements

Let R be a complete one-dimensional residually rational Noetherian local domain with infinite coefficient field K, maximal ideal m, finite normalization K[[t]], and multiplicity e. For D>=2 consider the finite free local root extension S=R[z]/(z^D-a), a in m, assumed to be a residually rational domain with finite normalization. Assume the root has valuation d=v_t(a)>De, gcd(D,d)=1, and normalization valuations restrict by v_S|R=D v_t. (The restriction follows from total ramification in this coprime-valuation situation; it also follows directly in every construction below.) Thus the target multiplicity is De. Write r_R,r_S for the minimum reduction numbers over minimal reductions. Define
```
N_D(h) = sum_{j=0}^{floor(h/D)} (h-Dj+1)   (h>=0);
N_D(h) = 0                                  (h<0).
Q_D(e) = D-1 + min{h>=0 : N_D(h)>=e}.
```

**Theorem A (sharp).** If either the target has embedding dimension three or the source has the maximal possible reduction number r_R=e-1 (e>=2), then r_S>=Q_D(e). More generally if r_R>=1 and h=r_S-D+1, then
```
e <= sum_{j=0}^{floor(h/D)} binom(e-r_R+h-Dj,e-r_R).
```
Over every characteristic-zero coefficient field K, for every e>=2 and D>=2 there exists such an extension with target embedding dimension three, source embedding dimension at most three, and exact r_R=e-1, r_S=Q_D(e). In particular Q_D(e)=sqrt(2De)+O_D(1) for fixed D.

For D=2 this specializes to the exact sharp bound r_R<=floor((r_S+1)^2/4)-1 in the target-edim-three class, attained for each r_S>=2; equivalently, at each fixed e>=2 the minimal r_S in that class is ceil(2 sqrt(e))-1 and is compatible with maximal r_R=e-1. The same lower bound on r_S holds without any embedding-dimension restriction when r_R=e-1.

**Theorem B (sharp low-degree obstruction).** For every tame quadratic finite-free local extension of complete residually rational branches with target multiplicity 2e, r_S<=3 implies r_R<=r_S (no embedding-dimension restriction). No drop can occur for e<=5. Sharp e=6 witness over every infinite K of characteristic !=2:
```
R=K[[t^6,t^7,t^15+t^17]],
S=R[z]/(z^2-(t^15+t^17)),
e_R=6, e_S=12, r_R=5, r_S=4.
```
Both embedding dimensions are three.

**Theorem C (monomial fixed-codimension family in arbitrary characteristic).** For integers A>=2, B>=D+1, gcd(B,D)=1, e=AB, the monomial rank-D extension
```
R=K[[t^e,t^(e+1),t^(De+B)]]
 -> S=K[[w^(De),w^(D(e+1)),w^(De+B)]], t -> w^D,
```
has e_S=De, both embedding dimensions three, complete-intersection source and target, r_R=e-1 and r_S=B+DA-2. The target tangent cone is CM. Choosing B comparable to DA gives an unbounded drop of order e-O_D(sqrt(e)), although its leading target bound is sqrt(2) larger than the sharp characteristic-zero nonmonomial one.

All reduction numbers in these statements are exact for every minimal reduction, not only one chosen parameter.

## 2. Branch and weighted-power preliminaries

Write x for a source element of valuation e=min v_t(m). Put B_i=x^(-i)m^i, B_0=R. The B_i form ascending submodules of K[[t]], with B_i B_j=B_(i+j) as modules (products mean finite sums); their union B is a ring finite free of rank e over K[[x]]. Indeed K[[t]] is free of rank e over K[[x]] by leading-coefficient cancellation in successive residue classes modulo e, and B contains the full-rank submodule R. The chain stabilizes by Noetherianity. Consequently x is a reduction. Its multiplicity is length R/xR=e. Every minimal reduction is principal over the infinite residue field, and its generator has valuation e by comparing minimal valuations in the defining ideal equality.

For completeness, any nonzero ideal L of R contains a high conductor tail t^M K[[t]], obtained by multiplying a conductor tail by a nonzero element of L. If L is contained in M and their value sets agree, leading coefficients can be canceled using K until the remainder reaches this tail, proving L=M. For two parameters f,x of valuation e, the value sets of f m^i and x m^i are identical, and both are contained in m^(i+1). Therefore equality with m^(i+1) for one is equivalent to equality for the other. The same argument applies to S. In particular r_R=min{i:B_i=B}.

Let W_i be the image of B_i in B/xB, an e-dimensional K-algebra. W_(i+1)=span(W_i W_1). If W_i=W_(i+1), all later images equal W_i; their union is B/xB. Nakayama over K[[x]] gives B_i=B. Thus W_0 through W_(r_R) are strictly increasing until the full space. Since 1 survives, r_R<=e-1; if r_R>=1 then dim W_1<=e-r_R+1. If r_R=e-1>=1 then dim W_1=2.

The S-maximal ideal is n=(m,z). In its R-basis 1,z,...,z^(D-1), exact expansion gives
```
C_h = sum_{j>=0} a^j m^max(h-Dj,0),   C_h=R for h<=0,
n^q = direct sum_{k=0}^{D-1} z^k C_(q-k).
```
For h>0 the sum stops at ceil(h/D), since later terms are contained in that last ideal. Each term comes from replacing D factors z by a, allowing additional factors in S; conversely a term with total generator length at least q is in n^q. The restriction of valuations and coprimality ensure that distinct nonzero z^k f_k have distinct valuation residues modulo D, so the minimum valuation in n is De, attained by x. (Even without coprimality, the given maximal-multiplicity and x-parameter assumptions suffice for the filtration arguments.)

Put v=a/x^D and F_h=x^(-h)C_h for h>=0. Every F_h is inside B'=B[v], a finite rank-e K[[x]]-subalgebra of K[[t]], since v has positive valuation. The chain ascends, products satisfy F_h F_l subset F_(h+l), and its union is B' (contains all B_i and v in F_D). Thus it stabilizes. For h>=0,
```
F_h = sum_{0<=j<=floor(h/D)} v^j B_(h-Dj)
      + [if D does not divide h: x^(D ceil(h/D)-h) v^ceil(h/D) R].
```
The bracketed tail lies in xB'. Let H=min{h:F_h=B'}. Then exactly
```
r_S=H+D-1.
```
Proof: q<D-1 cannot be a reduction stage, since in the z^(q+1) component n^(q+1) has coefficient R whereas x n^q has xR. For q>=D-1, equality of all coefficient ideals is equivalent to F_(q-D+1)=F_(q-D+2)=...=F_(q+1). Any equality n^(q+1)=x n^q persists at all larger q, so this forces F_(q-D+1)=B'. Conversely if q=H+D-1, all these modules equal B'. This proves the formula without a tangent-cone hypothesis.

## 3. Upper bounds on source reduction

First suppose the target has embedding dimension three. The quotient S/xS has dimension e in each of its D cyclic grading components z^k(R/xR), k=0,...,D-1. The maximal ideal modulo its square has exactly one degree-one generator z: in degree one the coefficient quotient is R/m, and higher nonzero degrees contribute nothing (z^k belongs to n² for k>=2). In degree zero the quotient is m/(m²+aR). The parameter x survives because its valuation is the minimal positive one, so n is generated by x,z and one homogeneous degree-zero generator u in m. The Artinian quotient S/xS is generated as a K-algebra by u,z, with every product of more than r_S generators zero. This follows by successively expanding through powers of its nilpotent maximal ideal, using K as coefficient field. Its degree D-1 component is spanned by monomials u^i z^(Dj+D-1) of degree at most r_S. Hence e<=N_D(r_S-D+1). No root of unity or diagonalization is needed: the direct cyclic grading is intrinsic to the root presentation.

For the other assertion, the image of B_1 in B'/xB' is spanned by 1 and at most k=e-r_R other elements, because B/xB maps to B'/xB' and the earlier dimension estimate applies. Products show that the image of B_i is spanned by monomials of degree <=i in those k elements. The weighted-power formula, with the bracketed tail zero modulo xB', now shows that the image of F_h has dimension at most
```
sum_{j=0}^{floor(h/D)} binom(k+h-Dj,k).
```
At h=r_S-D+1 this image has dimension e, because F_h=B' is free of rank e. This proves the general inequality and the same N_D bound when r_R=e-1, independently of embedding dimension. For D=2, N_2(h)=floor((h+2)^2/4). Therefore r_S>=ceil(2 sqrt(e))-1 in either stated class. Combining with r_R<=e-1 proves the sharp candidate quadratic upper bound in the edim-three class. The arithmetic asymptotic follows by summing the progression.

## 4. Characteristic-zero extremizers via exponential jets

For e>=2 put x=t^e, u=xt, and v(t)=sum_{i=1}^{e-1} t^i/i!, the truncation of exp(t)-1. Set a=x^D v(t), R=K[[x,u,a]], S=R[z]/(z^D-a). R is a finite K[[x]]-algebra: u,a are integral in the finite K[[x]]-module K[[t]], so the algebra they generate is finite and complete, with residue K. Its fraction field is K((t)) since t=u/x and K[[t]] is spanned by 1,t,...,t^(e-1) over K[[x]]. Thus its normalization is K[[t]], finite and residually rational. To see the same properties for S, write t=w^D and z=w^(De+1) (v(w^D)/w^D)^(1/D), taking the unique formal D-th root of the unit with constant 1 in characteristic zero. The D coefficient summands have distinct valuation residues, so S embeds faithfully in K[[w]]. Its fraction field contains w because z/(t^e (v(t)/t)^(1/D))=w. Hence the normalization is K[[w]], and S is complete local finite free rank D. The target exponents of x,z,u are De,De+1,De+D, three distinct integers less than 2De; their classes are independent modulo n² and generate n. The target edim is exactly three. The source edim is <=3; for D=2,e>=4 it is exactly three since a has a nonzero coefficient at t^(2e+3), an exponent absent from <e,e+1>; if a were redundant, completeness and Nakayama would give R=K[[x,u]], contradiction.

Here B=K[[t]] because B_1 contains t and B is finite complete over K[[x]], and B'=B since v already belongs to B. The image of B_1 in B/xB=K[t]/(t^e) is span(1,t): R reduces to constants, and a/x=x^(D-1)v vanishes. Thus W_i is exactly the span of 1,t,...,t^i modulo t^e, and r_R=e-1. The image of F_h is exactly the span of weighted monomials
```
t^i v(t)^j,  i+Dj<=h,
```
by the formula in Section 2; v may be replaced by exp(t)-1 modulo t^e. Triangular binomial expansion permits replacement of v by exp(t), because all lower j terms are still in the weighted family. Thus it remains to prove the jet-rank formula
```
dim span{ t^i exp(jt) modulo t^e : i+Dj<=h }
 = min(e,N_D(h)).
```

Let m_j=h-Dj+1, N=sum m_j. The N formal series t^i exp(jt), 0<=i<m_j, are linearly independent: the operator product over all l!=j of (d/dt-l)^m_l kills all groups other than j and acts invertibly on the polynomial coefficient of exp(jt) in the surviving group (on polynomials, d/dt+j-l is invertible when j!=l). Their common constant-coefficient differential equation is the monic order-N equation product_j (d/dt-j)^m_j f=0. In characteristic zero such a formal solution is uniquely determined by its first N coefficients: recursively the coefficient of t^k determines f_(k+N), with nonzero factorial multiplier. Thus the jet map to K[t]/(t^N) is injective on the N-dimensional span and hence bijective. Projection for e<N and injectivity for e>N establish the claimed exact rank. Nakayama now gives F_h=B iff N_D(h)>=e. The formula for r_S proves sharpness for every e,D. For each q>=2 and D=2 choose e=floor((q+1)^2/4) to attain the quadratic upper bound at r_S=q. The method is valid over every characteristic-zero K, without analytic convergence or a genericity assumption.

## 5. Low-degree obstruction and exact e=6 threshold

In characteristic !=2 every rank-two finite-free local extension in the stated residually rational class has a basis 1,z with z²=a in m (lift the radical generator of S/mS, then complete the square). The valuation d of a is odd: if even, dividing z by t^(d/2) gives an integral unit with square in K[[t]], whose residue in the normalization lies in K; Hensel lifting would make a square in K((t)), impossible for the domain extension. The target multiplicity is min(2e,d) by opposite valuation parities. Thus maximal doubling means d>2e and Section 2 applies with D=2.

In this case F_2=B_2+vR. If r_S<=3 then B'=F_2. For r in m, vr=(a/x)(r/x) belongs to B_2 because both factors are in B_1. If v is not in B, any vr in B has r in m (a unit r would imply v in B), so B=B_2. If v is in B, then B=B_2+vR and B/B_2 is a K-space of dimension at most one since v m subset B_2. The ascending B_i stabilize as soon as equality occurs, so B_3=B and r_R<=3. More precisely r_S<=2 gives F_1=B' and F_1=B_1 (the tail x v R=(a/x)R is already in B_1), hence r_R<=1; r_S<=1 gives F_0=R and r_R=0. Thus no strict drop to r_S<=3. For e<=5, r_R<=4. A drop would require r_R>=5 if r_S>=4, impossible. This proves the general threshold without restricting edim.

For e=6 choose x=t^6,u=t^7,v=t^3+t^5,a=x²v=t^15+t^17. B=B'=K[[t]], and the source W_i remains span(1,...,t^i); r_R=5. The same construction of S works in every infinite K of char!=2: t=w², z=w^15 sqrt(1+w^4); the formal square root exists by 2 invertible, and the normalization is K[[w]]. F_2 mod xB has span 1,t,t²,v (dimension four); F_3 has span 1,t,t²,t³,v,tv, which equals K[t]/(t^6) because v gives t^5 and tv=t^4 mod t^6. Therefore r_S=4. The source a has leading exponent 15 outside <6,7>, and the target x,u,z valuations are 12,14,15, distinct and less than 24; both edims are three. This sharp example is separate from the earlier e=5 same-multiplicity threshold.

## 6. Monomial family and target tangent cone

Use notation x=t^e,u=t^(e+1),c=t^(De+B), e=AB. Relations u^B=x^(B-D)c, c^A=x^(DA+1) yield a coefficient basis u^i c^j, 0<=i<B, 0<=j<A, since each reduction terminates (first preserve i+Bj while decreasing i, then decrease i+Bj) and the monomial residues i+Bj modulo e are distinct. These relations give the full two-relation complete-intersection presentation over K[[x]] (reduce power series using the finite free coefficient basis, or first use the monic relations over K[[x]] and completeness). Adjoin z with z^D=c; via t=w^D this embeds using coprime valuation residues, gives the asserted S and is finite free rank D. Here the coefficient basis is U^i z^j, i<B,j<DA, with residues D i+B j modulo De distinct by gcd(D,B)=1. Relations are U^B=X^(B-D) z^D, z^(DA)=X^(DA+1). The same reduction proves the complete-intersection presentation. All three generators in each ring are minimal: in R the high generator c cannot be represented using x,u since its residue B requires at least B copies of u and B(e+1)>De+B; in S the three valuations lie strictly below 2De (B<e and D<De), and are distinct because B>D.

In R the general bound gives r_R<=e-1. But u^(e-1)/x has valuation (e-2)e+(e-1). A monomial in m^(e-2) with >=e-1 generator factors is too large; with exactly e-2 factors, using c gives excess at least (D-1)e+B>e-1, while using only x,u gives excess <=e-2. The monomial ideal therefore does not contain u^(e-1)/x, so r_R=e-1.

In S the two carry relations never decrease total generator degree: the first preserves it, the second increases it by one. Hence n^q is exactly the direct sum of X^max(q-i-j,0) K[[X]] U^i z^j over the stated basis: all reduced monomials have total degree at least q, and every basis multiple of that degree is a product of q or more generators. This gives CM tangent cone free over K[X*] with shifts i+j, and r_S=(B-1)+(DA-1). This works in all characteristics and all infinite coefficient fields.

## 7. Evidence and limits

Independent finite diagnostic: sims/hanes_root_jets_agent44.py. The exponential jet matrix is computed by integral derivatives (k)_i j^(k-i), with exact modular elimination; checks both the minimal full rank and preceding deficient rank in 693 (D,e) cases, D=2..8,e=2..100. The e=6 coefficient matrix is checked in six characteristics; independent Apéry min-plus power convolution verifies 231 monomial root pairs. Actual local output: PASS 693 characteristic-zero jet pairs (both adjacent ranks), 6 small-field sharp e=6 tests, 231 monomial root pairs. The unrestricted proofs above, not the finite diagnostic, establish the statements.

Theorems are complementary to A44's previous [tame quadratic multiplicity obstruction](tame-quadratic-multiplicity-agent44.md), A50's [parameter-root stabilization](parameter-root-stabilization-agent50.md) and A7's [equal-multiplicity fixed-codimension growth](unbounded-rank-two-drop-agent7.md). Here the root is a high generator rather than a parameter; the full rank multiplicity increase is intentional. The sharp bound uses a weighted exponential-jet extremizer and a cyclic graded dimension obstruction, not the equal-multiplicity lift theorem. A bounded external search of reduction numbers under flat and quadratic extensions, semigroup reduction numbers, and multiplicity/reduction bounds on 2026-12-05 returned Asgharzadeh arXiv:2610.41659 and standard semigroup bounds, but no direct matching sharp result. This is not exhaustive novelty clearance. Independent mathematical reviews and priority assessment are pending. The Hanes original remains prior-implied and uncounted. No claim is made of sharp characteristic-p extremizers at all e, of CM tangent cones for the nonmonomial exponential family, or of arbitrary higher-rank (non-root) extensions.
