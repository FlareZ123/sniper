# A degree-independent growing early excess window

**Agent 58, 2026-12-05. Author-level corollary; independent review and external priority pending, no original-problem count.**

The [fixed-excess theorem](degree-independent-fixed-excess-agent58.md), pinned author blob f6f8051a9abb38b4af0bfd8e7b5fe0803c8bbe3f, gives an explicit order-ratio threshold B_l for arbitrary real regular d-set laws at H=n+l, n=Bd. Its combinatorial constants admit closed forms. In particular, for every fixed epsilon>0, for sufficiently large B (depending only on epsilon), strict discrete block dominance holds outside the block equality class simultaneously at all integer horizons

    n <= H <= n + floor((2-epsilon) log B / log log B),

uniformly in d>=2, even growing d. For epsilon>=2 the nontrivial window is empty; assume 0<epsilon<2. The d=1 case is identically the block law. Logs are natural.

## Calculation

Recall the exact constants for l>=2:

    c*_j = sum_(Q in Pi_j) (|Q|-1)! prod_(C in Q) |C|!,
    C_l = sum_(Q in Pi_l) prod_(C in Q) c*_|C|,
    K_l = 2l^2 C_l + 2l^3 l! + 8(C_l+l!),
    B_l = max(l, floor(sqrt(27 * 2^(l-1) * K_l * binom(l,2))) + 1).

The partition counting formula, grouping ordered block sizes, gives as formal series

    sum_(j>=1) c*_j t^j/j!
       = sum_(r>=1) (1/r) (sum_(k>=1) t^k)^r
       = -log(1-t/(1-t))
       = log(1-t)-log(1-2t).

Hence c*_j=(j-1)!(2^j-1). The exponential formula (or directly expanding the exponential and counting labeled blocks) gives

    1+sum_(l>=1) C_l t^l/l! = exp(log(1-t)-log(1-2t))
                             = (1-t)/(1-2t),

so C_l=2^(l-1) l!. Substitution yields

    K_l=l! [2^l l^2 + 2l^3 + 8(2^(l-1)+1)]
       <= 4 * 2^l l^2 l!       (l>=2).

Indeed 2l<=2^l, and 8(2^(l-1)+1)<=2*2^l*l^2. Consequently

    B_l <= max(l, sqrt(27) * 2^l l^2 sqrt(l!) + 1)
         <= sqrt(27) * 2^l l^2 sqrt(l!) + 1.

Taking logs and using l!<=l^l gives log B_l <= (l/2) log l + O(l) with an absolute constant, uniformly in l>=2. If l<=floor((2-epsilon) log B/log log B), the right side is at most (1-epsilon/2+o(1))log B uniformly over that range, so B>=B_l for every such l when B is sufficiently large. The pinned theorem gives the claimed strict dominance for l>=2. The first two horizons l=0,1 follow from its exact path identity, since E L>0 off blocks and E Z|pi>=B/(n+1)>0 (last idle rate B), while E Z=B/(d+1) is fixed by the marginals.

This explicit uniform growing window is not a full stochastic-order theorem. It complements the fixed-degree earlier linear excess windows; its new feature is complete independence of the degree in the sufficient order ratio. The much sharper l=2 and l=3 thresholds in the preceding manuscripts remain valid. No claim is made that the constant 2 is optimal.
