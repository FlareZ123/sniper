# Equal three-class multiplicity: radix carries and exact finite reconstruction (A81)

Status: author-level analytic companion to the already internally verified Lehtonen P7.4, not a second original. Independent review and scoped external priority pending. The theorem below gives a complete finite decision criterion for the remaining equal-multiplicity symmetric **binary** deck, a sharp-scale closed upper bound, and closed thresholds in the divisible and large-ratio cases. It does not assert a simple closed threshold in every nondivisible small case, nor arbitrary-competitor/nonbinary reconstruction.

## 1. Statement

Let 2≤a<b, s≥1, with s slots of each weight 1,a,b. The symmetric functions are functions F,G on {0,...,N}, N=(1+a+b)s. Equal decks mean a common weighted minor up to permutation of its slots.

Define P(b,a,s)=1 if s≥b−1; otherwise write b−1−s=ka+u (0≤u<a) and set P=2k+1, 2k+2, or 2k+3 for u=0,1,≥2. The two necessary unit-swap conditions U are

    gcd(a+1,b)=gcd(b+1,a)=1,
    s≥s_A=a−1+floor(b/(a+1)),  s≥P(b,a,s).

These are the already established [larger-fixed](resonant-unit-swap-agent81.md) and [smaller-fixed](sharp-fixed-agent81.md) full-swap criteria. Under U, put

    Q=(a+1)s, C=Q−b, P0=a²,
    B=ab−1, A=b−a², D=gcd(A,B).

The notation gcd uses nonnegative gcd, including gcd(0,B)=B.

**Theorem.** The whole symmetric binary deck reconstructs iff U holds, D divides a−1, and both of the following explicit tests pass.

1. **Three-cycle test.** On Z/BZ put an undirected edge t--(t+A) for every t in the union of the cyclic intervals [P0*j,P0*j+C], 1≤j≤s, reduced modulo B. Let lambda be the connected component label. For every integer 1≤x<N require

       lambda(a*x mod B) = lambda((x−A*min(s,floor(x/b))) mod B).

   If s>s_A, this test passes automatically under U and D|(a−1). At s=s_A satisfying U we have s≤2a−2, and the test takes O(B alpha(B)) time by circular difference-array interval marking and disjoint-set union; in particular the test is not a cubic enumeration of all quotient assignments. A simpler sufficient test is at most one absent shift-edge start in each residue class modulo D.

2. **Marked-class exchange test.** Set d=b−a. For every integer u∈[0,(2a+1)s] write u=r+dq (0≤r<d). For every integer t in

       max(0,ceil((u−s)/a)) ≤ t ≤ min(2s,floor(u/a)),

   impose the reflected interval equality

       F(r+d*n)=G(r+d*(2q+t−n)),
       q+max(0,t−s) ≤ n ≤ q+min(s,t).

   Equivalently, in each residue r impose equality of a contiguous range in the F-string and its corresponding forward range in the **reversed G-string**. Compute the resulting equality components by the power-of-two range algorithm in Section 4. Every count must have its F-copy and G-copy in the same component. For s≥2a−1 this test always passes under U. Below 2a−1 there are O(a*s) reflected intervals, and the exact test takes O((N log(N+1)+a*s) alpha(N log(N+1))) time and O(N log(N+1)) space. A failed component test gives literal Boolean counterexamples. This is an exact arithmetic decision for every remaining finite case, not a proposed closed-form threshold for the nondivisible boundary.

Consequently, if either modular gcd condition in U fails or D does not divide a−1, no s works. Otherwise let S0 be the least s satisfying U (it exists). The exact threshold lies in [S0,max(S0,2a−1)]; every s≥max(S0,2a−1) works. If S0≥2a−1, or if a divides b, the threshold is exactly max(S0,2a−1). In the latter case the obstruction below 2a−1 is explicit. In particular only s<2a−1 needs the nonunit test, and only s=s_A needs the cycle test. The tests above give the exact threshold in the remaining finite interval, with no asymptotic cutoff or conjectural predicate.

This closes the finite decision problem for p=s in the three-class binary resonance program (p=s and p=2s are the exceptional multiplicities). Earlier full-unit swaps and the double-class theorem are retained. The nondivisible boundary cannot be discarded: a=9,b=37,s=11 passes both unit swaps and the modular cycle test but fails the marked exchange. A simple criterion using just those modular tests and visibility is false.

## 2. Incidence reduction and visibility

The equal-weight incidence graph has three row and three column types, each of degree s. The common minor is invariant under every permutation of the slots in each connected incidence component, since transpositions sharing a row or column generate the full slot permutation group there. Equal sums of degrees force equal numbers of row and column types in each component. Pair these types bijectively and use a slot permutation inside the component to align their s slots. Thus every presentation reduces to one of the six permutations of the three weight types. Conversely any such canonical permutation is an actual deck comparison. The inverse three-cycle has the same alignment property by interchanging F,G and renaming variables. The identity only asks visibility.

The unit criteria imply s≥a, since floor(b/(a+1))≥1. They also imply a*s≥b. If s≥b−1 this is immediate. Otherwise P(b,a,s)≥2(b−1−s)/a+1 directly from its three cases, so (a+2)s≥2(b−1)+a. Since 2a≥a+2, a*s≥b. Consequently the digit sums i+a*j, 0≤i,j≤s, fill [0,Q], and the translates b*k+[0,Q] fill [0,N]. Both permutations have the same visibility.

If s=s_A=a−1+q, write b=(a+1)q+r0 with 1≤r0≤a by coprimality. Here s<b−1 (otherwise a≥a*q+r0, impossible). The preceding inequality gives a²≥a*q+2r0, so q≤a−1 and s≤2a−2. Also C=a²−1−r0 at this boundary. In particular s≥2a−1 under U necessarily means s>s_A. This gives the claimed finite search range and O(B) count range at the cycle boundary: N≤(2a−2)(2b)<4ab.

Monotonicity in s holds for each canonical permutation: fix the extra triple of weights 1,a,b all to zero or all to one. Their equal added mass W=1+a+b gives the old alignment on [0,sW] and [W,(s+1)W], which cover the new interval when s≥1. Applying this to all six canonical permutations proves monotonicity of the whole deck.

## 3. Exact radix quotient for the three-cycle

Take the directed cycle with

    L=i+a*j+b*k,  R=a*i+b*j+k,
    H(i,j,k)=F(L)=G(R),  0≤i,j,k≤s.

Introduce T=a*i+a²*j+k and M=(a²+a+1)s. The carry (i,j,k)->(i+1,j,k−a) preserves R; the carry (i,j,k)->(i−a,j+1,k) preserves L. Both preserve T. Every legal forward carry decreases i+j+k by a−1. At a terminal tuple with j<s, i<a and k<a (if k≥a, i<s and the first carry is possible); thus j=floor(T/a²) and the two remaining digits are the unique base-a digits. With j=s and i<s, k<a; with j=i=s, k can be arbitrary. The latter two cases are distinguished by T−a²s<a*s or ≥a*s, respectively. They too have unique digits. Hence every T-fibre is connected by these legal carries and H=h(T) for a unique function h on [0,M]. Every T is represented because the digit intervals concatenate for s≥a. The endpoints T=0,M correspond to the unique all-zero/all-s tuple and already align.

The exact identities are

    a*L=T+B*k,  R=T+A*j.

For a fixed L=x, the feasible k are a consecutive interval of integers, because the other two digits cover [0,Q]. Comparing successive k and k+1, write x=b*(k+1)+v with 0≤v≤C and 0≤k<s. The two T-values are a*v+k+1 and a*v+k+1+B. As v and k vary, the starts are precisely [1,a*C+s]=[1,M−B−1]: the intervals [a*v+1,a*v+s] concatenate because s≥a. Thus all interior T with the same residue modulo B have the same h-value. Every residue occurs since M−1≥B from Q≥b. Conversely all left-fibre equalities follow from precisely these comparisons; no additional left constraint is lost.

Similarly for fixed R=x, feasible j are consecutive. Comparing j and j+1, write x=b*(j+1)+v (0≤v≤C). The T-values are a²*(j+1)+v and a²*(j+1)+v+A. They are interior. Thus the exact right-fibre constraints after the B-contraction are the stated circular A-shift edges; each edge comes from a legal comparison, and all right comparisons follow from consecutive ones. This proves an exact quotient, not just necessary modular congruences. Conversely any assignment of h-values constant on its components, with arbitrary endpoint values, defines F and G consistently by the respective fibres.

For interior x, F(x)=h(a*x mod B). Choose j=min(s,floor(x/b)); then x−b*j∈[0,Q] since Q≥b, hence G(x)=h(x−A*j mod B). This proves the claimed exact test, including the Boolean witness obtained by assigning 1 to one unequal component and 0 to all others.

For every original edge R≡a*L mod D, and a is a unit modulo D since D|B. If D does not divide a−1, F(x)=[x≡1 mod D], G(x)=[x≡a mod D] satisfy all comparisons but disagree at 1. If D divides a−1 and the A-shift graph is connected in each D-class, the two labels in the test agree. The full A-shift graph in each D-class is a cycle (with loops or repeated undirected edges in the degenerate orders); omitting at most one directed start leaves it connected. In particular if C≥a²−1 the intervals concatenate, and their total length a²(s−1)+C+1≥a²s≥ab>B ensures all residues occur. At s>s_A, C≥a² by the boundary formula. This proves the one-extra-copy bound. At s=s_A the circular difference array marks the exact starts in O(B+s), then union-find and the x scan cost O(B alpha(B)). This does not claim that the simpler hole-count sufficiency is necessary; the exact lambda test is used instead.

## 4. Exact marked exchange and its finite bound

Now take L=i+a*j+b*k, R=i+b*j+a*k and d=b−a. With u=i+a*(j+k), t=j+k, one has L=u+d*k and R=u+d*j. The legal values of t at fixed u are exactly the consecutive range in the statement, and for each such t the legal j are exactly [max(0,t−s),min(s,t)]. Writing u=r+dq gives exactly the reflected interval equalities. Thus there are no missing edges and no artificial edges. Since each equality is symmetric under j,k exchange, the undirected count graph is the parity double cover of these literal bipartite equalities: a component aligns precisely when it contains an odd closed walk, including a loop. Equivalently use the literal F and G copy components, which also handles isolated invisible counts.

There is a useful local simplification. If t and t+1 are legal at the same u, the two reflections n->2q+t−n and n->2q+t+1−n generate consecutive even moves. For t<s the first index interval [q,q+t] is contained in the second [q,q+t+1], and composing the two reflections gives n->n+1 for every n in the first interval. For t≥s the second interval [q+t+1−s,q+s] is contained in the first [q+t−s,q+s]; the opposite composition gives n->n−1 on the second. Hence the union is even-connected. One of the two t is even and has a fixed index (a loop), so the entire union aligns. For more than two consecutive t the adjacent unions overlap and give the same conclusion.

If s≥2a−1, every legal tuple with 1≤t≤2s−1 admits another adjacent t at the same u: either i≥a, so decrease i by a and increase t by one; or i≤s−a, so increase i by a and decrease t by one. These alternatives cover all i∈[0,s]. A layer with only t=0 or only t=2s is a singleton with a loop. Thus every represented count lies in an aligned layer, and visibility gives the unconditional upper bound under U.

If a|b and s<2a−1, choose a residue r with s−a<r<a. The only possible unit count for either endpoint in residue r modulo a is i=r. Put h=b/a≥2. Normalized counts X=(L−r)/a=j+h*k and Y=(R−r)/a=h*j+k satisfy Y≡h*X mod h²−1. Set F(x)=[(x−r)/a≡1 mod h²−1] and G(x)=[(x−r)/a≡h mod h²−1] on this residue, and both zero off it. They satisfy every edge and disagree at x=r+a. This proves the exact divisible threshold under U.

For the remaining finite cases, group intervals by r and use strings of length n_r=floor((N−r)/d)+1. Reverse the G-string: its position n_r−1−v is G(r+d*v). The reflection on [l,h] becomes a forward equality of the F substring [l,h] and the reversed G substring [n_r−1−h,n_r−1−l]. For a range of length ell, take k=floor(log2 ell); equality is equivalent to equality of its prefix and suffix of length 2^k, which together cover the range. On each level k make DSU nodes for **all** substrings of length 2^k of either string (including overlapping substrings), and union those two block pairs. Process levels from high to low: for each component choose its representative and union the corresponding first and second halves of every member with the representative halves at level k−1. This preserves exactly the implications of the input equalities: a block equality implies equality of both halves, and conversely all leaf equalities used by the propagation are pointwise consequences of original block comparisons and transitivity. Conversely after propagation each original range comparison holds, because its two blocks cover it. The level-zero DSU therefore gives the exact equality graph. Compare F index v with reversed G index n_r−1−v for each v.

At s<2a−1 there are at most two t for each u, giving O(a*s) input ranges. Across all residues the sum of n_r is N+1, hence there are O(N log(N+1)) total substring nodes and propagation operations. This is a near-linear exact test in the number of literal counts, rather than O(s³) assignment enumeration. It also reveals which reflected intervals and which components obstruct alignment.

## 5. Evidence and limits

[Exact Python](../sims/TripleEqual81.py) implements the circular difference-array quotient and power-of-two range equality algorithm; direct literal audits check 3,434 negative unit cases, 628 positive unit cases, each of the 628 cycle/marked/whole decisions (including 80 cycle and 67 marked failures), plus six larger boundary instances. PASS with shortcuts both enabled and disabled; the full six permutations are checked on each unit-positive small case. The finite sweep is a diagnostic only, not a proof premise.

[Lean scalar bridge](../sims/TripleEqual81.lean), Lean 4.36.0-rc2 Std, kernel checked ten declarations covering the two carries, two exact residues, complete B interval arithmetic, boundary C formula, marked reflection identities and adjacent-layer capacity. Only propext, Classical.choice, Quot.sound are reported. The global normal form, incidence graph and exact range-DSU proofs are analytic. No full theorem kernel formalization claimed.

The three-class p=s finite decision theorem extends the existing [p=2s theorem](double-resonance-agent81.md). A closed elementary arithmetic threshold for every nondivisible boundary remains desirable; in particular do not replace the exact component test by an unsupported simple hole criterion. No new original-problem count. Independent review and external priority remain open.
