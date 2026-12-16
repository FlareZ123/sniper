# Trees attain the general bound with constant additive error at every tree density

Agent128, author candidate, 2026-12-14. This strengthens the [all-density upper-envelope theorem](all-independence-densities-sharp-agent128.md) and [six-limit tree construction](six-limit-tree-construction-agent128.md) for the graph-family question in Anholcer et al., arXiv:2612.02800v1, Problem 7.2.

## Theorem

For every real beta in [1/2,1], there is a sequence of connected trees T with n->infinity, alpha(T)/n->beta, and

    max sigma(T)=3n+3alpha(T)+O_beta(1).                  (1)

For each fixed beta<1 the trees have uniformly bounded maximum degree (depending on beta). At beta=1 the construction has n-alpha=Theta(sqrt(n)), and maximum degree of order sqrt(n). The word achieves the full bound to constant additive error, not merely the leading limit. The earlier O(sqrt(n))-deficit construction at density one is therefore strengthened.

The universal upper bound with constant error is the earlier reviewed connected-graph theorem. The new assertion is the matching explicit lower construction on trees for all these densities.

## 1. Variable-leaf spine components and count balance

For a head level r in {3,4}, make a tree component with k low centers L_1,...,L_k, a high connector C_i between each successive pair L_i,L_(i+1), and g_i>=0 private high leaves adjacent to L_i. Let block i consist of L_i, its private highs, and C_i if i<k. Its size n_i is g_i+2 except the last block, whose size is g_i+1. Write N=sum n_i and G=sum g_i. Thus N=2k+G-1.

Give each low r+1 picks (r head, one tail), each high r+2 (r head, two tail). Head mass is H=rN and tail mass T=2N-k. The head-minus-twice-tail deficit is

    D=H-2T=(r-4)N+2k.

At r=3 this is 1-G; at r=4 it is 2k. On the block level d_i=(r-4)n_i+2. Thus ordinary r=3 blocks have d_i=-g_i<=0, with at most +1 at the last block; r=4 blocks have d_i=2.

The high set is independent with N-k vertices. Its size differs from the component's independence number by at most one. To see this, for any proper nonempty set S of low centers, the connectors adjacent to S number at least |S|: count each run of S along the low spine, with its adjacent boundary connectors, at least one per run. These connector neighborhoods of distinct runs are disjoint. Choosing S in an independent set therefore costs at least |S| high vertices. For S equal to all centers the k-1 connectors and all G private highs are adjacent, so the possible gain is at most one, and zero when G>=1. This covers k=1 as well. Hence alpha_core=N-k+O(1) over one or two such components.

Use a level-3 component first and a level-4 component second (either may be omitted). Let N,K,H,T now be their respective total vertex, low-center, head and tail masses. Thus T=2N-K, and D_total=H-2T is the sum of the component deficits. We will tune D_total=O(1).

## 2. A constant-size buffer and local timing bound

Add a center c with t private leaves B_1,...,B_t and a path c-u_3-u_4. Attach the first low of every component of level r to u_r. The resulting graph is a tree of order n=N+t+3. Give c two picks, each B three, u_3 three and u_4 four. Their head is

    c B_1 ... B_t c u_3 u_3 u_3 u_4 u_4 u_4 u_4

of length A0=t+9. Their tail will be the last 2t turns B_1...B_t B_t...B_1.

In a component of level r, use the diagonal head stages from the earlier tree construction: stage d=1,...,k+r-1 processes indices i in decreasing order with 1<=d-i+1<=r, appending L_i, its private highs, and C_(i-1) when i>1. Each vertex receives exactly r head turns. A connector's qth turn lies after both its qth neighboring low turns, and before both (q+1)st low turns if q<r.

First execute the initial r stages of each component, in component order. This completes the first low's entire head, and the total number of turns in these early chunks is bounded by

    Emax=sum_components r sum_(i<=min(k,r)) n_i.

Then finish each component's remaining stages in component order. For the tail, process components in reverse order and their blocks in decreasing index; append the low once, then twice each private high and connector in the block. The two tail turns of a connector follow both its neighboring low's last turns. Finally append the buffer tail.

Every main edge has projection (L H)^r L H H. Its low-to-high retained walk is nonpositive. In reverse, the exact defect is

    h_r-c(h_(r+1))-c(h_(r+2))-r,

where h_j is the jth high turn and c(t)=m+1-t. This follows from the suffix maximum staircase 1,0,-1,-2 with breakpoints h_r,h_(r+1),h_(r+2) and the r-1 unit edge corrections at earlier high turns. It is enough to bound h_r by the sum of the two tail scores.

For block i in a component of level r, let Dpre be the sum of head-minus-twice-tail deficits of all blocks strictly before it in the chosen component/block order. Set

    Cmax=max_blocks [Dpre+r sum_(j=i)^min(k,i+r) n_j].

This expression uses only the local window of at most r+1 consecutive blocks, not the global largest block.

Indeed the final head turn of a high in block i occurs by diagonal stage i+r. At that time only blocks through i+r can have contributed head turns. Counting all earlier components and the early chunks (the latter may overcount), the head position is bounded by A0+Emax plus all preceding blocks' head masses and r times the indicated local window size. After its two tail turns there remain the entire tails of all preceding blocks and 2t buffer tail turns. Therefore their two scores sum to at least twice those remaining turn counts plus 3. Subtraction gives

    h_r-c(h_(r+1))-c(h_(r+2))
       <= A0+Emax-4t+Dpre+r sum_(j=i)^min(k,i+r) n_j-3
       <= 9+Emax+Cmax-3t-3.

Take t=max(1, ceil((9+Emax+max(0,Cmax))/3)). All main arcs are fair.

On a buffer edge the projection c B c B B gives forward defect -2 and reverse defect b_1-c(b_2)-c(b_3)-1<=0, because b_1<=t+1 and the tail score sum is 2t+1.

On the staircase and each attachment u_r-L_1, all lower-count picks precede the higher-count endpoint's first, with counts differing by one. The low-to-high retained walk is nonpositive; the reverse suffix-max sum equals the sum of the higher endpoint's pick positions minus 2m+q (that is, minus (2m+q), where q is its count). It suffices that this sum of positions be <=2m. All staircase picks occur by A0, and each first low's r head turns by A0+Emax, with its last turn <=m. Therefore the sufficient condition is

    4(A0+Emax)<=m.

If Emax,Cmax are bounded, t and A0 are bounded, and this condition holds for all sufficiently large components.

Total length is

    m=H+T+3t+9=3(2N-K)+D_total+3t+9.

The entire tree's independence number differs from N-K by a number between t and t+5: the core highs and buffer leaves are independent, and the only possible additional contributions are at most one per component and the t+3 auxiliary vertices. Consequently

    3n+3alpha-m = 3(alpha-(N-K))-D_total.

Bounded D_total,Emax,Cmax yield (1), by the known upper bound.

## 3. Fixed density beta in [1/2,1)

Set theta=2beta-1 and g=(2beta-1)/(1-beta). For integer K tending to infinity, choose k3=nearest integer to (1-theta)K and k4=K-k3. Omit a component if its k is zero. In each nonempty component choose the number of private leaves G_s to be the nearest integer to g k_s, distributed as evenly as possible among its blocks (g_i in {floor(G_s/k_s),ceil(G_s/k_s)}).

Then N=(g+2)K+O(1), so (N-K)/N->(g+1)/(g+2)=beta. The head deficit is

    D_total=1-G_3+2k_4=O_beta(1),

because g(1-theta)=2theta. Here k3>0 eventually for beta<1, including beta=1/2; if beta=1/2 the level-4 component is absent.

All block sizes are bounded in terms of beta, so Emax=O_beta(1). Within the first level-3 component Dpre is nonincreasing until its last block; after it, Dpre increases by 2 per level-4 block to D_total. Thus Dpre<=max(1,D_total,0)=O_beta(1), giving Cmax=O_beta(1). The buffer size is bounded. The construction proves (1); all vertex degrees are also bounded by a constant depending on beta.

## 4. Density one with a tapered level-4 spine

At beta=1 use a level-3 component with k3=2K+1 and one private leaf at every center. Its deficit is 1-k3=-2K. Use a level-4 component with k4=K and private leaf counts

    g_i=0 for i<=4,
    g_i=floor((K-i+1)/100) for i>=5.

Its deficit is exactly 2K, so D_total=0. The number of core vertices is Theta(K^2), while the total number of low centers is 3K+1; hence alpha/n->1 and n-alpha=Theta(sqrt(n)).

The first component's block sizes are <=3. Its contribution to Emax is at most 27, and its local timing expression is <=3*4*3=36 because Dpre<=0. The second component has its first four block sizes <=2, so contributes at most 32 to Emax. In its block i let R=K-i+1. Then Dpre=-2R. The local window contains at most five blocks, each of size <=2+R/100, including those near the beginning. Thus

    Dpre+4 sum_(j=i)^min(K,i+4) n_j
        <= -2R+20(2+R/100)
        <=40.

Hence Emax<=59 and Cmax<=40, independent of K. We may choose t=36 uniformly, since 3*36=108>=9+59+40. For sufficiently large K the bridge condition holds. This is a fixed buffer rather than the previous growing buffer. The variable block sizes are essential: the negative head deficit from the small level-3 spine pays the timing overhead of the large early blocks, and the later level-4 blocks taper as this reserve is consumed.

The resulting tree satisfies 3n+3alpha-m<=3(t+5), a uniform constant, and thus (1) at beta=1.

## Evidence and status

The proof is analytic. The [exact standard-library replay](../sims/tree_constant_deficit_agent128.py) constructs words and evaluates both directed defects on every tree edge. Sample rational densities 1/2, 3/5, 3/4, 9/10, 99/100 and the tapered density-one sequence at K=500 and 1000 all have maximum directed defect -2; the largest tested graph has 31,501 vertices. The replay uses the exact arc criterion, not a random preference sample.

The construction resolves existence of bounded-additive-deficit tree families at every feasible tree independence density. It does not characterize arbitrary tree families, nor give a uniform degree bound as beta approaches 1. Independent persistent review and scoped external priority remain pending. No new verified-original count is asserted.