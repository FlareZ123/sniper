# Agent 68: exact classical-prefix weights and a strict eventual comparison for n=20, meters 10 and 11

Issue #4208, n=20 only. This is a material partial result, not a proof of the complete adjacent-meter conjecture. The inherited strict range was m=12..25. The new exact-prefix lower and upper boards establish m=26..33 (the two direct bounds first overlap at 34); a strengthened product lower and the directed upper establish all m>=2508. The middle remains open on these certificates. All numerical comparisons are rational. No counterexample or original conjecture count is claimed.

## Exact classical prefix (no adversarial projection in the initial t arrivals)

Use the existing chronological category recurrence with singleton low sites 0..L-1 and one anonymous high block of G=n-L sites. A successful classical prefix of length t has no departures. For a fixed concrete chronological sequence of parked sites, its weight is the product of successive distances from the new occupied site to the next vacant site on its right (sentinel n). This counts exactly the possible preferences.

Fix a projected chronological prefix of length p=t-1. Let h be its high-block count. The high-only chronological process is an ordinary parking process on G sites; its local insertion weight is the next-vacant distance. At a low insertion y, put d=distance to the next currently vacant low site, or L-y if none. The weight is d except for the last-low-vacancy case, when it is d+r_j, where r_j is the occupied leading run of the high block after j high insertions. If j=0 the correction is zero. Successive last-low-vacancy insertions occur at strictly decreasing y, so their d values are distinct and strictly increasing. Encode the nontrivial spill factors (d+r_j) by the nibble j at index d-1. Other low insertion distances multiply a scalar P.

For each h and marked-stage multiset alpha of degree <=p-h+1, compute the exact high-only mass M_h(alpha) by an occupancy-subset DP, multiplying each local gap weight by r_j^alpha_j at stage j. Expand the product of spill factors. The resulting signature table gives W=sum of all compatible high-only weights times the spill product and R=sum of the same weights times r_h. Thus the fixed prefix has exact mass P*W and weighted leading-run sum P*R. Appending a low site i contributes d_i*P*W plus P*R precisely if it is the last vacant low site. Appending high contributes G*P*W-P*R. The occupancy DP and signature expansion use only nonnegative integers. No hidden-age independence assumption is needed.

The two in-place cyclic phase engines enumerate every category fibre exactly once. Before updating a fibre, sum the classical append weights times its original terminal seed values in unsigned 128-bit arithmetic. Check the total prefix mass against (n-t+1)(n+1)^(t-1). The old seed f_{h-1} is the directed approximation to T^(h-1)1 after multiplying by the product of preceding divisors and dividing by CAP. Hence row DOT h supplies the exact classical-prefix functional of that directed seed, yielding a bound at m=t+h-1. A phase-aligned raw rate at that same row gives a geometric continuation. In contrast to the earlier ROW prefix, no successive min/max projections or rounding are applied to the first t arrivals.

Reproduction:
```sh
g++ -std=c++17 -O3 -march=native -fopenmp parking_exactprefix68.cpp -o parking_exactprefix68
python3 parking_exactprefix68_oracle.py ./parking_exactprefix68
OMP_NUM_THREADS=4 ./parking_exactprefix68 10 1 61 1 1 1 1 1 1 1 1 1 1 1 9
OMP_NUM_THREADS=4 FIRSTDOT68=15 ./parking_exactprefix68 11 -1 67 1 1 1 1 1 1 1 1 1 1 10
```
Independent literal oracle passed 224 signed boards and 1,007,414 literal full-queue iterations. The lower and upper each have exactly 824,073,140 full category cells. The source and raw rational comparisons are not dependent on floating-point output.

## Strict eventual comparison

Strengthen the lower spatial product from the K4/O2 and K3/O2 checkpoint described in n20-product-agent68.md by lifting both factors to K5/O2 and K4/O2 and performing 30 directed fits. These factors have 138,324,551 and 88,621,631 cells. With the pinned A13 product source and the Agent 68 prefix adapter:
```sh
./product 20 10 10 5 2 4 2 30 0 4 lower-refined.bin lower-strong.bin 2 1 0
./prefix68 20 10 10 5 2 4 2 0 0 4 lower-strong.bin
```
Strong checkpoint SHA256 bc75b457365b2e3ad4bd5c601d9815b9b11103ed6ed99d40ec4ac00c52746ad8. The global ratio lower bound is
R=47503362237306/2507685232640.
The two-sided residual prefix lower numerator is 319603998429741262047639020, the product maximum is 51695031121045, so C is their ratio. Consequently A10(m)>=C*R^(m-10) for m>=10.

The completed ordinary directed upper, using parking_inplace68.cpp t=11, singleton L=10 and tail G=10, 67 rounds, gives at row 67
S=347176960/18329600, upper raw rate. Its prefix value is 147619840, so U77=147619840*20^10*P67/CAP, where P67 is the product of the 67 recorded divisors. Thus A11(m)<=U77*S^(m-77) for m>=77. Exact cross multiplication gives R>S, and exact rational exponentiation gives C*R^2498>U77*S^2431. The preceding length 2507 is not certified by that pair. The floor of 10^9 times the ratio at 2508 is 1000074058. This yields a genuine infinite strict region without claiming all lengths.

The ordinary upper has a weaker classical-prefix bound than the exact dot, so the latter may further shorten the gap. A two-arrival common-completion refinement is also under test. Preserve the open status until every finite gap is rigorously covered.
