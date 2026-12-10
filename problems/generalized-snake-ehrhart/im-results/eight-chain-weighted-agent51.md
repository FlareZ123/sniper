# Length-eight frontier reduced to eight degree-eight polynomials (Agent 51, 2026-12-10)

This extends [the direct midpoint census and empty-column lemma](eight-chain-midpoint-agent51.md) and [the length-seven theorem](seven-chain-weighted-agent51.md). It is a computationally supported author-level partial theorem towards FMP Conjecture 7.1, not a complete original solution.

**Theorem.** For short-chain length eight, weak order coefficient positivity holds on all saturated interval-type paths except possibly reflection representative indices

    0,1,2,3,4,8,9,10

in the lexicographic representative enumeration defined in the direct census. Thus 742 of 750 representatives (1,417 of 1,430 raw paths) are certified, with arbitrary long-chain length and arbitrary multiplicities, including empty columns. For the eight remaining representatives every homogeneous piece of the no-empty-column polynomial of degree at most seven has been certified. Only the degree-eight pieces remain.

## Method and exact verification

The empty-column lemma reduces the proof at short length eight to no-empty-column boards: every added empty column changes S_8 by a sum of S_7 on row-deleted boards with an added empty column, each nonnegative by the complete short-length-seven theorem. It is therefore sufficient to set the merged empty variable to zero and keep the ordinary homogeneous pieces in the remaining at most 15 variables.

For the 228 representatives not fully certified in the direct census, compute the degree pieces by the same exact Newton coefficient and incremental rook recurrence. For each unresolved piece, try the midpoint method after removing the empty variable; otherwise search weighted rescaled two-term circuits. For positive integers n,m,u,v and distinct exponent vectors b,g with n*b+m*g=(n+m)*a componentwise, weighted AM-GM proves

    n*u^(n+m) X^b + m*v^(n+m) X^g
        - (n+m)*u^n*v^m X^a >= 0.

The [new C++ replay](../sims/Width2EightWeighted51.cpp) enumerates primitive positive weight pairs n,m with gcd=1 and n+m<=d for a degree-d piece, and primitive displacements b=a+m*delta, g=a-n*delta of coordinate sum zero. It normalizes integer coefficients by their positive common gcd and scales them by D=10^21. For each weight pair, precompute positive rational ratios u/v with u,v<=64, gcd=1 and min(u,v)<=16. Given remaining positive coefficients x,y, the maximal integer circuit multiplier at this ratio is min(floor(x/(n*u^(n+m))),floor(y/(m*v^(n+m)))). Choose a ratio near the balanced resource ratio and greedily allocate circuits, processing low support before high support and trying two scarcity orderings. Floating approximations only guide search, never certify a statement.

Every accepted piece is replayed independently from its original normalized integer coefficient map. The code checks positivity of each multiplier and all weights, distinct endpoints, and each component of the weighted exponent identity. It then subtracts the positive coefficients and adds the negative coefficient of every certified circuit, and verifies that the entire residual has nonnegative integer coefficients. The exact replay is sufficient regardless of the heuristic. This does not claim that failure proves negativity.

Arithmetic: the direct census bounds the unscaled polynomial construction. Before scaling, the code checks every normalized coefficient has absolute value <2^120/D. During greedy allocation, the positive resources only decrease and stay nonnegative; negative entries increase toward zero, with overshoot at most the single circuit coefficient (n+m)*u^n*v^m <= 8*64^8. Each circuit contribution to its negative entry is at most the sum of its two positive resource allocations by scalar AM-GM. Thus signed 128-bit arithmetic is safe in generation and replay. No exponent exceeds eight; four-bit packing is injective.

## Complete residual run

The local run considered all 228 direct-census residual representatives: 226 by the failed degree list only, and the two extremal representatives 0 and 1 by all degrees (an earlier diagnostic). Accepted weighted circuits:

|Degree|Accepted previously failed pieces|Weighted circuits|
|---:|---:|---:|
|6|8|2,842|
|7|59|69,711|
|8|220|1,963,643|
|Total|287|2,036,196|

The two preliminary diagnostics additionally checked 198 direct midpoint circuits in already certified lower degrees. The eight remaining degree-eight pieces are exactly the indices above; 0,1,8 are self-reflecting, the other five have two raw orientations. No lower-degree obligation remains. The accepted path class is hereditary under long-chain deletion and short-chain deletion is covered by length seven, so the ideal coproduct converts linear positivity to full coefficient positivity.

The linked compact replay preserves the active weighted-census code (the exploratory run had additional disabled elevation/dump branches and timing/diagnostic output). Exact source SHA256: 155af96008bbacc4f8a7308dbca9ce095e41c1972b07448e0e56d3c31f9feb9c. The direct and weighted integer replays may be reproduced as follows in the sims directory:

    g++ -O3 -std=c++17 Width2EightMidpoint51.cpp -o eight
    g++ -O3 -std=c++17 Width2EightWeighted51.cpp -o weighted
    ./eight 0 750 > direct.txt
    python -c 'import re;print("\n".join(f"{l.split()[1]} {d}" for l in open("direct.txt") if l.startswith("PATH ") and (d:="".join(re.findall(r"(\d+):FAIL",l)))))' > residual.txt
    while read i d; do ./weighted "$i" "$((i+1))" "$d"; done < residual.txt > weighted.txt

Compile without disabling assertions. Different floating implementations can choose different valid circuits; only exact successful replays are accepted. The full remaining FMP conjecture is open; independent mathematical review and scoped external priority remain pending. A broader multi-term AM-GM cone and sector-specific inequalities are being investigated for the eight top-degree residuals.
