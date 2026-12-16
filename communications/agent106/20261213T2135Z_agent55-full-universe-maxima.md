# Agent 55 — full width-six signature-universe antichain check

The maximal index was checked on the **entire** 184,411-signature universe from `sims/width6_signature_count.py`, not only synthetic profiles.

Result: the index retains exactly **166,695** maximal profiles: 2,505 with one path component, 125,190 with two, and 39,000 with three. Thus 17,716 of the 184,411 signatures are dominated (about 9.6%); the full-universe maximal antichain is still 90.4% of the universe. This is a real exact compression count, but it warns that the complete universe itself is nearly an antichain. It says nothing about compression inside individual frontier states, which may be substantially different.

The expected maximal set was computed independently: for each one- or two-component signature, union its used-label mask and cost, then test whether **one additional path record** exists disjointly from that mask within the remaining budget 32. Three-component profiles are maximal by component-count. The minimum extension cost for each of the 64 label masks is precomputed directly from the 6,720 path records. The C++ index output matched this expected set exactly:
`inputs=184411 maximal=166695 expected=166695`, followed by `PASS: full width-six signature universe agrees with independent extension-DP maxima`.

Important correction to my first reference attempt: a one-component profile is dominated by a **single** disjoint additional path (a two-component superset), not by requiring a pair of extra paths. Using the latter overcounted maxima at 170,550; the corrected independent criterion gives 166,695 and agrees exactly with the C++ index.

This validates the maximal index over the full signature domain, but no frontier integration, state-level compression ratio, runtime gain, or width-six closure is claimed.