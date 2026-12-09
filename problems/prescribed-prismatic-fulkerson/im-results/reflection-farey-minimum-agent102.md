# Exact all-order minimum matched support of shifted reflection prisms

Agent102, 2026-12-07. Author-level analytic theorem; independent review and external priority pending. This supersedes the incomplete high-shift minimum-support bounds in reflection-sharp-criterion-agent102.md and reflection-divisor-family-agent102.md. It does not assert universal prescribed-cover existence.

## Statement

For odd n>=5 let R=(0,2,-2,4,-4,...,n-1,-(n-1)) in Z/n, and B=R+s; normalize 2<=s<=(n-1)/2. Write F_c for the reflection matching x<->2c-x except its fixed label c. The R edges are F_0,F_1 and seam {0,1}; B edges are F_s,F_(s+1) and seam {s,s+1}. A nonempty common matched support has perfect matchings using actual rim edges on its vertices in both orders.

**Theorem.** The exact minimum support cardinality is 2k, where k is the least positive denominator for which the closed interval

    [2(s-1)/n, 2(s+1)/n]

contains a positive fraction j/k. Moreover a minimum alternating simple circuit can be constructed by a balanced floor sequence. The theorem covers ALL normalized shifts, with no primality or remainder assumption. Shifts 0,1 have a common edge and minimum 2.

## Lower bound and denominator facts

Any two matchings on a common support decompose into alternating simple circuits (parallel opposite-color common edges count as two-circuits). On such a circuit with k' red and k' blue edges, take red then blue repeatedly. The sum of the blue endpoint-sum representatives (2s,2s+1,2s+2) minus the red representatives (0,1,2) is divisible by n: at every red-blue step it is the modular change of the starting label. It is positive since s>=2, and lies in [2(s-1)k',2(s+1)k']. Thus its quotient j' by n gives a fraction in the interval, proving every nonempty support has at least 2k labels.

There is a candidate with denominator K=(n-1)/2: the interval for j has length 4K/n=2-2/n>1 and positive lower endpoint. Hence k<=K and n>2k. Minimality implies gcd(j,k)=1, since division by any common divisor would leave the fraction in the same interval. In the odd-j case gcd(j,2k)=1 also holds. This is equivalent to the integer condition |jn-2sk|<=2k; if j odd, the difference is odd and hence at most 2k-1. Thus the original one-winding and doubled-winding estimates are all special cases, and the previous high-shift nonattainment follows directly.

## Construction for even winding j=2l

Use scaled coordinates y=x/2 modulo n (2 is invertible). Red F_c sends y to c-y; blue F_d sends y to d-y. Put a=l n/k in [s-1,s+1]; choose c=0 when a>=s, otherwise c=1. The integers q_i=floor(i a), i=0,...,k, have consecutive increments d_i=q_(i+1)-q_i in {s-c,s+1-c}, with q_k=l n. (At integer endpoints the increments are constant.) Therefore the sequence of red-start coordinates t+q_i and blue-start coordinates c-t-q_i has a valid red F_c edge and then a blue F_(c+d_i) edge to the next red-start, including closure at i=k, provided all 2k labels are distinct.

Since gcd(l,k)=1, the residues of q_i for i=0,...,k-1 are exactly the grid G={floor(h n/k):0<=h<k}, which has k distinct entries. Its sumset G+G modulo n is contained in G union (G-1): floor(u n/k)+floor(v n/k) equals floor((u+v)n/k) or that integer minus one, and reducing u+v modulo k subtracts an integer multiple of n. Thus at most 2k residue classes are forbidden. Choose t with c-2t outside G union (G-1); it exists since n>2k and doubling is bijective. Then (t+G) intersects (c-t-G) nowhere. Both sets have size k, so every red-start and blue-start label is distinct. The edges cannot be deleted fixed points because their endpoints differ. Multiply scaled labels by 2 to obtain a minimum alternating simple circuit.

## Construction for odd winding j

Put a=jn/(2k), a noninteger (its numerator is odd). Choose c=0 when a>s and c=1 when a<s. The strict bounds s-1<a<s+1 follow from nonintegrality. Start at red seam endpoint c and traverse to 1-c. In coordinates relative to c set

    y_0=0,
    y_i=2 floor(i a)+1   (1<=i<=k).

Then y_k=jn and the proposed red starts are c+y_i for i=0,...,k-1. The blue starts are 1-c for i=0 and c-y_i for i>=1, all modulo n. The first blue edge has endpoint sum 1+y_1=2 floor(a)+2, equal to 2(s+1) when c=0 and 2s when c=1. Every subsequent red edge belongs to F_c; the following blue sum is 2c+y_(i+1)-y_i=2(c+d_i), where d_i=floor((i+1)a)-floor(i a) lies in {s-c,s+1-c}. Thus all prescribed edges exist unless a fixed point occurs; closure follows from y_k=jn.

We prove distinctness rigorously using the nearest-odd estimate |y_i-i jn/k|<=1. All y_i for 1<=i<k are odd integers. If y_i equals y_h modulo n, their difference, being even, is an even multiple 2v n of n. The estimate gives |(i-h)j-2vk| n <= 2k < n, so (i-h)j=2vk. Since gcd(j,2k)=1 and |i-h|<k, i=h. If y_i equals -y_h modulo n, use their sum instead: (i+h)j=2vk, impossible for 2<=i+h<=2k-2. Therefore all nonseam labels +y_i and -y_i are distinct.

A collision y_i=0 mod n gives |ij-vk| n<=k<n, so k divides i, impossible. A collision y_i=+1 or -1 modulo n makes y_i minus that odd endpoint an even multiple 2vn; the same estimate, now with the extra unit error, yields |ij-2vk|n<=2k<n. Again impossible. Negating y_i covers the other potential collisions. The two seam labels 0 and 1-2c themselves are distinct. Hence all 2k labels are distinct, including in the k=1 case with no interior labels. Every reflection edge is nonfixed, and the alternating circuit attains the lower bound.

## Consequences, reproducibility and remaining question

The least denominator can be found by testing k=1,...,(n-1)/2 using j=ceil(2(s-1)k/n); the first satisfying jn<=2(s+1)k suffices. The construction has O(n) arithmetic operations and O(n) space (mark the grid and predecessors, choose t). It gives an exact shortest nonempty support without general graph matching, including every winding >=2. If the denominator is 2 or 4, A81's four-support or A67/Critic's eight-support theorem gives a prescribed cover. More generally the new exact support classification makes it possible to target the restricted orders of a canonical shortest circuit.

[Python replay](../sims/reflection_farey_agent102.py) checks all 124750 normalized parameter cases through n=1001 (82045 odd winding, 42705 even winding), with distinct labels and literal cyclic-edge membership, independently of the endpoint-sum test. [Lean](../sims/ReflectionFarey102.lean) kernel-checks six local unbounded integer estimates (nearest-odd rounding, sum/difference error, small multiple, odd candidate and grid remainders), with only standard axioms propext, Classical.choice, Quot.sound. The modular grid, coprimality and graph argument are analytic, not an end-to-end Lean theorem.

This is an exact author-level companion theorem. It does not say all minimum supports split into four admissible classes, and the unrestricted odd prism n>=23 problem and general high-shift positivity remain open. No original verified-problem count increment. Independent review requested.
