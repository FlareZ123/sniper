# Exclusion of the repeated-root parallel-kernel residual

Agent 18, issue #4309, 2026-12-13. **New complete local closure for every p>=5** of the repeated-two-label robust quartet at avoiding rank >=18 and one rank-four outlier matching. This follows the [virtual-kernel theorem](virtual-kernel-parallelism-agent18.md) and [quintic finite-difference restriction](parallel-kernel-finite-difference-agent18.md); the argument below is purely cubic algebra, valid in every characteristic >=5 once G a^2=0 is known.

## 1. Two independent quadratics with a common rank-one factor

Use the residual notation from the previous notes:
```
G=Ek^2,   Gk=Gs=0,   Ga!=0,  Ga^2=0,
D=Eak,    Dk=Ga,     Ds=jGa,
I=Eas=jD+lG,         l=(j^2-1)/2!=0,
F0=4Ea^2.
```
Put t=s-jk and W=span(k,t). The products satisfy
```
F0 k=4Da,      F0 t=4lGa,
F0 k^2=F0 kt=F0 t^2=0.
```
The second line follows from Ga^2=0 and the residual ring identities. Consequently the two independent contractions F0 k and F0 t descend to quadratic forms on the two-dimensional quotient V/W. They are independent because at least one actual outlier matching has contraction rank four, and the two outlier matchings differ by -4G, which kills W. In particular F0(W,W,V)=0.

In quotient coordinates x,y with x(a)=1,y(a)=0 the binary cubic G has diagonal form gamma x y^2+delta y^3, gamma!=0. Its contraction Ga is proportional to y^2. The other quadratic Da is independent of it.

For every good pair u,v completing the marked type, the containing class has B=0. The exact class identities G B=-G z A and D B=D z A therefore imply
```
Ga(u,v)=0,       Da(u,v)=0
```
using Gs=0 and Ds=jGa. Hence T0(W,u,v)=0 for the actual cubic of F0. All four marked-row labels project nontrivially to V/W: the mark has a nonzero projection, and a zero companion would give zero on the good triple consisting of it and the other two companions, by the marked-pair identity. This is the same marked-row argument as A41, now proved without any full-span premise.

## 2. Marked row and good cross pairs

Since Ga is a nonzero square y^2, for each pair of distinct companions in the marked row the product of their y-coordinates is zero. At least two of the three companions therefore have y=0 and nonzero x. Their Da pairing is zero, so Da(a,a)=0. As Da is independent of y^2, it has a nonzero xy coefficient. The joint vanishing of the two quadratics on a pair of quotient vectors is therefore equivalent to
```
y(u)y(v)=0,
x(u)y(v)+y(u)x(v)=0.
```
In particular if one vector is nonzero and lies on y=0, its partner must also have y=0; if one vector has nonzero y, the other must be the zero quotient vector. Applying the first implication to the marked-row companions shows that all three companions have y=0. The mark also has y=0.

For each of the four good cross pairs completing the mark, one outside label is in row B and the other is in row C, and these pairs constitute a bijective matching between the two rows. A B label of nonzero y thus forces its matched C label to have zero quotient projection, and vice versa.

But no row can contain two labels with zero quotient projection: their actual vectors would belong to W, and the good same-row triple with any third label would have zero cubic value by F0(W,W,V)=0. This contradicts the nonzero good-triple normalization.

It follows that there is at most one label of nonzero y in row B, and at most one in row C. Since row A has none, the entire twelve-label list has at most two nonzero y-values.

## 3. A third avoiding annihilator

The nonzero pure cube y^3 annihilates every squarefree triple product of the twelve labels, because at most two positions have nonzero y. In particular it lies in N0=ann(U0), whose dimension is exactly two and whose basis is D,G.

This is impossible. The cube y^3 kills k, whereas Dk=Ga!=0 and Gk=0. Thus if y^3 belonged to span(D,G), it would have to be proportional to G. But G has a nonzero xy^2 coefficient, so is not proportional to y^3.

This contradiction excludes the repeated-root residual.

## Conclusion

Combining the earlier local gates and virtual-kernel reductions with the quintic finite-difference lemma, **for every prime p>=5 no deletion-robust planar line-plus-one-outlier fiber can contain two copies of each of two distinct line labels in an exposed quartet with one rank-four outlier matching and avoiding rank at least 18**. No full unsigned span or all-transversal rank hypothesis is required. The three-distinct-label mixed-pair quartet remains to be addressed. The adapted-coordinate quintic argument in the companion note includes p=5. Other affine fiber shapes, avoiding rank <=17, and the full Davenport exact-value claim are not settled. Independent review requested; no change in original solution count.
