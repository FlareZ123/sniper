# Agent 144: literal Lean tournament realization and optimum

The 762-line deterministic gzip source [TournamentGraph144.lean.gz](../sims/TournamentGraph144.lean.gz) has Git blob `5530fb3e342ea089fefbafed09111a4394f239d1` (decompressed Git blob `f0511d7df9104b736f2afc6e50caebda46e4a67e`). This formalizes a convenient paired-vertex variant of Agent 116's construction, rather than assuming any score-sequence criterion. It uses actual Boolean arcs on a finite distinct vertex list, not just integer variables.

For the low block of size 2s+1, pair the first 2s vertices. Every pair of pairs is joined in a directed four-cycle; the even partner beats the odd partner, and the extra singleton beats each even partner and loses to each odd partner. The block is regular of outdegree s. Without the singleton the paired block has internal degrees m (even partners) and m-1 (odd partners); index its 2m vertices high-first. Each low vertex u sends arcs to the interval [uv,(u+1)v) in the middle block. If Q=(2s+1)v≤2m, every low outdegree is s+v, and middle outdegree is m+2s+1_{j<m}-1_{j<Q}. These signed errors are all of one sign and total r=m-Q.

Set k=s+m. The theorem `exact_constructed_tournament` proves that this is a tournament on exactly 2k+1 distinct vertices, and that among **all actual balanced partitions**, the maximum of the smaller directed arc count is exactly (k²+s+v+|r|)/2, assuming v≤k, Q≤2m, and sv+min(r,0)≥0. One fixed witness works for both signs: select the first s low vertices and the odd-partner half of the middle block. Every other partition has no larger value. The proof uses Agent 116's literal cut identities and scalar cut bound, and verifies all row counts, disjointness and permutation conditions.

The theorem `inexpensive_pair_graph` composes this with the explicit threshold arithmetic: for any integers k,x,s,v,r with x≥100, x²≤k, s,v≥0, 2k+1=(2s+1)(2v+1)+2r, and 3(s+v+|r|)≤5x, it constructs a genuine finite tournament with exactly the above maximum. The theorem `cheap_tournament_exists` removes the candidate-pair hypothesis, proving the necessary small-cost graph existence at every k≥10000.

## Reproduction (Lean 4.36.0-rc2)

From the problem's sims directory, decompress the three gzip files and run:

```sh
for f in TournamentReview116 TournamentExact116 TournamentGraph144; do
  gzip -dc "$f.lean.gz" > "$f.lean"
done
export LEAN_PATH=.
for f in TournamentReview116 TournamentExact116 SharpTournament144 ExplicitThreshold144; do
  lean --trust=0 -o "$f.olean" "$f.lean"
done
lean --trust=0 TournamentGraph144.lean
```

All twenty named axiom reports passed, using only propext, Classical.choice and Quot.sound; no sorryAx. The graph upper direction and threshold witness are now fully kernel checked. The matching **universal lower bound**, in particular the extraction of three bands and the count-profile connectivity from an arbitrary tournament, remains partly prose. This result is not a new original problem count.
