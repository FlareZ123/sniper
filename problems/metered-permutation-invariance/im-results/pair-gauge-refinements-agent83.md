# Pair-gauge refinements: exact group bounds, hidden-tail hulls and extremum-normalized Ferrers weights

**Historical supporting work.** The n22 lane was subsequently closed at author level by the [larger disk-backed raw-rate certificate and exact all-length gate](n22-count-growth-agent83.md). The following smaller overlapping bounds and then-pending configurations are retained as historical evidence, not the current frontier.

Agent83, #4208, n=22 adjacent 10→11 lane. Companion to [pair-order FIFO potentials](pair-order-fifo-agent83.md). **Author-level reusable theorems and partial exact numerical bounds, not a closure of n22.** Independent review and priority pending.

## 1. Completed mask/group bounds

The exact [mask/group native implementation at 07c49aa](https://github.com/FlareZ123/sniper/blob/07c49aadf5a9f07b55e87116b7975eb360c3aedc/problems/metered-permutation-invariance/sims/weighted_groups_agent83.cpp), [CI 49430652821](https://github.com/FlareZ123/sniper/actions/runs/49430652821), passed all jobs. The mixed-sign literal oracle enumerates 2,134 queues over three cases including partial layers, dense and saturated tails, and no hidden tail. It compares every compressed row to the minimum of the explicitly rounded literal rows, and separately checks rational arithmetic against exact powers.

| meter | visible groups | ramp amplitude / pair bonus | full states | h65 signed growth bound |
|---|---|---|---:|---|
| 10 | 1,1,1,1,1,2,4 | 30 / 3 | 159,614,166 | lower 510558111/24455171 |
| 10 | 1,1,1,1,1,1,2,3 | 24 / 0 | 287,401,701 | lower 556979451/26586412 |
| 11 | 1,1,1,1,1,2,3 | 0 / 0 | 221,782,001 | upper 239167929/11319213 |
| 11 | 1,1,1,1,1,2,4 | 12 / 0 | 529,122,672 | upper 368903157/17478621 |

The best permanent rates are approximately **20.9497788193** and **21.1059646525**. They overlap; no m=24..65 strict count comparison follows from the best available finite envelope at each m. These four particular configurations are retired as direct full n22 certificates, not as counterexamples. A separate [particle diagnostic](https://github.com/FlareZ123/sniper/blob/07c49aadf5a9f07b55e87116b7975eb360c3aedc/problems/metered-permutation-invariance/sims/particle_hazard_agent83.cpp) estimates hazards near 0.81 and 0.982, solely to guide separator choice; it is not evidence for the required rigorous comparison.

The [improved group solver](https://github.com/FlareZ123/sniper/blob/116a647a6e94472693fecfd392551da0bea4c6a4/problems/metered-permutation-invariance/sims/weighted_groups_agent83.cpp) uses one-round fixed-point coefficients: keep incoming weighted values at scale 2^30 throughout the redirected row, then perform the directed outgoing multiplication and final floor at scale 2^60. Its oracle passed at [CI 49431347076](https://github.com/FlareZ123/sniper/actions/runs/49431347076); its larger n22 certificates are still pending at this checkpoint. The exact numerical transcript of the four completed runs is at the end of this note.

## 2. Hidden-tail occupancy-gauge coefficient hull

The exact-cancellation characterization permits an arbitrary occupied-set gauge. In particular take a positive integer function K(H) on subsets H of the G physical tail sites, and multiply the visible pair factor by K(H)/Kscale. There is still just one projected scalar per mask/group state. Tail-tail pair weights are set to zero, and visible-to-tail weights to zero, so the normalized incoming factor at a hidden park is one; the common outgoing pair exponent for a hidden oldest is handled separately as before.

For a frozen survivor record, put S=its hidden occupied set, h=|S|. Write X for the weighted sum of visible-hole contributions with the last gap truncated at V, L for the last visible successor value (zero if there is no visible hole), and F for the hidden-newest projected score. Let O be the actual predecessor's tail occupied set and r(O) its initial occupied run. Then the exact tail-dependent row, before the visible outgoing pair factor, is
  alpha (X + r(O)L) + gamma F,
where
  alpha = K(S)/K(O),
  gamma = sum_(y notin O) d_y(O) K(S union {y}) / K(O).
Here d_y(O) is the gap to the next vacant tail site, using G at the end. For partial or visible-oldest predecessors, O=S and alpha=1; for a visible-oldest use the corrected visible sum and last value. For a hidden-oldest O=S union {x}, x notin S. These formulas enumerate one common predecessor geometry, not independent park choices. Each compatible S,x is attainable, independently of the visible chronological group order.

Consequently, for each fixed h,r and partial/visible departure, precompute the minimum and maximum gamma and select the correct endpoint for the sign of F. For hidden departure, precompute the convex hull of all feasible coefficient pairs (alpha,gamma) at each h,r. Minimizing the displayed linear form over this hull gives exactly the minimum over feasible tail configurations, and a hull vertex suffices. For fixed-point rigorous arithmetic, precompute four hulls of the directed rational floor/ceiling endpoint pairs, according to the signs of X+rL and F. Every resulting linear form is a lower bound, even for mixed signed scores; the minimum over the hull is the exact minimum of those rounded forms. The ordinary affine tail minimum is recovered when K is constant.

An explicit approximately harmonic choice of K requires no new state coordinates. Fix ell=P/Q in [0,1] and integer Kscale; set K(full)=Kscale. For each proper H in decreasing inclusion order choose
  K(H)=floor(Q sum_(y notin H) d_y(H) K(H union {y}) / (QG-P r(H))).
The denominator is positive and the sum of d_y(H) is G-r(H), hence K(H)<=Kscale; positivity is checked in the actual finite integer construction. Without floors the recurrence would exactly equalize r ell + gamma = G in the partial/visible departure row when L=ell F. With floors, no equality assumption is used; coefficients are calculated from the actual positive integer K. This reduces artificial variation in a model where the visible-last and hidden-newest successor scores are nearly proportional. The proposed native implementation [ci/agent83, d5f3c6c](https://github.com/FlareZ123/sniper/commit/d5f3c6ca4e45b135b2307caf1077793a4b3634a5) hit a C++ name collision before its oracle, corrected at [2c96b06](https://github.com/FlareZ123/sniper/commit/2c96b06b656c8f92732d168b4017c73e22b16043). No numerical conclusion until the corrected run passes.

## 3. Extremum-normalized Ferrers weights

The A118 two-ended Ferrers projection keeps the occupied visible mask, visible chronological slots, and individually selected visible ages, with anonymous ages admissible in nested intervals. This can use a visible-visible pair gauge without adding a single projected coordinate. For nonincreasing nonnegative spatial weights v_y define E(q)=sum_y (relative chronological rank among visible cars of y) v_y. Each selected age is fixed. At anonymous occupied ranks j, the admissible age intervals expand as j increases. After removing the fixed ages, assigning the smallest remaining admissible age greedily gives E_min, and assigning the largest gives E_max: if an extremizing assignment differs at the first anonymous rank, the desired age appears at a later rank, whose wider interval also admits the displaced age. The exchange moves the objective in the required direction because v_y is nonincreasing. Iterate. In particular the canonical largest-age representative is an extremizer.

For the positive signed count use N(P)=E_min(P); for the negative count use N(P)=E_max(P), and lift by W(q)=B^(E(q)-N(P(q))). Then W<=1 on the positive side and W>=1 on the negative side. Uniform initial values +C and -C respectively are therefore valid with no arbitrary loss from a global inverse exponent bound. The empty weight is 1. This normalization is a projected-coordinate similarity, not an additional relaxation.

Freeze a survivor record R with visible mask S and b visible cars. The incoming exponent for parking visible y is b v_y + N(R)-N(P_new), and the hidden incoming exponent is zero. For an oldest visible insertion x the common outgoing correction exponent is N(P_old)-N(R)-sum_(z in S) v_z; for hidden departure it is zero. These factors depend only on the frozen record and the old/new canonical maps. The same exact visible gap redirection and common-tail endpoints apply. Thus the streamed cyclic implementation of A118 can incorporate these gauges directly, storing N per visible spatial pattern (not per full chronological visibility mask).

The proposed [weighted Ferrers source on ci/agent83](https://github.com/FlareZ123/sniper/commit/5c544208b67842776395ef8380bcfafc27f010f3) also checks signed growth before final division rounding. With incoming coefficients rounded directionally at scale S0=2^30, each raw row times its directed outgoing coefficient is an integer numerator for a rigorous lower bound at scale S0^2. For every candidate common-completion row, compare this undivided numerator with the previous chronological predecessor score (restoring the cyclic full-mask coordinate). The minimum positive ratio or maximum negative magnitude ratio across all candidates is a valid one-step signed growth witness, without weakening it by the final integer floor. The next vector is still formed with exact directed floor. The literal oracle independently checks the greedy extrema, mixed-sign common-row minima and exact rational inequalities. The initial 8c4237d build had STL name collisions; 5c54420 corrects them. Numerical and oracle results pending; no claim of n22 closure.

## 4. Exact archived group run transcripts

### Job 152154905730

```text
# config n=22 t=10 V=11 G=11 sgn=1 A=1 D=0 amp=30 pair=3 groups 1 1 1 1 1 2 4 weights 0 0 0 0 0 10 0 10 5 2 0 0 layers 1 12 126 1160 9360 66096 407892 2199576 10388775 43210300 159614166 mapcells 38365502 cellbytes 4
# init_scale 21617454 min 21617454 max 21617454 empty 21617454
h 1 div 16 min 16528990 max 30518554 empty 29723999 rate 264463840/21617454 approx 12.2338106976 sec 1.340937721
h 2 div 22 min 9974628 max 31269607 empty 29626372 rate 236006914/17970368 approx 13.1331152484 sec 1.33593443
h 3 div 23 min 6081192 max 30576645 empty 28146186 rate 170384828/12265285 approx 13.8916321961 sec 1.337968625
h 4 div 22 min 4054004 max 31179942 empty 27849294 rate 107784842/7476754 approx 14.41599416 sec 1.357604401
h 5 div 23 min 2824322 max 30265259 empty 26247000 rate 105263249/6915630 approx 15.2210643137 sec 1.342297272
h 6 div 22 min 2157792 max 30587961 empty 25739088 rate 102729352/6405206 approx 16.0384150018 sec 1.340462888
h 7 div 22 min 1743052 max 30579516 empty 25104414 rate 109909954/6515062 approx 16.870131704 sec 1.336298304
h 8 div 22 min 1485908 max 29908966 empty 24332787 rate 117199214/6667536 approx 17.5775899823 sec 1.351594504
h 9 div 22 min 1334966 max 28355364 empty 23416377 rate 162198256/8882944 approx 18.2595157641 sec 1.343959384
h 10 div 21 min 1322801 max 27735493 empty 23417120 rate 233562042/12316616 approx 18.9631666685 sec 1.337722301
h 11 div 20 min 1446120 max 28305763 empty 24720195 rate 396789140/20260509 approx 19.5843618736 sec 1.358535231
h 12 div 21 min 1505035 max 27663138 empty 24810509 rate 380815596/19185789 approx 19.8488368657 sec 1.334393532
h 13 div 20 min 1638402 max 28460248 empty 26112748 rate 351566940/17555167 approx 20.0264081794 sec 1.335414768
h 14 div 21 min 1689812 max 27992700 empty 26146853 rate 390394935/19349054 approx 20.1764352407 sec 1.339067871
h 15 div 21 min 1732499 max 27560142 empty 26155147 rate 371359254/18293493 approx 20.3000735835 sec 1.358373169
h 16 div 20 min 1850539 max 28515284 empty 27443267 rate 335029500/16430944 approx 20.390155307 sec 1.34055282
h 17 div 21 min 1864398 max 28191963 empty 27392215 rate 325707690/15917072 approx 20.4627892617 sec 1.334421063
h 18 div 21 min 1859276 max 27937873 empty 27306929 rate 304059651/14822577 approx 20.5132785615 sec 1.339460493
h 19 div 21 min 1837337 max 27774934 empty 27186261 rate 180162507/8775559 approx 20.53003199 sec 1.344938332
h 20 div 20 min 1894290 max 29020987 empty 28384196 rate 93132760/4532189 approx 20.549178333 sec 1.335544343
h 21 div 21 min 1855154 max 28885211 empty 28195519 rate 38958234/1894290 approx 20.5661403481 sec 1.371194826
h 22 div 21 min 1819756 max 28774495 empty 27993945 rate 38214876/1855154 approx 20.5993011901 sec 1.335481674
h 23 div 21 min 1789549 max 28674635 empty 27787253 rate 37580529/1819756 approx 20.6514109584 sec 1.345513195
h 24 div 21 min 1764724 max 28575298 empty 27580882 rate 108496227/5246444 approx 20.679955223 sec 1.335533178
h 25 div 21 min 1744953 max 28466114 empty 27379422 rate 189155358/9135079 approx 20.7064829981 sec 1.33866407
h 26 div 21 min 1729859 max 28341256 empty 27186380 rate 186735948/9007398 approx 20.731397458 sec 1.335443423
h 27 div 21 min 1718825 max 28197889 empty 27004116 rate 264617262/12750025 approx 20.7542543642 sec 1.341251518
h 28 div 21 min 1711073 max 28038420 empty 26833730 rate 336526386/16197262 approx 20.7767452302 sec 1.335906964
h 29 div 21 min 1705685 max 27860979 empty 26675097 rate 402281145/19344584 approx 20.7955438587 sec 1.382199636
h 30 div 20 min 1786682 max 29053091 empty 27853189 rate 416293980/20005391 approx 20.8090899098 sec 1.339170847
h 31 div 21 min 1782558 max 28857110 empty 27705719 rate 485440368/23318190 approx 20.8180981457 sec 1.363786921
h 32 div 21 min 1777526 max 28651068 empty 27562706 rate 476154924/22863066 approx 20.8263810287 sec 1.344475428
h 33 div 21 min 1771001 max 28449328 empty 27420064 rate 504215754/24200774 approx 20.8346953697 sec 1.336724521
h 34 div 21 min 1762788 max 28269058 empty 27275505 rate 498125754/23900327 approx 20.8417965997 sec 1.40159093
h 35 div 21 min 1753070 max 28098746 empty 27127848 rate 341250231/16370905 approx 20.844921585 sec 1.338304398
h 36 div 21 min 1742207 max 27937449 empty 26976660 rate 204173865/9793655 approx 20.8475655922 sec 1.420636424
h 37 div 21 min 1730611 max 27783727 empty 26822101 rate 145561773/6981122 approx 20.8507705495 sec 1.338529347
h 38 div 20 min 1804607 max 29017196 empty 27998060 rate 61481460/2948276 approx 20.8533597262 sec 1.348334126
h 39 div 21 min 1792085 max 28863867 empty 27831099 rate 37633785/1804607 approx 20.8542829547 sec 1.33821254
h 40 div 21 min 1779882 max 28708825 empty 27663558 rate 108242001/5190086 approx 20.8555312956 sec 1.336303237
h 41 div 21 min 1768213 max 28549384 empty 27496684 rate 158774952/7612495 approx 20.857150251 sec 1.338779845
h 42 div 21 min 1757176 max 28385945 empty 27331544 rate 204055362/9782035 approx 20.8602158958 sec 1.343043002
h 43 div 21 min 1746753 max 28219945 empty 27168841 rate 312964008/15000761 approx 20.8632087399 sec 1.336713561
h 44 div 21 min 1736830 max 28052628 empty 27008806 rate 403644297/19345220 approx 20.8653247159 sec 1.336668564
h 45 div 21 min 1727243 max 27885083 empty 26851309 rate 472301382/22634018 approx 20.866881965 sec 1.33751967
h 46 div 20 min 1803717 max 29104195 empty 28030815 rate 467136460/22384567 approx 20.8686842144 sec 1.374942156
h 47 div 21 min 1793870 max 28930662 empty 27869614 rate 481092087/23051946 approx 20.8699121107 sec 1.335695154
h 48 div 21 min 1783974 max 28759368 empty 27709796 rate 483709590/23176029 approx 20.8711160139 sec 1.339278255
h 49 div 21 min 1773981 max 28590703 empty 27550927 rate 503153154/24106531 approx 20.8720679885 sec 1.344396454
h 50 div 21 min 1763873 max 28424691 empty 27392665 rate 508773594/24375300 approx 20.8725059384 sec 1.344190206
h 51 div 21 min 1753664 max 28260881 empty 27234789 rate 496767579/23799478 approx 20.8730451567 sec 1.336737272
h 52 div 21 min 1743391 max 28098532 empty 27077217 rate 286865964/13742742 approx 20.8739976345 sec 1.335648429
h 53 div 21 min 1733100 max 27937032 empty 26919988 rate 484488837/23209625 approx 20.8744793162 sec 1.359183252
h 54 div 21 min 1722842 max 27776064 empty 26763232 rate 423368085/20281007 approx 20.8751017639 sec 1.338070184
h 55 div 20 min 1798290 max 28996296 empty 27937479 rate 102856660/4927172 approx 20.8753946483 sec 1.338185753
h 56 div 21 min 1787702 max 28828175 empty 27774426 rate 263882766/12640795 approx 20.8754881319 sec 1.334327024
h 57 div 21 min 1777228 max 28660578 empty 27612377 rate 366993501/17580006 approx 20.8756186431 sec 1.343685532
h 58 div 21 min 1766866 max 28493628 empty 27451424 rate 449018892/21509022 approx 20.8758395431 sec 1.334083331
h 59 div 21 min 1756605 max 28327478 empty 27291610 rate 454993917/21794968 approx 20.8760993363 sec 1.336029536
h 60 div 21 min 1746431 max 28162288 empty 27132929 rate 446203905/21373546 approx 20.8764565786 sec 1.335468225
h 61 div 21 min 1736331 max 27998191 empty 26975340 rate 486224781/23290207 approx 20.8767908761 sec 1.344186431
h 62 div 21 min 1726291 max 27835262 empty 26818783 rate 477211518/22858209 approx 20.8770301295 sec 1.334700028
h 63 div 20 min 1802117 max 29057171 empty 27996350 rate 447710380/21444995 approx 20.8771501229 sec 1.335962811
h 64 div 21 min 1791675 max 28888474 empty 27833924 rate 514789191/24657947 approx 20.8772121621 sec 1.335097593
h 65 div 21 min 1781281 max 28720844 empty 27672396 rate 510558111/24455171 approx 20.8773069303 sec 1.343030815
```

### Job 152154905739

```text
# config n=22 t=10 V=11 G=11 sgn=1 A=1 D=0 amp=24 pair=0 groups 1 1 1 1 1 1 2 3 weights 0 0 0 0 0 0 8 0 6 3 0 0 layers 1 12 129 1238 10563 79776 531087 3106734 15951213 72015268 287401701 mapcells 118482726 cellbytes 4
# init_scale 23604435 min 23604435 max 23604435 empty 23604435
h 1 div 17 min 16809114 max 31058527 empty 30546915 rate 285754938/23604435 approx 12.1059850829 sec 1.796886506
h 2 div 22 min 10018201 max 31513461 empty 30460810 rate 236960526/18262402 approx 12.9753208806 sec 1.756773748
h 3 div 23 min 6039354 max 30515485 empty 28965873 rate 164417363/12031038 approx 13.6660995502 sec 1.769167653
h 4 div 22 min 4128512 max 30815024 empty 28699843 rate 124686452/8626627 approx 14.4536737244 sec 1.767378754
h 5 div 22 min 2971663 max 31031306 empty 28329538 rate 106602936/6966234 approx 15.302807227 sec 1.757379327
h 6 div 22 min 2273589 max 31152658 empty 27845174 rate 110961378/6883483 approx 16.1199465445 sec 1.768416947
h 7 div 22 min 1843379 max 31162819 empty 27236853 rate 109313512/6498664 approx 16.8209207308 sec 1.781147547
h 8 div 22 min 1579490 max 30825991 empty 26495646 rate 136730000/7793552 approx 17.5439902114 sec 1.764754715
h 9 div 22 min 1426929 max 29495359 empty 25615148 rate 193786890/10595367 approx 18.289776088 sec 1.767627805
h 10 div 21 min 1421269 max 29176481 empty 25764564 rate 242236533/12753523 approx 18.9936955459 sec 1.755411699
h 11 div 21 min 1486461 max 28485455 empty 25957676 rate 398826981/20322183 approx 19.6252036998 sec 1.765299425
h 12 div 21 min 1552451 max 27990502 empty 26133387 rate 426106653/21397354 approx 19.9139881034 sec 1.764441566
h 13 div 20 min 1695731 max 28936227 empty 27605741 rate 375687700/18686355 approx 20.1049214788 sec 1.784070711
h 14 div 21 min 1754927 max 28569135 empty 27751932 rate 355286862/17537549 approx 20.258638308 sec 1.771922855
h 15 div 21 min 1804153 max 28320744 empty 27876299 rate 367325994/18044538 approx 20.3566305771 sec 1.78214563
h 16 div 20 min 1931990 max 29558468 empty 29371870 rate 368954860/18043491 approx 20.4480862379 sec 1.770973792
h 17 div 21 min 1951262 max 29436817 empty 29436817 rate 338250612/16485399 approx 20.5181938272 sec 1.801364132
h 18 div 21 min 1949364 max 29458061 empty 29458061 rate 322794507/15697511 approx 20.5634197039 sec 1.765743014
h 19 div 21 min 1929057 max 29432550 empty 29432550 rate 150168690/7297590 approx 20.577846933 sec 1.770193649
h 20 div 21 min 1896934 max 29363168 empty 29363168 rate 67608261/3282196 approx 20.598483759 sec 1.785496294
h 21 div 21 min 1861464 max 29260795 empty 29260795 rate 39090744/1896934 approx 20.6073295117 sec 1.756378147
h 22 div 21 min 1830939 max 29143308 empty 29143308 rate 38449719/1861464 approx 20.6556339526 sec 1.764374277
h 23 div 21 min 1806403 max 29019334 empty 29019334 rate 37934463/1830939 approx 20.7185837431 sec 1.753049057
h 24 div 21 min 1787792 max 28957112 empty 28895791 rate 108381231/5224085 approx 20.746452441 sec 1.760643688
h 25 div 21 min 1774675 max 28910344 empty 28778200 rate 187183983/9011074 approx 20.7726607283 sec 1.760658961
h 26 div 21 min 1766356 max 28852069 empty 28670845 rate 262512159/12620692 approx 20.8001398814 sec 1.761729118
h 27 div 21 min 1762123 max 28782790 empty 28576618 rate 330848889/15886366 approx 20.8259641632 sec 1.76773074
h 28 div 21 min 1761175 max 28711054 empty 28496791 rate 392263956/18815238 approx 20.8482059063 sec 1.754658125
h 29 div 21 min 1762504 max 28638489 empty 28430869 rate 448177464/21478603 approx 20.8662297078 sec 1.843908907
h 30 div 21 min 1764879 max 28575479 empty 28376554 rate 499856511/23940675 approx 20.8789648162 sec 1.785407123
h 31 div 21 min 1766996 max 28515190 empty 28329941 rate 498698046/23874878 approx 20.8879830088 sec 1.769061093
h 32 div 21 min 1767792 max 28451374 empty 28286210 rate 501602892/24004188 approx 20.8964740653 sec 1.753192686
h 33 div 21 min 1766829 max 28382300 empty 28240637 rate 510018159/24396454 approx 20.905421706 sec 1.760067819
h 34 div 20 min 1852312 max 29724664 empty 29600340 rate 526474240/25176696 approx 20.9111727766 sec 1.757383048
h 35 div 21 min 1847933 max 29656654 empty 29542443 rate 372970416/17833372 approx 20.9141835879 sec 1.764235981
h 36 div 21 min 1842461 max 29588722 empty 29478826 rate 223939779/10705424 approx 20.9183474657 sec 1.76593479
h 37 div 21 min 1836311 max 29518521 empty 29410031 rate 168377979/8047516 approx 20.9229753628 sec 1.753028527
h 38 div 21 min 1829887 max 29445300 empty 29337186 rate 78245538/3739179 approx 20.925860463 sec 1.773151016
h 39 div 21 min 1823561 max 29370978 empty 29261820 rate 51843603/2477427 approx 20.9263897584 sec 1.752597033
h 40 div 21 min 1817636 max 29297748 empty 29185629 rate 134239413/6414432 approx 20.927716281 sec 1.758899683
h 41 div 21 min 1812299 max 29226785 empty 29110187 rate 182562681/8722831 approx 20.929292451 sec 1.764011422
h 42 div 21 min 1807598 max 29158495 empty 29036665 rate 272680779/13027143 approx 20.9317406741 sec 1.753889
h 43 div 21 min 1803440 max 29092266 empty 28965613 rate 363351555/17356755 approx 20.9343022356 sec 1.819650796
h 44 div 21 min 1799646 max 29027464 empty 28896925 rate 433859517/20722825 approx 20.9363113861 sec 1.84650035
h 45 div 21 min 1796020 max 28963442 empty 28830122 rate 492380826/23516139 approx 20.9379960715 sec 1.753363104
h 46 div 21 min 1792409 max 28899590 empty 28764603 rate 504327159/24083703 approx 20.9405986696 sec 1.769748783
h 47 div 21 min 1788724 max 28835341 empty 28699773 rate 520037847/24831396 approx 20.9427551717 sec 1.76826796
h 48 div 21 min 1784916 max 28770126 empty 28635107 rate 516469128/24659619 approx 20.9439216397 sec 1.769279568
h 49 div 21 min 1780960 max 28703465 empty 28570188 rate 536216961/25601965 approx 20.9443673952 sec 1.770410225
h 50 div 21 min 1776862 max 28635326 empty 28504752 rate 528351537/25225719 approx 20.9449545125 sec 1.759759786
h 51 div 21 min 1772651 max 28566184 empty 28438707 rate 548194437/26172614 approx 20.9453452758 sec 1.762821329
h 52 div 21 min 1768374 max 28496751 empty 28372135 rate 521291946/24887516 approx 20.9459210795 sec 1.779411221
h 53 div 21 min 1764083 max 28427681 empty 28305235 rate 313653438/14974079 approx 20.9464260206 sec 1.75650915
h 54 div 20 min 1847813 max 29777334 empty 29650177 rate 156727860/7482135 approx 20.9469436197 sec 1.777835874
h 55 div 21 min 1843398 max 29706597 empty 29580024 rate 117154107/5592851 approx 20.9471174898 sec 1.758265837
h 56 div 21 min 1839043 max 29636891 empty 29510201 rate 243589626/11628751 approx 20.9471873635 sec 1.766146101
h 57 div 21 min 1834735 max 29568115 empty 29440784 rate 349298544/16675034 approx 20.9473962092 sec 1.768839818
h 58 div 21 min 1830457 max 29500056 empty 29371779 rate 436076277/20817390 approx 20.9476921458 sec 1.758832235
h 59 div 21 min 1826198 max 29432422 empty 29303142 rate 437368806/20878475 approx 20.9483118858 sec 1.76547615
h 60 div 21 min 1821947 max 29364900 empty 29234802 rate 488690013/23327735 approx 20.9488839358 sec 1.766497251
h 61 div 21 min 1817698 max 29297221 empty 29166677 rate 498534960/23797239 approx 20.949277351 sec 1.755883077
h 62 div 21 min 1813447 max 29229227 empty 29098687 rate 493418436/23552844 approx 20.9494206305 sec 1.766245259
h 63 div 21 min 1809197 max 29160896 empty 29030774 rate 545899935/26057736 approx 20.9496302749 sec 1.761101647
h 64 div 21 min 1804950 max 29092329 empty 28962914 rate 558314652/26650225 approx 20.9497162594 sec 1.798137752
h 65 div 21 min 1800713 max 29023682 empty 28895112 rate 556979451/26586412 approx 20.9497788193 sec 1.75998716
```

### Job 152154905782

```text
# config n=22 t=11 V=10 G=12 sgn=-1 A=1 D=0 amp=0 pair=0 groups 1 1 1 1 1 2 3 weights 0 0 0 0 0 0 0 0 0 0 0 layers 1 11 107 917 6895 45301 259281 1291767 5617077 21461575 72785951 221782001 mapcells 114011578 cellbytes 4
# init_scale 33554430 min -33554430 max -33554430 empty -33554430
h 1 div 23 min -32095543 max -17506660 empty -32095543 rate 738197489/33554430 approx 22.0000008643 sec 1.792151387
h 2 div 22 min -32029231 max -9549088 empty -32029231 rate 417242078/18965548 approx 22.00000116 sec 1.80351954
h 3 div 22 min -31890577 max -6510742 empty -31890577 rate 245093266/11140602 approx 22.0000019748 sec 1.84841769
h 4 div 21 min -33181387 max -4588523 empty -33181387 rate 250265694/11375712 approx 22.0000026372 sec 1.818257829
h 5 div 22 min -32863863 max -3117265 empty -32863863 rate 117317398/5332608 approx 22.0000041256 sec 1.841156552
h 6 div 22 min -32448916 max -2408796 empty -32448916 rate 69075908/3139813 approx 22.0000070068 sec 1.843699405
h 7 div 22 min -31928367 max -1847472 empty -31928346 rate 95947522/4361249 approx 22.0000100889 sec 1.823901763
h 8 div 21 min -32783855 max -1583547 empty -32783571 rate 50584737/2299305 approx 22.0000117427 sec 1.84125117
h 9 div 22 min -31990167 max -1367609 empty -31988818 rate 72772414/3307835 approx 22.0000133018 sec 1.843053763
h 10 div 21 min -32537827 max -1302485 empty -32532847 rate 44544444/2024746 approx 22.0000158045 sec 1.825642003
h 11 div 22 min -31409020 max -1243281 empty -31395336 rate 30446856/1383947 approx 22.0000158966 sec 1.865097547
h 12 div 21 min -31554506 max -1302485 empty -31520780 rate 36784713/1672031 approx 22.0000185403 sec 1.834509815
h 13 div 21 min -31727080 max -1361146 empty -31674825 rate 28784805/1311632 approx 21.9457934848 sec 1.831966995
h 14 div 21 min -31911598 max -1418277 empty -31838829 rate 29993061/1370705 approx 21.8814850752 sec 1.98968923
h 15 div 21 min -32102569 max -1472430 empty -32005264 rate 31138632/1428241 approx 21.8020852223 sec 2.034087174
h 16 div 22 min -30830699 max -1452511 empty -30708141 rate 50438960/2323883 approx 21.7046038893 sec 1.831523693
h 17 div 21 min -31015211 max -1492630 empty -30863042 rate 49497861/2292680 approx 21.5895201249 sec 1.843315557
h 18 div 21 min -31196315 max -1524423 empty -31014909 rate 106723680/4966880 approx 21.4870663274 sec 1.827557836
h 19 div 21 min -31372419 max -1546594 empty -31164440 rate 149377788/6971969 approx 21.4254808075 sec 1.834966042
h 20 div 21 min -31549860 max -1559279 empty -31313168 rate 212128938/9918506 approx 21.387186538 sec 1.843292176
h 21 div 21 min -31727582 max -1563966 empty -31463424 rate 255807153/11979898 approx 21.3530326385 sec 1.832904522
h 22 div 21 min -31906074 max -1563419 empty -31618371 rate 282463314/13252019 approx 21.3147380788 sec 1.847618795
h 23 div 21 min -32089029 max -1561307 empty -31782094 rate 267845403/12585238 approx 21.2825059804 sec 1.840755913
h 24 div 22 min -30813852 max -1490529 empty -30507023 rate 311722400/14674039 approx 21.2431219516 sec 1.825782518
h 25 div 21 min -31003759 max -1492480 empty -30685311 rate 292191081/13769914 approx 21.2195283863 sec 1.832991216
h 26 div 21 min -31200870 max -1495999 empty -30869820 rate 324480114/15303920 approx 21.2024183346 sec 1.842455499
h 27 div 21 min -31400334 max -1500921 empty -31058918 rate 278840709/13158757 approx 21.1905052278 sec 1.822088529
h 28 div 21 min -31600764 max -1507154 empty -31251417 rate 188621307/8905826 approx 21.1795410106 sec 1.83509169
h 29 div 21 min -31801262 max -1514693 empty -31446491 rate 233670045/11036383 approx 21.1727016904 sec 1.843433084
h 30 div 21 min -32001782 max -1523353 empty -31643574 rate 209318088/9888558 approx 21.1677059486 sec 1.83626854
h 31 div 21 min -32202132 max -1532998 empty -31842067 rate 170827482/8071685 approx 21.1637944246 sec 1.835077235
h 32 div 22 min -30929051 max -1473237 empty -30585067 rate 144291972/6819083 approx 21.1600257689 sec 1.839842811
h 33 div 21 min -31119535 max -1483570 empty -30775976 rate 117547773/5556405 approx 21.1553644848 sec 1.822078162
h 34 div 21 min -31310256 max -1493991 empty -30967214 rate 103675950/4901722 approx 21.1509241038 sec 1.835071696
h 35 div 21 min -31501888 max -1504264 empty -31158730 rate 243454659/11511337 approx 21.1491209926 sec 1.840763422
h 36 div 21 min -31694707 max -1514381 empty -31350673 rate 106479345/5034729 approx 21.148972467 sec 1.820553449
h 37 div 21 min -31888854 max -1524346 empty -31543187 rate 78117942/3693718 approx 21.1488646399 sec 1.832238994
h 38 div 21 min -32084388 max -1534189 empty -31736411 rate 65516703/3098084 approx 21.1474908363 sec 1.844464645
h 39 div 22 min -30814011 max -1473708 empty -30479106 rate 60836754/2877133 approx 21.1449223932 sec 1.823275225
h 40 div 21 min -31003335 max -1482835 empty -30665331 rate 160026720/7569092 approx 21.1421290691 sec 1.830496232
h 41 div 21 min -31193886 max -1491862 empty -30852668 rate 248198538/11740643 approx 21.1401145576 sec 1.838356391
h 42 div 21 min -31385575 max -1500826 empty -31041220 rate 242385654/11466684 approx 21.1382518259 sec 1.822825003
h 43 div 21 min -31578472 max -1509781 empty -31231073 rate 315506310/14926660 approx 21.1371003292 sec 1.908601717
h 44 div 21 min -31772548 max -1518775 empty -31422285 rate 256294311/12126224 approx 21.1355415338 sec 1.849308442
h 45 div 21 min -31967829 max -1527847 empty -31614888 rate 304805739/14422206 approx 21.1344740881 sec 1.824458289
h 46 div 21 min -32164318 max -1537023 empty -31808891 rate 268570449/12708310 approx 21.1334511827 sec 1.852054709
h 47 div 22 min -30891041 max -1476025 empty -30549538 rate 225726028/10681411 approx 21.1326039228 sec 2.201261761
h 48 div 21 min -31080961 max -1484998 empty -30737331 rate 225520806/10672009 approx 21.1319917365 sec 1.842447723
h 49 div 21 min -31272060 max -1494075 empty -30926371 rate 192005583/9086272 approx 21.1313928309 sec 1.820844299
h 50 div 21 min -31464333 max -1503250 empty -31116619 rate 179011959/8471497 approx 21.1310892278 sec 1.836843943
h 51 div 21 min -31657777 max -1512516 empty -31308046 rate 335058990/15856409 approx 21.1308241355 sec 1.840734456
h 52 div 21 min -31852390 max -1521861 empty -31500632 rate 255129966/12073873 approx 21.1307478553 sec 1.825368386
h 53 div 21 min -32048181 max -1531274 empty -31694367 rate 175875147/8323230 approx 21.1306364236 sec 1.83392984
h 54 div 22 min -30779457 max -1470713 empty -30439741 rate 107039988/5065651 approx 21.1305492621 sec 1.848609884
h 55 div 21 min -30968596 max -1479805 empty -30626870 rate 98007210/4638200 approx 21.1304406882 sec 1.820865968
h 56 div 21 min -31158876 max -1488941 empty -30815112 rate 74037201/3503839 approx 21.1303090696 sec 1.870553798
h 57 div 21 min -31350311 max -1498119 empty -31004479 rate 74495841/3525581 approx 21.1300891966 sec 1.835570139
h 58 div 21 min -31542916 max -1507342 empty -31194985 rate 132140484/6253700 approx 21.1299684986 sec 1.847469309
h 59 div 21 min -31736710 max -1516609 empty -31386648 rate 245055594/11597594 approx 21.1298648668 sec 1.822357932
h 60 div 21 min -31931706 max -1525925 empty -31579481 rate 202096776/9564538 approx 21.1298001012 sec 1.832111709
h 61 div 21 min -32127915 max -1535291 empty -31773498 rate 165597222/7837177 approx 21.129702953 sec 1.842302022
h 62 div 22 min -30856011 max -1474497 empty -30515587 rate 259569200/12284615 approx 21.1296161907 sec 1.820325613
h 63 div 21 min -31045636 max -1483543 empty -30703079 rate 216586146/10250402 approx 21.1295270176 sec 1.834652777
h 64 div 21 min -31236433 max -1492646 empty -30891730 rate 247583133/11717443 approx 21.1294505977 sec 1.84363868
h 65 div 21 min -31428407 max -1501806 empty -31081550 rate 239167929/11319213 approx 21.1293778993 sec 1.818841035
```

### Job 152154905796

```text
# config n=22 t=11 V=11 G=11 sgn=-1 A=1 D=0 amp=12 pair=0 groups 1 1 1 1 1 2 4 weights 0 0 0 0 0 4 0 4 2 1 0 0 layers 1 12 126 1160 9360 66096 407892 2199576 10388775 43210300 159614166 529122672 mapcells 142298365 cellbytes 4
# init_scale 27064426 min -29813077 max -27064426 empty -27064426
h 1 div 21 min -31570231 max -15785116 empty -28353209 rate 621572427/27951266 approx 22.2377200017 sec 4.43327818
h 2 div 22 min -31845428 max -9260532 empty -28307069 rate 606315864/27265199 approx 22.2377201061 sec 4.466350077
h 3 div 22 min -32050183 max -6126314 empty -28209400 rate 334291298/15032624 approx 22.2377209727 sec 4.487043962
h 4 div 22 min -32175613 max -4066602 empty -28054384 rate 181074476/8142672 approx 22.2377219665 sec 4.618943794
h 5 div 22 min -32212056 max -2757106 empty -27835709 rate 159337706/7165199 approx 22.2377223577 sec 4.548274713
h 6 div 22 min -32144070 max -2046471 empty -27546541 rate 160418060/7213781 approx 22.2377224925 sec 4.558616152
h 7 div 22 min -31860339 max -1572875 empty -27179521 rate 118730436/5339145 approx 22.2377245795 sec 4.561796152
h 8 div 22 min -31249825 max -1290869 empty -26726709 rate 285333664/12833337 approx 22.2337856475 sec 4.558774655
h 9 div 22 min -30434436 max -1119205 empty -26179454 rate 255594768/11499751 approx 22.2261132437 sec 4.596540293
h 10 div 21 min -30717244 max -1071015 empty -26743844 rate 207808104/9353108 approx 22.218080236 sec 4.579726097
h 11 div 21 min -30618832 max -1077116 empty -27176792 rate 253990086/11436040 approx 22.2096185393 sec 4.619371306
h 12 div 21 min -30343453 max -1135830 empty -27409724 rate 140981736/6351005 approx 22.1983349092 sec 4.581919427
h 13 div 21 min -30165833 max -1195824 empty -27670046 rate 56325801/2546218 approx 22.1213584226 sec 4.591346427
h 14 div 21 min -30132971 max -1255629 empty -27938088 rate 60023124/2721407 approx 22.0559159288 sec 4.587902675
h 15 div 21 min -30160884 max -1312425 empty -28199133 rate 45691170/2080291 approx 21.9638358287 sec 4.591608466
h 16 div 21 min -30269176 max -1363069 empty -28443620 rate 46986954/2152511 approx 21.8289030811 sec 4.60555413
h 17 div 21 min -30363920 max -1404395 empty -28667984 rate 49000686/2261651 approx 21.665891864 sec 4.777936452
h 18 div 21 min -30457840 max -1435602 empty -28872461 rate 100016070/4641564 approx 21.5479243634 sec 4.596188312
h 19 div 21 min -30544672 max -1455413 empty -29058535 rate 189228669/8810645 approx 21.4772776567 sec 4.653337024
h 20 div 21 min -30645216 max -1465090 empty -29229331 rate 293627145/13710279 approx 21.4165696409 sec 4.642265761
h 21 div 21 min -30754129 max -1466733 empty -29388788 rate 290197446/13580658 approx 21.368437818 sec 4.596631172
h 22 div 21 min -30873060 max -1463706 empty -29541315 rate 267562701/12546205 approx 21.3261859662 sec 4.613452401
h 23 div 22 min -29599579 max -1393453 empty -28343609 rate 314131202/14755809 approx 21.2886465256 sec 4.611330516
h 24 div 21 min -29744430 max -1392225 empty -28494210 rate 295295574/13901115 approx 21.242581908 sec 4.647124447
h 25 div 21 min -29897402 max -1392944 empty -28647902 rate 332412297/15664905 approx 21.2201923344 sec 4.650858477
h 26 div 21 min -30054276 max -1395366 empty -28803405 rate 319015326/15049211 approx 21.1981429458 sec 4.617029647
h 27 div 21 min -30214076 max -1399258 empty -28959614 rate 343335615/16206237 approx 21.1854001024 sec 4.611246192
h 28 div 21 min -30375023 max -1404536 empty -29115855 rate 301457247/14234682 approx 21.1776593956 sec 4.6049816
h 29 div 21 min -30536021 max -1410965 empty -29271660 rate 224643531/10613446 approx 21.1659371518 sec 4.624680191
h 30 div 21 min -30695103 max -1418325 empty -29426808 rate 115675350/5468245 approx 21.1540174224 sec 4.718275984
h 31 div 21 min -30852724 max -1426458 empty -29581220 rate 76543446/3619565 approx 21.1471395043 sec 4.659649852
h 32 div 22 min -29598564 max -1369878 empty -28383329 rate 88199012/4172035 approx 21.140525427 sec 4.665063777
h 33 div 21 min -29744939 max -1378335 empty -28529446 rate 54157110/2562576 approx 21.133855152 sec 4.658395622
h 34 div 21 min -29890387 max -1386702 empty -28675063 rate 161818440/7657968 approx 21.1307281514 sec 4.643244778
h 35 div 21 min -30036021 max -1394793 empty -28820409 rate 100702329/4766301 approx 21.1279835243 sec 4.644449295
h 36 div 21 min -30182741 max -1402634 empty -28965805 rate 110696229/5239426 approx 21.1275488956 sec 4.613354327
h 37 div 21 min -30330990 max -1410246 empty -29111517 rate 115163118/5451073 approx 21.1266879016 sec 4.641195873
h 38 div 21 min -30480883 max -1417654 empty -29257757 rate 100269246/4746627 approx 21.1243154349 sec 4.618052827
h 39 div 21 min -30632446 max -1424895 empty -29404657 rate 96385926/4563511 approx 21.1210022283 sec 4.608288489
h 40 div 21 min -30785550 max -1432016 empty -29552300 rate 144265380/6831307 approx 21.1182691687 sec 4.597038994
h 41 div 21 min -30940085 max -1439055 empty -29700725 rate 249737796/11826928 approx 21.116032498 sec 4.612961176
h 42 div 22 min -29682367 max -1380322 empty -28493136 rate 231525580/10965367 approx 21.1142572793 sec 4.629542279
h 43 div 21 min -29832017 max -1387004 empty -28636355 rate 292241439/13841712 approx 21.1130992322 sec 4.696824882
h 44 div 21 min -29982534 max -1393731 empty -28780351 rate 256816287/12164411 approx 21.1121020985 sec 4.629201818
h 45 div 21 min -30133816 max -1400533 empty -28925132 rate 264913110/12548369 approx 21.1113579781 sec 4.660992646
h 46 div 21 min -30285788 max -1407426 empty -29070697 rate 224656845/10641953 approx 21.1104902455 sec 4.669209213
h 47 div 21 min -30438422 max -1414406 empty -29217039 rate 215727477/10219346 approx 21.1097145551 sec 4.6341647
h 48 div 21 min -30591710 max -1421470 empty -29364136 rate 213111150/10095742 approx 21.1090130869 sec 4.640477391
h 49 div 21 min -30745660 max -1428611 empty -29511969 rate 192410358/9115266 approx 21.1085839952 sec 4.614702405
h 50 div 21 min -30900288 max -1435818 empty -29660527 rate 327139911/15498276 approx 21.1081484805 sec 4.655856787
h 51 div 22 min -29643995 max -1377489 empty -28454812 rate 303665824/14386395 approx 21.1078469624 sec 4.619690074
h 52 div 21 min -29792947 max -1384472 empty -28597988 rate 180349260/8544276 approx 21.1076116923 sec 4.603442227
h 53 div 21 min -29942610 max -1391493 empty -28741856 rate 169382997/8024808 approx 21.107420514 sec 4.608495434
h 54 div 21 min -30093002 max -1398546 empty -28886419 rate 105914571/5017906 approx 21.107324649 sec 4.615961394
h 55 div 21 min -30244143 max -1405624 empty -29031685 rate 91953960/4356528 approx 21.1071660735 sec 4.610887838
h 56 div 21 min -30396047 max -1412726 empty -29177661 rate 65986893/3126310 approx 21.1069577233 sec 4.689962629
h 57 div 21 min -30548736 max -1419850 empty -29324355 rate 196452858/9307612 approx 21.1066875156 sec 4.631715716
h 58 div 21 min -30702225 max -1426998 empty -29471775 rate 178146381/8440328 approx 21.1065708584 sec 4.63959855
h 59 div 21 min -30856526 max -1434172 empty -29619932 rate 278789238/13208713 approx 21.1064649523 sec 4.682868868
h 60 div 22 min -29602023 max -1375857 empty -28415703 rate 210354958/9966406 approx 21.1064006423 sec 4.660910012
h 61 div 21 min -29750869 max -1382763 empty -28558552 rate 155329209/7359377 approx 21.1062986717 sec 4.648779259
h 62 div 21 min -29900489 max -1389701 empty -28702124 rate 230082552/10901183 approx 21.1062003087 sec 4.609137091
h 63 div 21 min -30050878 max -1396673 empty -28846423 rate 194363127/9208858 approx 21.106105339 sec 4.658435398
h 64 div 21 min -30202029 max -1403682 empty -28991453 rate 228677673/10834701 approx 21.1060437201 sec 4.606453131
h 65 div 21 min -30353936 max -1410729 empty -29137215 rate 368903157/17478621 approx 21.1059646525 sec 4.612308257
```
