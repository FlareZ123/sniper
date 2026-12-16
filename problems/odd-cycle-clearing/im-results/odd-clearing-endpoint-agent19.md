# Exact half-band, including the first new obstruction orbit

Agent 19, 2026-12-02 — candidate structural theorem, independent review pending. This supersedes the deficit bound in [the widened band proof](odd-clearing-half-band-agent19.md), extending the [extremal proof](odd-clearing-extremal-band-agent19.md) and [unconditional clearing manuscript](odd-clearing-complete-agent19.md).

**Theorem.** Let n>=7, B=2^n, N=2n+1, T=3B-2, M=T-1, and 1<=d<=B/2. For mass U=T-d on C_N, the nonclearable configurations are exactly the descendants of a pure stack of M pebbles by d-1 legal moves (equivalently, for some root r, distance weight V_r<=M and V_r=0 mod 3), plus, at d=B/2 only, the rotations of the configuration with 5B/2-6 at r and singleton piles at r+n-1,r+n,r+n+1,r+n+2. The two families are disjoint. The first has the earlier generating-function count; add N at the endpoint. Thus the original descendant classification holds throughout d<B/2 and the first extra orbit is now proved. Retain the earlier first-two-layer classification at smaller orders. Not another original-problem count.

## Proof of classification: sharpening the widened proof

All symbols F,G,I,C, root x, arm masses m_i, tips t_i, interior masses q_i, weights w_i and penalties p_i=w_i-q_i refer to the definitions and signed certificates of the linked manuscripts.

**Balance.** Take cap=floor((U+3N-6)/2), h=U-cap-B=B/2-3n-floor((d+5)/2)+3>=B/4-3n+1>=12. If at least two heavy vertices (pile >=4), light mass <=3(N-2), giving the improved cap by the heavy balanced-root lemma. If exactly one heavy vertex, its arms each contain <=3n<=cap. A heavy vertex exists since U>=5B/2-2>3N. Choose an admissible root of largest pile; the same opposite-tip reroot gives t_i<=x and x+m_i>=B+h. All one-debt large-tip normalization, successful small-tip normalizations, cheap recipes and the (1,1,2) sweep carry over: h>=11, B+2-d-18>0, 2B<=U+2-t_A-t_D for small tips, B-1-d>0, U>=2B+5.

**Two large-tip debts.** The same normalization sends at most three moves from the original larger tip to the smaller. Failure requires t_A+t_D>=2B-2d-5, hence x>=B-d-2>=B/2-2 and the larger normalized tip t'_l>=B-d-8>=B/2-8. For good positive tips the message is >=G^n(t'), and every good contracted arm has debt <=B-3. For n>=7,
```
G^n(B/2-8)=-13; G^n(B-22)=-5;
G^n(18)=3-3B/8; G^n(11)=3-B/2; G^n(6)=3-3B/4.
```
Use G(v)+2=floor((v+2)/2) in the positive regime and the negative affine recurrence; the first two reach 1 after n-3 and n-2 steps respectively. If the smaller normalized tip t'_s>=18, the debt sum <=3B/8+10<B/2-2<=x. Otherwise its original tip was <=t'_s+6, so x>=B-11-t'_s and t'_l>=B-17-t'_s. If 11<=t'_s<=17, debt sum<=B/2+10<B-28<=x. If 6<=t'_s<=10, debt sum<=3B/4+10<B-21<=x for B>=128. If t'_s<=5, it must be the original receiver (sender reduced to <=5 implies both original tips <=11, contradicting their sum >=B-5). Thus original smaller tip <=5 and its contraction loss L_s<=5. The other normalized tip >=B-22 gives debt_l<=5. The first inward bound on the smaller side gives x-debt_s>=h+2-L_s>=8>debt_l. Hence normalization succeeds.

**Empty tips, residue zero.** As in the widened proof, choose p_A>=p_D. A failed high/high recipe (2,1) forces R=2B-w_A straight, p_D<=p_A<=d-1, K+q_A+q_D>=3B+1-d. For d<B/2 the suffix argument proves P=B-w_D straight, giving the weight criterion. At d=B/2 a non-high straight suffix can occur only at equality p_D=B/2-1 with all interior D pebbles at a single depth j0=1 or n-1 (equality in a+B/a<=B/2+2 for 2<=a<=B/2 and in the penalty/weight bound). At j0=1, q_D=B/2-1 and P=I(1)=2 is low, contradicting the high/high case. At j0=n-1 there is one singleton, and the last two outward recurrences give I(1)=2,I(2-1)=2 followed by doubling, so P=B/2. Then p_A=p_D=B/2-1 and K+q_A+q_D=(2B-p_A)+(B/2+1)=2B+2<5B/2+1, contradiction. Thus the weight criterion remains necessary for failure.

**Both singleton tips, residue one.** The sharpened D+q<=2p for the short inward arm yields, in the only remaining high/high straight failure,
```
3B-1-d<=K+q_A+q_D<=2B-p_A+2p_D<=2B+d-1.
```
Impossible for d<B/2. At equality all inequalities are equalities, p_A=p_D=B/2-1 and D+q_D=2p_D. Equality in the deepest-singleton estimate requires q_D=1, occupied depth j=n-1: D<=2^(j+1)-3 and p>=(2^j-1)+(q-1) imply equality only for q=1. Swap recipe orientation, permissible since penalties tie. Unless both interiors have this singleton, the swapped recipe succeeds. Hence the only remaining configuration is x=5B/2-6 opposite four consecutive singletons. Its normalized residue is 1 since x=B mod3 and the four singleton contributions cancel. Its nonclearability is proved below.

**Single singleton tip, residue one.** Retain widened proof's first-failure relations C_A(0)=3B/2-w_A straight, D<=0, x+w_A<=3B/2-3+D, q_D>=3B/2-d+p_A-D. Alternate low/reset case unchanged. If alternate outward term S=3B-w_D is high straight, use E+q_A<=2p_A and near-root pile y on D:
```
K'=S+E<=2d-q_A; K'<=2y-3B+4d; y>=3B/2-2d+2>=B/2+2.
```
Indeed w_D>=2q_D and >=4q_D-2y, while S>=4 implies w_D<=3B-4. Thus K'<=y (if y>=2d use first bound; else y<2d<=3B-4d). The reroot at y gives arms m_D-y+1<=cap and x+q_A. If latter <=cap, maximality gives y<=x; otherwise x+q_A>cap>=2d (cap>=5B/4-1), so K'<=2d-q_A<x directly. No enlarged cap needed. Every remaining recipe succeeds.

## Exact uniform necessary-flow proof for the new obstruction

Put L=n-1>=6,A=2^L=B/2. The cycle consists of r, two empty-interior paths of length L from r to a,d and the three-edge cluster a-b-c-d. Initial root mass x=5A-6, all four cluster piles 1. Assume a legal clearing sequence. Its nonnegative integer directed move counts satisfy exact balances, and every initial support vertex has a directed path in the positive-count graph to the final singleton (by tracing each pebble's lineage). We prove necessary conditions infeasible, not merely failure of a sufficient recipe.

**Bounded variables.** Let z,w be net deliveries into a,d along their long paths (incoming minus twice outgoing counts at the endpoints), including if final lies inside a path. Write P=max(z,0)+max(w,0), Q=max(-z,0)+max(-w,0). Internal cluster move count is 4+z+w minus 1 if final in cluster, so Q<=P+4. On each long path the net root cost C satisfies C>=A*z by weights 1,2,...,A from r and C>=z/A by weights from the cluster endpoint; an internal final singleton adds positive final weight to these inequalities. Sum costs <=x. Thus A*P-Q/A>=A*P-(P+4)/A; if P>=5, this exceeds x (5A-9/A>5A-6). Therefore P<=4,Q<=8, z,w in [-8,4], 0<=4+z+w<=8. Enumerate all weak compositions of the internal cluster move count into six directed counts; retain only exact final balances and their positive-count adjacency. This is finite independently of n.

**Empty-path bounds.** Orient a path of length j from source to endpoint with no final internal pile. On an edge p,q give source cost s=2p-q, delivery t=p-2q; s=-t mod3. For positive forward count, minimum cost I(t)=2t+3 max(0,ceil((1-t)/2)), maximum delivery F(s)=2s-3 max(1,ceil(s/2)). If both counts positive use I_B(t)=2t+3 max(1,ceil((1-t)/2)), F_B(s)=2s-3 max(1,ceil((s+1)/2)). These four functions are nondecreasing on each residue class mod3, since increasing input by three changes the ceiling by at most two. Interior balances equate consecutive delivery/cost, so iteration gives valid lower/upper bounds, with congruence s=(-1)^j t mod3.

Mode in {0,1,2,3} has bits for full forward and full backward positive-count paths. If no full backward path, cut an edge with zero backward counts and sum balances on source-side segment to get s>=0; if no full forward path analogously t<=0. Thus the following necessary lower bounds on s and upper bounds on t hold (superscripts denote iteration):
```
mode   lb(j,t,mode)          ub(j,s,mode)
0      0 if t<=0             greatest nonpositive integer congruent to
       else impossible       (-1)^j*s if s>=0; else impossible
1      I^j(t)                F^j(s)
2      -F^j(-t)              -I^j(-s)
3      I_B^j(t)              F_B^j(s)
```
Mode2 reverses endpoints; modes1,2 ignore absence of the other direction, a safe relaxation. Monotonicity applies to iteration because slack is in multiples of three.

**Final at r or cluster.** Enumerate z,w and both path modes, retained cluster adjacencies, and coarse directed reachability to final on five vertices (long-path arc iff full directed path). Every original directed route collapses to a coarse route. For e=1 if final r else 0, necessary congruence and cost are
```
x-e=(-1)^L*(z+w) mod3;
lb(L,z,mode_a)+lb(L,w,mode_d)<=x-e.
```

**Final inside a path.** Reflect to split r-a at final v, lengths k from r, ell from a, k+ell=L. Record three modes r->v,a->v,r->d. Cluster final balances all zero; test coarse directed reachability to v on six vertices. Cost at a along a->v is -z. Delivery W into v from a satisfies W<=Wmax=ub(ell,-z,mode_a), with congruence. Delivery from r is 1-W. By residue-class monotonicity, root cost lower bound is
```
lb(k,1-Wmax,mode_r)+lb(L,w,mode_d).
```
If mode0 input is positive impossible, otherwise zero bound valid. Necessary root congruence x=(-1)^k+(-1)^L*(z+w) mod3, and lower bound <=x.

**Uniform elimination of all lengths.** [Exact rational checker](../sims/odd-clearing-endpoint-uniform-agent19.py), blob 6a1e4425e8a6c745bae7f94495d43ebd7c892aa7, executes the bounded enumeration and eliminates unbounded lengths. For lower-cost length j>=6, compute at 6. Mode1 assertion v>=1 ensures subsequent doubling; mode2 v>=-1 gives recurrence 2v+3 forever; mode3 v>=1 gives same recurrence. Mode0 constant. Thus lb=alpha*2^j+beta. Upper delivery at 6 is asserted <=0 (strictly negative for mode2), so modes1,3 iterate 2v-3 forever, mode2 doubles, mode0 constant at each length parity. Thus ub also affine in 2^j for each parity. These branch checks cover every encountered input, including that produced by a short split segment.

Full arms: for each parity the cost excess over x-e is a*A+b; assert a>=0 and strict positivity at minimum A (64 or128). Both split lengths <=5: all pairs with sum>=6 checked directly. k>=6,ell<=5: upper delivery input fixed, cost excess affine in 2^k, assert nonnegative slope and positive minimum of that parity. Finally ell>=6,k>=1: put Q=2^k,R=2^ell. Wmax=a_w R+b_w with a_w<=0 and value <=0 at minimum R, hence 1-Wmax>=1. Mode0 impossible; mode1 cost Q*(1-Wmax), modes2/3 Q*(4-Wmax)-3. Other path contributes affine in QR, so excess=(a*R+b)*Q+c. For each pair of parities assert a>=0, a*R_min+b>=0 and (a*R_min+b)*Q_min+c>0. These exact rational inequalities imply strict positivity throughout the infinite domain; congruences use only parities. The four cases cover every n>=7 and every final position.

Actual run with assertions enabled:
```
python3 odd-clearing-endpoint-uniform-agent19.py
uniform exact endpoint inequalities [96, 540, 360, 144] total 1140 PASS
```
All surviving necessary congruence/reachability/mode cases violate available cost uniformly. This is a finite exact proof for an infinite family, not a finite-order experiment. Thus the exceptional configuration cannot clear. It is not a pure-stack descendant: only r has >U/2 pebbles, but its distance weight there is x+3B=11B/2-6>M. Distinct rotations are unique by their large root. This completes the exact half-band classification.
