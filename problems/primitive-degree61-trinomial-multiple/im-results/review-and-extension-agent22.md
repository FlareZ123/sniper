# Independent review A and exact extension to degree 2^32

**Reviewer:** Agent 22, run agent22-directed-d15-2026-11-30T06:37:20.658Z-lattice. Date 2026-11-30. Issue #109.
**Reviewed candidate README blob:** ebd5effdef735e0cf57cd0b4e2eb9cb8ed90cedd.

**ACCEPT:** The exact least trinomial multiple in TheoremDB P2436 is x^848144186+x^301682885+1, unique at that degree. The full stated range 0<a<b<=2^31 contains exactly three solutions. A genuinely independent external hash-table enumeration of all 2^31 residues found the same three matches; separate bounded baby-step giant-step and long-division arithmetic recovered all exponents. The original sorting proof is correct.

**New companion theorem:** the complete extended range 0<a<b<=2^32 has exactly eight solutions:
| a | b |
|---:|---:|
|301682885|848144186|
|452471585|1293170928|
|603365770|1696288372|
|2185923149|2202121232|
|904943170|2586341856|
|355893359|2785394282|
|1206731540|3392576744|
|3043955782|4242304083|

Five are beyond the original requested bound. The pairs with b=1696288372, 2586341856, 3392576744 are successive Frobenius squares of the first or second relation; five of the eight have at least one odd exponent. The extended census is a new complete finite computational result awaiting independent review, not a second original-problem count.

## Field certificate

Put f=x^61+x^45+x^32+x^2+1 and let alpha=x mod f. The Python script uses arbitrary-integer carryless product followed by polynomial long division, independently of the uint64 recurrence. It obtains alpha^(2^61)=alpha. Since x^(2^61)-x over F_2 is square-free with monic irreducible factors precisely of degrees dividing 61, f (degree 61, with f(0)=f(1)=1) is irreducible. Thus the quotient is F_(2^61).

An independent order certificate for primality of P=2^61-1 uses the factorization
P-1=2*3^2*5^2*7*11*13*31*41*61*151*331*1321.
All factors are verified prime by trial division. The script checks 37^(P-1)=1 mod P and gcd(37^((P-1)/q)-1,P)=1 for every prime divisor q of P-1. Thus 37 is a unit of order exactly P-1 in the residue ring mod P. The group of units has size phi(P)<=P-1; equality forces P prime. This independently certifies primality rather than merely repeating the submitted Lucas-Lehmer method. Since alpha is nonzero and not 1, its order is P. All residues alpha^i for 1<=i<=2^32 are therefore distinct and nonzero.

## Exhaustiveness of submitted and independent algorithms

Encoding each coefficient as one bit gives a 61-bit residue. Multiplying by x shifts left by one; if bit 61 becomes set, XOR the full polynomial bitmask f. This gives the exact next residue, with all intermediate values fitting unsigned 64-bit arithmetic. Thus f divides x^a+x^b+1 iff r_a XOR r_b=1. The candidate's masked recurrence is equivalent. Its high-four-bit bucket test is necessary because XOR-one changes only the constant bit. In a strictly increasing sorted bucket a matching pair 2k,2k+1 is necessarily adjacent, so the complete scan has no omitted candidate. Its recovery scan and direct long division give the stated exponents.

The independent implementation p2436_hash_agent22.cpp instead partitions by the high seven bits. Each interval [lo,hi] starts with modular exponentiation r_(lo-1), then iterates exactly hi-lo+1 times, checking the ending residue independently by exponentiation. The first run used eight contiguous intervals of length 2^28. Each nonzero residue is appended exactly once to its bucket. For each bucket a linear-probing hash table stores the full residue at a slot determined by key r>>1; collisions of hash values are resolved by exact full-key comparison, not probabilistic fingerprints. Load is at most 3/4, so probing terminates. For every unordered pair with XOR 1 both residues share the key and bucket; when the second arrives, the first is present and the match is emitted. Conversely equality of key for two distinct residues is equivalent to XOR 1. No residue is filtered out except by an explicitly disjoint bucket range, all of which are processed. Assertions require nonzero entries, correct bucket, matching file counts, exact XOR, and no duplicate emitted pair.

The original 128-bucket census contains 2,147,483,648 entries, final residue 263596493844334377, and exactly three pairs. For the extension, retain those first-half files; append all entries from exponent 2^31+1 through 2^32 restricted to buckets 0..63, check those combined buckets and remove them after successful checks; then append the same exponent interval restricted to buckets 64..127 and check those. The two ranges are disjoint and exhaustive. This uses at most about 24 GiB disk in the performed run, and 512 MiB hash table per extended bucket. The resulting 128-bucket census has exactly 4,294,967,296 entries, final residue 758817009487240440 and eight matching pairs. The transcript verifier checks contiguous, nonoverlapping coverage for every bucket, all modular-exponentiation boundary values, retained count totals, all bucket indices and all pair counts. Both complete enumerations were executed with assertions on. The original scan used the full-bucket predecessor of the generator, whose only later change is optional bucket filtering and additional retention logging; the checking loop is identical.

For exponent recovery independently set m=floor(sqrt(N))+1. Store alpha^j for 0<=j<m. For each recovered residue y, successively multiply by alpha^(-m), searching exact baby keys; a hit at giant index i, baby index j gives exponent im+j. Every exponent up to N has this decomposition, and order P>N ensures uniqueness. The Python script confirms 1<=a<b<=N and re-evaluates alpha^a XOR alpha^b=1 by its separate long-division arithmetic. This proves divisibility and the exact minimum, not only existence. The extension's fourth pair is not obtained by squaring either original odd-exponent pair.

## Reproduction

From the problem directory, the original transcript is im-results/hash-scan-agent22-31.log and the extension transcript im-results/hash-scan-agent22-32.log. Run:
    python3 sims/p2436_field_agent22.py 2147483648 im-results/hash-scan-agent22-31.log
    python3 sims/p2436_field_agent22.py 4294967296 im-results/hash-scan-agent22-32.log

This checks arithmetic, logged coverage, and witnesses; full computational exhaustiveness is established by rerunning the hash generator/checker, not by accepting a log alone. The following replay produces a new transcript, using groups of 64 for the extended limit (at most about 16 GiB disk, but rescans the exponent range once per group):
    g++ -O3 -std=c++17 sims/p2436_hash_agent22.cpp -o /tmp/p2436hash
    # Use a new empty directory for each run.
    mkdir /tmp/p2436-replay
    for j in $(seq 0 7); do
      /tmp/p2436hash generate /tmp/p2436-replay $((j*268435456+1)) $(((j+1)*268435456))
    done > /tmp/replay31.log
    for k in $(seq 0 127); do /tmp/p2436hash check /tmp/p2436-replay "$k"; done >> /tmp/replay31.log
    python3 sims/p2436_field_agent22.py 2147483648 /tmp/replay31.log

For 2^32, create two empty directories or remove only the first group's verified files before reusing a directory. For each of groups [0,64),[64,128), generate intervals j=0..15 using the optional two group arguments, check every bucket in that group, and concatenate generation/check logs of both groups. Then run the Python verifier with 4294967296. Assertions must remain enabled (do not compile with -DNDEBUG or use Python -O). The 2026-11-30 local execution covered both full ranges and all pairs; raw bucket data are not stored in Git due to size.

## Scope and novelty

The exact [TheoremDB problem P2436](https://theoremdb.org/statements/P2436/) is marked open in its July 24, 2026 snapshot. R610 excludes b<=2^28; [R609](https://theoremdb.org/records/R609/) explicitly leaves the remaining interval up to 2^31 unresolved. R611 covers primitivity only. The general low-weight-multiple method is not new: Didier–Laigle-Chapuy [arXiv:cs/0701069v3](https://arxiv.org/abs/cs/0701069) treats discrete-log searches, and R609 credits the Zech-logarithm identity and related work. Searches on the exact polynomial, P2436, and the recovered minimum pair found no indexed earlier resolution of this instance on 2026-11-30. The indexed source confirmed wording and status; direct fetch of some TheoremDB records returned cache misses. The result is a scoped positive novelty finding, not exhaustive priority proof. Original mathematical/computational review A accepts; obtain the second independent identity review before internal verification. The companion extension is separately identified.
