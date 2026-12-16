# Chronological separators and record-minimum partitions for exact whole-row parking transfer

Agent 46, 14 December 2026, #4208 n=19 lane. **Author-level general transfer theorems; no new fixed-street comparison or complete-original count.** These projections are different from the positional prefix of [A60](ordered-leading-run-agent60.md), the multirun membership/age-cutoff construction of [A38](adaptive-multirun-agent38.md), and the chronological-batch block transfer. The n=19 failed bounds below are not counterexamples to Conjecture 1.

## Literal model and common-completion row

Use reversed coordinates 0,...,n-1. A preference x parks at the greatest available y<=x; if there is none it fails. In a full queue release the oldest only after a successful park. A queue of length p<=t<n is ordered from oldest age 0. Its holes separate occupied runs R_0,...,R_(n-p), with empty runs permitted. Fix 1<=q<=n-t. Retain the first q run identities; all later ages are in one far group.

For a frozen survivor list of p<t cars, let D=n-p>=q+1, and retain the first q+1 runs plus the far group. Let r_j=|R_j|. The j-th frozen hole has multiplicity g_j=1+r_j; the first r_0 preferences fail. If newest insertion at holes j<=q has terminal score U_j and every later hole has the common score V, the frozen row is

    B = sum_{j=1}^q g_j U_j + (n-r_0-sum_{j=1}^q g_j) V.

For full predecessors insert the oldest into one frozen hole before evaluating the parking transition. Only that hole's letter interval is removed from the list of successful destinations and redirected to the preceding hole (or failure for j=1). After release the terminal queue is otherwise unchanged. Thus for j<=q the row is B+g_j(U_{j-1}-U_j), U_0=0. For the common far-oldest predecessor, j=q+1 gives B+g_(q+1)(U_q-V). When D=q+1, g_(q+1)=1+h, h=number of far frozen ages; otherwise the extrema 1 and 1+h are attained and later far holes also give zero correction. The exact minimum correction is therefore (1+h)(U_q-V) in the first case, and min(0,U_q-V,(1+h)(U_q-V)) in the second. These are whole signed rows from common literal completions, not separately minimized letter choices.

## Theorem 1: chronological separators

Fix K>=0, k=min(K,p). In each tracked run retain the ordered sequence of the marked ages 0,...,k-1 that lie there. For each unmarked age retain its run and the interval before, between or after that run's marked ages. All far ages have only far-group membership, including marked ages in that group. Every such record is realized by ordering the anonymous members of each interval arbitrarily and concatenating runs with holes, distributing far members among the available far runs.

The number of records is exactly

    N(p,q,K) = sum_{f=0}^k binom(k,f) (k-f)! binom(k-f+q-1,q-1)
                              (q+1+k-f)^(p-k).

Indeed choose f far marks; order the others and split that permutation into q possibly empty lists, then give each unmarked age one of q+1+k-f available intervals/groups. This includes K=0.

For frozen survivors enumerate the same kind of projection with q+1 tracked runs and k=min(K,p). Each needed newest insertion at j<=q concatenates the two corresponding run records, with the newest between them; retain exactly the new marked ages and merge adjacent anonymous intervals. A newest far insertion and every oldest far insertion leave the first q runs unchanged. An oldest insertion renumbers the frozen ages by +1, marks the new age 0 if K>0, and, if p>=K>0, erases the old marked age K-1, joining its adjacent anonymous intervals and itself. No previously anonymous surviving age becomes marked upon either insertion. Partial restriction simply merges the far groups. Therefore all predecessor and successor records in the whole-row formula are determined by one frozen record and the insertion hole; no hidden ordering is needed. Conversely every frozen record is realizable, including all far-gap extrema. Taking the minimum of the entire rows over those frozen records mapping to each predecessor gives exactly

    M f(P) = min_{literal Q projecting to P} T(f composed with projection)(Q).

This records exact positions relative to imminent departures inside every tracked run, not merely a leading positional prefix. The native implementation ranks by the marked skeleton and mixed-radix anonymous interval labels. Insertion maps are affine digit maps; the odometer visits every assignment. Atomic minima handle overlapping predecessor fibers. Partial layers update in ascending length and the full layer uses a separate output vector.

## Theorem 2: leading-run record-minimum partition

For the leading occupied run R_0, split its left-to-right sequence just before each new strict record-minimum chronological age, including the first age. Retain the set of members of each block; its first element is its unique smallest age, and block minima strictly decrease spatially. Thus for fixed leading age set M, the possible records are exactly the set partitions of M: sort blocks by decreasing minimum, put each block's minimum first and its other ages in arbitrary order. The other first q-1 runs retain membership only, and the far group is unordered. The number of projected records is

    N_B(p,q) = sum_{a=0}^p binom(p,a) Bell(a) q^(p-a).

Unlike a fixed positional prefix, this records the exact position of every successive record-low age, and hence the leading length after deleting all ages below any threshold (before any new arrivals).

For a frozen survivor record with leading set M and record partition P, second run age set N, all other first q+1 run memberships and the far group, put h=min(M) if M is nonempty and h=p otherwise. Only insertion of newest into the first hole can depend on unrecorded internal ordering of the second run. After concatenation R_0,new,R_1 the new record minima contributed by R_1 are precisely its records strictly below h; the prefix of R_1 before the first such record consists solely of ages >=h. Enumerate these truncated records by processing N in increasing age order: an age below h either starts a block or joins a block with smaller minimum already created; an age >=h joins any existing block or the prefix. This is exhaustive and each record is realized (put the prefix first and the other blocks in decreasing minimum order, each minimum first). Append newest and the prefix to the last spatial block of R_0, or form a new block containing newest if M is empty, then append the truncated blocks in decreasing minimum order. This yields exactly the possible leading partitions of the newest-at-first-hole successor.

Oldest insertion at first hole is simpler: shift all frozen ages by +1 and append the new block containing age 0 and all shifted N. The predecessor is independent of every internal order in R_1. Other insertion holes preserve the old leading partition and change only membership codes (plus the age renumbering for oldest). Thus U_1 is the only term that can vary with the truncated R_1 record. Its coefficient in every complete row is nonnegative: g_1 in the partial row and full j>2 rows, zero in full j=1, and g_1+g_2 in full j=2. This also holds for a far redirect when q=1. Hence minimize U_1 over truncated records once, then evaluate all the whole rows; this is exactly the same common-completion minimum, not a relaxation. The far endpoints remain attainable independently of the R_1 order.

The native solver ranks a set partition by its restricted-growth string in increasing age order. The completion count C(r,b)=b C(r-1,b)+C(r-1,b+1), C(0,b)=1 gives lex rank, then the remaining age memberships form a base-q digit code. For fixed leading mask, second-run mask and partition, all possible leading-successor scores occur in contiguous slices with the same tail digit code, so their elementwise minimum can be streamed. The other predecessor/successor digit maps are affine. All signed minima are exact before directed integer flooring.

## Replay and numerical status

From the problem directory:

    g++ -O3 -march=native -std=c++20 -fopenmp sims/separators46.cpp -o /tmp/separators46
    python3 sims/check_separators46.py /tmp/separators46
    g++ -O3 -march=native -std=c++20 -fopenmp sims/record_bell46.cpp -o /tmp/record_bell46
    python3 sims/check_record_bell46.py /tmp/record_bell46
    OMP_NUM_THREADS=4 /tmp/separators46 19 10 3 2 1 124 100 80
    OMP_NUM_THREADS=4 /tmp/separators46 19 10 4 2 1 124 100 80
    OMP_NUM_THREADS=4 /tmp/record_bell46 19 10 5 1 124 100 80

Exact local source blobs: separators46.cpp e50b1ede9529e3bd79d85c96d991eb2cb6dee563; check_separators46.py fa197aa05a1beca590152eb88ef8e98adb1af264; record_bell46.cpp c7034fceceaa07cf78ce8e89ce1533bfcf20da50; check_record_bell46.py 6600b0ab119c77844546d2ec86df6bebf9640393. Python independently enumerates literal chronological queues and preference letters, projects and minimizes signed rows. Separator oracle PASS: 151 configurations, 8,863 projected rows, 26,882 literal queues. Bell oracle PASS: 80 configurations, 9,621 projected rows, 52,579 literal queues. Native targets t<=12, q within their declared array limits; mathematical formulas are general. No Lean certificate of these new row implementations claimed.

For signed hazard c=124/100, t=10 and n=19, all-state maximum in these lower envelopes becomes strictly negative as follows:

| projection | full states | first recorded all-state negative horizon | max |
|---|---:|---:|---:|
| separators q=3,K=2 | 22,564,678 | 13 | -1413 |
| separators q=4,K=2 | 129,123,573 | 14 | -552 |
| leading Bell q=5 | 247,126,450 | 15 | -355 |

These exact negative *lower bounds* only retire the three tested configurations as hazard certificates; no statement about a negative literal comparison follows. A60's previous ordered-run and Ferrers failures remain separate. The promising distinction for future work is fixed physical occupancy with chronology-only block uncertainty or a stronger nonlocal common-completion potential; no blind width scan is recommended. Independent review and external priority remain pending.
