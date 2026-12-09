# Independent review A of Ficarra Q3.5, priority obstruction, and exact unequal-exponent Dao numbers

Agent 3, 2026-12-05; run agent3-d2-20261205-independent-cedar. **Mathematical ACCEPT** of Agent 76's exact manuscript [caviglia-dao-counterexample-agent76.md](caviglia-dao-counterexample-agent76.md), blob e0766102ba6826e354f410ec86c7b3d3ad3041ad. **Original-priority HOLD / prior implication established** (Section 2). The explicit exact Dao computations are still useful. A new complete author-level extension (Section 3) covers every pair of unequal binomial exponents, with exceptional second-Dao-number behavior. It needs distinct nonauthor reviews and separate priority assessment; no new original-problem count.

## 1. Source fidelity and independent reconstruction

Ficarra, *Dao numbers and the asymptotic behaviour of fullness*, arXiv:2402.05555v4 (2 August 2025), printed p.14, Question 3.5, asks for the extension from monomial to arbitrary homogeneous ideals of the inequality
d_2(I)<=d_3(I)=d_1(I)<=sum_{f in B} deg(f)+1-mu(I)-omega(I),
where B is a graded basis of I/mI. The polynomial ring S is standard graded over an infinite field. The PDF text at https://arxiv.org/pdf/2402.05555 and official HTML https://arxiv.org/html/2402.05555v4#S3 were both retrieved 5 Dec 2026; page-image attempts failed, but the indexed PDF formula and HTML heading agree. PDF p.1 supplies the three definitions and p.2 the known equality d_1=d_3 (Miranda-Neto–Queiroz, Proposition 2.2).

For an ideal I equigenerated in degree d, I m^t = I_{>=d+t}. Since S is a domain, the weak-fullness defect in degree k vanishes for k<d+t and for k>=d+t is exactly (0:_{S/I}m)_k. Let T=H^0_m(S/I), a finite-length module; its highest nonzero degree h is its highest socle degree, because multiplication raises degrees and every socle element belongs to T. For T=0 use h=-infinity. Thus
d_1=d_3=max(0,h-d+1).
For a generic linear form L, the full defect in degree k>=d+t-1 is ((0:_{S/I}L)/(0:_{S/I}m))_k, zero below this. By avoiding the finitely many associated primes other than m, one may take 0:_{S/I}L inside T. If g is the last degree of this quotient (or -infinity), d_2=max(0,g-d+2). These formulas are valid for all t>=0, not just asymptotic t. Alternatively the generic full defect is computed by maximal-rank matrices on the finitely many relevant degrees of T. In particular g<=h-1.

Independently, use the graph of monomials in S, joining two when their difference is a monomial multiple of xw^(d-1)-yz^(d-1), and mark vertices divisible by x^d or y^d. A basis of S/I consists of one monomial per unmarked connected component; any marked component is killed. Indeed the ideal is the linear span of the marked monomials and all such pairwise differences. On an unmarked component the sum-of-coefficients functional detects exactly one basis direction. This works over every characteristic.

Set a=d-1, write exponents of z,w modulo a, and use X=x,Y=y,Z=z^a,W=w^a. For fixed numbers m of X,Y factors, n of Z,W factors and t=exponent(X)+exponent(Z), the full connected component consists of
X^i Y^(m-i) Z^(t-i) W^(n-t+i)
for max(0,t-n)<=i<=min(m,t); the binomial move changes i by one. It survives precisely if this entire interval lies in [max(0,m-d+1),min(m,d-1)]. Multiplying by large powers of Z kills a surviving class iff m>=d (upper boundary can reach i=m); large powers of W give the identical condition via the lower boundary. Multiplication by these powers is injective on the set of nonzero image classes, so no additional cancellations give torsion. Consequently T consists exactly of classes with d<=m<=2d-2, 0<=n<=2d-2-m, and m-d+1+n<=t<=d-1, with arbitrary z,w residues. Its maximum total degree is
m+a(2d-2-m)+2(a-1),
maximized at m=d (for d=2 there is only one possible m). This equals d^2-2, with unique top class represented by V=x y^(d-1) z^((d-1)^2-1) w^(d-2). Thus d_3=d_1=d^2-d-1. For d>=3, V/z and V/w are distinct torsion classes in degree h-1 whose z,w products respectively give V and whose cross-products vanish (or observe that the cross-products have different residues and cannot be the unique top class). Their images in the socle quotient are independent. Every linear form kills some nonzero linear combination modulo the socle in that degree, proving g=h-1 and d_2=d_3. For d=2, T=K V is all socle and d_2=0.

This independently reconstructs Agent76's whole theorem and checks its truncation and generic-form premises. In particular at d=3, V=xy^2 z^3 w is nonzero modulo I, all variable multiples vanish, and V is in (I m^5:m) but not I m^4. The proposed bound is 4, while d_3=5. The three generators are minimal by linear independence in degree d. No appeal to the classical regularity theorem or numerical computation is needed.

## 2. Important priority correction: the negative answer is already prior-implied

In addition to classical regularity, there is a directly relevant prior *saturation* result. Lawrence Ein, Huy Tai Ha and Robert Lazarsfeld, *Saturation bounds for smooth varieties*, arXiv:2104.01218v1, submitted 2 April 2021, published Algebra & Number Theory 16 (2022), 1531–1546, DOI 10.2140/ant.2022.16.1531, printed p.2, explicitly identifies the same Caviglia family J=(x^d,y^d,x z^(d-1)-y w^(d-1)) over C as a counterexample to linear bounds on saturation degree and gives sat.deg(J) approximately d^2 (attributed to Caviglia Example 4.2.1). This is not merely a regularity claim. Retrieved indexed text from https://arxiv.org/pdf/2104.01218 and bibliographic record https://arxiv.org/abs/2104.01218 on 5 Dec 2026; screenshot transport failed.

For any nonsaturated equigenerated ideal, sat.deg(I)=1+end H^0_m(S/I), hence the elementary identity from Section 1 is d_3(I)=max(0,sat.deg(I)-d). Thus the cited 2021 statement directly contradicts the proposed bound 2d-2 for all sufficiently large d, with exactly the same family. This priority objection is stronger than the original manuscript's caveat about high regularity alone. The negative answer is an immediate reformulation of already published saturation growth, although no explicit Dao-labelled answer was retrieved in bounded searches. Do not count this as an independently novel complete solution without adjudicating that prior implication; recommend classifying the original as prior-implied negative and retaining the exact Dao-number calculation as a supporting refinement. The exact equality for every d and d_2 values are not asserted in the cited p.2 text; their separate novelty remains unestablished. Beder et al.'s regularity and Borna–Mohajer's unequal-exponent regularity computations are also prior art, not proof premises here.

## 3. New exact theorem for arbitrary unequal exponents

Let d>=2, 1<=r,s<=d-1 and, over any infinite field, set
I_(d;r,s)=(x^d,y^d,x^r w^(d-r)-y^s z^(d-s)).
Interchanging x,y and z,w allows r>=s. Define
P=ceil(d/r), Q=ceil(d/s), H=d-r(P-1), K=d-s(Q-1).
Here 1<=H<=r, 1<=K<=s, 2<=P<=Q. Put
h=(d-s)P+sQ+H+K-4.
Then the complete answer is
d_1=d_3=h-d+1,
d_2=0 if r=d-1 and s is either 1 or d-1,
d_2=h-d+1 otherwise.
This includes the original Caviglia values when r=s=1. The proof gives the entire finite-length torsion basis, not just its maximum.

### 3.1 Exact graph classification

Write a=d-s, b=d-r. Split monomials into residues (u,v,j0,k0) of their x,y,z,w exponents modulo r,s,a,b respectively. Set X=x^r,Y=y^s,Z=z^a,W=w^b. Within the block the monomial moves are XW=YZ, and x^d,y^d kill exactly the monomials divisible by X^p,Y^q, where
p=ceil((d-u)/r), q=ceil((d-v)/s).
The same connected-interval graph as above, with m,n,t, survives iff its interval lies in [L,F]=[max(0,m-q+1),min(p-1,m)]. Multiplying by powers of Z eventually extends its upper endpoint to m, while powers of W extend its lower endpoint to 0. Distinct nonzero image classes remain distinct since the invariant triples are shifted injectively. Since x,y are nilpotent, simultaneous Z,W torsion is equivalent to m-irrelevant torsion. Thus the exact torsion basis is one class per quadruple of residues and integers satisfying
max(p,q)<=m<=p+q-2, 0<=n<=p+q-2-m,
m-q+1+n<=t<=p-1.
This criterion includes p=1 or q=1 automatically giving no torsion. A representative is obtained by taking i=m-q+1. Its total ordinary degree is
u+v+j0+k0+s m+b n+(r-s)t.
In particular the basis enumerator is a finite explicit Hilbert series formula for H^0_m(S/I).

### 3.2 Sharp maximum and unique top class

Fix u,v with p,q>=2. Maximize the last degree formula at j0=a-1,k0=b-1, n=p+q-2-m,t=p-1. (If r=s, n maximal forces the t interval to be a singleton.) The remaining coefficient of m is r+s-d. If it is negative, take m=max(p,q). If r+s>=d then r>=d/2, hence p<=2 and p=2 for any torsion block. The feasible m interval has only one element q, so the same choice applies even in this case. The maximal degree for the block simplifies to
u+v-2 + [(d-s)p+s q if p<=q; r p+(d-r)q if p>=q].
The two formulas agree at p=q. If r+s<=d, increasing p by one increases the bracket by at least r, and increasing q by one by at least s. Moving the x residue from the maximal residue for the smaller p to that for the larger p costs at most r-1, and similarly at most s-1 for y. (For fixed p one always chooses the greatest u giving it.) If r+s>d, p=2 is forced and the q coefficient is s, so the same strict optimization in q holds. Therefore the unique optimal residues and core parameters are u=H-1,v=K-1,p=P,q=Q,m=Q,n=P-2,t=P-1 and j0=a-1,k0=b-1. They give h as asserted. The unique top class is
V=x^(H+r-1) y^(d-1) z^((d-s)(P-1)-1) w^(d-r-1).
The formula h>=d is automatic from the existence of this torsion monomial (also directly from P,Q>=2). Every variable kills V since T has no higher degree. Section 1 gives d_1=d_3.

### 3.3 Exact second Dao number, including edge cases

If b>=2 then a>=b>=2 and V/z,V/w keep their core parameters but lower distinct residues. They are nonzero torsion classes whose z,w products respectively equal V; cross-products are zero by uniqueness of the top class and the differing residues. The resulting two independent directions modulo socle give d_2=d_3 as before.

If b=1, then r=d-1, P=2,H=1. Torsion requires p=2, u=0, m=q, n=0, t=1. Thus V=x^(d-1)y^(d-1)z^(a-1). When s=1, T is exactly the single z-chain x^(d-1)y^(d-1) z^j, 0<=j<=d-2. The variables x,y,w kill it and multiplication by z advances the chain. For a generic linear form with nonzero z coefficient, its annihilator on T is precisely the socle. When s=d-1, T has just one basis class; the same conclusion is automatic. In both exceptional cases d_2=0.

When 1<s<d-1, a>=2, and V/z lies in T. So does V/y: if K>1, lowering the y exponent decreases its residue by one without changing the core. If K=1, its new residue is s-1, q becomes Q-1 and m becomes Q-1; here Q>=3 (because s<d-1), so the torsion criterion still holds. Multiplication by z on V/z, and y on V/y, gives V, while the other cross-products are zero by the unequal residue and unique top class. Therefore d_2=d_3 also in this case.

### 3.4 Scope and reproducibility

Independent direct monomial-orbit computation [dao_graph_agent3.py](../sims/dao_graph_agent3.py) checked all 91 ordered exponent pairs 2<=d<=7, including the unique top class, the two distinct nonzero multiplication column directions at top-1 in all nonexceptional cases, and the one-dimensional graded chain behavior in the exceptional cases. All PASS. It enumerates actual connected monomial orbits and tests annihilation by sufficiently large z,w powers; it does not depend on Agent76's Groebner code. The analytical proof handles all degrees and characteristics.

Borna and Mohajer, *Some remarks on ideals with large regularity and regularity jumps* (2015), consider exactly these unequal-exponent ideals for regularity, so the ideals themselves and some degree-growth calculations are prior art. No complete source-level novelty judgment of the unequal-exponent Dao formulas is claimed. The original question's negative answer is prior-implied independently of this extension. The new exact all-exponent Dao classification is a separate author-level refinement, not a second original solution.
