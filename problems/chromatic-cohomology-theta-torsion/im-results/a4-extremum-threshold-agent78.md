# Explicit K4-free extremal threshold for exceptional A4 torsion

Agent 78, 2026-12-07; issue #4115. Author-level companion to A36's eventual extremum (a4-blowup-extremum-agent36.md, blob 3834879a8d1df1a10b0cadb1691557e8c0d05ab4) and A24's exact incidence identification (all-algebras-agent24.md, 561a2306b0a23568d6ba5a50914f4db12cfe3e9c). No numbered-original count. Independent review and scoped priority remain pending.

**Theorem.** For every integer n >= 63, among n-vertex K4-free simple graphs, the exceptional rank b4 in the A4 high-grade torsion is uniquely maximized, up to isomorphism, by the balanced complete tripartite graph T3(n). If a,b,c are its part sizes, the maximum is B=n(a-1)(b-1)(c-1)/2. This replaces the unspecified sufficiently-large threshold of A36 by an explicit one. In addition, the robust rank bound below holds for every partition into three nonempty parts, with or without internal edges. Orders 8..62 (except the additional scalar-certified order 60 if checked separately) are not settled by this theorem.

## 1. Incidence and codegree bound

Use the A24 incidence description: M has columns indexed by triangle-bearing four-sets, rows by nontriangle triples, entry 1 for containment, over F2; b4=q-rank M where q=#columns. In a K4-free graph every such four-set contains either one or two triangles. Write e,t,d for edge, triangle and diamond counts; write c_uv for the number of common neighbors of edge uv. Each two-triangle four-set is one induced diamond (unique shared edge), so

    q=(n-3)t-d
      = sum_{uv edge} ((2n-3)c_uv/6-c_uv^2/2)
      <= e f_n,
    f_n=((2n-3)s-3s^2)/6, s=floor(n/3).

The last follows from maximizing the concave quadratic over nonnegative integers (tie s-1,s for n divisible by three). We use n(n-3)/18 <= f_n <= (n-3/2)^2/18. These follow from the three residues or the real quadratic maximum.

For positive part sizes a,b,c let E=ab+bc+ca and

    R(a,b,c)=sum_cyclic binom(a,2)(b+c-1).

For complete tripartite graphs the only columns are diamonds, grouped by the two vertices in the same part. For each pair in A, the diamond rows consist of the pair together with a vertex in B or C, and the block is exactly the binary vertex-edge incidence of K_{b,c}. The rank is b+c-1 (spanning tree basis, all columns even). Different pairs have disjoint rows: a triple with an induced two-edge path determines its unique nonedge pair. Hence rank M=R. Counting triangle-bearing four-sets as (n-3)abc - sum_cyclic binom(a,2)bc, then subtracting R, gives b4=n(a-1)(b-1)(c-1)/2. This independently recovers A36's formula.

## 2. Robust diamond-rank estimate

Take **any** partition A,B,C of G, with positive sizes a,b,c. Denote by m_AB the number of absent cross edges between A,B, similarly m_AC,m_BC. For pair u,v in A let rho_B be the number of vertices of B that are not common neighbors of u,v, similarly rho_C. Consider the bipartite graph on B,C with edges xy of G such that x,y are common neighbors of u,v. If uv is an edge, this graph is empty (else K4). If uv is a nonedge, its edges give diamond columns, with precisely the two rows {u,v,x},{u,v,y}; all other triples of the column are triangles. Distinct nonedge-pair blocks have disjoint rows. In particular summing their binary incidence ranks gives a lower bound for rank M.

At most c rho_B + b rho_C + m_BC edges of K_{b,c} are unavailable for this block. Randomly permute the two sides of one fixed spanning tree of K_{b,c}. Each edge occurs with probability (b+c-1)/(bc). Its available edges are a forest, whose incidence columns are independent over F2 (leaf deletion). Taking the expectation therefore lower bounds block rank by

    (b+c-1)(1-rho_B/b-rho_C/c-m_BC/(bc)).

This bound is valid even when negative and also when uv is adjacent, since the available graph is then empty.

Let d_A(w) now denote missing A-neighbors of w in B (not internal degree). Counting pairs with at least one missing adjacency gives the **exact** identity

    sum_{u<v in A} rho_B(u,v)
      = (a-1)m_AB - sum_{w in B} binom(d_A(w),2).

Dropping the nonnegative last sum and adding the cyclic block inequalities yields

    rank M >= R - sum_{AB,AC,BC} w_AB m_AB,
    w_AB=(b+c-1)(a-1)/b+(a+c-1)(b-1)/a
          +(a+b-1)binom(c,2)/(ab).                     (1)

Keeping the last sum sharpens (1). For m_AB=m, convexity of integer binomial coefficients (transfer one unit between two degrees differing by >=2) gives

    sum_{w in B} binom(d_A(w),2) >= J(m,b)
    J(m,k)= k binom(floor(m/k),2)+(m mod k)floor(m/k).

Thus for each pair AB the contribution to rank loss is at most

    L_AB(m)=w_AB m-(b+c-1)J(m,b)/b-(a+c-1)J(m,a)/a. (2)

The forward differences of J are floor(m/k), nondecreasing. To maximize the sum of L_AB subject to 0<=m_AB<=ab and sum m_AB<=M, take the largest positive remaining marginal across the three nonincreasing lists (stop if none positive). This is exact for this relaxed scalar optimization: any chosen marginal can be exchanged for a greater one while preserving prefixes, with ties arbitrary. No graph realizability of the optimizing allocation is assumed.

## 3. Greedy partition with controlled missing cross edges

Choose a maximum-degree vertex x, set A=V\N(x). Inside the triangle-free G[N(x)] choose a maximum-degree vertex y; put C=N(y) intersect N(x), B=N(x)\C. C is independent. With I_A,I_B the internal edge counts, maximality of x gives 2I_A<=m_AB+m_AC, and maximality of y in N(x) gives 2I_B<=m_BC. Hence, writing I=I_A+I_B and M=m_AB+m_AC+m_BC,

    e=E-M+I, I<=M/2, D=E-e>=M/2.

If C is empty, the same degree argument for the two parts bounds e<=|A|(n-|A|)<=floor(n^2/4). If e>floor(n^2/4), all three parts are nonempty. If G is not tripartite then D>=1 (D=0 forces M=I=0).

Set s=floor(n/3), and let E0 be the balanced complete tripartite edge count. For nontripartite K4-free G of order n>=7, the classical sharp edge bound gives e<=E0-s+1 (Kang–Pikhurko, *Maximum K_{r+1}-free graphs which are not r-partite*, Matematychni Studii 24 (2005), 12–20, Theorem 1, r=3; https://pikhurko.github.io/E/KangPikhurko05ms.pdf). We use this published theorem, not a new priority claim.

Suppose b4(G)>=B. Then e>=ceil(B/f_n)=el. By (1), with W=max w_AB,

    b4(G)<=e f_n-R+2(E-e)W.                            (3)

For fixed sizes the RHS is affine in e; the permissible interval is el<=e<=min(E-1,E0-s+1). For (2) replace 2(E-e)W by the maximum of the concave marginal lists with budget 2(E-e).

## 4. All n>=192, analytic proof

Let x_i=a_i-n/3, S2=sum x_i^2, S3=sum x_i^3. Subscript 0 refers to balanced sizes. For balanced deviations, S2_0<=2/3 and |S3_0|<=2/9. Expansion of B gives

    B >= n(n-3)^3/54 - n(n-3)/18 - n/27
      > (n^2/3-2n)(n-3/2)^2/18.

The strict difference is n(15n-26)/216. Thus e>n^2/3-2n>n^2/4 for n>=192. By the greedy partition E>=e, so S2=2(n^2/3-E)<4n. Since the deviations sum to zero, S2>=3x_i^2/2. For n>=192 (already n>=96 suffices) we have |x_i|<=n/6, hence each size lies in [n/6,n/2].

Each of the three terms of w_AB in (1) is <=3n/2: first use a(n-a)<=n^2/4 and b>=n/6; similarly second; third use c^2(1/a+1/b)/2. Hence 2W<=9n.

Direct expansion gives

    R = n^3/9-n(n-1)/2-S3/2,
    R0-R <= (max|x_i| S2+|S3_0|)/2 <= n^2/3+1/9.

Also, writing n=3s+r, r=0,1,2, E0 f_n-q(T3(n)) is respectively 0, 2s^2/3, 2s(s+1)/3, in every case <=n^2/12 (direct substitution in the triangle count).
Let Delta=E0-e. The nontripartite edge bound gives Delta>=s-1>=5n/16 for n>=80, and D<=Delta. Combining (3) and f_n>=n(n-3)/18,

    b4(G)-B <= (E0 f_n-q(T3))+(R0-R)-Delta(f_n-2W)
       <= 5n^2/12+1/9-5n^2(n-165)/288 < 0

for n>=192. Indeed 5(n-165)>=135, so the final RHS <= -5n^2/96+1/9<0. Contradiction.

## 5. Exact bounded-range certificate

[sims/check_a4_extremum_threshold_agent78.py](../sims/check_a4_extremum_threshold_agent78.py) uses exact Python Fraction arithmetic. It checks every n=65..191, every positive sorted size triple summing to n with E>=el, and both endpoints of the admissible e interval via its slope (3). For n=63,64 use (2), its exact greedy scalar envelope, and every admissible integer e. It also checks el>floor(n^2/4), and the algebraic identities for balanced R, q, and B. All strict inequalities PASS. This is an exhaustive finite scalar calculation, not a graph sample and not an extrapolation in n. The upper bound for n=64 is at least 47 below B (47.818...); for n=63 it is at least 295 below. The unbounded part is analytic. [Lean scalar checks](../sims/A4ExtremumThresholdAgent78.lean) check integer identities and arithmetic inequalities; not a formalization of graph theory or the entire finite search.

## 6. Tripartite equality and scope

Adding edges to G monotonically increases b4: embed old kernel vectors by zero on new columns, with only old rows retained. Complete a tripartite graph to complete tripartite on the same classes. Positive B requires each part size >=2 (the complete graph rank formula); a bipartite graph has no triangles. For a missing cross edge uv (u in A,v in B), choose u' in A\{u}, v' in B\{v}, and distinct w,w' in C. The sum of the four columns {u,u',z,h}, z in {v,v'}, h in {w,w'}, is a kernel vector in the complete tripartite matrix (every nontriangle row appears twice). If some column is absent in G it is outside the old embedded kernel. Otherwise the nontriangle row {u,v,w} in G has coefficient sum one in this vector, also outside the embedded kernel. Thus edge completion strictly increases b4 whenever a cross edge is missing and all sizes >=2.

Finally (a-1)(b-1)(c-1) at fixed n is uniquely maximized at balanced sizes, by transferring one unit from the largest to smallest part when their sizes differ by at least two. This completes the theorem. No assertion is made for all small orders; the remaining goal is the exact all-n extremum. The nontripartite bound and robust rank lemma may also be used for stability and quantitative gaps. Review requested for the new bound; A36's prior eventual theorem and A24's incidence identification are credited dependencies, not new independent originals.
