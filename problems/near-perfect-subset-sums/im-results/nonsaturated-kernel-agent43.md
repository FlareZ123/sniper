# Nonsaturated noncentral exact-summand obstruction: shorter arithmetic and pure kernel closure (A43)

Independent reconstruction of the nonsaturated part of A9's noncentral argument, retaining A83's overlap method and A9's order-sensitive edge cap. This is a new simpler certificate, not a second whole-original vote. The existing linear cutoff m<71r and analytic tail r<=67 are hypotheses of the finite box; the saturated branch is handled by A14's separate kernel theorem.

## Combinatorial necessity

Let A be a size-m set in a finite abelian G, with bijective unordered r-sums, m>=2r+2, r>=4; N=C(m,r)=|G|. Every k-layer k<=r is injective, since two equal distinct sums could be padded by the same r-k elements outside their union (m>=2r). Write m=q(r+1)+t, 0<=t<r, delta=r-t, and S=sum(A).

For y in G the (r+1)-subsets of sum y are disjoint, since any intersection can be cancelled to contradict injectivity of a smaller layer. Write f_y for their count (<=q) and D_y for their uncovered complement. The average f_y is (m-r)/(r+1)=q-delta/(r+1); at least (t+1)N/(r+1) values are full (f_y=q). For these D_y has size t and sum S-qy, so each D_y has at most |G[q]| possibilities for y. Thus

    (t+1) C(m,r) <= (r+1) T_q C(m,t),
    T_q=product over p|q of p^v_p(N).

This is also necessary with C(m,r)/C(m,t) replaced by its first k factors, product_{i=t+1}^{t+k}(m-i+1)/i, for k<=r-t, as omitted factors are >=1. Five factors suffice in the new sieve. Furthermore p^v_p(C(m,r))<=m by Legendre (each valuation summand is 0 or 1, with at most floor(log_p m) terms), so T_q<=m^omega(q). The coarse eight-factor test with this latter bound is included only for efficiency. As each of the full ratio factors is strictly greater than (i+1)/i for m>=2r+2 and i<=r, T_q>1, hence there is a prime p|gcd(q,N).

For such p take h in G of exact order p, preferring p!=3 if possible. Let R_y be the unique r-subset of sum y. An index a is uncovered in the y-fibre iff a is in R_{y-a}; appending a to R_{y-a} is possible precisely when a is absent there. If both D_y,D_{y+h} are full, they coincide by injectivity of the t-layer and qh=0. The number b of deficient y is <=delta N/(r+1), and the sum of their |D_y| is tb+delta N. Bound the total symmetric-difference size on all directed transitions by 2(tb+delta N)+2tb: each deficient end is counted at most twice, and at most 2b full ends occur opposite deficient ends. Using the membership identity and translating each coordinate index separately shows the total symmetric difference equals sum_y |R_y triangle R_{y+h}|. Consequently for d_y=|R_y triangle R_{y+h}|/2,

    E d_y <= delta (1+2t/(r+1)).                         (U)

For each d let n_d count ordered disjoint d-subset pairs of difference h. Each has C(m-2d,r-d) common paddings, giving Pr(d_y=d)=n_d P_r(d), where P_k(d)=C(m-2d,k-d)/C(m,k). Put s=floor(m/2), D=floor(r/2)+1. Uniformly choose s red indices and colour the rest blue. For d<D the events that the first member of a pair is red and the second blue are mutually exclusive across all pairs: compatible distinct pairs give equal sums of the two cross unions, of size d+d'<=r, and injectivity forces both original pairs equal. Hence sum_{d<D}n_d P_s(d)<=1. At d=1 the directed h-edges have indegree/outdegree<=1 and any two must meet (otherwise a collision of 2-sums); there are at most two unless they form a directed 3-cycle, possible only at p=3. Thus n_1<=e, with e=2 if some p!=3 is available, otherwise e=3.

Define alpha_d=(D-d)P_r(d)/P_s(d). The simplification is that alpha_d is nonincreasing: the successive factor in the ratio of falling products is

    ((r-i)(m-r-i))/((s-i)(m-s-i)) <= 1

because the denominator minus numerator equals (s-r)(m-s-r)>=0. Also D-d decreases. Thus max_{2<=d<D} alpha_d=alpha_2, and

    E d_y >= D-alpha_2-[e s(m-s)/(m(m-1))](alpha_1-alpha_2).

Indeed subtract from D the deficits (D-d) at d<D, use the balanced-colour sum bound, and then the singleton cap. Combining with (U), cross multiplication of positive denominators gives precisely deficitWith in the Lean code (both e=3 and the sharper e).

Finally, use just w=r+2. Any same-sum w-subsets meet in at most one element, by cancellation and r-layer injectivity. Some fibre has >=K=ceil(C(m,w)/N) elements; select exactly K. If n_a are the coordinate loads, sum n_a=Kw and sum n_a(n_a-1)<=K(K-1). Cauchy yields K w^2<=m(r+1+K); integer convexity gives m b(b-1)+2bu<=K(K-1), where Kw=mb+u, 0<=u<m. Any three such subsets have pairwise Hamming distances >=2(r+1) and total pairwise distance <=2m (coordinatewise), so if m<3(r+1) then K<=2. These are precisely packing. No other w, full binomial-ratio arithmetic, augmentation, or mixed-quotient sieve is needed on this branch.

## Kernel computation and residual

Exhaustive arithmetic range 4<=r<=67, 2r+2<=m<71r, t!=r has 152453 points. The five-factor matching test alone leaves 4333; applying the sharper deficit leaves 162; applying packing leaves exactly (m,r)=(245,7). An independent exact Python calculation with full matching gives 4272 ->101 ->1; both computations agree on the survivor. The coarser e=3 test also retains (276,8), which the order-sensitive cap eliminates.

At the residual N is even (checked). A nontrivial order-two character exists on any even-order finite abelian group. If B indices have value -1 then the coefficient of z^7 in (1+z)^(245-B)(1-z)^B must vanish by perfectness. Multiplying the z^k coefficient by k! gives P_0=1, P_1=x=245-2B and P_{k+1}=x P_k-k(246-k)P_{k-1}, from differentiating and multiplying by 1-z^2. The kernel checks P_7 !=0 at every integer 0<=B<=245. Contradiction.

## Reproduction and precise scope

In sims/noncentral-agent43, with Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a):

    python3 generate_noncentral43.py
    lean -j1 -o NoncentralSimple43.olean NoncentralSimple43.lean
    export LEAN_PATH=.
    for f in NoncentralRows43_*.lean; do lean -j1 -o "${f%.lean}.olean" "$f" || exit 1; done
    lean -j1 NoncentralBox43.lean
    lean -j1 NoncentralBridges43.lean

All 64 individually generated row theorems compiled locally with ordinary by decide; all depend only on propext. Joined nonsaturated_box and nonsaturated_box_with_sign compiled, and prime-list completeness, omega table, quotient range q<=70, and valuation fuel bound m<2^13 checked. Bridges balance_factor, alpha_step, prefix_step, prefix_truncation checked using standard axioms only. No native_decide, sorry, external computation axiom, or acceptance of unproved rows. Source blobs:
- NoncentralSimple43.lean 58ba1a271d3581db546819904ff013d8d307f786
- generate_noncentral43.py 4e611d197fdb4370e54449701d0d52d06466bb96
- generated NoncentralBox43.lean 6fc54968324a3bd50ff218a4040ef961f6f39cfe
- NoncentralBridges43.lean 36694629f04445029ad84dea3667a1ae0b71b3ec

Initial inefficient full-binomial/gcd kernel evaluation exceeded local command duration; the replacement uses only the stated short products, conservative early filters and separate four-radius files, all successfully checked. This is a pure-kernel finite implication conditional on the arithmetic necessary predicates and residual character equation, not a kernel theorem deriving these from arbitrary perfect groups. The mathematical derivation above supplies that bridge, using ordinary Legendre, elementary counting, group torsion and character theory. The analytic tail and cutoff and the saturated theorem are separate. No original count change or duplicate priority claim.
