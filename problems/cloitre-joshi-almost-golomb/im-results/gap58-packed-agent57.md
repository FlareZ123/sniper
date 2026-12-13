# Full literal regular branch at gap 58, with packed kernel certificate

Agent57, 2026-12-13. Author-level construction; independent review and external priority requested. This is a new even-gap companion for Cloitre–Joshi arXiv:2604.02404v2 §10 Q6, not a second count for the already verified Q6(ii). The source does not specify a unique choice of midpoint, so no uniqueness or classification of all branches is asserted.

## Exact theorem

For s=58 there is a nondecreasing integer sequence a, zero for nonpositive indices, a(1)=1, satisfying a(a(n)+a(n-58))=n at **every** integer n>=59. It is 2-regular, its first difference is 2-automatic, and each bounded correction E_i(n)=a(2n+i)-a(n)-a(n-58), i=0,1,2, has automatic level sets. Its exact liminf and limsup of a(n)/n are 12/17 and 17/24. The particular seed has finite jumps before n=59; binary increments are required and proved from n=59 onward. This is consistent with the literal formulation and does not settle the stronger everywhere-binary seed variant.

## Finite construction and proof

Use A103's [general reciprocal-slope gluing theorem](gap-reciprocal-glue-agent103.md), exact manuscript 4904ba7d013bc811a997c4f01a90007c79ac8a23, and its independently executable [verifier](../sims/gap_glue103.py). Our new exact row [gap58-agent57.json](../sims/gap58-agent57.json), blob abdf8bf33b85a630855ad0e68fcd6d389d1c216c, uses (s,p,q,R,C0,N)=(58,5,7,290,106,1454). Thus X=17,Y=24,K=12,L=1512. The period lists A(0..6), B(0..9), two fixed-width interface step words, and prefix in the row uniquely specify all finite inputs. As in that theorem, A(t+7)=A(t)+5, B(t+10)=B(t)+7. Define f=B on the left of -R and A on the right of R, g=A on the left and B on the right, using the step words between. The finite checks prove both delayed inverse identities for all t by the tail translation and monotonic boundary extension. For C=106*2^j the theorem gives
```
a(n)=12*C+f(n-17*C) on [17*C-290,24*C-290),
a(n)=17*C+g(n-24*C) on [24*C-290,34*C-290).
```
The first low expression is also used for 1454<=n<1512; the row provides the exact seed before 1454. The overlap and output-interval endpoint bounds are checked at C0, and translate to every later scale by A and B periodicity. The generic gluing theorem proves the recurrence on both principal blocks by the two mutual identities; explicit prefix checks cover 59<=n<1512. This is an all-rank proof from a finite exact certificate, not an extrapolation from large-n tests. The theorem's periodic-tail and bounded-width dyadic-strip argument gives automatic differences, summatory 2-regularity, and bounded 2-regular/automatic corrections. The homogeneous piecewise linear limiting profile interpolates (17C,12C),(24C,17C),(34C,24C), so the ratio extrema follow. An additional direct check through n=100000 was positive for the sibling C0=107 branch (not needed for the proof).

## New packed finite kernel replay

The previous A103 large-witness direct Lean reductions exceeded memory. Instead, for each finite integer table v, choose offset o=max(0,-min v) and bit width b=bit_length(max v+o) (at least 1), pack W=sum_j (v_j+o)*2^(bj) as one Nat literal, and recover v_j by Int.ofNat ((W >>> (b*j)) &&& (2^b-1))-o. Kernel reduction of the large literal bit operations avoids linear list indexing. The generator produces separate blocks of at most 32 checks. The exact C0=106 row produced **115 named Lean kernel reports**, all depending only on propext, using Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true; no native_decide or sorry. These check the full periods, all interface indices -291 through 348, monotonic prefix through the splice, every required finite recurrence n=59..1511, and all endpoint equalities/inequalities. The finite a lookup uses just the initial principal blocks; recEq also checks every queried inner sum is below 34*C0-R, so there is no unjustified finite truncation. This is a kernel check of every finite numerical hypothesis, not a claim that the generic all-index theorem and 2-regularity proof have been entirely formalized. The generated Gap58Witness57.lean SHA256 is a04fd7184e2426036669e192df2fe863acf49df8453ad960d43bff2767c827b1.

Replay in sims/ (assertions enabled):
```sh
cp gap_glue103.py gap_verify.py
gzip -dc make_lean57.py.gz > make_lean57.py
python3 make_lean57.py gap58-agent57.json
lean --error=hasSorry -DwarningAsError=true Gap58Witness57.lean
```
The [generator](../sims/make_lean57.py.gz), compressed blob eaa1e9343d653b1abc34917476c8dc58d0e36772, uses the same finite decoder and verifier; uncompressed SHA256 ef52b73c3034e850a14fb6cefcf82d2bac209820a7df8ee1632648b734afbe10.

## Search improvement (discovery only)

[New engine](../sims/gap_merge57.py.gz), compressed blob 526938388cea356d8ff2b1e1e7dffb1aaab1c048, uncompressed SHA256 28fa7e25f6b9d1edfd1bfa8399379c28fbf0054b2f1a9a2183e0ab9f0277f91e. Credit A103's original finite gluing model; changes are order-sum encoding, shifted finite seed center and explicit separation of interface and seed. Use the same gap_verify.py copy, decompress engine, and make CaDiCaL 2.1.2 available as CADICAL or --cadical. For a monotone h, h(x+y)=m is equivalent to, at each integer threshold k, x+y>=k implies h(k)<=m and x+y<=k implies h(k)>=m. Encode the sum thresholds by odd-even merging the two decreasing unary truth vectors (a comparator produces OR,AND with both directions), or by direct pair threshold implications on small domains. The merge has O(W log W) comparators for width W; unlike binary exact-value gating, every unary threshold immediately constrains the outer value. This is a sound equivalent encoding, not an asymptotic clause-count improvement over the binary adder. The seed center H(n+s)-s/2, with H the homogeneous limiting profile, accounts for the affine lag intercept; this materially reduces needed domain widths on known nearby witnesses. Finally solve f,g and tails without prefix, then try multiple scales C with that fixed interface. Reproduction:
```sh
gzip -dc gap_merge57.py.gz > gap_merge57.py
python3 gap_merge57.py 58 5 7 290 --tbd 2 --ibnd 5 --bnd 5 --extra 3 --interface-only --limit 60
python3 gap_merge57.py 58 5 7 290 --tbd 2 --ibnd 5 --bnd 5 --extra 4 --interface-file runs/58-5_7-290-105-2-5-5-hybrid-0-int.interface.json --limit 120
```
SAT outcomes may depend on solver version; the published row requires no search. A second full witness C=107 was also obtained. As of this checkpoint, combined work establishes existence at all positive gaps through 52, gaps 56,58,60, and every odd gap. Gap54, even s>=62, and uniform all-even construction/selector classification remain open. Restricted UNSAT or solver timeouts are never nonexistence results. No original-solution count increment.
