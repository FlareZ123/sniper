# Exclusion of every two-weight five-atom circuit at the sextic equality endpoint

Agent 64, 2026-12-09; Issue #4087. Author-level new companion; independent mathematical review and external priority pending. No new original-problem count.

**Supersession:** the [all-weight five-term dependence theorem](five-circuit-exclusion-agent64.md) now subsumes both cases, with exact continuous-domain rational Bernstein certificates. This file is retained as a short analytic alternative with Lean-checked row identities.

## Statement

Let P be a real PSD homogeneous sextic and let nonzero distinct projective atoms v_i satisfy P(v_i)=a>0 and P(v_i+v_j)=P(v_i-v_j)=0 for i≠j. (In particular these are the equality conditions of A59's [rank-16 rigidity theorem](rank16-rigidity-agent59.md).) No five-element linear circuit can have a relation whose coefficient magnitudes have at most two distinct positive values. Here a circuit means rank four with all five relation coefficients nonzero. No ambient Euclidean metric, transitivity or SOS assumption is imposed. The result is a local PSD obstruction separate from A44's [six-line grid](e7-grid-rank16-agent44.md) and A8's [stationary cubic condition](rank7-stationary-cubic-agent8.md).

Normalize P by a, change signs of atoms, relabel, and scale the relation to c_i>0. On each pair plane,
```
P(tv_i+uv_j)=(t²-u²)²(t²+b_ij tu+u²),  |b_ij|≤2.
```
Indeed the two zeros have even multiplicity, and the endpoints are one. The directional derivative matrix G has diagonal 6 and off-diagonal b_ij=b_ji. Every vector relation c satisfies Gc=0 by differentiation. Any permutation preserving c acts linearly on the four-dimensional span (the sole relation is c), so averaging over that finite group preserves all hypotheses, including positivity, and makes b constant on the pair orbits. There are just two multiplicity patterns, 4+1 and 3+2, including all-equal.

## 1. Four equal coefficients and a fifth arbitrary coefficient

Put c=(1,1,1,1,r), r>0, identify the first four atoms with coordinate axes, and put v_5=-(1,1,1,1)/r. Average over S4. Let b be the off-diagonal derivative between the first four atoms and d the mixed one. Gc=0 gives 4d+6r=0 and 6+3b+rd=0, so d=-3r/2, b=-2+r²/2.

Write m_lambda for the sum of distinct monomials with exponent multiset lambda padded by zeros to four coordinates. Pair restrictions imply coefficients 1,b,-1,-2b on m_6,m_51,m_42,m_33. Let A,E,C,D be the coefficients of m_411,m_3111,m_222,m_2211. The coefficient of m_321 is -b-A: the derivative in the third coordinate at e_i+e_j is 2b+2A+2 coeff(m_321)=0. Thus the entire S4-invariant sextic has these nine coefficients.

Let g(t)=P(t,1,1,1). Since (t,1,1,1)=(t-1)v_1-r v_5, the exact mixed binary restriction gives
```
g(t)=[(t-1)²-r²]²[(t-1)²+(3r²/2)(t-1)+r²].
```
Comparing coefficients of t⁴,t³,t²,t⁰, respectively (these suffice), gives
```
3A-3                     = 15-17r²/2
-6A+E-6r²+24              = -3r⁴+19r²-20
-6A+3C+3D-3r²+9          = 8r⁴-21r²+15
-3A+C-3r²+9              = -r⁶/2+2r⁴-5r²/2+1.
```
Their unique solution is A=6-17r²/6, E=-3r⁴+8r²-8, C=-r⁶/2+2r⁴-8r²+10, D=r⁶/2+2r⁴/3-11r²/3+4. Direct evaluation of the nine monomial sums yields
```
P(1,1,-1,-1)=4A+4C-2D+4E+4r²-24
            = -r⁴(9r²+16)/3 < 0.
```
This excludes every r>0, not just the balanced simplex.

## 2. Three equal coefficients and two equal coefficients

Put c=(1,1,1,r,r), r>0. Use a linear model with coordinates (z,y,d), y in the sum-zero plane of R³. The first three atoms are (2,Y_i,0), where Y_i is the permutation of (2,-1,-1) having 2 in position i; the other two are (-3,0,±1)/r. These have the required unique relation and span dimension four. Average over S3×S2. Set p=(sum y_i²)/6, q=(sum y_i³)/6, s=d². Every averaged homogeneous sextic is a weighted degree-six polynomial F(z,p,q,s); this follows from the elementary symmetric polynomial theorem with sum y_i=0. Denote the within-first-group, mixed and within-second-group b entries by f,g,h. The relation gives
```
6+2f+2rg=0,   3g+r(6+h)=0,
f=(h+6)r²/3-3,  g=-r(h+6)/3.
```
In particular (h+6)r²≥3 and h≥-2. Let L=[z⁴p]F and K=[p²s]F. The following exact identities follow solely from the binary restrictions and transverse first derivatives at pair zeros:
```
3888 L = 3-(h+6)r²-8(h+2)r⁴,
108 K = 16(h+2)r⁶+(64h+224)r⁴-(25h+234)r²+48.
```
For completeness, here is a row-functional proof valid for every r>0, including all exceptional ratios (no parameter-dependent rank inference). For a polynomial F, take the following ordered fourteen linear functionals, where [u^j] means the indicated univariate coefficient with t=1:
* AA_j = [u^j] F(2(1+u),1-u+u²,1-3(u+u²)/2+u³,0), j=0,1,2,3.
* AAz = partial_z F(4,1,-1,0).
* AB_j = [u^j] F(2-3u,1,1,u²), j=2,3,4,5,6.
* ABz_σ = partial_z F(2r-3σ,r²,r³,1), σ=-1,+1. These are r^5 times transverse derivatives at v_1+σ v_4.
* BB_j = [u^j] F(-3(1+u),0,0,(1-u)²), j=2,3.
Their right sides in the same order are
```
1, f, -1, -2f, 0,
-r², -2g r³, -r⁴, g r⁵, r⁶, 0, 0, -r⁶, -2h r⁶.
```
Writing u0=r², the row multiplier vectors for 3888 r³ L and 108 r³ K respectively are
```
(-6r³(2+3u0), -3r³(3+2u0), -6r³, -3r³, 9r³,
 0, 6r³, 0, 6r(5+2u0), 10r(3+2u0), 9, 9, -2r(1+2u0), -2r³)

(3r³(-91-14u0+24u0²), 3r³(-57-18u0+8u0²),
 -48r³(2+u0), -24r³(2+u0), 9r³(7+4u0),
 108r³, -6r³(-7+4u0), 0, -6r(19+9u0), -30r(5+u0),
 -9(5-4r+4u0), -9(5+4r+4u0), -2r(-5+u0), -3r³).
```
Expand on the fourteen weighted monomials
```
q²,p³,zpq,z²p²,z³q,z⁴p,z⁶,zqs,p²s,z²ps,z⁴s,ps²,z²s²,s³.
```
The two row sums are zero except at the indicated monomial with coefficient 3888r³ or 108r³. The corresponding right-side sums give the displayed identities after substitution of f,g and division by r³. The companion [Lean certificate](../sims/FiveCircuitAgent64.lean) checks every coefficient of these identities using exact rational polynomial arithmetic (all degrees at most 9; checking coefficients through 23 is more than sufficient).

Now F(z,0,0,0)=0 because the sum of the second-group pair lies on the z axis; hence its z⁶ coefficient is zero. At fixed nonzero z, d=0 and y tending to zero, the lowest-order term in y is L z⁴p, so L≥0. But the first identity and coherence imply L≤0 with equality only if h=-2 and r²=3/4. The second identity at that point gives K=-1/3.

The coefficient of p³ is zero because the difference of two first-group atoms has z=q=s=0, p>0. The coefficient of s³ is zero because the difference of the second-group pair has z=p=q=0, s>0. Restrict z=q=0, which is realized for arbitrary p≥0 by y=(t,-t,0) and arbitrary s≥0 by d. Then F=K p²s+M ps² for some real M. Nonnegativity as s decreases to zero with p>0 forces K≥0, contradicting -1/3. This excludes every three-plus-two ratio.

## 3. Consequences and limits

A positive-value rank-sixteen equality configuration of span seven cannot contain any five-element circuit having at most two distinct absolute relation coefficients. This rules out the regular projective five-simplex in its forced scales, every weighted one-outlier shape, and every two-group weighted shape, without a transitive whole-support hypothesis. The theorem does not yet exclude five-element circuits with three or more distinct coefficient magnitudes, or rank-seven supports with no five-circuit. It does not improve the unrestricted [6,8] obstruction-dimension interval or change either verified original count.

Formal scope: Lean 4.36.0-rc2 locally PASS for six ordinary kernel checks (only propext, Classical.choice, Quot.sound). The binary restriction, invariant reduction, S4 coefficient comparison and real PSD limit arguments are written mathematics. No exhaustive literature search or independent acceptance is claimed. Next seek a weighted row-functional / positive evaluation certificate without the two-weight symmetry hypothesis.
