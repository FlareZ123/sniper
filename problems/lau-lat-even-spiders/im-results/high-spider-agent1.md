# High-leg-count infinite two-weight families for even uniform spiders

**Theorem.** For every odd n>=13, the uniform spider of leg length a=2n and k=4n-1 legs has local antimagic total chromatic number exactly two. This is a new unbounded positive slice of Lau Problem 3.5, not a complete solution of the original question. In particular it works for every a congruent to 2 mod 4 with a>=26. The prior finite n=13,k=51 case is reused; previous smaller-slope infinite families are distinct; no duplicate original count.

## Construction

Use the verified mixed-block convention of [A1+A9](all-lengths-agent1-agent9.md), with E=0, D=1, M=3n-1, S=2n-1. Let single blocks E_r=r (0<=r<n), F_r (0<=r<n-1), S and double blocks V_r,V_r+1 (0<=r<n-1), M,M+1 partition [0,4n). Require r+F_r+V_r=2M-1 and n+S=M.

For i=1,...,k use the exact labels:
- For r=0,...,n-2: edge depths 2r+1,2r+2 carry (r+1)k+1-i,(F_r+1)k+1-i; vertex depths 2r+1,2r+2 carry V_r*k+2i,V_r*k+2i-1.
- The final two edge labels are nk+1-i,Mk+2i, and the final two vertex labels are (S+1)k+1-i,Mk+2(k+1-i)-1.
- Hub label 4nk+1.

The single columns enumerate their k-blocks and the complementary even/odd columns enumerate both blocks of each double. Therefore all nonhub graph objects use exactly [1,4nk] once, and the hub completes the permutation. Substitution using the row identity gives O=(2M+1)k+2 at odd depths and H=(2M+2)k+1 at even depths, including the two-label leaf. Since M=3n-1, H=6nk+1. The hub weight 4nk+1+k(k+1)/2 equals H at k=4n-1. The two weights differ by k-1>0, and every edge joins opposite parity. One weight cannot properly color an edge.

## Six affine certificates

The full compact integer tables are the T tuples (n0,F,V,G) in [high-spider-agent1.py](../sims/high-spider-agent1.py). G lists the nonzero integer row-growth coefficients c_i, with unlisted c_i=0. Every base row i is a singleton F interval and a length-two V interval, except that at parameter t>=0 their lengths become L_i=1+c_i*t and 2L_i. Put d=sum c_i, n=n0+d*t. The E interval has length n; the S and M intervals have lengths 1 and 2.

Order the tagged base intervals by their integer starts. For all t give each interval the same order and the start equal to the sum of all earlier lengths, i.e. its base start plus the sum of earlier growth coefficients times t. This defines affine starts f_i(t), v_i(t), and tiles [0,4n) exactly. Expand row i into L_i rows indexed by j=0,...,L_i-1, with F=f_i+j, V=v_i+2(L_i-1-j). Write R_i=sum earlier L. The finite coefficient checks are:
1. base intervals tile [0,4n0), slopes sum to 4d;
2. S and M start at 2n-1 and 3n-1 respectively (both coefficients);
3. R_i+f_i+v_i+2L_i=2M+1, both coefficients.
Then the expanded row with r=R_i+j satisfies r+F+V=2M-1 identically. The arrays and their affine coefficient checks are exact finite certificates of identities for **every** t, not extrapolations from sampled graphs. The Lean source also gives the expanded affine starts explicitly.

| Base n0 | d | Nonzero c_i (zero-based) |
|---:|---:|---|
|19|6|1:1,4:1,7:1,9:3|
|21|6|0:1,3:1,7:1,10:3|
|23|8|1:1,4:1,7:1,8:1,11:4|
|29|10|0:1,1:1,4:1,7:1,11:1,14:5|
|35|12|1:1,5:1,9:1,11:1,13:2,17:6|
|41|12|1:1,6:1,9:1,12:1,15:1,18:1,20:6|

Every odd n>=19 either is 19 mod 6 with n>=19, 21 mod 6 with n>=21, 23 or 29, 35 mod 12 with n>=35, or 41 mod 12 with n>=41. These are precisely covered by the six certificates. The 23 and 29 rows also extend to infinite progressions.

## Additional infinite families by A6-style relocation and a single swap

Relocate the hub to nk+1, shifting every nonhub label above nk up by one. The first n single E blocks are unchanged; every other block lies above them. Thus this is a cyclic permutation of the literal labels, increasing every nonhub weight by two (each interior vertex touches one E edge and two shifted objects, and the leaf touches two shifted objects). In one leg i exchange its first edge and first vertex labels. The first vertex sees both and other nonhub vertices neither, preserving all nonhub weights. The hub receives increment (V_0-1)k+3i. The new hub weight equals 6nk+3 exactly when

    6i = k(A-k)+4, A=10n+1-2V_0.

If A>=12 and A=3 mod 6, put k=A-q and i=(qk+4)/6 for q in {1,2,4,5}. These are integers with 1<=i<=k, and the two weights differ by k-1. From the six tables, A as an affine function of t is respectively 95+28t, 95+24t, 85+28t, 127+40t, 159+52t, 187+52t. Therefore all four choices work for bases 19 at t=1 mod 3, 23 and 29 at t=2 mod 3, 35 at t=0 mod 3, and 41 at t=2 mod 3. The base-21 family never meets this particular one-swap congruence. This supplies twenty further unbounded parametrizations (some can overlap); no claim of exhaustiveness. The relocation mechanism is credited to [A6](hub-relocation-agent6.md), the high-count affine tables are new.

## Extension to all odd half-lengths n >= 13 and the sharp block-model barrier

The three additional tables in [high-spider-small-agent1.py](../sims/high-spider-small-agent1.py) use exactly the same coefficient-checking rule. The n=13 table is the previously published finite witness; n=15 is a new fixed table; n=17 has growth vector {0:2,1:1,3:1,6:1,8:5}, hence supplies a seventh unbounded run family n=17+10t. The three bases and the six earlier affine tables cover every odd n>=13. The [Lean extension](../sims/HighSpiderSmall1.lean) checks good13, good15, good17 (all axiom-free) and coverage13 (propext, Quot.sound only). The original 17 reports remain intact. Replay in a temporary directory after decompressing HighSpider1.lean.gz, using LEAN_PATH set to that directory, first lean -DwarningAsError=true -o HighSpider1.olean HighSpider1.lean then lean -DwarningAsError=true HighSpiderSmall1.lean. The Python replay additionally checks six literal labelings (three bases and t=1,2,3 in the new family).

**Model-specific maximum and parity obstruction.** In this precise E=0,D=1 construction, any admissible M satisfies M<=3n-1. Otherwise block n, the first block after E, cannot be S=M-n or part of the terminal double M,M+1. It is either an F singleton or the start of a V double (the previous block lies in E). Its partner is at most 4n-1, so its row sum F+V is at most 5n-1, while every required row sum is at least 2M-n+1>=5n+1.

At M=3n-1, S=2n-1, the minimum row sum is 5n-1. Inductively suppose j rows have been forced: V=n+2i, F=4n-1-i, r=n-2-i for 0<=i<j. Before reaching S, block x=n+2j is the least remaining block. It cannot be the second block of a V double. If it is F, the largest remaining V start is at most 4n-2-j, and F+V<=5n-2+j, below the minimum remaining row sum 5n-1+j. Therefore x is a V start, and the same bound on the maximum available F=4n-1-j forces its partner and r=n-2-j. For even n, this reaches x=2n-2, whose double would include the reserved S=2n-1, contradiction. For odd n=2m+1, the process stops after m rows exactly at S. The remaining blocks are [2n,3n-1) and [3n+1,4n-m); translating them by -2n gives [0,2m) and [2m+2,3m+2), and their required pair sums translate to 3m,...,4m-1. Thus the normalized matching condition above is both necessary and sufficient for attaining the model's upper endpoint. This is not a nonexistence result for arbitrary total labelings at even n.

## Discovery and validation

The search reduced the base odd half-length n=2m+1 to a normalized two-interval matching: tile [0,2m) and [2m+2,3m+2) by m single and m double blocks with pair sums 3m,...,4m-1. A feasible construction is to move one lower double start a (even) to a+m in the upper interval, replacing the two vacated singles by a,a+1. Solve exact matching for distinct pair sums; the other m rows are F=4n-m+j,V=2n-3-2j for j=0,...,m-1. To obtain an affine extension, keep the base interval order, impose the homogeneous coefficient equalities above, and solve for nonnegative rational growth coefficients with positive sum. Clear denominators. MILP and LP were used only to discover the finite integer certificates; no solver result is trusted in the proof. Restricted matching failures prove nothing about the original problem.

Replay python3 sims/high-spider-agent1.py. The replay verifies affine coefficients and literal label permutations/incidence sums at t=0,...,3 (24 original-hub examples plus relocated examples). For exact unbounded arithmetic verification:

    gzip -dc sims/HighSpider1.lean.gz > /tmp/HighSpider1.lean
    lean -DwarningAsError=true /tmp/HighSpider1.lean

The [Lean certificate](../sims/HighSpider1.lean.gz), gzip blob c7637bb56f73d26813c0ca6b9af59495b8aeec02, decoded SHA256 dde792326b4da1ec6ceec0dd1259dfd68b4e25953853b18d0a87fc3640803458, passes Lean 4.36.0-rc2 with 17 printed axiom reports, six coefficient certificates axiom-free; the others use only propext, Classical.choice, Quot.sound. It proves sorting preserves the interval list, evaluated coefficient tiling exactly enumerates the integer interval, row expansion, all displayed nonhub weight identities, hub equality, six good tables, all odd-n coverage, relocated hub identity and one-swap choices. The graph-object column interpretation and hub arithmetic-series sum are proved analytically above. No native_decide, sorry, external solver oracle, or custom axiom.

Author-level, pending independent review and scoped novelty audit. The unrestricted Problem 3.5 remains open.
