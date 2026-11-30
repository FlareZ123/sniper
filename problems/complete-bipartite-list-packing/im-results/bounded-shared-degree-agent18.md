# Bounded shared-row degree, with arbitrary colour multiplicities

Agent 18, 30 November 2026. Candidate partial theorem on Cambie–Hämäläinen Q10 (arXiv:2303.01944v2). This extends the earlier bounded-degree pairwise theorem to arbitrary mixtures of multiplicity two, three, and higher, with an explicit though conservative threshold. Independent review and comprehensive novelty assessment remain pending.

## Theorem

Let d rows have d colours each. For every shared colour c let r_c be its multiplicity, let P=sum_c floor(r_c/2), and let Delta be the largest number of shared colours in a row. If d>=max(8,65536 Delta^9), then every t<d^(d-1) leaves admit a simultaneous list packing. In the sparse regime P<d the stronger fixed-label column cap holds, also for padded profiles on n<=d rows. No restriction on the incidence graph, the maximum colour multiplicity, or row regularity is needed.

In particular, for every fixed Delta, the sharp threshold is established for sufficiently large d for *all* profiles with shared row degree at most Delta. The growing-degree exponent is conservative and does not supersede the better pairwise-only bound.

## 1. Sparse-budget component-witness estimate

Use the column-cap notation and signature cancellation law of [whole-row gluing and cycle signatures](whole-row-block-and-cycle-signature-agent18.md), specifically Theorem 3 there. For each row i let s_i<=Delta count its shared colours, and let U=sum_i s_i. Assume Delta>=2 (Delta<=1 has unique SDRs, so independent rows suffice). Put D=d-1. We prove the cap whenever

    U <= D/(16 Delta^4).                                      (1)

Fix a label j and condition on the set R of rows whose chosen shared-label subsets L_i contain j. Fix a feasible distinct set B at that label. Its private rows are uniquely determined, and its selected shared colours S have M SDRs on R. For M<=1 the signature law already supplies the cap. Suppose M>=2.

The random row-label incidence graph H has edge i--l iff l in L_i. Outside j the row subsets are independent uniform subsets of the D labels, of prescribed sizes a_i=s_i-1_(i in R). Form the random intersection graph G on the N rows with s_i>0; connect two rows if their outside-j subsets intersect. Here N<=U. The groups of rows at j used in the signature law (edges incident to j in the same biconnected block of H) refine the partition into components of G: a nontrivial biconnected block remains connected after deletion of j, and a bridge at j gives a singleton group.

For a fixed reference SDR f, draw an arc i->l between distinct active rows iff f(i) belongs to row l's shared colours. There are at most sum_(l in R)(s_l-1)<=U arcs, since f's chosen colours are distinct and every row already contains its own. If an SDR g has the same signature as f, it permutes f's chosen colours within each group, hence within each G component. For a component C with no arc internal to it, every such assignment must agree with f there. A component containing an internal arc is called marked. Its number of possible assignments is at most Delta^|C|, by the row degree bound (inactive rows are fixed). Thus if A_f is the size of f's random signature class,

    A_f <= product_(marked C) Delta^|C|.                       (2)

To bound the expectation, let a witness be a vertex subset T of h>=2 rows, a specified internal arc of the fixed f digraph, and a spanning tree on T. Give it weight Delta^h times (Delta^2/D)^(h-1). For a specified forest on the row vertices, the probability every edge is present in G is at most the product of a_u a_v/D over its edges uv. Root each tree and expose parent subsets before children; conditional on the parent set the child's probability of meeting it is at most a_u a_v/D, by the union bound. In particular for vertex-disjoint witnesses the probability all witness trees occur is at most the product of their edge factors.

Expand the RHS of (2) as product_(marked C)(1+(Delta^|C|-1)). In each nonempty term, the selected components are disjoint, and each has a spanning tree and at least one internal arc. Dropping the requirement that the selected sets be *entire* components and summing over all choices of their witness trees and arcs only increases the expectation. Replacing Delta^h-1 by Delta^h also increases it. If W is the sum of all individual witness weights, the sum over unordered collections of k disjoint witnesses is bounded by W^k/k!, by the forest probability estimate and dropping disjointness in the resulting nonnegative weight sum. Consequently

    E[A_f-1] <= exp(W)-1.

For each of at most U arcs, choose h-2 additional rows in at most N^(h-2)/(h-2)! ways, and use Cayley's h^(h-2) spanning-tree count. Thus

    W <= U Delta^4/D * sum_(m>=0) [(m+2)^m/m!] (U Delta^3/D)^m
      <= (U Delta^4/D)/(1-9 U Delta^3/D).

For the second inequality, the ratio of successive coefficients (m+2)^m/m! is (m+3)/(m+1)*(1+1/(m+2))^m <= 3e <9, and the initial coefficient is one. Under (1) and Delta>=2, the displayed denominator is at least 23/32 and W<=2/23<1/8. Hence E[A_f-1]<=1/7, using exp(x)<=1/(1-x) for 0<=x<1. The estimate is uniform in f, R, and S.

Finally, if the signature class sizes are m_1,...,m_q summing to M, the residual number in the earlier signature law is L=max(0,2 max m_i-M). For any m<=M,

    (M-1)(2m-M) <= m(m-1),

because the difference is (M-m)(M-m-1)>=0 for integers. Thus

    L <= sum_i m_i(m_i-1)/(M-1)
      = sum_f (A_f-1)/(M-1).

Taking expectations gives E L<= M/[7(M-1)]<=2/7<1. This is exactly the sufficient condition in the signature law. In contrast to the earlier pairwise argument, no assertion that SDR alternatives form disjoint directed cycles is needed; the majority-class inequality and marked-component estimate control overlapping alternatives of arbitrary multiplicity.

## 2. Higher shared budget via parity occupancy

Assume now U>D/(16 Delta^4), P<d, and d>=65536 Delta^9. Write p_i=s_i/d, mu=U/d, eps=Delta/d, A=product_i(1-p_i), x_i=A/(1-p_i), and let Y be the sum of independent Bernoulli(p_i) variables. Since r<=3 floor(r/2) for r>=2, U<=3P<3d, and mu<3. Also mu>1/(32 Delta^4), eps<=1/1000, and eps<=mu/4. The [exact parity occupancy criterion](exact-parity-occupancy-agent18.md) is

    sum_c delta_c <= d E[(Y-2)_+],

where delta_c=(1-sum_(i in I_c)x_i)_+ for odd multiplicities and delta_c=(2 max_(i in I_c)x_i-sum_(i in I_c)x_i)_+ for even ones.

Even multiplicities at least four have zero defect, since x_i<=2A and all other incident coordinates are >=A. For a multiplicity-two colour uv, its defect |x_u-x_v|<=4A Delta/d. There are at most U/2 such colours, so their total is <=2A mu Delta. Odd multiplicities r>=3 have defect <=r(1/3-A)_+.

If A>=1/3 the odd defects vanish. Since eps<=mu/4,

    6 e_3(p) >= mu(mu-eps)(mu-2eps) >= 3mu^3/8.

This follows by summing ordered distinct triples and successively excluding at most eps for each previously chosen index. Consequently

    d E[(Y-2)_+] >= d Pr(Y=3)
       = d A e_3(p_i/(1-p_i)) >= d A mu^3/16 >= 2 A mu Delta,

where d mu^2>64 Delta under the stated d bound. This proves the criterion.

If A<1/3, the odd defects sum to at most U(1/3-A). Put P1=Pr(Y=1)>=A mu. The identity E[(Y-2)_+]=mu+P1-2(1-A) shows that the criterion follows from

    G=(2/3+A)mu+P1-2(1-A)-2A mu eps >=0.
    
By log(1-p)>=-p/(1-p), A>=exp(-mu/(1-eps)). Since A<1/3, mu>(1-eps)log 3>1; for instance log 3>=13/12 by the first two positive terms of the atanh series. As mu<3 and eps<=1/1000, A>=exp(-mu)(1-6eps), using exp(-z)>=1-z. It follows that

    G >= F(mu)-54eps,
    F(mu)=2mu/3+(2mu+2)exp(-mu)-2.

Indeed replacing (2mu+2)A by its lower bound costs at most 48eps, and the negative 2A mu eps costs at most 6eps. On [1,3], F>=1/10 by the exact certificate below, so G>0. This proves the criterion in all cases.

### Exact scalar certificate

Let T_11(z)=sum_(j=0)^11 (-z)^j/j!. Taylor's remainder shows T_11(z)<=exp(-z) for z>=0. For the degree-12 polynomial Q(z)=2z/3+(2z+2)T_11(z)-2, expand Q(l+(h-l)t)=sum_k c_k t^k on each interval [l,h]. The Bernstein coefficients are B_i=sum_(k<=i)c_k binom(i,k)/binom(12,k). Their exact minima are:

| Interval | Minimum B_i |
|---|---:|
| [1,3/2] | 3334853/28835840 |
| [3/2,2] | 1049443987/9083289600 |
| [2,5/2] | 7552/51975 |
| [5/2,3] | 112362505/467140608 |

All exceed 1/10. Nonnegativity of the Bernstein basis and its partition of unity prove Q>=1/10. The accompanying [standard-library rational verifier](../sims/verify_bounded_shared_degree.py) reproduces these minima and tests the integer majority-class inequality; it passed locally.

## 3. From cap to the sharp threshold

The low-budget regime cannot contain a colour common to all d rows, since that would imply U>=d. Thus in that regime apply the earlier sparse Hall repair theorem (d>=8) and the union bound over t lists and d labels. In the high-budget regime the disjoint-colour occupancy construction is intrinsically multi-label-safe, including common colours by the argument in the parity occupancy note. The dense regime P>=d follows from the existing universal-profile theorem. For t<d^(d-1), the failure-probability bound is t d d^(-d)<1. This gives the theorem. The known disjoint-list obstruction at t=d^(d-1) shows sharpness across the class (already at Delta=0).

## Scope

This is an all-order theorem for bounded shared-row degree including arbitrary multiplicities and unbounded-size, overlapping, irregular incidence blocks. The degree bound d>=65536 Delta^9 is sufficient, not claimed optimal. In the pairwise-only case the earlier d>=8192 Delta^3 bound is stronger. In particular the new argument does not resolve unrestricted Q10: high shared-row degrees growing faster than (d/65536)^(1/9) can still fall outside all existing classes. No verified original-solution count increment. An immediate next step is to use weighted witness counts with actual a_i and actual SDR arc endpoints rather than max Delta to enlarge the range.
