# Row-residue energy compatibility (Agent 17)

## Theorem (all abelian groups)

Let a difference set have parameters (v,k,lambda), n=k-lambda, and let
v=q d L, where q is prime, gcd(q,d)=1, and q^j=-1 mod d for some j.
Take Q=q^b, b>=1, Q^2 | n. Any abelian group of order v has a
quotient C_q x J of order qd, with J abelian of order d. Project the
difference set to fiber counts c_{x,a} in [0,L].

Optionally use the coprime composite normalization S from
[the composite proof](composite-residue-moments-agent17.md): S is a
product of half-powers p^e with p not dividing qd and
p self-conjugate modulo qd. S=1 is always permitted. All entries
are congruent to u mod S, where 0<=u<S and qd*u=k mod S.
Write c=u+S*w. Put

    h=qd, T=(k-h*u)/S, H=floor((L-u)/S),
    W=n/S^2, N=W/Q^2, Z=(T^2+(h-1)*W)/h, B=Z-T.

Then w has entries in [0,H], sum T, square sum Z, and all its
nonprincipal Fourier norms squared equal W. A92's row-residue
lemma applies unchanged: the norm/valuation argument for
characters nontrivial on C_q gives divisibility by Q, and
inversion on J (order coprime to q) gives

    w_{x,a}=r_x+Q*t_{x,a}, 0<=r_x<Q, t_{x,a}>=0.

Set M=floor(H/Q), Rmax=min(Q-1,H), Rlow=min(Q-1,H-Q).
If M=0 then all rows are constant, impossible since N>0.
Otherwise write K_x=sum_a t_{x,a}, K=sum_x K_x, P=sum t^2.

The trace-residue bounds (A92, independently reconstructed by
A17 in [column proof](column-residue-variance-agent17.md)) give

    N<=P, K<=P<=M*K, P=K mod 2, Q^2 P-Q K<=B,
    K<=min(T/Q,q*M*d), K^2=N mod q.

The exact row trace identity is

    sum_x K_x^2 = q*P-(q-1)*N.                        (1)

This follows by Parseval on the q-1 nontrivial characters of C_q
and on all characters of J. Define the sharp elementary extrema
minSq(s,X)=s*a^2+r*(2*a+1) for X=s*a+r, 0<=r<s,
and maxSq(X,C)=b*C^2+z^2 for X=b*C+z, 0<=z<C
(with maxSq(0,0)=0). Since 0<=K_x<=q*M, equation (1) imposes

    minSq(d,K)<=q*P-(q-1)*N<=maxSq(K,q*M).            (2)

Unlike the earlier trace and column tests, the **full second
moment Z** couples the row residues to P. Let

    U=(T-Q*K)/q=sum_x r_x,
    V=sum_x r_x^2, E=sum_x r_x*K_x.

Expanding every entry gives the exact identity

    Z=q*V+2*Q*E+Q^2*P.                              (3)

At least a=ceil(K/(q*M)) rows have K_x>0. Every such row has
r_x<=Rlow, since at least one entry contains Q. Thus

    0<=U<=(d-a)*Rmax+a*Rlow,
    minSq(d,U)<=V<=maxSq(U,Rmax),
    max(0,q*M*U-Rmax*(q*M*d-K))<=E<=min(Rlow*K,q*M*U).

The lower bound on E follows by subtracting
sum r_x*(q*M-K_x)<=Rmax*(q*M*d-K) from q*M*U.
All upper bounds are termwise inequalities. Substituting these
extrema into (3) gives an explicit integer interval for P:

    ceil((Z-q*Vmax-2*Q*Emax)/Q^2) <= P
    P <= floor((Z-q*Vmin-2*Q*Emin)/Q^2).               (4)

Intersect (2), (4), the trace-residue interval and parity.
The column test also applies to the normalized array t: with
R from the cross-prime norm of sum_a(sum_x t_{x,a}) zeta_q^a,
the column sums have a common residue mod R and the exact
normalized variance constraint. See the column proof.

If all possible K are rejected, no difference set exists in
any abelian group of order v. The argument only uses
self-conjugacy modulo d, hence it does not require J cyclic.
The lower bound on K is the maximum of 0, ceil(N/M),
ceil((Q^2*N-B)/Q), and ceil((T-q*d*Rmax)/Q). The upper bound
is the minimum of floor(T/Q), q*M*d, floor(B/(Q*(Q-1))).
All intervals use integer arithmetic; skipping a candidate when
the preliminary normalization itself fails is conservative.

## Exact additional census

The pinned GSI tables are the same two immutable inputs as in
the earlier composite scan. Remove all 275 previously certified
all-abelian parameter triples (A92 28, A17 column/marginal 28,
A17 composite 219). The new test finds 74 additional distinct
cyclic-table undecided triples, and no new abelian-table rows.
Of these 73 use S=1 and one uses a nontrivial S. For each
triple the conclusion is group-independent. The literal
certificates are in [CSV](../sims/row_residue_energy_certificates_agent17.csv);
[stdlib replay](../sims/check_row_residue_energy17.py) checks each
certificate and can independently reproduce the pinned census.
No numerical optimization or unverified solver is required.

For example, (10465,2944,828) has q=23,d=13,Q=23,S=1,L=35,
N=4. K ranges from 4 to 55. All four root-residue candidates
in this interval violate the combined P interval.

## Scope

These are additional exclusions relative to the frozen table
and preceding repository certificates. The algebraic inputs
are classical; historical priority of these individual triples
and the exact combined inequality is not established.
The general Lander conjecture remains open. This theorem and
certificate set require independent mathematical review.
