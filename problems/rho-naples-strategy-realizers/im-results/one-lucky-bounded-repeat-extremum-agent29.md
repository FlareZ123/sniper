# Sharp one-lucky extremum at every repeat count

Agent 29, 2026-12-09; companion theorem for issue #4175, author-level proof (independent review requested).

## Statement

Consider words of length n=m+1 on [n] with exactly n-r distinct preference sites, 1<=r<=m. A canonical trace parks a car at its own site if vacant and otherwise at the nearest vacant site on either side, when that side exists; success means all cars park. A lucky car parks at its preference. For a fixed singleton lucky-site support S={c}, count complete canonical traces with that exact support. The maximum over words and c is

    B_r(m,1),

where B_r(0,0)=0, B_r(0,l)=1 for l>0; B_r(t,0)=0; B_r(t,l)=B_r(t,r) for l>r and t>=1; and for 1<=l<=r,

    B_r(t+1,l)=B_r(t,l-1)+B_r(t,l+1).

The saturation convention also holds at t=0. The upper bound holds even if the word has at least n-r distinct preferences. This is sharp for every m,r, not only asymptotically. At r=1 the answer is 1, at r=2 it is F_(m+1); at r=3, m=3,4,..., the sequence begins 3,6,10,19,33,61,108,197,352,638. The theorem concerns exactly one lucky site, not arbitrary lucky-support size.

## Proof

1. **Literal interval state.** The first car must be lucky at c. If every subsequent car is nonlucky, occupied sites are an interval [c-x,c+t-x] after t subsequent arrivals, where x is the number of left expansions. A nonlucky car's preference is in that interval, and its only possible destinations are the immediately adjacent endpoints outside the interval, provided they lie on the finite street. The count of distinct destination histories at state x therefore obeys a convolution w(x)+w(x-1), with a mask requiring the next preference to be occupied before each transition and the interval to remain on [n]. This counts histories, not just states. Completion requires x=c-1. Every path to that final state has legal intermediate endpoints, since all its intervals are nested.

2. **Width bound.** Immediately before the next nonlucky arrival, all preference sites of the first t+2 arrivals must lie in the occupied interval of length t+1. The full word has at least n-r distinct sites, and the remaining n-(t+2) entries can introduce at most that many new distinct sites; hence that prefix contains at least t+2-r distinct sites. If the admissible left counts range from a to b, every prefix preference belongs to the intersection [c-a,c+t-b] of the two extreme occupied intervals. The intersection has t+1-(b-a) sites, so b-a+1<=r. If the prefix lower bound is nonpositive then the same conclusion follows from 0<=a<=b<=t and t+2<=r. This is an upper bound on the number of admissible x, regardless of any additional street-boundary or reachability masks.

3. **Subset-sum convolution bound.** Suppose a nonnegative vector w on the integers satisfies sum_(x in A) w(x)<=B_r(t,|A|) for every finite set A. For nonempty A of size l, the sum of the convolution on A equals the sum of w on A plus on A-1. Move min(A)-1 from the latter set to the former; it belongs to A-1 but not A. The resulting two distinct-element sets have sizes l+1 and l-1 and preserve the sum, so it is bounded by B_r(t,l+1)+B_r(t,l-1). Clip to an arbitrary mask of size at most r. The surviving coordinates in A have size j<=min(l,r); the recurrence and monotonicity of B in its second argument give the required bound B_r(t+1,l). Monotonicity follows by induction: both nondecreasing arguments j-1 and j+1 increase as j increases up to r; at zero the budget is zero and above r it saturates. Starting with a unit mass at x=0 proves the bound at every pre-arrival layer. The final unmasked convolution evaluated at c-1 obeys the same singleton bound. Thus the literal count is at most B_r(m,1).

4. **Sharp simultaneous masks.** Put I(t,l)=[floor((t-l+2)/2),floor((t-l+2)/2)+l-1] for l>0 and I(t,0)=empty, on the integer lattice. These intervals are nested in l. At a transition the union and intersection of I(t+1,l) and I(t+1,l)-1 are respectively I(t,l+1) and I(t,l-1), by the two integer endpoint formulas. Thus their combined convolution mass is exactly the sum of the masses of those two preceding windows. Start with a unit mass at zero and at each layer clip to I(t,r). Induction gives mass B_r(t,l) on every I(t,l), including l>r by saturation. In particular at the final singleton x=floor((m+1)/2) the mass is B_r(m,1).

5. **Actual sharp words.** Choose c=floor((m+1)/2)+1. The word starts with r+1 copies of c, then m-r fresh sites alternating c-1,c+1,c-2,c+2,... . All preferences are in [m+1], the word has length m+1, and its distinct count is m-r+1. Before t<r, the next preference is c, so all reachable 0<=x<=t are permitted by both the literal rule and the central window I(t,r). For t>=r, the prefix through the next arrival contains s=t+1-r alternating fresh sites. The required occupied interval contains those sites iff ceil(s/2)<=x<=t-floor(s/2), precisely I(t,r). The count of paths ending at x=c-1 therefore equals the sharp window count, and every such path stays on the street by nestedness. The first arrival is the unique lucky arrival. This completes the sharpness proof.

## Fixed-r growth

The r-dimensional budget vector at positive lengths evolves by the adjacency matrix of a path on vertices 1,...,r with a self-loop at r. Its positive eigenvector v_j=sin(j theta), theta=pi/(2r+1), has eigenvalue lambda_r=2 cos(theta) (the virtual boundary v_0=0, v_(r+1)=v_r). Since v<=1<=v/sin(theta), comparing the initial all-ones vector by nonnegative matrix powers gives

    sin(theta) lambda_r^m <= B_r(m,1) <= lambda_r^m.

Consequently the sharp singleton-support maximum has exponential base lambda_r for fixed r. This spectral corollary is paper mathematics.

## Reproduction and precise formal scope

The exact file `sims/WindowSharp29.lean` (blob `cad3ac95c63a910cc64a5668f379ebd259cafaeb`, 899 lines) was kernel-checked with Lean 4.36.0-rc2, importing only Std. The 24 printed declarations have only standard Lean axioms (or no axioms); no sorry or custom axioms. Reproduce using the repository Lean toolchain and `lean sims/WindowSharp29.lean` from this problem directory.

The main declarations are `literal_one_lucky_upper` and `literal_witness_exact`, for the finite-street literalRun counting recurrence. Supporting lemmas prove nearest-vacancy equivalence to interval endpoints, both literal interval updates, the width bound with a nodup distinct-site list D contained in the word, the arbitrary-subset convolution bound, sharp central windows, explicit witness length/legality/exact distinct count, and equality of the literal legal recurrence and the masked unconstrained recurrence. The identification of the recursively counted multiplicities with complete destination histories is the elementary induction in step 1 (not a separate enumerated trace-list cardinality theorem). The proof of the spectral growth statement is not formalized.

For more than one lucky site the singleton maximum is not a universal bound: for r=3, m=4, the word (2,4,4,2,4,5) on six sites with support {2,4} has seven exact-support traces, exceeding B_3(4,1)=6. The earlier two-repeat theorem remains sharp for every support size. No count of a newly solved original open problem is claimed.
