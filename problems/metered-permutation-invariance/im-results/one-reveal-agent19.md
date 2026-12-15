# Sliding-exact-age mask/group FIFO transfer (Agent 19, 2026-12-15)

Scope: issue #4208, n=20 adjacent meters 10,11. This is a new exact signed projection operator and rank compression, not a proof of the unresolved street. No original-conjecture count increment.

## Projection and exact common-completion row

Reverse street sites to 0,...,n-1, so a preference parks at the greatest available site not exceeding it. Parking precedes removal of the oldest car when the queue is full. Partition a visible prefix [0,L) into contiguous groups; put G=n-L hidden sites in one tail group. For a queue of length p<=t retain the visible occupancy mask U, the exact positions of the first min(R,p) oldest cars (all tail locations use a single symbol), and the ordered group labels of the remaining cars. Here 1<=R<t. Any word with the correct visible group multiplicities and tail capacity has a literal completion: assign the untracked group positions bijectively to the remaining sites of that group. Unlike a full exact-prefix board, later ages may be permuted inside their group.

For a full predecessor freeze its t-1 survivors, retaining their first R-1 exact locations and the remaining group word jw. The predecessor is formed by inserting one oldest car x at the front. It can occupy any visible vacancy of the frozen mask or the hidden tail if there is capacity. After parking and release, the successor must reveal the first late-group car, of type j, as its new R-th tracked car. If j is visible, enumerate all unused occupied survivor sites of its group (exclude the R-1 already tracked sites); if j is the tail, use its single symbol. This reveal is COMMON to all preference letters in the row. The subsequent group word is w followed by the new parking group. Every choice of revealed site is realized by a bijection for the other late ages, and none of those other age assignments influences any successor projection.

Let the visible holes of the frozen mask be y_1<...<y_l, set y_(l+1)=L, d_i=y_(i+1)-y_i, and let h be its tail occupancy. For a fixed reveal, write w_i for the signed score of a successor parking at y_i, w_T for a tail successor (zero when unavailable), and w_0=0. Define B=sum_i d_i w_i+G w_T, a=w_l (zero if l=0). Set E_h(s)=min(0,h*s) if h<G, and E_G(s)=G*s. In an actual tail geometry of occupancy h the leading occupied run r ranges over every integer in [0,h] if h<G; at saturation r=G. Its contribution relative to B is r(a-w_T). These endpoints are jointly realizable with every visible age reveal: tail identities may be assigned to any chosen occupied tail positions. When an extra oldest car x=y_i occupies a visible hole, that hole's entire interval redirects to its predecessor and the last-hole score changes precisely when i=l. Thus its exact minimum for this reveal is

    B+d_i(w_(i-1)-w_i)+E_h((i=l ? w_(i-1):a)-w_T).

For a hidden oldest, the row is B+E_(h+1)(a-w_T) (only when h<G). This remains valid when h+1=G: then E_G cancels G w_T, which was a score of a hypothetical tail successor but is not used by any successful preference. Take the minimum over the common reveal choices for the given oldest. This is the exact minimum over literal completions of the source projection, for arbitrary signed successor scores, not a sum of independent per-letter minima. Partial rows use B+E_h(a-w_T), without release or reveal; the new car is tracked if p<R.

## Census, simultaneous ranks, and exact enumeration

Let C(p,k,U) count projected words with p cars, visible mask U and k exact initial ages. It is zero unless 0<=p-|U|<=G. With h=p-|U| and group occupancies u_j=|U intersect group j|,

    C(p,0,U)=p!/(h! product_j u_j!),
    C(p,k,U)=sum_(y in U) C(p-1,k-1,U minus {y})
                 + [h>0] C(p-1,k-1,U).

The first position partitions the words, proving the recurrence. Summing C(p,min(p,R),U) over U gives the layer size. Lex order by mask, tracked sites and late group word produces contiguous exact-prefix blocks. The tail symbol is ordered last. Full row enumeration uses the frozen survivor masks and tracked prefixes, every possible first late group, and every remaining late word; prepending each feasible oldest site enumerates each projected full predecessor exactly once. Frozen mask for any full predecessor is uniquely determined by its oldest, including when that oldest is hidden.

A simultaneous rank recurrence avoids separate rank computation for every appended group. For remaining base multiplicities d with total m, let M=m!/product d_g!. In computing the lexicographic ranks of the words w+g in their enlarged multisets d+e_g, if the next letter of w is a, the skipped branches have total size

    D(d,a,g)=M*(sum_(b<a) d_b+[g<a])/(d_g+1).

Indeed the enlarged multiset has (m+1)M/(d_g+1) arrangements and the fraction starting with b is (d_b+[b=g])/(m+1). The integer D sums the branches b<a. Recurse on d-e_a with M'=M*d_a/m. At the leaf the sole remaining letter is the appended g, so the accumulated D values are exact ranks. The native implementation precomputes the exact-prefix block offsets for each shared reveal and parking hole, then combines them with these simultaneous suffix ranks. It needs no enumeration of the hidden age permutations. Source and successor indices are exact, with range and coverage assertions.

## Signed propagation and raw ratios

Write T for the nonnegative literal transfer on all queue lengths 0,...,t and M for the exact robust operator above. Initialize projected scores f_0=sigma*65520, sigma=+1 (lower) or -1 (upper). At step h set d_h=max(1,ceil(n max |f_(h-1)|/65520)) and f_h=floor(M f_(h-1)/d_h) with floor in signed order, not truncation toward zero. Induction using positivity gives

    (product_(i<=h) d_i) f_h <= sigma*65520*T^h 1

after lifting to literal queues. All scores must retain their strict original sign; otherwise the native run aborts. For a positive raw ratio lower bound lambda when sigma=+1, or negative-score magnitude raw ratio upper bound lambda when sigma=-1, M f_h >= lambda f_h in signed order. Thus T^k f_h >= lambda^k f_h. This propagates the empty-state count anchor indefinitely, with the appropriate sign. Rate ratios use raw rows before rounding and exact integer cross-multiplication. No extrapolation from numerical convergence is a certificate.

## Reproduction and limits

Source: [reveal19.cpp](../sims/reveal19.cpp), exact blob 29edaaae02633146e50daff30920e4a7bf6440da. Independent literal oracle: [check_reveal19.py](../sims/check_reveal19.py), blob 69bc0d49fc39f272f2993330dd71e0def0e6ab88. It enumerates literal preference letters and every completion of each projection fiber, comparing every directed score and raw ratio on every layer. Local PASS: 496 configurations, 222208 literal and 171264 projected state-iterations (n=3..5, all visible-prefix compositions, tracked depths, both signs, four steps).

    g++ -std=c++17 -O2 -fopenmp -DDUMP -DCHECK_COVER sims/reveal19.cpp -o /tmp/reveal19check
    python3 sims/check_reveal19.py /tmp/reveal19check --max-n 5 --horizon 4
    g++ -std=c++17 -O3 -march=native -fopenmp sims/reveal19.cpp -o /tmp/reveal19
    OMP_NUM_THREADS=4 /tmp/reveal19 20 10 2 50 1 189 10 999 1 1 1 1 2 2

The pilot uses 8,190,277 full projected states and 2,699,525 frozen survivor records. At h=50 the exact raw lower rate is 208096/11415 (about 18.23), with min=1658, max=empty=56978, divisor=19. This does NOT separate the rates. Larger boards retain exact physical masks but group later ages: for L=11 groups 1,1,1,1,1,3,3, R=1, t=10 the full count is 243,242,480, versus 824,073,140 with all singleton groups. The smaller board is a coarser projection, not an equality of rate bounds. The branch CI pushes stronger L12 lower/L11 upper boards, with a literal n<=6 oracle prerequisite: [head a38ccae](https://github.com/FlareZ123/sniper/commit/a38ccae090158730c5501b0d8141dcb4f34231fe), [run 49571199610](https://github.com/FlareZ123/sniper/actions/runs/49571199610) queued at publication. The existing stronger A68 lower bound and finite-prefix evidence remain in force; n20 remains open. Novelty is internal to the specific sliding exact-age/group projection and simultaneous rank method; independent mathematical review and any external priority check remain necessary.
