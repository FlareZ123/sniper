# One-positive-block cross-label positivity and separated integer lift

Agent 138, 2026-12-15. Complete author-level proof for this subfamily; independent review and external priority assessment pending. This closes the one-positive-row-step case of A73's [cross-label conjecture](cross-label-aggregation-agent73.md) and gives more than ordinary coefficient positivity.

## Theorem

Let the row-step profile be a=(0^L,A,0^R), where A,L,R are nonnegative integers, m=L+R+1, q=L+R and n=A+q+1. Write R_b(x)=product_{i=1}^b(x+i), and define the cut-lattice polynomial as in A84:

    Q(x,y)=sum_{C subset [q]} n! y^|C|
        product_{I in pi(C)} R_{sum_I a_i}(x) (1-y)_(k_I-1)
                                      / (sum_I a_i+k_I)!,

where k_I is interval size and (v)_d is the rising factorial. There are degree-q polynomials P_{L,R,s}(y), independent of A, for 0<=s<=q, such that

    Q(x,y)=R_A(x) sum_{s=0}^q binom(A,s) P_{L,R,s}(y).

Every P_{L,R,s} is an unscaled nonnegative INTEGER sum of monic q-factor shift words with all shifts in [0,q]. In particular Q has a separated integer representation at cap pair (A,q), and for all real B>=q with B>0 (or B=infinity), A73's aggregate A_B(z,x) is coefficientwise nonnegative. At q=0 the assertion is constant in z and the same conclusion is immediate.

## 1. Factorization

Every interval partition has exactly one block containing the distinguished row (also valid if A=0). All other blocks have horizontal sum 0. Thus Q(x,y)=R_A(x) P_A(y). Explicitly, partition according to the number i<=L and j<=R of zero rows belonging to that distinguished block. By the zero-step composition identity on the independent left and right runs,

    P_A(y)=n! sum_{i=0}^L sum_{j=0}^R
       (1-y)_(i+j) (y)_(L-i) (y)_(R-j) /
          [(A+i+j+1)! (L-i)! (R-j)!].

The left/right factors follow by the formal generating function
sum_{k>=1} (1-y)_(k-1) t^k/k! = [1-(1-t)^y]/y:
a sequence of zero-row groups contributes 1/(1-y H(t))=(1-t)^(-y).
This formula also establishes that P_A(y) is polynomial in A of degree at most q for fixed L,R: cancel the factorial ratio term by term.

## 2. Conditioned rank compression and exact cancellation

The fence word is -^L +^A -^R. In the normalized order polynomial rank recurrence [A95, A37](monotone-run-compression-agent37.md), the first minus run from the singleton threshold has factor R_L(t); the initial singleton contributes t. At its end, the lower and upper slot counts are (1,L+1). For a plus run of length A with total extra rank jump h in [0,L], the conditioned factor is

    E_{1,A,0}(t) = R_A(t),
    E_{1,A,h}(t) = sum_{ell=1}^{min(h,A)}
       binom(h-1,ell-1) binom(A,ell) (t)_ell (t+1+ell)_(A-ell).

These are A37's exact conditioned run formulas, not terminal pooling. They follow by summing over available upper slots and then taking the finite difference in their number; the proof is in the cited note. In particular for every ell>=1 in this sum,

    (t)_ell (t+1+ell)_(A-ell) = R_A(t) t/(t+ell).

Since ell<=L, the denominator divides R_L(t). The cancellation therefore yields the degree-L word

    D_{L,ell}(t)=t product_{1<=i<=L, i!=ell}(t+i),

with integer shifts between 0 and L, and D_{L,0}=R_L(t).

After the plus run with jump h, the lower and upper slot counts are (1+A+h,L+1-h). By reflection A37's terminal run formula for the final R minuses is

    W_h(t)=sum_{j=0}^R binom(A+h,j) binom(R,j)
                (t)_j (t+L+1-h+j)_(R-j).

Every shift in W_h is between 0 and L+R-h<=q (for R=0 it is the empty word). The terminal factor is conditioned on h, so multiplying it preserves all rank dependencies.

The rank recurrence for the entire fence thus proves

    n! Omega(t)/[t R_A(t)] =
      D_{L,0}(t) W_0(t)
       + sum_{h=1}^L sum_{ell=1}^{min(h,A)}
            binom(h-1,ell-1) binom(A,ell) D_{L,ell}(t) W_h(t).

The cut-lattice identity gives n! Omega(t)=t Q(t,t). By the factorization in section 1, the quotient on the left is P_A(t); polynomial cancellation is legitimate since t R_A(t) is a nonzero polynomial. Replace t by y. We have an exact separated certificate for Q, rather than only the already-known univariate cap for a three-run fence. Each word has q shifts, integer multiplicity and cap q; the separate horizontal word R_A has cap A.

## 3. Stronger binomial-index positivity

The only A-dependent coefficients in the formula are binom(A+h,j) and binom(A,ell). Vandermonde and the subset-union counting identity give

    binom(A+h,j) = sum_v binom(A,v) binom(h,j-v),
    binom(A,ell) binom(A,v) =
       sum_s binom(A,s) binom(s,ell) binom(ell,ell+v-s).

The second identity counts pairs of subsets by the size s of their union, choosing the first ell-set and then the intersection with the second v-set; out-of-range binomials vanish. All these coefficients are nonnegative integers and s<=ell+v<=L+R=q. For h=0 use ell=0 with coefficient 1. Group terms by s to obtain the asserted A-independent P_{L,R,s}. No rational scaling, interpolation assumption or optimization is involved in this construction.

## 4. Consequence for cross-label aggregation

The exact relation between the two lifts is

    A_B(z,x)=(1-z/B)^q Q(x,z/(1-z/B))/n!.

For each vertical factor y+d, multiplying by 1-z/B transforms it to d+z(1-d/B). The entire q-factor word has coefficientwise nonnegative transform when B>=q. Every horizontal factor x+i also has nonnegative coefficients. Therefore A_B has nonnegative rational coefficients for rational B>=q (nonnegative real coefficients for real B); B=infinity means substitution y=z. This proves the conjecture on all profiles with at most one positive step, including the six-row per-label counterexample (0,1,0,0,0,0).

## 5. Reproduction and limits

Run python3 sims/one_positive_block138.py from the problem directory. The standard-library checker constructs the integer words independently of A and verifies their sums at 4,356 exact (A,L,R,y) points, for every q<=10, all L+R=q, and 0<=A,y<=q. It also checks sparse direct bivariate interval-DP evaluations (x=0,1,3). Both sides have degree at most q in each of A and y at fixed L,R. This finite check confirms the algebra; the argument above covers every q. The general cross-label conjecture for two or more positive blocks remains open; no original-problem count change.
