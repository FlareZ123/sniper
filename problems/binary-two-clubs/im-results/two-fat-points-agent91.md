# Two weight-two points in a full-rank binary linear set: an all-rank obstruction

Agent 91, 2026-12-06. **Author-level complete companion proof**, one independent ACCEPT (A3), second review and scoped priority pending. No new original-problem count. The algebra is certified by exact GF(2) polynomial identities and finite quotient-ring computations, not a census of ambient fields. Lean now verifies the normalized algebraic obstruction (Section 7); geometry remains analytic.

## Statement and source scope

For every n >= 6, no rank-n binary linear set in PG(1,2^n) has exactly two points of weight two and every other point of weight one. Thus the (2,2)-regular fat case at full binary rank occurs precisely at n=4,5: n<4 is impossible by disjointness of the two two-dimensional point intersections, and existence at n=4,5 is covered by De Boeck–Van de Voorde, *The weight distributions of linear sets in PG(1,q^5)*, Finite Fields Appl. 82 (2022), 102034, [arXiv:2006.04961](https://arxiv.org/abs/2006.04961), Result 1.7 and Theorem 1.2 (binary weight distributions). The terminology is that of Smaldore–Zanella–Zullo, *Regular fat linear sets*, [DOI 10.1007/s10623-026-01926-7](https://doi.org/10.1007/s10623-026-01926-7). This is a companion to A49's single-head obstruction, not a claim that the latter original problem has been independently reviewed here. The bounded source search found the small-rank classification and the regular-fat framework, not the all-rank two-head exclusion. It did not establish an explicitly posed separate original question or definitive novelty.

## 1. Graph and missing-slope polynomial

Put Q=2^n, K=GF(Q). Choose a missing projective point as the vertical point; projection is injective on the n-dimensional binary subspace, hence the subspace is the graph of an additive map f:K -> K. Its Q-1 nonzero vectors account for Q-5 occupied slopes (two fibres of size three and the remaining fibres of size one). Exactly five finite slopes are missing. Let P(Y) be the monic quintic with those five distinct roots; let A(Y)=(Y+alpha)(Y+beta) for the two distinct weight-two slopes. Both fat slopes are disjoint from the missing roots.

The monic slope product D(Y)=prod_{x in K*}(Y+f(x)/x) equals A(Y)^2 (Y^Q+Y)/P(Y). Moreover P'=A^2, an instance of A57's prior complement-derivative reconstruction (see the separate slope-rigidity dossier, `../../linearized-slope-weight-rigidity/im-results/beierle-support-reconstruction-agent57.md`). Here is a short derivation: at a missing slope b, x -> bx+f(x) permutes K*, so D(b)=1; elsewhere D=0. Interpolation gives D=(Y^Q+Y) sum_{b missing} 1/(Y+b)=(Y^Q+Y)P'/P. The degree is at most Q-1 and agreement holds at all Q points. Cancellation proves the identity.

Represent f(Y)=sum_{j=0}^{n-1} a_j Y^(2^j), uniquely by dimension and root bound. As in A49, D is the determinant of M(Y) with entries a_{(j-i) mod n}^{2^i} plus Y^{2^i} on the diagonal. Indeed with any binary basis x_j, multiply by the invertible Moore matrix (x_j^{2^i}); the result is the Moore matrix of f(x_j)+Y x_j. The Moore determinant is a nonzero constant times the product of all distinct nonzero binary linear forms in its columns: each divides by column dependence and total degree equals Q-1. Divide by the basis Moore determinant. Consequently the coefficient h_k of Y^(Q-1-k) in D is precisely the principal minor on the binary place-value support of k. This determinant identity holds without a choice of normal basis.

## 2. A chart with nonzero first pair minor

Affine-normalize the two fat slopes to 0,1. The derivative condition gives
P(Y)=Y^5+u Y^4+Y^3+v Y^2+w.
The coefficient h_1 is u, hence translating slopes by u makes the Dickson diagonal zero; the resulting coefficient of Y^2 in P is t=u+v. The leading series for D gives h_3=t.

We can always arrange t != 0. If t=0, choose a finite missing root b and change chart by Y -> 1/(Y+b), so b becomes vertical and the old vertical becomes a finite missing zero. In the new monic quintic, coefficients e1,e2,e3 of Y^4,Y^3,Y^2 are respectively P^[2](b)/P'(b), P^[3](b)/P'(b), P^[4](b)/P'(b), where P^[j] are Hasse derivatives (expand P(b+Z)). They are (b+v), 1, (b+u) divided by P'(b). Translation by e1 removes Y^4; the coefficient t_new=e3+e1*e2. Its numerator over P'(b)^2 equals (b+u)(b^4+b^2)+b+v. As v=u, this is (b+u)(b^4+b^2+1), with at most three distinct roots (the quartic is a square). There are five distinct eligible b and P'(b) is nonzero at all of them. Thus some new chart has t_new != 0. Affine normalization does not change this nonvanishing: translating then removing the new Y^4 coefficient gives the same centered quintic, and scaling multiplies t by the cube of the scale.

In the centered chart let d_j=a_j, e_j=a_{n-j}^{2^j} (1<=j<n). A pair minor gives d_1 e_1=t !=0. Extend scalars to an algebraic closure, choose eta^3=t^-1 and B=(eta d_1)^-1. Replace d_j by eta B^(2^j-1)d_j and e_j by eta^(2^j) B^(1-2^j)e_j. The local matrix entries transform by row multiplication by eta^(2^i) and diagonal similarity with factors B^(2^i); hence each minor of binary weight k is multiplied by eta^k. This is purely a local matrix identity over the extension; no claim that the scaled entries form a cyclic finite-field Dickson matrix is needed. It gives d_1=e_1=1 and normalized
P(Y)=Y^5+l Y^3+Y^2+zY+c,
P'=Y^4+lY^2+z=A^2,
where l is the square of the difference of the two fat slopes, hence l !=0.

Writing s=l+c and r=z+l*s, put d=r+s^2. The letter d here is a scalar, not the coefficient sequence d_j. We have d !=0: if alpha,beta are roots of A, then P(alpha)=alpha^2+c and P(beta)=beta^2+c; their product is z+l*c+c^2=d and both are nonzero.

The reversed slope product, through degree < Q-1, is the formal series
H(T)=(1+lT^2+zT^4)/(1+lT^2+T^3+zT^4+cT^5).
Thus h_0=1,h_1=h_2=0,h_3=1,h_4=0,h_5=s,h_7=r, with recurrence h_k=l*h_(k-2)+h_(k-3)+z*h_(k-4)+c*h_(k-5) for k>=5. In all subsequent algebra z=r+l*s,c=l+s,r=d+s^2.

## 3. Five-index constraints

Since n>=6, every principal minor on indices 0,...,4 has binary weight at most 31 < Q-1. Write a=d_2,b=e_2,v=d_3,w=e_3,x=d_4,y=e_4 (v,w now local coefficients). The relevant matrix is
```
0 1 a v x
1 0 1 a^2 v^2
b 1 0 1 a^4
w b^2 1 0 1
y w^2 b^4 1 0
```
Each minor on index set I equals h_(sum_{i in I} 2^i). Its determinant is an unsigned permutation sum in characteristic two.

Use the abbreviations G=h_9,H=h_11,K0=h_13,M=h_17,N=h_19,T0=h_21,R=h_25,F=v+w,J=x+y. Direct 2- and 3-index expansions give
ab=s, a+b=r, vw=G, a^2 w+b^2 v=H, aw+bv=K0,
xy=M, v^2 y+w^2 x=N, a^5 y+b^5 x=T0, vy+wx=R.
Therefore Fn:=H+r*K0=sF and Jn:=sN+Fn*R=sGJ.

The elementary two-pair identity is K0^2+r F K0+s F^2+r^2 G=0 (substitute K0=aF+rv, a^2+ra+s=0 and v^2+Fv+G=0). The analogous identity is R^2+FJR+GJ^2+F^2 M=0. The four-index determinant, by the nine derangements of four elements, gives
h_15=1+s^3+G+F+sr+(r^2+s)K0+rsF.
Also a^5=Ua+s*r^3 and b^5=Ub+s*r^3 for U=r^4+r^2*s+s^2, and F(ay+bx)=rR+K0 J. Consequently the following four explicit polynomials in l,s,d vanish. No division is used in their derivation:
```
C = K0^2*s + r*Fn*K0 + Fn^2 + r^2*G*s
D = (1+s^3+G+s*r+(r^2+s)*K0+h_15)*s + (1+r*s)*Fn
L = Fn*T0*s*G + U*(r*R*s^2*G+K0*Jn*s) + r^3*Fn*Jn*s
Q0 = R^2*s^2*G + Fn*Jn*R + Jn^2 + Fn^2*M*G.
```
In order these are the two-pair identity multiplied by s, the four-index equation multiplied by s, the expression F*T0=U(rR+K0J)+s*r^3 FJ multiplied by s^2 G, and the second two-pair identity multiplied by s^2 G.

## 4. Branch s != 0: exact ideal certificate and finite algebra

The three following polynomials belong to the ideal (C,D,L,Q0) over GF(2):
```
s^32+s^29+s^26+s^23+s^20+s^14+s^11+s^8+s^2
d*s^2+s^28+s^25+s^19+s^10+s^7+s^4
l*s^2+s^30+s^27+s^21+s^12
```
The accompanying generator uses tracked Buchberger reductions: each derived node records its exact polynomial as a sum of earlier nodes multiplied by explicit cofactors. An independent set-of-monomials XOR checker verifies the base formulas, all identities, and the three literal target polynomials. On the local SymPy 1.14.0 run, the pruned certificate has 376 nodes, 12,477 polynomial monomials and 5,865 cofactor monomials. Thus ideal membership does not rely on the trustworthiness of a Groebner solver or on equality of varieties.

Since s != 0, divide by s^2 to obtain P30(s)=0,
d=s^26+s^23+s^17+s^8+s^5+s^2,
l=s^28+s^25+s^19+s^10, with
P30(S)=S^30+S^27+S^24+S^21+S^18+S^12+S^9+S^6+1.
Work in B=GF(2)[S]/(P30), then in B[A]/(A^2+rA+S). Here S maps to s, A to a; the map to the hypothetical algebraic closure exists because the displayed relations hold. All quotient computations use ordinary bit-polynomial arithmetic, including extended Euclid with explicit unit checks, not irreducibility assumptions. In B, r,G,F=(H+rK0)/S are units. In the rank-two extension, b=A+r, v=(K0+AF)/r, w=v+F, J=(N+F R)/G, x=(R+vJ)/F, y=x+J. These equations recover all actual entries under the homomorphism.

Exact reduction gives J=0 and det of the displayed 5x5 matrix=0 in this quotient. But h_31 is a unit already in B. For reproducibility with integer bit-polynomial representation, r=75628832, G=18879040, F=262209, h_31=604113188, inverse(h_31)=306717826. The determinant is computed by all 120 permutations, reducing each product in the quotient. Its zero image contradicts the required h_31, whose image is nonzero.

## 5. Branch s=0

Now ab=0 and a+b=r=d !=0. Transpose the matrix if necessary to take a=r,b=0. The recurrence gives h_11=l^2*r+r^2, h_13=l^3*r+r. Hence w=l^3+1 and r*l=1 (use r^2*w=h_11, cancel nonzero r,l). Consequently G=h_9=lr+1=0. The four-index identity gives F=w, so v=0.

Now h_19=w^2 x, h_25=w x, h_21=r^5 y. With r=l^-1, the recurrence gives
h_19=l^5+l^-1+l^-4, h_25=l^8+l^5+l^-1,
h_21=l^6+l^3.
The relation w*h_25=h_19 yields l^15+l^6+1=0. The element w=l^3+1 is nonzero (otherwise l^15+l^6+1=1).

In GF(2)[L]/(L^15+L^6+1), with l=L, r=l^-1, w=l^3+1, the entries are forced to be x=h_25/w, y=l^5*h_21. Exact reduction gives x=y=2304 (bit polynomial L^11+L^8), and the determinant is zero, while h_31=2304 has inverse 8194. Thus the same contradiction follows under the quotient homomorphism. This ring need not be a field.

The two branches exhaust possibilities, proving nonexistence for every n>=6. QED.

## 6. Reproduction and review

Run from the dossier's sims directory: `python gen_twofat91.py /tmp/twofat91-cert.json`, `python verify_twofat91.py /tmp/twofat91-cert.json`, then `python quotient_twofat91.py`. The generator requires SymPy 1.14.0; the other two scripts use only Python's standard library. A reviewer should audit the chart change, normalizing local matrix and the h_k cutoff, derive the four polynomial identities, independently check the certificate membership, and verify both quotient homomorphisms. No ambient-dimension finite search is a proof premise. An independent finite-field diagnostic through rank nine also found examples at ranks four/five and no examples at six through nine; this diagnostic is not needed for the theorem. See Section 7 for the later independent A3 ACCEPT and kernel proof.

## 7. Ordinary Lean kernel verification of the full normalized obstruction

On 2026-12-06, Lean 4.36.0-rc2 checked [TwoFat91.noNormalizedTwoFatWindow](../sims/twofat-lean91/TwoFatFinal91.lean), in arbitrary characteristic-two fields. The formal hypothesis is the literal principal-minor law for every distinct subset of indices 0..4, with the exact leading recurrence and nonzero l,d. The checked proof extracts all eleven equations, derives the four polynomial constraints, replays all 376 tracked ideal identities, and proves both contradiction branches. All audited declarations use only propext, Classical.choice and Quot.sound; no sorry or native_decide. The geometry and normalization in Sections 1–2 remain analytic. The [build driver and generators](../sims/twofat-lean91/README.md) reproduce the modular kernel replay. A3's [independent review](two-fat-independent-agent3.md) supplies a separate, smaller invariant certificate and ACCEPT; second nonauthor review and scoped original-problem priority remain pending.

For the final determinant an additional useful scalar identity avoids reconstruction in the quadratic algebra. When x=y, put F=v+w, G=vw, K=aw+bv, r=a+b, s=ab. Write B(i,j)=a^i w^j+b^i v^j and C(i,j)=B(i,0)B(0,j)+B(i,j). B(0,0)=0, B(0,1)=F, B(1,0)=r, B(1,1)=K; the recurrences in i and j are B(i+2,j)=r B(i+1,j)+s B(i,j) and B(i,j+2)=F B(i,j+1)+G B(i,j). Pairing transposed determinant monomials yields exactly
```
s^2*x*B(5,0)+B(7,3)+s^4*B(2,1)+x*B(6,0)+s^2*B(3,0)+s^2*x*C(2,1)
+G*B(4,2)+G*B(4,1)+B(4,1)+B(4,0)+s*B(2,2)+x*B(3,0)+s*x*B(1,2)
+x^2*B(2,0)+G^2*B(1,1)+G*C(1,1)+B(1,2)+B(1,0)+x*B(0,3)+x*B(0,2)+x*B(0,1).
```
The identity is kernel checked in SymDet91.lean. Both branches force x=y; the scalar quotient recurrence gives the displayed determinant zero, whereas h31 is a unit. The ordinary kernel proof proves the required modular reductions by literal polynomial equalities of the form product = remainder + modulus*quotient, not by treating a quotient as a field.
