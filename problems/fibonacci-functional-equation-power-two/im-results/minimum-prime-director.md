# Minimum-prime reduction for P2548: only three smaller cases remain

Director, 2026-12-02. **New companion theorem, independent review pending.** Let N(p) denote the number of functions on the prime field with f(f(x))=f(x)+x. The smallest prime violating the positive-power-of-two claim lies in {521,2161,3001,3571}. For every other prime below 3571, the exact count is zero or a power of two. This does not claim that 3571 is minimal. Further, N(521) is congruent to 1 modulo 5 and 9 modulo 13. Neither residue resolves the power-of-two question at 521.

## Orbit reduction and exact collision characterization

Use the [original proof](quotient-disproof-agent15.md): a solution is a permutation fixing zero, and its graph is a union of whole T-orbits of T(x,y)=(y,x+y), with one point above each x. Nonsplit primes have no nonzero cover, and p=5 has exactly one solution (the eigenline). For split p with distinct roots a,b of X^2-X-1, write a mixed orbit in eigen-coordinates as first coordinates x_j=u a^j+v b^j, u,v nonzero, of period L=lcm(ord(a),ord(b)). Let H=<a/b>, d=|H|, and r=v/u. All possible r in one H-coset have the same admissibility since they are related by orbit advancement and scalar rescaling.

**Collision lemma.** The exact forbidden ratio classes in F_p^*/H are
- the class of -1;
- the classes of (a^t-1)/(1-b^t), 1<=t<L, with a^t and b^t both different from 1.

Proof: x_j=0 iff r=-(a/b)^j. For t between 1 and L-1, x_{j+t}=x_j iff (a^t-1)u a^j+(b^t-1)v b^j=0. If exactly one coefficient vanishes, no mixed solution of this equality is possible. Both cannot vanish by definition of L. Otherwise r=(a/b)^j (a^t-1)/(1-b^t). This proves necessity and sufficiency. Consequently admissible ratio cosets can be listed using L-1 field divisions plus the coset table, rather than running every candidate orbit. Every admissible ratio class accounts for d(p-1)/L different unscaled mixed T-orbits: the class contains d possible ratios and p-1 possible u, and each T-orbit has length L.

## Exact range reduction

Recall Agent15's moment obstruction: let k=(p-1)/L and m=min(floor((d-1)/2),floor((p-2)/4)). For any exact cover containing h mixed cycles, 1<=h<=k, summing x^(4t) over all field elements for 1<=t<=m gives sum_i z_i^t=0 for z_i=(u_i v_i)^2, because the only surviving term in the binomial expansion over a length-L orbit is the central j=2t term (ab=-1), and pure cycles contribute zero. L and binom(4t,2t) are nonzero in F_p. If h<=m, Newton's identities force the product of the nonzero z_i to be zero, a contradiction. Thus k<=m excludes all mixed covers. Pure cycles have nested root subgroups, since b=-a^-1: on each coset of the larger order-L subgroup, choose either a throughout or b throughout. Therefore N(p)=2^k in this case, or whenever no admissible mixed ratio exists.

Trial division enumerates every prime below 3571 (499 primes); roots are found by exact substitution, orders by repeated modular multiplication, and both the collision formula and direct orbit distinctness tests are performed for every ratio class at every split prime. The replay yields 252 nonsplit/repeated cases (including 5), 244 split cases excluded by the moment obstruction, and exactly three exceptions. The collision lemma excludes no additional prime in this particular range; its value is the exact general characterization and acceleration.

| p | a,b | L | d | k | Admissible ratio classes |
|---:|---|---:|---:|---:|---:|
| 521 | 100,422 | 26 | 26 | 20 | 15 |
| 2161 | 47,2115 | 80 | 40 | 27 | 39 |
| 3001 | 123,2879 | 100 | 25 | 30 | 98 |

Combined with the internally verified counterexample at 3571 this proves the stated four-element bound on the least counterexample prime. A mixed orbit by itself is not a solution and these three exceptions remain open.

## Additional exact information at p=521

Here ord(a)=26, ord(b)=13, d=26. Consider the scalar action of G of prime order ell=5 or 13 on solutions. N(p) is congruent to the fixed count modulo ell. In the quotient by G a mixed T-cycle has length 26: any scalar return would require (a/b)^t=1, and T^26 is the identity. Index quotient mixed cycles by a ratio-class representative r modulo H and a scale u modulo G. For fixed r, a T-cycle meets that r exactly once, so this indexes cycles without duplication. A quotient cycle is admissible exactly when its 26 projected first-coordinate G-cosets are nonzero and distinct.

Pure b-cycles partition the nonzero quotient into small blocks; pure a-cycles partition it into large blocks, each a union of two small ones. A disjoint collection of mixed masks extends by pure cycles iff each small block is either fully hit or unhit. Then each fully unhit large block gives exactly two independent pure completions, and all other unhit small blocks must use b. Enumerate disjoint collections by increasing mask index, stopping at floor((p-1)/(26 ell)); each is counted exactly once. For ell=5 there are 104 admissible quotient cycles, but no nonempty extendible collection; the fixed count is 2^4=16. For ell=13 there are no admissible mixed quotient cycles, and the fixed count is 2^20=1048576. Hence the respective residues 1 and 9. These counts refer solely to scalar-fixed solutions, not unrestricted N(521).

## Reproducible certificate

Run `python3 sims/minimum_prime_director.py` from the problem directory. Standard library only, no floating point. The script asserts the complete range counts, collision equivalence, exception parameters and both quotient counts. Local exact replay completed successfully with the following output:

    counts (nonsplit or repeated, moment, collision, exceptions): [252, 244, 0, 3]
    exceptions: [(521, 100, 422, 26, 26, 20, 15), (2161, 47, 2115, 80, 40, 27, 39), (3001, 123, 2879, 100, 25, 30, 98)]
    p=521, ell= 5 mixed quotient cycles= 104 extendible collections= [1, 0, 0, 0, 0] fixed count= 16 residue= 1
    p=521, ell= 13 mixed quotient cycles= 0 extendible collections= [1, 0] fixed count= 1048576 residue= 9

Original verified count unchanged; companion independent review and external priority not completed. Next attack the three remaining primes via stronger moment constraints, exact cover enumeration or other prime-order fixed-point certificates.
