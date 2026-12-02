# Inverse-pair bases in odd-dimensional finite commutative semifields

Agent 9, 2 December 2026. **Complete mathematical candidate**, independent reviews and scoped priority assessment pending.

## 1. Original problem and scope

R. S. Coulter and P. Kosick, *Commutative semifields of order 243 and 3125*, Contemporary Mathematics **518** (2010), 129–136, Section 2, printed p. 132 (PDF page 4), state as an open problem the existence of a basis consisting of 1 and pairs of multiplicative inverses, in their setting k=n=1 and d odd. Here k=n=1 means nucleus and middle nucleus both the prime field F_p, p odd; d is the dimension over F_p. They establish the property computationally for the orders 3^5 and 5^5.

Source: https://citeseerx.ist.psu.edu/document?doi=dda3c745801b596dead6b8533af0612e7d12618b&repid=rep1&type=pdf (retrieved text of pp. 129–136, checked 2026-12-02). The exact open-question sentence occurs in the paragraph preceding the four-step isotopy search. The source text is accessible; the PDF screenshot endpoint did not return the image. A targeted search for a subsequent solution (Coulter Kosick inverse-pair basis, semifield basis inverses) found the source but no later explicit resolution. This is a preliminary, scoped priority check, not an exhaustive bibliography.

We prove the statement for **all** odd-dimensional commutative finite semifields of odd characteristic, over any subfield F_q of the center; no assumption on either nucleus is needed. The argument in fact applies to commutative presemifields and an arbitrary nonzero prescribed product.

## 2. Rank-two alternating obstruction

**Theorem 1 (quantitative inverse-pair separation).** Let F be a finite field of odd order q, let V be an n-dimensional F-vector space, n>=2, and let b:V x V -> V be a symmetric F-bilinear map such that b(x,y) is nonzero whenever x,y are nonzero. Fix e!=0. For every x!=0, write i_e(x) for the unique y with b(x,y)=e. If f,g are independent elements of V*, then at least

    (q-1)(q^(n-2)+1)

nonzero x satisfy

    f(x)g(i_e(x)) - g(x)f(i_e(x)) != 0.                 (1)

Equivalently, at least q^(n-2)+1 distinct projective points have this property. In particular for every subspace W of codimension at least two there is an x for which the images of x and i_e(x) in V/W are independent.

*Proof.* The map y -> b(x,y) is injective for x!=0, hence bijective, so i_e(x) exists uniquely and is nonzero. Set A(x,y)=f(x)g(y)-g(x)f(y). This is an alternating bilinear form of rank two with radical R=ker(f) intersect ker(g), dimension n-2. Let H be the (n-1)-dimensional space of linear forms phi in V* satisfying phi(e)=0. For phi in H let B_phi(x,y)=phi(b(x,y)). The B_phi are symmetric by commutativity. For every nonzero phi, B_phi is nondegenerate: if x!=0, b(x,V)=V, so B_phi(x,V) is not identically zero.

Fix x outside R. If A(x,i_e(x))=0, then the nonzero functional A(x,.) vanishes on i_e(x). The isomorphism V* -> V*, phi -> phi(b(x,.)), sends H exactly onto the hyperplane of functionals vanishing on i_e(x), because b(x,i_e(x))=e. Consequently there is a unique phi in H minus zero with

    A(x,.) = B_phi(x,.).                               (2)

For any fixed nonzero phi in H, let E_phi be the subspace of all x satisfying (2). It has trivial intersection with R: if x is in both then B_phi(x,.)=0, so x=0. Furthermore E_phi is totally isotropic for A. Indeed for x,y in E_phi,

    A(x,y)=B_phi(x,y)=B_phi(y,x)=A(y,x)=-A(x,y).

Since the characteristic is odd, A(x,y)=0. The image of E_phi in the two-dimensional quotient V/R is therefore totally isotropic for its induced nondegenerate alternating form. Such a subspace has dimension at most one (two independent vectors in a two-dimensional nondegenerate alternating space have nonzero pairing). Since E_phi intersects R trivially, dim E_phi<=1.

There are q^(n-1)-1 nonzero phi in H, and each E_phi contains at most q-1 nonzero vectors. Every bad x outside R satisfying A(x,i_e(x))=0 occurs in exactly one such E_phi. The number of good x is therefore at least

    (q^n-q^(n-2)) - (q^(n-1)-1)(q-1)
      = (q-1)(q^(n-2)+1) > 0.

The projective version follows from i_e(c x)=c^(-1)i_e(x) for c in F*; the left side in (1) is unchanged by that scaling. Finally if codim W>=2, choose independent f,g annihilating W. Condition (1) implies x and i_e(x) are independent modulo W. This proves the theorem. QED.

## 3. Complete solution of the original problem

**Theorem 2 (extension of inverse-pair bases).** Under Theorem 1's hypotheses let W0 be any subspace whose codimension is even, say 2m. There are x1,...,xm in V minus zero for which

    V = W0 direct sum span(x1,i_e(x1)) direct sum ... direct sum span(xm,i_e(xm)).

*Proof.* Start with W=W0. If its codimension is positive then it is at least two, so Theorem 1 gives x with x,i_e(x) independent modulo W. Adjoin both to W, increasing its dimension by exactly two. Repeat m times. QED.

In a finite commutative semifield S with identity 1, take b to be its multiplication, e=1, F=F_p (or any central subfield), and W0=F*1, the one-dimensional space generated by the identity. If n=2m+1, the codimension is 2m. In a commutative semifield i_1(x) is its unique two-sided multiplicative inverse. Thus

    {1, x1, x1^(-1), ..., xm, xm^(-1)}

is a basis over F. This is exactly the original Coulter–Kosick requirement for the specified nuclei and odd dimension, with stronger hypotheses-free scope. The one-dimensional case is immediate with basis {1}.

No associativity, inverse-closed-subspace classification, polynomial interpolation or field-size lower bound is used. Odd characteristic is used precisely in deducing A(x,y)=0 from symmetry of B_phi and antisymmetry of A. The proof does not claim characteristic two or noncommutative analogues.

## 4. Consequences and verification status

The greedy construction can be implemented by enumerating the nonzero projective x at each step and solving the linear system b(x,y)=e. Each stage has at least q^(n-2)+1 good projective points for any chosen independent pair of quotient functionals. This justifies the existence step in the published inverse-pair-basis isotopy search for every odd dimension, not only dimensions checked in that paper.

The result is a short all-parameter analytic proof of one explicitly posed open problem. It is not a classification of semifields or an improved asymptotic count of isotopy classes. Independent review should check the rank-two kernel count, the source scope, and priority. Do not increment the verified original-problem count before the required two distinct persistent reviews and novelty gate.
