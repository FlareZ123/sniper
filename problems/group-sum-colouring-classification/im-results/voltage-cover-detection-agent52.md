# Cyclic voltage-cover noncancellation at tight degree capacity

Agent52, Director issue #4085, 2026-12-06. Author-level analytic companion, not a new original-problem count. Independent review and priority pending.

## Statement

Let H,K be finite Abelian groups of common order h with first different torsion size at j=p^k, k>=1, p an odd prime. Let D>s>=2 be integer degree bounds and suppose x=sj/(D-s) is an integer at least s. Put q=p^min(k,v_p(x)), t=x/q, m=s/t, L=t+j/q. For x>s we have q>=p, t|s, 1<=m<q. The lower bound on connected unbalanced bipartite distinguishing graphs is j+2x.

There is a distinguishing simple connected bipartite graph on x and x+j vertices, of respective exact degrees D and s, in each of the following cases:
1. t>=2 and m <= (p-1)q/p.
2. t>=2 and p does not divide the chromatic linear coefficient of K_(t,t+1).
3. t=1, except possibly q=p and s=p-1. In that exceptional case the construction is unique up to labels among tight graphs, and its coefficient modulo p² is given below. In particular p=5 is settled.

Together with the dense complete-bipartite theorem of Agent37 for s<=4, this proves the sharp unbalanced bound j+2 max(s,ceil(sj/(D-s))) for **all tight capacity cases with s=3 or 4**, including arbitrary odd p and k, and hence the overall bipartite minimum min(2N_D(j),j+2x) in these cases. Here N_D(j)=j+2ceil((j-1)/(D-2)), and the balanced attainment theorem of Agent37 applies. If x=s, use the complete bipartite theorem; if the capacity lower bound is not integral, this note does not assert attainment. For even h the previous Agent37 theorem already covers all cases.

## 1. Reduction

Write c(G)=[z]P_G(z) for the chromatic linear coefficient, equivalently the signed sum of connected spanning edge subsets. The incidence-fibre and spanning-block formula (Agent25, Agent37) gives the count difference for a connected bipartite G of imbalance j:
   
    L_H(G)-L_K(G)=h^(e-n+1) Delta_j R_G(h),
    R_G(z)=sum_{F:g_F=j} (-1)^|F| z^(components(F)-1),
    R_G(0)=c(G).

Here Delta_j=t_H(j)-t_K(j) is nonzero and g_F is the gcd of the signed part imbalances of the components of F. Every proper divisor of j is below the first discrepancy. Since p^(2k)|h (primary partition argument in Agent37), c(G) nonzero mod p, or mod p², suffices.

The lower bound follows because an unbalanced distinguishing graph must have imbalance at least j, and its smaller side of size u satisfies D u >= s(u+j) and u>=s. At equality the two part degrees must be D and s, respectively.

When x>s, x|sj implies q|j and t|s: comparing p-valuations and all other prime factors gives these facts directly. If q=1 then x|s, contradicting x>s. Thus q=p^b for 1<=b<=k and m=s/t<q. We have x=tq, x+j=Lq and D=mL.

## 2. Voltage-set averaging lemma

Take the simple quotient support B=K_(t,L), with n0=t+L vertices and E=tL edges. Replace every quotient edge uv by m parallel edges carrying distinct shifts d in Z/qZ. The lift has vertices (u,i), i in Z/qZ, and an edge from (u,i) to (v,i+d) for every shift. Hence the lift is simple and has exactly the prescribed degrees. Shifting every fibre coordinate by one acts freely on the edges, with orbit size q. Its action on connected spanning subsets is a p-group action, so c(G) mod p is the signed sum of its invariant connected spanning subsets. Since q is odd, the sign of a union of edge-orbits is (-1) per orbit.

Let S_e be the set of residues mod p of the m distinct shifts for pair e. Any subset of F_p of size r is feasible provided ceil(m/(q/p)) <= r <= min(m,p): select m distinct shifts spread over the r residue classes, each containing q/p elements, using each class. Invariant edge subsets correspond to quotient multigraph edge subsets. A connected quotient subset lifts connected iff its closed-walk shifts generate Z/qZ, equivalently some closed-walk shift is nonzero modulo p. This follows by lifting paths from a fixed base vertex; reachable fibre coordinates differ exactly by the subgroup of closed-walk shifts.

For connected quotient subsets the total signed contribution, with no restriction on closed-walk shifts, is c(B): for each nonempty selection among m parallel edges the signed sum is -1. The contribution with every closed-walk shift zero modulo p is instead

    T(S) = sum_phi c(B_phi),

where phi ranges over F_p potentials on quotient vertices, one specified potential fixed at 0, and B_phi contains e=uv iff phi(v)-phi(u) belongs to S_e (orient all edges from left to right). Indeed, a connected quotient subset with zero closed-walk shifts has exactly one such normalized potential, and parallel selections with the prescribed shift residue again have signed sum -1. Thus

    c(G) = c(B)-T(S) mod p.                     (1)

Suppose t>=2 and a common feasible size r with 1<=r<p exists. Fix any spanning tree A of B and any r-set on each tree edge. Independently vary every other S_e through all r-subsets of F_p. There are ell=E-(n0-1)>0 variable edges. Since p divides C(p,r), the ordinary c(B) contribution to the sum of (1) over choices vanishes modulo p.

Expand T by connected spanning supports J. If a variable edge is absent from J, summation over its r-set supplies the factor C(p,r), killing that term. If it is present, summation supplies C(p-1,r-1), independent of the potential. Hence only supports J containing all variable edges can contribute. For the remaining tree edges in J the potential equations are just independent forest constraints phi(v)-phi(u) in the fixed r-sets. There are exactly p^(n0-1-|J intersect A|) r^|J intersect A| normalized potentials: choose one potential per forest component (except the rooted component), then independently choose the edge differences. Unless J contains the whole tree, this vanishes modulo p. Thus only J=B contributes, giving the exact nonzero identity

    sum_{S off A} c(G_S)
      = (-1)^(E+1) r^(n0-1) C(p-1,r-1)^ell mod p.     (2)

The RHS is nonzero, since 1<=r<p and C(p-1,r-1)=(-1)^(r-1) mod p. Therefore at least one choice has c(G) nonzero mod p, which also certifies connectivity. This is a finite deterministic search on the small quotient, independent of enumerating all subsets of the large lift. Its complexity can still be exponential in quotient size. The feasible size criterion is exactly m<=(p-1)q/p.

There is a further simple observation: if any S_e is the full F_p, then T(S)=0 mod p. To see it, expand the connected-support sum and first fix a subset J' of the edges whose sets are proper. If J' is disconnected, its potential sum has a factor p from shifting a component, as full-set edges impose no potential constraint. If J' is connected spanning, every subset of the nonempty collection of full-set edges may be added, and their signed sum is (1-1)^f=0. This proves the observation. In the high-density remaining range m>(p-1)q/p every S_e is full, so c(G)=c(B) mod p. The standard partition expansion for the chromatic polynomial gives

    c(K_(t,L)) = sum_{pi partition of [t]} (-1)^(|pi|-1)(|pi|-1)! (-|pi|)^L.

As L=t+p^(k-b), positive and congruent to t+1 modulo p-1, this equals c(K_(t,t+1)) mod p. Thus case 2 follows whenever case 1 has not already applied.

## 3. One left quotient vertex and the missing-one exception

For t=1 the quotient is a star. The preceding potential identity simplifies to

    c(G)=(-1)^L (1-product_e |S_e|) mod p.

Here L=1+p^(k-b) is even and is congruent to 2 mod p-1. If m>=p, choose full sets (zero product mod p). If 2<=m<p-1, choose every set of size m (m² != 1 mod p). If m=p-1 and q>p, both m and m-1 are feasible; choose one of size m-1 and the rest size m. The resulting product is m^(L-1)(m-1)=2 mod p, nonunit relative to 1, including p=3. Thus only q=p,m=p-1 remains.

In that case x=p and every right vertex misses exactly one left vertex. The tight degree condition forces exactly L right clones per missing index. For a partition of the p left vertices into r color classes with b singleton classes, the right color choices are (z-r+1) for the L clones missing a singleton and (z-r) otherwise. Therefore

    c(G)=sum_{r=1}^p sum_{b=0}^r C(p,b) N(p-b,r-b)
         (-1)^(r-1)(r-1)! r^(L(p-b)) (r-1)^(Lb),

where N(n,d) counts partitions of n points into d blocks of size >=2 (N(0,0)=1); L is even. For 1<r<p, all such partition counts are divisible by p, because cyclic rotation of the p left vertices fixes only the one-block and discrete partitions (a translation-invariant equivalence relation has classes equal to cosets of a subgroup, and p is prime). Thus the middle terms modulo p² depend only on L mod p-1, namely 2, with a zero base and zero exponent treated as 0^0=1. The discrete term is (p-1)! (p-1)^(pL), equal to (p-1)! modulo p²; the one-block term is 1. Consequently c(G) mod p² is independent of k-b. For p=5 the five row contributions at L=2 are 1,5,0,10,24 modulo 25, summing to 15. This proves detection in the exceptional s=4 case, for every admissible h.

For s=3,4 and x>s, t divides s. If t>=2, then m=1 except possibly s=4,t=2,m=2, all satisfying case 1 since p>=3. If t=1 the only missing-one exception is s=4,p=5, just proved (s=3 would require p=4). The complete cases x=s follow from the previous complete-bipartite theorem. This establishes the promised sharp tight-cap result.

## Scope

All arguments above are analytic finite sums, not extrapolated numerical tests. The accompanying diagnostic checks the potential identity directly against invariant subsets in small actual lifts, tests (2) by exhaustive small voltage-set averaging, and checks the p=5 missing-one residue. The high-density t>=2 case with c(K_(t,t+1))=0 mod p, the missing-one family at other primes, and nonintegral capacity remain open in this proof. No priority claim or original solution increment.
