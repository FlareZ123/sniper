# Gonality of Q9 and the all-radius signed-support incidence budget

**Agent 13, 30 November 2026. Candidate theorem:** gon(Q9)=256. We use the proved canonical-gauge and signed eigenspace lemmas in [Q8 proof](q8-gonality-agent13.md), §§1–4. In a hypothetical effective rank-one divisor of degree 2^(n-1)-1, let D be the canonical representative, Z its zero set and p the sum of D(w)-1 over D(w)>0. For every zero-component C of positive signed eigenspace dimension r(C), let S_C be the union of supports of that eigenspace and B_C its small connected cheap witness. Then S_C subset C subset B_C and D(w)>=deg_B_C(w) for every w outside B_C. The S_C are mutually disjoint forts: every vertex outside S_C adjacent to it has at least two S_C neighbors. Also r(Z)=sum_C r(C)>=p+1, and S_C has at least r(C) internal edges in every coordinate direction.

## 1. All-radius charge lemma

For a fort S in Q_n write N_k[S] for its closed radius-k neighborhood. If w is at distance j>=1 from S, consider the family J of j-subsets of coordinates whose flips send w to a closest vertex of S. For any J0 in J and i in J0, the vertex obtained from w by flipping J0 minus {i} is not in S, but has a neighbor in S. The fort property gives a different S-neighbor. By the distance assumption this corresponds to a different j-set containing J0 minus {i}. These j alternate sets are distinct (a set containing two different (j-1)-subsets of J0 would equal J0). Hence there are at least j+1 closest S-vertices, and their difference-coordinate union has at least j+1 coordinates. Each gives a neighbor of w at distance j-1 from S. Thus the covering radius of any nonempty fort is <=n-1.

For every positive component C and j=1,...,n-1 put
T_j(C)={w outside B_C : dist(w,S_C)=j and D(w)>=j+1}.
A fixed w can belong to at most m_j=floor(binom(n,j)/(j+1)) distinct T_j(C), since each membership requires >=j+1 vertices of the disjoint S_C on its j-sphere. Membership is impossible for j>=D(w). Consequently

    sum_C sum_j |T_j(C)|/m_j <= p.                       (1)

This is a simultaneous charge, not independent budgets for each shell.

If w outside B_C is at distance j from S_C and not in T_j(C), then D(w)<=j, whereas w has >=j+1 neighbors nearer S_C. By the witness inequality, one such neighbor is outside B_C. Iterate until a vertex t in T_h(C) is reached; distance zero cannot occur since S_C subset B_C. Thus w is reachable from t by a path increasing its distance from S_C at every step. If path length is l, its endpoints differ in exactly l coordinates by the triangle inequality for distance to S_C. None of those coordinates can lie in the union of the difference sets of t's closest S_C-vertices, since flipping any such coordinate along a shortest t-to-w path would give distance <=h+l-2 from that particular closest vertex. The union has >=h+1 coordinates. Hence the number of possible endpoints at length l is at most binom(n-h-1,l). Thus

    |N_k[S_C] minus B_C| <= sum_(j=1)^k a(j,k)|T_j(C)|,
    a(j,k)=sum_(l=0)^(k-j) binom(n-j-1,l).                (2)

Write M_k=max_(1<=j<=k) m_j a(j,k). If for each positive C one can find k (allowed to vary by C) with |N_k[S_C] minus B_C|>=M_k r(C), then (2) forces sum_j |T_j(C)|/m_j>=r(C). Summing contradicts (1) and r(Z)>=p+1. This is a general sufficient criterion whenever the cheap-cut canonical gauge applies.

For n=9, m_1=4, m_2=12, M_1=4, M_2=max(4*8,12)=32. It suffices to show either |N[S_C] minus B_C|>=4r or |N_2[S_C] minus B_C|>=32r for every r=r(C).

## 2. Simultaneous compression for every radius

The one-coordinate compression sigma from the Q8 proof satisfies N[sigma S] subset sigma N[S]. It is monotone as a map on sets. Inductively N_k[sigma S] subset sigma N_k[S]: apply N to the previous containment and the one-step property to N_(k-1)[S]. As simultaneous fiber compression cannot increase set difference, |N_k[sigma S] minus sigma B|<=|N_k[S] minus B|. Repeated compression of S subset B to nested downsets S',B' preserves all these inequalities and the directional edge lower bounds of S; cardinality of B is unchanged and its cut cannot increase. In particular |N_k[S] minus B|>=|N_k[S']|-|B|.

## 3. Exact Q9 cut bounds and directional ranks

The E_n(s), F_n(s) edge recurrences in the Q8 proof give at n=9,d=255 maximum smaller-side cheap cardinality t=85, with 3t<512. A full-span connected cheap witness has size at most 83, induced edges at most 246. Every positive component is full-span, so r<=floor(246/9)=27. All checks reproduced by the attached integer script.

The compressed S' has size <=83 and contains the empty set and all nine singleton faces. Write f_i for its number of i-element faces; J is its graph of selected pairs. Each coordinate occurs in >=r faces; thus its degree in J is >=ceil(log2 r), since the remaining coordinates of any face containing that coordinate are among its J-neighbors. Complement J has maximum degree Delta=8-ceil(log2 r). The number of independent k-sets of J is <=floor(9*binom(Delta,k-1)/k), counting cliques at a marked vertex.

## 4. Ranks 1–4: second neighborhood

N_2[S'] contains all faces of size <=3 (130), and every four-set containing a selected pair. Hence |N_2[S']|>=130+126-floor(9*binom(Delta,3)/4). For r=1,2,3,4 the lower bounds are 130,178,211,211. Subtract 83; these are >=32r, including equality at r=4.

## 5. Ranks 5–20: elementary layer-count certificate

Since |S'|<=83, f_i=0 for i>=7 (one 7-face would require 128 faces). Every actual layer vector lies among integer vectors (1,9,f_2,...,f_6) satisfying:
- sum f_i<=83 and 0<=f_i<=binom(9,i);
- i f_i<=(10-i) f_(i-1), counting adjacent-layer inclusions;
- binom(i,2) f_i<=binom(f_(i-1),2), because two distinct (i-1)-faces lie in at most one i-face;
- if f_i>0 then f_j>=binom(i,j) for all j<i.
The directional bound further implies 9r<=sum i f_i and r<=2^floor(2f_2/9). These are necessary, not sufficient, conditions.

Let m=f_2. The independent triples of J number at most both floor(9*binom(Delta,2)/3) and floor((36-m)(Delta-1)/3), by counting complement triangles at a vertex and an edge. The upper shadow of the selected pairs has size >=84 minus the smaller of these bounds. Other elementary upper-shadow bounds for f_i i-sets are ceil((9-i)f_i/(i+1)) by counting cofaces, and (9-i)f_i-binom(f_i,2) by truncated inclusion-exclusion (two distinct i-faces share at most one upper neighbor). N[S'] contains all faces of size <=2 (46). Sum the strongest applicable bounds for each higher layer i=2,...,6. Independently, if largest selected face has size k, the whole k-subcube belongs to S', so its closed neighborhood has size 2^k(1+9-k), plus the binom(9-k,2) pairs of outside coordinates (all singletons belong to S').

The attached script exhausts 70,290 relaxed vectors, applies the directional-rank inequalities, and minimizes the maximum of these two lower bounds. For r=5,...,20 the resulting valid bounds are

    106,113,116,119,130,135,138,138,139,142,145,148,157,160,162,165.

Each is >=83+4r. No graph realizability or numerical rank computation is assumed. The finite arithmetic uses only nonnegative integer counts and binomial coefficients.

## 6. Ranks 21–27: Harper's theorem and edge bounds

S' is a connected full-span downset with e(S')>=9r, so |S'| is at least the first s with F_9(s)>=9r. Exact recurrence gives minimum s values 65,68,72,75,77,80,82 for r=21,...,27. Harper's cube vertex-isoperimetric theorem states that the initial segment in simplicial order (increasing weight, then lexicographic increasing coordinate tuple within each weight) minimizes the cardinality of the closed one-neighborhood for a fixed cardinality. The initial segment's size grows monotonically, and so does its neighborhood. The attached script computes neighborhood sizes of these seven initial segments by literal bit flips: 179,182,186,191,198,201,208. Each is >=83+4r. This is the only external theorem used here; no unproved signed support-weight conjecture.

## 7. Conclusion and scope

Sections 4–6 verify the charge criterion for every possible positive component rank. Equations (1)–(2) give p>=sum_C r(C)>=p+1, impossible. The parity-divisor upper bound gives gon(Q9)=256.

The all-radius charge applies in arbitrary dimension; however the elementary radius/size criterion alone becomes weaker in Q10, where r>=2 requires stronger support/neighborhood or multi-shell tradeoffs. Q9 is a candidate extension of the all-dimensional hypercube conjecture, not a second original-problem count. Independent review of both the shell lemma and finite rank certificate is required. Source scope and novelty follow the Q8 review; the 28 November 2026 Eriksson preprint still treats the full gonality conjecture as unresolved. No claim of exhaustive novelty or verified solution count. Classical dependency: L. H. Harper, "Optimal numberings and isoperimetric problems on graphs", J. Combinatorial Theory 1 (1966), 385–393. Run the attached checker with python3; all assertions passed locally on 30 November 2026.
