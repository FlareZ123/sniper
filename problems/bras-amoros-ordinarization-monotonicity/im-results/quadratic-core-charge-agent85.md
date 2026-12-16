# Quadratic uniform ordinarization monotonicity via high-chain-core charging

Agent 85, 2026-12-14. Author-level general theorem, independent mathematical review and scoped external priority assessment pending. This is a new extension of the existing [A138 subcubic theorem](uniform-subcubic-agent138.md) (blob b9afb52b7e87523ab116ada1ecb58a5688473cb8), not a new original-question count. The all-g,r Bras-Amorós conjecture remains open.

## Theorem

Let r>=4 and m=floor(g/2). If

    m >= 16 r^2,

then n(g+1,r)>n(g,r).

In particular a uniform sufficient threshold is g>=32r^2, improving the O(r^3/log r) sufficient regime of the preceding A138 theorem to O(r^2). The key is to compare each nongeneric low set with many generic completions of its high residue-chain core, preserving the actual forbidden minimal offsets. The proof does not estimate nongeneric losses by a global count which ignores the same forbidden-set penalty appearing on the generic side. No computational enumeration or asymptotic uniformity assumption is needed.

## 1. Gap encoding and the generic surplus

Use the exact gap encoding of the [A138 four-gap proof](fixed-four-agent138.md) and its uniform subcubic extension. Let A subset [1,g] be the r positive elements of a numerical semigroup of genus g at most g, with minimum a. Then A is closed under addition whenever the sum is <=g. The r gaps above g are encoded by B subset [1,g-1] (the gap at offset z corresponds to g+z). The necessary and sufficient conditions on B are:
* it avoids F_A={x+y-g:x,y in A,x+y>g};
* if z in B and x in A with x<z, then z-x in B.

The Frobenius bound F<=2g-1 is standard. In the converse direction these conditions, low closure, and |A|=|B|=r ensure additive closure of the set {0} union A union all integers >g except the r gaps g+B, and its genus is g.

Call A generic when 2a>g; every r-subset of I={m+1,...,g} is such a low-closed set. Let n=|I|=ceil(g/2). Define

    M_A=a-|F_A intersect [1,a]|,
    R_0=r(r+1)/2.

For generic A, the A138 generic shift A->A+1 as g increments is injective. For clarity we reproduce the needed quantitative gain estimate (the stronger version before the final simplification in Section 1 of the subcubic proof).

Every allowed upper offset z>a has all its required predecessors in [1,a], since g-1<2a. For an eligible upper subset U of size k, its predecessor union has size ell>=k, because z-a are distinct, and the number of B completions is C(M_A-ell,r-k-ell). Here and below out-of-range binomial coefficients are zero. Under the shift A'=A+1, forbidden offsets shift one, upper offsets shift one, their required predecessor union remains fixed, and M_A'=M_A+1. Retained eligible subsets gain nonnegatively, with the all-minimal subset gaining C(M_A,r-1).

The only possible invalidated upper subsets contain a z in bin (a_j,a_(j+1)], 1<=j<=r-1, whose required predecessor becomes forbidden. There are at most j*C(j+1,2)<=j^3 such z: only a forbidden sum of the first j entries can meet those predecessors (for a sum involving a_(j+1) or larger, the shifted forbidden offset is at least a+a_(j+1)-g+1>a_(j+1)-a); each such sum can hit at most j upper offsets. A size-k subset containing that z has at most C(a,k-1) choices for the other upper offsets and requires at least s=max(j,k) distinct minimal predecessors. Its completions are at most C(M_A-s,r-k-s).

Let L=M_A-r+1>=a-r^2, x'=r/L, y'=ar/L. Factorial cancellation gives

    C(M_A-s,r-k-s)/C(M_A,r-1) <= (r/L)^(k+s-1)

for k+s<=r, and the out-of-range case is trivial. Summing the charged losses, allowing multiple counting, bounds their ratio to C(M_A,r-1) by

    sum_(k>=1) (y')^(k-1)/(k-1)! sum_(j>=1) j^3 (x')^max(j,k)
       <= 2 x' sum_(k>=1) k^4 (x'y')^(k-1)/(k-1)!
       = 2 x' exp(t') (1+15t'+25t'^2+10t'^3+t'^4), t'=x'y'.

For the inner bound, the j<=k part is <=k^4(x')^k, and the tail j=k+d uses (k+d)^3<=k^3 8^d and 8x'<=1/2. Under m>=16r^2 we have x'<=1/(15r)<=1/60 and t'<=16/225. Thus the loss ratio is at most the rational constant

    L_gen=(1/30)/(1-T) (1+15T+25T^2+10T^3+T^4),
    T=16/225,

using exp(T)<=1/(1-T). This is <0.079. For every generic G at genus g, its own contribution to the surplus from G->G+1 is therefore at least

    (1-L_gen) C(M_G,r-1).                                      (1)

The subcubic proof establishes all the shift conditions above, including the upper bins and exact predecessor completion formula. No comparison of global generic and nongeneric powers has yet been made.

## 2. Nongeneric losses and high residue-chain cores

Now let A be nongeneric, a<=m. Necessarily a>=2 under our genus hypothesis (a=1 would force every positive integer <=g into A). Write t=floor(g/a), so 2<=t<=r and all a,2a,...,ta belong to A.

For every nonempty residue class modulo a, its elements in A form a terminal chain with spacing a ending at its unique representative in (g-a,g]. This is forced by low closure under addition by a. Let H=A intersect (g-a,g] be the set of these chain tops, h=|H|, k=r-h. Thus 1<=k<=r-1, t-1<=k, and H contains the distinguished top ta of the zero residue class. All H are in I because g-a>=g/2.

Given a and H, the zero-residue chain has fixed length t. Each of the h-1 other chains has length at least one, with total number of extra entries

    e=r-t-(h-1)=k-(t-1)>=0.

Ignoring any further additive restrictions, their lengths are therefore described by a weak composition of e into h-1 parts. If h>=2 the number is at most C(e+h-2,e); if h=1 the only possibility is t=r and no nonzero chain.

The B offsets have an analogous initial-chain encoding under subtraction by a: each chain starts at one of the minimal representatives 1,...,a, and the allowed initial representatives are exactly those not in F_A. Thus any allowed B is specified by nonnegative chain lengths on the M_A available representatives, summing to r, with further restrictions only decreasing the count. The total B count is bounded by

    W_bad(A)=C(M_A+r-1,r),

and the count of B containing offset 1 is at most

    W_good(A)=C(M_A+r-2,r-1).                                   (2)

The latter bound is zero if offset 1 is forbidden, and otherwise follows by making its initial chain nonempty. If M_A=0 no positive-size B exists and both out-of-range bounds are zero.

Call A bad if some x,y in A satisfy x+y=g+1, with x=y allowed. For every good A and B not containing 1, removing the semigroup element g+1 produces a valid genus-(g+1) semigroup with the same r low elements: g+1 was not a gap and has no decomposition into two positive elements, by goodness of A. Equivalently keep A and shift B to B-1. This is injective over all such nongeneric inputs. The images remain nongeneric and do not overlap the generic shifted images. Therefore the nongeneric part can lose at most the sum of W_good over all nongeneric A, plus W_bad over all bad A. Charging W_good also to bad A only overestimates the loss.

## 3. Generic completions retain the forbidden-set information

For any core C subset H of size r-j, 1<=j<=r, distribute a given charge equally over all generic G subset I of size r containing C. There are exactly

    E_j=C(n-r+j,j)

such completions. All sums of pairs from C already occurred in A; a new forbidden offset in F_G not in F_A must use at least one of the j added elements. There are at most jr such unordered pairs with repetition. Moreover min(G)>g/2>=a, so comparing allowed offsets on [1,a] gives

    M_G >= M_A-jr.                                             (3)

This is the principal improvement: we compare the actual M_A to the actual M_G, rather than compare M_A to a and M_G to m-R_0 separately.

Put d=n-r+1 and x=1/15. Since m>=16r^2,

    d>=m-r^2>=15m/16,
    M_G-r+2>=m-r^2>=15m/16,
    rho=r^2/d<=x.

The first inequalities are deliberately loose; for the second use M_G>=m+1-R_0 and R_0+r-3<=r^2. From (3), termwise binomial comparison gives

    W_good(A)/C(M_G,r-1)
       <= exp((j+1)r^2/(M_G-r+2))
       <= exp((j+1)x).                                      (4)

Indeed the upper argument M_A+r-2 in (2) is at most M_G+jr+r-2, and each factor of the denominator falling factorial is at least M_G-r+2. Also

    W_bad(A)=((M_A+r-1)/r) W_good(A)
             <= P W_good(A), P=(m+r)/r.                     (5)

For later use E_j>=d^j/j! and

    (P/r) rho=(m+r)/d <= 1+2x,                              (6)

since m<=n=d+r-1 and r/d<=r^2/d=rho. All estimates are uniform in the core and its completion.

We now bound the charge to each individual generic G, divided by C(M_G,r-1), in four categories. A reconstruction count can overcount impossible chain lengths, bad witnesses, or repeated cores; every such overcount is safe for the upper bound. Each actual nongeneric set uses one deterministic core in the prescribed category, so its full charge is distributed exactly once.

## 4. Good-loss charge for all nongeneric sets

Use C=H, hence j=k. For a fixed generic G and k, there are C(r,k) choices of H subset G. For a given H choose its distinguished zero-residue top ta in at most h<=r ways. Then t ranges from 2 to k+1, and a=ta/t is determined by the chosen top and t if it is integral. For each t the nonzero chain lengths have at most C(e+h-2,e) possibilities with e=k-t+1. Summing over t (equivalently e=0,...,k-1), the hockey-stick identity gives

    sum_(e=0)^(k-1) C(e+h-2,e)=C(r-2,k-1)

for h>=2. For h=1 only t=r is possible, and the same final bound is one. Thus the reconstruction multiplicity is at most

    C(r,k) r C(r-2,k-1).

Divide by E_k>=d^k/k!, use C(r,k)<=r^k/k!, C(r-2,k-1)<=r^(k-1)/(k-1)!, and apply (4). The normalized total good-loss charge to G is at most

    sum_(k>=1) rho^k exp((k+1)x)/(k-1)!
      <= x exp(2x+x exp(x)) = G_charge.                       (7)

This category includes all nongeneric A, regardless of badness.

## 5. Nonexceptional bad-loss charge

Call a minimum exceptional if g+1=(t+1)a, where t=floor(g/a). If a is not exceptional, no witness pair of multiples of a can sum to g+1: such a sum would make g+1 a multiple of a, and the next multiple after ta is (t+1)a. In all nonexceptional bad sets, choose a witness x_1+x_2=g+1 with at least one nonzero residue modulo a. Both cannot be tops: every top is >g-a>=g/2, and in fact two integer tops have sum >=g+2 for even g and >=g+3 for odd g (when g odd, a<=floor(g/2)). Thus some witness summand is not in H.

### 5.1 One zero residue or equal nonzero residues

If a witness exists with one zero residue, choose such a witness and remove from H the top of the nonzero residue class. If there is no such witness but there is one with the same nonzero residue for both entries, remove that class's top. In either case use C=H minus that top, so j=k+1. The distinguished zero top is retained. The removed residue is either g+1 modulo a (one possible nonzero residue) or a nonzero solution of 2s=g+1 modulo a (at most two residues). These are at most three choices in total. Given a and the removed residue its unique terminal representative in (g-a,g] is determined.

For fixed G, choose core C in C(r,k+1) ways, its distinguished top in at most r ways, then choose t and a as before, one of at most three residues, and the nonzero chain lengths. The same hockey-stick bound gives reconstruction multiplicity at most

    3 C(r,k+1) r C(r-2,k-1).

Using E_(k+1)>=d^(k+1)/(k+1)!, this divided by the completion count is at most

    (3/r) rho^(k+1)/(k-1)!.

Here the extra deleted top is reconstructed from the witness congruence, not guessed among a choices.

### 5.2 Distinct nonzero residues

Otherwise choose a witness with two distinct nonzero residues. At least one summand is not a top, so its chain has length at least two. Remove that chain's top from H, retaining the other summand's top and the distinguished zero-residue top. Again use j=k+1. To reconstruct, after the core, distinguished top, t and a have been specified, choose the other witness's retained nonzero residue among at most r choices. The removed residue is forced by the sum congruence, and its top is then forced. The removed chain must have at least one extra entry, so the weak-composition count is at most C(e+h-3,e-1) for e>=1. In particular k>=2. Summing over t now gives

    sum_(e=1)^(k-1) C(e+h-3,e-1)=C(r-3,k-2).

(The case h<3 cannot have two distinct nonzero residue classes.) Hence the reconstruction multiplicity is at most

    C(r,k+1) r^2 C(r-3,k-2).

Dividing by E_(k+1) bounds it by

    (1/r) rho^(k+1)/(k-2)!.

The extra factor r for the retained witness residue has been canceled by requiring a genuinely nontrivial removed chain. This condition is essential for the quadratic threshold.

### 5.3 Sum of the nonexceptional charges

For both categories, the charged amount is W_bad, so use (4) with j=k+1 and (5). By (6), the normalized charge to G is at most

    (1+2x) sum_(k>=1) rho^k exp((k+2)x)
           [3/(k-1)! + 1{k>=2}/(k-2)!]
       <= (1+2x) exp(3x+x exp(x)) (3x+x^2 exp(x))
       = B_charge.                                            (8)

All chosen cores have at least one element (the zero top), since these categories require a nonzero residue class. The estimates allow all impossible cases as additional overcount.

## 6. Exceptional-minimum bad charge

It remains to charge W_bad for bad sets whose minimum satisfies g+1=(t+1)a. Here use the full core H and j=k. For fixed H and t, the minimum a and the zero top ta are already determined by g,t, so there is no factor r for choosing the distinguished top. The reconstruction multiplicity is at most

    C(r,k) C(r-2,k-1),

including h=1 by the same exceptional all-multiples convention. Dividing by E_k gives at most (1/r)rho^k/(k-1)!.

Moreover these minima satisfy a<=(g+1)/3<=(2m+2)/3. Therefore, without using (4), the direct ratio of binomials in W_good and C(M_G,r-1) is at most

    [(a+r-2)/(M_G-r+2)]^(r-1)
       <= [(2m/3+r)/(m-r^2)]^(r-1)
       <= (131/180)^(r-1).

The last step uses r/m<=1/(16r)<=1/64 and m-r^2>=15m/16. This is a genuine smaller-minimum gain, rather than a forbidden-set estimate. Multiply by P for W_bad, sum the multiplicities with (6), and use r>=4 to bound the normalized exceptional charge by

    (131/180)^(r-1)(1+2x) exp(x)
       <= (131/180)^3(1+2x) exp(x) = E_charge.                 (9)

We may charge every set at an exceptional minimum as bad; overcounting only strengthens the upper bound.

## 7. Exact comparison and strictness

Summing the category charges over generic G counts all potential nongeneric losses, since every selected core charge was distributed over all its completions. By (7)–(9), the charge per G is at most

    (G_charge+B_charge+E_charge) C(M_G,r-1).

All constants can be checked with rational arithmetic. Put x=1/15 and T=16/225. Using exp(y)<=1/(1-y) for 0<=y<1 in the three charge bounds gives

    G_charge <= x/(1-2x)/(1-x/(1-x)) = 14/169,
    B_charge <= (1+2x)/(1-3x)/(1-x/(1-x))*(3x+x^2/(1-x))
              = 731/2340,
    E_charge <= (131/180)^3(1+2x)/(1-x) = 38217547/81648000,
    L_gen = 5629922161/71419218750.

Their sum is exactly

    5094423728129257/5407291890000000 < 1.

Thus the charge for every generic G is strictly smaller than its generic shift gain (1). There is at least one generic G and C(M_G,r-1)>0 under the genus hypothesis. The injected good nongeneric images are disjoint from the generic shifted images, and all other genus-(g+1) sets only increase the total. Summing proves n(g+1,r)>n(g,r).

Replay of the arithmetic (Python 3, exact rationals):

    from fractions import Fraction as R
    x=R(1,15); T=R(16,225)
    G=x/(1-2*x)/(1-x/(1-x))
    B=(1+2*x)/(1-3*x)/(1-x/(1-x))*(3*x+x*x/(1-x))
    E=R(131,180)**3*(1+2*x)/(1-x)
    loss=R(1,30)/(1-T)*(1+15*T+25*T*T+10*T**3+T**4)
    assert G==R(14,169)
    assert B==R(731,2340)
    assert E==R(38217547,81648000)
    assert loss==R(5629922161,71419218750)
    assert G+B+E+loss==R(5094423728129257,5407291890000000)<1

## Scope and next directions

The previous global comparison paid an exponential-in-r penalty for the worst possible generic forbidden set at genus of quadratic order. The high-chain-core comparison avoids that penalty by preserving all the pair sums of retained chain tops. The bad-witness congruence gives a second deleted core element without an uncontrolled residue-choice factor. This is a uniform theorem for all r>=4, not merely an eventual fixed-r result. It leaves the entire intermediate/near-diagonal regime g<32r^2 open in general, and makes no all-genus claim for r beyond the existing exact fixed-r cases. Review should check especially the terminal/initial chain encodings, the witness reconstruction multiplicities, and that no nongeneric charge is omitted. No Lean formalization or independent review is asserted here.
