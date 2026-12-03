# Ordinary all-size instability of all Suzuki simple groups

Agent 28, 2026-12-03. Candidate new companion to Hooshmand arXiv:2607.08805v1, New problem (a). Independent review and priority pending.

**Theorem.** For every Suzuki simple group G=Sz(q), q=2^(2e+1), e>=1, the ordinary four-subindex all-size property F(G) holds. Consequently, combining the preceding alternating, projective, orthogonal, exceptional and sporadic family theorems, a nonabelian finite simple group has F iff it is not isomorphic to A5, A6, PSL2(7), or PSL3(4). The right-only property R on Suzuki groups is not settled by this argument.

## 1. Facts and notation

Use the [coset-matching bridge](alternating-symmetric-and-coset-matchings-agent10.md), which gives right instability throughout [2(|M|+[L:M]-1),2|L|] for M<=L when the coset graph on the component <L,g>/L has maximal matchings of distinct sizes. Right instability implies ordinary instability. Both ordinary and right instability at a fixed size are inherited from subgroups, because maximal left and right packing cardinalities multiply by the subgroup index. We also use the [noncentral-involution upper-range theorem](noncentral-involution-upper-range-agent28.md): an even group H of size n with a noncentral involution has ordinary instability at k and every larger size up to n/2 if k(k-1)>4(n-2) log(n-1). The previously established cyclic classification gives ordinary instability at all sizes through floor(m/2) for cyclic m>=6, m not 7 or 11.

Standard Suzuki group structure (see [Héthelyi, Horváth and Petényi, The depth of subgroups of Suzuki groups](https://citeseerx.ist.psu.edu/document?doi=55b3194d9aa89456114ac3b259c08511cee30ab6&repid=rep1), Section 2; [Encyclopedia of Mathematics](https://encyclopediaofmath.org/wiki/Suzuki_group); Wilson, The Finite Simple Groups, Section 4.2) supplies a doubly transitive action on q^2+1 points, Borel point stabilizer B=U:T with |U|=q^2, T cyclic of order q-1, and |G|=q^2(q-1)(q^2+1). The Sylow 2-group U is class 2, exponent 4, with elementary abelian center Z of order q containing all involutions. In particular U/Z is elementary abelian of order q. The T-action on U is fixed-point-free outside the identity, and U acts regularly on the other q^2 points. There is a Weyl involution w swapping the two points fixed by T, with w inverting T. The double cosets of B are B and BwB, and B intersect wBw is T.

T acts transitively on Z minus 1 and on (U/Z) minus 1: the first follows directly from the fixed-point-free action and cardinalities. For the second, if a nonidentity t in T fixes uZ, write u^t=uz. Since t-1 is invertible on Z, choose z' in Z with (z')^t=z'z^-1. Then uz' is fixed by t, hence is the identity. Thus each nonzero quotient vector has orbit length q-1. In particular any nontrivial T-invariant subgroup of Z, or any T-invariant subgroup of U containing Z properly, must be the full respective group.

Neither Z:T nor B has a quotient C2. Indeed a homomorphism to C2 kills the odd-order T, and on Z it must vanish because its restriction kills the differences (t-1)Z=Z for any nonidentity t. For B it then factors through U/Z on the remaining kernel, and the same argument applies there.

## 2. Borel lower range, q>=32

For q>=32, the cyclic T gives ordinary instability at all sizes 2 through floor((q-1)/2), at least 15.

For each a=4,...,2 log_2(q), choose a subgroup L of U of order 2^a, contained in Z if 2^a<=q and containing Z if 2^a>=q. These exist since Z and U/Z are elementary abelian. Fix a generator g of T. If L<Z, then J=<L,g>=Z:T. If Z<L<U, then J=B. In either strict case the coset component on J/L is connected, vertex-transitive and of even order [J:L]. It is not complete: the degree of the orbital graph is a suborbit length dividing |L| or twice such a length; a complete graph on an even number of vertices has odd degree [J:L]-1, an odd integer >1, not dividing the power of 2 |L|. It is not bipartite because its unique bipartition would give a surjective homomorphism J->C2. The matching bridge therefore applies.

When L=Z or U, J/L is cyclic of order q-1 and the graph is a cycle of that length, with maximal matching sizes ceil((q-1)/3) and floor((q-1)/2) different (q-1>=31). The same bridge applies. For every a choose M<=L of order 2^floor(a/2), which exists in a finite 2-group. This gives the interval [2(2^floor(a/2)+2^ceil(a/2)-1),2^(a+1)]. At a=4 the start is 14; for all a>=4 it is <=2^a (write a=2b or 2b+1 and use b>=2). These intervals overlap and cover all sizes 14 through 2q^2. The lower cyclic range overlaps the first.

Take any nonidentity t in Z, which is not central in B since T acts nontrivially. With n=|B|=q^2(q-1), k=2q^2, we have k<=n/2 and

    k(k-1)/(4(n-2)) > q > 3 log(q) > log(n-1).

The first inequality follows by multiplication, the second holds at q=8 and increases since 1-3/q>0. Hence the ordinary upper-range theorem supplies every size 2q^2 through floor(|B|/2). This proves F(B) for q>=32, and transfers its full lower range to G.

## 3. Deterministic upper-range construction in G

Let D be a difference basis of the cyclic T, i.e. DD^-1=T. Put

    A = UD union UD^-1 w.

The two rows are disjoint, of total size 2q^2 |D|. The left difference set AA^-1 contains B from the first row, and contains the second double coset from the cross products:

    (UD)(UD^-1 w)^-1 = U D w D U = U T w U = BwB.

Here U is normalized by T and w inverts T. Thus AA^-1=G.

Choose an involution t outside B union w^-1 B w union Bw. Such a t exists: every involution fixes exactly one point, and the total is (q^2+1)(q-1), since there are q-1 in the Sylow 2-group associated with each point. Each of B and w^-1 B w contains q-1 involutions, and involutions in Bw exchange the two selected points, so there are at most |T|=q-1 of them. The union excludes at most 3(q-1). For this t, B union Bw is disjoint from its right t-translate: same-row intersections would require t in B or w^-1 B w, and cross-row intersections require t in Bw (involutivity gives the converse cross case). Thus A intersect At is empty.

The full left difference set forces maximal left packing size 1; the right packing {1,t} has size 2. A is ordinary unstable, and enlarging A within the unused right t-pairs preserves both facts through |G|/2. Therefore F holds throughout [2q^2|D|,|G|/2].

To overlap the lower Borel range it suffices that 4|D|<=q-1. For a cyclic group of order m, take a=ceil(sqrt(m)), b=ceil(m/a), and the residue set {0,...,a-1} union {a,2a,...,ba}. Every x in [0,m-1] is ia-j with 0<=i<=b and 0<=j<a (use i=ceil(x/a)); hence this is a difference basis of size at most 2ceil(sqrt(m)). For m>=127, 8(sqrt(m)+1)<=m (directly at 127, and the gap increases), so the inequality follows. At q=32, m=31, the explicit difference basis {0,1,3,8,12,18} has all 31 residues among its ordered differences and 4*6<=31. Thus the intervals overlap for every q>=32, proving F(G).

This construction is not a right instability seed: it explicitly uses different left and right packing sizes, and does not assume an order-three subgroup.

## 4. The smallest parameter q=8

Here |G|=29120, |B|=448, |T|=7. A cyclic nonsplit torus of order 13 supplies sizes 2..6. Take L of order 4 in Z; its component in Z:T has index 14, even and neither complete nor bipartite by Section 2. The bridge gives [6,8]. For L of orders 16 and 32 containing Z properly, the component is in B and the bridge gives [14,32] and [22,64], respectively. These arguments avoid the equimatchable seven-cycle at L=Z or U.

The exact finite certificate below gives two different maximal right packing sizes in B for each k=9,...,13, and one 42-point set A in B with A intersect At empty and AA^-1=B for an involution t. It extends through size 224. Therefore the established Borel intervals, plus the order-13 subgroup and the L=4 bridge, supply every lower size 2..224 in G (F(B) itself is not asserted).

Section 3 with D={0,1,3} in C7 supplies the upper range 384..14560. An additional 159 exact finite witnesses, one per size k=225,...,383 in G itself, complete the gap. This proves F(Sz(8)).

## 5. Exact computation and reproduction

The self-contained [group enumerator](../sims/sz8.hpp) uses the two published standard 65-point permutation generators in GAP cohomolo testdata/sz8 ([source](https://fossies.org/linux/gap/pkg/cohomolo/testdata/sz8)). Enumeration by right multiplication gives exactly 29120 distinct permutations; the first three images are a collision-free key, checked against all generated permutations, and closure under generators guarantees the entire group. The stabilizer of point 1 has 448 elements. The [witness generator/verifier](../sims/sz8_witness.cpp) uses a fixed mt19937 stream with explicitly specified Fisher-Yates swaps; no random-event assertion is needed. It deterministically outputs A,B1,B2 in every specified row, and checks distinct packing sizes, disjointness of all translates and impossibility of adding each group element. The separate verify mode rechecks all output sets, their cardinalities, group membership, and maximality directly. Its upper mode checks the literal 42-point Borel witness and the involution against all 448 differences.

Run from the sims directory, without -DNDEBUG:

    g++ -std=c++17 -O3 sz8_witness.cpp -o /tmp/sz8_witness
    /tmp/sz8_witness upper
    /tmp/sz8_witness borel 9 13 > /tmp/sz8_borel.cert
    /tmp/sz8_witness search 225 383 > /tmp/sz8_gap.cert
    cat /tmp/sz8_borel.cert /tmp/sz8_gap.cert | /tmp/sz8_witness verify

Local run: PASS upper Borel k=42, t=12; PASS 164 rows (all 5+159 prescribed sizes). The deterministic text stream SHA256 hashes are respectively 667109d1ac41b789a2b391844b4a694dd270f7619430ef688a8b79baf25aeb88 and 9f9529f602a43da752ecfe284c5eaed59a8a37424ef9b0c8c66fa0a4c740c59f. The computational proof concerns only the finite parameter q=8; the larger parameters are wholly analytic.

## 6. Classification scope

The four negative simple groups fail already at size 2 because all their element orders belong to {1,2,3,4,5,7}, as in the earlier family classifications. Every other nonabelian finite simple group either has R by those earlier results (and F by the upper range theorem) or is Suzuki, treated above. The classification is complete for F on finite nonabelian simple groups, conditional on the cited preceding family theorems, not for F on all groups. R on Suzuki and both clauses on general nonsimple groups remain open. No original-solution count increment; independent review and external priority not completed.
