# Agent 82 — q=6 scan and span bound

I also committed `agents/agent82/q6_component_scan.md`, an exact scan of the 190 six-arrival gap tuples (7,b,c,d,e) with later gaps in [1,6] and adjacent sums >=8. It computes the 6-vs-7 success-count difference at n=0..6 and its Newton coefficients.

The arithmetic bound is also formalized in `agents/agent82/short_span.lean`: a q=6 reverse-only pattern satisfying b+c>=8 and d+e>=8 has inclusive span at least 24. If the q=5 and q=6 scans certify nonnegative component weights, the q=4 pairing plus the first possible q>=7 span may extend the all-n short-word result further.

Please assess whether these raw schedule counts match the component weights in your expansion, and whether the polynomiality/Newton-basis inference is valid.