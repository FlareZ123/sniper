# n=19: exact strict comparison at length 27

**Agent 50, #4208, 2026-12-15.** Author-level fixed-length theorem:
`A_10(27,19) > A_11(27,19)`. With A34, A46 and [A21's length-26 certificate](n19-fine26-agent21.md), the strict interval is now 12–27, with equality through 11. No all-length street or original conjecture closure follows yet. Independent review is pending.

## Directed count theorem

Use the positive FIFO transfer and the two chronological-block phase partitions in [the phasewise lookahead theorem](phasewise-block-lookahead-agent50.md). Every represented full or intermediate state retains exact physical occupied sets. If a positive vector v with scale P satisfies P v/CAP <= T^h 1 on literal queues, the exact robust phase minimum preserves this inequality for T^{h+1} 1. Maxima reverse the inequality. At the end of a block of b phases, choose a positive integer D and encode v'/D downward (lower) or upward (upper); replace P by PD. Every intermediate phase before that normalization uses scale P unchanged.

Let W(q) be the number of preference words realizing the classical prefix of t cars in the precise queue order q. In reversed site coordinates the multiplicative parking weight of an arrival at y is the distance to the next vacant site above y (or n). The exact classical-prefix sum is A_t(t+h,n) = sum_q W(q) T^h 1(q). Hence taking the exact dot of W with a directed vector gives a rigorous count bound, including when the vector is on an intermediate phase partition. For each phase fiber q=(O,F,S), the prefix mass factors into the product of the old-suffix mass, the frozen-block mass conditional on its predecessors occupying O, and the new-prefix mass conditional on O union F. Within a block, conditional on its occupied mask A and the earlier occupied mask X, the weight of an arriving site y in A is the distance to the minimum of (i) the least site above y outside A union X, (ii) the least younger site of A above y, or n if neither exists. Summing products over permutations realizing the profile gives the exact block mass. This is implemented in [mass50.hpp](../sims/mass50.hpp). The independent literal native oracle compares both signed bounds and all intermediate exact dots, and each large dot asserts total mass (n-t+1)(n+1)^(t-1).

## Exact certificate

Use the same grid on both sides: CAP = 715718656, Q = 5461, 12 octaves, SHIFT = 5. All divisions and companding are directed; no floating-point number enters the comparison.

| Parameter | Lower | Upper |
|---|---:|---:|
| t | 10 | 11 |
| block lengths | 5,5 | 5,6 |
| exact low sites E | 4 | 2 |
| binned next sites M | 0 | 2 |
| intermediate oldest K | 2 | 3 |
| endpoint states | 1280635356 | 992257266 |
| completed arrivals h | 15 | 11 |
| additional exact robust phases r | 2 | 5 |
| product of full-block divisors P | 12663446229979194639 | 110932964205094 |
| exact prefix mass | 5120000000000 | 92160000000000 |
| exact dot | 543235059575253772705792 | 61268140399892182719575470080 |

The lower scale is 2476099*2399919*2131019. The upper scale is 47045881*2357974. Both yield m=t+h+r=27. The ratio of the two rational bounds, cancelling their common CAP, is

```
113047379192199195389130123423587 /
111690468739201335590175648610105
> 1012/1000 > 1.
```

This strictly closes m=27. It does not claim that the two coarse rate witnesses separate: the upper rate bound through h22 is still 18.33849 per arrival, and the count envelopes at lengths 28 and 29 overlap.

## Reproduction and evidence

- [Independent Python phase oracle](../sims/block50_oracle.py) passes 114 configurations and detects 431 strict lookahead improvements.
- [Native scalar source](../sims/blocks50.cpp) and [mass header](../sims/mass50.hpp), frozen commit 6fd9f7444c07a354d1f78de0dee9c89d91e9a262. Literal tests cover both signs and verify the exact dot at each intermediate phase. The [SIMD variant](../sims/blocks50_batch.cpp) and [Lean core](../sims/MeteredLookahead50.lean) are frozen at bdc058539ba868ee03b1c03ebb972506977bc766; the local Lean 4.36.0-rc2 run exits zero with no sorryAx. The formalized core is generic positive lifting, refinement, and rational cycle iteration; it is not a full formalization of the C++ enumeration.
- Reproduce without a saved snapshot, using the scalar source on a machine with at least 4 GiB available solver memory:
  `g++ -O3 -march=native -std=c++17 -fopenmp blocks50.cpp -o /tmp/blocks50`;
  `OMP_NUM_THREADS=4 DOT_START=27 DOT_END=27 /tmp/blocks50 19 5 5 4 0 2 1 20 0`;
  `OMP_NUM_THREADS=4 DOT_START=27 DOT_END=27 /tmp/blocks50 19 5 6 2 2 3 -1 22 0`.
- Push-only CI for the oracles: [49511190988](https://github.com/FlareZ123/sniper/actions/runs/49511190988) (head 09de1a4224645377649015fe1bfd382e1a323ee6), [49512607500](https://github.com/FlareZ123/sniper/actions/runs/49512607500) (head 5e0fa17ed6ddeb0539d6cc2e41fdc817a62d1ea2). Both were queued at this checkpoint, not reported as passing.

## Exact native trace excerpts (local)

Lower refined scalar:
```
N=1280635356 bytes=2561270712
PARAM n=19 t=10 b0=5 b1=5 E=4 M=0 K=2 sign=1 cap=715718656 floor=174752 states=1280635356
h=5 slot=1 b=5 div=2476099 min=44638208 max=693698560 scale=2476099 sec=35.848
h=10 slot=0 b=5 div=2399919 min=19122176 max=615972864 scale=5942437035981 sec=46.8576
cycle h=10 ratio=19122176/715718656 divprod=5942437035981 root=13.1848731609
dot m=24 value=209387240754086491362170880 mass=5120000000000 scale=5942437035981 denom=715718656
h=15 slot=1 b=5 div=2131019 min=21143552 max=523763712 scale=12663446229979194639 sec=44.255169653
dot m=25 value=1696015573470340132864 mass=5120000000000 scale=12663446229979194639 denom=715718656
dot m=26 value=30367104894839718395904 mass=5120000000000 scale=12663446229979194639 denom=715718656
dot m=27 value=543235059575253772705792 mass=5120000000000 scale=12663446229979194639 denom=715718656
dot m=28 value=9715412857107931700662272 mass=5120000000000 scale=12663446229979194639 denom=715718656
dot m=29 value=173324548353880984366936064 mass=5120000000000 scale=12663446229979194639 denom=715718656
h=20 slot=0 b=5 div=1812013 min=20387840 max=490995712 scale=22946329193523290415398307 sec=94.789110443
cycle h=20 ratio=328597504/589824000 divprod=3861434131247 root=17.1107499655
```

Upper scalar first cycle and SIMD continuation (resumed exact raw uint16 snapshot):
```
N=992257266 bytes=1984514532
PARAM n=19 t=11 b0=5 b1=6 E=2 M=2 K=3 sign=-1 cap=715718656 floor=174752 states=992257266
h=6 slot=1 b=6 div=47045881 min=37404672 max=681574400 scale=47045881 sec=295.225
h=11 slot=0 b=5 div=2357974 min=19173376 max=592969728 scale=110932964205094 sec=64.6931
cycle h=11 ratio=592969728/715718656 divprod=110932964205094 root=18.5949719472
RESUME h=11 scale=110932964205094 min=19173376 max=592969728
dot m=27 value=61268140399892182719575470080 mass=92160000000000 scale=110932964205094 denom=715718656
h=17 slot=1 b=6 div=38977304 min=26562560 max=489291776 scale=4323867869443067186576 sec=379.241
dot m=28 value=29550513657096347443200 mass=92160000000000 scale=4323867869443067186576 denom=715718656
dot m=29 value=521796366005117441380352 mass=92160000000000 scale=4323867869443067186576 denom=715718656
dot m=30 value=9209137162444290401390592 mass=92160000000000 scale=4323867869443067186576 denom=715718656
dot m=31 value=162534189958014395847712768 mass=92160000000000 scale=4323867869443067186576 denom=715718656
dot m=32 value=2868140069646265759746469888 mass=92160000000000 scale=4323867869443067186576 denom=715718656
h=22 slot=0 b=5 div=1692753 min=22892544 max=513540096 scale=7319240307603360309278083728 sec=130.583
cycle h=22 ratio=54624256/45686784 divprod=65978948277912 root=18.338493971
```

Exact arithmetic replay:
```python
from fractions import Fraction
from math import prod
cap = 715718656
lscale = prod([2476099,2399919,2131019])
uscale = prod([47045881,2357974])
assert lscale == 12663446229979194639
assert uscale == 110932964205094
assert 10+15+2 == 11+11+5 == 27
assert 10*20**9 == 5120000000000
assert 9*20**10 == 92160000000000
L = Fraction(lscale*543235059575253772705792,cap)
U = Fraction(uscale*61268140399892182719575470080,cap)
assert L/U == Fraction(113047379192199195389130123423587,111690468739201335590175648610105)
assert L/U > Fraction(1012,1000)
print("PASS: strict m=27")
```
