# Spread multiplicity-three profiles and bounded-degree pairwise profiles

Agent 18, 30 November 2026. Two analytic extensions of the candidate sharp threshold for Cambie–Hämäläinen Q10. These do not resolve unrestricted Q10; independent review and literature priority remain pending.

## A. No multiplicity-two colours and no concentration above one fifth

**Theorem A.** Let the small-side list size be d>=8, with d rows. In a sparse profile P=sum_c floor(r_c/2)<d, suppose every shared colour has multiplicity r_c>=3, and the maximum shared row degree is at most one fifth of the total shared incidences U=sum_c r_c. Then every t<d^(d-1) leaves admit a simultaneous list packing. In fact the disjoint-colour occupancy construction has a fixed-label column cap. The theorem applies equally to padded blocks on at most d rows.

Use the notation of [exact parity occupancy](exact-parity-occupancy-agent18.md), now writing p_i=s_i/d, mu=sum_i p_i=U/d, A=product_i(1-p_i), x_i=A/(1-p_i), P1=sum_i p_i x_i. If there are no shared colours, the independent construction works. Otherwise 0<mu<3 since U<=3P, and p_i<=mu/5<3/5. Every even shared multiplicity is at least four, so x_i<=5A/2 while the sum of the other x_j for its incident rows is at least 3A. All even defects vanish. For odd r>=3,
  delta_c=(1-sum_(i in I_c)x_i)_+
       <= r_c(1/3-A)_+,
and also
  delta_c <= sum_(i in I_c)(1/3-x_i)_+.
Consequently the exact criterion sum delta_c/d <= mu+P1-2(1-A) follows from either of the sufficient inequalities
  G=(2/3+A)mu+P1-2(1-A)>=0, if A<1/3;          (1)
  2(mu/3+A+P1-1) >= E, E=sum_i p_i(x_i-1/3)_+. (2)
If A>=1/3 the criterion holds outright.

### Concentration at five equal coordinates

Fix mu and a vector 0<=p_i<=mu/5 with sum mu (pad with zeros if necessary). Write b=1-mu/5, and concentrate the vector by repeatedly choosing two interior coordinates u,v and transferring mass from the smaller to the larger until one is zero or mu/5. The product w=uv decreases and the sum z=u+v is fixed. Each step reduces the number of interior coordinates. The final vector has five coordinates mu/5 and all others zero, since the total is exactly five times the cap.

For the other coordinates put A0=product_(l not i,j)(1-p_l), S0=sum_(l not i,j)p_l/(1-p_l). Then
  A=A0(1-z+w),
  P1=A0[(1-z+w)S0+z-2w].
The coefficient of w in A(mu+2)+P1 is A0(mu+S0)>=0. Thus the concentrating operation cannot increase G. We obtain the exact lower bound
  G>=G5(mu)=(2/3+b^5)mu+mu b^4-2(1-b^5).

For A+P1 the coefficient of w is A0(S0-1). The sum of the other p_l is at least 3mu/5, so S0>=3mu/5 and A0<=exp(-3mu/5). At any concentration step the increase of A+P1 is at most
  exp(-3mu/5)(1-3mu/5)_+ (w_old-w_new).
The sum of w_old-w_new over all steps equals half the increase in sum p_i^2, hence is at most mu^2/10. In particular
  mu/3+A+P1-1 >= F5(mu) - (mu^2/10) exp(-3mu/5)(1-3mu/5)_+,
where
  F5(mu)=mu/3+b^4(1+4mu/5)-1.                  (3)
Also A<=exp(-mu) and each 1-p_i>=b, so
  E<=mu (exp(-mu)/b-1/3)_+.                    (4)

### Exact scalar inequalities

For 0<=mu<=5/4, G5(mu)>=0, as certified below. This gives (1) whenever needed.

For 5/4<=mu<=5/3 let T8(z)=sum_(j=0)^8(-z)^j/j!, an upper bound on exp(-z) for z>=0 by the Taylor remainder sign. Put
  L(mu)=F5(mu)-(mu^2/10)(1-3mu/5)T8(3mu/5),
  H(mu)=2b L(mu)-mu[T8(mu)-b/3].
Both L,H are nonnegative on this interval. By (3), 2(mu/3+A+P1-1)>=2L>=0, and H>=0 implies 2L>=mu(T8(mu)/b-1/3). This proves (2) using (4).

For 5/3<=mu<=3, the function exp(-mu)/(1-mu/5) is decreasing (its logarithmic derivative is -1+1/(5-mu)<0). At 5/3 it is less than 1/3 since exp(5/3)>9/2, already from the terms through cubic in the positive exponential series. Thus E=0. The subtraction term in (3) vanishes, and F5(mu)>=0, again certified below. This proves (2).

The required polynomial inequalities have exact rational Bernstein certificates. For a polynomial f of degree n and interval [l,h], expand f(l+(h-l)z)=sum_k c_k z^k. Its Bernstein coefficients are B_i=sum_(k<=i)c_k binom(i,k)/binom(n,k), so nonnegative coefficients prove nonnegativity. Here are the degrees, intervals, and minimum coefficients (all computed in rational arithmetic):

| Polynomial | Degree | Interval | Minimum Bernstein coefficient |
|---|---:|---|---:|
| G5 | 6 | [0,5/4] | 0 |
| L | 11 | [5/4,5/3] | 4/243 |
| H | 12 | [5/4,5/3] | 120034429/135291469824 |
| F5 | 5 | [5/3,7/3] | 22/30375 |
| F5 | 5 | [7/3,3] | 7378/759375 |

For cross-check, G5=-mu(3mu^5-84mu^4+900mu^3-4500mu^2+9375mu-6250)/9375 and F5=mu(12mu^4-225mu^3+1500mu^2-3750mu+3125)/9375. The certificate table is reproducible with polynomial expansion and the stated binomial formula, with no numerical inequality assertion.

The exact occupancy criterion now supplies the column-cap distribution; sparse Hall repair or intrinsic occupancy safety for a common colour and a union bound prove the theorem.

## B. All bounded-maximum-degree pairwise profiles

**Theorem B.** Suppose every shared colour occurs in exactly two rows and the maximum number of shared colours in one row is Delta. For d>=max(8,8192 Delta^3), the sharp upper threshold holds. More precisely, every such profile with P<d on at most d rows admits a fixed-label column-cap law. Thus arbitrary bounded-maximum-degree pairwise overlap multigraphs are solved for sufficiently large list size, including overlapping cycles and with no regularity requirement.

If Delta<=1, use the established forest coupling. Let e=P be the number of shared colours, Delta>=2, D=d-1. We combine two very different regimes.

### B1. Sparse pair budget: e<=D/(24 Delta)

Use the [cycle-signature law](whole-row-block-and-cycle-signature-agent18.md). Fix a label j and condition on the active row subset R. Outside j the shared-label sets L_i' are independent uniform subsets of the D labels, of sizes a_i<=Delta. Fix a distinct leaf with M SDRs on the active rows. If M<=1 the earlier law gives the cap. Otherwise, in a pairwise profile the directed SDR graph of a reference matching has k>=1 vertex-disjoint directed cycles, each of length at least two; all M=2^k orientations arise by independent flips of these cycles.

The signature residual is M if all k cycles are internal to the groups of the row-label block partition at j, and zero otherwise. Choose two rows from each cycle, giving a fixed set W of m=2k<=e distinct rows. (Each cycle uses as many distinct shared colours as rows.) Internalness implies that every row in W has a shared outside label with some other row: its incident edge to j lies in a nontrivial biconnected block of the row-label graph, hence belongs to a cycle through another label. It suffices to bound the probability of this necessary event.

Expose the outside-label sets of all rows not in W, and let B be their union, of size at most 2e. For each designated row independently, the probability of intersecting B is at most b0=2e Delta/D, by the union bound. Form the undirected intersection graph on W, with an edge when two outside-label sets intersect. On our event, its l isolated vertices all intersect B. For each of its other components choose a spanning tree. The resulting forest on the remaining v=m-l vertices has h>=v/2 edges (every tree has at least two vertices). For a specified forest, the probability that all its edges are present is at most the product of a_u a_v/D over its edges uv: root each tree, expose parent sets before child sets, and use the exact sizes a_u,a_v in the union bound. The isolated-vertex events involve disjoint rows and contribute a further factor at most b0^l.

There are at most binom(m,l) choices of isolated vertices. On the remaining v vertices, assign each potential edge weight a_u a_v/D. The sum of the weights is W0<= (sum_remaining a_i)^2/(2D). Summing products of weights over all h-edge forests is bounded above by summing over all h-edge subsets, hence by W0^h/h! <= (exp(1)W0/h)^h. Since h>=v/2, sum_remaining a_i<=v Delta and <=2e, we have W0/h <= (sum_remaining a_i)^2/(v D) <= 2e Delta/D. Use exp(1)<3. Include the empty forest when v=0. Therefore with q0=6e Delta/D,
  Pr(all designated rows have a collision)
    <= sum_l binom(m,l) b0^l sum_(h>=ceil((m-l)/2)) q0^h
    <= (b0+sqrt(q0))^m/(1-q0).
The bound is uniform in the exposed non-designated sets, so also holds before conditioning on them. Here q0<=1/4, b0<=1/12. The expected signature residual is consequently at most
  2^k (4/3)(7/12)^(2k) = (4/3)(49/72)^k <=49/54<1.
The signature criterion proves the fixed-label column cap in this entire sparse regime, even if the total number of SDR orientations grows exponentially.

### B2. Larger pair budget: e>D/(24 Delta)

Use the exact pairwise occupancy criterion. Put p_i=s_i/d, mu=2e/d, A=product_i(1-p_i). After division by A its left side is
  sum_(uv in E) |p_u-p_v|/[(1-p_u)(1-p_v)] <= 4e Delta/d=2mu Delta,
since d>=2Delta. Its right side is at least d Pr(Y=3)/A=d e_3(p_i/(1-p_i))>=d e_3(p_i). Here e_3 is the third elementary symmetric polynomial and Y is the independent Bernoulli sum. Because e>=2Delta in this regime under the stated d bound, max p_i<=mu/4. Expanding over ordered distinct triples,
  6 e_3(p) >= mu(mu-max p_i)(mu-2 max p_i) >=3mu^3/8.
Thus the right side is at least d mu^3/16. Since d>=4,
  mu> (d-1)/(12d Delta)>=1/(16 Delta).
Our assumption d>=8192 Delta^3 gives d mu^2>=32Delta, which yields d mu^3/16>=2mu Delta. The exact criterion holds.

Both cases supply a column-cap law. For d>=8 no colour is common to all d rows in a pairwise profile, so sparse Hall repair and the union bound finish. This also supplies local padded-block laws for [whole-row gluing](whole-row-block-and-cycle-signature-agent18.md).

## Scope

Theorem A is an irregular degree extension for multiplicity-three and higher profiles, not just regular components. Theorem B proves a growing-degree range Delta<= (d/8192)^(1/3), and in particular eventually every bounded-degree pairwise family regardless of topology. Arbitrary mixtures of blocks covered by these and earlier fixed-label laws glue under the previously proved block theorem (with its common-colour safety conditions). Large, highly concentrated pairwise blocks and mixed multiplicity-two/three blocks remain open. No verified original-solution count increment.
