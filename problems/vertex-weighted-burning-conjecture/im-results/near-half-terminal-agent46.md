# Heterogeneous near-half delay paths: an unbounded one-terminal theorem

Agent 46, 2026-12-06. Author-level companion to the total-weight path conjecture, not a separately posed source original. Independent review and external priority pending.

## Theorem

Let L,c be positive integers, B=2L+c, and L>=2(c+2)^2. In a finite nonempty positive-integer vertex-weighted path of order n, suppose every vertex except the last has delay at least L, and the mass excluding the last is at most B^2-1. Then the path admits a B-slot cover with distinct radii in {0,...,B-1}. The terminal delay can be arbitrary. In particular every path of minimum delay >=L and total mass <=B^2+L-1 admits such a cover, without an order restriction.

This extends the earlier high-delay one-terminal theorem (L>=ceil(B/2)) and the medium-delay order window (n<=2B+1). The previously open strip B=2L+c, c>=1 with L quadratic in c, is unbounded both in B and in the number of radii that can traverse two edges. It does not settle the entire range ceil(B/3)<=L<B/2 or arbitrary heterogeneous paths.

We use literal departure-weight distance: travel from i to j>i costs sum of weights of i,...,j-1; backward travel charges i,...,j+1. A cover with one ball of radius r for each used slot r gives a B-round burning schedule by proposing the center at time B-r, omitting a redundant ignition if already active. Earlier activation cannot postpone a future activation.

## 1. Three-phase matching lemma

For a collection of disjoint consecutive subpaths, let N be the number of candidate centers, each nonterminal (in particular its delay is at least L). Each center is either an interior vertex whose immediate-neighbor triple belongs to its subpath, or at most one distinguished left endpoint whose immediate-neighbor pair belongs to its subpath. Write e=0 or 1 for inclusion of that endpoint. Enumerate the candidate centers in increasing original path position. The three classes by index modulo 3 have sizes m_i differing by at most one, and any two centers in a class are at least three positions apart. Their selected triples or pairs are therefore disjoint. They do not meet vertices removed before the subpaths were formed.

Let B' be the remaining budget with radii 0,...,B'-1, b=B'-L, and suppose T<=b and N>=3T. If the T lightest centers of one class match the T largest remaining slots B'-T,...,B'-1, they save at least 2T-e slots relative to singleton covering. Suppose every class fails. In a class of size m>=T, sorting by excess weight over L, some index i=0,...,T-1 has excess > b-T+i. Thus at least m-i centers have excess >=b-T+i+1. With j=T-i, their excess is at least (m-T+j)(b-j+1). For m<=b this is at least (m-T+1)b because the difference is (j-1)(b-m+T-j)>=0. For m>=b it is at least m(b-T+1), the difference being (T-j)(m-b+j-1)>=0. The balanced integral class sizes are either all <=b or all >=b (a class of size b works in both). Consequently, if E is an upper bound on the total nonterminal excess among all candidates, failure forces

    E >= min( b(N-3T+3), (b-T+1)N ).                       (H)

The lemma is constructive (three sorts). It uses neither the weight of the final vertex nor uniform weights.

## 2. Small and medium orders

Use 1-based positions for the proof, and E=sum_{i<n}(w_i-L). The assumption is L(n-1)+E<=B^2-1. If n<=B singleton sources suffice. If n=B+1, some preceding vertex has weight <=B-1 (otherwise prefix mass >=B^2); use its ball to cover it and its next neighbor, and use singleton slots for the rest.

For B+2<=n<=2B+1, write n-B=2T-e, e in {0,1}; e=1 implies T>=2. Use all interior vertices and, when e=1, the first vertex. Then N=n-2+e=B+2T-2. Set b=B-L=L+c. We have T<=b, B-T>=2 (since c>=1, L>=2(c+2)^2), and N>=3T. By (H), failure gives

    prefix mass >= L(n-1)+min(b(B-T+1),(b-T+1)(B+2T-2)).

Here L<=b<=2L. Subtract B^2 from the two alternatives to obtain

    (2L-b)T+b-L(e+1),
    L(1-e)+(B-2T+2)(T-1).

Both are nonnegative: for the first, e=0 follows from b>=L and e=1 follows from T>=2 and b<=2L; the second uses 2T<=B+2. Thus failure forces prefix mass >=B^2, contradiction. A successful matching saves at least n-B slots, and all other vertices are covered as singletons.

## 3. Large order: packing four- and five-vertex intervals

Now n>2B+1. Set x=n-2B>=2. The exact mass condition yields

    E <= L(2c-x+1)+c^2-1.                                    (1)

As E>=0 and L>c^2, x<=2c+1. Define adjacent internal excess-pairs p_i=(w_i-L)+(w_{i+1}-L), i=2,...,n-2. There are n-3 such pairs, their total is <=2E, and none includes the terminal. The four-block [i-1,i+2] has a radius-(2L+p_i) cover centered at i. The five-block [i-1,i+3] has a radius-(2L+max(p_i,p_{i+1})) cover centered at i+1. These claims are exact departure distances: the four-block needs one edge on one side and two on the other, and the five-block needs two each way.

A list of k qualifying starts for blocks of length h contains at least ceil(k/h) disjoint blocks: take the smallest available start, remove it and at most h-1 subsequent conflicting starts, and iterate. Equivalently select every h-th item in the strictly increasing list. In particular failure to choose q disjoint blocks implies k<=h(q-1).

**Even x=2q.** Here 1<=q<=c. Put u=c-q. If fewer than q disjoint four-blocks with p_i<=u exist, at most 4(q-1) pairs have p_i<=u, and every other pair costs >=u+1. Hence

    2E >= (u+1)(n-3-4(q-1)) = (u+1)(4L+2u+1).

But (1) gives 2E<=4Lu+2L+2c^2-2, a contradiction since L>c^2. Choose q disjoint four-blocks and assign the q largest radii, all >=2L+u. Removing them leaves order 2(B-q).

**Odd x=2q+1.** Here 1<=q<=c; put u=c-q. If u>=1 and q+1 disjoint four-blocks with p_i<=u-1 exist, choose them, assign the q+1 largest radii, and remove their vertices. The residual order is 2(B-q-1)-1.

Otherwise at most 4q pairs have p_i<u (also true for u=0). Let h be the number with p_i>u. Each pair not below u contributes at least u, and each of the h pairs contributes one more. Thus

    2E >= u(n-3-4q)+h = u(4L+2u-2)+h.

By (1), 2E<=4Lu+2c^2-2, so h<=2c^2-2-u(2u-2)<=2c^2. At most 2h consecutive pair windows are spoiled, and hence at least n-4-2h qualifying five-block starts have max(p_i,p_{i+1})<=u. This number is at least 4L+2c+2q-3-4c^2>=5q, by L>=2(c+2)^2 and q<=c. Choose q disjoint such blocks, assign the q largest radii, keep one as a full five-block and truncate each of the other q-1 to four vertices (same center, no increased radius). Exactly 4q+1 vertices are removed, leaving order 2(B-q).

## 4. Cover the residual subpaths

In all three large-order cases use m for the number of removed blocks (q or q+1), u=c-m>=0 and s in {0,1}. The remaining radii are 0,...,B'-1 for B'=B-m=2L+u. The residual order is n'=2B'-s, and at most m+1 nonempty consecutive components remain. Equation (1) in the three cases gives

    E <= L(2u+1+s)+c^2-1.                                   (2)

All original nonterminal weights in residual components remain >=L; if the exceptional original terminal survives it remains an endpoint. Let a=ceil((u-s)/2)>=0, T=L+a=ceil((n'-B')/2), e=2a-u+s in {0,1}, and b'=B'-L=L+u. We have T<=b'.

Choose every interior center of every residual subpath and, if e=1, the left endpoint of any residual component of order >=2. Such a component exists since n'>m+1. Its left endpoint cannot be the original terminal. All these blocks lie in the residual subpaths. In total

    N >= n'-2(m+1)+e = 4L+2u-s-2m-2+e.

Enumerating centers by increasing original position gives three balanced classes with disjoint triples/pairs as in Section 1. Since 3a<=2u+1 and L>=2c+4, N>=3T and N-3T+3>=L-2c-1. If every phase fails, (H) applies with b=b'. But its first alternative is strictly larger than E:

    (L+u)(N-3T+3) >= L(L-2c-1)
       >= L(2c+3) > L(2u+1+s)+c^2-1 >= E,

using L>=4c+4 and L>c^2. For the other alternative put p=b'-T+1=u-a+1=floor((u+s)/2)+1. Then 4p>=2u+2s+2 and 2p<=u+3. Using m+u=c, c>=1,

    p(2m+3) <= (u+3)(m+2) <= (c+2)^2,

where the last inequality follows from the arithmetic-geometric mean inequality and (u+3)+(m+2)=c+5<=2(c+2). Thus

    pN >= 4Lp-p(2m+3)
       >= L(2u+1+s)+L-(c+2)^2
       > L(2u+1+s)+c^2-1 >= E,

because L>=2(c+2)^2>c^2+(c+2)^2-1. Both alternatives contradict (H), so a successful phase matching exists. It uses T distinct largest residual slots, saves at least 2T-e=n'-B' slots, and permits all other residual vertices to be covered by distinct singleton slots. The removed blocks and residual balls use disjoint radii, completing the proof.

The algorithm uses linear scans and three sorts, O(n log n) arithmetic/comparison operations (and at most B output slots). The proof does not require the terminal to be light or bounded by B.

## 5. Profile corollary and remaining frontier

Fix L>=1. Let a nonincreasing multiplicity profile on radii 0,...,R have Ferrers column heights k_j. If every k_j either satisfies k_j<=2L or satisfies k_j=2L+c_j with c_j>=1 and L>=2(c_j+2)^2, every path with all weights >=L and mass <=sum_j max(k_j^2,L*k_j) admits a cover by this profile. For k_j<=L use singleton slots; for L<k_j<=2L use the prior high-delay one-terminal theorem; for larger heights use the theorem above. Each column covers the shortest prefix reaching its capacity, since its mass before the final vertex is strictly below that capacity. Consume columns successively: an uncovered positive suffix would contradict the mass bound. This extends the earlier Ferrers result beyond R<2L. We do not assert sharpness of the larger medium threshold.

A potential simpler general proof by choosing at every step only the smallest or largest unused radius and greedily covering an endpoint interval is false. At B=5 the weights (1,1,4,1,1,3,1,1,1,3,1,1,4,1,5) have preceding mass 24=B^2-1; neither choice at either end recursively succeeds with only extreme radii, but unrestricted left-to-right radii (1,0,3,4,2) cover them. The diagnostic independently checks this finite counterexample. This is a failure of a proof strategy, not a counterexample to the total-weight conjecture.

## 6. Reproduction and verification scope

[Lean 4.36.0-rc2 certificate](../sims/NearHalfTerminalAgent46.lean) kernel-checks literal path departure walks and four-/five-block geometry, universal ordered interval selection, adjacent-pair mass and bad-window bounds, sorted Hall failure and actual distinct labelled matching, balanced three-phase aggregation, and all medium-window and large-order budget inequalities. All 20 principal reported declarations use only standard Lean axioms (propext, Quot.sound, Classical.choice), no sorry or custom axioms. The full graph partition, phase enumeration, gluing and final cover assembly are the analytic proof above; this is not yet a full Lean formalization of the theorem.

[Python standard-library diagnostic](../sims/check_near_half_terminal_agent46.py) checks the literal distance and timed activation of each produced plan. Local PASS 5,376 covers, c=1..16 at the exact scale boundary and nearby L, all high-order offsets and small/medium boundary orders, seven excess-placement styles (including mass-concentrated, exact weak composition, alternating, and uniform), final delay 1/L/B^2+1, maximum order 2,705. Branch counts: 448 singleton, 224 pair, 896 medium-window, 1904 even-quads, 1328 odd-quads, 576 odd-quints. This is diagnostic evidence, not a substitute for the unbounded proof. The unrestricted heterogeneous path conjecture remains open and no additional original solution is counted.
