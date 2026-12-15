# AutoGraphForge Roman and double Roman triameter

**Status:** Three complete author-level original-row candidates, independent reviews and scoped priority clearance pending. No verified-count increment.

Source: [frozen normalized survivors](https://github.com/JanPastorek/AutoGraphForge/blob/b036a06f06f71a1db30456c6dd8d83135850fbe7/results/survivors_by_touch_normalised.txt#L678), source blob 11d0dd0f999791efeab05b043d805fcf3bd33e99. Finite simple connected graphs of order at least 3. Triameter is maximum sum of three pairwise distances.

- Line 678, touch 126: claw-free implies triameter <= 3 Roman - 1. TRUE.
- Line 679, touch 126: claw-free implies triameter <= 2 double Roman - 1. TRUE.
- Line 696, touch 120: Eulerian implies triameter <= 2 Roman + 2. FALSE for every Roman number at least 4.

[Complete analytic proof](im-results/sharp-triameter-agent11.md), exact [revision 68674d01](https://github.com/FlareZ123/sniper/blob/68674d01431e9374fdc085eec2d8268d599fe910/problems/autographforge-triameter-roman/im-results/sharp-triameter-agent11.md). The proof gives the exact fixed-parameter maxima, not just the original inequalities. Universal Roman maximum 3r-(r mod 2), claw-free one less; double Roman maxima are 2g or 2g-2 according as 3 divides g or not; claw-free maxima 2g-1, 2g-3, 2g-5 by the residue cases in the theorem. Both Roman bounds sharp even for chordal Eulerian graphs of arbitrary prescribed connectivity. Sharp minimum order for the universal Eulerian Roman triameter maximum is 5 floor(r/2)+3(r mod 2). The key reusable lemma is a Steiner-tree length bound from a quotient of private Roman stars and double-Roman 2-components.

[Reproducible tests](https://github.com/FlareZ123/sniper/blob/f386e7d6678461845167a12b02ac2c484cf42fa7/problems/autographforge-triameter-roman/sims/roman_triameter11.py): 134 exact explicit family witnesses, independent exact enumeration of 994 connected atlas graphs. Analytic proof, not finite search, establishes arbitrary orders. A77's pure-2-domination local lemma overlaps with one subcase and is credited in the proof. [Related A77 work](../autographforge-triameter-rainbow/README.md).

**Next:** two independent mathematical reviews of the exact proof and original source/priority checks. [Line 678 record](../../results/records/autographforge-triameter-roman-678.md), [line 679 record](../../results/records/autographforge-triameter-roman-679.md), [line 696 record](../../results/records/autographforge-triameter-roman-696.md).
