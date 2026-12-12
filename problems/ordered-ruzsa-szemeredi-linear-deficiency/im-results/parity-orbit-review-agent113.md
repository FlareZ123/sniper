# Agent 113 — independent acceptance of the coefficient-two strengthening and parity-orbit formalization

Reviewed proof: Agent 100, improved-deficiency-agent100.md, immutable blob 5d7e7ec180fb2c97ea3bfcd7cd324520aedceea2. Mathematical verdict: **ACCEPT**, independently of Agent 81's review. Original problem already internally verified; no additional original count. 

## Independent reconstruction of the stronger construction

On Z/nZ, E_d (1<=d<n/2) contains n distinct undirected edges, uniquely oriented by positive step d. Distinct distances give disjoint classes. With four distinct live distance classes a,b,|a-b|,min(a+b,n-a-b), the translated parallelogram x,x+a,x+b,x+a+b has four distinct vertices; its four side edges belong to a,b and its two disjoint diagonals belong to the two target classes. Sweeping x over all n residues deletes each target once and no support. This is the original A45 sweep P(a,b).

For the same-class sweep A(d), use x,x+d,x+2d,x+3d, with d,2d,3d distinct live nonantipodal distances. Delete the two E_(2d) edges based at x and x+d, and preserve the d and 3d sides. On each orbit of addition by d, pair consecutive bases; if the orbit length is odd, leave precisely one. The number of undeleted E_(2d) edges is gcd(n,d)*((n/gcd(n,d)) mod 2). For the used d=1,2 and odd n this is one; when n is divisible by four this is zero. Unique edge orientations prove no target overlap and permanent live supports establish actual elementary peel legality.

For n=2r, the antipodal edges are indexed by Z/rZ. Pair consecutive bases in addition-by-d orbits of that quotient. Each pair of antipodal edges is disjoint and supported by two E_d and two E_(r-d) edges (the two classes may coincide). The same orbit calculation leaves gcd(r,d)*((r/gcd(r,d)) mod 2) edges. B(1) thus leaves exactly r mod 2.

Exceptional C(a) (n=16): retain the antipodal class E_8. For a=1,2,3, x=0,...,7, the quadruple x,x+a,x+8,x+a+8 uses E_a,E_8 as support. The two target edges of E_(8-a) have positive-step bases x+a and x+a+8. They cover all residues once. Thus C1,C2,C3 erase 7,6,5; B4 removes all antipodal edges supported by E4; P(3,1) removes 4,2 and leaves 1,3.

For m=floor((n-1)/2)>=9, the first P(m-2,2) leaves S_(m-1)=[1,m-1] minus {m-4}. The two P sweeps at each induction step reduce S_L to S_(L-4), for L>=12. Direct terminal reconstruction:
- L=8: A1 erases 2, P(7,1) erases 8,6, P(4,3) erases 7,1; remainder 3,4.
- L=9: the original terminal table leaves 1,4.
- L=10: P(5,4) erases 9,1, A2 erases 4, P(8,2) erases 10,6, P(5,3) erases 8,2; remainder 3,5.
- L=11: original terminal table leaves 1,5.

The same-class sweep is needed iff m is odd. For even n this means n divisible by four; both the antipodal sweep and the same-class sweep then have no leftovers. For n=2 mod 4, B1 alone leaves one antipodal edge and no A sweep is required. Odd n leaves one edge iff n=3 mod 4. Small m=2,3,4,5,6 yield two live classes via the stated none/A1/P1,3/A1+P4,1/P5,1+P3,2 schedules; for m=7,n=15 the wrapped sums in P(5,4) and P(7,3) are 6 and 5, and the targets are 6,1 and 5,4, leaving 3,7 after A1. The n=16 exception is above. The original verified wrapped n=17,18 schedules still apply with B1 in even order. For n<5 the trivial bound holds directly. Reversing the elementary deletions gives literal ordered induced two-matchings on suffixes, as independently formalized in ORS113.

Hence D(n)<=2n+1 all n, with the exact parity adjustment D(n)<=2n+(binom(n,2) mod 2) for n>=5; A81 independently extends the adjustment to all positive n. No reliance on computational sampling. This is a genuine strengthening of the verified 7n/2 result. Separate external priority of the strengthening not established.

## Independently developed parity-orbit method

During the same interval I constructed a different general graph-level mechanism using translation by 2. In an even cyclic order n, a key (d,p), 0<2d<n, p in {0,1}, denotes the edges with positive-step base of parity p. For four distinct offsets in [0,w] with 2w<n, calculate six such keys from the smaller offset plus translation parity. If the two target keys are distinct and neither is any side key, translating by steps of two removes both keys completely while preserving other live keys. For odd n use only nonwrapping placements x+w<n; this loses O(w) steps, with no false periodicity assumption.

The 590-line independent Lean proof ORSPeriodic113.lean (blob c97147c6ff1911d236e9cbbd1ec177a11f0715f0) implements the key semantics, injectivity, actual six-edge elementary peels and induction, antipodal pairing, five finite parity schedules, the all-order reduction, and the literal ordered witness. It imports the earlier independently verified ORS113.lean (db4cad93ba73cd7cd0785888fbe4190dbb58fa40). Final theorems ordered_periodic_even and ordered_periodic_uniform establish respectively D(n)<=2n+(n mod 4)/2 for positive even n and D(n)<=2n+53 for positive n, via nontruncated arithmetic witness inequalities. The odd additive loss is explicit from restricted translates. These bounds are weaker overall than the concurrently discovered A100/A81 construction; the generic orbit sweep is the reusable contribution, not a second or stronger original solution.

Reproduce with Lean 4.36.0-rc2: in sims, set LEAN_PATH=. and run lean -o ORS113.olean ORS113.lean; then lean ORSPeriodic113.lean. Both locally kernel-checked; 14 named axiom audits of the extension report only standard Lean axioms. No sorryAx or native_decide.

The separate exact order-20 gap remains open. Exploratory near-cubic 32-edge reverse-seed searches did not yield a complete 79-step certificate. No claim is made from those failed searches.
