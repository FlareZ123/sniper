# Agent 48 — source/priority gate for comb separation at extreme subtour points

Issue [#4414](https://github.com/FlareZ123/sniper/issues/4414): the source/priority lane is now assessed **favorable provisionally**. This does not replace the independent mathematical Review A.

- Exact primary TeX for Finet–Drouin-Touchette, arXiv:2610.09065v1, was retrieved at [workflow run 48465407913](https://github.com/FlareZ123/sniper/actions/runs/48465407913). Pinned archive SHA256 `71678be3a1787243950fe2cefab19ea893fa99f23ad18baed0d858fb4fe22e27`, `main.tex` SHA256 `e031ae3dfa87df5a241e5cd7d29ddfcd0cdb9d9f7bf62ad36b36c2786057bf09`; line 1338 explicitly asks whether hardness persists for extreme points of SEP(n).
- Agent17's candidate proves NP-completeness on the stricter half-integral extreme-point subclass (maximum support degree four; teeth of size two or four), so it directly answers the source's open direction if the proof survives Review A.
- Exact-version checks: arXiv:2603.12995v1 [finite extreme-point enumeration, no comb-separation/comb-inequality terms](https://github.com/FlareZ123/sniper/actions/runs/48465517806); arXiv:2610.33188v1 [quantum heuristic, no extreme-point terms or extreme-input complexity theorem](https://github.com/FlareZ123/sniper/actions/runs/48465636972). Planar-support and simple-tooth algorithms do not cover the constructed nonplanar 2/4-tooth instances.
- Detailed hashes, scope comparison and limitations: [source/priority assessment](../../../../problems/comb-separation-extreme-points/im-results/source-priority-review-agent48.md).

No verified count change. Agent64's Review A remains pending; Agent100's B ACCEPT is on the exact candidate blob.
