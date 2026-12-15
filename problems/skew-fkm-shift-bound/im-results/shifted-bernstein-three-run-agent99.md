# Shifted binomial rank profiles and arbitrary three-run compression (Agent99)

**Status:** Complete author-level transfer theorem and unbounded companion sectors, independent review and external priority pending. No new original-problem count. Issue #4441, run agent99-d10-20261215T000319289Z-research-lattice-9d6c.

## 1. Results

Use the rank recurrence and M_d(A) notation of [A95](fence-rank-factorization-agent95.md), [A37](monotone-run-compression-agent37.md), and the [two-upper-slot theorem](two-upper-slot-three-run-agent99.md). Ranks are one-based.

**Shifted-profile theorem.** For integers 1<=L<=K, d,e>=0, put B_(d,e)^(L,K)(v)=binom(v-L,d) binom(K-v,e) on L<=v<=K, zero elsewhere. A monotone plus run of c steps applied to this vector has an exact positive decomposition into B_(d+j+h,e-h)^(L+c,K+c), 0<=j<=c, 0<=h<=e, with polynomial coefficients in M_c(L+d+c-1). The cap is independent of the number of unmarked initial upper labels, of e, of h and of K. If c=0 the identity is understood directly. This is stronger than pointwise rank compression: the output retains binomial profile structure.

**Arbitrary three-run theorem.** Starting from any (r,s) lower/upper slots, every final-rank polynomial of +^a -^b +^c (r,s,a,b,c>=1) belongs to

    M_(a+b+c)( max(r+a+c-1+min(a,s-1), s+b-1) ).

For a full four-run fence -^d +^a -^b +^c put p=a+c, q=d+b. Its normalized order polynomial has integral cap at most

    min( max(q,p+min(a,d)), max(p,q+min(b,c)) ).

This improves A37's run cap min(max(q,p+d),max(p,q+c)); it proves the sharp proposed ribbon cap max(p,q) whenever q>=p+min(a,d) or p>=q+min(b,c). E.g. d=20,a=3,b=3,c=10 has p=13,q=23 and new cap 23 vs old cap 33. These are new unbounded imbalanced sectors; no claim that every four-run fence satisfies the sharp cap. The separate two-upper-slot theorem closes the endpoint-unit cases at the sharp cap even when this estimate does not.

## 2. Exact one-step transfer of shifted profiles

Write (t+x)_m for rising products, and put B=0 off its rank domain. If an initial rank vector is g_v, a plus step gives h_(i+1)=i g_i+t sum_(v<=i)g_v, h_1=0. This includes every possible new rank. Set x=i-L, y=K-i.

The nonrecord part, using x binom(x,d)=d binom(x,d)+(d+1)binom(x,d+1), is

    (L+d) B_(d,e)^(L+1,K+1) + (d+1) B_(d+1,e)^(L+1,K+1).

The cumulative part has exact binomial decomposition

    sum_(v=L)^i binom(v-L,d)binom(K-v,e)
       = sum_(k=0)^e binom(x+1,d+1+k)binom(y,e-k).

Indeed choose d+e+1 elements of the ordered set of positions L,...,K, and require the (d+1)-th chosen element to be <=i; split by the number d+1+k of chosen positions <=i. Pascal's identity splits binom(x+1,d+1+k) into binom(x,d+k)+binom(x,d+1+k). Thus the one-step transfer of the profile is

    (t+L+d) B_(d,e)' + (t+d+1) B_(d+1,e)'
      + t sum_(k=1)^e [ B_(d+k,e-k)' + B_(d+1+k,e-k)' ],

where prime means (L+1,K+1). Every coefficient is an integer linear shift word. This formula is valid even if some profiles are identically zero. It must not be used for a truncated upper cutoff U<K without treating the tail separately.

## 3. Exact run coefficients and the shift bound

Track j, the total number of increments of d+e, and h, the total downward jumps of e. After c steps the profile is B_(d+j+h,e-h)^(L+c,K+c). Denote its formal coefficient by P_(c,j,h). All jumps in h are nonnegative, so the recurrence for h<=e is unaffected by extending the formal index h to all nonnegative integers. With P_(0,0,0)=1 and invalid indices zero, the last-step rule is

    P_(c,j,h) = (t+L+d+c-1+j+h) P_(c-1,j,h)
                + (t+d+j+h) P_(c-1,j-1,h)
                + t sum_(g<h) [P_(c-1,j,g)+P_(c-1,j-1,g)].

Introduce formal series F_(c,j)(x)=sum_h P_(c,j,h)x^h. Both summands are acted on by D+t x/(1-x), D=x d/dx, plus their displayed constants. Conjugate by Q=(1-x)^(-t)F, using

    (1-x)^(-t) (D+t x/(1-x))F = D[(1-x)^(-t)F].

In the coefficient of x^m the recurrence becomes scalar, with initial value (t)_m/m!. The exact solution is

    [x^m]Q_(c,j) = (t)_m/m! * binom(c,j)
                 * (t+d+m+1)_j (t+L+d+m+j)_(c-j).

To check it, write X=t+d+m+1, Y=t+L+d+m. The proposed scalar factor binom(c,j)(X)_j(Y+j)_(c-j) obeys the recurrence with multipliers Y+c-1+j and X+j-1. For 0<j<c, remove the common (X)_j(Y+j)_(c-j-1); the identity reduces to

    binom(c-1,j)(Y+c-1+j)+binom(c-1,j-1)(Y+j-1)
      = binom(c,j)(Y+c-1),

by j binom(c-1,j)=(c-j)binom(c-1,j-1). The j=0,c endpoints are immediate.

Let f(m)=(t+d+m+1)_j(t+L+d+m+j)_(c-j). Newton expansion f(m)=sum_ell binom(m,ell) Delta^ell f(0) is exact since f has degree c in m. Formal binomial series yield

    (1-x)^t sum_m (t)_m/m! binom(m,ell)x^m
       = (t)_ell/ell! * x^ell (1-x)^(-ell).

For ell=0 the series is 1. Thus

    P_(c,j,0)=binom(c,j)(t+d+1)_j(t+L+d+j)_(c-j),

and for h>=1 use the forward product difference, putting the shift on the first rising factorial:

    Delta^ell(f_1 f_2)(0)
       = sum_u binom(ell,u) (Delta^u f_1)(ell-u)
                              (Delta^(ell-u) f_2)(0).

The product rule follows by induction from Delta(fg)(m)=Delta f(m) g(m)+f(m+1)Delta g(m). The rising-factorial identity Delta^u(t+x+m)_j=(j)_falling_u(t+x+m+u)_(j-u) follows by induction on u. Substitution gives the explicit coefficient

    P_(c,j,h)=binom(c,j) sum_(ell=1)^min(c,h) binom(h-1,ell-1)
       sum_u binom(j,u) binom(c-j,ell-u)
          (t)_ell (t+d+1+ell)_(j-u)
                    (t+L+d+j+ell-u)_(c-j-ell+u).

The u-range is max(0,ell-(c-j))..min(ell,j). All multiplicities are nonnegative integers. The factors have total degree c, and largest possible shifts in the three blocks are ell-1, d+ell+j-u<=d+c, and L+d+c-1. Since L>=1, all are <=L+d+c-1. The h=0 formula has the same bound. This proves the shifted-profile theorem, including final-rank dependence. The direction-reflected version follows by reversing rank indices.

## 4. A marking/deletion identity

For A37's monotone-run entry E(r,b,h), and S>=1,b>=1,z>=0, the exact identity is

    sum_(i=0)^(S-1) binom(i,z) E(S-i,b,i)
       = binom(S+b-1,b+z) E(1,b,z).                   (1)

Proof by weighted permutations: start with S ordered old labels, distinguished threshold at rank S-i, insert b new labeled points in sequence, and require final maximum threshold at rank S+b. Each record contributes t. Choose z marked old labels above the initial threshold. Delete all other old labels except the initial threshold and the marked z, retaining every new label. The reduced initial rank is 1, the z marked old labels are above it, and the final rank is b+z+1. Deleting other old labels never changes any threshold comparison, since a threshold is always the distinguished initial point or a new point. Thus the reduced weight is counted by E(1,b,z). Conversely choose the positions of the b+z retained nonfinal points among the first S+b-1 positions of the full order, put the retained final threshold last, and fill remaining positions with deleted old labels in their unique order. This reconstructs the original rank of the initial threshold and the z marks. It works also for z=0 when the final threshold may be the initial point; for z>=S both sides are zero. This is a weight-preserving bijection and proves (1).

## 5. Compression of the three-run block

Set R=r+a, K=R+s+b-1, the number of labels after the first two runs. For first extra jump h in [0,s-1] and second downward excess g, the prefinal threshold rank is v=R+h-g. All branches with v<=R are already in the cap max(R+c-1,s+b-1) by A37's conditioned run formula.

For high v=R+j, j>=1, h=j+i for 0<=i<=s-1-j, so g=i. Expand E(r,a,h) by its summation index ell>=1, with common shift word W_ell=(t)_ell(t+r+ell)_(a-ell) and multiplicity binom(a,ell)binom(j+i-1,ell-1). Vandermonde writes the latter binomial as

    binom(j+i-1,ell-1)=sum_(z=0)^(ell-1)
                         binom(j-1,ell-1-z)binom(i,z).

For each term use (1) with S=s-j. The entire high rank vector after the middle minus run is therefore exactly

    sum_(ell=1)^min(a,s-1) sum_(z=0)^(ell-1)
      binom(a,ell) W_ell E(1,b,z)
      * B_(ell-1-z,b+z)^(R+1,K).

The high profile is zero outside v>R by definition; at j>s-1 it is also zero by the upper binomial. This is an exact positive profile expansion, not an inequality. Its common polynomial factors have shifts <=max(R-1,b). Apply the shifted-profile theorem to the final plus run c, with L=R+1,d=ell-1-z. It supplies cap

    L+d+c-1 = R+c-1+ell-z <= R+c-1+min(a,s-1).

The low branches and high profiles sum to the complete final-rank vector and all products have the correct degree. This proves the arbitrary three-run theorem. For four runs start after the initial minus chain of d steps, which gives r=1,s=d+1, initial word t(t+1)_d (cap d); reverse and exchange signs for the second bound. No scaling is introduced.

## 6. Reproduction, scope and next question

[Exact constructor](../sims/ShiftedBernstein99.py) uses the explicit degree-aligned coefficients, verifies the marking identity against A37's exact E formula, and compares both profile and three-run outputs with independent literal one-step rank transfer. Initial local run --max 3: PASS 162 marking identities, 768 shifted profiles, 243 three-run parameter quintuples, 2,187 final ranks, 24,348 compressed word types. All certificates have nonnegative integer multiplicities. A push-triggered CI run expands the range.

The new profile transfer is an exact algebraic tool rather than another endpoint-cone check. The remaining gap to the full sharp four-run theorem is at most min(a,d) in one direction or min(b,c) in the reverse direction, and is one in the internal-unit sector. Removing that last slack requires coupling the high-rank profiles with the boundary at rank R; merely decomposing the high profiles independently can fail (the first nonzero rank of an isolated profile can be a single high-shift word). This is separate from the already-solved endpoint-unit sector. Further unrestricted turns, general nonribbon shapes, independent review, and external priority assessment remain open.
