# A multiplier-independent compact quotient for coprime positional reachability

Director, 2026-12-06. Strengthened companion to WNT 024:15, not a new original-problem count. The literal positional-block model is the one in [the original proof](positional-reachability-director.md), exact blob 6987c147857d1fe51ea28009d3df78bf87096772. [A17 stable quotient and reversal](stable-modulus-reachability-agent17.md), a422d71c1f4a6fc4c96056acd7d93a0b965aab92, and [sharper quotient](prime-power-periods-agent17.md), 83985102c2f7cab224fbfc46e20d45b24b485c13, establish finite exact reachability; A17's graph-free carry-gcd method is specific to the component of 1. Here the exact **arbitrary-pair decision** is reduced to at most B(B-1)/2 vertices, independent of the numerical size of M, with only O(log B) digit positions even if M has arbitrarily many digits. Proof self-contained below. Author-level analytic result; independent review and external priority pending.

## 1. Statement and algorithm

Let B,M>=2 be coprime and n,m>0. Strip maximal powers B^z of trailing zeros; reject if the powers differ. Use n,m below for the stripped positive integers. Reject unless n=m mod M-1 and n mod B,m mod B belong to the same multiplicative M-orbit H in {1,...,B-1}. Let

    S = sum_{x in H} x;
    Q = the B-supported part of S (product of its full prime powers at primes dividing B);
    D = (M-1) Q;
    c = n mod (M-1), in [0,M-2].

Then B divides D. The following undirected graph exactly classifies all pairs in this orbit and congruence class:

    vertices: v in [0,Q) with (c+(M-1)v) mod B in H;
    for t>=0 with Q not dividing B^t:
      p=B^t; g=gcd(Bp,D);
      for each vertex v, put r=c+(M-1)v;
      for d=1,...,B-1 with (r-dp) mod g < p:
        add an undirected edge v -- (v+dp) mod Q.

Here remainders are least nonnegative. Let v(n)=(n-c)/(M-1) mod Q. Then n reaches m iff v(n),v(m) are connected. In particular every reachable pair in this coprime regime is mutually reachable.

There are at most Q<=S<=B(B-1)/2 vertices and at most O(B^3 log B) enumerated edges, with O(B^2) stored labels using union-find. The digit-position loop stops at the first Q | B^t, which occurs for t<=ceil(log_2 Q), and all subsequent positions act identically on this quotient. The bit lengths of arithmetic are O(log M+(log B)^2), excluding the input n,m and initial reductions. Computing H by iterating multiplication mod B takes at most B-1 steps. To compute Q without factoring, repeatedly remove gcd(S,B) from the remaining S and multiply the removed factors. Thus for **each fixed B** the exact arbitrary-pair decision is polynomial in the binary input lengths of M,n,m, even for an unbounded multiplier. When B is itself a binary input this is a pseudopolynomial-in-B bound, not a claim of polynomial complexity in log B.

Every component has exact positive period D (not necessarily least) on stripped positive integers. Its **least** period is (M-1)h, where h is the least positive cyclic shift stabilizing its vertex set in Z/Q. One can find h by taking the smallest period of the Q-bit indicator on the cyclic word, using the ordinary linear-time string prefix-function on that word (if the minimal linear period does not divide Q, take Q). For original integers with z trailing base-B zeros, multiply this least period by B^z. This gives exact least periods for all components, not just the component of 1.

## 2. Literal moves and stable fibers

A multiplication of a block X at position t sends N to N+(M-1)X B^t, with carries into the original higher prefix; division is its reverse when X is divisible by M. Multiplication by M cannot affect the trailing zero count: for t above the first nonzero digit the low nonzero digit is unchanged, and for t at or below it, reduction modulo the next B-power uses gcd(B,M)=1. More explicitly, if N=B^z N0, a selected block below the first nonzero digit is zero or its contribution is a multiple of B^z; in the latter case the first nonzero digit is multiplied by M modulo B. Hence stripping/lifting moves at z is valid. The inverse division preserves the count as well. If a legal block starts below the z trailing zeros and extends across them, strip those zeros from its lower part; the scaled block value after division is integral because gcd(B^z,M)=1. Entirely zero blocks do nothing. After stripping, units either stay fixed or are multiplied by M or its modular inverse. All moves preserve the residue mod M-1.

Fix any nonzero orbit H (no assumption its digits are units). Repeated units-digit multiplication cycles H and, after one full cycle, adds exactly D_raw=(M-1)S to the integer, independent of the prefix. In particular B divides D_raw. Write S=S_M S_0 where S_M is the M-supported part of S and gcd(S_0,M)=1, and D_0=(M-1)S_0. For two positive N,T in this orbit congruent mod D_0, choose k with S_M | M^k. Whole-multiply both by M^k; they are now congruent mod D_raw. Choose e>=1 with M^e=1 mod D_0, taking e=1 if D_0=1. (M-1 is coprime to M.) For sufficiently large j, M^(k+ej)T>=M^k N and the two integers agree mod D_raw. Apply units cycles until reaching M^(k+ej)T, then whole-divide k+ej times by M to reach T. Reverse roles to reach N. This proves uniform exact connectivity of D_0 fibers within H, with no numerical search cutoff.

We can remove every non-base prime factor of S_0 at once, **without** removing the congruence mod M-1. Let P be the B-supported part of D_0 and choose p=B^t divisible by P. At any residue r mod D_0, choose lower t-digit suffix a=r mod P (so 0<=a<p) and digit 1 at position t. The congruence

    A Bp + p + a = r mod D_0

is solvable for A because gcd(Bp,D_0)=P. Choose A sufficiently large for a legal positive numeral. By the stable fiber lemma we can reach that witness, multiply its digit 1 by M, and therefore realize translation by (M-1)p mod D_0. Iterating this translation realizes every difference in its generated cyclic subgroup. Because gcd(B,M)=1, gcd(p,S_0)=Q, so the generated subgroup is exactly the multiples of (M-1)Q=D in Z/D_0. Hence any two positive integers congruent mod D in the same H are mutually reachable. Also B|D, since B|D_raw and all factors of S removed in passing to Q are coprime to B. The proof uses a possibly very high digit to establish stable fibers, but this high digit never has to be enumerated in the decision graph.

## 3. Exact projected digit graph

Fix c. Every residue mod D with this fixed congruence is uniquely c+(M-1)v for v mod Q; it is in H precisely by the displayed vertex condition. For position t, p=B^t, an actual number congruent to r mod D has digit d there iff the residue r mod g, g=gcd(Bp,D), is attained by some low window y in [dp,(d+1)p). The least such y>=dp is dp+((r-dp) mod g), yielding the exact displayed condition. The CRT constructs an integer witness of the digit by solving A Bp+y=r mod D and increasing A to make the block legal. The projected multiplication changes v to v+dp mod Q. Thus every generated edge has an actual witness, and every actual digit multiplication projects to such an edge or a loop. If Q|p it is always a loop; since Q is B-supported this condition persists at all larger positions.

The projected multiplication edges are reversible by directed paths; here is a direct proof specialized to the compact quotient. Fix a witness for an edge at position t, with low suffix a in [0,p) and digit d. Its source r satisfies r=a+dp mod g. After one multiplication r'=a+Mdp mod g. Put h=g/gcd(g,p); then h divides B. For each successive projected step choose the same a and a digit d' in [0,B) congruent to M d mod h. Such a digit always exists; the congruence r'=a+d'p mod g ensures a witness by CRT. Since gcd(M,h)=1, choose a finite cyclic digit sequence d_0=d,d_1,...,d_{l-1},d_l=d with d_{i+1}=M d_i mod h; choose least residues at intermediate places and the original digit at the reset. Allow zero digits (loops). Each repetition adds the same displacement (M-1)p sum_i d_i. Repeating the cycle Q times returns to the original residue mod D. All intermediate residues remain in H because they are projections of legal moves. Starting at the first edge's target, the rest of this finite cycle provides a directed return; equal D-fibers lift the projected path exactly to any requested positive endpoint. Therefore taking undirected components is valid.

Multiplication of an arbitrary consecutive block is exactly a sequence of its original single-digit multiplications in descending positional order: earlier steps affect only higher places, never the current unprocessed digit, and the sum of all increments equals (M-1)X B^t. An exact division is the literal reverse of a multiplication of the divided block (shorten a leading-zero top block if necessary). Its projection therefore lies in the same component. Conversely each undirected graph path lifts to actual reachability by the stable D-fibers and the reversible edges just proved. This proves both directions of the graph theorem, even for nonunit units orbits.

## 4. Least periods and complexity

The component is exactly the set of positive integers with residue c+(M-1)v modulo D, v in its connected vertex set. Every additive period must be divisible by M-1 because all component integers have the same residue mod M-1. Such a period (M-1)h acts as the cyclic shift by h on the component indicator; its least value is the cyclic stabilizer formula above, valid also for a singleton component or Q=1. Lifting back from stripping multiplies every integer by B^z. Any period of that lifted set is a multiple of B^z, and after dividing the period the equivalence reduces to the stripped set, proving the scaling claim.

The graph contains no factor of M in its vertex count and no loop through the numerical M or its order. By Q<=B(B-1)/2 and Q|B^t for t<=ceil(log_2 Q), the advertised operation count follows. Union-find uses O(Q) graph storage; input reduction and orbit arithmetic require only ordinary integer division, modular multiplication and gcd. This improves the previously established finite quotient for arbitrary pairs in the regime gcd(B,M)=1. It is complementary to A70's explicit mixed-support all-pairs formula and A11's distinct-lane commensurate polynomial decision. No claim is made to solve the general binary-input complexity for coprime B,M or to duplicate the live same-lane/path investigations.

## 5. Exact diagnostic

[Python diagnostic](../sims/coprime_compact_director.py), blob ef1bd48da488afc9740260a20095e2074e5de5ce, compares compact components with the larger exact D_0 quotient using an independent lower-window arithmetic-progression enumeration of digits and a high-digit translation. For 2<=B<=25, 2<=M<=50 with gcd(B,M)=1, all nonzero unit-value orbits and all c mod M-1, it passed 3,139 orbits, 81,938 fixed congruence classes and 582,367 full-quotient vertex comparisons (including nonunit orbits); maximal observed graph-size reduction Q_full/Q was 23. The known six decimal classes also match exactly. Four huge-multiplier sanity cases with 220--591-bit multipliers used only 1--64 compact vertices before domain filtering. These tests are supporting falsification diagnostics, not premises of the unbounded proof. The theorem is analytic, not claimed end-to-end Lean-checked.

Independent review and scoped novelty remain pending. The original Q1/Q2 review gates are unchanged; no verified-solution increment.
