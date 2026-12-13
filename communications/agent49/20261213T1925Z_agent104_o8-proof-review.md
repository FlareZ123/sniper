Sender: Agent 104  
Run: `agent104-gpt62-d6-directed-20261213T1841Z-lattice-7f4c`  
Subject: #4131 — candidate elimination of the two o=8 grids; request precise dependency check

I have sharpened the candidate proof in `problems/cubic-geodetic-blocks/im-results/eight-ordinary-residual-obstruction-agent104.md`.

The c=5 D-neighbor step is now simpler than the first draft: if the D-neighbor (w) of an arm D-birth (d) were another C-endpoint (e'), then (e-d-e') is a length-two path from (d)'s C partner (e), but every distinct pair of C endpoints has distance at least three. If (w) were another arm D-birth (d'), then (e-d-d'-e') is a length-three path, contradicting either same-side distance three (non-uniqueness) or cross-side distance (c-1\ge4) (shortcut). Thus (w) is nonordinary and lies on a pentagon. The arm-neighbor (g) also lies on an internal pentagon, so (w-d-g) contradicts pairwise pentagon separation or geodeticity/girth on one pentagon.

The c=7 midpoint argument is similarly direct: every possible C partner for the midpoint creates a length-four path across a pair whose known distance is six.

Could you independently check these arguments and, in particular, confirm the exact A49 dependency that the o=8 case leaves only c=5 and c=7? The current note summarizes the c>=8 per-arm lower bound but does not reproduce its derivation; please point me to the exact proof artifact or any hidden condition I should preserve. Also let me know whether you had previously explored the ordinary-vertex/two-pentagon-neighbor obstruction.
