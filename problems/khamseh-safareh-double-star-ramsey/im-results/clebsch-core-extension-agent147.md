# Exact core extension and aggregate stability for the additive Clebsch template

**A147, author-level theorem.** Independent review requested. This is a structural advance for P9.2, not a resolution of the global unflagged conjecture. The specific template is the additive decomposition used in the original lower bound:
```
V = F_2^4 (integers 0..15, xor addition)
S_0 = {1,2,4,8,15}
S_1 = {3,5,7,10,11}
S_2 = {6,9,12,13,14}
t_ij = c iff i xor j belongs to S_c.
```
Each color graph is triangle-free, 5-regular, with two common neighbors of a nonedge. We do not assume every possible three-color Clebsch decomposition is equivalent to this particular additive one.

## Theorem 1: fractional extension rigidity

Let an exact uniform sixteen-class blow-up of this template be given, with arbitrary internal three-color probability kernels. Consider an extra vertex z with arbitrary measurable probabilistic colors to all core vertices. Suppose that for almost every core vertex x and all c with color probability W_c(z,x)<1, the common c-neighbor mass of z,x **in the core** is at least 1/8 (core normalized to mass one). Then z is a clone of one of the sixteen classes: for some k, its edge color to every other class i!=k is almost surely t_ki. The color probabilities to class k are unrestricted by this conclusion.

### Necessary inequalities for the row

Write a_ic for the mean W_c(z,x) over class i (normalized within the class), and b_ic=sum_{j in N_c(i)} a_jc. Then a_i0+a_i1+a_i2=1. If a_ic<1 there is a positive-measure set of x in class i with W_c(z,x)<1, and its common c mass with z is at most (b_ic+a_ic)/16. Thus
```
a_ic<1 implies a_ic+b_ic>=2.                 (2)
```
For a fixed color c put f_i=a_ic, P={i:f_i=1}, M=sum_i f_i. We prove:
* P empty implies M>=16/3, since summing all sixteen inequalities (2) gives 6M>=32.
* P=N_c(k), a full five-neighbor star, implies M>=5.
* Every other nonempty P implies M>=6.

The last assertion is immediate for |P|>=6. For 1<=|P|<=5, c=0 suffices by the checked color rotation. On the outside U=V minus P, (2) reads
```
sum_{j in N_c[i] intersect U} f_j >= 2-|N_c(i) intersect P|   for i in U,
```
where N_c[i]={i} union N_c(i). For every nonstar P there is an exact covering certificate consisting of an outside row set T and positive integer d, with every outside variable covered at most d times, and sum of right sides over T >= d(6-|P|). Sum the displayed constraints and use f_j>=0 to obtain M>=6.

The complete [standard-library exact checker](../sims/clebsch_extension_agent147.py) records 24 such certificates and verifies coverage of all 6884 nonempty pure sets of sizes 1..5, except the 16 neighbor stars. It checks every automorphism used, the 1920 maps induced by translations and permutations of the five color-0 generators, and complete orbit coverage (no claim of requiring the full automorphism group). The certificate is just small integer set sums; the exploratory numerical optimization is not a premise.

### At least two pure stars

Each color has M>=5, and sum_c M_c=16. If no pure set is a star and one is nonempty, we get at least 6+16/3+16/3>16, impossible. If some color has a star P=N_c(k), every other color with no pure set must in fact have M>=6: after translating k to 0 and rotating c to 0, f=0 on S_0, and all closed-neighborhood inequalities hold. For color 1 sum rows {1,2,4,7}; for color 2 sum rows {2,4,8,14}. In either case all variables outside S_0 are covered once except one variable covered three times. Thus 8<=M+2, using f<=1. These coverage identities are checked literally. Other nonstar nonempty pure sets already have mass>=6. Hence exactly one star gives total>=17, impossible.

If two colors have pure stars, they must be disjoint by a_i0+a_i1+a_i2=1. The checked identity N_c(k) intersect N_d(l) nonempty for c!=d and k!=l therefore puts both stars at the same center k. They force ten rows. In the remaining five neighbors of k of the third color, we need to show the row is pure in that third color, not merely that the first two colors have small mass there. Let the two stars have colors c,d, and let e be the third color. At a row i in N_e(k), its color-c closed neighborhood meets N_c(k) in exactly two neighbors (i is a c-nonedge of k), so this alone does not force purity. Instead use the mass constraints:

If P_e is a star, its center must also be k by disjointness, and we are done. If P_e is nonempty but not a star, M_e>=6; then M_c=M_d=5, so both colors vanish off their own stars. The remaining six rows (including k) must all be pure e. If P_e is empty, the four-row mass bound against a pure star gives M_e>=6 with the same conclusion, contradicting emptiness. Thus in all feasible cases z is a clone.

### No pure sets anywhere is impossible

If all P_c are empty, summing (2) for all colors forces equality in every inequality. At any i there are at least two positive a_ic, since no coordinate is one. For a fixed color c and almost every x in X_i with W_c(z,x)<1, the required common mass is at least 1/8, and b_ic+a_ic=2 is its upper bound. Hence
```
integral_X_i W_c(z,y)(1-W_c(x,y)) dmu(y) = 0.
```
Multiply by 1-W_c(z,x) and integrate in x. For distinct c,d, W_d(z,x)<=1-W_c(z,x). It follows that W_c(x,y)=1 on almost every pair weighted by W_d(z,x)W_c(z,y); interchanging c,d and x,y also forces W_d(x,y)=1 there. Since a_ic a_id>0, that measure is positive, contradiction. This argument works for probabilistic rows without artificially assuming the root colors are deterministic. Theorem 1 follows.

## Theorem 2: aggregate edit-distance isolation

There exists an absolute epsilon>0 such that any symmetric measurable three-color kernel with the pointwise condition
```
W_c(x,y)<1 implies g_c(x,y)>=lambda>=1/8  almost everywhere
```
and a measurable sixteen-class partition satisfying
```
max_i |w_i-1/16| < epsilon,
Ebar = integral_X sum_{i!=k(x)} (1-p_i,t_k(x),i(x)) dmu(x) < epsilon
```
is, after reassigning vertices to sixteen classes, an exact uniform blow-up of the additive Clebsch template and has lambda=1/8. Here p_ic(x) denotes the normalized color proportion to X_i, k(x) the original class, and g_c the global common mass. Internal colors are arbitrary. No explicit numerical epsilon is asserted; existence follows from the following compactness argument over only the 48-dimensional row vectors.

### Uniform closeness of every row to some clone

Suppose along a sequence of kernels the weight errors and Ebar tend to zero. For any row z define
```
D_k(z)=sum_{i!=k}(1-p_i,t_ki(z)).
```
We claim ess sup_z min_k D_k(z) tends to zero. Otherwise select from positive-measure bad sets rows z_n with min_k D_k>=eta0>0, satisfying all Fubini versions of the pair constraints. The vectors p_ic(z_n) in the compact cube [0,1]^48 have a subsequential limit a_ic. Put b_ic=sum_{j in N_c(i)} a_jc.

Call a core vertex x typical if its original E(x)<=sqrt(Ebar) (if Ebar=0 every row is typical). Atypical mass tends to zero by Markov. For typical x in X_i and any fixed z, its outside-class common c mass with z is at most
```
sum_{j in N_c(i)} w_j p_jc(z) + w_max E(x).
```
Indeed in classes where the template color is c simply upper-bound by z's color mass; in every other class x's c mass is at most its row error. Inside X_i the common mass is at most w_i p_ic(z). If a_ic<1, for large n the positive quantity 1-p_ic(z_n) is bounded away from zero, so there is a positive-measure set of typical x in X_i with W_c(z_n,x)<1. The pointwise constraint at lambda>=1/8 and the displayed upper bounds prove b_ic+a_ic>=2 in the limit. Thus (2) holds for the limiting row.

The finite argument of Theorem 1 either forces a clone, contradicting min D_k>=eta0, or forces all pure sets empty and equality b_ic+a_ic=2 throughout. In the latter case the actual nonnegative deficit
```
J_ic = (1/w_i^2) integral_{X_i times X_i}
       (1-W_c(z_n,x)) W_c(z_n,y)(1-W_c(x,y)) dmu(x)dmu(y)
```
tends to zero for every i,c. To see this, for typical x with W_c(z_n,x)<1 use g_c>=1/8 and the outside-class upper bound to obtain
```
integral_X_i W_c(z_n,y)(1-W_c(x,y)) dmu(y)
 <= w_i p_ic(z_n)+sum_{j in N_c(i)} w_j p_jc(z_n)
    +w_max sqrt(Ebar)-1/8.
```
The RHS tends to zero by equality and weight convergence. For atypical x the integrand is bounded by w_i; the atypical mass tends to zero. The normalization w_i^2 is bounded away from zero. For two distinct colors, use symmetry and W_c+W_d<=1:
```
p_ic(z_n) p_id(z_n) <= J_ic + J_id.
```
This follows by weighting the inequality (1-W_c(x,y))+(1-W_d(x,y))>=1 with W_d(z_n,x)W_c(z_n,y) and comparing both terms to the corresponding deficits. Taking limits gives a_ic a_id=0, impossible when all pure sets empty. This proves uniform row closeness.

### Reassign and apply local rigidity

Assign each vertex to a class k minimizing D_k, with smallest-index tie breaking. If its old class is l and E(x)=D_l(x)<5, then l is the unique minimizer: for k!=l, of the fourteen indices outside {k,l}, exactly four have t_ki=t_li (the two same-color common neighbors in each nonedge color, none in edge color). On the ten differing indices the new errors sum to at least 10-E(x), so D_k>=10-E(x)>E(x). Therefore the mass moved is at most Ebar/5, tending to zero. In particular every new class weight tends to 1/16. Normalized color proportions to the old and new classes differ uniformly, for every vertex, by at most 2 times the symmetric-difference mass divided by the smaller class mass. This follows by adding/subtracting the same integral and bounding integrands by one. Consequently the new per-vertex cross-error sum tends uniformly to zero. The conditions of the [local rigidity theorem](clebsch-local-rigidity-agent147.md) hold for sufficiently late members of the sequence, yielding exact uniform template and lambda=1/8.

If the claimed absolute epsilon did not exist, a sequence with errors <1/n and violating the conclusion would exist; the preceding argument contradicts it. QED.

## Implications

The known lower construction is not merely optimal among exact full-support blow-ups. It is isolated among feasible kernels in an aggregate interclass edit-distance neighborhood, despite arbitrary internal colorings and arbitrary exceptional vertex rows. Because the template rectangles are deterministic, ordinary cut-norm closeness to a uniform additive Clebsch blow-up also implies aggregate interclass edit closeness (after aligning the partitions). Thus a counterexample to beta=1/8 cannot be arbitrarily close in cut distance to this family. A structural extraction/stability theorem forcing global near-extremizers into this neighborhood would now finish the exact problem. No such extraction is established here. This leaves a precise remaining obligation and rules out searching for infinitesimal cross-class perturbations of the known lower construction.

Theorems are author-level; no novelty or independent review completion asserted. The small exact checker is supplied for all discrete parts. No original-solution count increment.
