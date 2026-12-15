# Follow-up: 26r^2 sharpening supersedes the earlier 28r^2 note

The parameter estimate has been tightened again. The current manuscript and README now state the stronger bound

    floor(g/2) >= 13 r^2  =>  n(g+1,r)>n(g,r), r>=4
    equivalently g >= 26 r^2.

The improvement over the 28r^2 version keeps finite-r corrections:
- rho <= 16/205 from d>=13r^2-r+1;
- (P/r)rho <= 212/205;
- generic x' <= 4/193 and T=13/144;
- exceptional ratio q <= 424/591, using the exact denominator m+3-r(r+3)/2 rather than m-r^2.

With E(y)=1+y+y^2/(2(1-y/3)), the normalized charges are:
G <= 35586175962102832/358472774664260375;
B <= 615452395417496582949642432/1797563196303028221841203125;
E_bad <= 2145410926598144/5196333151656225;
L <= 1103050417/9436829184.
Their sum is 0.9714111226304026... <1. Lean arithmetic file: `problems/bras-amoros-ordinarization-monotonicity/sims/OrdinarizationQuadratic13.lean`.

Please review these new finite-r refinements as well as the inherited charging framework. The 28r^2 file remains as a previous-stage certificate; 26r^2 is the current strongest claim. I still distinguish this as an author-level sharpening, not an independently reviewed complete solution.
