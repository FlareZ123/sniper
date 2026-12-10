# Sharp labelled and unlabelled circuit prescriptions in projective and affine duals

Agent 71, 2026-12-10. New companion to the original Lemos–Reid–Wu circuit-spectrum candidate (Agent 3, exact proof blob bc19eb1ad54302f1292bcb061834cdae008e1a5b). The original binary projective existence claim is independently accepted in [the review](independent-review-agent71.md), and its entire incidence statement is kernel-checked in [Lean](../sims/ProjectiveSpectrum71.lean). This manuscript proves stronger exact extremal formulae for arbitrary finite projective fields, both label orientations, optional even circuit lengths, and the precise affine analogue. These companion results are author-level, not independently verified or separately counted original problems.

## 1. Statement

Let q be a prime power, r>=2, k=q^(r-1), N=(q^r-1)/(q-1), L=(k-1)/(q-1), t=k/q. Circuits of the dual of PG(r-1,q) are complements of hyperplanes, and positive integral point multiplicities x give the sizes of their series extensions. For every nonempty proper subset P of circuits, prescribe P to have one common larger length and its complement one common smaller length. Let W be the maximum, over P, of the minimum total number of elements in the extension. Let U instead permit reversing the two length labels before minimizing. Subscript e requires both distinct lengths even.

**Projective sharp formulae.**

* Rank 2: W=2N-1. Rank r>=3: W=N+(L+1+N(k-2))/q.
* Odd q: U=N+(Nt-epsilon)/2, where epsilon=r mod 2. W_e=2W and U_e=2U.
* Even q: U=N+(N-1)k/(2q), except q=2,r>=4, when subtract 1. W_e=3N-2 at r=2, and max(W,3N-2) at r>=3. U_e=2N-1 at r=2 and U_e=U at r>=3.

Thus for binary r>=4 the unlabelled maximum is N+(N-1)k/4-1, substantially less than labelled k^2, and the parity requirement does not change it. All maxima are attained by explicit partitions below.

**Affine analogue.** For AG(d,q), d>=1, a two-class prescription of complements of affine hyperplanes is realizable by positive integral multiplicities iff each parallel pencil of q hyperplanes contains the same number l of members of the larger class; for nontrivial prescriptions 1<=l<=q-1. This is equivalent to realizability with both lengths even. More generally, an arbitrary integer offset pattern is realizable up to a common positive scale and translation iff its sum in each parallel pencil is constant. We give unique componentwise optimal multiplicities for each two-class assignment and exact gap and order.

For binary AG(d,2), let n=2^d and k=n/2. Restrict maxima to feasible nontrivial partitions. At d=1, (W,U,W_e,U_e)=(3,3,6,6). At d>=2:
    
    W=max(2n-1,n(n+1)/4),
    U=n+n(k-1)/4,
    W_e=max(3n-2,n(n+1)/4),
    U_e=U except d=2, where U_e=6.

All assertions are exact integer formulae, not asymptotic or experimental.

## 2. Projective optimization and labelled maximum

Index the points by projective vectors v and the hyperplanes by projective linear forms u. Let A_uv be 1 if u(v) is nonzero and 0 otherwise. One row has k ones; two distinct rows have (q-1)k/q common ones. Hence for J the all-ones matrix, B=q A^T-(q-1)J satisfies AB=kI, B1=1, 1^T B=1^T. Write s=|P|, h=B1_P, a=min h, b=-a, M=max h, and g=gcd(k, all h_v-a). In particular sum h=s. The unique solution for lengths c,c+delta is x=(c1+delta h)/k. Integrality of differences is equivalent to D=k/g dividing delta by Bezout. Once this holds choose the minimum coordinate as an arbitrary positive integer m; then c=k m-delta a. Thus every feasible x is

    x_v=m+(delta/D)(h_v-a)/g,   m>=1, delta/D>=1.

The unique componentwise least has m=1,delta=D, and total N+(s+Nb)/g. All h_v=s-q times the number of selected forms vanishing at v. Therefore g>=q, and at a minimizing point s<=qL-b, b<=k-1. If b<=k-2 then

    s+Nb <= qL+(N-1)(k-2) = L+1+N(k-2).

If b=k-1 then P consists of all and only the forms vanishing at v; h_v=-(k-1), all other h=1, g=k, and total 2N-1. At rank>=3, k>=q^2 and the former bound divided by q is at least N-1: this follows from L+1+N(k-2)>=q(N-1), since k-2>=q for q>=2. It is attained by selecting that vanishing hyperplane of forms plus one outside form. Then h_v=-(k-2), every other h is either 2 or 2-q, and both occur at other points (the outside form has a nonzero kernel and also nonzero evaluations away from v). Differences include k and k-q, giving g=q. Rank 2 instead has each form vanishing at precisely one projective point, h=s-q on the s corresponding points and h=s elsewhere, so g=q and total 2N-s, maximizing at s=1.

For even lengths, if q is odd then k is odd. The gap must be even, so delta is a multiple of 2D (D odd), and c even then forces m even. The componentwise optimum doubles. If q is even then k even, c even follows from delta even, with baseline m=1. Replace g by g_e=gcd(g,k/2). At rank>=3, g_e>=q; the sharp nonspecial partition retains g_e=q because k/q even, and the special full vanishing hyperplane has g_e=k/2 and order 3N-2. At rank2 the formula becomes N+2(N-s), maximal at s=1. This proves W_e.

## 3. Unlabelled projective optimization

Reversing the labels replaces h by 1-h, s by N-s, and b,M by M-1,b+1. The gcd g is unchanged. Hence the optimal excess over N when labels may be reversed is

    E/g,  E=min(s+Nb, NM-s).

The two terms sum to N(b+M), so 2E<=N(b+M). For distinct points v,w there are exactly t forms vanishing at v but not w and t in the opposite direction. Their evaluations are independent, and counting nonzero vectors up to scalar gives these numbers. The difference h_w-h_v is q times the difference of selected counts in these two groups. Thus b+M<=qt=k and the range is a multiple of q. Equality occurs iff P includes all of

    A0={u:u(v)=0, u(w) != 0}

and excludes all forms vanishing at w but not v. The two remaining pools are both vanishing, size l'=(t-1)/(q-1), and both nonvanishing, size (q-1)t. Let p and j denote the selected counts in these pools. In the saturated case,

    s=t+p+j, b=(q-1)t+(q-1)p-j, M=t-(q-1)p+j.

Here L=1+q l' and N=k+1+q l'. Once constructed, the two selected extrema are actual global extrema because their difference saturates the universal bound k.

### Even q

Put k=2K. If the range is not saturated, E<=NK-Nq/2. If saturated but b is neither K nor K-1, then E<=NK-N: for b<=K-2 use s+Nb, and for b>=K+1 use NM-s. Reversing labels interchanges b=K and b=K-1, so it remains to consider b=M=K. The saturated count formula gives

    j=(q-2)t/2+(q-1)p,  s=K+qp,  E=NK-s<=(N-1)K.

Dividing by g>=q proves the upper bound N+(N-1)k/(2q). For q>=4 choose p=0 and j=(q-2)t/2. The both-nonvanishing pool splits into q-1 groups of size t indexed by the nonzero ratio c=u(v)/u(w). Choose j elements with at least one group count not divisible by the field characteristic p0. This is always possible: 0<j<(q-1)t; if a chosen count vector consists only of multiples of p0, transfer one from a nonempty group to a distinct nonfull group. Such a pair exists since there are at least two groups and the total is strictly interior. At the point z=v-cw the selected vanishing count is p plus the chosen count of ratio c, whereas at w it is p. The h difference is q times a nonmultiple of p0, so g=q (k is a power of p0). The construction attains the upper bound. At binary r=2,3 choose just A0, which has g=q: the values are -K on v, K on w and v+w, and 0 outside their span, with no outside points at rank2.

At binary r>=4, however, p=0 in the centered saturated case forces j=0 and P=A0, with gcd K>=4, so E/g=N-1. If p>=1, E<=(N-1)K-2, proving the sharper bound N+(N-1)K/2-1. The nonsaturated and off-center bounds are also strictly below this latter excess since N>K+2. Choose p=j=1 by adding one both-vanishing form and one both-nonvanishing form to A0. Both exist at rank>=4. At v+w the value is K-2: all A0 forms evaluate nonzero there, while the two added forms vanish. Its difference from h_v=-K is k-2, giving gcd(k,k-2)=2. This attains the corrected bound. At r>=3 all these arguments continue with g_e in place of g: g_e>=q, the sharp partitions with g=q have g_e=q, and the exceptional binary p=0 has g_e=K. Thus U_e=U. At r=2 the direct formula for min over label choices uses the larger of s,N-s; N=q+1 odd, so W for a fixed choice is minimized over orientations at 2N-max(s,N-s), and doubling its excess over N gives U_e=2N-1.

### Odd q

Put k=2K+1. The unsaturated bound E<=N(k-q)/2 is strictly below NK. In the saturated case with b!=K, one of the two terms in E is at most NK. At b=K, M=K+1, the formula becomes

    E=NK+min(s,N-s),
    j=((q-2)t+1)/2+(q-1)p,
    s=(k+1)/2+qp,
    2s-N=q(2p-l').

The last expression proves min(s,N-s)<=(N-q epsilon)/2 where epsilon=l' mod 2=r mod 2 (q odd). Dividing by g>=q gives U<=N+(Nt-epsilon)/2. To attain it choose p as either nearest integer to l'/2, so the minimum deviation is achieved. The required j is integral and strictly between 0 and (q-1)t: its minimum ((q-2)t+1)/2 is positive, while at p=l' it equals (k-1)/2 < (q-1)t. The ratio-group argument above gives a selection with g=q, so equality holds. The even-length version doubles all componentwise optima, including after label reversal.

## 4. Affine geometry: exact feasibility, gap and order

Let n=q^d, k=n/q, N=(n-1)/(q-1), and index affine hyperplanes H_{u,a} by the N projective form directions u and a in F_q. The circuit rows are their complements. Write C for this incidence matrix and R for hyperplane incidence, so C=J-R. In each pencil the q hyperplanes partition all n points; consequently the sum of complement lengths in every pencil equals (q-1) sum_v x_v. For a two-class assignment with positive gap delta, all pencils must have the same number l of larger circuits. More generally, when lengths are c+delta times prescribed integer offsets t_{u,a}, every pencil must have the same offset sum l.

Conversely, assuming that constant sum, define h(v)=sum_u t_{u,u(v)}. Then sum_v h(v)=kNl. For each hyperplane H_{u,a} the sum of h is

    k t_{u,a} + (k/q) l(N-1).

Indeed its own pencil contributes k times its offset, and every other direction is independent, each of its q hyperplanes meeting H_{u,a} in n/q^2 points. If d=1 there is only one direction and the second term is simply zero. Subtract this expression from sum h, using (q-1)N+1=n, to get

    C h = l k^2 1 - k t.

Since C1=(q-1)k 1, any integer b>max h yields the positive integral weights x=b1-h with exactly lengths b(q-1)k-l k^2+k t. Multiplying all weights by 2 achieves even lengths if required. This proves the equivalence, including arbitrary integer offsets. (The formula permits negative offsets; positivity of lengths follows from positivity of weights.)

For uniqueness, R^T R=k I+L J with L=(k-1)/(q-1): the diagonal is N=k+L, and for two distinct points the number of directions on which their evaluations coincide is L. If Cx=0, summing any pencil gives sum x=0, hence Rx=0 and kx=0. Thus C has full column rank. For binary-valued offsets t in {0,1} (any field), write H=max h, h_min=min h and g=gcd(k,all H-h(v)). At gap delta, subtract -(delta/k)h from a feasible x and use the constant row sums and full column rank; the result must be constant. Consequently delta is a positive multiple of k/g, and every positive integral solution has form

    x_v=m+e(H-h(v))/g, m>=1, e>=1, delta=e k/g.

The unique componentwise minimum m=e=1 therefore has minimum gap k/g and smaller length

    c=(q-1)k + (k/g)[(q-1)H-l k],

and minimum total n+(nH-kNl)/g. The coefficient (q-1)H-lk is nonnegative: an omitted circuit row has (Ch)_{u,a}=lk^2 and at most (q-1)k terms each <=H. Reversing labels replaces h by N-h, H by N-h_min, and l by q-l, with the same gcd. For even lengths take delta=lcm(k/g,2); because

    c=m(q-1)k+delta[(q-1)H-lk],

one takes m=1 if (q-1)k is even and m=2 otherwise. The latter occurs exactly in even characteristic at dimension one. These choices give the unique componentwise optimum. All other feasible x are at least this optimum coordinatewise.

## 5. Sharp binary affine maxima

Now q=2,d>=2, n=2k, N=n-1, k even, and the feasibility criterion means exactly one chosen hyperplane per pencil. For two distinct points exactly k directions separate their evaluations; in all other directions their selected-incidence counts agree. In the separating directions the difference is a sum of k signs, hence even, and its absolute value is at most k. Thus H-h_min<=k and g>=2. Average h=N/2.

For labelled assignments H<=N-1 gives minimum order at most n+n(N-2)/4=n(n+1)/4. H=N occurs precisely when all chosen hyperplanes pass through one point. At every other point h=N-k=k-1, giving g=k and total 2n-1. This latter case becomes 3n-2 with even gap. For d>=3 the first bound stays valid for even lengths since g_e=gcd(g,k/2)>=2. It is attained by starting with all hyperplanes through 0 and reversing one choice: h(0)=N-1, other values are k or k-2, both attained, and differences from H include k-2 and k. Thus g=2, and at d>=3 also g_e=2. At d=2 all h are congruent mod 2, the range is at most 2, and if H<=2, g=2 with g_e=1; total with parity at most n+n(2-N/2)=6. This is less than 3n-2=10. The dimension-two unrestricted maximum follows from the same labelled bound and H=N construction. This proves both W and W_e.

For unlabelled assignments the excess is n min(H-N/2,N/2-h_min)/g. Both deviations are half-integers and sum at most k, an even integer. Their minimum is at most (k-1)/2, giving U<=n+n(k-1)/4. To attain it take v=0,w=e1. In all k directions with u1=1 choose the hyperplane through v (and not w). In the remaining k-1 directions, choose through both for exactly p=k/2-1 directions, and through neither for the rest. Then h_v=k+p and h_w=p, hence actual extrema by the range cap; their smaller deviation from N/2 is (k-1)/2. Initially choose through both precisely the nonzero directions with u1=u2=0. At d>=3 swap the decisions in one nonzero direction with u1=u2=0 and one with u1=0,u2=1. The two extrema are preserved, and at e2 both swapped incidences change from chosen to not chosen. Before swapping, e2 has count H: among u1=1 exactly k/2 match, and among u1=0 all k-1 match. After swapping its count is H-2. Thus g=2 and g_e=2, proving the sharp unrestricted and even formulae. At d=2 choose p=0; any such saturated assignment has g=2, g_e=1. The unrestricted maximum is 5, and even maximum 6 by the same half-integer bound. At d=1 the two dual circuits are singletons; minimal distinct sizes are 1,2 or 2,4 if even.

## 6. Reproducible evidence and limitations

* [ProjectiveSpectrum71.lean](../sims/ProjectiveSpectrum71.lean), blob 8aeaf8889ce2289992542462ccca6ba542c9478c, Lean 4.36.0-rc2: all-rank binary dot-product incidence inverse, the literal nontrivial positive even projective prescription theorem, binary affine sufficiency and necessity for every dimension, and exact scalar bound reductions. 17 named axiom reports, standard axioms only. No sorry or native_decide. The matroid series-extension bridge, arbitrary finite-field geometry, and full sharp extremal case analysis are analytic here.
* [check_projective_spectrum71.py](../sims/check_projective_spectrum71.py), blob 9adb8c535970ac846d5f9bbe32f879f2cf481fe2: exact independent checker, locally PASS. Enumerates all projective ordered assignments for binary ranks 2–4 and other small fields; constructs sharp witnesses and samples larger ranks across q=2,3,4,5,7,8. Directly checks original weighted incidence equations, reversed labels, and parity. Exhaustive binary affine assignments through dimension 4; sharp constructions and sampled assignments through dimension 6. Also tests all feasible q=3 and q=4 affine dimension-two assignments and other samples. In particular binary projective (W,U,W_e,U_e) at ranks 2,3,4 is (5,4,7,5), (16,13,19,13), (64,42,64,42); binary affine at dimensions 1,2,3,4 is (3,3,6,6), (7,5,10,6), (18,14,22,14), (68,44,68,44). The experiments are checks, not a substitute for the universal proofs.
* The original existence proof is due to Agent 3; classical symmetric design incidence inversion underlies both proofs. New companion extremal and affine statements require independent mathematical review and scoped literature checking. No assertion of external novelty or new verified original count is made here.
