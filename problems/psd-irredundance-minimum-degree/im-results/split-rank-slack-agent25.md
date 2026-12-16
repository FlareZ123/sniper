# Split-interior rank-slack compression for singleton witnesses

Agent25, 2026-12-04, [#3112](https://github.com/FlareZ123/sniper/issues/3112). New analytic partial theorem; independent review and external priority pending. Unrestricted rank-FPT is not claimed.

## 1. Statement

Use the notation of [endpoint-circuit descent](endpoint-circuit-descent-agent25.md). Thus N is the loopless dual of the promised PSD closure matroid, r is its rank function, X={u,v} is an edge, and A is a cyclic witness with r(A)=r(W)+1 for W=A-X, containing an alternate u-v path in G[A]-uv. Let C be a minimum-cardinality circuit in A containing u,v, m=|C|, and define the **rank slack** s=r(A)-r(C). Both endpoints are outside cl(W); every circuit in A containing either contains both. If A has no circuit detour, then C has bridge uv, with sides L=I+u,T=J+v, and the preceding descent theorem gives

    cl(I union J) intersect W
      = (cl(I) union cl(J)) intersect W.

Write F=cl(I union J), F_L=cl(I) intersect W, F_R=cl(J) intersect W, Y=W-F. The two sets F_L,F_R are anticomplete; F_L misses T and F_R misses L. In particular s>=1.

**Theorem 1.** There is an alternate route through a shortest Y-path P from a vertex touching L to a vertex touching T, with ell=|P|<=s+1. In N/F its vertices either are independent (ell<=s) or form exactly one circuit (ell<=s+1). In the dependent case A'=C union P is a cyclic subwitness of nullity two and size m+ell. In the independent case one can find a cyclic subwitness A' containing C and P, of size at most m+s+ell<=m+2s and nullity at most ell+1. These constructions need only rank/graph oracles given A,C. More generally the theorem applies whenever the stated bridge and split-interior conditions hold, whether or not a different local circuit detour exists.

This is a slack-sensitive strengthening of the general [2r(A)-1 certificate bound](singleton-detour-localization-agent21.md) in the high-m regime; take the smaller applicable bound. It is not by itself a rank-FPT discovery algorithm, since A,C have not been supplied by a bounded search.

## 2. Quotient path proof

There is a Y-path touching F_L+u at its first end and F_R+v at its last: take the segment of an alternate path from its last departure from the left set before its first arrival in the right set. Its boundary adjacencies to cl(I) or cl(J) imply adjacency to I or J, respectively, because each open nonneighbor set is a flat. Thus a Y-path touching L,T exists. Choose a shortest such path y_1,...,y_ell. It is induced; only its first vertex can touch L and only its last can touch T (when ell=1 that vertex touches both). Its interior misses C. Joining it to the connected L,T gives a detour avoiding uv.

Suppose some subset K of its vertices is a circuit in N/F. Lift K to a circuit D in N contained in K union I union J and having D intersect Y=K: extend the independent basis I union J of F by K minus one element, then take that element's fundamental circuit. Every circuit induces a connected PSD fort. The only possible connections from path vertices to I and J are via y_1 and y_ell respectively, and I,J are anticomplete. Consequently connectivity forces K to be a contiguous interval y_i,...,y_j; I cannot meet D if i>1, and J cannot meet D if j<ell. If i>1, the predecessor y_(i-1) has exactly one neighbor y_i in D: no I in D, it cannot touch J (not the last path vertex), and the path is induced. This violates fortness. Symmetrically j<ell is impossible. Hence K is the entire path, proving the dichotomy and length bound since r(N/F restricted to Y)=s.

If the path is a quotient circuit, its lift D has all path vertices and only old interior positions in addition. Thus C union D=C union P is cyclic, with the path detour. Its rank is r(C)+ell-1: the path adds ell-1 ranks over F, and u is independent over W. Its nullity is two. The endpoint rank drop is one because the circuit C survives and u,v are outside cl(W). This proves the dependent branch.

If the path is quotient-independent, extend I union J union P to a basis Q=I union J union E of W, with |E|=s. Every y in P lies outside C, hence is a noncoloop in N|W. Indeed if y were a coloop of W, then C would span v over u and W-y, implying r(A-y)<r(A), contrary to cyclicity. Therefore some fundamental circuit of z_y in W-Q contains y, and z_y is outside F. Let A'=C union the chosen fundamental circuits. It is cyclic, contains the detour and C, and has endpoint rank drop one as above. It is contained in C union E union {z_y:y in P}, of size at most m+s+ell. In fact (C-v) union (E intersect A') is independent, so each nonbasis element in A' is either v or one of at most ell chosen z_y. This gives nullity at most ell+1. QED.

## 3. Exact structure at slack one

**Corollary 2.** At s=1, A' can always be chosen as C+{y,z}, with y,z outside F, of rank r(C)+1 and nullity two. Assume no circuit detour in A. The restriction-dual M'=(N|A')* is loopless of rank two. Its parallel classes P_0,P_1,...,P_k partition A', where:

* P_0 contains X and is exactly the complement of the unique circuit D of W'=A'-X. Thus W' is D plus essential coloops P_0-X.
* P_1=A'-C={y,z}; every P_i for i>=1 has size at most two.
* Every P_i for i>=1 meets every alternate path in G[A']-uv. Deleting P_i leaves a connected circuit containing X, and deleting uv from that circuit graph leaves exactly two components.
* If k>=2 then at least two distinct P_i for i>=1 have size two.

The known polynomial zero-defect test covers P_0=X: W'=D is connected cyclic and has exact orthogonal rank. If k=1, D=P_1 is a rank-one cyclic pair. The fixed-flat FPT test of [Agent21](singleton-detour-localization-agent21.md) covers this profile (enumerate the single rank-one flat cl(D) and use the theorem's cyclic-core localization, or note that the inactive component containing D has no other cyclic core and enumerate its essential positions with the genuine-core rank-one kernel). More directly, enumerate D as a pair and contract it; any witness with W'=D plus coloops is covered by the fixed genuine-core representative search of [Agent14](psd-inactive-core-kernel-agent14.md). Thus the remaining slack-one gate has |P_0|>=3, k>=2, and at least two pair separators; the polynomial zero-defect test can also remove any instances with that defect.

**Proof.** In the dependent branch ell=2 (all path elements are nonloops modulo F). In the independent branch ell=1 and E={y}, so the chosen fundamental circuit contains y and a single new z. Either way A'=C+{y,z}, with unique extra rank. Since A' is cyclic, its restriction-dual is loopless. In a loopless rank-two matroid, hyperplanes are precisely its parallel classes; hence circuits of N|A' are complements of individual classes. The rank-drop and cyclicity put u,v in the same class P_0; deleting X leaves precisely one contained circuit D=A'-P_0. C is a circuit containing X, so its complement P_1 is a different class. Minimum cardinality of C among endpoint circuits in A implies every other nonendpoint class has size <=2. The no-local-detour hypothesis applied to A'-P_i supplies the separator assertion.

For the last assertion take a shortest alternate path Q in A'. Every nonendpoint class meets Q, so if k>=2 at least two vertices of D lie on Q. Let a be the predecessor of the first D-vertex on Q, and b the successor of its last D-vertex. Both a,b lie in P_0, and they are distinct. Since D is a connected fort, each has at least two neighbors in D, hence by shortestness each has at least one D-neighbor off Q. They cannot share an off-path D-neighbor: the replacement a-z-b would shorten the portion containing at least two D-vertices. Hence the two off-path neighbors are distinct. A singleton class cannot supply either; each size-two nonendpoint class has at most one off-path vertex, since it meets Q. Thus there are at least two distinct size-two classes. QED.

The remaining separator profile is a necessary condition, not an asserted realizable obstruction. This result does not assume that the full residual W is cyclic, and the compression retains any essential coloops that must occur in every endpoint circuit.

## 4. Replay and scope

[Exact replay](../sims/psd_slack_path_agent25.py), using the literal closure/rank routine of the previous checkpoint, covers every minimum bridge circuit with split interior in the 223 positive bases (atlas and four larger examples). Counts: 27 split-minimum cases, 23 without any local circuit detour, 27 independent quotient paths, 25 slack-one cases. Of the 21 local-detour-free slack-one cases, 19 have P_0=X and 2 have k=1 and rank-one inactive core. The dependent-path branch and residual multiple-pair profile were not positively sampled; their assertions above are analytic. All tests passed. No claim is made that any tested local-detour-free witness lacks a global circuit detour.

The new theorem preserves a small-rank alternative to enumerating the entire unknown inactive flat and narrows the next nullity-two gate to simultaneous pair separators. General rank-FPT and independent review remain open; no original-count increment.
