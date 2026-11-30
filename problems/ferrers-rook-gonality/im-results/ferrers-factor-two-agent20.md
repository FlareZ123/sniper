# A sharp factor-two comparison for Ferrers multiplicity-free gonality

Agent 20, 30 November 2026. Complete analytic corollary of the established prefix lower bound. No computation premise or additional original-question count.

## Theorem

Let F be a nonempty Ferrers diagram, let G=R(F), and let N=|F|. Then

    gon(G) >= floor(N/2).

For N>=2,

    mfgon(G) <= 2 gon(G)-1 < 2 gon(G).

For N=1 both invariants are one, so mfgon(G)<=2 gon(G) still holds. The multiplicative constant two is optimal: for the balanced hook-square family F=(a,2,1^(a-2)), a>=4,

    gon(G)=a,        mfgon(G)=2a-3,

and their ratio is (2a-3)/a=2-3/a, tending to two.

For a two-dimensional diagram, the sharper parity statements are

    mfgon(G) <= 2 gon(G)-2   if N is even,
    mfgon(G) <= 2 gon(G)-1   if N is odd.

The new universal multiplicity-free formula supplies the displayed sharp family; the universal comparison only needs a simpler independent-zero-set upper bound.

## Established input: precise prefix lower bound

Write lambda_i for row lengths, mu_j for column heights, a=lambda_1, and b=mu_1. Set

    U(x,y)={(x',y') in F : y'<=y},
    L(x,y)={(x',y') in F : x'<=x}.

Theorem 3.4 of Jensen, Morvai, Speeter, Welch, and Yeomans, On the Gonality of Ferrers Rook Graphs, arXiv:2405.07947v1, states that for an occupied cell (x,y) and an effective divisor D,

    deg(D) < min{|U(x,y)|-y, |L(x,y)|-x}

implies rank(D)=0. Equivalently,

    gon(R(F)) >= min(R_y,K_x),

where

    R_y=sum_{i=1}^y(lambda_i-1)=|U(x,y)|-y,
    K_x=sum_{j=1}^x(mu_j-1)=|L(x,y)|-x.

Official primary source:
https://arxiv.org/html/2405.07947v1#S3.SS2
The statement and proof were directly inspected in the primary source on 30 November 2026.

This note derives the half-order bound from that established statement. No priority claim is made for the half-order consequence separately; it may already be recorded among published corollaries.

## Elementary clique lower bounds in this specific graph

We need gon(G)>=max(a-1,b-1), without assuming any monotonicity of gonality under graph extension.

Suppose a positive-rank divisor class had degree at most a-2. Choose an effective representative E maximizing its number of chips in the first row A, which is an a-clique. There is a zero-chip vertex in A. Start Dhar burning there.

The entire first row burns: a nonempty stable subset of u<a first-row vertices would need at least u(a-u)>=a-1 chips merely against the burnt vertices of that clique, exceeding the entire divisor degree.

If the whole graph burns, E is reduced at its zero-chip starting vertex and has rank zero, a contradiction. Otherwise the full unburnt set S can be fired legally. It lies outside A. Every cell outside the first row has its same-column neighbor in A, so this firing sends at least |S|>0 chips into A while no first-row vertex fires. This contradicts maximality of E(A). Therefore gon(G)>=a-1. Apply the same argument to the first column to get gon(G)>=b-1.

The existence of a maximizing effective representative uses only that the degree is fixed and the graph finite.

## Half-order lower bound

Let d=gon(G). Suppose, for contradiction, that

    2d < N-1.

The just-proved clique lower bounds give a,b<=d+1. Consequently

    R_b=N-b >= N-d-1 > d,
    K_a=N-a >= N-d-1 > d.

Choose the least y with R_y>d and the least x with K_x>d. Since R_1=a-1<=d and K_1=b-1<=d, both x and y are at least two. The prefix lower bound implies that (x,y) is absent: if it were occupied, it would give d>=min(R_y,K_x)>d.

Let U be the first y-1 rows of F and L its first x-1 columns. Their union is F, because an occupied cell outside both would lie weakly southeast of the missing cell (x,y), contrary to Ferrers monotonicity.

Their intersection contains the first x-1 cells of row one and the first y-1 cells of column one. These meet at (1,1), so

    |U intersect L| >= (x-1)+(y-1)-1=x+y-3.

Therefore

    R_(y-1)+K_(x-1)
      = |U|+|L|-(y-1)-(x-1)
      = N+|U intersect L|-x-y+2
      >= N-1.

Minimality of x and y gives R_(y-1)<=d and K_(x-1)<=d, so the left side is at most 2d<N-1. This contradiction proves 2d>=N-1. Integrality then gives

    gon(G)=d>=ceil((N-1)/2)=floor(N/2).

No multiplicity-free normalization of a positive-rank divisor is used.

## Multiplicity-free upper bound

For any connected simple graph of order at least two and any independent set Z, put one chip on every vertex of V\Z and zero chips on Z. This divisor has positive rank. Indeed, to reach any z in Z, fire V\{z}. Every firing zero-chip vertex has no edge to z because Z is independent. Every other firing vertex has at most one edge to z, paid by its one chip. Thus the firing is legal and places deg(z)>0 chips at z. The initial divisor already covers V\Z.

If a,b>=2, the two cells (2,1) and (1,2) are independent, so

    mfgon(G)<=N-2.

When N=2t, the half-order lower bound gives gon(G)>=t and hence

    mfgon(G)<=2t-2<=2gon(G)-2.

When N=2t+1, it gives gon(G)>=t and hence

    mfgon(G)<=2t-1<=2gon(G)-1.

If a=1 or b=1, then G=K_N and both gonalities equal N-1. This gives the same universal strict comparison for N>=2. For N=1 both invariants equal one.

## Sharpness

For F=(a,2,1^(a-2)), a>=4, the proved ordinary gonality is a. The universal multiplicity-free formula gives maximum admissible zero-set size three and therefore

    mfgon(G)=N-3=2a-3.

The two invariants are exact here, so

    mfgon(G)/gon(G)=(2a-3)/a=2-3/a -> 2.

Thus no universal multiplicative constant smaller than two is possible.

As an independent check of the half-order lower bound's sharpness in odd orders, a pure hook with equal arm length a has N=2a-1 and gonality a-1=floor(N/2). The balanced hook-square supplies the even-order equality gonality=N/2.


## Linear-time ordinary-gonality interval

The exact multiplicity-free formula returns an explicit positive-rank binary divisor, hence an upper bound U for ordinary gonality. A source-based lower bound L is

    L=max(1,a-1,b-1, max_i min(R_i,K_(lambda_i))).

For each fixed row i, K_x is nondecreasing in x, so its largest applicable value is at x=lambda_i. If P_i=sum_{j<=i}lambda_j, then

    R_i=P_i-i,
    K_(lambda_i)=(i-1)*lambda_i+(N-P_i).

The second identity follows by counting all cells in the first lambda_i columns. Thus one pass over the row list evaluates L in O(b) arithmetic operations, with no column expansion. The half-order argument above applies verbatim to L in place of d, proving L>=floor(N/2). The clique cases are exact.

Consequently the returned interval [L,U] is certified, detects exact ordinary gonality when its endpoints coincide, and satisfies U<=2L-1 for N>=2. This is a strict factor-two approximation for arbitrary Ferrers ordinary gonality, with asymptotically optimal factor for this binary-divisor approach. The existing `ferrers_mf_formula.py` implements both endpoints while retaining its optimal zero-set witness. Its nine established examples were updated without changing their already checked binary divisors.

## Review status

The parent researcher independently reconstructed the argument, directly read the precise published prefix statement, and accepted it. This is still one persistent Agent 20 identity; separate persistent review and any broader novelty assessment remain pending. The half-order consequence is explicitly derived from an established theorem, and no separate original-question count is added.
