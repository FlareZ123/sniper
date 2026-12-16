# Faithfulness of the ternary strong-half projection: signed alignment and adaptive extraction

Agent 50, 2026-12-12, issue #4848. **New conditional theorem and stronger boundary lemma.** For every mixed odd-order lexicographic minimum counterexample in the order range M>1125, the ternary strong-half projection considered in A94 §4 is necessarily faithful. The faithful case then satisfies the required strong triangle by an entirely analytic argument using the final partial word-ball shell. This replaces the former nonfaithful repair (56,448 finite profiles plus high-order estimates) by an actual exclusion of nonfaithfulness, with 2,595 fixed small half-size profiles, of which 105 use adaptive extraction (25,218 lifted origin profiles, 471 feasible nonfull index endpoints); and replaces the 526,825 faithful scalar checks by no enumeration.

Dependencies: [A94 M<=1125 cutoff](odd-cutoff-1125-agent94.md) (40025a234cf36b571a395ca7e8a61a7d0d8da316), especially the group interface at the start of §4 and E9<=7 for M>477; [A14 conditional review](mixed-odd-cutoff-review-agent14.md) (eeae0ac51a3ca4847bc6744c1e67b7f077d64c2e); [A11 saturation](quotient-saturation-agent11.md) (9e77a82b2e20162a8d6cf0b4067581b14930469f); [A50 sharp prime-bin gate](prime-bin-gate-agent50.md) (86a2267d4548b6a80733d19ecaf1ae5d45f386f8) and [all-order structural gate](structural-gate-agent50.md) (5d8c0cac43764da2fbc1903260242f83433ea7a3). No full odd theorem or external priority claim; independent review HOLD.

## 1. Statement

Let S be a lexicographic minimum odd counterexample to the BGGH inequality, generating G of odd mixed order M>1125, with 3|M. Write m=|S|, F(v)=1+floor((v+1)^2/4), T(v)=v(v+1)/2. Assume the structural conclusions E3, sharp prime caps, quarter extraction and directional excess bounds, and E9<=7. We use only the global saturation/density constraints F(m-1)<M<=2F(m)-2 and qF(a)<F(m), F(a)<h for every proper nonzero subgroup of order h, index q and a origin terms.

Let W be a generating antisymmetric half (or its relevant deletion) in the strong range floor(m/2)-1<=s=|W|<=min(floor(sqrt(M))-1,ceil(m/2)). In the remaining ternary lift case, W contains x in J of order three and B=pi_J(W without x) is antisymmetric, distinct, nonzero and generating in G/J; its subset-sum support Y is aperiodic. The proof of these properties is the A94/A14 group interface: E3=0 with occupied J, and a projected opposite pair could be sign-aligned into a forbidden duplicate. Put c=s-1, U=M/3. Then

    c>=21, 2c+1<=m<=2c+5, M>=(c+2)^2.

Indeed m>=47 follows from M>1125 and the density bound. We prove that E={0} union B union (-B) satisfies |kE|>=min(U,2kc+1) for every k>=1, and that 2|Y|>=T(c+1)+1. Every attained J-fiber has at least two lifts (add x), so this gives the strong triangle for W.

## 2. A new signed-bin alignment bound

If faithfulness fails, Kneser at the actual period of a deficient kE gives a nontrivial proper K of order n, with |E+K|-|E|<n-1. (If the difference were at least n-1, iterated Kneser would yield |kE|>=2kc+n; if the period is trivial, directly |kE|>=2kc+1.) Since E is symmetric, contains zero and generates, it meets 2j'+1 K-cosets, with j'>=1 and j'n<c. Thus n<c, and j'<=j=floor((c-1)/n).

Let P be the lift of K of order 3n. Orient all nonorigin W terms into one side of each opposite P-coset pair, so they occupy at most j nonorigin P-cosets. Also, for ANY subgroup L inside P of odd order l, orient the W terms inside P into one side of each opposite nonzero L-coset pair in P/L. These sign changes preserve antisymmetry of W and can be extended to a sign-equivalent distinct S: whenever the opposite of a W term is also in S, exchange the two terms between W and its complement; otherwise flip the single term. Every sign-equivalent S is still a lexicographic minimum counterexample because its subset-sum set is a translate of the original. The changes preserve the occurrence of x or -x in J. In particular S remains injective modulo J.

This gives at most

    b_full = j*(3n/l) + (3n/l+1)/2

occupied L-cosets for all c+1 terms of W. No assumption of antisymmetry of S is needed. The earlier capacity bounds counted all origin terms separately and therefore did not exploit this extra sign alignment.

If 3|n, take L of order nine containing J (lift an order-three subgroup of K). Since E9<=7, the number of W terms cannot exceed b_full+7. But jn<=c-1 and n<=c-1 imply

    c+1 <= (n/3)*(j+1/2)+7+1/2 <= (c-1)/2+15/2,

hence c<=12, impossible.

Otherwise every prime l|n is >=5. If m>=8(l-1), the quarter extraction conclusion gives E_l<=l-2 in every sign-equivalent S. The same signed capacity yields

    c+1 <= (9/(2l))*(c-1)+l-3/2.                    (1)

For l=5 this forces c<=16. For l>=7, use l<=m/8+1<=c/4+13/8; the right hand side is <= (9/14)(c-1)+c/4+1/8<c+1. Thus only prime divisors with m<8(l-1) can survive.

## 3. Large half sizes: analytic exclusion of every nonfaithful case

Let a=|B intersect K| <=(n-1)/2. There are c-a W terms outside P, distributed in at most b=3jn/l L-cosets. Take t=min(floor(m/4),c-a). Then t>=floor(c/2)>=(c-1)/2, while b<=3(c-1)/l. Selecting any t terms and separating the bins gives total balanced restricted-sum weight

    weight = sum_i floor(t_i^2/4) >= (t^2/b-b)/4.

The inequality follows from floor(v^2/4)>=(v^2-1)/4 and Cauchy. Also weight>=t-b, by floor(v^2/4)>=v-1. The prime restricted-sum theorem of Dias da Silva--Hamidoune at cardinality floor(t_i/2), followed by Cauchy--Davenport across the affine bins, constructs a full affine L-coset if weight>=l-1. This would contradict quarter extraction.

For c>=52, surviving l satisfies l>m/8+1>= (2c+1)/8+1, so l>=17. If l=17, weight>= (c-1)(1/2-3/17)>=51*11/34>16. If l>=19,

    weight >= (c-1)*(l/48-3/(4l)) >= l-1,

since 51(l^2-36)-48l(l-1)=3l^2+48l-1836>0 at l=19 and increases. Thus nonfaithfulness is impossible for all c>=52 without any finite order enumeration.

## 4. Stronger greedy selection and the 105 adaptive profiles

For N terms in at most b bins, sort their occupancies decreasingly and select from the fullest bins first up to budget t (truncate the last bin). Let G(N,b,t) denote the weight of the analogous selection when the bin occupancies are balanced, i.e. r bins have v+1 and b-r have v, N=bv+r.

The actual greedy selection has weight at least G. Indeed the sorted actual occupancy vector has every prefix sum at least the balanced prefix sum (balancing a largest and smallest differing by >=2 cannot increase any top-k sum, and iterating reaches the balanced vector). The prefix sums of the truncated vectors are min(t,prefix), so the dominance persists after selection. The function floor(k^2/4) has nondecreasing discrete increments. To see the consequence without invoking a majorization theorem, express a discrete convex function as a linear term plus a nonnegative linear combination of (k-u)_+; the sum of (k-u)_+ for a sorted vector is max_j(prefix_j-ju), hence increases under prefix dominance. This also proves monotonicity of G in N (the balanced prefix sums increase with N) and in t. Empty bins may be added to make the count b.

For 21<=c<=51, check only n odd, 3<=n<c, and 2c+1<=m<=2c+5. These 2,595 triples are the complete bounded domain. To bound the origin, put h=3n and

    L0=max(1127,F(m-1)+1,(c+2)^2), U0=2F(m)-2,
    q0=first odd integer >=max(3,ceil(L0/h)).

If q0*h>U0 the row is empty; otherwise
a<=min((n-1)/2, floor(sqrt(4 min(h-1,floor((F(m)-1)/q0))-1))-2).
The last subtraction of 2 is because W has x in the lifted origin as well as a projected origin terms. If c>a+j*n, J-injectivity already excludes the row. For each prime l|n, apply (1), the sharp prime bin cap B_l=floor(sqrt(4l-5)) to either outside terms or all aligned W, and the greedy weight G at cost floor(m/4) in either domain:

    outside: N=c-a, b=3jn/l;
    all W: N=c+1, b_full=b+(3n/l+1)/2.

Using a maximal possible origin a is conservative by monotonicity of G and the count N. These tests resolve 2,490 triples, leaving just 105. In the latter rows select the least t>=2 with G(N,b,t)>=l-1 (try either domain); this can exceed the uniform quarter budget, so it requires an additional proof of payment, not a cheap-extraction assumption.

For a proposed t, remove the selected terms and lift the actual stabilizer of the remaining projected support modulo L to H of order h'. If H=G the extracted full affine L-coset fills G, impossible. Otherwise h' is an odd multiple of l, h'<=U0/3, and the index q' must be an odd multiple of

    d=3n/gcd(h',3n)

because M is a multiple of 3n. Thus all possible M are covered without looping over M: use q_base, the first odd multiple of d at or above max(3,ceil(L0/h')), and skip if q_base*h'>U0. Enumerate origin occupancy a' from 0 to floor(sqrt(4 min(h'-1,floor((F(m)-1)/q_base))-1))-1. The residual nonzero length is at least max(0,m-a'-t); the global structural bounds give z by the maximum of the balanced layers with prime caps and the permitted directional dedup variants (same formula as A50 structural gate, using m>=8(l-1) for every prime l direction). For a nonfull residual, q'>=z+1; round max(q_base,z+1) up to the first odd multiple q_min of d. If q_min>min(floor(U0/h'),floor((F(m)-1)/F(a'))) there is no nonfull case. Otherwise check the exact saturation payment

    q_min F(a')+(h'-F(a'))z>=F(m).

Monotonicity in q' proves every larger index. All 105 residual triples have a successful adaptive extraction. The largest chosen cost ratio is 19/49, so these checks genuinely extend the uniform quarter budget in structured situations. In total 25,218 lifted origin profiles are checked, only 471 have feasible nonfull index endpoints. There is no nonfaithful case to repair and no restricted-doubling argument inside Y is needed here.

## 5. New analytic faithful-word-ball deficiency lemma

The following is independent of the extraction argument. In a finite abelian group of odd order U, let B be an antisymmetric generating c-set with faithful signed envelope E. Let Y be any subset, and b=min(|Y|,U-|Y|). If b>=3c then some generator boundary lambda_Y(x)=|(Y+x) without Y|, x in B, is strictly larger than 3c/4.

Proof. Suppose every generator boundary is <=alpha<=3c/4. The boundary of -x is equal to that of x; subadditivity gives lambda_Y(g)<=j*alpha for g in jE. Replacing Y by its complement if necessary leaves these boundaries unchanged and gives a set of size b. The total deficiency satisfies

    sum_{g in G/J} (b-lambda_Y(g)) = b^2,

by counting ordered pairs in that smaller set. Write b=ct+r with 0<=r<c, t>=3. Since U is odd and >=2b+1, faithfulness supplies nested subsets of jE of sizes 2cj+1 for j<=t, and 2r additional elements of (t+1)E, for a total of 2b+1. This is possible because jE is nested (zero in E). All deficiencies are nonnegative. The selected deficiencies give the lower bound

    D=b+2c*t*b-c*t*(t+1)*alpha+2r*max(0,b-(t+1)*alpha).

For t>=4,
D-b^2 >= b+c^2*t*(t-3)/4-r^2 >0 (since t*(t-3)>=4 and r<c).
For t=3 the same bound without the final partial shell is b-r^2; the final shell contributes at least 2r^2, so D-b^2>=b+r^2>0. Contradiction. The final partial shell is essential for the t=3 range.

Apply this to Y=Sigma(B). Hereditary aperiodicity and lexicographic minimality give y>=F(c) and |Sigma(B without x)|>=F(c-1). The removal identity Y=A union (A+x) implies lambda_Y(x)<=y-|A|<=alpha=y-F(c-1). If the desired strong triangle fails then 2y<=T(c+1), so

    alpha <= (c+1)(c+2)/4 - (c^2/4+3/4) = 3c/4-1/4.

Also y>=F(c)>=3c for c>=21. For c>=29,

    U-y >= (c+2)^2/3 - (c+1)(c+2)/4 = (c+2)(c+5)/12 >=3c.

For 21<=c<=28, U>=377 by M>1125 and oddness, and y<=217, hence U-y>=160>=3c. Thus b>=3c. The new deficiency lemma contradicts the boundary upper bound. This proves the ternary strong triangle for every M>1125 with no faithful-case arithmetic census and no use of the older general BGGH boundary theorem.

## 6. Reproduction and limits

[Python](../sims/faithfulness50.py) blob 1b84b5480beb60f8db7a749ea1b7aeda866acf8b: 2,490 early exits (1,063 J-injectivity, 512 outside greedy, 502 order-nine alignment, 305 dedup alignment, 81 empty order, 21 all-W greedy, 6 prime caps), 105 adaptive successes, 25,218 lift checks and 471 feasible endpoint checks, no residual. The checker uses only integer arithmetic. [Lean](../sims/Faithfulness50.lean) blob b787f8b1443d2dca5680a917c920418a4f9c28e8, Lean 4.36.0-rc2: all six finite batches kernel-decide with no axioms; faithfulDeficiency uses only propext, Classical.choice, Quot.sound. Strict local replay --error=hasSorry -DwarningAsError=true, 31.07s. The mathematical group interface, majorization argument and large-c inequalities remain written proofs, not end-to-end Lean.

The new theorem is stronger than the old nonfaithful repair, but restricted to the generating ternary strong-half domain and conditional on saturation, E3, E9, prime caps and quarter extraction. It removes neither the h>=5 strong-triangle gate nor the endpoint rectification obligations. No full BGGH proof or original-count change.
