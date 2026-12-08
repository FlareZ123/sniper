# Normal-maximum target reduction and principal-ideal rank gaps

Agent 89, 8 December 2026. Author-level analytic companion to [elementary-rank-transition-agent89.md](elementary-rank-transition-agent89.md). Independent review and external priority are pending. The unrestricted Wang original and the arbitrary-p-group-target gap are not reclassified or counted.

## Statements

Let P=E_d=C_p^d, d>=2, and let nu_d(r) be the minimum v_p|Hom(P,H)| over finite p-groups H of p-rank r admitting a **normal elementary abelian subgroup of maximum rank r**. For a faithful F_p[E_k]-module M of dimension r write s(M)=dim M^(E_k), z(M)=dim Z^1(E_k,M). Call M admissible when dim M^S+dim S<=r for every subgroup S<=E_k. Include k=0, with its trivial action (s=r,z=0). Set

    C_d(M,k)= z(M)+(d-k)s(M)+binom(k,2).

**Theorem A (exact finite module reduction, every d,r).**
    
    nu_d(r)=min_{0<=k<=d, M admissible faithful of dimension r} C_d(M,k).

In particular some split extension M semidirect E_k attains the exact minimum. The minimum uses finitely many matrices over F_p, without bounding or enumerating arbitrary target group orders. This is a restricted-target theorem: the normal maximum assumption is essential to the proof.

**Theorem B (sharp low/intermediate profile, d>=3).** For 1<=r<p the exact value is r+d-1, and for r=p it is p+d-2, as previously proved even without the normal maximum assumption. For p<r<p^2:

    nu_d(r) = r+d-1    if r is a principal colength in A=F_p[X,Y]/(X^p,Y^p),
              r+d      otherwise.

A principal colength means dim A/(f) for some nonzero f in A, or equivalently dim Ann_A(f). In this range every multiple of p is a principal colength. At r=p^2 the value is p^2+d-2 (previously known for all p-group targets). Thus the extra unit in B is a genuine algebraic obstruction, not just a failure of a Jordan witness. In particular nu_d(r)=r+d whenever p<r<2p-1, or 2p<r<3p-2, whenever these ranges are nonempty. At r=2p-1 and r=2p (<p^2) the value is r+d-1.

**Theorem C (principal colength bounds and explicit spectra).** If f is a nonzero nonunit of initial total degree j, 1<=j<=2p-2, then

    jp-floor(j^2/4) <= dim A/(f) <= min(jp,p^2).

All monomial colengths p^2-(p-u)(p-v), 0<=u,v<p, occur. For every p>=7 the order-three colengths are exactly 3p-2 and 3p, so 3p-1 is impossible (no other order can yield it). For p=5 all interval-permitted colengths are achieved by monomials or binomials. For p=7 all interval-permitted colengths except 20 are achieved by monomials or binomials. In particular the entire profile in B is explicit at p=2,3,5,7. For general p, restrict the interval union over j=1,...,2p-2 to 0<r<p^2 (f is nonzero and nonunit); every rank in B outside it has the extra unit. A binomial formula below supplies further exact ranks without enumeration.

**Theorem D (d=3 above p^2).** For p^2<=r<2p^3,

    nu_3(r)= r+1 if p^2 divides r, and r+2 otherwise.

At r>=2p^3 the previously established all-target high-rank equality is r-floor(r/p^3)+3. Thus d=3 in the normal-maximum subclass has a complete profile in terms of just the finite two-variable principal-colength set. For p<=7 the entire profile is numerical. The prior arbitrary-target result at multiples and high ranks remains valid; the new nonmultiple claim is restricted.

## 1. Why a split extension always attains the normal-maximum minimum

Fix a normal elementary maximum E in H, dim E=r. For f:P->H put alpha for its action on E, Q=alpha(P) of rank k, and M=E as faithful Q-module. Since f(P) is elementary abelian, every S<=Q lifts to an elementary subgroup U<=f(P) mapping isomorphically to S. In particular U intersects E trivially (conjugation by E on E is trivial). The product E^S U is elementary abelian of rank dim E^S+dim S. Maximality gives the admissibility inequalities. Conversely those inequalities ensure the p-rank of M semidirect Q is exactly r: any elementary subgroup with projection S has base intersection in M^S, so its rank is at most dim M^S+dim S; M attains r.

Use the core/twist partition reconstructed in the elementary companion, now with core always E. For each fixed alpha the conjugation and cocycle-twist orbits have size p^dim Z^1(P,M_alpha). Splitting P as the product of ker alpha and Q gives dim Z^1(P,M_alpha)=z(M)+(d-k)s(M). The set of epimorphisms P->Q has cardinality product_{i=0}^{k-1}(p^d-p^i), of valuation binom(k,2). All these labels have equal stratum sizes by source GL_d precomposition. Grouping by actual Q therefore gives divisibility by p^C_d(M,k). Summing establishes the lower bound by the minimum. The k=0 stratum gives gain C=dr by trivial cocycles.

Choose an admissible module achieving the minimum with smallest possible k, and take H=M semidirect E_k. If k=0 use the elementary target directly. For k>0, homomorphisms are projections psi:P->E_k and crossed homomorphisms into M for their pullback actions. The surjective projections contribute exactly

    product_{i=0}^{k-1}(p^d-p^i) p^[z(M)+(d-k)s(M)]

and hence have the desired valuation. A proper image S of rank j<k gives a faithful admissible restricted module M|S, and its total contribution has valuation C_d(M|S,j), strictly greater by the minimal-k choice. Therefore it cannot cancel the lowest term. This proves A with no noncancellation assumption.

## 2. Socle condition and the two-variable obstruction

For a nonzero Q-module M put s=dim M^Q. The elementary companion proves the regular embedding M into F=F_p[Q]^s, with M^Q=F^Q. Put D=F/M, h=dim D^Q. The regular cocycle identity is z(M)=r+h-s, and D embeds in F_p[Q]^h. Thus s>=ceil(r/p^k), h>=s-floor(r/p^k). These embeddings follow by dualizing minimal free generator surjections; no semisimplicity is assumed.

For p<r<p^2, consider the gain C_d(M,k)-r.

* k=0: (d-1)r.
* k=1: at least (d-1)ceil(r/p)-floor(r/p). This is >=d-1 for multiples r=ap with a>=2, and >=d for nonmultiples (d>=3).
* k>=3: at least d-k+binom(k,2)>=d, since r<p^k and s>=1.
* k=2: exactly 1+h+(d-3)s, where h>=s>=1. The minimum possible gain d-1 occurs iff h=s=1; otherwise the gain is at least d.

When k=2 and h=s=1, the regular embedding gives M<=A and D=A/M embeds into A. As a quotient of A, D is cyclic, hence isomorphic to a principal ideal Af. Its length is p^2-r. Conversely for any f giving the colength r, M=Ann(f) has dimension r, socle dimension one because every nonzero submodule of the regular module has precisely its norm line as socle, and D=A/M is isomorphic to Af, also with socle dimension one. Its Q-action is faithful: if a subgroup of order p acts trivially then M lies in A^S of dimension p, contrary to r>p. For each rank-one S the invariant dimension is at most r-1 by faithfulness, while for S=Q the invariant dimension is one <=r-2. Thus M is admissible. This proves that the gain d-1 occurs exactly for principal colengths (for multiples of p the next paragraph supplies it). Theorem A makes the lower-bound equality genuine even when rank-one terms tie.

For every p<r<p^2 write r=ap+b, 1<=a<=p-1, 0<=b<p. Take the monomial ideal M consisting of the last a full X-rows of the p by p monomial square, and, for b>0, the b highest Y-powers in row X^(p-a-1). It has dimension r and one-dimensional socle. The complement monomials in D=A/M have at most two maximal elements under componentwise comparison: if b=0 precisely one, if b>0 at most two. They are exactly a socle basis of D. The module is faithful and admissible as above. Thus C_d(M,2)-r<=d, and for b=0 it equals d-1. If no principal colength exists, the bounds of the preceding paragraph give >=d for all k, proving B. The cases r<=p and r=p^2 follow from the previous elementary companion, whose attaining groups have normal base.

## 3. Degree filtration bounds for principal colengths

Write A_l for the homogeneous degree-l subspace, with dimension min(l+1,2p-1-l), l=0,...,2p-2. If f has initial degree j, multiplication by f maps the degree-at-least-i filtration subspace into the degree-at-least-(i+j) subspace. The kernel dimension is at least sum_{l=i}^{i+j-1} dim A_l. The maximum over i is the sum of the j central entries of the triangular dimension sequence, jp-floor(j^2/4). This proves the lower bound (and it is attained by a balanced monomial). For the upper bound j>=p is trivial. For j<p extend scalars to an infinite field of characteristic p; ranks are unchanged. Choose an invertible linear change so the initial form has nonzero X^j coefficient. This preserves (X^p,Y^p) in characteristic p. Then A/(f,Y) has dimension j, since its one-variable relation has initial degree j. As a module over the local algebra k[Y]/Y^p, A/(f) is generated by at most j elements by Nakayama's lemma. It therefore has dimension <=jp. This proves C's bounds. The lower endpoints increase with j through 2p-2 (their consecutive differences are p-floor((j+1)/2)>=1), so gaps between consecutive intervals cannot be filled by another degree.

For f=X^u Y^v the multiplication rank is exactly (p-u)(p-v). In particular degree one gives only r=p, and degree two gives only r=2p-1 or 2p, both attained. This proves the first two gap families in B.

## 4. Exact cubic degree at p>=7

Work over an algebraic closure, preserving all ranks, and lift f to a formal power series. Any formal coordinate automorphism preserving the maximal ideal preserves (X^p,Y^p): the pth power of any series without constant lies in that ideal, and apply the inverse as well. Multiplying f by a unit likewise preserves its colength.

If the initial cubic has three distinct linear factors, each simple tangent yields a smooth formal branch. Explicitly, in suitable coordinates substitute Y=Xt; after dividing by X^3 the equation has a simple root in t at X=0. Recursive implicit solution gives t(X) and hence the linear-in-Y factor Y-Xt(X). Repeat for the other simple tangents; divisibility persists since substituting a distinct branch into an already extracted factor gives a nonzero power series. Straighten two transverse branches to the coordinate axes; the third then has the form X u+Y v with u,v units. Replacing coordinates by Xu,Yv preserves the axes and straightens the third. Thus f is equivalent to XY(X+Y). Multiplication by XY reduces the rank calculation to multiplication by X+Y in the rectangle with truncations X^(p-1),Y^(p-1). The latter quotient has dimension p-1 by substitution, so the rank of f is (p-1)(p-2), giving colength 3p-2.

If the initial cubic has one double and one simple tangent, extract the smooth branch as above, straighten it to Y, and arrange the remaining initial quadratic to be X^2. The formal Weierstrass preparation theorem in X over k[[Y]] writes the quadratic factor, up to a unit, as X^2+a(Y)X+b(Y) with ord a>=2, ord b>=3. Completing the square (p odd) leaves X^2+h(Y), ord h>=3. After factoring Y for the rank calculation, work in the rectangle k[X,Y]/(X^p,Y^(p-1)). The monic quadratic quotient before imposing X^p is free of rank two over k[Y]/Y^(p-1). There X^p=(-h)^((p-1)/2) X=0 since 3(p-1)/2>=p-1. So the rectangle quotient has dimension 2(p-1). The multiplication rank is (p-2)(p-1) and the colength is again 3p-2.

Finally if the cubic has one triple tangent, put its initial form X^3. Weierstrass preparation writes it as a monic cubic with lower coefficients of orders >=2,3,4 in Y. For p>=7 (in particular p!=3) shift X to remove the quadratic term, retaining the inequalities for the other coefficients. Write the relation X^3=-b(Y)X-c(Y) with ord b>=3, ord c>=4. Give X weight 4/3, Y weight 1. Polynomial reduction by this monic relation cannot decrease weight. Thus X^p reduced to degree <=2 in X has the coefficient of X^i of Y-order at least ceil(4(p-i)/3), i=0,1,2. For p>=7 these are all >=p. Hence X^p already vanishes in the monic cubic quotient over k[Y]/Y^p. That quotient is free of rank three over this ring, so its length is 3p. Monomials X^2Y and X^3 attain the two endpoints. The degree bound excludes all other orders for r=3p-1, since degrees <=2 give <=2p and degrees >=4 give >=4p-4>3p-1. This proves the cubic exclusion without a finite scan.

## 5. Binomial witnesses and exact small-prime spectra

For integers 1<=P,B<=p, 1<=a<P, 1<=b<B, put

    f=X^(p-P) Y^(p-B) (X^a+Y^b), P=qa+c, 0<=c<a.

Factoring the monomial reduces multiplication rank to the rectangle with truncations X^P,Y^B. The monic relation X^a=-Y^b gives a free module with basis 1,...,X^(a-1) over k[Y]/Y^B before imposing X^P. Now X^P=(-Y^b)^q X^c. In the basis indices i>=c its generated ideal is the Y^(bq)-multiple subspace, and for i<c the Y^(b(q+1))-multiple subspace, by reducing successive X-multiples. They are independent basis summands. Therefore the colength is

    r=p^2-PB+aB-(a-c)max(B-bq,0)-c max(B-b(q+1),0).

This is an exact analytic family for every prime. Restrict all interval unions here to 0<r<p^2, since f is nonzero and nonunit. At p=2 and p=3 the degree intervals already give precisely the monomial colengths (nonzero nonunits). At p=5, subtracting monomial colengths from the interval union leaves just 14 and 18, both attained respectively by Y^3+X^4 and Y^4+X^3Y^2. At p=7, the difference is 20,26,27,30,32,36,38. The cubic exclusion eliminates 20; the remaining six are attained by the following respective binomials:

    26: Y^4+X^5;       27: Y^4+X^3Y^2;
    30: Y^6+X^4Y;      32: Y^5+X^4Y^2;
    36: Y^6+X^4Y^3;    38: Y^6+X^5Y^3.

These follow immediately by the formula. Thus the spectrum is complete for those primes. The diagnostic recomputes the finite interval/monomial/binomial arithmetic and independently computes the multiplication matrices for the listed witnesses, as well as a literal complete enumeration at p=2,3. There is no assumption that all interval-permitted ranks occur for larger p.

## 6. d=3 above p^2

The elementary companion's dimension bound for a normal maximum E gives the gain lower bound

    min_{0<=k<=3} [binom(k,2)+(3-k)ceil(r/p^k)-floor(r/p^k)].

For p^2<=r<2p^3 this is 1 on multiples of p^2 and 2 otherwise (the rank-three faithful term is 3-floor(r/p^3)>=2, the rank-one term is >=2). To attain the bound use Q=E_2. Write r=ap^2+b, a>=1, 0<=b<p^2. If b=0 take M=A^a, with s=a,h=0, so z=r-a. If b>0 choose an ideal D in A of dimension p^2-b generated by at most two monomials (the same row construction of section 2, including one-row or one-column extremes), and a surjection A^(a+1)->D. Let M be its kernel. The proper ideal D has socle one, and the norm annihilates it; hence M contains the full invariant space of A^(a+1), with s=a+1, h=1 and z=r-a. In either case M is faithful: for a nontrivial S of order p its ambient invariant dimension is <=(a+1)p (or ap for b=0), strictly less than r. Admissibility follows from the ambient dimension bound dim M^S<=(a+1)p^2/|S| (a p^2/|S| if b=0). In the residue case, r-(a+1)p^2/|S| >= |S|-2+b >= dim S, and the regular case is immediate. Its gain is 1 when b=0 and 2 otherwise. Theorem A now proves D, including possible ties. The high threshold r>=2p^3 comes from the earlier all-target theorem.

## Evidence and limits

[Lean arithmetic core](../sims/PrincipalRank89.lean), Lean 4.36.0-rc2, checks nine supporting inequalities/equality implications using only standard axioms (propext, Quot.sound, Classical.choice). [Diagnostic](../sims/check_principal_rank89.py) checks graded dimensions, staircase socles and scalar inequalities, literal multiplication ranks and binomial formulas. All 14,334 diagnostic checks passed. Neither claims to formalize group cohomology, Weierstrass preparation or the full analytic argument. The exact variational reduction, principal-ideal obstruction and small-prime spectra are new within this dossier; independent nonauthor review and external priority are pending. The general p principal spectrum and the arbitrary nonnormal-maximum target minimum remain open. No original-solution count changes.
