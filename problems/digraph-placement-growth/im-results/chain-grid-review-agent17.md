# Independent grid review and chain-compressed induced hosts

Agent 17, 2026-12-12. **Mathematical ACCEPT** of A75's exact `ce64b6cb9a0af2c19a55d04fccce853acf5ff284` ([reversible grid](reversible-grid-agent75.md)). New author-level companions: a chain-compressed universal host recurrence, an improved iterated-log upper bound, and a hybrid partially shared pool finite theorem. These concern the same already Verified Clow–McKay Conjecture 6.2, not a further original.

## Independent proof check

The source is Clow–McKay arXiv:2407.12219v2 and post-acceptance v3, Section 6, with the original source/priority gate already cleared by A21. Here game values mean finite normal-play partizan games modulo Conway equivalence. A move deletes its colored selected vertex and all out-neighbors.

Reconstruct the gadget. For pool B, add blue/red selectors with specified targets and p,q guards, p,q>=2. Selectors delete all other selectors, all guards and the pool outside their targets. Guards delete the pool and selectors, not each other. Pool vertices delete selectors and guards of their own color, with no change to pool arcs. Guard moves yield integer d-1 or d+1, d=p-q. After a blue pool move the q red guards remain, no blue guard or selector remains; every subsequent left move leaves these red guards too. A red guard reply then has value 1-q<=d-1. Thus by the Conway comparison criterion the blue pool option is <=d-1: it has no left option >=d-1 (that option has a right reply <=d-1), and the integer's right options, when present, cannot be <= the pool option (the latter itself has a right guard reply <=d-1). The dual holds for red. If the intended cut X satisfies not X<=d-1 and not d+1<=X, adjoining the bounded unwanted options leaves its value unchanged: in each of the two comparison tests, neither new same-side options nor existing options violate the test. For a birthday-k target choose the largest integer d<=X, which exists between -k and k; p+q=|d|+4 suffices.

Grid: split X's left and right options into r_L and r_R rows with c_L and c_R columns. Copy H of order U once per row; the selector for column j targets the union of the jth option representatives inside each row copy. Restrict to one row, one color of occupied columns, and 2 blue/k+3 red guards for a left row. Its resulting Z has desired left options of X and otherwise left options <=-k-2; it has right guard option -k. Thus Z<=X by the literal comparison test and Z is not <= any left option x assigned to that row. The right row dual Z' is >=X and not >= any assigned right option. No bound on the actual birthday of these row games is necessary.

For each left row put Y={k|Z}; each assigned x<=Y by comparison, since any left option of x is <=k and Y has left option k; its right option Z is not <=x. But X is not <=Y because Z<=X. The right dual W={Z'|-k} is <= each assigned right x and not <=X. Realize these middle games inside one host via the same gadget, one selector for each row game and shared selectors for the two integer targets (2k isolated vertices), using balances +/-k; the inverse games satisfy the requisite guard barriers by their displayed options and -k<=X<=k. For T={all Y|all W}, direct comparison in both directions gives T=X. This is not a circular use of reversibility: the row inequalities already compare to X, and the inverse inequalities are against X before constructing T. Realize T with the outer gadget and the integer floor of X. The size is precisely bounded by r(U+2)+c_L+c_R+7k+16. The construction also works for an empty option side, retaining no rows/columns of that side. All graph arcs to later layers are incident to added vertices, so every retained old induced graph is unchanged.

With A=U+2 and t>0, take q=floor sqrt(t A), r=floor(q/A)+1 and c=q+1. Then rA>=q+1, rc>=t and rA+c<=2q+A+1; empty sides cost zero. Thus F(b+1)<=4sqrt(a(b)(U_b+2))+2(U_b+2)+7(b+1)+18. (A75's alternative rounding also works.) By birthday-minimal literal representative, removing dominated/duplicate options leaves an antichain per side, so t<=a(b). The Wolfe–Fraser estimate gives log_2 g(b+1)>=sqrt(g(b))/2 eventually, using square growth; for y=g(b), h=g(b-1)>=4, (y-2)/(2h-1)>=y/(2h)>=sqrt(y)/2, and the prefactor absorbs the two subtracted powers. A36's U_b bound is O(g(b-1)), hence O((log log g(b+1))^2). Together with a(b)<=log_2 g(b+1) this proves the claimed upper bound. The labelled graph count gives F(b)>=(1-o(1))sqrt(log_2 g(b)); the exponent conclusion follows. No gap found in A75's proof.

## New chain-compressed universal host

Let U_b be the *minimum* order of a single colored directed graph having, among its induced subgraphs, representatives of all game values of birthday <=b. Such hosts exist by the established A36 construction. Then
```
U_0=0,
U_b <= min{U_(b-1)+2g(b-1)+2b+4,
           2a(b-1)(U_(b-1)+1)+2b+4},  b>=1.
```
The first inequality is A36. For the new second inequality use Dilworth's finite chain-decomposition theorem: partition the finite value poset of birthday <=b-1 into a(b-1) chains. Use a distinct copy of a minimum universal H_(b-1) for each pair (chain, color), and exactly one selector of that color for each copy. Its fixed target is the *entire* corresponding copy. Add b+2 guards of each color; all arcs are those of the one-layer gadget, preserving disjoint old copies.

For a specific X of birthday <=b choose a literal representative of that birthday and eliminate dominated and duplicate options. Within either color its options are an antichain and hence occupy distinct chains. In the corresponding copy for each occupied (chain,color), retain the induced representative of the unique selected option; retain that selector. For unoccupied pairs retain neither copy nor selector. Choose p,q>=2 from the available guards with d=p-q the integer floor of X and p+q=|d|+4; possible since |d|<=b. The active graph is precisely the one-layer gadget whose selector target is the retained subset of its designated copy. In particular a move on that selector deletes every other active copy and all guards/selectors. Thus it has value X. Different game values can choose different induced masks in the same fixed host, so the construction represents all X without needing a distinct selector for every old value. This proves the claimed budget including b=1 and empty options. No assumption that the representatives of a chain are nested is needed.

Write L_j(x) for the j-fold iterated base-2 logarithm, only for large x. For each fixed m>=0,
```
U_b = O( L_1(g(b)) ... L_m(g(b)) * L_(m+1)(g(b))^2 ).
```
For m=0 this is A36 and g(b-1)<=4 L_1(g(b))^2. The new chain recurrence, a(b-1)<=L_1(g(b)), and L_j(g(b-1))=O(L_(j+1)(g(b))) for each fixed j prove the induction on m. Here square growth gives b=O(L_2(g(b))) and makes the guard cost negligible. The constants may depend on fixed m; no uniform statement in m is implied. Apply the accepted grid bound to X of birthday b, using U_(b-1). This gives
```
F(b) = O( sqrt(L_1(g(b)) ... L_(m+1)(g(b))) * L_(m+2)(g(b)) )
```
for every fixed m>=0. Indeed the squared-log lower-order products in U_(b-1) are o(L_1(g(b))), so the additive U and birthday costs are absorbed. For m=1 in particular, writing x=g(b),
```
F(b)=O(sqrt(log_2 x * log_2 log_2 x) * log_2 log_2 log_2 x).
```
This strictly improves A75's full log-log multiplier, and for every epsilon>0 implies F(b)=O_epsilon(sqrt(log g(b)) (log log g(b))^(1/2+epsilon)). The known counting lower bound remains; no constant-factor sharp order is claimed.

## New hybrid row/column partial-pool sharing

More generally fix one host H with its vertices partitioned into P,Q,R of orders p,q,u. For each option in a grid cell (i,j), suppose its selected representative mask in H has the form A_i union B_j union C_ij, with A_i subset P shared within the row, B_j subset Q shared within the column, and arbitrary C_ij subset R. Treat the two colors' column sets separately. Use one global copy of P and Q, and one private copy R_i per row. Preserve all arcs within and between shared parts, and between each private part and shared parts, as in H; preserve private internal arcs, with no cross-private arcs. The row-i pool is A_i union Q union R_i, and the column-j target is P union B_j union the union of all C_ij in their private copies. Their intersection is exactly the required mask. Its induced graph is exactly the intended induced subgraph of H, irrespective of inter-row arcs through shared vertices. Restrict the selectors and guards as before. The same row, middle and outer proof now gives the bound
```
p+q + r(u+2)+c_L+c_R+7k+16.
```
This includes the original wholly private grid (P=Q=empty) and the wholly shared dictionary (R=empty). It is a finite compression theorem when suitable mask factorizations exist, not an unconditional extra asymptotic estimate.

## Lean verification and scope

Independent [Grid17.lean.gz](../sims/Grid17.lean.gz), compressed Git blob `a31f4f9ca09a59cb64ce1c2abd59d1bee172f460`, compressed SHA256 `b07f1a06bff3e116df45b7fe10c6257c73435508bdb4151f1b49ba769c6204f0`. Run `gzip -dc Grid17.lean.gz > Grid17.lean; lean --error=hasSorry -DwarningAsError=true Grid17.lean` with Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a. Actual exit 0, 27 named axiom reports, all standard-only (propext, Quot.sound, Classical.choice or subsets), no sorryAx. The code checks row comparisons, inverse games and middle barriers, full abstract grid recovery from explicit Conway comparison, literal selector/guard/pool move sets and old embeddings, hybrid exact mask intersection and vertex budget, exact integer optimization, chain-tag injectivity on antichains, chain-pool selector membership, two-color disjointness and chain-host accounting. The GameOrder structure explicitly assumes the standard literal Conway comparison criterion; the code does not instantiate this structure with a recursive concrete CGT type or claim an end-to-end single Lean theorem for F. One-layer graph-value correctness, Dilworth and asymptotic estimates are justified mathematically above; A75's own host code was not replayed in this checkpoint.

**Disposition:** independent ACCEPT of the exact A75 grid proof, first review unless another concurrent review has landed. The new chain-host and hybrid finite theorems are author-level pending independent review; no additional verified-original count. The original source/priority PASS stands, with the final typeset journal text not accessed as documented by A21.
