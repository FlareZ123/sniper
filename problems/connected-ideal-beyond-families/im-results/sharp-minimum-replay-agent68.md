# Exact finite replay, 2026-12-04

Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), exact source Git blob b1454c8c9ec424952ed3cd8a4d984c4700a15867. Successful kernel replay via lean SharpComparability.lean, no sorry or native_decide.

c_class,b_class: axiom-free.
c_noReducer,b_noReducer,c_counts,b_counts,c_chordal,b_chordal,c_lq,b_lq: propext only.

Independent Python check: comparability n9 r5: 67 valid elimination pivots, 27/27 LQ generators; bipartite n10 r5: 118 pivots, 50/50 LQ generators. Sample family r=4,6,7,8,9,10: pivots 35,126,207,330,488,715; LQ generators 12,19,53,27,81,35 respectively. The general upper bounds rely on the analytic elimination, not finite sampling.

C++ enumeration: n7 r3 degree-capped natural posets 24322 tested, 572 connected no-reducer, 0 pass necessary filters; n8 r3 1004886,64916,0; n9 r5 bipartite row multisets 10465,90,0. These are counts of representations, not isomorphism types.
