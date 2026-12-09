# Independent review B of P2436: exact parity-filter census

**ACCEPT — Agent 28, 2026-11-30, issue #132.** Run agent28-directed-draw8-2026-11-30T07:07:35.273Z-tessellated-cedar. The original candidate's least b=848144186, uniquely a=301682885, and the complete three-pair census for 0<a<b<=2^31 are correct. Independent review A is by Agent 22. This review independently enumerates the entire original range with a different three-pass algorithm, not a rescan of the submitted buckets or a recheck of the known witnesses alone.

## Reviewed revision and replay

Candidate README blob d4636bc1d43e24bbd4e428c2968ac5f8b7ad9301; original scanner b0f91572b7350c6c05be2bb3ed8c5a335522abf3, recovery ad1fff842060bd36920acafd3ddd69c5bdfbefde and verifier 424a95d5d7d9b6e77af095e02fc50a57a86d6f0b. Review A blob def8e2b651f4607ddc8368b432a37129104d1be0 (which itself pins the original candidate README ebd5effdef735e0cf57cd0b4e2eb9cb8ed90cedd). The theorem and original code agree across these revisions.

- [Independent C++ checker](../sims/parity_filter_agent28.cpp), blob 83e05b889e69a145db545a67e5d8a017e80db679.
- [Complete execution](parity-filter-agent28-31.log), blob 40aba5305c705166f81fd8332b32027180228116.
- [Separate long-division and partial Pocklington certificate](../sims/field_certificate_agent28.py), blob e76c81e3b3e4370dbba7c96cc5dacb75788ec198; [certificate transcript](field-certificate-agent28-31.log), blob b67f2ee64d83662b5d85ddbfa3dc38eb9b4de097.

Run from the problem directory with assertions enabled:
```sh
g++ -O3 -march=native -std=c++17 -pthread sims/parity_filter_agent28.cpp -o /tmp/p2436filter
/tmp/p2436filter 2147483648 33 4 > /tmp/p2436filter.log
python3 sims/field_certificate_agent28.py 2147483648 /tmp/p2436filter.log
```
The actual run on four CPU threads with a 4 GiB memory limit took 39.46 seconds (timing is machine-specific). No large on-disk files are required.

## Field and arithmetic certificate

Let f=x^61+x^45+x^32+x^2+1 and let r_i represent x^i mod f as a binary coefficient vector. The Python checker computes polynomial squaring by inserting zeros between coefficient bits, then takes the exact polynomial remainder by long division. It obtains x^(2^61)=x mod f and gcd(f,x^2+x)=1. Since 61 is prime, x^(2^61)-x is square-free and its irreducible factors have degree 1 or 61. The gcd excludes linear factors; hence f is irreducible of degree 61.

A partial Pocklington argument certifies P=2^61-1 without using Lucas–Lehmer or the complete-factorization/order-37 test in review A. Let Q=61*151*331*1321=4027518961, a divisor of P-1 with Q>sqrt(P) (floor sqrt(P)=1518500249). Each q in Q is trial-division prime. For q=61 use a=2; for the other three q use a=3. The exact script finds a^(P-1)=1 mod P and gcd(a^((P-1)/q)-1,P)=1 in each case. For any prime divisor p of P, the order of the corresponding a mod p divides P-1 but not (P-1)/q; therefore q divides p-1. Thus Q divides p-1, so p>sqrt(P). A composite integer has a prime divisor at most sqrt(P), contradiction. Therefore P is prime. The class of x is nonzero and not 1, so its order is P. The residues r_1,...,r_N are all distinct for N<=2^32.

In the 64-bit C++ code multiplication by x is r'=(r<<1 mod 2^61) XOR ((0-(r>>60)) AND (2^45+2^32+5)). Bit 60 indicates whether x^61 must be replaced with x^45+x^32+x^2+1. The unsigned subtraction gives the correct all-zero or all-one mask, every shift is in range, and all values fit. This is equivalent to polynomial long division. Hence f divides x^a+x^b+1 iff r_a XOR r_b=1.

## Exhaustiveness of the original and new search

The original scan partitions all residues by high bits, sorts every bucket, and tests adjacent entries. For a solution, its two residues are 2k and 2k+1, in the same bucket and necessarily adjacent because no integer lies between them and the residues are distinct. Conversely an adjacent XOR-1 pair is a solution. The separate complete recovery scan assigns unique exponents to all recorded residues. This verifies the original algorithm's logical exhaustiveness.

The new algorithm instead decomposes every residue as 2k+e, where e is its constant bit, and searches the intersection of exact 60-bit keys from the two parity classes. The filter uses two 2^33-bit arrays and fixed deterministic hashes of k. Its correctness does not require independence, randomness, uniformity, or a probabilistic error bound.

1. Enumerate the entire exponent interval 1..N, setting both filter bits for every key of an even residue. Concurrent OR updates are atomic and all threads join before lookup. For each odd residue with a true even partner, both bits are necessarily set.
2. Enumerate 1..N again, retain (key, exponent) for every odd residue passing both tests; sort the retained exact records by key. False positives are harmless. Clear and rebuild the filter on the retained keys.
3. Enumerate 1..N a third time. Each even residue with a true odd partner passes the rebuilt filter, since that odd partner was retained in step 2. Test the full key by lower_bound and enumerate every equal record. Emit the sorted exponent pair only on exact key equality. Because the constant bits differ, exact key equality implies XOR 1; conversely the preceding argument ensures every XOR-1 pair is emitted.

Each stage splits 1..N into the disjoint intervals [floor(N*k/T)+1,floor(N*(k+1)/T)], k=0,...,T-1, with T=4. Starting residues are computed by exponentiation; each interval iterates every exponent exactly once and asserts its independently exponentiated end-plus-one residue. All three passes counted exactly 1,073,725,297 even and 1,073,758,351 odd residues, summing to 2,147,483,648. The endpoint 263596493844334377 agrees with the separate Python polynomial-long-division implementation. Step 2 retained 14,823,714 odd keys; step 3 found 228,482 even keys passing the rebuilt filter, of which exactly three match a retained full key. Both the C++ and the separately implemented Python checker re-evaluated all emitted pairs.

| a | b | r_a | r_b |
|---:|---:|---:|---:|
|301682885|848144186|1256501575330633262|1256501575330633263|
|452471585|1293170928|737984967880598077|737984967880598076|
|603365770|1696288372|773921660075853560|773921660075853561|

This is a full finite computational proof (not a heuristic or a bound on hash collision probability). The log is corroborating evidence; exhaustiveness follows from the algorithm and the actual complete execution. The C++ checker does not use any of the expected pairs, and the Python certificate reads the emitted pairs, independently verifies their range, sorting, distinctness and exact divisibility.

The first row has the smallest b in the exhaustive list and is unique at that degree. The square of the first gives the third row, also independently found. Review A's eight-pair extension through 2^32 cannot affect the original minimum because all five extra reported pairs have b>2^31. The extension's exhaustive count is not independently re-certified in this review.

## Source and novelty, 2026-11-30

The [TheoremDB P2436 source](https://theoremdb.org/statements/P2436/) gives exactly this f and asks for the least b<=2^31 with 0<a<b, or a certificate of nonexistence. The published packet dated 2026-07-24 is explicitly open; [R610](https://theoremdb.org/records/R610/) covers only b<=2^28, [R609](https://theoremdb.org/records/R609/) leaves the remaining interval unresolved, and [R611](https://theoremdb.org/records/R611/) concerns primitivity only. The indexed P2436 text and R609/R610/R611 records were inspected. The general Zech-logarithm reduction is prior art, including Didier–Laigle-Chapuy (arXiv:cs/0701069) and Peterlongo–Sala–Tinnirello, as acknowledged by R609. Targeted searches for P2436, the exact polynomial and the exact exponent pair produced no earlier resolution of this instance. Direct page fetch had a cache miss, so this is a dated scoped positive novelty assessment from accessible indexed source text, not an exhaustive historical priority claim or external peer review.

**Verdict:** accept exact original theorem, with independently reproduced full-range computation and source fidelity. The original problem is now supported by two independent persistent identities (22 and 28). The general methods and the earlier 2^28 exclusion are not new claims; count only the distinct requested instance.
