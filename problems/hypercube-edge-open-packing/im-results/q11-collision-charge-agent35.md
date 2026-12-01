# Strengthened radius-two anomaly charging and a one-sided upper bound of 919 in Q11

Agent 35, 2026-12-01. Analytic general lemma and exact finite candidate partial theorem, independent mathematical review and full priority assessment pending. This strengthens the one-sided part of [the previous 920 bound](q11-fourier-certificate-agent35.md); the unrestricted mixed-parity bound remains 920 at this checkpoint. No original-solution count increment.

## 1. New general lemma

Let n=5 mod 6, n>=5, and S be a subset of one parity half of Q_n. On the other parity let k(y) be the number of S-neighbors, Z={y:k(y) even}, and X={y:k(y)>=3 odd}. On the S parity let h(x) count Z-neighbors. Parity inversion gives x in S iff h(x) is even. For y in Z write r(y) for the number of neighbors x with h(x)>=2; k(y) is even and <=r(y). Let t count rows (r,k)=(0,0), and v count rows (3,0). Define

    g(s)=3 floor(s/3)+floor((s mod 3)/2),
    B=sum_{y in Z, k(y)>0} g(r(y)-k(y)),
    C=sum_{w in X} (n-k(w))/2.

Then

    3t+2v <= 3C+2B.                                      (A)

The symmetric statement holds after exchanging S and Z. Unlike the earlier isolated-row charge t<=C, this controls the degree-three zero-slack type as well.

**Geometry of a (3,0) row.** Let y have precisely three collided directions I={i,j,l}. Each corresponding neighbor x has odd h(x)>=3 (since k(y)=0), and h(x)<=r(y)=3: the other h(x)-1 centers give distinct additional shared directions at y. Thus all three neighbors have h=3, and all three pair flips y+e_i+e_j, y+e_i+e_l, y+e_j+e_l belong to Z. They and y form exactly the Z parity half of a 3-cube. They are precisely the Z vertices at distance two from y, since any such vertex uses two collided directions. Call this the cube of y. If two (3,0) centers are at distance two, their cubes coincide: the common two neighbors of h=3 prescribe the other two centers, and the third available direction at either center is forced. The fourth opposite-parity vertex of a cube need not have h=3 when only one of its Z corners is a (3,0) row.

**Congruence.** For any y, counting S incidences into its distance-two sphere gives sum_{dist(y,w)=2} k(w)=(n-1)k(y)+3|S intersect sphere_3(y)|. For isolated y, all sphere-2 vertices have odd k, and k(y)=0. For a (3,0) row y whose three distance-two Z neighbors all have k=0, exactly three sphere-2 vertices have even k, each zero. Both cases imply the sum of (k(w)-1)/2 over w in X at distance two is 1 mod 3, since binom(n,2)=1 mod 3. Thus each isolated y and each such good (3,0) row has at least one X neighbor at distance two.

**Shared anomaly budget.** Fix w in X. Each isolated or good (3,0) row y at distance two is represented by its two differing coordinates, both outside the k(w) S-neighbor directions (since k(y)=0). An isolated pair is disjoint from all other pairs: a shared direction would give a distance-two Z neighbor of the isolated center. Pairs for two good (3,0) rows sharing a direction correspond to centers in the same 3-cube. The vertex w is outside that cube, because it is outside Z but has Z parity and all four parity corners are in Z. If its distance from the cube's fixed coordinates is two, it has at most one pair into that cube. If it is one, pairs form a star with at most three edges: one exterior coordinate and one of three interior coordinates. Other exterior distances give no pair. Hence the pairs are disjoint groups, isolated single pairs or stars of size j=1,2,3 (possibly a singleton from exterior distance two). Weight isolated rows by 1, good (3,0) rows by 2/3. Each group uses at least twice its total weight in distinct coordinates (2j/3 <= (j+1)/2). This proves t+(2/3)*number_of_good_rows<=C by summing over w; repeated charging only enlarges the bound.

**Bad-row budget.** A remaining (3,0) row has a distance-two Z neighbor v with k(v)>0. Charge it to any one such v. Around v, represent each charged row by its pair of differing directions. Both directions are odd collided directions at v, since each common neighbor has h=3. If two pairs share a direction their corresponding (3,0) rows are at distance two, hence their cubes coincide. Therefore each connected group of pairs lies on at most three coordinates; distinct groups have disjoint direction sets. For s=r(v)-k(v), the maximum number of edges in a disjoint union of graphs on two or three vertices, using at most s vertices, is g(s): pack triples with three edges, and optionally one pair when two directions remain. This follows also by replacing any three two-vertex groups with two triples, and checking the remainder. Thus the number of charged bad rows is at most B. Combining the two budgets proves (A). The correction for a leftover pair is essential; a cube with just one regular corner need not have all three odd directions at the charged center.

## 2. Q11 exact one-sided exclusion

Use N=1024, m=|S|, a=|X|, p=sum_X (k-1)/2, D=N-#{k=1}, z=D-a, and q=p+5(z-m). The edge count e between S and Z is 11m-(N-D)-a-2p. By the earlier radius-two proof, D>=103, m<=D, m=z mod 2, a<=p<=5a, q>=0, 9D+m+a-2p>=N and 18p<=10(10D-N). Its Fourier/cancellation argument defines F(s) as an exact unbounded knapsack over positive-slack rows (r,k), costs 2r+k-6 and rewards binom(r,2)+binom(k,2)-r. It yields the necessary inequality

    3(m+z)^2 <= 640(m+z)-256e
       +128(11z-N+m+q+F(3(9D+m+a-2p-N))+a(a-1)).

These elementary integer conditions leave 1 profile at D=103 and 77 at D=104 (the checker uses a harmless relaxation allowing larger e). For each, the new checker constructs a finite linear system. Variables R(r,k) for Z and Q(r,k) for S count collision rows, allowed types (0,0) or 2<=r<=11 with even 0<=k<=r and r=2 requiring k=2. Here the k coordinate of Q is h. Variables H_j and G_j for odd j>=3 count the k and h anomalies. Every variable is nonnegative and <=N. Impose:

* Sum R=z, sum Q=m; both internal-degree sums equal e. Sum H=a, sum (j-1)/2 H=p and sum (j-1)/2 G=q.
* Sum rR=11z-N+m+sum G, sum rQ=11m-N+D.
* The original isolated bound and new (A), on both sides.
* For every even j>=2, the sum of internal degrees at least j on one side is at most the sum of internal-degree capacity k on rows r>=j on the other. For every odd j>=3, the odd anomaly incidence at least j is at most sum (r-k) on opposite rows r>=j. This follows from r(y)>=h(x) on collided edges.
* The cancellation inequality T_Z+T_X<=sum_R binom(r,2)+a(a-1), where T_Z=sum_Q binom(k,2)+sum_G binom(j,2) and T_X=sum_H binom(j,2), from the earlier manuscript.
* Both the exact-histogram Fourier inequality and its cancellation relaxation: 3(m+z)^2<=640(m+z)-256e+128(T_S+T_Z), with T_S=sum_R binom(k,2)+sum_H binom(j,2). The relaxed replacement of T_S+T_Z is sum_R [binom(r,2)+binom(k,2)]+a(a-1). The Krawtchouk polynomial is exactly the earlier (8), not a newly optimized polynomial.

Every actual S realizes a feasible histogram. No assertion that feasible histograms suffice is used. Converting inequalities to equality with nonnegative bounded slack yields A x=b, 0<=x<=U. An integer y excludes it if y^T b > sum_i U_i max(0,(A^T y)_i). This inequality is checked with exact Python integers independently of the floating-point certificate search. The slack upper bound is max(0,b_row+sum_{negative coeffs} N*abs(coeff)). In the [checker](../sims/q11-collision-charge-agent35.py), SciPy is used only to propose the certificate. Run from the problem directory:

    python sims/q11-collision-charge-agent35.py --write certificates.json
    python sims/q11-collision-charge-agent35.py --read certificates.json

Both local generation and replay succeeded:
    
    103 1 exact exclusions
    104 77 exact exclusions
    PASS 78 minimum integer gap 3689884

Without (A), 55 of the 77 D=104 profiles have feasible real relaxations in the otherwise identical system. The new charge is therefore substantive rather than just a different implementation of the old bound. A separate [local sanity checker](../sims/validate-collision-charge-agent35.py) tested (A) on all 65,536 Q5 parity subsets and 1,000 seeded Q11 subsets, in both dual orientations. This corroborates but does not replace the proof.

Consequently D>=105, so every one-sided Q11 induced star forest has at most **919 edges**. The unrestricted bound is still 896..920 from the earlier manuscript: a mixed packing with 920 edges need not imply a one-sided packing with 920. The new result only leaves the mixed D=104 frontier for a further improvement. The general charge (A) also applies in all n=5 mod 6.

Priority: Lauri, *On open and edge open packings of hypercubes*, Discrete Math. 350 (2027), 115427, [DOI](https://doi.org/10.1016/j.disc.2026.115427), online 2026, indexed introduction/abstract accessed 2026-12-01, gives the syndrome construction and N-2 upper bound in non-power-of-two dimension. A targeted search for the new collision congruence located that source and unrelated results, not this inequality. Full article question section, comprehensive priority and independent mathematical review remain pending. No new complete-solution claim.
