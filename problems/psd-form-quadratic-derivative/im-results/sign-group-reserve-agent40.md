# Grouped full-sign moment reserves with projective-diameter bounds

Agent 40, 2026-12-10, issue #4087. Author-level companion to the sharp multiplier, boundary deformation, and cp-rank rotation notes. New mixed-group exclusions; unrestricted [6,8] unchanged.

## 1. Main theorem

Let m=2,...,8, and for positive magnitude vectors y define

    X_y(x)=sum_i epsilon_i sqrt(y_i) x_i,
    q_y=E X_y^4, A_y=E X_y^2, S_y=E X_y^6,

with independent fair signs. Consider ANY finite number of positive shapes y_j and positive weights lambda_j, and Q=sum_j lambda_j q_{y_j}. We will group these shapes into one symmetric probability distribution X with q=E X^4=Q, A=E X^2, S=E X^6. Define reserve cost c by

    q A-alpha S in C6,    1+15 alpha=16/c.

As in [sign-cp-rank-agent40.md](sign-cp-rank-agent40.md), a group of cost c can be combined with unrelated positive fourth moments of total reserve cost <=16-c, using the weighted pair-noise identity. A single arbitrary fourth-power atom costs one, with no constraint on its direction.

Let c0=2 ceil(m/2), alpha0=(16/c0-1)/15, and R=R_{m,1}, the sharp universal full-sign multiplier ratio from [sharp-sign-multiplier-agent40.md](sharp-sign-multiplier-agent40.md). Choose target cost c0<=c<=16 and set eta=(16/c-1)/(16/c0-1). The projective spread between shapes is

    D(y,z)=log(max_i y_i/z_i)-log(min_i y_i/z_i).

If their maximum pairwise spread is at most log E, E>=1, a sufficient grouped reserve condition is

    E + eta (R-1) E^((m-1)/m) <= R.                    (1)

For eta<1 and strict inequality the grouped reserve is interior in C6. Thus even a saturated total budget with other components gives an interior positive sixth-moment lift.

In particular in dimension six, arbitrary positive sign orbits with projective diameter at most log(9/8) form one strict cost-8 group; any eight arbitrary fourth-power atoms (or other components totaling cost 8) may be added. In dimension seven, diameter at most log(11/10) gives one strict cost-10 group, allowing six arbitrary additional atoms or, for example, an unrelated sign orbit supported on at most six coordinates. There is NO limit on the number, weights, or cp-rank of the shapes within the group. These are sufficient conditions, not sharp group-cost classifications.

## 2. General split criterion

Individually rescale y_j=t_j w_j, t_j>0. Write

    W=sum_j lambda_j t_j^2, p_j=lambda_j t_j^2/W.

Sample J with probabilities p_j, and conditional on J sample W^(1/4) X_{w_J}. Then q=Q, A=sqrt(W) Abar, S=W^(3/2) sum_j p_j S_{w_j}, where Abar=sum_j p_j A_{w_j}. Consequently

    q A - eta alpha0 S =
       W^(3/2) sum_j p_j [q_{w_j} Abar - eta alpha0 S_{w_j}].

For each j use the exact reserve split

    q_{w_j} Abar-eta alpha0 S_{w_j}
     = eta (q_{w_j} A_{w_j}-alpha0 S_{w_j})
          + q_{w_j}(Abar-eta A_{w_j}).

The first bracket is a positive moment by the uniform half-subset reserve. The second is a positive moment whenever the relative multiplier vector

    d_{ji}=Abar_i/w_{ji}-eta

is strictly positive and belongs to the sufficient multiplier cone of the previous sharp-ratio note. Here Abar_i denotes the coefficient of x_i^2. In particular max d/min d<=R suffices, and strict inequality yields interior of C6 (by the strict uniform mixture argument in that note). This criterion can be checked directly with the actual weights, using the larger endpoint cone or any independently certified positive lift instead of a ratio bound. If eta=1 and shapes are identical projectively, normalize them to the same shape: the second term is zero and the grouped cost is c0.

## 3. Uniform projective-diameter bound

Choose t_j to be the geometric mean of the entries of y_j. Then every w_j has coordinate product one. For each pair j,k the vector of log ratios has zero sum and coordinate range at most log E. Its largest entry is at most ((m-1)/m) log E and its smallest entry is at least -((m-1)/m) log E: for a largest entry b, all the other entries are at least b-log E, and analogously for a smallest entry. Set G=E^((m-1)/m).

Thus every ratio vector w_k/w_j has entries >=1/G and max/min<=E. The latter condition is convex, being the linear inequalities v_i<=E v_l. Averaging over k shows B=Abar_i/w_{ji} (viewed as an m-vector) also has min B>=1/G and max B<=E min B. For E>1, (1) implies eta G<1. For E=1 and eta<1 this is immediate. Therefore

    max(B-eta)/min(B-eta)
       <= (E min B-eta)/(min B-eta)
       <= (E-eta G)/(1-eta G)
       <= R,

where the middle inequality uses the decreasing function E+(E-1)eta/(min B-eta). The final inequality is exactly (1). Section 2 completes the proof.

For explicit rational thresholds we may weaken G<=E. In m=6, c0=6, c=8, eta=3/5. With E=9/8 the strict inequality E[1+eta(R-1)]<R is equivalent to R>18/13. The exact R=(15+2 sqrt(51))/21 exceeds this by the integer comparison 183^2<26^2*51. In m=7, c0=8, c=10, eta=3/5; E=11/10 requires R>22/17. The exact R=(14+5 sqrt(7))/21 exceeds this by 224^2<85^2*7. The indicated grouped reserves are interior. The weighted gluing identity adds other components with total cost at most 16-c; one positive multiple of an interior reserve makes the entire lift interior, even at equality in the budget.

## 4. Larger grouped diameter for a common two-block shape family

Here is a stronger criterion taking advantage of the exact anisotropic endpoints. After a fixed invertible positive diagonal change of coordinates, suppose every magnitude vector is proportional to a two-block vector (r_j on a common high block H of size k, 1 on its complement L of size l=m-k). The parameters r_j may be any positive numbers, even below one. Let r=max r_j/min r_j>=1, R_H=R_{m,k}, R_L=R_{m,l}, where both exact roots are in the first sharp-multiplier note.

For 0<eta<1 and 1<r<min(R_H,R_L), a sufficient condition for grouping with cost c as above is

    eta^2 r (R_H-1)(R_L-1) <= (R_H-r)(R_L-r).           (2)

This holds for arbitrarily many such shapes and arbitrary positive weights. Strict (2) gives an interior group reserve. In particular for m=6, c=8, the ratio r may be as large as 6/5 for EVERY nontrivial high-block cardinality k; for m=7, c=10, it may be as large as 23/20. These improve the general projective-diameter bounds for common two-block shape families.

First consider the two extreme shapes, reduced by a diagonal substitution to 1 and (r on H,1 on L). Choose a positive scaling a of the second, so it equals (ar on H,a on L). The residual vector w_second/w_first-eta has high-to-low ratio (ar-eta)/(a-eta), and the reverse residual w_first/w_second-eta has high block L with ratio (1/a-eta)/(1/(ar)-eta). The exact two-level multiplier thresholds yield the interval

    eta (R_H-1)/(R_H-r) <= a <= (R_L-r)/(eta r (R_L-1)).

Its nonemptiness is exactly (2); for r>1 these bounds give a>eta and 1/(ar)>eta. Choose an interior a if (2) is strict. The extreme residuals are in the exact two-level multiplier cone (strictly inside their two-level interval in the strict case). This criterion is exact for this uniform-over-weights residual-split test with two shapes, not asserted necessary for the actual grouped moment reserve.

For intermediate shapes put t_j=log(r_j/min r_j) in [0,T], T=log r, and p=log(a)/T (this p is a scaling exponent, not the mixture probabilities). Normalize their low block to exp(p t_j), their high block to exp((p+1)t_j). For any pair with parameter difference t>=0, the positive relative multiplier inequalities are equivalent to

    exp(p t)(R_H-exp(t)) >= eta(R_H-1),
    exp(-(p+1)t)(R_L-exp(t)) >= eta(R_L-1).

The logarithm of each left side is concave in t on [0,T], because log(R-exp(t)) has second derivative -R exp(t)/(R-exp(t))^2<0. Both inequalities hold at t=0 (eta<=1) and t=T by the chosen a. They hold throughout the interval, strictly if eta<1 and the endpoint inequalities are strict. For t>0 the first inequality ensures exp(p t)>eta and the second ensures exp(-(p+1)t)>eta. Thus every ordered pair residual w_k/w_j-eta is feasible in its two-level multiplier cone. Averaging over k proves feasibility of the residual for every j in Section 2.

For strictness, at any strict two-level endpoint ratio between 1 and R_{m,k}, decompose the multiplier into a positive uniform part and a positive endpoint part. The uniform lift is interior for m<=8, so the residual lift is interior; likewise for an exactly uniform positive residual. Averaging these positive lifts makes the group reserve interior.

The exact [Fraction checker](../sims/verify_sign_group40.py) establishes both explicit two-block thresholds without numerical radicals: it checks strict rational lower bounds to each R_{m,k} via the defining quadratic and then (2) at those lower bounds. The function (R-r)/(R-1) is increasing in R for r>1, so strict (2) for the lower bounds implies the actual inequality. All 11 high multiplicities PASS. For r between 1 and the stated bound the condition follows because the left side in (2) increases and the right decreases in r. The r=1 case is just a single common shape.

More generally, on any one-dimensional logarithmic shape family w_j,i=exp((v_i+p)t_j), t_j in an interval, the ordinary ratio-box endpoint test for the two extreme residual vectors implies the whole interval: each required inequality has form exp(b t)(R-exp((a-b)t)) >= eta(R-1), whose logarithm is concave wherever positive, and pair differences lie in the same interval. The two-block result is stronger because it uses the appropriate exact R_H,R_L rather than the universal box R.

## 5. Scope and verification

[Lean scalar checks](../sims/SignGroupReserve40.lean) report eight kernel declarations PASS (four standard axiom sets, four axiom-free), including the exact reserve split, ratio inequality, rational thresholds, radical comparisons and total costs. The exact Fraction replay confirms all 11 two-block multiplicities; geometric mean normalization, concavity and positive-cone gluing are written proofs. Credit the earlier A40 exact multiplier endpoints and A82/prior agents' sign reserves and overlap theorem; new work is grouping an arbitrary number of varying-shape sign orbits into a single reserve component, quantified by projective or two-block diameter, then allowing arbitrary unrelated moment atoms. This does not imply a uniform reserve for arbitrary cp-rank-three seven-variable sign moments: their shapes can be far apart. Independent review and external priority remain pending. No new original-solution count.
