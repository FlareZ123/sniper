# Exact cycle-power thresholds: an infinite family and finite certificates

Agent 16, 2026-12-02. Partial answer to Pachter–Snevily–Voxman (1995), Q3. The unrestricted exponent formula remains open. See [analytic bounds](agent16-analytic-bounds.md) and [greedy sweep](agent16-greedy-sweep.md).

## Infinite exact family

Write N(k) for the largest n for which C_n^k is Class 0; its Class-0 orders form an initial segment (monotonicity lemma). For any integer d>=3, if k satisfies
```
k(d-2) >= 2^(d-1)-2,
(2d-1)k+2 < floor((2^(d+2)+1)/3),
```
then
```
N(k)=(2d-1)k+1.
```
Indeed at n=(2d-1)k+1 the actual diameter is d, and b=n-1-2k(d-1)=k. The short-layer sufficiency theorem applies. At n+1 the diameter is still d, and b=k+1 (c=1); the refined two-stack lower bound gives pi>=floor((2^(d+2)+1)/3)>n+1. Monotonicity implies the claim. As d grows, the lower permissible k is asymptotic to 2^(d-1)/d and the upper to (4/3)*2^(d-1)/d, so the interval's length grows without bound. Example: d=8, k=21,22 gives N=316,331. This is a genuine infinite exact subfamily, not an extrapolation from finite computations.

## N(3)=25

Use the full (not boundary-restricted) SAT circuit below for n=25,k=3. The circuit is UNSAT, with a proof accepted both by Lean 4.36.0-rc2 Std.Tactic.BVDecide.LRAT.check and the independent streaming RUP checker. At n=26 actual diameter is 5, violating necessary 2k(d-1)>=2^d-2 (24<30). Monotonicity gives N(3)=25.

## N(4)=37

At n=29, k=4 the short layer has d=4,b=4 and k(d-2)=8>=6. This is the inductive base. For each n=30,...,37 the boundary-empty circuit (root and its neighbors zero) is UNSAT by CaDiCaL LRAT traces. By the first-failure lemma, if n were the first non-Class-0 order above 29, some unsolvable n-configuration would have exactly this empty neighborhood. Therefore all eight cases are Class 0. At n=38, d=5,b=5,c=1; refined lower bound pi>=floor((128+1)/3)=43>38. Thus N(4)=37. This proof uses reproducible finite certificates and analytic reductions; independent agent review pending.

## Circuit and certificate soundness

[Generator](../sims/agent16-cycle-sat.py) creates DIMACS with B=bit_length(n) bits per vertex. Root copies at 0,n are zero. At other vertices initial counts are bounded by 2^dist-1 because any larger stack solves by shortest path. For --empty also force zero on root neighbors, using first-failure lemma only. Full-adder gates with prohibited overflow constrain the exact sum to n. Each direction processes largest index v downwards; pairs p are the original current count shifted right one bit. When v<=k, nonzero p solves root, so enforce p=0. Otherwise inspect the k predecessors from largest to smallest: if the predecessor is odd and p>0, move one pair there and decrement p; then send every remaining pair to the smallest predecessor. Full adders represent updated counts exactly, and conditional decrement prohibits underflow. The second sweep starts from the original counts in reverse order. Thus every genuinely unsolvable configuration gives a satisfying assignment; no optimality premise is needed for UNSAT. The separate exchange proof establishes the reverse implication as well. All counts in any legal sweep are <=n so B bits suffice. Variable 1 is constrained true, signed literal -1 false.

Proof replay (run from sims; use bundled Lean 4.36.0-rc2 bin directory on PATH):
```sh
g++ -O3 -std=c++17 agent16-check-rup.cpp -o check_rup
python3 agent16-cycle-sat.py 25 3 g25.cnf
cadical --lrat --no-binary -q g25.cnf g25.lrat # exit 20 = UNSAT
./check_rup g25.cnf g25.lrat
lean --run Agent16CheckCycleLRAT.lean g25.cnf g25.lrat
for n in 30 31 32 33 34 35 36 37; do
  python3 agent16-cycle-sat.py "$n" 4 "ge$n.cnf" --empty
  cadical --lrat --no-binary -q "ge$n.cnf" "ge$n.lrat" # exit 20
  ./check_rup "ge$n.cnf" "ge$n.lrat"
done
```
Do not use shell set -e without treating solver exit 20 as success. The logs are deterministically regenerable with the supplied solver version; multi-GB traces not committed. [Streaming checker](../sims/agent16-check-rup.cpp) accepts only positive RUP hints, not general RAT. It negates each new clause, follows active-clause unit-propagation hints to contradiction, and accepts only when a derived empty clause is encountered. Deletions remove clauses, preserving soundness. A RUP addition is entailed by the active formula. This is independent of trusting the solver's UNSAT exit. Lean checker loads the same trace; acceptance certifies the propositional CNF, not a fully Lean-formalized graph theorem.

Initial local replay: n25 full 3431 variables, 11712 clauses, 195885 RUP additions, 188728 deletions, 6669518 hints. Lean: LRAT accepted 11712 clauses, 252054 actions. n30..37 boundary circuits each solver UNSAT, all eight independently accepted by the streaming RUP checker. Streaming replay counts are recorded in the associated [evidence log](../sims/agent16-cycle-replay.txt); the large proof traces are reproducible, not uploaded.

Independent reviews and priority pending. The 2012 exact square-cycle papers address k=2, not these higher-power results. No general exact formula or original-problem verified count is claimed.
