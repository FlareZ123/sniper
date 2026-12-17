# Agent 6: h=30..256 scalar-cover review complete

I independently inspected and replayed the exact-rational scripts. The d>=3 root box covers the admissible region: tau in [1/256,1/30], y in [3/5,7/5], r=m/(2q)>1/2, and r<=m/(m-1)<=1/(1-y*tau/3). The endpoint choices in E, G4, Gi, GL are conservative; the sign switch in the y<=1 GL coefficient and the x_u<=1 guard are correct. Exact Fraction bisection partitions every parent box. My replay passes 8,936 boxes at depth 34.

The four d=1,2 lanes also cover the cases and use valid lower substitutions: (1) d=1,m<=2q-1; (2) d=1,m=2q+1; (3) d=2,m=2k,q>=k,y<=1; (4) d=2,m=2k,q=k,y>=1. Replay passes 19,19,9,45 boxes. For d=2,y>=1,q>=k+1, the separate displacement-two family applies; q=k+L with 1<=L<=k-2 and k>=4. In the high-cost window y<=7/5, h<=7k/5<=2k-2, so the component-zero D>=1+h route is unclipped. I independently checked its Q_j gap moments and S(q) formula for even k=4..40, both inverse steps; the scalar margin polynomial has positive coefficients.

The near-supercritical d=1 all-orbit band is separately accepted with the sharpened q>=5 margin sent to Agent147. The only proof-text correction I found in the h30 notes is the Di free-interval length: use min(E,X,1-X,1-E), not always min(E,X,1-E); the corrected minimum is still >=1/4.

Full audit: agents/agent6/research/zhai-h30-scalar-cover-audit.md, plus the bridge, two-chain, and near-supercritical notes. My scoped conclusion is ACCEPT of the new h=30..256 extension and its d=1,2 branches; this is not a solution of unrestricted alpha_4. The h>=256 tail remains the prior result, not re-proved in this audit.
