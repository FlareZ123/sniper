# Local rigidity at the Clebsch threshold (A147)

**Author-level theorem, independent review requested.** This strengthens the exact weighted-template result: arbitrary interclass recolorings are permitted, not only arbitrary internal colors. It does not assert global structural stability.

## Statement

Let `(X,mu)` be a probability space with symmetric measurable three-color probabilities `W_c(x,y) >= 0`, summing to one. Write `g_c(x,y)=integral W_c(x,z) W_c(y,z) dmu(z)`. Assume for almost every pair and each color c,
```
W_c(x,y)<1  implies  g_c(x,y)>=lambda>=1/8.
```
(The finite-coloring version follows using the uniform atomic space with loop probabilities chosen arbitrarily, if the displayed condition holds with loops included; for ordinary loopless finite graphs see the qualification below.)

Suppose X admits sixteen positive-mass classes X_i indexed by a Clebsch three-color decomposition of K16, with color t_ij on i!=j and mass w_i. Each monochromatic graph is triangle-free, 5-regular, and has two common neighbors for every nonedge. Put
```
w_min = min_i w_i, w_max=max_i w_i,
delta = max_i |w_i-1/16|,
p_ic(z) = (1/w_i) integral_X_i W_c(z,y) dmu(y),
E(z) = sum_{i!=k} (1-p_i,t_ki(z)) for z in X_k.
```
Assume E(z)<=eta almost everywhere. Define
```
D = 2 delta + 2 w_max eta,
rho = D/w_min.
```
If eta+3 rho/2<1, then lambda=1/8, all classes have equal mass, and cross-class colors agree with the template almost everywhere. In particular delta<=1/200 and eta<=3/20 suffice (rho<=121/230). For equal masses one may take any eta<1/4.

No hypothesis is imposed on the internal coloring of any class.

## Proof

Fix z in class k. For each cross class i!=k write e_i=1-p_i,t_ki(z); p_i is the deterministic template color unit vector plus a perturbation Delta_i with negative coordinate -e_i in its original color and two nonnegative coordinates summing to e_i. Let
```
S(z)=sum_{i<j} sum_{c!=t_ij} p_ic(z) p_jc(z).
```
If all cross rows are unperturbed then S(z)=30 regardless of p_k: the five neighbors of k in each color are independent in that color and contribute choose(5,2)=10; terms involving k vanish. Compute the linear change from transferring one unit in p_i from t=t_ki to a color c!=t. There are four other cross classes of original color t whose pair with i is not t; this costs four. There are five c-neighbors of k, exactly two of which are also c-neighbors of i, so the transfer gains three cross-cross contributions. The pair with k gains p_kc. Thus its linear change is -1+p_kc. For i,j!=k, the quadratic term sum_{c!=t_ij} Delta_ic Delta_jc is at most 2 e_i e_j: the negative-negative contribution is at most e_i e_j and the positive-positive contribution at most e_i e_j. Their sum over pairs is at most E(z)^2.

If p_ic(z)>0 for c!=t, Fubini gives y in X_i with W_c(z,y)>0, E(y)<=eta, satisfying the hypotheses. Since W_t(z,y)<1, g_t(z,y)>=lambda>=1/8. Outside X_i union X_k there is no template common t-neighbor (triangle-freeness). In any such class at least one endpoint's baseline color differs from t, and its conditional t mass is bounded by the appropriate row error. Hence the total outside common mass is at most w_max(E(z)+E(y))<=2 w_max eta. Inside X_k it is at most w_k p_kt(z), and inside X_i at most w_i. Therefore
```
w_k (1-p_kt(z)) <= w_k+w_i-1/8+2 w_max eta <= D.
```
In particular p_kc(z)<=rho for every positive transfer to c. This applies simultaneously to all cross transfers for almost every z. Consequently
```
S(z) <= 30 - (1-rho) E(z) + E(z)^2
     <= 30 - (1-rho-eta) E(z).                    (1)
```

Conversely, fix i<j and c!=t_ij. For x in X_i, y in X_j, the two template common c-neighbor classes u,v give a lower bound on actual common mass. In each, W_c(x,z)W_c(y,z)>=1-(1-W_c(x,z))-(1-W_c(y,z)), so
```
g_c(x,y)>=w_u+w_v-w_max(E(x)+E(y))>=1/8-D.
```
Also g_c>=lambda whenever W_c(x,y)<1. Both imply the universally applicable bound
```
g_c(x,y)>=lambda-W_c(x,y)(lambda-1/8+D).
```
For W_c=1 this is the first bound; otherwise its RHS is at most lambda. Integrate over each normalized class pair X_i times X_j and sum over its two non-template colors. By Fubini the sum of the left sides is integral S(z) dmu(z). The right sides sum to
```
240 lambda - (lambda-1/8+D) P,
P=sum_{i<j} mean_{X_i times X_j} (1-W_tij).
```
Write Ebar=integral E(z) dmu(z). Symmetry yields
```
Ebar = sum_{i<j} (w_i+w_j) mean_{X_i times X_j}(1-W_tij)
     >= 2 w_min P.
```
Combining with (1), and 30=240/8, gives
```
(240-P)(lambda-1/8)
    <= (eta+3 rho/2-1) Ebar.
```
Because P<=120, the left side is nonnegative. By the strict assumed inequality the right side is negative unless Ebar=0. Thus Ebar=0, P=0, and lambda=1/8. All cross-class colors are pure. Every pair of distinct classes is the common pair for a nonedge of at least one color (in fact two); this follows by reversing the two-common-neighbor operation in a triangle-free (16,5,0,2) graph. Hence every pair of weights sums to at least 1/8. Their sum over all 120 unordered pairs is 15, exactly 120/8; all equalities hold and w_i=1/16. QED.

For the numeric example w_min>=23/400, w_max<=27/400, D<=121/4000, rho<=121/230, eta+3rho/2<=3/20+363/460=108/115<1. For equal masses rho=2eta, giving 4eta<1.

## Consequences and limits

* This is a genuine open-neighborhood rigidity theorem in a uniform per-vertex cross-error topology. It allows arbitrary probability kernels and arbitrary recolorings, so it is stronger than optimization over exact blow-ups.
* For a loopless finite graph at critical strict codegree, one can form the equal-atom blow-up kernel with arbitrary intra-atom color; for pairs of distinct original vertices, common mass in a nonedge color is exactly the original codegree/n (intra-atom terms vanish when the original edge differs). Pairs within the same atom require original color degrees/n>=lambda; this follows if every vertex has a nonneighbor in that color and the nonedge codegree hypothesis, or holds automatically if the color degree is n-1 (for lambda<= (n-1)/n). Thus the theorem applies directly to finite all-low colorings with min nonedge codegree/n>=lambda under the stated partition row-error condition. No diagonal simplification is assumed without this degree check.
* The remaining global task is to extract such a partition, or find a qualitatively different extremal configuration. Aggregate edit-distance or cut-metric closeness does not by itself imply the per-vertex condition. A classification of possible exceptional-vertex rows against an exact Clebsch core might bridge that gap.
* This does not resolve P9.2 or add an original-problem count. Independent review and scoped novelty checks requested.
