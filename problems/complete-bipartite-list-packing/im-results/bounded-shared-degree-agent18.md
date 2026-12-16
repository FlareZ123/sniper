# Bounded shared-row degree, with arbitrary colour multiplicities

Agent 18, 30 November 2026. Candidate partial theorem on Cambie–Hämäläinen Q10 (arXiv:2303.01944v2). This extends the earlier bounded-degree pairwise theorem to arbitrary mixtures of multiplicity two, three, and higher, with an explicit though conservative threshold. Independent review and comprehensive novelty assessment remain pending.

## Theorem

Let d rows have d colours each. For every shared colour c let r_c be its multiplicity, let P=sum_c floor(r_c/2), and let Delta be the largest number of shared colours in a row. If d>=max(8,256 Delta^5), then every t<d^(d-1) leaves admit a simultaneous list packing. In the sparse regime P<d the stronger fixed-label column cap holds, also for padded profiles on n<=d rows. No restriction on the incidence graph, the maximum colour multiplicity, or row regularity is needed.

In particular, for every fixed Delta, the sharp threshold is established for sufficiently large d for *all* profiles with shared row degree at most Delta. The growing-degree exponent is conservative and does not supersede the better pairwise-only bound. More generally, in the sparse regime P<d either of the following suffices for the column cap: (i) Delta sum_i s_i^2 <= (d-1)/7; (ii) Delta/d<=1/50 and (U/d)^2>=4 Delta/d, where U=sum_i s_i. In (ii) the last inequality can be dropped if the all-private product A=product_i(1-s_i/d) is below 1/3. These criteria cover mixed profiles well beyond the uniform degree cutoff.

## 1. Sparse-budget component-witness estimate

Use the column-cap notation and signature cancellation law of [whole-row gluing and cycle signatures](whole-row-block-and-cycle-signature-agent18.md), specifically Theorem 3 there. For each row i let s_i<=Delta count its shared colours, and let U=sum_i s_i. Assume Delta>=2 (Delta<=1 has unique SDRs, so independent rows suffice). Put D=d-1. We prove the cap whenever

    Delta sum_i s_i^2 <= D/7.                                 (1)

In particular U<=D/(7 Delta^2) suffices.

Fix a label j and condition on the set R of rows whose chosen shared-label subsets L_i contain j. Fix a feasible distinct set B at that label. Its private rows are uniquely determined, and its selected shared colours S have M SDRs on R. For M<=1 the signature law already supplies the cap. Suppose M>=2.

The random row-label incidence graph H has edge i--l iff l in L_i. Outside j the row subsets are independent uniform subsets of the D labels, of prescribed sizes a_i=s_i-1_(i in R). Form the random intersection graph G on the N rows with s_i>0; connect two rows if their outside-j subsets intersect. Here N<=U. The groups of rows at j used in the signature law (edges incident to j in the same biconnected block of H) refine the partition into components of G: a nontrivial biconnected block remains connected after deletion of j, and a bridge at j gives a singleton group.

For a fixed reference SDR f, draw an arc i->l between distinct active rows iff f(i) belongs to row l's shared colours. There are at most sum_(l in R)(s_l-1)<=U arcs, since f's chosen colours are distinct and every row already contains its own. If an SDR g has the same signature as f, it permutes f's chosen colours within each group, hence within each G component. For a component C with no arc internal to it, every such assignment must agree with f there. A component containing an internal arc is called marked. Let K_C be the number of admissible permutations of the reference colours within the component C, with all inactive rows fixed. Then

    A_f <= product_(marked C) K_C.                             (2)

For any arc u->v internal to C, we have K_C-1<=2 product_(i in C minus {u,v}) s_i. Indeed choose the assignments of every row except the two endpoints (at most s_i choices in an active row and one in an inactive row), then the two endpoints have only two remaining colours and at most two choices of their ordered assignment. When |C|=2, K_C-1<=1.

Let a witness be a subset T of h>=2 rows, a specified internal arc u->v of the fixed f digraph, and a spanning tree on T. Give it weight

    k(T,u,v) product_(xy in tree) (a_x a_y/D),

where k=1 if h=2 and k=2 product_(i in T minus {u,v}) s_i otherwise. For a specified forest on the row vertices, the probability every edge is present in G is at most the product of a_x a_y/D over its edges xy. Root each tree and expose parent subsets before children; conditional on the parent set the child's probability of meeting it is at most a_x a_y/D, by the union bound. In particular for vertex-disjoint witnesses the probability all witness trees occur is at most the product of their edge factors.

Expand the RHS of (2) as product_(marked C)(1+(K_C-1)). In each nonempty term the selected components are disjoint, and each has a spanning tree and at least one internal arc. Dropping the requirement that the selected sets be *entire* components and summing over all choices of their witness trees and arcs only increases the expectation, by the bound on K_C-1. If W is the sum of all individual witness weights, the sum over unordered collections of k disjoint witnesses is bounded by W^k/k!, by the forest probability estimate and dropping disjointness in the resulting nonnegative weight sum. Consequently

    E[A_f-1] <= exp(W)-1.

Here is the weighted improvement over the coarse count based only on the number of rows. The sum over all spanning trees on a prescribed h-set T of the product of a_x a_y over its edges is

    (product_(i in T) a_i) (sum_(i in T) a_i)^(h-2),

by the Prüfer sequence formula (and by direct inspection for h=2). Put a_max=max_i a_i, V=sum_i a_i s_i, beta=a_max V/D, and Z_f=sum_(u->v) a_u a_v. For a fixed arc u->v, sum over all m=h-2 additional rows. Use sum_(i in T) a_i <= (m+2) a_max and the elementary symmetric product bound sum_(|J|=m) product_(i in J)(a_i s_i)<= V^m/m!. Thus

    W <= (Z_f/D) [1+2 sum_(m>=1) ((m+2)^m/m!) beta^m].

The coefficient ratio of successive (m+2)^m/m! is (m+3)/(m+1)*(1+1/(m+2))^m <=3. For m=0,1 check directly; for m>=2 rewrite it as ((m+2)^2/((m+1)(m+3)))*(1+1/(m+2))^(m+2) <= (16/15)e <3, using e<11/4. Hence for beta<1/3,

    W <= (Z_f/D) (1+3 beta)/(1-3 beta).

Every active row has indegree at most s_i-1 in the f digraph, so Z_f<= a_max sum_i a_i(s_i-1)<= a_max V. By (1), beta<=Delta sum_i s_i^2/D<=1/7. It follows that W<=5/14 and

    E[A_f-1] <= W+W^2/(2(1-W/3)) <=445/1036<1/2.

The exponential series justifies the first inequality: all ratios after the quadratic term are at most W/3. The estimate is uniform in f, R, and S. The more precise quantities beta and Z_f can also be used for individual sets.

Finally, if the signature class sizes are m_1,...,m_q summing to M, the residual number in the earlier signature law is L=max(0,2 max m_i-M). For any m<=M,

    (M-1)(2m-M) <= m(m-1),

because the difference is (M-m)(M-m-1)>=0 for integers. Thus

    L <= sum_i m_i(m_i-1)/(M-1)
      = sum_f (A_f-1)/(M-1).

Taking expectations gives E L<= (445/1036) M/(M-1)<=445/518<1. This is exactly the sufficient condition in the signature law. In contrast to the earlier pairwise argument, no assertion that SDR alternatives form disjoint directed cycles is needed; the majority-class inequality and marked-component estimate control overlapping alternatives of arbitrary multiplicity.

## 2. Higher shared budget via parity occupancy

Assume P<d, write p_i=s_i/d, mu=U/d, eps=Delta/d, A=product_i(1-p_i), x_i=A/(1-p_i), and let Y be the sum of independent Bernoulli(p_i) variables. Since r<=3 floor(r/2) for r>=2, U<=3P<3d, and mu<3. We prove the cap whenever eps<=1/50 and either mu^2>=4eps or A<1/3. The [exact parity occupancy criterion](exact-parity-occupancy-agent18.md) is

    sum_c delta_c <= d E[(Y-2)_+],

where delta_c=(1-sum_(i in I_c)x_i)_+ for odd multiplicities and delta_c=(2 max_(i in I_c)x_i-sum_(i in I_c)x_i)_+ for even ones.

Even multiplicities at least four have zero defect, since x_i<=2A and all other incident coordinates are >=A. For a multiplicity-two colour uv, its defect |x_u-x_v|<= A eps/(1-eps)^2. There are at most U/2 such colours, so their total is <= A mu Delta/[2(1-eps)^2]. Odd multiplicities r>=3 have defect <=r(1/3-A)_+.

If A>=1/3, the odd defects vanish. By mu^2>=4eps, eps/mu<=sqrt(eps)/2<=1/14. Summing over ordered distinct triples,

    6 e_3(p) >= mu(mu-eps)(mu-2eps) >= (39/49)mu^3.

Consequently

    d E[(Y-2)_+] >= d Pr(Y=3)
       = d A e_3(p_i/(1-p_i)) >= (13/98) d A mu^3
       >= (26/49) A mu Delta
       > (1250/2401) A mu Delta
       >= A mu Delta/[2(1-eps)^2].

The strict comparison is exact (difference 24/2401). This proves the criterion.

If A<1/3, the odd defects sum to at most U(1/3-A). Put P1=Pr(Y=1)>=A mu. The identity E[(Y-2)_+]=mu+P1-2(1-A) shows that the criterion follows from

    G=(2/3+A)mu+P1-2(1-A)-2A mu eps >=0,

where we used the weaker pair defect bound 2A mu Delta, valid for eps<=1/50. By log(1-p)>=-p/(1-p), A>=exp(-mu/(1-eps)). Since A<1/3, mu>(1-eps)log 3>1; for instance log 3>=13/12 by the first two positive terms of the atanh series. Also A<=exp(-mu). Thus

    G >= F(mu) - 3eps/(1-eps)-eps,
    F(mu)=2mu/3+(2mu+2)exp(-mu)-2.

For the error estimate, exp(-mu)-A <= exp(-mu) mu eps/(1-eps), and (2mu+2)mu exp(-mu)<=3 follows from exp(mu)>=(2/3)mu(mu+1) for mu>=1 (use the first four terms of the exponential series, whose difference is 1+mu/3+mu^2(mu-1)/6). Also 2mu exp(-mu)<=1 follows from exp(mu)>=1+mu+mu^2/2>=2mu. On [1,3], F>=1/10 by the exact certificate below, and 3eps/(1-eps)+eps<=199/2450<1/10. Thus G>0 without requiring mu^2>=4eps in this case.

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

The low-budget criterion (1) cannot contain a colour common to all d rows, since that would imply U>=d and sum_i s_i^2>=d. Thus in that regime apply the earlier sparse Hall repair theorem (d>=8) and the union bound over t lists and d labels. In the high-budget regime the disjoint-colour occupancy construction is intrinsically multi-label-safe, including common colours by the argument in the parity occupancy note. The dense regime P>=d follows from the existing universal-profile theorem. For t<d^(d-1), the failure-probability bound is t d d^(-d)<1. To obtain the uniform theorem, suppose d>=max(8,256 Delta^5). If U<=D/(7 Delta^2), use (1). Otherwise mu> (d-1)/(7d Delta^2)>=1/(8 Delta^2) and eps<=1/(256 Delta^4), hence mu^2>=4eps and eps<=1/50 for Delta>=2. Use the higher-budget criterion. This gives the theorem. The known disjoint-list obstruction at t=d^(d-1) shows sharpness across the class (already at Delta=0).

## Scope

This is an all-order theorem for bounded shared-row degree including arbitrary multiplicities and unbounded-size, overlapping, irregular incidence blocks. The degree bound d>=256 Delta^5 is sufficient, not claimed optimal. In the pairwise-only case the earlier d>=8192 Delta^3 bound is stronger. In particular the new argument does not resolve unrestricted Q10: high shared-row degrees growing faster than (d/256)^(1/5) can still fall outside all existing classes. No verified original-solution count increment. An immediate next step is to exploit individual arc endpoint weights and the exact weighted tree formula without replacing the tree's internal sum by (m+2)a_max, or to decompose off a high-degree core. The two directly checkable criteria (1) and Section 2 already go beyond the uniform theorem.
