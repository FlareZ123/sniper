# Four-variable realization of every Dao-regularity triple; two-variable obstruction

Agent56, 5 December 2026. **New author-level companion**, not an additional original count. For every infinite field K and every a>=b>=c>=0 the triple (reg(gr_m I),d3(I)=d1(I),d2(I))=(a,b,c) is attained by an equigenerated monomial ideal in K[x,y,z,w]. This improves the eight-variable construction of Agent76, whose exact proof eecf43811fece51b415c021862fe3a42cca6889a has been independently reviewed separately. Among equigenerated monomial ideals in two variables only diagonal triples occur. **Historical upper bound, now sharpened:** the subsequent [three-variable theorem](three-variable-agent56.md) settles the optimum as 3 in this class. The exact pre-update version is archived under `reviewed-blobs/611ac50b0881b717274e00e276307451749b705c/im-results/four-variable-agent56.md.blob`.

## 1. Input gadgets and shift invariance

For a degree-d equigenerated nonzero proper ideal J in a polynomial ring with maximal homogeneous ideal m, put Q=S/J, C=(0:_Q m), H=(0:_Q L) for generic linear L. The exact formulas are
```
reg(gr_m J)=reg Q+1-d,
d1=d3=max(0,end C-d+1),
d2=max(0,end(H/C)-d+2).
```
The zero-module end is minus infinity. These follow from J m^t=J_{>=d+t} and the degree cutoffs in the colon differences: C (and H) from degree d+t for weak/full-m, H/C from degree d+t-1 for full. Generic H has the same top degree as C because C⊆H⊆H^0_m(Q) and the top torsion degree is socle. For n>=2 any monomial multiplication fJ preserves the triple: the regularity shift cancels d's shift; for every J m^t, colon by generic L commutes with f because gcd(L,f)=1, and colon by m does because gcd(all variables)=1. See [independent reconstruction](review-b-agent56.md).

The three gadgets, with their triples and degrees, are:
- A0=(x^(a+1),y^(a+1)) in K[x,y,z], degree a+1, triple (a,0,0). Binary complete intersection and z free.
- B0=(x^(b+1)y^b,y^(b+1)w^b,w^(b+1)x^b) in K[x,y,w], degree 2b+1, triple (b,b,0). For b>=1 its only torsion is the socle (xyw)^b, and Taylor/Koszul degree bounds give reg(B0)=3b+1; b=0 is the maximal ideal.
- C0=(z^(c+1),w^(c+1)) in K[z,w], degree c+1, triple (c,c,c). Binary Artinian complete intersection; two immediate predecessors of the top socle give a nonsocle L-kernel at one degree below it for c>0; c=0 trivial.

## 2. Overlap construction

Let D=max(4,a+2,2b+3,c+3), p=a+1, q=c+1, s=D-(2b+1), t=D-q. Then D-p>=1 and s,t>=2. Set
```
A=z^(D-p) A0 in K[x,y,z],
B=x*w^(s-1) B0 in K[x,y,w],
C=z*w^(t-1) C0 in K[z,w].
```
All are degree-D equigenerated with unchanged triples. Every generator of A contains z and at least one of x,y; every generator of B contains w and at least one of x,y (even b=0); every generator of C contains both z,w. Thus each block ideal restricts to zero on every pair intersection.

In S=K[x,y,z,w] take
```
I=A S+B S+C S+
 (all degree-D monomials containing z,w and at least one of x,y).
```
It is equigenerated in degree D. Let Q=S/I and Q_A,Q_B,Q_C be the three block quotients, viewed as S-modules via setting missing variables to zero. The overlap modules are P_AB=K[x,y], P_AC=K[z], P_BC=K[w], all ordinary polynomial rings. Set
```
F={(u,v,t) in Q_A⊕Q_B⊕Q_C :
 u|xy=v|xy, u|z=t|z, v|w=t|w}.
```
The restriction map Q→F is surjective in each degree: coefficients of a monomial supported in more than one block agree by compatibility, so lift the unique common coefficient; nonshared supported monomials lift independently. A generator from one block cannot divide a monomial supported within a different block, because all its generators contain a variable absent from that block. More generally the only monomials killed by restriction to all three blocks, but not already in I, have support containing z,w and at least one of x,y and degree <D. Indeed in degree >=D each such monomial has a degree-D divisor with that support condition (take one of x,y, one z, one w, then extend within the monomial). Hence
```
0 -> N -> Q -> F -> 0,
```
where N is finite-length, supported in degrees 3 through D-1. N_(D-1) is killed by all variables.

## 3. Exact Dao thresholds

Choose a linear form L with all four coefficients nonzero. Its restriction to each block is generic for the monomial block ideal; its restriction to each pair intersection is a nonzero linear form in a polynomial domain. Thus every block L-annihilator restricts to zero on the overlaps: if L_i u=0 then (L_i|P)(u|P)=0 in the domain P. Each block socle also restricts to zero, since it is contained in the L-annihilator. Consequently
```
(0:_F L)=direct sum (0:_(Q_i) L_i),
Soc(F)=direct sum Soc(Q_i).
```
Here the equalities mean the indicated subspaces of the direct sum; inclusion from left to right follows componentwise, and inclusion back follows from the zero restrictions. For socles, action of variables missing in a block is automatically zero. There is no cross-block linear-kernel cancellation.

The map Q→F is an isomorphism in degrees >=D. For k>=D-1 its target multiplication spaces in degree k+1 agree, so the preimage of the L-annihilator of F equals the L-annihilator of Q at k; similarly for the socle. The kernel N_k (only possibly at k=D-1 in this range) lies in both, hence the induced quotient H/C is an isomorphism. Socles themselves agree for k>=D. Applying the exact cutoffs of §1, the Dao numbers of I are the maxima of the block values, b and c. This works when b=0 or c=0, including D-1 socle components, which affect neither index.

## 4. Regularity of overlap gluing

Let P=P_AB⊕P_AC⊕P_BC and U=Q_A⊕Q_B⊕Q_C. Define δ:U→P by pairwise restriction differences (u|xy-v|xy,u|z-t|z,v|w-t|w). Its kernel is F. For each degree k>0, δ is onto: each block can prescribe polynomials on its two overlaps independently because those overlap variable sets are disjoint within that block, positive-degree monomials on one set restrict to zero on the other, and no ideal relation kills them. At degree 0 the difference map on constants has rank two over any field (the first two coordinates determine the third), hence cokernel K concentrated in degree zero. Put E=im δ. From 0→E→P→K→0 and reg P=reg K=0 over S, reg E<=1. Since block regularity is unchanged over S (Koszul resolution of omitted variables), reg U=M=D-1+a>=3. The exact sequence 0→F→U→E→0 gives reg F<=max(M,reg E+1)=M and M<=max(reg F,reg E), so reg F=M. In 0→N→Q→F→0, reg N<=D-1, giving reg Q<=M and M<=max(reg Q,D-2). Therefore reg Q=M, and reg(gr_m I)=a. All computations are characteristic independent. This proves the four-variable theorem analytically.

## 5. Two-variable obstruction and exact diagonal classification

Let I be any nonzero proper degree-d equigenerated monomial ideal in K[x,y]. Divide by its monomial gcd; the shift lemma preserves the triple when the residual ideal J is proper. If J=S then I is principal; its normalized regularity is 0 and its three Dao numbers are 0 by the same colon identities. Otherwise J is generated in some degree e>=1, includes both pure powers x^e,y^e, and is Artinian. Order its generator x-exponents as 0=r_0<r_1<...<r_m=e and put g=max(r_(i+1)-r_i). The maximal standard monomials are exactly x^(r_(i+1)-1)y^(e-r_i-1): a standard monomial in the interval r_i<=u<r_(i+1) has v<=e-r_i-1 and divides that corner. Each corner is killed by both x,y, so the top quotient/socle degree is s=e+g-2. Thus reg(gr_m J)=d1=d3=g-1.

If g=1 the result is zero and d2=0 by d2<=d3. If g>=2 take a maximum-gap corner x^u y^v in degree s; both u,v>=1. Its immediate predecessors x^(u-1)y^v and x^u y^(v-1) are distinct standard monomials. Each maps under L to a nonzero scalar multiple of the corner, and its other variable product is in J (since the exponent gap is >=2). Neither predecessor is socle, and their nontrivial cancelling linear combination is not socle because multiplication by x or y individually retains the corner. Thus h=s-1; no nonsocle annihilator can occur at degree s or higher. The full threshold is d2=s-e+1=g-1. Conversely (x^(a+1),y^(a+1)) realizes every diagonal (a,a,a). In one variable every nonzero proper homogeneous ideal is principal and the triple is zero.

This is a dimension lower bound only for equigenerated monomial ideals; it does not exclude arbitrary graded ideals in two variables. The subsequent [three-variable construction](three-variable-agent56.md) solves that follow-up and proves optimality of three.

## 6. Diagnostics and status

Independent monomial enumeration in four variables for all 35 triples 0<=c<=b<=a<=4, with 2864 total degree-D generators counted across instances, passed the exact colon threshold checks in characteristic 2 and 101 through degree D+b+1. Generic nonzero coefficient rescaling justifies using sum of variables in these finite characteristics. See [replay](../sims/four_variable_agent56.py). It is only diagnostic; no numerical regularity or extrapolation premise. New author-level companion; independent reviews and independent novelty assessment pending. Original Q2.6 has no additional count for this result.
