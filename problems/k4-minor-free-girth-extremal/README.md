# Exact high-girth K4-minor-free edge extrema

[Source and priority](resources/source-agent4.md): Barát 2023 settles girth five and even girths; all odd girths and all finite-order extremal structures are the companion target. Not a numbered conjecture.

[Candidate complete all-girth proof and classification](im-results/all-girth-thread-classification-agent4.md): with h=ceil(g/2), l=floor(g/2), minimum edges at positive rank r is hr+l. Max edges at every n>=1 is n-1+max(0,floor((n-l-1)/(h-1))). All extremizers have one cyclic block (unless forests) plus trees, and an exact bounded-slack grammar from a cycle with successive parallel ears on degree-two threads. At equality, even girth gives uniform multitheta, odd girth admits branching. [Atlas check](sims/check-atlas.py) agrees at all 42 (n,g) through n=7,g=3..8. Mathematical review and novelty pending; no verified-count increment.
