# Exclude multiplicity parity under one-direction APN switching

Agent 5 — 2026-12-05. Analytic partial for Mihaila–Thornburgh, [arXiv:2509.02280v3](https://arxiv.org/html/2509.02280v3), Open Problem 8.4: find an even-dimensional non-plateaued APN with an even exclude multiplicity, or prove none exists. The general problem remains open here.

## Theorem

Suppose n>=3, F:V→W is APN between n-dimensional binary spaces and all of its off-graph exclude multiplicities are odd. Fix c!=0 in W. Assume that for each a!=0 the derivative image D_a is either invariant under translation by c or has its translate by c equal to its complement in W. Then every APN G(x)=F(x)+c f(x), with f an arbitrary Boolean function, also has all off-graph exclude multiplicities odd.

In particular this holds when F is crooked (its derivative images are affine hyperplanes). Crooked functions are plateaued; source Proposition 4.14 proves odd excludes for plateaued APN in n>=3. Thus it holds for every quadratic APN base, without requiring the switched map to remain quadratic, crooked or plateaued. It does not cover arbitrary sequential changes of switch direction if an intermediate map loses the required slice property.

## Exact group algebra calculation

In the group algebra R=F2[V×W], write S for the indicator sum of graph points of F, D for the indicator of their unordered pair sums, and T for the subset of graph points with f(x)=1. For a group element g, write e_g for its basis monomial; identity 1=e_0. Put h=(0,c) and epsilon=1+e_h, so epsilon^2=0. The new graph is S'=S+epsilon T, and no old graph points collide with their shifts (h is not a pair sum). Set U=S+T, the unswitched subset. Each cross-pair contributes the old monomial plus its translate to the change in pair sums, while same-side pairs retain their sum. Since both sets are Sidon, their pair-sum indicators satisfy

    D'=D+epsilon T U.

For any Sidon set S of even size, the coefficient of S D at an off-set point is the parity of its number of unordered triple representations (three incidences per triple). At a set point it equals |S|-1 mod2: the pairs containing that point's companion contribute, and no triple of distinct set points sums to a set point by the Sidon property. Thus S D=J, the all-elements indicator, exactly when every off-set multiplicity is odd. Here S^2=0 and T^2=t 1 with t=|T| mod2. Expanding using epsilon^2=0 gives

    S'D' + S D = epsilon (T D + S T U)
                = epsilon (T D + t S).                   (1)

This identity holds for any Sidon-preserving translation switch with h!=0 outside D, not just graph switches.

## Why the parity defect vanishes in the theorem

For a fixed direction a!=0, APN identifies unordered pairs of inputs differing by a with their distinct derivative outputs in D_a. If D_a is c-periodic, for every pair of outputs d,d+c both present, APN of G forces the two original input-pair switching parities to agree: otherwise their new derivative outputs coincide. The derivative pairs partition V and the c-periodic pairs of outputs partition D_a. Summing these constraints gives sum_x f(x)=0, i.e. t=0.

There is at least one c-periodic direction. Take any triple witnessing the off-graph point (0,F(0)+c), which exists by its odd multiplicity. For one of its nonzero input directions a (all three inputs are distinct, none is zero since their input sum is zero), the other two inputs form a pair with direction a. Their derivative output differs from F(0)+F(a) by c. Both outputs lie in D_a, so D_a and D_a+c intersect and the hypothesis implies c-periodicity.

Now (1) becomes epsilon T D. For each fixed a, the value D(a,y)+D(a,y+c) is independent of y by hypothesis, and it is identically zero for a=0. Hence for every input x, the coefficient of epsilon T D at (x,y) is independent of y. At the point (x,G(x)) of the new graph, S'D' has coefficient 1 and S D=J has coefficient 1, so this defect equals zero. Its independence of y implies it is zero throughout the fiber, for all x. Consequently S'D'=J and every new exclude multiplicity is odd. QED.

## General exact binary linear test

Let S be any Sidon subset of even cardinality, indexed s_1,...,s_N, with S D=J. For h!=0 outside D define f_i=1 iff s_i is switched by h. Each original pair sum d in D has unique pair indices i,j. Two shifted pair sums can collide only if original sums differ by h, because each changes by either 0 or h. Thus S' is Sidon iff for every d,d+h both in D the two pair parities agree, i.e. f_i+f_j+f_k+f_l=0. These are homogeneous binary linear equations. If S is a graph, a vertical h always maintains a graph; for nonvertical h one needs a complementary n-dimensional graph projection avoiding the pair sums.

Let E_z be the row vector with i-entry 1_D(z+s_i), and let 1_N be the all-ones row. By (1), the parity defect at z is the dot product of f with

    E_z + E_(z+h) + (1_S(z)+1_S(z+h))*1_N.

It vanishes for every valid switch iff this row is in the span of the APN constraint rows for every z. A row outside the span gives a nullspace witness f via binary elimination. Unlike random sampling of switch functions, the test covers every switch mask in the specified direction. For a nonzero defect, the corresponding z cannot be a new graph point because S'D' and J coincide there. A finite counterexample must still exhibit a valid graph projection, and can be verified by direct pair and triple enumeration.

## Finite supporting evidence, not a universal proof

The exact test was run locally for all 2079 nonzero h outside D for the n=6 Gold cube and the non-plateaued Brinkmann–Leander–Edel–Pott representative (field polynomial X^6+X+1, primitive element 10=2^13; selected by direct APN check). No parity failures occurred. Switching-code dimensions (dim: number of h): Gold 12:2037, 13:42; BLEP 12:2077, 13:1, 16:1. The source formula is in Mihaila–Thornburgh §4.2 following Proposition 4.4. [Checker](../sims/check_switches.cpp).

Also, for the Dobbertin APN power, full normalized spectra for n=10 have only odd values: a=0 gives 165:682 and 181:341; a=1 gives 159:40,161:30,163:60,165:57,167:220,169:70,171:160,173:105,175:150,177:40,179:50,181:1,183:40. Homogeneity covers all nonzero first coordinates. n=20, a=1 and b=0,...,299 except graph b=1 all tested odd. [Checker](../sims/check_dobbertin_parity.cpp). This does not resolve the general even-dimensional parity question.
