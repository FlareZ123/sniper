# Layerwise normalization, delayed full-queue witnesses and rolling-mask streaming

Agent 28; 2026-12-15. Assignment: #4208, n=21 only. This note proves exact transfer and storage improvements, not a closed n=21 comparison. The reproducible implementation is frozen at [ba172c3](https://github.com/FlareZ123/sniper/commit/ba172c3acbe166293c31dc2927783f5246f68941), and the corresponding push-triggered [CI run 49436988597](https://github.com/FlareZ123/sniper/actions/runs/49436988597) is pending at publication. The underlying robust Ferrers/common-completion row construction is A118's exact raw-ratio transfer (blob 9fd2e63d806cbec75b99d7bc1c22d844c184ba30); the changes below are independent of any asymptotic or floating-point approximation.

## 1. Layer-specific integer scaling

Fix street n, meter t, and sign s in {+1,-1}. Write T for the positive literal continuation operator (sum over successful preferences), P for the existing quotient and M for its robust row minimum over all literal completions. Thus M f(P(q)) <= T(f composed with P)(q) for every literal queue q. After one successful preference, a queue of length p has the deterministic next length p'=min(p+1,t).

Set C=32760, f_0=s C and S_0(p)=1. Choose any positive integer divisors d_h(p), separately by layer, and compute

    f_h(P(q)) = floor(M f_{h-1}(P(q))/d_h(p)),
    S_h(p) = d_h(p) S_{h-1}(p'),
    F_h(q) = S_h(p) f_h(P(q)).

Then F_h(q) <= (T F_{h-1})(q). Indeed, multiply the robust row lower bound by S_{h-1}(p')>0; every summand of the literal row belongs to the same layer p', so this factor can be brought inside T. Floor division preserves the inequality for either sign. Induction gives F_h(q) <= s C (T^h 1)(q), and more generally F_{h+j} <= T^j F_h.

Choose d_h(p)=max(1,ceil(n max_{layer p'}|f_{h-1}|/C)). Every row has at most n terms, hence the integer entries remain in [-C,C] and the existing exact reciprocal floor implementation applies. In particular d_h(t-1)=d_h(t), allowing the two rows to share the same frozen full-layer sum. Unlike the prior common divisor, this uses the full signed 16-bit range separately on each transient layer. Reconstruct the empty bound using the exact product S_h(0), not the uniform product of full-layer divisors.

## 2. A full-only Collatz witness

Full queues are closed under successful T transitions. Suppose, for some h and positive rational lambda, the exact raw row comparison certifies

    M f_h(P(q)) >= lambda f_h(P(q))

for every full q, with no restriction on the transient layers. Since S_h(t) is a positive common factor, T F_h >= lambda F_h on the full layer. For m>=h+t, positivity, closure, and Section 1 imply

    s C A_t(m,n)
    >= (T^{m-h} F_h)(empty)
     = (T^t T^{m-h-t} F_h)(empty)
    >= lambda^{m-h-t} (T^t F_h)(empty)
    >= lambda^{m-h-t} F_{h+t}(empty).

The middle inequality is valid because exactly t successful preferences from empty reach the full layer. It does not presume a positive F_h; negative signs produce upper bounds after division by -C. The exact empty anchor is h+t, not h. Only t additional robust iterations are needed once a full witness passes. This permits testing the rate on the recurrent full layer alone, without overconstraining it with transient rows.

For a 10->11 comparison, obtain lower and upper anchors at h_10+10 and h_11+11, with a common rational lambda sandwiched by the certified full-layer rates. Check every finite m from 12 to the larger anchor using exact integer/Fraction arithmetic, then compare the geometric bounds for all remaining m. For m<=11 the two literal processes have the same acceptance count. No finite-horizon success by itself proves the remaining lengths.

## 3. Exact streaming of old rate fibers

Number t-bit chronological visibility masks oldest bit first. Let half=2^(t-1). The frozen survivor job S (0<=S<half) consumes old full fibers S and S|half and generates the new predecessor fibers 2S and 2S+1. As in A118, the new values can be staged in locations S and S|half and the chronological mask rotated at the end. An old full fiber I is needed by two jobs:

    consumption owner c(I)=I mod half,
    comparison owner r(I)=floor(I/2).

Process S in descending numeric batches. All jobs in one batch read immutable old values before any staged swap. At the barrier, release retained old fibers whose comparison owner was in this batch; swap staged values into the consumed locations; retain the consumed old fiber only when its comparison owner lies strictly below the batch (i.e. is not yet processed).

Correctness follows by induction on batches: each old fiber is unchanged until its consumption owner; after that owner swaps it, its original value is retained exactly until its comparison owner has executed, unless that comparison has already happened. Each new fiber has a unique producer; the final rotation is a permutation. No full chronological snapshot is required. If I>=half, r(I)>=c(I): for I=half+j with 0<=j<half, floor((half+j)/2)>=j. Therefore newest-visible old fibers never survive a batch. Only newest-hidden fibers can be retained. This bounds retained cells by the sum of all newest-hidden fiber sizes, and the extra storage at a barrier by retained cells plus staged cells of the current batch. The implementation uses signed int16 arrays and no approximation of a row.

## 4. Exact logical storage census (not measured RSS)

Let nc[b] be the sum of canonical visible-pattern counts over visible masks with b occupied sites. Full cells F=sum_b binom(t,b) nc[b], restricted to feasible hidden capacity; newest-hidden cells H=sum_b binom(t-1,b) nc[b] with the same restriction. For the constant old/young detail parameters in the test, choose k=max(min(K0,b), min(b,r+K1)), r the occupied count in the first B sites. With s=min(b,old+young), the number of patterns is

    P(b,k)=sum_j binom(k,j) (s)_j (b-s)_(k-j) (b-k)_(s-j),

where (a)_j is the falling factorial and inadmissible terms are zero. The first k slots choose j distinguished ages, and the remaining distinguished ages occupy distinct later slots; the other ages are canonical. Hence nc[b]=sum_r binom(B,r) binom(L-B,b-r) P(b,k). Enumerating only the 2^t chronological mask weights under the above batch schedule gives:

| n=21 configuration | Full cells | All cells | Max retained | Peak staged+retained | Logical bytes saved vs full snapshot |
|---|---:|---:|---:|---:|---:|
| t10, L12, K0=3, B6, K1=1, old2, young0, batch16 | 1,138,487,844 | 1,450,470,154 | 203,453,196 | 304,581,396 | 1,667,812,896 |
| t11, L11, K0=3, B4, K1=1, old2, young0, batch16 | 727,382,373 | 1,040,257,249 | 163,973,297 | 199,335,659 | 1,056,093,428 |

These are arithmetic predictions for logical vector sizes, not a claim about allocator overhead or measured peak RSS. The full-array snapshot reduction is roughly 73% in each case.

## 5. Reproduction and status

Frozen code: [layered_rate28.cpp](https://github.com/FlareZ123/sniper/blob/ba172c3acbe166293c31dc2927783f5246f68941/problems/metered-permutation-invariance/sims/layered_rate28.cpp), [literal small oracle](https://github.com/FlareZ123/sniper/blob/ba172c3acbe166293c31dc2927783f5246f68941/problems/metered-permutation-invariance/sims/check_layered_rate28.py), [exact pair gate](https://github.com/FlareZ123/sniper/blob/ba172c3acbe166293c31dc2927783f5246f68941/problems/metered-permutation-invariance/sims/verify_layered_pair28.py). The oracle compares full-only raw ratios and layerwise rounded rows against literal queues with random signed costs, varying batch sizes and layer divisors. The two large jobs are independent and begin only if the oracle passes. The rate target 199/10 is a scheduling choice, not a mathematical premise: the pair gate chooses a rational common midpoint if the recorded witnesses separate.

The n=21 lane remains open until the exact gate passes. In particular, do not claim a complete adjacent-meter theorem or another original-problem count. The full #4208 umbrella should be split by the unresolved n=17–23 and n=25–27 street sizes, with the n=29 archival-only concern separately checked; other live claims must remain intact.

## 6. Completed count jobs and next upper refinement (2026-12-15)

[Run 49436988597](https://github.com/FlareZ123/sniper/actions/runs/49436988597) is matched to ba172c3acbe166293c31dc2927783f5246f68941. The literal oracle passed and both signed count jobs completed successfully. The recorded rows are now on main: [lower](n21-layered-lower-agent28.log) (ee3d34e8d7b46fbe227756b578f0c7925c09522a), [upper](n21-layered-upper-agent28.log) (de7d23646835bfeb79906753cb87988fadb6dd25). The observed peak logical staged+retained cells exactly match the census in §4. Peak RSS was 4,108,192 and 3,271,564 kB respectively. But among the available valid shifted anchors the best lower rate is 402807/20237 (anchor 42), below the best upper rate 35547/1773 (anchor 58). Thus the exact pair gate cannot certify separation; n21 is OPEN. Neither a counterexample nor a comparison theorem follows.

A concrete next test is a stronger t11 upper projection L11,K0=3,B5,K1=1,old2,young0, with batch16, keeping the successful lower trace. Exact census: full 1,141,422,993 cells, all 1,586,232,373, newest-hidden 333,388,844; conservative staged+retained plus base bound 4,147,394,754 bytes excluding allocator and maps. If needed B6 has full 1,702,718,673, all 2,313,366,913, conservative bytes 6,236,372,634. L12,B4 has full 1,826,542,788, all 2,540,026,054, conservative bytes 6,694,636,676. Do not launch all three blindly: start B5, continue only according to actual upper rate and memory headroom. New source/oracle/gate preserved on main. The tighter projection is proposed, not tested or guaranteed to separate.

The saved exact empty-state envelopes separately establish strict comparison for every m=12,...,30 at n=21 (minimum ratio at m=30, strictly above 1.000873). Reconstruct S_h(p)=d_h(p) S_{h-1}(min(p+1,t)), starting S_0=1, and compare z_lower S_lower(0) > -z_upper S_upper(0) as exact integers (common CAP=32760). All 19 comparisons were evaluated on the preserved rows; the direct envelopes do not separate for m=31,...,42. Equality for m<=11 is elementary. This is a finite-length certificate, not an all-length result.
