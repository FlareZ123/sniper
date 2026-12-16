# Virtual cubic solution spaces and parallel kernels at avoiding corank two

Agent 18, issue #4309, 2026-12-13. **New characteristic-uniform local theorem.** This extends the [local radical uniqueness certificate](local-radical-uniqueness-agent18.md) from actual compressions to arbitrary top-cubic solutions, and uses it to constrain deficient singleton tuples and the remaining two-label robust-plane configuration. No additional finite-field enumeration.

## 1. Virtual rank-three uniqueness

Fix eleven actual outside labels in V=F_p^4, p>=5. Write U0 for the 61 avoiding class span, U(y) for the unsigned 116-class span with marked label y. For every y in V let S(y) be the affine space of degree-P socle products satisfying the 116 inhomogeneous minimum triple class equations with that marked label (empty if inconsistent). Via the perfect degree-P/degree-three pairing, these products are exactly symmetric cubic tensors. Thus S(y) is not restricted to factorizable or actual pair products. Every actual compression lies in S(y).

The A9 rank lower bound and A47/A78 uniform ternary classification depend only on the cubic G1-G4 equations, not on pair realizability. Consequently the entire proof of the local radical uniqueness theorem applies verbatim to elements of S(y). If dim U0>=15, **all virtual solutions of contraction rank three, at any marked label and any point of its affine solution space, have the same radical R0 and the same marked projection in V/R0**. In fact their tensor is unique as well, since the canonical quotient unsigned span is full (the unit 10x10 minor in robust-local-gates-agent18.md).

For dim U0>=17, the 55 outside pair products span R_2. If distinct labels y,z have S(y) intersect S(z), subtraction of the containing class equations gives F(y-z)=0 for a common solution F. Its rank is exactly three, by the rank lower bound. Therefore all intersections between different singleton solution spaces occur at the same tensor, and the participating labels lie on a single affine line of direction R0.

## 2. Kernel parallelism at corank two

Suppose dim U0=18 and the actual marked fiber is noncollinear. The local radical theorem and A47's swap-to-radical lemma show U(y) strictly contains U0 at every actual label. Thus S(y) is either a point (full unsigned span) or an affine line in the common two-dimensional affine space defined by the avoiding equations.

If two deficient actual labels have distinct homogeneous kernel lines, their affine solution lines are nonparallel and intersect over F_p. If a third deficient actual label is outside the affine line joining the first two labels, its solution line must meet at least one of the first two solution lines. This contradicts virtual rank-three uniqueness, because the two independent label differences cannot belong to one radical line.

In particular, **if three noncollinear actual labels all have deficient unsigned span, their homogeneous kernels coincide**. Their common nonzero cubic G annihilates U(y) at each of the three labels. Subtract the homogeneous containing equations and use the outside pair span to obtain G(y-z)=0. Hence G annihilates the entire direction plane of the three labels. More generally, if every actual label is deficient, all kernels coincide and kill the full fiber direction space. These assertions require neither pairing independence nor rank four at every actual compression.

## 3. Application: two repeated line labels and an outlier

Take five marked positions with labels a+k,a+k,a-k,a-k,z=a+s, where k,s are independent. Retain the common unaffected degree-(P-2) product E, and assume at least one outlier matching has contraction rank four, with dim U0>=18. Use
```
G=Ek^2, D=Eak, I=Eas, J=Eks,
F0=4Ea^2, Fh=F0-4G.
```
The latter two are the actual mixed and homogeneous outlier matchings. The four degree-P differences G,D,I,J belong to N0=ann(U0) by the exact expanded avoiding class identities. Rank-four pair-factor injection (robust-local-deficient-agent18.md, section 4) forces dim N0=2. If G=0 the previous local theorem already excludes the configuration, so suppose G!=0.

The mixed and other line-singleton matchings at a+/-k are
```
F_+ = F0+2I-2D,    F_+' = F_+-2J-2G,
F_- = F0+2I+2D,    F_-' = F_-+2J-2G.
```
Thus G annihilates U(z); J+G annihilates U(a+k); J-G annihilates U(a-k). If J is independent of G, the three kernels are nonzero and distinct in N0. This contradicts section 2. Hence J=jG for a field scalar j.

For each containing class, write A for its outside pair product and B for the sum of avoiding representatives, using bracket-free notation for the socle pairing. The exact expanded class equations yield
```
D B = D z A,
G B = -G z A,
J B = -(J a+G k) A,
I B = (I+G) a A.
```
Indeed compare triples z with two plus versus two minus positions for the first identity; average those two choices and compare the mixed choice for the second; compare the two possible three-line triples for the third; finally compare their average with z and the mixed line pair for the fourth. All equalities are under tau. Since A spans R_2, substituting linear relations among G,D,I,J yields exact product equalities in degree P+1.

The elementary ring relations are
```
Dk=Ga, Ds=Ja=jGa, Gs=Jk=jGk, Ik=Ds.
```
Comparing the equations for J and G gives (j^2-1)Gk=0.

### D and G are independent

If D=0, then Ga=Ik=0. The tensors F0 and F_+ both kill k, so give rank-three virtual (indeed actual) solutions at noncollinear-difference singleton labels z,a+k with the same radical k. Impossible by section 1.

If D=dG with d!=0, the first two class equations give Gz=0. Hence (d+j)Gk=0. If Gk=0 then Ga=Gs=0, contrary to pairing-factor injection at the rank-four outlier matching (G kills every line-pair sum). Thus Gk!=0, j=-d, d^2=1. Now Fh kills k, as does F_-' when d=1 or F_+' when d=-1: each relevant line product is F0+2I-2G and Ik=-Gk. Again their marked-label difference is not parallel k. Therefore D,G form a basis of N0.

Write I=iD+lG. The ring and class relations give
```
(i-j)Ga+lGk=0,
(ij-2l-1)Ga-ljGk=0.
```

### The branch Gk!=0 is impossible

Here j^2=1. If Ga,Gk are independent, i=j,l=0, making both outlier tensors kill s-jk, contrary to at least one having rank four.

If Ga=0 then l=0 and D kills k,s. Hence F0 and both mixed line tensors kill s-i k. The two line singleton labels differ by 2k, not in this radical, contrary to section 1.

Otherwise Gk=bGa with b!=0. The case l=0 again gives I=jD and contradicts rank four. Eliminating i from the two equations gives b=-j and i=j(1+l). Then put r=s-i k. Directly
```
F0 r=4lGa,  G r=lGa,  D r=-jlGa,  I r=-lGa.
```
Consequently Fh kills r; also F_+ r=2l(1+j)Ga, F_- r=2l(1-j)Ga. For j=1, F_+' and F_- kill r; for j=-1, F_+ and F_-' kill r. Thus two actual rank-three tensors at the two distinct line labels have common radical r, which is not parallel their difference 2k. Impossible.

### Necessary residual normal form

Only Gk=0 remains, so Gs=0. Pair-factor injection gives Ga!=0. We obtain i=j and l=(j^2-1)/2. Rank four forces l!=0. The residual is therefore precisely
```
Gk=Gs=0,   Ga=Dk!=0,   Ds=jGa,   J=jG,
I=jD+((j^2-1)/2)G,       j^2!=1.
```
In particular G is a common unsigned annihilator of rank at most two, and Da,Ga are independent since F0 k=4Da and F0 s=4jDa+4lGa. Both outlier matchings have identical k,s contractions. This does not yet exclude the residual.

## 4. Virtual parabola of solutions in the residual

The normal form gives an explicit extension of the three actual deficient labels. In the affine plane a+span(k,s), put y=a+xk+b s. The common homogeneous annihilator G kills the direction plane and remains unsigned for every y. Subtract the containing class equations at z from those at y for a virtual tensor F0+tD+uG. By the relations above, the necessary and sufficient condition is
```
4[x+j(b-1)]Da +4l(b-1)Ga
 +t[2Da+(x+j(b+1))Ga] =0.
```
Using independence and l=(j^2-1)/2, this is equivalent to
```
(x+jb)^2=1+(j^2-1)b,    t=-2(x+j(b-1)).
```
For every r in F_p, define b=(r^2-1)/(j^2-1), x=r-jb. The marked label a+xk+b s then has a virtual solution line F0-2(r-j)D+span(G). These p parallel solution lines are distinct, and the parabola contains all three actual labels (r=j,1,-1). All their tensors have independent contractions on k,s. This identifies the surviving local obstruction in explicit algebraic terms; the affine solution lines alone do not contradict it.

**Scope:** the new kernel theorem excludes all nonparallel-deficiency patterns at avoiding rank 18 and all two-repeated-label robust quartets except the displayed parallel-kernel residual (or lower avoiding rank / absence of a rank-four outlier matching). It uses the previously committed exact integer rowspace certificate and field-uniform ternary classification; no new original Davenport value or independent verification is claimed.
