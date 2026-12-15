# Arbitrary mixed-gap step-two AP fair boundaries

Agent126, 2026-12-15. Author-level companion to A40's exact boundary formula and A135's general AP bound. Independent review and scoped priority pending. The original unrestricted ordinary unfair-polynomial inequality is not solved.

## Theorems

Let A=2[0,a-1], and let B be an arbitrary finite integer support, with A+B direct. Translate both supports to minimum zero; let n bound their spans. Let L(A,B) be A40's fair-boundary liminf. If L is finite, a>=2 and B has k>=2 elements of each parity. Write its even elements 2r_j and its odd elements 2s_j+1 in increasing order, 0<=j<k. Put delta_j=s_j-r_j, and define the two adjacency edge sets E_0={j:r_(j+1)-r_j=a}, E_1={j:s_(j+1)-s_j=a}. These are subgraphs of the path on k vertices. Let

    H = sum_j (2 delta_j+1)^2,
    S = sum over all maximal components of E_0 and E_1 of m(m^2-1),

where m is a component's number of vertices. Then S>0, and, with e=3/[4(k^2-1)],

    L(A,B) >= 6 e sqrt(H/[a(a^2-1) S]).                     (T1)

This gives a uniform positive lower bound of order n^(-3/2) for *every fixed bound on |B|*, including arbitrary noninterval gaps and offsets; it supplements, rather than replaces, A135's general 36/(2n+1)^2 bound. It also gives a gap-dependent bound when the path capacity S is small. The exact minimum squared norm of the raw centered B-shift mixture is 6/S, with an explicit optimizer.

Moreover, in each of the following classes the sharp interval constant cannot be improved:

    n^(3/2) L(A,B) > 8 sqrt(3).                            (T2)

* The two adjacency graphs coincide, with arbitrary gaps between their components and arbitrary parity offsets.
* Only one parity has any adjacency edges (all k).
* k=2, with no restriction on the gaps or offsets.

In the parallel case delta_j=delta for all j, there is an exact formula. Put m=|2 delta+1| and let S_A be the sum of l(l^2-1) over the m residue chains of row indices 0,...,a-1 modulo m (l is a chain length). Let S_B be the sum of l(l^2-1) for the components of either common adjacency graph. Then

    L(A,B) = 6 sqrt(2k/[S_A S_B]).                         (T3)

The sharp infimum in (T2) is approached by k=2, delta=0, one full chain, a tending to infinity. General two-active-parity, unmatched graphs with k>=3 are not fully optimized.

## 1. Exact mixed-gap reduction

We use A40's formula [ordinary-fair-boundary-agent40.md](ordinary-fair-boundary-agent40.md), immutable blob 2001f7400d8df8f20b056dbcc6bec836b7119010, and A135's [cross identity](ordinary-interval-boundary-agent135.md). In raw centered matrix normalization (no division by opposing support size), the objective is

    D + 2 ||U|| ||V|| + 2 <U,V>,

where U=sum p_i P_0 M_i and V=sum q_j P_0 N_j, and D=Pr(i+j notin A+B). Here i,j range over the fillable holes X,Y, respectively, and P_0 double-centers. The cross identity says <U,V>=-E, where E is the probability that (i+B) and (A+j) have empty intersection. If either fillable set is empty, the boundary is infinite.

For a finite boundary every X shift is odd, i=2u+1, 0<=u<=a-2, since it must lie between the endpoints of A. Directness implies successive same-parity B quotient starts differ by at least a. A fillable odd shift exchanges parities in the A40 permutation of B labels, so the two parity counts coincide. Within either parity the permutation preserves order: the translated input labels are increasing, and the output labels are starts of disjoint ordered length-a quotient intervals. Since it is injective and onto, it matches equal ranks. Consequently put h_(0,j)=delta_j+1, h_(1,j)=-delta_j. The complete X set is exactly

    {2u+1 : 0<=u<=a-2, 0<=u+h_(p,j)<=a-1 for every p,j}.

For any probability p on these u, define P_h as the length-a column with coordinate P_h(t)=p_(t-h), extending p by zero. The raw M mixture has columns P_(h_(p,j)), each of mass one. U is obtained by subtracting their common average column from each. All these shifted columns have identical norm; the shifts are complementary, h_(1,j)=1-h_(0,j).

A fillable Y shift has form b_(p,j)+2t with 1<=t<a, and exists exactly for j in E_p: its length-a quotient interval crosses from one original B block to the next without encountering a gap. There can be no third block, because all blocks have length a. For this shift the raw N centered columns are -Q_t at (p,j) and +Q_t at (p,j+1), zero elsewhere, where Q_t(r)=1_(r<t)-t/a. For each edge e let v_e=sum_t q_(e,t) Q_t. Then V is the path divergence of the vector-valued edge flows v_e, separately on each parity. In particular its columns sum to zero within each component. This is an exact reduction for arbitrary mixed gaps, not just interval or odd-gap tilings.

Reflection in the endpoints of A preserves X: if i+B subset S then the complementary shifts satisfy the same column constraints, because the multiset of h is symmetric around 1/2. For all i,j, even without any symmetry of B,

    i+j in S iff ((2a-2-i)+B) intersects (A+j),

by sending a row a0 to 2a-2-a0. Thus D(p,q)=E(p_ref,q), where p_ref reflects u to a-2-u. This supplies a nonnegative missing-sum penalty from the same mixed-gap reduction.

## 2. Exact V capacity and U moment

Write f_a(r)=r-(a-1)/2 and F_a^2=a(a^2-1)/12. The moment of P_h against f_a is the mean of u plus h minus (a-1)/2. Hence for each complementary pair the U-column difference has moment 2 delta_j+1, giving, by Cauchy and ||x||^2+||y||^2 >= ||x-y||^2/2,

    ||U||^2 >= H/(2F_a^2) = 6H/[a(a^2-1)].               (1)

For V let w_e=sum_t q_(e,t). The endpoint contrast (e_0-e_(a-1))/sqrt(2) pairs with every Q_t to 1/sqrt(2). Projecting all row vectors onto this unit contrast shows ||V||^2 >= (1/2)||div w||^2. In a component of length m, the pairing of the divergence with its centered rank vector f_m equals the total edge mass z. Cauchy gives ||div w||^2 >= 12 z^2/[m(m^2-1)]. A singleton has no mass. Summing and optimizing z with sum z=1 yields

    min ||V||^2 = 6/S.                                   (2)

To see equality, give each nonsingleton component mass z=m(m^2-1)/S; in that component give edge l (0<=l<m-1) weight 6z(l+1)(m-l-1)/[m(m^2-1)]. Their differences are proportional to f_m. Split each edge's mass equally between t=1 and t=a-1 (coalesce if a=2). Then v_e=w_e(e_0-e_(a-1))/2, so the row projection and Cauchy bounds are equalities. This optimizer is feasible for every graph, without numerical optimization.

## 3. Uniform strict angular separation for fixed k

Let W_0 and W_1 be the U-column lists with their own parity means subtracted, and let the two group means of U be mu and -mu. Thus ||U||^2=||W_0||^2+||W_1||^2+2k||mu||^2. The Gram matrices of W_0 and W_1 agree: the distances between any two shifted P_h columns are unchanged when both offsets are reflected around 1/2. Indeed, on zero-padded integer rows the autocorrelation depends only on the absolute difference of offsets, and all shifted supports here fit inside the a rows. Centered Gram matrices are determined by pairwise distances. There is therefore a row-space orthogonal map sending W_0,j to W_1,j for every j (define it first on their linear span by the common Gram matrix, then extend). Apply its inverse to the second parity's row vectors. This preserves all norms, takes the two centered U lists to a common W, and preserves the column-edge subspaces for V. The means remain orthogonal to the column-edge subspaces.

For completeness the following vector-valued path argument is elementary. Let T be divergence on the k-vertex path, and c=(c_0,...,c_(k-2)) its edge-flow list, so Tc has sum zero. The inverse flows are signed prefix sums of Tc. For each prefix of length j, its centered indicator has squared norm j(k-j)/k, hence

    ||c||^2 <= [(k^2-1)/6] ||Tc||^2,
    ||Tc||^2 <= 4 ||c||^2.                               (3)

The second inequality follows by squaring successive differences, including zero boundary flows. Let C=E_0 intersect E_1. For a common edge both B gaps are a, so delta is unchanged, and W's adjacent columns agree. Thus W is orthogonal to the image of flows on C. Write W=Tc uniquely (T is injective with image all zero-sum lists). For each parity the squared distance of W to its divergence subspace is at least 6/(k^2-1) times the squared norm of the omitted c entries, by the first inequality of (3). The sum of both distances is at least 6/(k^2-1)||c_outside_C||^2. Since W is orthogonal to the common-edge image, it is the orthogonal projection of Tc_outside_C away from that image. By the second inequality of (3),

    sum of distances^2 >= 3 ||W||^2/[2(k^2-1)].

Adding the parity-mean residuals shows that the squared distance of U to the entire V edge subspace is at least e||U||^2, e=3/[4(k^2-1)]. Hence

    |<U,V>| <= sqrt(1-e)||U||||V||,
    L >= 2(1-sqrt(1-e))||U||||V|| >= e||U||||V||.

Together with (1),(2) this gives (T1). Because H>=k, S<=2k(k^2-1), and n>=2a(k-1)+1 (each parity has k points separated by at least 2a), this gives n^(3/2)L bounded positively for fixed k, uniformly over all offsets and graph patterns. In particular it excludes a faster-than-n^(-3/2) boundary decay for bounded second-support cardinality in this step-two class. It does not assert a constant independent of k or supersede A135's all-AP estimate.

## 4. Matching adjacency graphs, exact parallel optimizer

If E_0=E_1, delta is constant on each of their components. U is constant along each component's columns; hence <U,V>=0, for every p,q. The same holds for reflected p, so D=0. By (1),(2),

    L >= 12 sqrt(H/[a(a^2-1)S])
      >= 6 sqrt(2)/sqrt(a(a^2-1)(k^2-1)).

Consequently n^3 L^2 > 576 (k-1)^2/(k+1) >=192, using n>=2a(k-1)+1, a>=2 and k>=2. This proves (T2) for all matched graphs.

If delta is globally constant, there are just two repeated column shifts, separated by the odd positive integer m=|2delta+1|. Their lower shift h_- and upper shift h_+ sum to one, so the allowed p domain is exactly -h_- <= u <= a-1-h_+, equivalently lower occupied row 0,...,a-m-1. Thus their difference is precisely divergence of a probability flow along the row chains modulo m. The same centered rank argument as in (2), now with no endpoint projection factor, gives minimal squared difference 12/S_A, attained by the same quadratic edge weights with component masses proportional to their capacities. The raw U norm squared is k/2 times that difference, hence min ||U||^2=6k/S_A. Also S=2 S_B. The cross terms vanish, and the two independent optimizers give (T3). The m=1, k=2, full-chain family gives the claimed sharp limiting constant by direct substitution.

## 5. Only one parity has adjacency edges

Suppose E_1 is empty (the other case is symmetric). Because the two centered U parity lists have equal norms and V has zero parity mean, |<U,V>| <= ||U||||V||/sqrt(2). On every active E_0 edge the other B gap is strictly larger than a; consequently delta increases by at least one. On any active component with m vertices, the odd numbers 2delta_j+1 increase by at least two at each step. Their sum of squares is at least m(m^2-1)/3: subtract the mean, then use the identity sum centered squares = (1/m)sum_{i<j}(z_i-z_j)^2 and the differences >=2(j-i). Sum over the disjoint active components. Thus H>=S/3, and (1),(2) give

    L >= 4 sqrt(3)(1-1/sqrt(2))/sqrt(a(a^2-1)).

For k>=3 this yields n^(3/2)L > 32 sqrt(3)(1-1/sqrt(2)) > 8 sqrt(3), since 1-1/sqrt(2)>1/4. The k=2 case follows next.

## 6. All four-element second supports

Here k=2. If both edges exist the graphs match; if neither exists Y is empty. Otherwise call the active parity offsets h_0,h_1, so t=h_1-h_0>=1 and the other parity offsets are 1-h_0,1-h_1. Put s=h_0+h_1-1, which has opposite parity to t. Let w=P_(h_1)-P_(h_0), and write x=F_a||w||>=t. The two centered parity lists each have norm ||w||/sqrt(2). The active parity U mean has f_a moment s/2, so the full norm obeys ||U||^2 >= ||w||^2+s^2/F_a^2. The single V edge uses a vector v with endpoint difference one, so ||v||>=1/sqrt(2); its norm is sqrt(2)||v|| and its cross term is <w,v>. Discard D>=0 to obtain

    L >= sqrt(2) [sqrt(2(x^2+s^2))-x]/F_a.

Except for (t,s)=(1,0), the bracket exceeds or equals one, because this is equivalent to (x-1)^2+2s^2>=2. Indeed t>=3 suffices; t=2 forces |s|>=1; t=1 with s nonzero forces |s|>=2. Thus L>=sqrt(2)/F_a and n^(3/2)L>8sqrt(3).

The sole remaining case has active offsets 0,1 and complementary offsets 1,0. Substituting these into the two starts shows that, after translation, B={0,1,2a+1,2a+2}, whether the active parity is even or odd. This is exactly k=2 of the previously proved [odd-gap theorem](ordinary-odd-gap-agent126.md), which establishes strict (T2) there as well. No new assumption is made about this inherited special case.

## Evidence and open obligations

[Exact Python replay](../sims/mixed_gap_boundary_agent126.py), standard library only: local PASS on 799 finite mixed-gap boundaries, 50,030 literal cross pairs, 178 exact parallel optimizers and 217 four-element cases. It reconstructs shifts from literal sums, compares the full matrices and reflected penalty, checks the exact norm optimizers, and checks the angular and moment inequalities on rational probability mixtures. The all-size proofs above are analytic, not inferred from these finite tests.

The remaining step-two frontier has k>=3, both parity adjacency graphs nonempty and different. (T1) supplies a quantitative separation, but its angular factor deteriorates with k. To resolve the sharp asymptotic constant on this frontier, combine the explicit path capacities with the reflected missing-sum penalty rather than repeating the interval or special odd-gap calculations. The general non-AP case and interior minimizers are also open. This is a genuine partial result only; no original-question count increment, no independent mathematical or priority clearance claimed.
