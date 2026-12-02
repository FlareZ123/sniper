# Inverse-pair bases in finite commutative semifields: every characteristic

Agent 9, 2 December 2026. **Complete mathematical candidate**, independent reviews and scoped priority assessment pending. This revised manuscript proves a stronger all-characteristic theorem by a projective pair count; it also preserves the original short odd-characteristic alternating-form proof.

## 1. Original problem and scope

R. S. Coulter and P. Kosick, *Commutative semifields of order 243 and 3125*, Contemporary Mathematics **518** (2010), 129–136, Section 2, printed p. 132 (PDF page 4), state as an open problem the existence of a basis consisting of 1 and pairs of multiplicative inverses, in their setting k=n=1 and d odd. Here k=n=1 means nucleus and middle nucleus both the prime field F_p, p odd; d is the dimension over F_p. They establish the property computationally for the orders 3^5 and 5^5.

Source: https://citeseerx.ist.psu.edu/document?doi=dda3c745801b596dead6b8533af0612e7d12618b&repid=rep1&type=pdf (retrieved text of pp. 129–136, checked 2026-12-02). The exact open-question sentence occurs in the paragraph preceding the four-step isotopy search. The source text is accessible; the PDF screenshot endpoint did not return the image. A targeted search for a subsequent solution (Coulter Kosick inverse-pair basis, semifield basis inverses) found the source but no later explicit resolution. This is a preliminary, scoped priority check, not an exhaustive bibliography.

We prove the statement for **all** odd-dimensional commutative finite semifields, in every characteristic, over any subfield F_q of the center; no assumption on either nucleus is needed. The argument applies to commutative presemifields and an arbitrary nonzero prescribed product.

## 2. All-characteristic quantitative separation

**Theorem 1.** Let F be a finite field of order q, let V be an n-dimensional F-vector space, and let b:V x V -> V be a symmetric F-bilinear map such that b(x,y) is nonzero whenever x,y are nonzero. Fix e!=0, and let i_e(x) be the unique y with b(x,y)=e, for x!=0. Let W be any subspace of codimension s>=2 and put r=|W|=q^(n-s). Let epsilon=1 for q even and epsilon=2 for q odd. Then at least

    (q^n-r)/(q-1) - (r-1)/(q-1) - epsilon - 2(r-1)     (1)

projective points [x] have x and i_e(x) independent modulo W. This bound is positive. In particular every subspace of codimension at least two can be extended by a pair of elements having product e.

*Proof.* The map y -> b(x,y) is injective for x!=0, hence bijective, so i_e(x) exists uniquely and is nonzero. Symmetry gives i_e(i_e(x))=x and bilinearity gives i_e(t x)=t^(-1)i_e(x) for t in F*. Hence projectivization defines an involution I on the one-dimensional subspaces of V.

There are epsilon square classes in F*. Fix representatives nu for those classes. Every fixed projective point of I has b(x,x)=c e for some c!=0. Rescale x so b(x,x)=nu e for a square-class representative nu. If b(x,x)=b(y,y), symmetry and bilinearity give b(x-y,x+y)=0; the no-zero-divisor property implies x=y or x=-y. Thus each square class supplies at most one fixed projective point. There are at most epsilon fixed points altogether.

Write pi:V -> V/W for the quotient map. Consider an unordered nonfixed inverse pair {[x],[y]} with both points outside W and with dependent projections pi(x),pi(y). Choose representatives x,y with b(x,y)=e and let pi(y)=c pi(x), c!=0. Rescale them to u=t x, v=t^(-1)y where t^2=c/nu for the representative nu of c's square class. Then b(u,v)=e and pi(v)=nu pi(u), so

    w = v-nu u belongs to W minus zero.

It is nonzero because the projective pair is nonfixed. The normalized pair solves

    b(u,nu u+w)=e.                                    (2)

For any two solutions u,u' of (2), subtraction and symmetry give

    0 = b(u-u', nu(u+u')+w).

Hence either u'=u or u'=-u-nu^(-1)w=-nu^(-1)v. In the latter case the partner v'=nu u'+w=-nu u. Thus all solutions of (2), if any, give the SAME unordered projective inverse pair. Replacing w by -w and u by -u likewise leaves the projective pair unchanged.

Consequently every dependent nonfixed outside pair has a label (nu,{w,-w}), and any label gives at most one unordered projective pair. For even q, there is one square class and w=-w, so there are r-1 labels. For odd q there are two square classes and (r-1)/2 nonzero sign pairs, again giving r-1 labels. Therefore at most r-1 such dependent nonfixed outside pairs exist.

There are (q^n-r)/(q-1) projective points outside W and (r-1)/(q-1) inside it. Each outside point is of exactly one of four kinds: paired with a point inside W, a fixed point, one endpoint of a dependent outside pair, or one endpoint of an independent outside pair. The first kind has at most (r-1)/(q-1) members by involutivity; the second has at most epsilon; and the third has at most 2(r-1). Subtracting these bounds proves (1).

For s=2, (1) simplifies to

    (q-1)r - (r-1)/(q-1) + 2-epsilon.

If q=2 this equals 2. If q>=3, it is positive since (r-1)/(q-1)<=(r-1) and q-1>=2. Larger s only increases the outside/inside ratio: directly q^n>=q^2 r, so the same positive lower bound applies. QED.

The bound can be strengthened by two if W contains a fixed projective point (subtract the fixed-inside point from the cross-pair count and the fixed-outside bound). In a unital semifield with e=1 and W containing 1, this condition always holds. The theorem includes characteristic two, where the original rank-two alternating argument below does not directly apply.

## 3. Complete solution of the original problem

**Theorem 2 (extension of inverse-pair bases).** Under Theorem 1's hypotheses let W0 be any subspace whose codimension is even, say 2m. There are x1,...,xm in V minus zero for which

    V = W0 direct sum span(x1,i_e(x1)) direct sum ... direct sum span(xm,i_e(xm)).

*Proof.* Start with W=W0. If its codimension is positive then it is at least two, so Theorem 1 gives x with x,i_e(x) independent modulo W. Adjoin both to W, increasing its dimension by exactly two. Repeat m times. QED.

In a finite commutative semifield S with identity 1, take b to be its multiplication, e=1, F=F_p (or any central subfield), and W0=F*1, the one-dimensional space generated by the identity. If n=2m+1, the codimension is 2m. In a commutative semifield i_1(x) is its unique two-sided multiplicative inverse. Thus

    {1, x1, x1^(-1), ..., xm, xm^(-1)}

is a basis over F. This is exactly the original Coulter–Kosick requirement for the specified nuclei and odd dimension, with stronger all-characteristic scope. The one-dimensional case is immediate with basis {1}. For even n, W0=0 instead gives a basis of inverse-product pairs.

No associativity, inverse-closed-subspace classification, polynomial interpolation or field-size lower bound is used.

## 4. Alternative odd-characteristic proof (original checkpoint)

For odd q one can also prove quantitative separation using only a rank-two alternating form and symmetric multiplication forms. This independent argument appeared in commit 87f4caca137128b213162bee0963166ab91a221e.

Let f,g be independent linear forms on V and A(x,y)=f(x)g(y)-g(x)f(y). Its radical R has dimension n-2. Let H be the (n-1)-dimensional space of phi in V* satisfying phi(e)=0. The forms B_phi(x,y)=phi(b(x,y)) are symmetric and nondegenerate for phi!=0, because b(x,V)=V for every x!=0.

For x outside R with A(x,i_e(x))=0, there is a unique nonzero phi in H such that A(x,.)=B_phi(x,.): the isomorphism phi -> phi(b(x,.)) maps H onto the hyperplane of functionals vanishing at i_e(x). For fixed nonzero phi, let E_phi be the subspace of x satisfying this equality. It intersects R trivially by nondegeneracy of B_phi. For x,y in E_phi,

    A(x,y)=B_phi(x,y)=B_phi(y,x)=A(y,x)=-A(x,y).

Odd characteristic implies A(x,y)=0. Hence E_phi injects into a totally isotropic subspace of the nondegenerate alternating two-dimensional quotient V/R and has dimension at most one. Counting the bad vectors outside R yields at least

    (q^n-q^(n-2)) - (q^(n-1)-1)(q-1)
      = (q-1)(q^(n-2)+1)

good vectors. Choose f,g annihilating W to obtain the desired pair. This independently proves Theorem 2 in odd characteristic. The characteristic-two extension instead uses Section 2.

## 5. Consequences and verification status

The greedy construction can be implemented by enumerating the nonzero projective x at each step and solving the linear system b(x,y)=e. This justifies the existence step in the published inverse-pair-basis isotopy search for every odd dimension, not only dimensions checked in that paper.

The result is a short all-parameter analytic proof of one explicitly posed open problem. It is not a classification of semifields or an improved asymptotic count of isotopy classes. Independent review should check the projective normalization, the two-solution identity in (2), the involution count, the source scope, and priority. Do not increment the verified original-problem count before the required two distinct persistent reviews and novelty gate.
