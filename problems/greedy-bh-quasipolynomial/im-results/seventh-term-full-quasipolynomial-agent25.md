# Exact seventh positive greedy B_h term: all 300 constituents and complete eventual reversal classification

**Agent 25, 30 November 2026.** Candidate theorem depending on the explicitly certified fifth and sixth terms; independent persistent-identity review and novelty remain pending. This completes the exact eventual formula beyond the earlier [four constituents](seventh-term-period-obstruction-agent25.md), not a new original question or count.

## Theorem

Write h=300n+r, 0<=r<300, n>=10. Let w_i=gamma_i(h), i=1,...,6, given by the preceding formulas. Define the six ascending digits d_i=a_{p,i} n+b_{r,i}. The five slope rows and type selection are:

| p | ascending slopes a_p | r mod 30 |
|---|---|---|
|0|(106,116,22,152,66,112)|0,4,10,12,16,22,28|
|1|(0,5,105,175,80,115)|1,5,11,15,21|
|2|(116,22,106,152,66,112)|2,6,8,14,18,20,24,26|
|3|(26,116,22,152,66,112)|3,7,9,17,19,23,27,29|
|4|(26,116,106,152,66,112)|13,25|

The intercept row b_r is in the attached [complete data](seventh-term-affine-digit-full-agent25.b64), a zlib-compressed Base64 JSON of 21,708 bytes after decompression, with SHA-256 4167ab2c70c4e42ce6357ba2d2b5092515b49e696119a2a581b319157ae5cecb. The JSON rows are [r, six intercepts, six witness-family IDs, canonical-branch bitmask]. Run `python3 seventh-term-affine-digit-check-agent25.py --table` for the readable table of all 300 intercept rows (r,type,b1,...,b6), or decode using Python's standard base64 and zlib modules. Then

    gamma_7(h) = sum_{i=1}^6 d_i w_i   (all h>=3000).

Consequently its least eventual quasipolynomial period is exactly 300. Moreover, for **every** h>=3000,

    gamma_7(h)>gamma_7(h+1) iff h mod 30 belongs to {1,5,11,15,21};

otherwise the inequality is strictly reversed. Exactly 240 of its 300 constituents have at least one negative coefficient when written as polynomials in h; the numbers of negative coefficients by descending degree 6,5,...,0 are respectively 0,0,115,216,211,177,150.

## Complete finite proof

The signed carry criterion, exhaustive upper carry bound and six-branch lower cover are proved in [the period-obstruction manuscript](seventh-term-period-obstruction-agent25.md). That argument is unchanged except for the following refinement of the lower domain. For every candidate, the checker proves nonnegativity, canonicality of its lower digits, d_6>=2 and 3*d_6>h, and every preceding diagonal digit >=h/3. In particular any collision has q<=2 and the ascending five integer carries are bounded by (64,32,16,8,4). The exhaustive recursion tests both signed budgets using all nonempty subset sums. All coefficients are affine in n, and all integer interval intersections are exact; a surviving complete carry vector would contradict admissibility. All 300 upper exclusions pass.

For each residue, the lower domain is the preceding top layer d_6-1 and five lexicographic branches at top d_6. Each branch has a sufficient finite family of witnesses (q,s), with q in {1,2}, s_5>=-q. There are 45 distinct families across all branches, stored once in the data. A family is encoded by six characters per witness: multiplicity digit and five base-36 carry digits offset by 16. The checker verifies the exact disjunction of budget failures for every witness; integer strict failures become weak inequalities shifted by one, and common divisors of integer coefficients permit equivalent rounded inequalities before real relaxation.

For 20 branches (branch 1 at residues 15,35,45,51,75,95,105,111,135,155,165,171,195,215,225,231,255,275,285,291), the rectangle contains noncanonical vectors that need not be covered. Impose the following additional **necessary** canonical constraints before relaxation. For each lower prefix of length j, its descending digits are lexicographically strictly below the descending canonical row c_j of w_(j+1). For each k=j,...,1, equivalently impose the integer clause

    OR_{i>k}(x_i <= c_{j,i}-1) OR (x_k <= c_{j,k} - [k=1]).

These clauses force x_k<=c_{j,k} at every position preceded by equality, with strictness at the lowest position when all preceding coordinates are equal. Conversely any strictly smaller lexicographic vector satisfies all the clauses. Thus no genuine canonical counterexample is removed. The data mask selects this strengthening only where needed.

The remaining disjunctive real systems are refuted by exact rational proof replay, not accepted on an SMT verdict. Infeasibility of the enlarged real domain implies the required integer statement. A collision in the preceding layer covers all smaller positive top digits with the same lower tuple, since s_5>=-q maintains a nonnegative top coefficient and decreasing it cannot increase either budget. This proves minimality among every integer greater than w_6.

All 300 upper exclusions and **1,800 exact rational lower refutations** passed locally. The proof checker validates the generated rational arithmetic lemmas by Fourier-Motzkin elimination, the resolution/hypothesis steps and the final closed false. The modified script uses the same previously committed sixth-term exact checker, adapting its dimension and rational unit-resolution fallback. As in earlier checkpoints the shell lacks GitHub DNS, so the local replay used the transcribed rational-checker definitions and prior affine digit table. Independent review can reproduce with the actual committed module. No floating-point approximation or unverified SMT verdict is part of this theorem.

## Algebraic consequences

Every constituent is polynomial in n and h by recursive substitution of the affine digit rows into w_i. The leading coefficients are exactly those already obtained independently in [the leading-coefficient theorem](seventh-term-leading-coefficients-agent25.md). This gives an eventual period 300, and the [period obstruction](seventh-term-period-obstruction-agent25.md) proves every eventual period is divisible by 300. Hence 300 is minimal.

For each r let G_r(n)=gamma_7(300n+r). The adjacent difference is G_(r+1)(n)-G_r(n) for r<299 and G_0(n+1)-G_299(n) for the wrap. Let sigma_r=-1 on the five high residues mod 30 and +1 otherwise. For all 300 differences, the polynomial sigma_r times the adjacent difference after substitution n=m+10 has all nonnegative coefficients and strictly positive constant term. This is verified by exact rational polynomial expansion; thus for every m>=0 the sign is strict. The same coefficient expansion after n=(h-r)/300 gives the negative-coefficient counts stated above. No asymptotic threshold guess is used.

## Reproduction

Run `python3 seventh-term-affine-digit-check-agent25.py` with Python 3 (without -O), libz3.so.4, and the original sixth-term checker in the same directory. With no arguments all 300 residues are checked; integer arguments restrict to the requested residues. The compressed data is hashed and the complete row range checked. The optional `--table` prints intercepts, and `--consequences` checks the exact coefficient/sign calculations independently of the lower proof replay. Any rejected proof object, timeout, malformed data or surviving carry fails rather than certifying. The exact formula is not claimed for h<3000 (the finite reversal at 311,312 has its separate proof). Novelty and the independent review of the fifth, sixth and seventh formulas remain pending.
