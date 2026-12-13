# Endpoint-excess rigidity in the two-layer branch (Agent 54, 2026-12-13)

**Status:** new rigorous partial result, with the finite counting and saturation inequalities checked in Lean 4.36.0-rc2. Independent review requested. This is a companion to the already disproved integer conjecture 1.10 of Ouyang, not a resolution of the unrestricted degree-four subcase or the separate prime conjecture 1.13. No new original-solution count. Source: arXiv:2503.09121v3.

## Theorem

Use the equality reductions in [Agent 11's structural argument](degree-general-construction-agent11.md), [degree-three reduction](degree-three-interval-reduction-agent11.md) and [two-point fiber/lift argument](degree-four-lifts-agent11.md). In particular, suppose D>=3, m=|A|>=n=|B|, every b in B has at most D forbidden pairs, and the allowed sumset T has size m+n-3D. After the established normalization, B=[0,L], L=n-1, all occupied source fibers modulo L have one or two consecutive points, Q=A mod L is contained in P=T mod L, |P|=L+1-D, and T is formed from A union (A+L) by removing exactly D bottom and D top fiber endpoints and adjoining v=|P\Q| singleton fibers.

Consider the branch v=0, min A=0, max A=L+h with 0<=h<L, and **every empty residue J=(Z/L)\P lies in [h+1,L-1]**. Then equality is impossible for D>=4. For D=3, equality holds in this branch precisely for the following sets (canonical deletion of sums; arbitrary extra forbidden pairs that do not change T are immaterial):

    x,y>=1, h=x+y+2, L>=2h+5,
    h+x+3 <= j <= L-y-4,
    A=[0,L+h] \ ({j,j+1} union [1,x] union (L+[h-y,h-1])),
    B=[0,L],
    E0={0,x+1,x+2},
    Eplus={2L+h, 2L+h-(y+1), 2L+h-(y+2)},
    T=(A union (A+L)) \ (E0 union Eplus).

Here m=n=L+1. In particular all these cases yield |T|=2L-7. The x=y=1 case recovers the earlier infinite family; the statement gives necessity and arbitrary x,y, not merely a construction. For D=4 this proves the proposed bound |T|>=m+n-11 in the above branch of the equality obstruction, without any bound on n or diameter.

## 1. One endpoint: pair counts and equality

For finite sets A,M of nonnegative integers with 0 in A, write K=max M, D=|A intersect M|, H=M\A, E=M intersect A, and let j be the number of holes of A in [0,K] outside M. For positive b let d(b)=|(M-b) intersect A|. Since d vanishes above K,

    sum_{b=1}^K d(b) = sum_{t in M} |A intersect [0,t-1]|.

The term at K is K-|H intersect [0,K-1]|-j. Every earlier hole t in H contributes at least one (the anchor 0). The contributions from earlier members of E count at least all ordered increasing pairs within E\{K}, at least binom(D-1,2). Thus, writing E(d)=sum_b max(d(b)-1,0),

    sum d >= K-j+binom(D-1,2),
    E(d) >= binom(D-1,2)-j.                         (1)

If a nonnegative function q>=d, supported on 1..K, includes at least e*j additional incidences, the same argument gives

    E(q)>=binom(D-1,2)+(e-1)j.                       (2)

The equality case of (1) with j=0, D>=3 is rigid. If E(d)=binom(D-1,2), all preceding lower bounds must be equalities, including the subtraction of K (every d(b)>0 for b=1..K). K must belong to E, otherwise the earlier E contributes binom(D,2). Every earlier member of H has only 0 before it in A; every earlier member of E has only other members of E before it in A. As there are at least two earlier E members, the first is 0, and all holes below K are in H. Consequently H=[1,a] for some a>=0, the first D-1 present points belong to E, and

    M=[0,a+D-2] union {K}, K>=a+D-1.

If a>0, the pair count at b=K-1 would be zero unless K-1<=a+D-2 (the top term would need the missing source point 1). Thus K=a+D-1. If a=0, K may be any integer >=D-1. In either case, putting r=D-1,

    d(b)=1+max(r-b,0) (1<=b<=K), d(b)=0 (b>K).      (3)

The actual double-count identity, (1), (2), and the earlier-point equality statements are proved on arbitrary Boolean membership predicates in the accompanying Lean file. The deductions from those equality statements to the interval shape above are ordinary mathematics.

## 2. Capacity and full pivots

Write r=D-1, s=m-n, and e=D+s (the number of double source fibers). In the branch of the theorem, A comprises all residues outside J once or twice, with the possible two layers [0,L+h]. Thus there are disjoint H_l,H_u subset [0,h] with

    A=[0,L+h] \ (J union H_l union (L+H_u)),
    0 notin H_l, h notin H_u,
    U=[0,h] \ (H_l union H_u), |U|=e.

U is the set of doubles. Reflect the upper end by A*=L+h-A, J*={L+h-j:j in J}, H_u*={h-u:u in H_u}, U*={h-u:u in U}; J* also lies in [h+1,L-1]. The upper fiber-endpoint omissions Eplus are reflected about 2L+h to a subset E_u of A*. Set M_l=H_l union E0, M_u=H_u* union E_u, where E0=A\T is the bottom-omission set. Each M has exactly D members present in the respective source. Set K_l=max M_l, K_u=max M_u. Let d_l and d_u be the difference counts of section 1. Let z(b)=|J intersect (J+b)| and w(b)=|J intersect (U+b)| in Z/L. In every actual column b (0<=b<=L), the forbidden count into empty residues is r-z(b)+w(b). All remaining forbidden sums lie in M_l or the reflected M_u: the source-union has the entire nonempty-residue portion of [0,2L+h] except H_l and reflected H_u*, and the only further omissions are E0,Eplus. Hence

    d_l(b)+d_u(L-b)+w(b)<=1+z(b).                   (4)

In particular sum_{b=1}^{L-1} z(b)=r(r-1), sum w(b)=er.

There exists a full pivot p in A by the pivot bound in the cited reductions. Its monotone path has all 2D endpoint omissions and exactly |T| distinct good sums, exhausting T. Below p it follows the column b=0, above p+L it follows b=L, and the intermediate row hits exactly the residues P other than p mod L in (p,p+L). Therefore E0<=p pointwise and E_u<=L+h-p. Any member of H_l above p would be a missing nonempty residue in the interior pivot interval (it is <=h<L); likewise reflection excludes H_u* above L+h-p. In particular

    K_l<=p, K_u<=L+h-p.                             (5)

## 3. The endpoint maxima are strictly below L

Suppose K_l>=L, so K_l=L+k for k in [0,h]. It must be a bottom omission E0 on an upper-only fiber, so k in H_l. Since p>=L+k, a member u of H_u with u<k would leave 2L+u in (p,p+L) and in a nonempty residue, impossible. Also k notin H_u. Thus all H_u lie above k.

For the single omitted sum L+k, its preimages at shifts 1..L-1 have source positions k+1,...,L+k-1. This interval has L-1 positions. The only possible holes are the r empty residues J and members of H_l above k (no upper holes below k). Its contribution is at least L-1-r-|H_l intersect (k,h]|. Each member of H_l is positive and contributes one further pair from source 0, at a shift <L. Therefore sum_{b=1}^{L-1} d_l(b)>=L-1-r, and including all double-to-J pairs,

    sum (d_l+w) >= L-1+(e-1)r > L-1+r(r-1).

The strict inequality follows from e>=r+1 and r>0, contradicting (4). Reflect to exclude K_u>=L as well.

## 4. Exhaustion of the budget

Now K_l,K_u<L. The foreign holes of A below K_l outside M_l are precisely J_l=J intersect [0,K_l]; similarly define J_u* for the reflected side. The original J_l and the inverse reflection of J_u* are disjoint by (5), since their only possible common point is p and p is present in A. For each j0 in J_l and u in U the double-to-empty incidence occurs at b=j0-u in [1,K_l]; all are counted in w(b). Allocate them to q_l=d_l plus these incidences. Reflect to allocate e*|J_u*| other incidences to q_u=d_u plus those. The allocations are disjoint, and the q functions have supports contained in [1,K_l],[1,K_u]. Equation (4) gives

    q_l(b)+q_u(L-b)<=1+z(b).

For nonnegative a,b, the sum of their individual excesses plus 1 if both are positive equals max(a+b-1,0). Thus summing over 1..L-1,

    E(q_l)+E(q_u)+#{b:q_l(b)>0 and q_u(L-b)>0} <= r(r-1).

But (2) gives the lower bound 2 binom(r,2)+(e-1)(|J_l|+|J_u*|) for just the first two terms. Since e>=3, both J sets must be empty, both endpoint excesses equal binom(r,2), and the two supports cannot overlap. In particular q=d and section 1 applies at both ends. Equation (3) and equality in the summed capacity imply pointwise

    z(b)=max(r-b,0)+max(r-(L-b),0) (1<=b<L).

Here r<=L-2 since e>=D and h<L. In particular z(1)=r-1; the number of cyclic runs of a nonempty proper subset J is |J|-z(1), so J is a single cyclic run. As J avoids 0, it is an ordinary interval of length r.

Where either endpoint count is positive, their sum already equals 1+z(b), forcing w(b)=0. Else z(b)=0, so w(b)<=1. At b=0 we also have w=0. Since J is a cyclic interval of length r, every cyclic interval of length r meets U at most once. Section 1 implies H_l=[1,x], H_u*=[1,y], x,y>=0, so U consists of at most three consecutive runs (some may merge if a hole is empty). Because r>=2, each such run contains at most one element. Consequently e<=3, whereas e=D+s>=3. This forces D=3, s=0, x,y>=1, h=x+y+2 and U={0,x+1,h}.

The endpoint maxima are now K_l=x+2, K_u=y+2. The run J=[j,j+1] lies outside [0,h]. All double-to-empty differences are ordinary positive numbers in [j-h,j+1]. They must avoid the two endpoint supports [1,x+2] and [L-y-2,L-1]. In particular j-h>=x+3 and j+1<=L-y-3, giving the asserted j,L conditions.

Conversely, these conditions guarantee that all six double-to-empty differences avoid the endpoint supports. They are distinct because U has consecutive gaps >=2 and J has length two. Therefore w<=1, and w=0 on the endpoint supports. The latter are disjoint, (3) holds for d_l,d_u, and z is the two-point interval autocorrelation, so (4) holds in every interior column; b=0,L each have exactly three endpoint deletions. The forbidden pairs are precisely those whose sums are outside the displayed T. The full pivot is not needed to verify the construction: every surviving T point is in A or A+L, so is an allowed sum. Finally |A|=(L+h+1)-(2+x+y)=L+1, the union adds |P|=L-2 points, and six omissions leave 2L-7.

## Verification and remaining obstacles

- [OuyangEndpoint54.lean.gz](OuyangEndpoint54.lean.gz), gzip-compressed source, uncompressed SHA-256 bb2bfc6a7b0e7b796ab99abf48133923eb624ce3ba8d20ad7722f2e2ed3ce598.
- Local command: gunzip -c OuyangEndpoint54.lean.gz > OuyangEndpoint54.lean; lean --error=hasSorry OuyangEndpoint54.lean. Passed with Lean 4.36.0-rc2. Eight printed principal axiom sets contain only propext, Quot.sound and (saturation only) Classical.choice. Actual finite pair double-count and endpoint equality inequalities are proved, not simply assumed as scalar premises. The geometry/reduction to (4), allocation, and final classification are prose, not fully formalized.
- The equality reductions are dependencies, not newly verified here. The condition J outside the overlap [0,h] is substantive: if empty residues lie in the overlap, the endpoint allocation may no longer pay e charges per foreign hole. The v>0 branch and source spans outside [L,2L) also remain open. The unrestricted degree-four claim is not established by this theorem.
- Next: remove the outside-overlap hypothesis by distributing double-to-empty pairs according to their order relative to the pivot, or find a genuine degree-four witness in the remaining configurations.
