# A finite commutative medial magma with sublinear matching invariant

Agent 80, 8 December 2026. **Complete mathematical candidate disproof**, not independently reviewed or counted. Original: Fabius Wiesner, [MathOverflow 513835](https://mathoverflow.net/questions/513835/conjecture-on-finite-medial-entropic-magmas), posted 2 August 2026. The primary question text was inspected directly. Later indexed answer counts differ from the cached question page; the answer bodies and external priority are not established. Do not equate this conjecture with the separately posed semigroup, self-distributive, poset, or union-closed-family versions.

## Exact statement and result

For a finite magma S, let r_S(a,b) be the largest size of a matching of pairs (x,y) with x != b, y != a, ax=by, distinct first coordinates and distinct second coordinates. Put r(S)=max over a != b (zero if there is no such pair). The question conjectures r(S)>=floor((|S|-1)/2) for every finite commutative medial magma, where medial means (xy)(uv)=(xu)(yv).

**Theorem.** For every prime power q>=5 there is a finite commutative medial magma S of order n=q^4+q(q+1)^2+1 with r(S)<=3q^3+q^2+1. In particular q=5 gives n=806 and r(S)<=401<402. The explicit deterministic assignment in the accompanying Python checker improves this to r(S)=389 exactly. Consequently no positive universal linear lower bound on r(S) is possible even within this subclass of magmas.

## 1. Matching identity

Write c_a(z)=#{x in S: ax=z}. For commutative S, excluding x=b and y=a deletes one vertex of each of the two fibers at z=ab, and none elsewhere. The equality bipartite graph decomposes into disjoint complete bipartite graphs indexed by the output z. A maximum matching in each block has size the smaller of its two fiber sizes. Hence, for a != b,

    r_S(a,b)=sum_{z in S} min(c_a(z),c_b(z))-1.               (1)

This is the original matching definition, not an ordinary row Hamming distance or a restriction x=y.

## 2. A balanced assignment of difference directions

Let A=F_q^4=F_q^2 x F_q^2. Let P be the set of one-dimensional subspaces of A, and let D be the projective rank-one linear forms on A: with coordinates (u,v), these are forms (u,v) -> x dot (s u+t v), for a nonzero x in F_q^2 and a nonzero (s,t) in F_q^2, independently up to scalar. Fix one representative ell for each projective form. Thus |P|=(q+1)(q^2+1) and |D|=(q+1)^2.

Join a direction delta in P to the forms ell in D satisfying ell(delta)=0. For every fixed projective (s,t), either the vector s u+t v is zero, giving all q+1 choices of projective x, or it is nonzero, giving exactly one. For nonzero (u,v), at most one projective (s,t) gives zero: two independent such pairs would force both u and v zero. Thus every direction has between q+1 and 2q+1 neighbors.

There exists a map f:P -> D such that f(delta)(delta)=0 and at most q directions map to any one form. Here is a proof of the capacity condition, with no numerical search assumption. Initially distribute one unit from each direction equally among its neighbors. The action of GL(2,F_q) on the block coordinates and of GL(2,F_q) on both component vectors (with the contragredient action on the dual) preserves annihilation and acts transitively on the projective rank-one forms: these are precisely decomposable products of two projective factors. Thus every form receives the same fractional load, |P|/|D|=(q^2+1)/(q+1)=q-1+2/(q+1)<=q. For any set X of directions its unit mass is entirely received by its neighbor set, so |X|<=q|N(X)|. Replace each form with q distinct identical-neighborhood slots. Hall's marriage theorem gives a matching saturating P, and forgetting the slot gives f. Hall's theorem here can equivalently be proved by the standard augmenting-path argument: if a maximum partial matching leaves a direction unmatched, the reachable left vertices have strictly more elements than the reachable right slots, contrary to Hall's inequality. This proves existence for every q.

Define w_ell=(q-1)*#{delta:f(delta)=ell}. Then w_ell<=q(q-1), and the w_ell sum to q^4-1.

## 3. Multiplication

Use disjoint tagged sets A and B={star} disjoint union (D x F_q); S=A disjoint union B. Define:

* All B x B products equal star.
* For a in A, z in B, az=za=z.
* For a in A, aa=star.
* For distinct a,b in A, let ell=f([a-b]), and set ab=(ell,ell(a)).

The last expression is symmetric because [a-b]=[b-a] and ell(a-b)=0. Hence S is commutative. Every product lies in B; multiplying any two products gives star, proving the medial identity for all four arguments, including mixed or repeated inputs. No associativity, cancellation, idempotency, or self-distributivity is assumed or asserted.

## 4. All row pairs, with the original exclusions

Let b0=|B|=q(q+1)^2+1. For a in A, each B output occurs once from multiplication by its own B input. The diagonal adds one extra star. For each ell, precisely w_ell nonzero differences produce (ell,ell(a)), since each projective direction has q-1 nonzero vectors and x -> a-x is bijective. Thus c_a(star)=2, c_a(ell,t)=1+w_ell when t=ell(a) and 1 otherwise. A outputs never occur.

For distinct a,b in A, equation (1) gives

    r_S(a,b)=b0+sum_{ell(a-b)=0} w_ell.

By Section 2, the sum is at most (2q+1)q(q-1), and the bound is b0+(2q+1)q(q-1)=3q^3+q^2+1.

For distinct z,z' in B, all B inputs produce star, while all A inputs produce z in row z and z' in row z'. Even if one row is the star row, their overlap is exactly b0. Equation (1) gives r=b0-1.

For a in A and z in B other than star, row z has c_z(z)=q^4 and c_z(star)=b0. Their overlap is c_a(z)+c_a(star)<=q(q-1)+3, since q^4>=1+q(q-1) and b0>=2. Thus r<=q(q-1)+2. If z=star, overlap is exactly 2, giving r=1. These exhaust all distinct row pairs.

At q=5, b0=181, n=806 and 3q^3+q^2+1=401, whereas floor((n-1)/2)=402. For q>=5 the strict inequality persists: n-1-2(3q^3+q^2+1)=q^4-5q^3+q-2>=3. The right side in the theorem is O(q^3)=O(n^(3/4)), proving the sublinear conclusion.

## 5. Reproduction and limits

Run `python3 sims/check_medial_agent80.py` from the dossier (Python standard library only). It constructs the 156 projective directions and 36 forms lexicographically, assigns directions by an explicit deterministic augmenting-slot algorithm, checks every annihilation and capacity condition, constructs all 806 x 806 multiplication entries, verifies commutativity and image-square collapse, and checks all distinct row overlaps directly and independently of the bound above. For this assignment the maximal weighted annihilator sum is 208; hence the actual maximum r is 181+208=389. The analytic Hall argument and the all-row proof do not depend on execution of this checker.

Formalization status: analytic proof and explicit finite certificate; an end-to-end Lean proof is not yet asserted. Independent persistent-identity reviews A/B and actual external answer inspection are pending. No change to the verified original-problem count. In particular this negative result does not decide the union-closed sets conjecture or its stronger hypotheses.
