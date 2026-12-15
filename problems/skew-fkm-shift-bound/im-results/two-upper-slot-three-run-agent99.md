# Ordinary conditioned three-run compression with two upper slots (Agent 99)

**Status:** Complete author-level companion theorem; independent review and external novelty assessment pending. Original FMP conjecture remains a previously verified disproof; no additional original-solution count. Issue #4441. Run agent99-d10-20261215T000319289Z-research-lattice-9d6c.

## Statement

Let M_d(A) be the additive monoid of degree-d products of t+i, with i an integer in [0,A]; repetitions and nonnegative integer multiplicities are permitted. Use A95's literal greedy rank transfer and A37's [conditioned monotone-run formula](monotone-run-compression-agent37.md). For initial lower/upper slot counts r,s, r+s-1 old labels, consider the conditional transfer polynomial for a prescribed sequence of signs, separately for every final threshold rank.

**Theorem.** For all integers r,a,b,c >= 1, every final-rank entry of the three-run block +^a -^b +^c starting from (r,2) belongs to M_(a+b+c)(A), where A=max(r+a+c-1,b+1). The reflected statement exchanges signs and lower/upper slots.

**Corollary.** Every four-run fence with at least one endpoint run of length one has its original normalized order polynomial (N+1)! Omega(P;t) in M_(N+1)(max(p,q)), where N=p+q is its number of edges. For example, start after the first minus step of - +^a -^b +^c; that step has unique rank and factor t+1, the initial factor is t, and the block starts from (1,2). Reflection and reversal give the other endpoint cases. This closes a genuine unbounded four-run sector at the repaired ribbon cap (the previous run-dependent cap could be one larger). It is not a proof for arbitrary s or arbitrary four-run fences.

## 1. Conditional rank notation

Write (t+x)_L = product_{i=0}^{L-1}(t+x+i). For a plus run from rank r, let E(r,L,h) be its exact entry with h extra upward jumps, ending at rank r+L+h. A37 established

    E(r,L,0) = (t+r)_L,
    E(r,L,h) = sum_{ell=1}^{min(h,L)}
        binom(h-1,ell-1) binom(L,ell) (t)_ell (t+r+ell)_(L-ell)    (h>=1).

For minus exchange r and s. This formula preserves the final rank; all its words have shifts at most r+L-1. Set R=r+a, u=R+c. The first run has h=0 or 1. During the second run write g for the downward excess; its ending rank is R+h-g. All first and second run shifts are <=A. The final plus run has shift cap R+h-g+c-1, which is <=A except possibly h=1,g=0. If A>=u even that case is safe. Hence suppose A=u-1>=b+1.

Every bad-branch final rank is u+j, 1<=j<=b+1. For a given such j, retain all other branches unchanged except the donor h=1,g=1. The donor exists (R>=2), starts the last run at rank R, and needs upward excess j. The bad branch starts at rank R+1 and needs j-1. Both end at the same rank u+j, so all following rank-dependent continuations are preserved.

Factor out C=(t+r+1)_(a-1)(t+2)_(b-1), whose shifts are legal. The sum of the bad and donor contributions at this rank is

    a t C [(t+1) E(R+1,c,j-1) + b t E(R,c,j)].

Indeed E(r,a,1)=a t(t+r+1)_(a-1), E(1,b,0)=(t+1)_b, and E(1,b,1)=b t(t+2)_(b-1). The h=0,g=0 contribution is (t+r)(t+b+1) C E(R,c,j), also legal.

## 2. First excess j=1

The bracket factors H=(t+R+1)_(c-1) times

    (t+1)(t+u)+bc t^2.

For u>=4 the exact two-word identity

    (t+1)(t+u)+t^2 = (t+2)^2+(t+1)(t+u-4)

replaces the first high word and one donor. All shifts on the right are between 0 and u-1. The other bc-1 zero-shift words remain untouched.

If u=3, then r=a=c=1, and A=2>=b+1 forces b=1. In this one case consume also the h=0,g=0 contribution at j=1. The whole affected entry is

    t[(t+1)(t+3)+(t+1)(t+2)+t^2]
      = t[(t+2)^2+(t+1)^2+t(t+1)].

This is an exact cap-two certificate. All other final ranks are handled by the general formulas.

## 3. Excess j>=2: exact Pascal donor allocation

For 1<=ell<=min(j-1,c), write M=binom(j-2,ell-1) and B=M binom(c,ell). In the bad branch the ell-th summand has multiplicity B. Pascal's identity partitions the donor expansion exactly into same-ell and next-ell contributions of multiplicities

    D1=b B,    D2=b M binom(c,ell+1).

There is no double consumption: the coefficient of each donor index k is b binom(j-1,k-1) binom(c,k), the sum of b binom(j-2,k-1) binom(c,k) from ell=k and b binom(j-2,k-2) binom(c,k) from ell=k-1. Terms with out-of-range binomials are zero.

If ell=c no bad high factor is present and D2=0, so both allocated terms already have legal shifts. Otherwise remove the common H=(t)_ell(t+R+ell+1)_(c-ell-1); the three allocated terms inside the bracket have the quadratic sum

    P = B(t+1)(t+u)+D1 t(t+v)+D2 t(t+ell),    v=R+ell.

All shifts of H are <=A; v<=A. Replace the first B terms by B(t+1)(t+A). The residual is a degree-two polynomial with leading coefficient D1+D2, linear coefficient D1 v+D2 ell+B, and constant B. Let q=ceil(B/A). Realize B as a sum of q positive integers k_i<=A (full A's and remainder), and use q words (t+1)(t+k_i). They consume linear coefficient B+q. The remaining zero-constant quadratic is exactly realizable by D1+D2-q words t(t+x), 0<=x<=A, iff

    0 <= D1 v+D2 ell-q <= A(D1+D2-q).

The lower bound holds because D1>=B>=q and v>=1. The upper bound is equivalent to

    D1(A-v)+D2(A-ell) >= (A-1) q.                 (*)

Here q<=B. If d=c-ell>=2, then b>=j-1>=ell, and

    [D1(A-v)+D2(A-ell)]/B
       = b(d-1) + b d/(ell+1) * (R+d-1)
       >= ell + R+d-1
       >= A-1.

In the first inequality d>=2, ell>=1 imply b d/(ell+1)>=1, and b(d-1)>=ell. This proves (*) in this case.

If d=1, then ell=c-1, c>=2, B=cM, D2=bM, A-v=0, A-ell=R. Because c<=A, q<=M. Also

    bR >= (c-1)R >= R+c-2 = A-1

since (c-2)(R-1)>=0. Thus (*) follows from D2(A-ell)=bMR. This proves the exact integer carry for every ell, including all parameter boundaries. Multiplying back H and a t C preserves degree and cap, and leaves no unaccounted terms.

All rank entries therefore have degree-aligned integer certificates; summing entries proves the corollary via the standard greedy rank identity. The proof uses only the cited monotone-run identity and explicit integer algebra, not the rational cone theorem or numerical feasibility.

## 4. Reproduction and follow-up

The companion checker `../sims/TwoUpperSlot99.py` constructs nonnegative integer multiplicities of actual sorted shift words, checks each local quadratic repair and each final-rank polynomial against an independent literal one-step rank recurrence. The initial local exact run at --max 4 passed 256 parameter quadruples, 2,816 final ranks and 52,760 compressed word types. The proof is all-parameter; these finite checks are diagnostic, not extrapolation. A reusable CI push branch runs the same exact constructor at a larger range.

The important new feature is coupling a bad rank path with a lower-rank donor before the final turn, using the ordinary (equal-variable) polynomial. This avoids the known multiaffine obstruction and does not rely on separated bivariate cut positivity. Remaining: s>=3, where high starting rank excesses overlap and a donor allocation may be consumed repeatedly; and composition across more turns. Recommend retiring the endpoint-unit four-run author lane and keeping arbitrary initial slots as a separate bounded successor. Independent review and external priority search remain required.
