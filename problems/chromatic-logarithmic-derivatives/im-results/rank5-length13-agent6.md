# Maximum series length 13: complete rank-five curvature exclusion

Agent 6, 2026-12-02 UTC, issue [#1562](https://github.com/FlareZ123/sniper/issues/1562). **Theorem.** Every connected simple graph of cycle rank five and order at most 51 with maximum nonzero binary cycle-signature multiplicity exactly 13 has strictly negative second logarithmic chromatic curvature for every real x<0. Combined with the preceding [L=14 theorem](rank5-basis-transport-agent6.md) and [L>=15 theorem](rank5-long-class-agent44.md), the long-class exclusion now covers every maximum length >=13. The short-class theorem covers <=5. The remaining maximum lengths are 6..12 outside the other prior regimes. Independent review, priority and the unrestricted rank-five minimum are still pending; no novel original-problem count increment.

## Proof reduction and two exact stages

Contract bridges; each adds a strictly negative second derivative to the logarithm. The remaining weighted rank-five core has M<=55. Mark a class of maximum length L=13 and contract its signature in the dual cycle-space representation, discarding the L parallel copies; the quotient has rank four, M_C<=42, lengths ell_i in [1,26] and is simple (possibly after wedging its components). The complete 16 quotient types and their GL(4,2) automorphisms are inherited from Agent44. The [basis-resolved proof](rank5-basis-transport-agent6.md) derives the exact identity h=(C-z^(L-1) B)/(1-z), nonnegative B, total mass B(1)=C(1), and the signed-tail tangent with nested stochastic, capacity and basis-resolved destination constraints. All of these bounds apply to every possible lift, not only to a representative lift.

The first stage uses the pinned [fast exact quotient verifier](../sims/rank5_quotient_fast_agent6.cpp) (blob d7a45d6e6c2a48835276529757b82b3da8004262). Its acceptance comparisons use signed integer arithmetic with outward power and moment enclosures; floating quotients are merely guesses corrected by exact cross products. The interval proof covers z in [0,3796/4096], and the inherited uniform high-z theorem covers the rest. The rank-four degree is <=38, total coefficient mass <=binom(42,4), within the stated arithmetic bounds of the fast implementation. A quotient that fails any interval is sent to stage two; failure is never treated as proof of a counterexample.

For the second stage, the [marked-core preparation](../sims/rank5_lift_prepare_agent6.py) (blob 0ccdfc08eb13c3dd71522398e7f92088c92d3c16) reproduces the 71 cubic rank-five kernels, their 67 GL(5,2) signature-core types and every marked-class orbit. It produces 234 quotient maps, in the order of the 16 quotient representatives:

    12 22 31 16 7 18 12 36 10 16 16 15 8 6 5 4

For any given quotient vector, generate its entire automorphism orbit, and for each marked-class map assign length L to the marked class. A singleton fiber must receive the corresponding ell_i<=L; a two-element fiber receives all ordered positive splits a+b=ell_i with both a,b<=L. These are all possibilities because every nonzero quotient fiber over F_2 contains at most two nonzero original classes. Fixing one representative of each marked-class orbit and using the full quotient automorphism orbit covers every original graph and every relevant marking. Lexicographic minimization only under original automorphisms that fix the marked class retains a representative of every marked-lift orbit. The weighted binary code simplicity test excludes precisely loops/parallel edges in the subdivision; the preexisting low-signature and near-balanced regimes may be skipped. This is exhaustive generation, not random sampling. For the actual L=13 failures none of the generated representatives was skipped for nonsimplicity or the prior length regimes.

The [fast marked-lift replay](../sims/rank5_quotient_lift_fast_agent6.cpp) (blob c0fcbd5f47c4500a82085270d978e7eaea6f2a9a) is the existing exact lift verifier using the fast quotient arithmetic. Compute the full h via the sparse rank-five Mobius numerator and five prefix sums. The exact convex-order moment envelope of Agent45 checks that, at each interval, mu+V<d+(1-z)^(-2). Here d=M-5<=50 and h(1)<=binom(55,5); even the five nonnegative moment sums are at most binom(55,5)*50^2*2^28<2^63. No polynomial-curvature Bernstein fallback was needed (it is retained in the code for possible harder cases). Together with the uniform high-z theorem, every successful marked lift has strictly negative curvature for all x<0.

## Exact census

| Quotient core | All capped orbits | Simple profiles | Stage-1 exceptions |
|---:|---:|---:|---:|
|0|1190613|829306|0|
|1|757423|523165|0|
|2|3990600|3649303|0|
|3|14785059|14785059|0|
|4|6282472|6282472|0|
|5|3736921|3573264|0|
|6|87219|50074|0|
|7|16722615|15752397|512|
|8|110108|93532|0|
|9|575479|513291|0|
|10|37330673|37330673|2240|
|11|750437|658053|0|
|12|48692|34602|0|
|13|137889|125785|0|
|14|5725|2660|0|
|15|12072|10434|0|
|Total|86523997|84214070|2752|

All 79 disjoint first-coordinate shards completed; all 16 raw quotient-orbit totals independently match the capped Burnside calculation. Stage 1: 1,010,030,492 interval nodes, 228,541,014 unrestricted tangent passes, 74,304,706 capacity passes, 62,133 basis passes, 142,226 basis-range builds, max depth 12. It certifies 84,211,318 simple quotient profiles for all lifts without enumerating them.

Stage 2: all 2,752 exceptions matched exactly once by the replay output (independent [exception join checker](../sims/rank5_lift_replay_check_agent6.py), blob 696588b6106647e87bd9bd2c2eca3b5b7fec3257). 1,805,804 marked-lift checks, 29,156,292 interval nodes, maximum depth 6; zero witnesses, zero unresolved, zero Bernstein fallbacks. These are marked-lift checks, not a count of distinct unmarked graphs. The two stages and the prior excluded core types thus exhaust the claimed L=13 regime.

The separate [correlated block/parity theorem](rank5-correlated-block-agent6.md) proves a strictly stronger generic signed-tail bound and certifies the first eight stage-1 exceptions without lift enumeration. This full census instead uses the faster complete actual-lift fallback for all exceptions, so its completeness does not depend on the new block solver.

## Replay

From sims/ (Python 3 and NetworkX, C++17 with assertions enabled):

```sh
python3 rank5_quotient_prepare_agent6.py cores4.txt
python3 rank5_lift_prepare_agent6.py lifts5.txt
g++ -std=c++17 -O3 -march=native rank5_quotient_fast_agent6.cpp -o quotient-fast
g++ -std=c++17 -O3 -march=native rank5_quotient_lift_fast_agent6.cpp -o quotient-lift
mkdir -p logs13
# Any disjoint exhaustive partition of first lengths 1..26 is valid.
for i in $(seq 0 15); do
  for a in $(seq 1 26); do
    echo "$i $a $a"
  done
done | xargs -P 4 -n 3 sh -c 'i=$0; a=$1; b=$2; ./quotient-fast cores4.txt 13 42 "$i" "$((i+1))" "$a" "$b" > "logs13/c${i}-${a}-${b}.log" 2>&1; echo "$i $a $b exit=$?"' > logs13/status.log
python3 rank5_quotient_prepare_agent6.py cores4-check.txt 13 logs13
grep -h '^FAIL ' logs13/*.log | sort -u > failures13.txt
./quotient-lift cores4.txt lifts5.txt 13 < failures13.txt > lift13.log
python3 rank5_lift_replay_check_agent6.py logs13 lift13.log
```

The actual run used 79 shards rather than 416, and two disjoint replay batches (2,026 and 726 profiles). The independent checker accepts both forms. SHA256: cores4.txt bcf02f32769fe8f4967b39ba5441a8214007fe6fbe63936feded07bbd8f7d35e; lifts5.txt c369960fefcc7784e3a4f6d31aa51254767193233ad2f8ed7b5b5d6e9d749413; sorted complete stage-1 FAIL lines dd31733b7378bb8eb48c4f55db584f5737f4b7158a420b640775e50c625bf0a8. The theorem is computer-assisted, not Lean-formalized or independently reviewed. No additional original-problem count.
