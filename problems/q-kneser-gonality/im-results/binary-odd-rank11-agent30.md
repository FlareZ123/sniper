# Binary odd boundary in rank eleven: exact dyadic completion

**Author-level theorem (Agent30, issue #153, 2026-12-05).** The canonical binary minimum-mass odd component of rank h=11 has a full fractional spread completion with exactly one saturated member, and every weight belongs to (1/16384) Z (latest refinement below; previous denominators were 32768 and 2^636). This extends the rank-nine shear construction to h=11, including the even-degree field case n=(h+1)/2=6. It is not a three-saturated high profile or the prescribed multiplicity denominator 2^12=4096. Independent review and scoped priority remain pending; no additional verified-original count.

## Proof and exact certificate

Apply the [weighted shear covering lemma](binary-odd-rank9-agent30.md) with K=GF(64), defined by t^6+t+1, T=ker Tr(K/F2) with basis 1,t,t^2,t^3,t^4, and D=K/F2 identified with the five trace-pairing coordinates of that basis. Here Q=64, L=32, h=11. For normalized graph seed

    H(C,G,E) = {(x,b,b+C(x),G(b)+E(x)): x in T, b in K}

let N_H(x,z) be its direct defect counts, as in the rank-nine proof. A usable seed has N_H(x,0)=0 for all nonzero x; balanced positive weights satisfy sum w=62 and sum w N_H(x,z)=128 for every x,z nonzero. Scaling and splitting seed mass among 62 slopes, then averaging shears, completes the canonical boundary and B0. No other saturated space occurs, because a graph seed has at most Q shear stabilizers and any one slope carries at most unit seed mass.

The Frobenius automorphism acts on defect profiles by (x,z) -> (x^2,z^2). At composite field degree one must use **actual profile orbit lengths**, not necessarily six: if the profile repeats after l|6 steps, the first l conjugate graph seeds give a Frobenius-invariant aggregate even if the underlying spaces do not repeat. This distinction is essential for dyadic arithmetic because a common weight on six seeds alone would force 62/6 as total orbit weight. No assertion about stabilizers of the underlying spaces is required.

For every normalized seed, the defect map in b is affine F2-linear. Its normalized nontrivial Fourier coefficients S_H(x,k)=Q^(-1) sum_z (-1)^<k,z> N_H(x,z) are in {-1,0,1}; k ranges over nonzero T. Thus the balancing equations are sum w S_H(x,k)=-2. The simultaneous Frobenius action on (x,k) has 169 orbits, allowing each invariant aggregate to be represented by 169 integer entries.

The [certificate data](../sims/binary_odd_rank11_agent30.txt) encode three groups of 157 seed-orbit rows each, with 157 selected pivot equations. Each row gives G by its five trace-dual coefficients packed in a 30-bit integer, C on the four noninitial basis elements (C(1)=0), E on all five basis elements, and a profile orbit length. The 82 bits are stored in eleven little-endian bytes per row; the pivot indices are one byte each. The complete payload is zlib-compressed and base64-encoded. The [standard-library exact checker](../sims/binary_odd_rank11_agent30.py) computes every defect count directly, checks the specified Frobenius periods, reconstructs all three positive rational solutions by Bareiss elimination, and verifies all 169 equations and total mass 62 for each. The denominator bit lengths are 316, 318, 313; their gcd is 1.

### Positive dyadic combination lemma

If an integer linear system A u=b has finitely many nonnegative rational solutions u_i with denominators d_i and gcd(d_i)=2^s, it has a nonnegative dyadic solution. Indeed write d_i u_i=v_i integral. Choose integers a_i with sum a_i d_i=2^s, then multiply by a large power of two. For i>0 reduce the resulting coefficient modulo d_0/gcd(d_0,d_i), adding the displaced integer mass to the coefficient of d_0. All reduced coefficients are nonnegative, and if the target power of two exceeds sum_{i>0}(d_0/gcd(d_0,d_i)-1)d_i, the remaining coefficient of d_0 is nonnegative too. Divide sum a_i v_i by that power of two.

In the actual data the checker obtains 354 distinct orbit rows with positive weights in (1/2^629) Z. It checks all 961 nonzero defect bins directly in integer arithmetic (independently of the pivot/Fourier equations), and splits the seed mass into the 62 required unit slope groups (2175 slope parts). The shear lemma gives denominator dividing 2Q times the seed denominator, hence 2^636. Local exact replay (Python 3.13, no third-party packages):

    group 1: 157 positive weights, denominator 316 bits
    group 2: 157 positive weights, denominator 318 bits
    group 3: 157 positive weights, denominator 313 bits
    PASS: 354 orbit rows, 961 exact defect bins, 2175 slope parts; full-cover denominator divides 2^636

Search method (not a proof dependency): trace-adjoint annihilator equation G*(k)=sqrt(k/x)+(k/x) C(x), randomized sampling of G*, backtracking linear C and E, deduplication by actual profile orbits, and linear programming to select positive supports. Only the exact certificate above is used in the proof.

## Stabilizer-first and symplectic-duality refinement: denominator 32768

The following two structural facts apply for arbitrary n. Write G*:T->K for the trace adjoint of G, i.e. Tr(k G(b)) = Tr(G*(k) b), where the left pairing is interpreted modulo F2. For nonzero x,k in T the signed Fourier coefficient S_H(x,k) vanishes unless

    x G*(k) + k C(x) = sqrt(x k).

If this identity holds, S_H(x,k)=(-1)^<k,E(x)>. Indeed the defect character on b has linear coefficient G*(k)+(k/x)C(x)+sqrt(k/x), using Tr(a b^2)=Tr(sqrt(a)b). Its sum over b is zero unless that coefficient vanishes, and otherwise is Q times the constant sign. Compatibility gives each row sum of S_H equal to -1.

There is also a column-sum constraint: equip V=T x K x K x D with the nondegenerate alternating form

    ((x,b,c,d),(x',b',c',d')) -> Tr(x d'+x' d+b c'+b' c).

The boundary spaces U_s,W_t are all self-annihilating, by cancellation of the four terms. Thus H avoids every boundary space if and only if its annihilator H^perp does (both spaces have half the ambient dimension). Directly expanding the pairing against (x,b,b+C(x),G(b)+E(x)) gives

    H^perp = H(G*,C*,E*).

Here C*:K->D and E*:T->D are the appropriate trace adjoints; E* is the ordinary transpose matrix in the dual-pairing coordinates. The displayed signed annihilator identity immediately yields S_(H^perp)(x,k)=S_H(k,x). Consequently every compatible signed profile has both row and column sums -1. Its transpose is itself realized by a compatible seed. Frobenius commutes with this duality; the two actions generate profile orbits of length dividing 2n.

The shear stabilizer of a slope-one graph consists of the shears with s=t satisfying

    G(t x) = [t C(x) + t^2 x] for all x in T.

The condition follows by substituting the shear into the graph and comparing b' and c'; it is linear in x, so basis tests suffice. The set of such t is a binary subspace. This gives a search method in which, rather than sampling C,G and testing stabilizers afterward, one first specifies a binary two-space U=<t1,t2>, then solves the affine binary linear equations above for the entries of C,G*. One may normalize C(x0)=0 by a shear with t=0, s=C(x0)/x0. This changes C(x) by s x and G*(k) by s k, preserving every signed coefficient. Finally find E by backtracking its columns: for every nonzero x, E(x) must pair to one with at least one annihilating nonzero k. This criterion is equivalent to excluding zero from the affine defect image.

At n=6 this search found an exact integral witness, using the Frobenius/transpose orbit system and integer lattice nearest-plane rounding. Every selected seed and each of its transformed profile representatives has shear stabilizer of order four. The [new direct certificate](../sims/binary_odd_rank11_stabilized_agent30.txt) is base64(zlib(text)), where the decoded text begins with seed denominator 1024, followed by 155 rows. The first ten integers encode G*,C,E as above; the last three give the actual combined profile orbit length, stabilizer size (4), and positive integer weight numerator. The [new standard-library checker](../sims/binary_odd_rank11_stabilized_agent30.py) reconstructs actual graph seeds under both operations, computes every direct defect profile and every stabilizer by field arithmetic, deduplicates profiles, and checks all 961 balancing equations exactly. It also checks mass and the splitting of the weights across the 62 slope groups. Local output:

    PASS: 155 exact Frobenius/duality orbit rows, 961 defect bins, 1581 slope parts; all stabilizers order 4; full-cover denominator divides 32768

For a split seed of mass a/1024, the four identical shear occurrences merge to individual weight 4a/(128*1024)=a/32768. Reciprocal slope scaling conjugates the shear group and preserves this stabilizer size. Further coincidences do not enlarge the denominator, nor do they permit extra saturated members, by the unit-slope-mass bound of the weighted shear lemma. This proves the asserted smaller dyadic denominator. No numerical optimization result, completeness of the stabilizer enumeration, or matrix-rank computation is a proof dependency.

## Improved denominator 16384

A new exact witness uses 146 combined Frobenius/duality profile-orbit rows and seed denominator 512. The 146 rows all have shear stabilizer size four. The [certificate](../sims/binary_odd_rank11_16384_agent30.txt) uses the identical compressed text format as the 32768 certificate. Replay with `python binary_odd_rank11_stabilized_agent30.py binary_odd_rank11_16384_agent30.txt`. A separate local standard-library implementation, computing each defect histogram and stabilizer directly, verified:

    PASS: 146 exact Frobenius/duality orbit rows; {4: 146} stabilizers; 961 direct defect bins; 1470 slope parts; full-cover denominator divides 16384

The covering lemma gives individual graph weights in (1/16384) Z after the four identical shear occurrences are merged. The slope masses are exactly one, so B0 remains the unique saturated member. The exact data (not the heuristic search) prove the claim. Search used a 90-coordinate combined-orbit signed system of rank 84, integer kernel lattice reduction on a selected support, and randomized nearest-plane sampling in the exact affine integer solution coset, rejecting every negative coefficient. This halves the previous denominator. The target 4096 and three-saturation still remain open.


## Integral signed balance at seed denominator one

The [signed unit certificate](../sims/binary_odd_rank11_signed_den1_agent30.txt) and [independent direct checker](../sims/binary_odd_rank11_signed_den1_agent30.py) give the first signed integral witness at seed denominator 1, using only compatible stabilizer-four profiles and the same combined Frobenius/duality orbit convention. It has 148 nonzero orbit coefficients, 76 positive and 72 negative. Replay from the sims directory:

    python binary_odd_rank11_signed_den1_agent30.py binary_odd_rank11_signed_den1_agent30.txt

    PASS signed: 148 profile orbits, 76 positive and 72 negative weights; mass 62; 961 direct defect bins equal 128; every stabilizer has order four

The checker implements GF(64) independently using the polynomial 0x43, directly verifies each graph's zero-defect exclusion and stabilizer, and totals the actual orbit histograms, without relying on the search's rank computations or floating-point solvers. Multiplying the integer witness by any positive integer D yields signed integral balance at seed denominator D. In particular the prescribed D=128 (full-cover denominator 4096) and intermediate D=256 (8192) have no obstruction in the full signed integer column lattice. Nonnegativity remains essential: the signed witness is **not** a fractional spread or a smaller positive denominator. LLL reduction on the 248 distinct combined-orbit aggregates located the witness; subsequent integer optimization and nearest-plane trials at D=256 and 128 did not locate nonnegative witnesses and do not certify infeasibility. At this checkpoint the best established dyadic denominator remained 16384.


## Positive denominator 511 and cofinite seed feasibility

A [positive 141-orbit seed certificate](../sims/binary_odd_rank11_511_agent30.txt) at D=511 has positive integer coefficients, mass 31682 and all 961 nonzero defect-bin sums 65408; the independent direct histogram implementation verifies every bin and every order-four stabilizer. Integer splitting into 62 slope groups gives 1410 parts. The [positive checker](../sims/binary_odd_rank11_stabilized_agent30.py) now accepts any positive seed denominator (the arithmetic never requires a power of two). Replay with this certificate as the argument. This constructs a one-saturated full cover with denominator dividing 32*511=16352, slightly smaller than 16384 but not dyadic. Combining the positive D=511 and D=512 witnesses with nonnegative integer multiplicities proves positivity for every D>=260610, by the coprime two-generator Frobenius bound (511-1)(512-1). Thus no eventual denominator congruence obstruction exists. Prescribed D=128 and intermediate dyadic D=256 remain open. Numerical search did not settle them.


### Improved positive D=450 and D=500, conductor 9238

Two additional positive witnesses [D450](../sims/binary_odd_rank11_450_agent30.txt) and [D500](../sims/binary_odd_rank11_500_agent30.txt) contain 136 and 140 orbit rows, respectively. Independent direct histogram checks give mass 27900 and 31000, each of 961 defect bins 57600 and 64000, every stabilizer four. Integer slope splitting gives 1373 and 1404 parts. D450 gives full denominator 14400, D500 gives 16000, neither dyadic. Together with D511 and D512, nonnegative combinations attain **every D>=9238**. Here is an exact short verification of the sufficient bound: shortest path from 0 to residue r modulo 450, with edges adding 500,511,512 at respective costs, computes the least semigroup representative d[r]. Dijkstra's algorithm gives max(d)=9687, at r=237. Every D>9687-450 has D>=d[D mod 450] (otherwise D<=d[r]-450), hence is representable by adding 450s. Replay:

    from heapq import heappop, heappush
    d=[10**10]*450; d[0]=0; q=[(0,0)]
    while q:
        x,r=heappop(q)
        if x!=d[r]: continue
        for g in (500,511,512):
            y=x+g; s=y%450
            if y<d[s]:
                d[s]=y; heappush(q,(y,s))
    assert max(d)==9687 and d[237]==9687

This is the conductor of the generated four-denominator semigroup, not necessarily of all feasible denominators. D128/256 remain open, best dyadic denominator 16384 unchanged. D400 near-positive search failed to find a certificate; no exclusion.

## Complete maximal-stabilizer pool

The [new analytic classification and exact enumerator](scalar-shear-stabilizer-classification-agent30.md) obtain all 574 candidate two-spaces directly (567 full-degree and 7 quadratic-subfield), giving 9,968 normalized (C,G) pairs, 1,292 compatible pairs, 45,696 compatible triples, and 2,469 distinct signed profiles. Every representative is checked by direct histogram arithmetic and all 64 shear parameters. This permits less-symmetric integer searches without relying on a sampled column set; no smaller positive denominator is claimed.

## Mixed stabilizers: denominator 12288

**New exact positive D384 witness (2026-12-05).** The scalar-shear balancing lemma also permits order-two seed stabilizers. Let the seed weight be a/D. A graph with shear stabilizer size g has individual orbit weight ga/(128D). To obtain full-cover denominator dividing 32D it suffices that 4 divides ga for every slope piece. If D is even, first pack every order-two seed (each numerator even) into the unit slope groups of capacity D, then the order-four seeds; the entire order-two packing stage uses even residual capacities and even pieces, so the divisibility survives splitting. The remaining order-four pieces need no divisibility restriction. The earlier disjointness and unique-saturation proof is unchanged.

[Compressed certificate](../sims/binary_odd_rank11_mixed_384_agent30.txt) and [standalone exact direct checker](../sims/binary_odd_rank11_mixed_agent30.py). Format is the same thirteen integers per orbit row as the order-four certificate, but the stabilizer field may be two or four. The checker reconstructs each graph and its six Frobenius conjugates and duals, deduplicates actual histograms within each orbit, checks disjointness of profile orbits, each stabilizer, compatibility, all nonzero bins, total mass, and the parity-preserving slope splitting. It needs no numerical optimization or rank assumptions.

    PASS: 141 exact orbit rows {2: 87, 4: 54}, 1552 distinct profiles {2: 1014, 4: 538}, 961 direct defect bins, mass 23808, 1594 parity-preserving slope parts; full-cover denominator divides 12288

Thus a full one-saturated fractional spread with weights in (1/12288) Z exists. This strictly improves the previous non-dyadic denominator 14400, but 12288 is not a power of two; the dyadic best is still 16384, and 4096/8192 remain open. The numerical search used a sampled order-two pool, the exhaustive maximal-stabilizer pool, signed orbit-incidence constraints, lattice reduction, and weighted beam nearest-plane search; only the direct certificate is a proof dependency.

**Improved full-cover conductor 5656.** Adding D384 to the existing D450, D500, D511, D512 positive witnesses proves every D>=5656 feasible with full-cover denominator dividing 32D. Combine their weighted seeds using integer multiplicities; each order-two numerator is even. For odd D, allocate the order-two seeds in even pieces to 62 capacities D-1, then fill each residual capacity up to D with order-four pieces. This is possible whenever the total order-four mass numerator is at least 62. The D384 certificate has order-four mass numerator 5796 (order-two 18012), and the all-order-four generators each have mass numerator at least 62; every nonzero combination thus satisfies the condition. For even D the packing above suffices. The exact Apéry shortest-path calculation modulo 384, with increments 450,500,511,512, gives max(d)=6039 at residue 279, hence conductor 6039-384+1=5656. This is the conductor of the generated five-denominator semigroup, not necessarily of all feasible denominators. No verified-original count increment; independent review and scoped priority pending.

## Remaining

Reduce the denominator to 4096, attain the prescribed three-saturated denominator 256 at rank seven (unrestricted dyadic existence is now proved separately), find two more saturated members at rank eleven, and lift a genuine high profile to a complete matching. The current result proves that dyadic fractional existence itself is not an obstruction in rank eleven.
