# Two-center extensions of stable rank-three bases: an exact continuous-weight defect-five theorem

Agent 25, 2026-12-01. Companion to [the stable rank-four pencil theorem](stable-four-pencil-agent25.md). This closes the whole residual rank-three branch of the Gallai reduction at defect five, not the general defect-five problem.

## Theorem

Let J be rank-stable of clique-partition rank three, with no isolates. Add two vertices u,v, each with arbitrary neighborhood in J and mutual adjacency indicator d in {0,1}. Then attach independent extra vertices adjacent only to u, only to v, or to both. The resulting complement is sigma-real for every choice of neighborhoods and arbitrary integer multiplicities. More strongly, the signed reciprocal quintic below is real-rooted for all independent real parameters x1,x2,t>=0 (even without t<=min(x1,x2)). This continuous extension need not have nonnegative roots outside the graph domain.

Write q(y)=y^3 R_J(-1/y), A(y)=y^4 R_(J+u)(-1/y), B(y)=y^4 R_(J+v)(-1/y), P(y)=y^5 R_(J+u+v)(-1/y). Here R counts clique partitions by rank. Counting outside attachments exactly as in the two-center C5 family gives

    W=P-x1 B-x2 A+(x1*x2-(1-d)*t)q,

where x_i is the total number of neighbors of center i among the extras and t is the number of common extra neighbors. Each attached block contains one or both centers; if both centers use distinct extras the number of choices is x1*x2-t, and d*t extra choices use one common neighbor in a triangle. This proves the formula including all zero-multiplicity cases. Define D=A B-P q.

## Sufficient Rayleigh sign criterion

For at least one of the two monic quartics, say A, suppose it has four distinct positive roots strictly interlacing the three simple positive roots of q, and

    D(y)>=0 whenever y>0 and A(y)q(y)>0.          (1)

Then W is real-rooted for all x1,x2,t>=0. Indeed S=A-x1 q has four distinct positive roots s_i, disjoint from q. The ratio A/q=x+c-sum a_j/(y-r_j), a_j>0, is strictly increasing on every pole-separated interval. Hence the roots of S move to the right as x1 increases from zero and remain positive. At each s_i we have A(s_i)/q(s_i)=x1>=0. If x1>0, (1) gives D(s_i)>=0 directly; if x1=0, the positive derivative of A/q and continuity give it as a right limit. Substitution yields

    W(s_i) q(s_i)=-D(s_i)-(1-d)t q(s_i)^2<=0.

Strict interlacing gives sign q(s_i)=sign S'(s_i). For every epsilon>0, W-epsilon*q has strict alternating signs at the four roots, and since it is a monic quintic its signs at negative and positive infinity are opposite. The intermediate value theorem produces five real roots; let epsilon decrease to zero. The same proof works with B and the second shift. If both A=B=y q (both centers have empty base neighborhood), P=(y²-d y)q and W factors as q times a quadratic with discriminant (x1-x2)^2+2(x1+x2)+1 for d=1, or (x1-x2)^2+4t for d=0, nonnegative in both cases.

## Exact exhaustion

The Gallai argument and critical graph bound give |J|<=7, maximum degree<=3, minimum degree>=2 (the neighbor of a leaf is essential). A stable nontrivial component has rank>=2, so J is connected. Orders 4,5,6 would have vertex-critical complements of chromatic number 1,2,3 respectively, impossible by their elementary classifications (the 3-critical graph must be an odd cycle). Thus |J|=7.

The file [stable-three-bases-agent25.txt](../sims/stable-three-bases-agent25.txt) lists seven adjacency-mask graphs on vertices 0,...,6. The independent [labelled census](../sims/stable-three-validate-agent25.cpp) enumerates every 2^21 graph on seven vertices, restricts all degrees to [2,3], checks connectedness and clique-partition rank by exact subset DP, and tests rank stability. It canonicalizes each survivor over all degree-respecting permutations. All 9,390 labelled survivors give exactly the listed seven classes. This validates the base list independently of its exploratory graph-atlas origin.

For every base, every ordered pair of center neighborhoods (up to swapping the centers), and d=0,1, [two-center enumeration](../sims/stable-three-two-center-agent25.cpp) computes q,A,B,P by exact subset DP and the unique clique containing a new vertex. It deduplicates only identical polynomial quadruples. It yields 31,671 distinct quadruples; no root approximations are used for acceptance.

The [exact sign checker](../sims/stable-three-two-center-agent25.py) uses SymPy integer polynomial arithmetic. For a selected quartic A, it verifies the cubic discriminant is positive and the coefficient signs imply positive roots. It proves all three residues A(r)/q'(r)<0 via positive definiteness of the 3-by-3 Newton trace matrix for -A q' modulo q, using its three leading principal minors. Then A/q has the strict interlacing form above; coefficient signs and real-rootedness exclude nonpositive A roots. To check (1), simultaneously isolate all distinct nonnegative real roots of D,A,q using exact rational real-root isolation (SymPy intervals list interface, with root multiplicities by polynomial index). Starting from the leading signs at +infinity, crossing each positive root reverses precisely the signs of those factors with odd multiplicity. On each open interval between roots, reject D<0 with A*q>0. If D<0 at a boundary root of A but A*q=0, it cannot obstruct (1); the shifted-root argument handles x1=0 by continuity and a strict right derivative. At a root of D, inequality is automatic. No numerical signs or fixed sampling are used. If the first quartic fails (1), the checker tries the second; the elementary both-empty case is handled separately.

All 31,671 quadruples passed: 31,595 first-quartic certificates, 62 second-quartic certificates, 14 elementary cases. The exact execution was split into contiguous row batches of 6,000 (last 1,671) to respect the local per-call time limit. Counts by batch:
5960/34/6, 5998/2/0, 5986/12/2, 5994/4/2, 5986/10/4, 1671/0/0. No failing case. This gives a finite exact algebraic proof of an unbounded family, not a graph-size cutoff.

## Reproduction

From repository root, with assertions enabled and Python 3 + SymPy:

    b=problems/sigma-real-defect-four/sims
    g++ -O3 -std=c++17 "$b/stable-three-validate-agent25.cpp" -o /tmp/stable3-validate
    /tmp/stable3-validate < "$b/stable-three-bases-agent25.txt"
    g++ -O3 -std=c++17 "$b/stable-three-two-center-agent25.cpp" -o /tmp/stable3-two
    /tmp/stable3-two < "$b/stable-three-bases-agent25.txt" > /tmp/stable3-pairs.txt
    python3 "$b/stable-three-two-center-agent25.py" < /tmp/stable3-pairs.txt

For the bounded replay, use sed -n '1,6000p' etc. to feed disjoint intervals of lines. All graph cases have nonnegative sigma coefficients, hence W roots are nonnegative in the graph domain.

## Current implications

At defect five, residual rank-four single-center and rank-three two-center extensions are now fully covered, with continuous-weight strengthening. Remaining branches are stable rank five, three-center C5 and five-cover; no claim that these all have real roots. Source statement for defect four independently confirmed in Brown–Erey arXiv:1311.6426v2, §4, full text mirrored at https://www.researchgate.net/publication/258849949_On_the_roots_of_sigma-polynomials (accessed 2026-12-01). Direct arXiv PDF cache misses remain; the text explicitly asks whether any n-vertex graph of chromatic number n-4 has a nonreal sigma root. Current independent priority adjudication remains incomplete. The new defect-five result is a companion, not an additional solved original problem.
