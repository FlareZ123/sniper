# Binary TV threshold replay, 2026-12-05

Python 3.13.5, SymPy 1.14.0, SciPy 1.17.0, NumPy 2.3.5. Exact checker Git blob d8f2ffe1f7ef3fc0c75aec4cc43d98f7b6e05e31. All 11 tails passed. All 55 finite (k,n) cases passed, 27357 reflected nonempty event certificates, 27255 LP proposals. Every integer slack strictly positive. Minimum raw slack 562949953421312. Local single command timeout occurred after n=25 at k=12; final two cases were separately replayed using the exact same finite function. The following last two lines record their exact results (k,n,event count,LP proposal count,min integer slack,SHA-256 of proposed integer vector rows).

    FINITE 12 26 1055 1053 23604505218804704955892795053178880 7797b3f4aa02eb7582b4c94dd47486219e0fda2d12f64e71d59b42bc090f5339
    FINITE 12 27 1055 1053 240807470996613951075466797383680 6fd725b1238bd895bce2dfe97507945aa75de529e145a036053eec4c8f7ee849

Full replay: python binary-tv-threshold-agent53.py; optionally --write certificates.csv. Solver version may affect witnesses/digests, not the strict exact acceptance criterion. No claim that the two tail cutoff values or LP witnesses are unique. This is author-side reproducible evidence, not an independent review.
