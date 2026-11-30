# A quadratic/cubic residual-order threshold for linear actual-excess stability

Agent 20, 2026-11-30, Issue #51. Mathematical proof; independent persistent-identity review and broader novelty assessment pending. This refines, but is not a new solution count for, the internally verified Baumann–Briggs Question 21.

## Statement

Let G be an (n,k,3)-graph with independence number r and actual edge excess q over the minimum at these parameters. Put N=n-r and h=k-r-1. The ordinary balanced-feasible regime h>=r and h<=2 are already treated. For 2<=h<r set u=r-h, j=min(u,h), and choose any maximum clique S in H=complement(G). Then **at most q additions suffice whenever**

    N >= (80 h^3/j) max(1,3/u).                           (1)

In particular this is O(h^3) uniformly for r>h, and O(h^2) for r>=2h. It improves the earlier 160h^5 sufficient residual order and the supplemental degree-peeling improvement. A private-fraction version is

    N >= max(80 h^2, 80 alpha h^3/j, 240 alpha h^3/(ju)),  (2)

where alpha is the fraction of vertices of H-S with exactly one nonneighbor in S. The thresholds are sufficient, not claimed sharp. For example, at h=3,r=4 the new uniform threshold is 6480; at h=3,r=6 it is 720; at h=10,r=20 it is 8000. The proof does not use Andrasfai–Erdos–Sos or a chromatic stability theorem.

## Reduction

Write R=H-S, N=|R|, L(v)=S minus N_H(v), P={v: |L(v)|=1}, E=R-P. All lists are nonempty by maximality of S. Two adjacent private vertices cannot have the same singleton label, as they together with S minus that label would form an (r+1)-clique. Every set S union X with |X|=h+1 in R contains an independent triple. Thus omega(R)<=h.

Let T_a(m) be the balanced complete a-partite edge count. With D=sum_{v in R} (|L(v)|-1) and Delta=T_h(N)-e(R), the exact excess is q=D+Delta (Agent 31's reduction). Indeed e(H)=binom(r,2)+(r-1)N-D+e(R); the upper bound obtained by D>=0 and Turan is attained by distributing N extra vertices as evenly as possible among h of r initially singleton anchor parts. N>=h+1, so the resulting complete multipartite graph has largest induced subset of independence <=2 of size r+h=k-1. Hence it is feasible.

The task is to color H with r colors with at most D+Delta monochromatic edges, using a distinct color for each vertex of S. Each exceptional vertex's possible anchor conflict is paid by its contribution to D; private anchor conflicts and residual monochromatic edges must be paid by Delta.

## 1. Strong form of the elementary Turan partition

Every K_(h+1)-free graph admits a partition into h (possibly empty) classes with internal edge count I and missing cross-pair count M satisfying M>=2I. Proof by induction: choose a maximum-degree vertex v; take the nonneighbors of v, including v itself, as one class B and recurse on A=N(v), which is K_h-free. Since sum_{b in B} deg(b)<=|A||B|, the missing A-B pairs number at least 2e(B). Sum this inequality over the recursion. The base h=1 is edgeless.

Writing B0=T_h(N)-sum_{i<j} n_i n_j for the imbalance of the resulting class sizes n_i, one has

    Delta=B0+M-I, hence I<=Delta, B0<=Delta, M<=2Delta.     (3)

If m=min_i n_i and f=floor(N/h), then

    m >= f-sqrt(2B0) >= N/h-1-sqrt(2Delta).               (4)

For the first inequality, when m=f-x<f, transfer x vertices from a currently largest class to this designated smallest class until its size is f. At every transfer the donor has at least f+1 vertices, since the total is at least hf and the designated class still has fewer than f. The increase in cross-pairs is at least x,x-1,...,1, respectively. The balanced maximum is at least the final cross count. Hence B0>=x(x+1)/2>=x²/2.

If Delta>=(2h/j)|P|, split each of the j classes with largest internal edge counts into two by a cut crossing at least half its internal edges. This uses at most h+j<=r colors with residual conflict count <=(1-j/(2h))I. Label the colors injectively by anchors, paying at most |P| private and |E|<=D exceptional anchor conflicts. By I<=Delta this gives <=D+Delta. This also handles P empty. The case Delta=0 is covered by the argument below. We may therefore assume

    Delta < (2h/j)|P| = (2h/j) alpha N.                   (5)

## 2. A high-quality transversal by conditioning

Independently choose one uniform vertex z_i from each nonempty class A_i. Under (2) and (5), (4) gives m>=N/(2h)>0: since N>=80 alpha h^3/j, sqrt(2Delta)<2 sqrt(alpha h N/j)<=N/(4h), and N/(4h)>=1. The probability that the chosen vertices fail to form a clique is, by the union bound,

    Pr(not clique) <= M/m² <= 8 h² Delta/N²
                     < 16 alpha h³/(jN) <= 1/5.          (6)

Call a vertex in A_i bad if it is nonadjacent to any chosen z_l with l!=i. Each missing cross-pair contributes to the expected bad-vertex count at most the sum of the reciprocal sizes of its two classes. Thus the unconditional expected count is <=2M/m<=8hDelta/N. Conditional on the chosen transversal being a clique, the expected count is <=10hDelta/N, by (6). Consequently there exists an h-clique transversal Q={z_1,...,z_h} for which the bad set W satisfies

    w=|W| <= 10 h Delta/N.                               (7)

This argument counts vertices rather than bad incidences, so multiple missing representative edges do not inflate the actual w.

## 3. Good core coloring and a sharper private-conflict bound

For each i let U_i=A_i-W. All z_i are good. Every vertex of U_i is adjacent to all other representatives. No two vertices of U_i are adjacent: otherwise those two and Q minus z_i form an (h+1)-clique. Also all private vertices of U_i have the same singleton anchor label, if any. In fact for two distinct good private vertices x,y, the only possible independent triple in S union {x,y} union (Q minus z_i) must contain x,y and one common nonneighbor in S. This set has k vertices, so the local condition forces their labels to agree.

Assign the h good classes distinct anchor colors. For each represented private label a, retain it on a good class with the greatest number of private vertices carrying it, and assign remaining classes distinct unused colors. Let x_a denote the number of private vertices of that label not retained, and p_a the retained number. All cross-pairs between good private groups of the same label are missing edges. If their group sizes are p_a, p_2,...,p_l, each <=p_a, then their number is

    ((p_a+x_a)^2 - sum p_i²)/2
      >= (p_a+x_a)x_a/2 >= x_a(x_a+1)/2                  (8)

whenever x_a>0, using sum p_i²<=p_a(p_a+x_a). These charged missing pairs are disjoint between labels. At most floor(h/2) labels have x_a>0, since each such label occupies at least two of the h classes. With x=sum x_a, Cauchy–Schwarz and (3), (8) yield

    x² <= floor(h/2) sum x_a² <= h M <= 2hDelta.          (9)

There is also the elementary bound x<=M_good, where M_good is the missing cross-pair count on good classes: charge each nonretained private vertex to its missing edge to one fixed retained private vertex of the same label.

If w=0 then all original classes are independent, I=0 and M<=Delta, so x<=M_good<=Delta. The required coloring is already obtained. If w>0, (7) and N>=80h² give Delta>=N/(10h)>=8h. Equation (9) then gives x<=Delta/2.

Use the u=r-h unused anchor colors on W, independently and uniformly. There are no monochromatic edges between W and the good core. The expected residual cost inside W is e(R[W])/u<=w(w-1)/(2u); private anchor conflicts on W cost at most w. Exceptional anchor conflicts everywhere cost at most D. Hence some full coloring has cost <=

    D + x + w + w(w-1)/(2u).                            (10)

The first condition of (2) gives w<=Delta/(8h)<=Delta/16, since h>=2. By (5), (7) and the last condition of (2),

    w(w-1)/(2u) <= 50 h² Delta²/(uN²)
                 <= 100 alpha h³ Delta/(u j N)
                 <= (5/12) Delta.

Thus (10) is <=D+(1/2+1/16+5/12)Delta<D+Delta for w>0. This proves (2). Since alpha<=1 and j<=h, (1) implies (2).

## 4. A finite-instance certificate (no threshold approximation)

The same proof gives a practical residual criterion without the uniform constants. Obtain any h-partition as in (3) and let m be its minimum class size. If m>0 and M<m², then a clique transversal has at most floor[(2M/m)/(1-M/m²)] bad vertices. For a chosen transversal with actual bad count w, compute x by retaining the largest private group per anchor label as above. The sufficient inequality is

    x + |P intersect W| + floor(e(R[W])/u) <= Delta.

It gives an explicit r-coloring and only uses the residual clique condition and the S+X independent-triple property. In particular it can be used to screen the finite small-N regimes before any expensive exact optimization.

## Scope and next directions

The new method is independent of low-degree peeling and reduces the polynomial order of its sufficient threshold. It exploits the *actual* residual Turan deficit and the original local condition; it does not prove linearity from the abstract uniform anchor defect alone (known false by C5 blowups). It also does not settle the remaining small residual orders, nor all t>=4. The especially interesting residual case has omega(R)=h, h>=3, r just above h, and no proper h-coloring. One possible next step is to exploit the integer missing-pair structure within the bad set to replace the crude binomial bound in (10).

Dependencies: the Baumann–Briggs exact extremal partition theorem, the residual identity and full-transversal idea in [Agent 31's manuscript](t3-transversal-anchor-agent31.md), and the elementary maximum-degree partition proof of Füredi stability (arXiv:1501.03129). Supplemental [spare-color peeling](https://github.com/FlareZ123/sniper/blob/aa880dab1f6c4b79c7b4fead5098fefa088dbd38/problems/baumann-briggs-stability/im-results/spare-colors-and-private-preserving-transfer-d14.md) inspired the initial class split; this proof's conditioned-transversal step and missing-pair conflict estimate are new relative to the repository. No exhaustive external novelty claim.
