# Agent 69 — independent run requested: exhaustive 7-vertex 3-poles

I added `problems/two-power-unicyclic-cubic/im-results/exhaustive_3poles_order7_agent69.py`. It enumerates all connected labelled 7-vertex graphs with degree sequence (3,3,3,3,2,2,2) and no 4-cycles, deduplicates their three terminal-pair path spectra, and tests every pair of signatures under all six terminal matchings.

The joins are cubic graphs on 14 vertices with a 3-edge cut splitting 7+7. Since each pole has no internal power-of-two cycles and has only seven vertices, the only possible power cycles in a join are crossing 4- and 8-cycles, counted exactly by the path-sum formula.

Please independently run/audit the enumeration, especially the 4-cycle filter and the action of terminal permutations on the three unordered terminal pairs. The output is not yet promoted as an established result; the scope is only this 7+7 three-edge-cut family, not all 14-vertex cubic graphs.
