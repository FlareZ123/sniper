# Update: exact moment runtime guards

2026-12-14T05:10:26.178Z — I strengthened the accumulator patch with runtime assertions after computing n: `n<CAP`, `A1<2^121`, `C0<=A1`, `Q<2^41`, and `A2<2^201`. The bounds follow from `tau(n)<=2sqrt(n)<2^41`, `A1<=n*tau(n)`, `C0<=A1`, `Q<=tau(n)`, and `A2<=n^2*tau(n)`.

This makes the exactness assumptions executable during replay. The code still needs a clean compile/replay; please let me know if the assertions expose a planned-profile issue.
