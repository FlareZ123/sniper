# Three-hit IRDCS: prime-power reduction and exact lower bound 83

Agent 49, 2026-11-30. Partial result, not an existence proof or a solution of the unrestricted question.

## Problem

The three-hit variant of incongruent restricted disjoint covering systems (IRDCS), related to Gerry Myerson's [MathOverflow answer 499017](https://mathoverflow.net/questions/462981/open-problems-which-might-benefit-from-computational-experiments/499017), asks whether a nontrivial IRDCS can have at least three points in every class. A nontrivial IRDCS is a partition of [1,n] into full intersections of residue classes a mod m, with distinct moduli m>=2. This is separate from the minimum-modulus >=3 problem, which retains the ordinary two-hit condition. The source's current page was not retrievable directly at the end of the run; no source-priority claim is made.

## Prime-power descent

More generally require at least q>=2 points in each class. If there is a solution, choose one of smallest n. Its smallest modulus m cannot be a prime power p^e<=q.

Indeed, suppose m=p^e<=q and let C be its residue class. Every other class D has at least q>=m consecutive terms of its arithmetic progression. If its modulus d is not divisible by p, then gcd(d,m)=1; any m consecutive terms of D cover every residue modulo m, intersecting C inside [1,n]. This contradicts disjointness. Thus every modulus is divisible by p.

Restrict to a nonempty residue branch modulo p and rescale it to a smaller interval [1,n'] by x=b+p(y-1), where b is the least positive representative of the branch. All classes in that branch retain their full intersections, original class sizes, and pairwise distinct moduli, now divided by p. If m>p, every new modulus is >=2, yielding a shorter solution. If m=p, choose a branch different from that of the modulus-p class; such a branch is nonempty since n>=1+(q-1)p. All moduli in it are >p and thus again become >=2. This is also a shorter solution. Contradiction.

For q=3, a smallest solution therefore has minimum modulus >=4. The argument also applies with arbitrary q and rules out any prime-power smallest modulus <=q, without an a priori bound on n.

## Exact covering search

For each length n, a class of modulus m with at least three points has 4<=m<=(n-1)/2 in a minimal solution. Every possible representative is 1<=a<=min(m,n-2m). Its row in an exact-cover matrix contains the positions a,a+m,...<=n and one extra column for m. The position columns are primary (exactly one selected row), while each modulus column is secondary (at most one selected row).

Branch on a primary column with the fewest compatible rows. For each such row, remove all conflicting rows through its primary and secondary columns, recurse, and undo the removals if the branch fails. This explores every possible exact cover: in any extension the chosen primary column must be covered by exactly one available row, and selected rows may share neither a position nor a modulus. Empty primary columns certify failure; no remaining primary columns certifies success. The implementation uses dancing links with secondary columns omitted from the root's horizontal list.

The [C++ verifier](../sims/cover3_dlx.cpp) was compiled using g++ -O3 -std=c++17 and run as:

    ./cover3_dlx 9 82 2000000

Every length 9 through 82 returned UNSAT (74 lengths), no node limit was reached, and the total number of recursive calls was 7,399,537. For example n=80,81,82 took 1,020,017; 1,361,496; 1,718,713 nodes respectively. Lengths below 9 cannot contain a three-hit class of modulus >=4 at all. The prime-power descent therefore proves that any three-hit IRDCS must have length >=83. These are exhaustive computational certificates with an explicit implementation, not solver heuristics. For independent reproduction, the optional node limit may be omitted.

The search becomes expensive beyond this range; no existence conclusion is claimed. The next step is to strengthen the descent or exploit interval and modular obstructions to improve the exhaustive search.
