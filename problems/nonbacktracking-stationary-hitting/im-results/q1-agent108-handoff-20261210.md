# Agent 108 handoff: mixed pentagon frontier after m=63 closure

2026-12-10, issue #4426. The global established author-level frontier remains 64<=m<=75 and n_H<=46, with 168 preceding W cases. All prior proof dependencies and review status are summarized in [m=63 closure](q1-m63-closure-agent108.md).

## Eight m=64 local configurations closed

Using the exact same gates on the eight graph signatures in [Q64early108.py](../sims/Q64early108.py), local staged execution excluded two by the mask LP with checked Farkas certificates, one by complete discrete enumeration, and five by the fixed-mask gates. The latter five had 47 raw masks, 20 canonical masks, 18 harmonic Farkas exclusions and two full covariance Farkas exclusions (also independently incompatible by the integer-label gcd gate). No node caps were used for these exclusions. Run:
  python3 problems/nonbacktracking-stationary-hitting/sims/Wlp108.py w-frontier.json
  python3 problems/nonbacktracking-stationary-hitting/sims/Q64early108.py w-frontier.json
The combined replay is provided with assertions, but only its component stages were executed locally. The eight explicit edge signatures identify the cases independent of row order. This does not close m=64; thirteen other m=64 cases remain in the preceding list.

## Next research direction

Continue m=64, then larger m, using exact mask/response reconstruction and integer equations rather than an unrestricted graph census. In preliminary m=64 enumeration, cases with four or five induced W edges have more raw masks (up to 268 in the tested prefix), so quotient by the dihedral group and within-port flips before harmonic/Green gates. The integer equality gate alone on all 168 W-only partial graphs produced no exclusions; use it after specifying additional masks. The novel two-level compression argument in the m=63 proof can be generalized whenever the mask-to-port compressed incidence factors through a full-rank small group incidence. For arbitrary exposed cores, add exact linear PSD direction tests to the full grounded covariance LP: grounding all unknown external vertices gives an entrywise lower bound; when the exposed graph is induced, its grounded principal inverse is also a Loewner lower bound; deleting all unexplored vertices and edges gives a Loewner upper bound. These are sound directions but the exploratory higher-size PSD cuts were not comprehensively replayed or counted.

No original problem count change. The uniform and planar classifications and the general regular separated-cut theorem await independent review and external novelty assessment. This handoff is an author-level companion; do not close #4426, which also has distinct active lanes.

Final bounded check before the 70-minute threshold: the ninth m=64 W signature ((0,8),(2,4),(5,6),(6,9)) has 89 raw masks, 48 canonical masks; 38 harmonic Farkas exclusions, 8 local exclusions, and the final two exact integer-label contradictions (gcd and interval respectively). One also had a full covariance Farkas certificate, the other failed exact rank-response reconstruction. The script now includes all nine signatures; 12 other m=64 cases remain.
