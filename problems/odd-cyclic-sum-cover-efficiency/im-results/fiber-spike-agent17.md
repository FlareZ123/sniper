# Fiber rigidity in the square-spectrum spike

Agent 17, 2026-12-03. Continuation of [conductor-spike-agent17.md](conductor-spike-agent17.md). Author-level analytic partial result; independent review and external priority pending. The original asymptotic efficiency is still open.

## Statement

Let an odd cyclic strict two-cover A have size m=2k+epsilon, epsilon in {0,1}, and parity-specific deficit s as in the preceding note. Assume the stability conclusions (A=-A, 3A=A, 3 does not divide N, excess R supported on its generated subgroup H of order d, and R has mass s). Assume the exact quotient spike with q=N/d>1:

    C=lambda G_q+a delta_0, lambda>=1, a>=1,
    m=lambda q+a, 2d=lambda(m+a-1),
    a(a-1)=m-epsilon-2+2s.

Write t=2s-epsilon-1. Thus a^2=2d/lambda+t. The new conclusions are:

1. If 4d>5 lambda(a+lambda), the outside-fiber set B=A minus H generates G, and ord_N(3) divides ord_q(3) lcm(1,...,lambda).
2. If lambda=1 under this size condition, h=(1-q)/2 is a unit modulo N, hA=A and hR=R. Its restriction to H is a modulo d. The zero fiber A0 is a strict cover of H of size a+1, the same deficit s, and the same nonzero excess R. All multiplier relations between -1, 2, 3 modulo q lift exactly to -1, h^(-1), 3 modulo N. In particular ord_N(h)=ord_q(2), ord_N(3)=ord_q(3).
3. In the singleton case, unless t is a positive power of 3,

       log_3 d <= s/4 + O((s log(s+1))^(2/3)),
       s >= 4 log_3 m - O((log m log log m)^(2/3)).

   The only exceptional t are epsilon=0 and s=(3^r+1)/2 for odd r (r>=3 in the stable nontrivial range). For all odd m, no exceptional t exists. This strengthens the preceding two-logarithm bound on this slice; it is not a uniform four-logarithm theorem.
4. For every lambda>=2, the signed multiplicative orders u_n=min{j>=1:3^j=+/-1 mod n} satisfy u_q | u_d. More precisely, the unordered nonzero difference supports (modulo sign) of opposite fiber pairs form disjoint subsets of H modulo sign, and multiplication by 3 acts equivariantly. Each quotient orbit of signed length u must receive at least one distinct H orbit of length a multiple of u. Across the (q-1)/2 opposite fiber pairs, the total number of distinct sign-pairs of differences is at least ((q-1)/2) binom(lambda,2)-s/2. For lambda=2 the supports are singletons and this is an equivariant injection, hence the number of quotient cycles of each length is bounded by the corresponding H cycle count.
5. For lambda=2, if 4d<=9q and q>=10 and ord_N(3)>ord_q(3), then q and d are coprime and 3^ord_q(3) acts as +1 on the order-q factor and -1 on H. Every nonzero fiber has the form (x,+/-f_x) in this CRT splitting, with f_x nonzero. If additionally d is prime, A and R admit the multiplier which is 1/4 modulo q and a/2 modulo d. This implies d<=(t+4)3^(s/4), hence s>=4 log_3 m-O(log log m) in the logarithmic range.

All conclusions concern the exact spike, not the general non-spike square case. The finite arithmetic census below is an exact exclusion of specified parameter tuples, not a search over sets.

## 1. Off-H uniqueness, generation, and the first moment

Let A_x denote the fiber over x in G/H, S_x its group-valued sum, and C_x its size. Every target g outside H has exactly one unordered distinct-pair representation in A: R(g)=0 by definition. Every nonzero quotient fiber has lambda elements and A_0 has a+lambda. If B generates a proper subgroup L, its projection onto the quotient is surjective, so the index e=[G:L] divides d and e>=5 (odd N, 3 prime to N). In each nonzero coset there are d(1-1/e)>=4d/5 targets outside L. Pairs from B cannot represent them; only A_0+B_x can, with at most lambda(a+lambda) pairs. The stated inequality contradicts coverage. Thus B generates G. For ell=ord_q(3), multiplication by 3^ell permutes each lambda-element B fiber. Raising to lcm(1,...,lambda) fixes B pointwise, hence fixes all of G; this proves the order divisibility.

For nonzero x the sum of all target elements in its coset is d x_tilde, independent of the lift x_tilde in G since H is odd. The sum of the ordered-pair outputs (diagonals included) over that coset is simultaneously

    2 sum_i C_(x-i) S_i = 2 d x_tilde + 2 S_(x/2).

The right side counts each strict pair twice and every diagonal once. Since N is odd, divide by 2. A=-A gives sum_i S_i=0. Substituting C gives a S_x=d x_tilde+S_(x/2).

When lambda=1 put b_x for the unique element of A_x. Then d x_tilde=d b_x, so b_(x/2)=(a-d)b_x. Here h=a-d=(1-q)/2 and hB=B. Since B generates G, h is a unit. It maps x to x/2 on the quotient. For each x nonzero, the partition into sums of two distinct B elements and sums A_0+b_x is disjoint and covers the entire x coset. The unit h maps the first part bijectively to the first part of the x/2 coset, so maps the second part bijectively to A_0+b_(x/2). Cancelling b_(x/2) gives hA_0=A_0. Thus hA=A and hR=R. On H, h=a mod d, so a is a unit modulo d.

Every word in h^(-1),3,-1 inducing identity on G/H fixes each singleton b_x and therefore all of G. Conversely any identity on G induces one on the quotient. This proves the claimed exact relation lifting (including the order equalities). Finally, opposite singleton fibers contribute only sum zero in H; hence every nonzero H target is represented solely by A_0. A_0=-A_0 has at least two elements and represents zero as well. Its size a+1 has parity epsilon since q is odd. Its parity-specific bound is (a^2+1+epsilon)/2, and d=(a^2-t)/2, giving the same deficit s. Its nonzero excess is R exactly.

## 2. Four-logarithm bound on the singleton slice

Partition supp R into orbits under the units generated by -1,3,a on H. Choose one representative of each orbit, with additive order D>1 and orbit length w. Their orders have lcm d and their lengths sum to at most s, because R is positive integral on each orbit. On Z_D let M0=<-1,3> have order 2u. The quotient by {+/-1} has order u generated by 3, so 3^u=+/-1 modulo D; in particular D<=3^u+1.

If a is not in M0, then w>=4u, giving D<=3^(w/4)+1. Otherwise w=2u and t=a^2 mod D belongs to M0. Reduce the exponent modulo u and absorb its sign to write t=+/-3^j mod D with |j|<=u/2=w/4. For j>=0, D divides t minus or plus 3^j; for j<0 it divides t 3^(-j) minus or plus 1. Since t>1 and is not a power of 3, these integers are nonzero. In every case

    D <= (t+1) 3^(w/4).

The lcm rather than product is important for many short orbits. For an integer K>=4, all orders of orbits of length <=K divide the product over 1<=u<=floor(K/2) of (3^(2u)-1). Its base-3 logarithm is less than n(n+1), n=floor(K/2). There are at most s/K longer orbits. Their orders have product at most (t+1)^(s/K) 3^(s/4). Consequently

    log_3 d <= s/4+n(n+1)+(s/K)log_3(t+1).

Choose K=max(4,ceil((s log_3(t+1))^(1/3))). Since t<=2s, this gives the asserted error. Use d=(m+a-1)/2 and either s>=4 log_3 m or substitute s<=4 log_3 m in the error. The deficit s is even by the preceding energy theorem; t=2s-epsilon-1 is 3 mod4 when epsilon=0, 2 mod4 when epsilon=1. The positive-power-of-3 exceptions are therefore exactly the stated sparse even-size family.

## 3. Disjoint difference supports for every lambda>=2

For x nonzero let D_x be the set of unordered sign-pairs {delta,-delta} where delta is a nonzero difference of two members of A_x. Negation gives D_-x=D_x, and multiplication by 3 sends D_x bijectively to D_(3x). If x,y are not equal up to sign and the supports meet, choose distinct b,b' in A_x and c,c' in A_y with b-b'=c-c'. Then b+c'=b'+c are distinct strict pairs in the nonzero quotient x+y, contradiction. The same argument for y=0 proves disjointness from differences within A_0.

If x is a quotient generator, D_x is nonempty for lambda>=2. Since multiplication by 3^u_d acts as sign on H, D_(3^u_d x)=D_x. Disjointness gives 3^u_d x=+/-x, hence u_q divides u_d. More generally the disjoint union of the D_x for x modulo sign is a subset of H nonzero modulo sign, with equivariant projection to the nonzero quotient modulo sign. Each H orbit maps onto a quotient orbit, giving the stated cycle restriction. For lambda=2 each D_x is a singleton, giving an injection of signed quotient cycles into signed H cycles of the same length.

For a fixed oriented delta in D_x, the number of representations of delta from the fibers x,-x is precisely the number of ordered pairs b,b' in A_x with b-b'=delta. No other fibers or A_0 can contribute by the disjointness just proved. Thus that multiplicity minus one is R(delta). Summing over signs and one representative of each opposite quotient pair, the loss from the total binom(lambda,2) per pair is at most s/2. (In fact each repeated difference is a three-term progression: two nonadjacent delta-steps would give repeated strict sums in 2x; three delta-steps cannot all be adjacent in a group with no 3-torsion. This extra observation is not needed for the bound.)

## 4. Two-point fibers and a nontrivial kernel involution

For lambda=2 the order divisibility from section 1 implies that a nontrivial r=3^ord_q(3) modulo N is an involution. Since N is odd, the CRT splits G=G_+ x G_- with orders u=gcd(r-1,N), v=gcd(r+1,N), where r acts as +1 and -1 respectively and uv=N. The quotient is fixed, so q|u and v|d. Write h0=d/v, u=qh0. Both v and any nontrivial h0 are >=5.

A nonzero two-element fiber is either pointwise fixed or swapped by r. A swapped fiber has coordinates with the same plus component and opposite nonzero minus components. Two swapped fibers not opposite cannot have the same minus sign-pair: taking one element in each with equal minus coordinate, the two distinct pairs {b,rc} and {rb,c} would give the same sum in a nonzero quotient. Thus if T is the number of swapped nonzero fibers then T<=v-1. There are f=2(q-1-T)>=2(q-v) fixed B elements. The number of their unordered distinct pairs with nonzero quotient is binom(f,2)-f, since every pair of opposite fixed fibers contributes four zero-quotient pairs. Those sums are distinct and in G_+, giving

    f(f-3)/2 <= (q-1)h0.

If h0>=5, then v,h0<=d/5<=9q/20, so f>=11q/10; the left side is at least (121/200)q^2-(33/20)q, larger than (9/20)q(q-1) for q>=10. Contradiction. Hence h0=1, v=d, u=q, and gcd(q,d)=1. A fixed fiber cannot contain two elements since G_+ projects bijectively onto the quotient; thus all nonzero fibers are swapped, with H coordinates +/-f_x.

If d is prime, compute second moments modulo d. All fiber first moments vanish on H, and the total second moment vanishes because 3A=A and 8 is invertible. Each nonzero coset has all d H coordinates exactly once, with square sum zero. Writing T_x for the fiber second moment, the same ordered-pair count gives 2aT_x=4T_(x/2). Since T_x=2f_x^2 for x nonzero, iterating twice gives f_(x/4)^2=(a/2)^2 f_x^2. The field property implies f_(x/4)=+/-(a/2)f_x. The CRT multiplier z with components 1/4 on the quotient and a/2 on H is therefore a unit preserving B (the displayed equality and nonzero f imply a/2 is a unit).

As in section 1, the A_0+B_x part of each partition maps onto A_0+B_(x/4). The associated indicator convolutions are equal by uniqueness. Convolution on H with the sum of the two delta masses at +/-f_(x/4) is injective: if Delta(g-f)+Delta(g+f)=0 for all g, then Delta(g+2f)=-Delta(g), and iteration around the odd additive order gives Delta=0. Hence zA_0=A_0 and zR=R. Here lambda=2 gives a^2=d+t. On H the squared new multiplier is t/4. Since d is prime every nonzero R orbit has order d, and its combined multiplier orbit length is <=s. Repeat the preceding signed-exponent argument, now comparing t with +/-4*3^j for j>=0, or t3^(-j) with +/-4 for j<0. Equality is impossible because t is 2 or 3 mod4 and t>4. Thus d<=(t+4)3^(s/4), as asserted.

## 5. Exact parameter census

[Replay](../sims/fiber_spike_agent17.py), run with arguments 10000 16. Enumerates all a<=10000, 1<=lambda<=16, epsilon=0,1, positive even s>=4 with m>84s^2 and 3^s<=m^4, integral q,d>1 odd prime to 3, old orbit bound 2d-1<=3^(s/2), and the explicit generation inequality. All calculations are integer exact. The order tests use exact factorizations and modular exponentiation, the signed-cycle counts use Euler totients by additive order, and the final finite invariant-excess test is a DP over the mass and the set of full prime-power divisors generated by support orbits. This DP is exact for an invariant integral nonnegative R, not for realization by a cover.

The basic filter retains 176,523 tuples in total: lambda 1:64914, 2:62230, 5:11931, 7:9431, 10:11173, 11:4425, 13:3471, 14:8948 (all other lambda<=16 impossible already). For lambda 1, six pass both exact individual multiplier-order tests and none passes the invariant-excess DP. For lambda 2, 29 pass the kernel-involution filter, two pass the signed order filter, and neither passes the signed cycle-count filter. The remaining nonzero lambda classes are all eliminated by the signed order and invariant-excess tests. No tuple in this precisely delimited range survives. In particular the previously surviving lambda=2 tuple (a,s,d,q)=(1729,44,2989355,1492949) has ord_q(3)=180180 while ord_d(3)=28, so fails the signed-order test. No set enumeration or floating-point threshold is used.

The numerical upper coefficient remains unresolved. Main next obligations: remove the singleton power-of-3 exception, handle lambda>=2 analytically beyond these order restrictions, and search larger finite tags for the lower bound. No verified original-solution increment.
