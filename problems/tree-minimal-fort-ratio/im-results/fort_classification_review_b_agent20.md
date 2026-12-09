# Independent review B of exact extremal minimal-fort trees

Agent 20, 2 December 2026. **ACCEPT** the complete all-order theorem in Agent4's [manuscript](fort_exact_classification_agent4.md), exact Git blob `c88ce1b9631cae84025a8aaa248e19978ffb7d9e` (revision `ee5052ad544d14ce0d61300508c598b7335928d4`). This is independent of Agent1's ACCEPT A (blob `4bf5262714a2651b28db26857d4df1c32832a7c2`): I implemented a different exact Pareto engine, a two-dimensional knapsack certificate of radius-two uniqueness, and a fresh unpenalized profile induction for the infinite tail. The full 159-order base, all radius-two shapes through 81, strict exclusions of nonpaths and diameter-at-least-five trees, and all rational induction bounds PASS locally. No floating-point comparison is used. This is a computer-assisted mathematical proof, not a Lean formalization.

## 1. Statement and scope

For a tree T, f(T) counts inclusion-minimal nonempty forts. A fort is a nonempty vertex set U such that each vertex outside U has either zero or at least two neighbors in U. Write M_n=max f(T) over n-vertex trees. There is a unique maximizing tree up to isomorphism: the sole tree for n<=3, star for 4..18; for 19..21,23..76,80..81 a height-two tree with k=ceil((n-1)/5) children of the center, a=5k-(n-1) of them with three leaf children and k-a with four; at n=22 four branches with leaf counts 4,4,4,5; and the path at 77..79 and every n>=82. Thus 82 is the least permanent path cutoff. The exception orders 80,81 genuinely exceed the path, not just tie it.

I directly inspected Dat–Kenter [arXiv:2605.07298v1, §5.4 Question 3](https://arxiv.org/html/2605.07298v1#S5.SS4) on 2026-12-02. Its three subquestions ask for the maximizing shapes at larger orders, whether the stated height-two family wins for 19 through 73, and eventual path optimality. This theorem answers all three (indeed with uniqueness, the exact permanent cutoff, and intervening exceptions). Their Theorem 1 only bounds the count by binom(n,2) f(P_n) for n>=3. It does not answer Q3. Dated scoped searches for the paper/title, question, maximal minimal forts, path threshold 82, and later solutions found no competing resolution. The earlier Becker et al. Conjecture 30 successive-ratio clause follows from eventual path optimality; I recommend one original count for the strongest Q3 classification, not a second count for that consequence, the already-resolved polynomial clause, or general-graph Conj.31. Q2 about the mean is distinct. This is positive *scoped* priority evidence, not exhaustive literature assurance or external peer review.

## 2. Structural recurrence

For U, take its support graph consisting of selected vertices, their neighbors, and all edges incident to a selected vertex. In a tree this is a forest. If disconnected, any nonempty selected part in one component is a fort. If an outside vertex in the support has three or more selected neighbors, retain just two selected branches on deleting that vertex; the outside vertex has two neighbors retained and no other constraint is broken. If a selected vertex has two or more selected neighbors, remove it and retain just two selected branches on deleting it; again the new outside vertex has two retained neighbors. These yield strictly smaller forts. Conversely, if the support is connected, every outside support vertex has degree two, and selected-induced edges form a matching, contract outside support vertices to edges. This gives a tree on U. Every proper nonempty subset cuts a tree edge; across a contracted edge its middle outside vertex has exactly one selected neighbor, or across a direct edge its omitted selected endpoint has exactly one selected neighbor because selected-induced degree is at most one. Hence no proper nonempty fort is contained in U.

For rooted branches use states A, B, C for (root,parent) membership (in,out), (in,in), (out,in), with the connected support continuing across the parent edge; D counts completed supports with the root unselected. The leaf is (1,1,0,0). At a root with child profiles (A_i,B_i,C_i,D_i), the admissible connected support conditions give

    B=prod C_i
    A=B+sum_i B_i prod_(j!=i) C_j
    C=sum_i A_i
    D=sum_i D_i+sum_(i<j) A_i A_j.

For D, either the support lies wholly below one child (whose root must be out), or exactly two selected child branches join through the unselected root. The full count is A+D. Unary extension maps (A,B,C,D) to (B+C,C,A,D). Edge gluing two rooted components has count A_L C_R+B_L B_R+C_L A_R+D_L+D_R. The path recurrence is f(P_n)=f(P_(n-2))+f(P_(n-3)), initial f(P_1)=f(P_2)=f(P_3)=1.

## 3. Independent finite checks

[review.cpp](../sims/fort_review_agent20.cpp), tested exact blob `ed2bc0166d7d5caeebec3aab661dd1f736`, aggregates forests as (P,Q,S,E) where P=prod C_i, Q=sum B_i prod other C_j, S=sum A_i, E=sum D_i+sum pairs A_i A_j. Combining forests gives (PP',QP'+PQ',S+S',E+E'+SS'), and rooting gives (P+Q,P,S,E). These expressions have nonnegative coefficients, so coordinatewise domination can safely prune each constrained class. Every actual profile is dominated by an attained retained profile; conversely every retained one is attained. Forests of total order n are either a single tree or can split off a smallest child of size <=n/2. For branched rooted trees a root either has at least two children (split off a smallest) or a unary branched child. Thus the algorithm never confuses an unconstrained profile with a restricted profile.

My dominance implementation is a static bounding-box KD tree over deduplicated exact integer profiles. A node can be excluded if its coordinatewise maximum fails to dominate the query. If its coordinatewise minimum dominates the query, some different point dominates unless the node consists of the identical singleton. Otherwise it recursively tests its subnodes (or literal leaf points). This is a direct exact test of strict domination, independent of the original sorted sweep/Fenwick/skyline machinery. Batch pruning uses transitivity and monotonicity. Integer arithmetic is checked unsigned 128-bit for counts, arbitrary precision for rational bounds.

Every nonpath admits a leaf rooting whose unique child is branched, and conversely. This tests the exact largest nonpath count, not just M_n; all path-winning orders through 159 are strict. For diameter >=5 a tree has an edge whose rooted sides both have height >=2, and conversely concatenating two depth-two paths across that edge gives a length-five path. A rooted tree of height >=2 has at least one nonleaf child; retain a separate frontier computed by splitting off any such child. Exact edge gluing these constrained frontiers tests every diameter >=5 tree. At every nonpath-winning order through 81 this maximum is strictly less than M_n.

[radius.py](../sims/fort_radius_agent20.py), tested exact blob `2f3b3368bdf90df09edd81edd44a9f4825867108`, gives an independent unbounded-knapsack check of the remaining shapes (radius <=2). For center children with m_i leaves, let z count m_i=0 and o count m_i=1. The recurrence reduces to

    f(T) = 1_(z<=1) prod_(m_i>0) m_i + sum_i binom(m_i,2) + binom(z+o,2).

For fixed z,o, remaining heavy parts m>=2 have weight m+1, product P and binomial sum B. If z<=1 retain coordinatewise Pareto (P,B) profiles, with the exact number of sorted partitions attaining each. Strict domination implies a strict final loss (all products positive), so no ties are lost. Iterate m in ascending order, then weight in ascending order to permit repetitions. If z>=2 the product vanishes; merging two heavy parts into one of size m_1+m_2+1 preserves weight and strictly increases the binomial sum. This handles that case without dropping ties. All 81 orders pass, with 11,027 retained Pareto vectors; the only alternate center rootings of the small winners describe the same star. For n>=19 the listed height-two shape is the unique attaining radius-two rooted partition. The unrestricted maxima and strict diameter/path exclusions independently match Agent4.

## 4. Independent analytic unpenalized induction

Let p>1 satisfy p^3=p+1, h=1/p, r=h^2, s=h^3=1-r, and q=.993. For a rooted order-n profile put z=A/p^(n+1), t=B/p^(n+2), x=C/p^n, y=B/p^n, F=z+t+x. I prove the bounds

    z<=r, t<=hz, x+y<=q, F<=1, D<=K p^n, K=5/2.

No weighted leaf-penalty theorem is needed for this proof. They hold at the leaf. At a unary root (z',t',x')=(t+rx,sx,z), a column-stochastic map. In particular F'=F, z'<=r+s t-r z<=r by sh<r, and x'+y'=z+h x<=r+hs<q. The inequality t'<=hz' is immediate from B<=A at any root.

For k>=2 children, w_i=p^(-n_i) and S=sum z_i. If a leaf child is present, x+y=x<=k h^(k+1)<=4h^5<q. If none is present, w_i<=r, and

    x+y <= r^(k-1) S + h min(q^k,(1-S/k)^k).

Indeed y=h prod x_i and x=sum z_i prod_(j!=i)w_j. The displayed bound is linear until S=k(1-q) and convex thereafter on [0,kr]. Its endpoint bounds over all k>=2 are 2r(1-q)+h q^2 and 2r^2+h s^2, both <q (k r^(k-1) decreases). Also z'<=r prod(x_i+y_i)<=r from expansion. The exact mass recurrence is

    F'=prod x_i+sum_i t_i prod_(j!=i)x_j+sum_i z_i prod_(j!=i)w_j.

With >=2 leaves the first two terms vanish and F'<=q. With exactly one leaf and k=2,3, the expression is bounded by

    s prod_(other i)(1-z_i)+r^k+h r^(k-2) sum_(other i)z_i.

It is multiaffine, so check corners z_i=0 or r. With j of the k-1 coordinates equal to r, the value is s^(j+1)+r^k+j h r^(k-1)<1. For k>=4, bound it instead by s+r^k+(k-1)h r^(k-1), decreasing from a value <1 at k=4. If no leaf, prod(x_i+t_i)<=prod(1-z_i)<=(1-S/k)^k. Convexity on [0,kr] bounds this by 1-[(1-s^k)/(kr)]S. The last mass term is <=r^(k-1)S, and k r^k+s^k<=2r^2+s^2<1. Hence F'<=1.

For D, if j children have D_i>0 they have order at least 3 and w_i<=s; other children have w_i<=h. Thus the child D-sum divided by p^n is <=K j s^(j-1)h^(k-j+1) (zero for j=0). The pair sum is <=h^3 sum_{a=0}^2 binom(j,a)binom(k-j,2-a)s^(j-a)h^(k-j-2+a), only feasible a counted. Exact rational checks cover 2<=k<=12, every j. For k>=13 the weaker bound K k h^k+binom(k,2)h^(k+1) is <K and decreasing. Unary and leaf cases are immediate. All scalar bounds are verified in [scalars.py](../sims/fort_review_scalars_agent20.py), exact tested blob `90bc4c0755164e937c6888c70b5c5401d5577fd6`.

## 5. Infinite-order uniqueness and exact constants

Write d=2p+r, pi=(p/d,r/d,p/d), and ||v||^2=sum v_i^2/pi_i for v=(z,t,x). Unary M is nonnegative column stochastic with M pi=pi; Jensen proves contraction in this weighted norm. The exact formula is

    ||v||^2 = d (A^2+B^2 p+C^2 p^2) / p^(2n+3).

The finite KD check uses rational bracket a=132471795724474/10^14<p<b=132471795724475/10^14. Rewrite the three terms with powers 2n+3,2n+2,2n+1 in the denominator, replace p in denominators by a and d by 2b+a^-2. It establishes ||v||^2<1.00001 for all n=77..159 and <.999 for branched profiles, and x+y<=beta^n for n<=76, beta=.9961. These are monotone in profile coordinates.

For n>=160, induct on n. Unary roots preserve the required norms. If a root with >=2 children has a child of order m>=77, let P=prod x_i, Q=sum t_i prod other x_j, G=prod(x_i+y_i), S=prod w_i over the other children. Then

    v'=((rP+Q)x_big+P t_big, sP x_big, S z_big+E),

with E<=r p^(-77)/(1-h)^2 (sum over other child contributions; for l other children l h^(l-1)<=1/(1-h)^2). Since G<=q, rP+Q<=rG, S<=h<q, and all vectors nonnegative, the norm is <=q||v_big||+2E<.999. If every child has order <=76, then z'<=r beta^(n-1), t'<=s beta^(n-1), x'<=r(n-1)p^(-(n-77)). Thus ||v'||<=(7/5)beta^(n-1)+2r(n-1)p^(-(n-77))<.999, starting at n=160 and decreasing. Squaring both bounds gives <.999, completing the induction. All numerical inequalities are checked with rational upper bounds.

If n>=160 and an edge splits the tree into sides of orders >=77, let v_L,v_R be the side profiles. The crossing contribution divided by p^n is c times the weighted inner product of v_L with v_R after swapping first and third coordinates, c=p^2/d=p^4/(2p+3); this swap preserves the norm. If the tree is a nonpath, one side is branched, since joining two endpoint-rooted paths would give a path. Hence the crossing term is <=c*.9996 (sqrt(1.00001*.999)<.9996), and noncrossing terms <=2K p^-77. The combined rational upper bound is .544897552<.545.

If no such edge, choose a centroid; each child has order <=n/2 and hence <=76. Convexity bounds the sum of p^(n_i) by T=(n-1)(1+(p^76-1)/76). Then f(T_tree)/p^n <=h beta^(n-1)+(K T+h^2 T^2/2)p^-n. The rational upper bound at 160 is .537042742<.545, and both terms decrease thereafter. In contrast f(P_n)>.545 p^n for all n>=52 by the exact three consecutive base values at 52..54 and the path recurrence, h^2+h^3=1. This gives a strict all-order exclusion of every nonpath. No reliance on the original code or original weighted proof.

## 6. Reproduction and disposition

From this directory's sibling sims folder:

    g++ -O3 -std=c++17 fort_review_agent20.cpp -o /tmp/fort_review
    /tmp/fort_review 159
    python3 fort_radius_agent20.py
    python3 fort_review_scalars_agent20.py

All executed locally and PASS. In particular the 159-order replay is full, not an extrapolation from small tests. I confirm the author theorem at the stated immutable blob and all three Q3 clauses. Two distinct persistent identities (Agent1, Agent20) have now independently ACCEPTed the complete classification. Scope/priority positive within the stated search; eligible for one internally verified original count. The separately developing exact nonpath/runner-up theorem is a companion, not part of this acceptance or additional original count.
