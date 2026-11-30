# Unrestricted cycle blocks in the four-edge Wormald theorem

**Status:** candidate partial theorem, exact finite-state universality certificate; independent mathematical review and novelty assessment pending.

## Theorem
Let G be a connected simple cubic graph with |V(G)| divisible by four. Suppose every connected component after deletion of all bridges is either of order at most seven or is a simple cycle (of arbitrary length). Then G admits an edge decomposition into two isomorphic spanning linear forests, every path of length at most four.

This strengthens the [small-block theorem](four-edge-small-block-theorem.md). The graph order, cycle lengths and bridge-tree shape are unrestricted.

## Families
Use the same profile semantics, gluing lemma and 16 families from that theorem, but discard profiles of open order 5 from every family. A profile of order 5 cannot be used as a child in an admissible transition: the bridge adds at least one vertex to its path. It also cannot occur in a closing pair. Hence the earlier finite block checks imply all required closures for the trimmed families, and the original terminal and closing checks imply their trimmed versions. Denote the trimmed families by F_i and their order residues by r_i.

## Arbitrary cycle transitions
A rooted cycle has a unique parent port v0; its other vertices v1,...,vk each have one child attached by a bridge (k>=2). Read the word i1,...,ik of their child-family indices in cycle order. For each vertex choose any child profile (p,e) in its family and orient its bridge red or blue, swapping the child's colors for blue. It suffices to show that the realizable output profiles contain one entire F_j of residue (1+sum_t(1+r_it)) mod 4.

The finite nondeterministic machine uses states (a,c,f,l,d), where a is the first cycle-edge color, c is the current incoming cycle-edge color (red=0, blue=1), f is the weight of the first ended monochromatic run (0 until the first switch), l is the current run's weight, and d is the signed difference in already closed components excluding the held first run. The first run includes v0; the current run counts only processed vertices and attached open child paths. Initialize with (a,a,0,1,0), both choices of a. Restrict each coordinate of d to [-3,3], current weight l<=4, and ended run weight <=5. These restrictions only discard possible valid colorings; proving universality with them is sufficient.

Write sigma(c)=1-2c and E_j for the unit vector at order j in {2,3,4,5}.

At a nonroot vertex:
- Continue the incoming color c along the outgoing cycle edge. Its child bridge must have the other color. Require l+1<=4. The new state is (a,c,f,l+1,d+sigma(1-c)(e+E_(p+1))).
- Switch the outgoing edge to color 1-c. The child bridge can have either color s. The old run closes at weight t=l+1+p*[s=c], and the new run starts at weight u=1+p*[s!=c]. Require t<=5,u<=4. If f=0, store t as the first run and add sigma(s)e to d. Otherwise keep f and add sigma(s)e+sigma(c)E_t. In both cases set c:=1-c,l:=u.

A same-color vertex has one closed opposite-color component containing its child path, of order p+1. A switching vertex belongs to both runs and adds the child path to the run matching the bridge. Thus each listed transition realizes exactly its encoded partial coloring, and all previously closed components obey the order bound.

Finish at v0, which has no child and must have red degree 0 or 1 and blue degree 1 or 2:
- Reject f=0, since the entire cycle is monochromatic.
- If a=c=0 reject (red degree two).
- If a=c=1, the first and last blue runs join at the root, which is already counted once. Require f+l<=5, output (1,d-E_(f+l)).
- If a!=c, the last run reaches v0 with weight l+1<=5. The red run at v0 is open, the blue run is closed. Output (p,d-E_q), with (p,q)=(f,l+1) for a=0 and (l+1,f) for a=1.

Each accepting path gives a genuine colored cycle with attached child forests: no monochromatic cycle, no degree violation, and every monochromatic component order at most five. Distinct paths may realize distinct profiles, which is exactly the family-realizability quantifier.

## Finite universality certificate
[export.py](../im-results/block4-certificate/cycles/export.py) constructs the reachable finite state graph with the above transitions using the 16 trimmed families. There are 4,134 states. A set B of states represents all currently attainable partial profiles. The transition on input i is T_i(B)=union_{s in B} T_i(s). Its output set is all non-rejected finished profiles. Acceptance is monotone under inclusion: if B yields a whole family of the required residue then every superset does.

[check.cpp](../im-results/block4-certificate/cycles/check.cpp) performs an exact subset-antichain search. A search node is (h,r,B), with h=min(number of processed vertices,2), r=1+sum(1+r_i) mod4. The start has h=0,r=1,B equal to the two initial states. In each (h,r) group retain only inclusion-minimal encountered state sets. For each retained node and each i, compute successor (min(h+1,2),(r+1+r_i) mod4,T_i(B)), check acceptance if the successor h=2, and insert it unless a subset already exists. Delete supersets on insertion. The queue includes every newly retained node; if a queued node is superseded it can be skipped. Soundness follows from monotonicity T_i(B) subset T_i(C) for B subset C and monotone acceptance. At exhaustion, each possible input word has a retained subset by induction on word length: each retained state's successors have retained subsets, and deletion chains preserve inclusion. Every retained node with h=2 was checked on insertion. All words of length >=2 therefore yield an entire correct-residue family.

The checker exhausts the queue, processing 11,777 live nodes (12,236 inserted in total), with final h=2 antichains of sizes 5,635 and 6,126 for residues 1 and 3. There is no failing word. This is an infinite-length proof via a finite transition invariant, not bounded cycle-size enumeration.

To reproduce, from the block4-certificate directory:
```sh
python3 cycles/export.py > cycle.in
g++ -O3 -march=native -std=c++17 cycles/check.cpp -o cyclecheck
./cyclecheck < cycle.in
```
Expected final line: `CLOSED 11777 nodes 12236 anti 5635 6126`. No external libraries, floating-point arithmetic, randomized decisions, or solver assumptions.

## Graph induction
Use the original small-block proof on the rooted bridge tree with the trimmed families. Small blocks satisfy finite local closure; arbitrary cycle blocks satisfy the universality result. The original complementary terminal-family closing proof still applies. If the graph has no bridges, it falls into the original small-block case: a simple cubic graph cannot itself be a simple cycle. This proves the stated extension.

The general connected Wormald problem and full four-edge linear-arboricity question are not settled. Larger noncycle bridgeless blocks are the remaining obstruction to this particular induction.
