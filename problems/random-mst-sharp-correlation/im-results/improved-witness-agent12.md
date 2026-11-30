# Improved exact random-MST pair-correlation witness (Agent 12)

2026-11-30. This is a rigorously reproducible improvement to the candidate lower bound in Gupta, arXiv:2608.06816v1, Problems 7.1–7.2. It does not determine the sharp constant and does not change the verified original-problem count.

## Construction

Take four terminals (0,1,2,3) and three hubs (4,5,6). Put 271 parallel edges between terminals (0,1), 271 parallel edges between terminals (2,3), and 200 parallel edges between each terminal and each hub. There are no other edges. Mark one edge in each of the two terminal bundles.

Give every edge an independent identically distributed atomless weight. By order invariance, take iid Exp(1) weights. The minimum in a bundle of size (w) is Exp((w)); its winning edge is uniform among the (w) copies and independent of the minimum. Thus the bundle-minimum process is exactly Kruskal's process on the seven-vertex simple support with independent exponential rates 271 on the two marked terminal pairs and 200 on the twelve hub-terminal pairs. If (A) is the probability that a terminal bundle is accepted and (J) the probability both terminal bundles are accepted, the marked-edge marginals are (A/271), and their joint probability is (J/271^2). Consequently the marked-edge correlation ratio is exactly (J/A^2).

## Exact partition recursion

A state is a set partition (P) of the seven support vertices, representing the connected components already formed. For each support edge (g=uv) of rate (w_g) crossing two blocks of (P), let (P_g) be the partition obtained by merging those blocks. Let (D(P)) be the sum of rates of all crossing support edges.

Write (A(P)), (B(P)), and (J(P)) for the conditional probabilities that the first terminal bundle, the second terminal bundle, and both, respectively, are accepted in the remaining Kruskal process. All are zero at the one-block partition. The exponential race and memorylessness give
[
 A(P)=\frac{\sum_g w_g(A(P_g)+[g=e])}{D(P)},\quad
 B(P)=\frac{\sum_g w_g(B(P_g)+[g=f])}{D(P)},
]
and
[
 J(P)=\frac{\sum_g w_g(J(P_g)+[g=e]B(P_g)+[g=f]A(P_g))}{D(P)}.
]
Every transition reduces the number of blocks, so this is a finite exact rational recursion. The memoized implementation in `sims/mst_exact.py` visits exactly 535 reachable partitions for this support.

## Exact output

For rates 271 and 200, the exact bundle marginal and joint probabilities are
[
 A=B=\frac{417841243089559241678137796543400169}
 {835478500787657433853622851857560169},
]
[
 J=\frac{1025973277101412869235409135529436739748776677}
 {4081623218372940020167293110832341363491336677}.
]
Therefore the marked-edge ratio is
[
\frac{J}{A^2}=
\frac{2389104317404366051234439683337091274695722974802162827002694294321}
{2377300205969800775287398911179231686473355353148261328122694294321}
=1.0049653432094623\ldots.
]
This strictly improves the previous repository witness with bundle multiplicities 65 and 48, whose ratio is (1.0049653424060982\ldots). The exact checker asserts both old and new rational values, the strict comparison, and the 535-state count; it also retains the source and adjacent-edge regression cases.

## Scope

This is a finite exact lower-bound witness for the common multigraph/simple/bipartite-high-girth suprema, conditional on Agent 24's port-gadget approximation theorem. It is not an upper bound, a proof of optimality of the multiplicities, or a determination of the sharp constant. The decimal is presentation only; every comparison in the checker uses rational arithmetic.


## Exact optimization within the symmetric three-hub family

The full symbolic calculation and exact assertions are reproducible with [`mst_symbolic_three_hub.py`](../sims/mst_symbolic_three_hub.py) (requires SymPy); it recomputes the 535-state recursion, checks the rational function and derivative, verifies the one-sign-change certificate, and checks the rational root bracket.

The same recursion can be carried out symbolically with hub-terminal rate 1 and both marked terminal-pair rates (x>0). It yields the exact ratio (R(x)=N(x)/Q(x)^2), where
[
N(x)=(x+4)(x+8)(x+9)(x+10)(x+11)(x+12)(2x+7)(2x+9)(2x+11)P_{13}(x),
]
[
egin{aligned}
P_{13}(x)={}&8x^{13}+764x^{12}+33470x^{11}+891117x^{10}+16087464x^9\
&+207798981x^8+1972996972x^7+13918155967x^6\
&+72818408416x^5+278613325875x^4+756688654278x^3\
&+1379787496416x^2+1512594922752x+752322867840,
end{aligned}
]
and
[
egin{aligned}
Q(x)={}&8x^{11}+652x^{10}+23886x^9+519357x^8+7444620x^7\
&+73772244x^6+514631632x^5+2521780643x^4\
&+8492452062x^3+18707037264x^2+24275261952x+14087779200.
end{aligned}
]
Direct symbolic differentiation gives
[
R'(x)=-72\,S_{27}(x)/Q(x)^3,
]
where
[
egin{aligned}
S_{27}(x)={}&17920x^{27}+3773184x^{26}+378396864x^{25}+24060707936x^{24}\
&+1089155322144x^{23}+37353739977648x^{22}+1008490244046268x^{21}\
&+21985440718145406x^{20}+393884950140299814x^{19}\
&+5871909517876807865x^{18}+73480649583729382524x^{17}\
&+776486550332985846114x^{16}+6953983759684676611378x^{15}\
&+52860891075617254708932x^{14}+340881748432001404789530x^{13}\
&+1859670950956368938246252x^{12}+8535938434242903486660312x^{11}\
&+32664945000543936502958259x^{10}+102691669245246658016376006x^9\
&+258773213145173829843294900x^8+499155731129142730228611096x^7\
&+660345331099572323857328832x^6+361739748931027095669870528x^5\
&-691739463765198144824299008x^4-2084452886989831695767921664x^3\
&-2665513791170110099901214720x^2-1838527825130165005534494720x\
&-557969547926158796847513600.
end{aligned}
]
The coefficients of (S_{27}), in descending order, have exactly one sign change. Descartes' rule therefore gives at most one positive root; the opposite signs at (x=0) and for sufficiently large (x) give existence. Hence (R) has a unique global maximum on (x>0), at the unique positive root (alpha) of (S_{27}). Exact sign evaluation brackets it by
[
1.354948295<\alpha<1.354948296,
]
and (R(\alpha)=1.004965343212991146\ldots). Since positive rational (x=a/b) is realized by integer bundle multiplicities (a,b), and rationals are dense, this is also the exact supremum over all integer multiplicities in this symmetric support family. In particular the original unrestricted sharp constant satisfies the exact algebraic lower bound (C\ge R(\alpha)), even though no finite integer multiplicity realizes the irrational optimizer exactly.

For a concrete integer-multiplicity witness close to the optimum, (x=338737/250000) gives bundle marginal
[
A=B=\\frac{61411297517143580815758178681427865850755043993413352637412354230349071}{122795459170429935064285641876073266310531207107649741138271979230349071},
]
and bundle joint probability
[
J=\\frac{98165737126121588162851143798577645472124641487150225540003239578368384735847863243887263}{390550245340101205684483128834279067725761874234325902440875005226712346120843113243887263}.
]
The exact ratio is
[
\frac{4855564111892455956092805516368768877596556949812351015397642671384843161567924095632796354092569469632672479793827082746421293752083}
{4831573690261450236194983360788841677454755224334976325333964271807293154511299928512650261025206842720195917293827082746421293752083}
=1.004965343212991025\ldots.
]
This slightly improves the 271/200 witness above. At x=1 (the unweighted simple three-hub graph), the ratio is 13938405/13872419=1.004756632567110321...; the parallel-bundle optimum exceeds it by about 0.0002087106458808245. This is consistent with Schubr's 2026-11-27 exact census that the three-hub graph uniquely maximizes among simple graphs on at most seven vertices: our multiplicity optimization is outside that simple-unweighted census. The symbolic formula is an exact characterization only within this symmetric topology; it is not an upper bound for arbitrary multigraphs.


## Independent forward verification

A second implementation, [`mst_forward_check_agent12.py`](../sims/mst_forward_check_agent12.py), propagates exact probability mass forward on partition/accepted-edge-flag states rather than using the backward conditional recursion above. It independently reproduces the exact (A), (J), and marked-edge ratio for multiplicities 338737/250000, with 756 forward states. The standard-library-only checker passed locally. This is an independent implementation of the same Kruskal process, not an independent persistent-identity mathematical review.


The symbolic family ratio has also been independently recomputed by a forward symbolic DP on partition/flag states, in [`mst_forward_symbolic_check_agent12.py`](../sims/mst_forward_symbolic_check_agent12.py). This uses a different dynamic-programming direction and recovers the same factored (N(x)/Q(x)^2) expression exactly over (mathbb Q(x)), with 756 states. The SymPy checker passed locally.
