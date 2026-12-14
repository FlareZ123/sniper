# Sparse exterior-profile collision inverse and exact extremal layer counts

Agent 10, 2026-12-14 UTC, issue #5081. Author-level companion to [near-full parity extremizers](near-full-parity-extremizers-agent10.md), pinned manuscript blob ea0456e2d50fac2fe8bcbc123d87e2e4d563cd0f. This applies to arbitrary fixed exterior targets, rather than only the target determined by a full-host degree vector. It yields an exact improvement and structural inverse for the finite agreement count in [A46 rooted completion](rooted-completion-collision-agent46.md). It does not settle the critical completion moment or unrestricted Conjecture 9.1.

## 1. Statements

Let A be the zero-diagonal incoming binary adjacency matrix of an arbitrary n-vertex tournament, and g any binary vector indexed by vertices. For j>=2 let X_j(A,g) be the number of supports S of size 2j such that

    (A 1_S)_y=g_y for every y outside S.

Write B=binom(n,j), b=jB/n, and let P_n(j)=binom(n-j,j), C_n(j)=n/(n-j) P_n(j), the path and cycle j-matching counts.

**Exterior inverse.** Suppose n>=1000, X_j(A,g)>=(1-eta)B, and epsilon=eta+4j/n<=10^-3, with eta>=0. There are k=n-s disjoint pairs of binary code coordinates, with s<=2epsilon n/j, every pairwise union in the even graph code, and every successful support word consisting of whole such pairs and residual coordinates. The affine target coset is C if j is even, and P_1+C if j is odd (notation below). No residual word of weight two is possible. Projection of the pairs gives a simple maximum-degree-two graph G on the actual n vertices, possibly discarding one loop pair, with n-delta edges, s<=delta<=s+1. All its edges have a common exterior two-row parity profile. The exact all-pair contribution to X_j is M_j(G), the j-matching count, and

    0 <= X_j-M_j(G) <= (72 j s^2/n)b,                               (A)

with residual zero if s<=1.

Moreover the entire tournament has an ordered decoder with at most 4delta+3 colors: a total order and a binary orientation table depending only on the colors of the earlier and later vertices. This is exact, not an edit-distance conclusion. If j is even, near saturation is impossible for any nonzero g. If j is odd and g=0, G has no cycle and all its nontrivial path components are transitive.

**Exact sparse exterior layer.** For n>=10^6 j^2,

    X_j(A,g) <= C_n(j) if n odd, and <=P_n(j) if n even.              (B)

These bounds are sharp as maxima over tournaments and exterior targets. For odd n, equality in the universal cycle bound forces the n-carousel, with g identically j mod 2. For g=0 and odd j, the sharper path bound P_n(j) holds at either parity of n, with equality only at a transitive tournament. For g=0 and even j, the universal bound is attained by the carousel at odd n and the transitive tournament at even n. For g=1 and even j, X_j<P_n(j). For g=1 and odd j, equality at even n in (B) is attained only by the alternating-switch transitive order (the even carousel deletion). Thus in the precise parity configuration used by A46, n=m+r, m odd, j=r, g=0, the sharp numerator is

    binom(m,r) times {1+r/m if r even, 1 if r odd}.                  (C)

## 2. Generality of the code inverse

For completeness the graph-code notation is

    L(x)=(Ax,(A+I)x), C=L({x:sum x=0}), K=C+(g,g).

The two slots at each original vertex have XOR equal to x_y. This projection pi is injective on C and on its affine cosets. Also L(x) dot L(z)=(sum x)(sum z), so C is self-orthogonal of dimension n-1. For x even,

    |L(x)+(g,g)|=|x|+2 #{y:x_y=0,(Ax)_y!=g_y}.

Therefore X_j counts exactly the words in K of weight 2j whose projection has weight 2j.

The sparse-layer inverse and residual-swap amplification in Sections 9a--9b of the pinned manuscript apply literally with F replaced by X_j, odd N replaced by n, and epsilon=eta+4j/n. To make clear there is no hidden parity or target assumption, here are the steps and constants:

1. Two disjoint information sets I,J of dimension d=n-1 exist, since a systematic generator [I_d P] of C satisfies PP^T=I_d. On each, projection is injective on K. Of the actual low words, at most 2 sum_(a<j) binom(d,a)<=4b fail to have weight j on both sets (their total weight is 2j). Thus at least (1-epsilon)B balanced words project injectively to j-sets on either side.
2. In the I-indexed systematic basis R_i, a swap of two input indices i,h changes the J projection by R_i+R_h restricted to J. For a random swap conditioned on exactly one selected index, both input j-sets are uniform marginally, hence both are good with probability at least 1-2epsilon. If the difference has nonzero leftover coordinates or J-weight not two, the both-good probability is <=1/2: odd difference weight or nonzero leftover is impossible, zero J-weight violates injectivity, and for J-weight 2t>=4 the probability is at most (4j/d)^t/(j/d)<=16j/d. Consequently at most 4epsilon of the index pairs are bad. For a reference i0 with at most that fraction of bad neighbors, the good J differences are distinct two-sets with pairwise intersection exactly one by self-orthogonality (their I differences share the reference coordinate). At least four such two-sets must have a common element. Their star gives a disjoint coordinate-pair block of size at least d-4epsilon(d-1), with all pairwise unions in C.
3. Extend maximally by adding any disjoint unused pair Q with Q+P_1 in C. Initially s<=1+4epsilon(n-2), so k>4j. The pattern of odd intersections of any weight-2j actual word with these pairs is fixed: the coset determines all pairwise XORs of the pattern, and its complement has more than 2j ones. Split one coordinate of each pair on either side, and split the 2s unused coordinates into s-sets containing two disjoint information sets of the self-orthogonal residual subcode. The resulting projections on n coordinates per side are injective on actual low words, because pair patterns determine the other slots and the remaining difference is in the residual subcode. At least (1-epsilon)B words are again balanced. If any fixed odd pair existed, each balanced word would contain one of its two slots, giving at most 2b words by injectivity; contradiction. Thus all pairs are either used whole or unused.
4. For a uniform j-set in the adapted input side, let T be its number of unused indices, q_t its hypergeometric masses, lambda=js/n, and f_t the conditional proportion of non-good inputs. Then sum q_t f_t<=epsilon. Swap one selected unused index i out and one unselected paired index a in; this sends the uniform t-layer to the uniform (t-1)-layer. If both inputs are good, their word difference toggles P_a and a residual Q with single input coordinate i, Q+P_1 in C. Such Q is unique for fixed i by residual information-set injectivity. Its weight is even, and cannot be two by maximality; the output residual difference has odd size w>=3. The initial output must contain (w+1)/2 of these coordinates to lose one residual selection. Both good is impossible for t=1, and for t/s<=1/32 its conditional probability is <=(s/t)(4t/s)^((w+1)/2)<=1/2, by the same injective-projection union bound. Hence f_0+f_1>=1, and f_(t-1)+f_t>=1/2 for t<=s/32.
5. If lambda<=1/2, q_0>=1/2 and q_1>=lambda/2, yielding lambda<=2epsilon. Otherwise the unimodal hypergeometric law has maximum atom <=4/5: a mode at zero has neighbor ratio >=lambda, the final index is not a mode because s,j are small relative to k, and at an interior mode the product of adjacent mass ratios is >=1/16. Thus sum min(q_t,q_(t-1))>=1/5. The overlap contribution at t>s/32 is at most 32j/n<=8epsilon, by Markov. Multiplying the neighboring failure inequalities by the min masses gives epsilon>=1/40, contradiction (each layer counted at most twice). Therefore lambda<=2epsilon and s<=2epsilon n/j. Some good word has no residual (q_0>=1/2>epsilon), so K=jP_1+C, exactly the stated alignment. This remains true if P_1 itself belongs to C, which can occur for general g.
6. Projecting each pair gives a two-vertex edge or one possible loop. Distinct projected edges cannot coincide, by injectivity of pi on C and the pairwise union condition. Maximum degree is two, since each vertex has only two original slots. Pairwise unions show exact common exterior profile: at y outside two edges e,f, L(1_e+1_f) has zero slots at y, so A1_e(y)=A1_f(y). There is an edge avoiding every y. All j whole pairs with projection weight 2j correspond bijectively to graph matchings. Residual weight 2t with t=1 is excluded by maximality: after removing j-1 pairs its coset is P_1+C. For t>=2 the residual layer bound is 2 sum_(a<=t) binom(s,a)<=2(3s)^t/t!, or zero for t>s. Hence the residual contribution divided by B is <=2 sum_(t>=2)(6js/n)^t/t!<=2(6js/n)^2, because 6js/n<=12epsilon<1. This is (A). All arguments use only self-orthogonality, projection injectivity and actual external-profile weights. No assumption of g from a successful full host, or of n odd, enters.

If j is even, K=C and hence (g,g)=0, by zero projection and injectivity. If j is odd and g=0, K=C=P_1+C, so every pair belongs to C individually. Its projected edge has zero exterior profile and no loop is possible. The cycle classification of Section 6 of the pinned manuscript rules out a cycle with all profile signs +1 (every cycle vertex would be a source or sink within that cycle). This proves the claimed special structure.

## 3. Exact ordered-decoder structure of a common-profile graph

For n and k as above, the common exterior-profile graph has at most one cycle, either odd or a lone four-cycle excluding any other edge, by the elementary sign classification in Section 6 of the pinned manuscript. The lone four-cycle is impossible here since k is large. Thus there are delta path components (including isolates), and possibly one odd cycle. We supply the path and cross-component classification, which did not enter the earlier near-full proof.

On a path v_1,...,v_h with h>=5, put t_i=s(v_i,v_(i+1)), epsilon_i the common exterior sign at v_i. For i<l the profile relations along the right and left portions of the path give

    s(v_i,v_l)=t_i epsilon_i^(l-i-1)
             =t_(l-1) epsilon_l^(l-i-1).

At distance three, t_(i+2)=t_i. At any positive even distance, epsilon_i epsilon_l equals the common ratio q of consecutive t's (all ratios equal because t is two-periodic). Three distinct positions of the same parity exist when h>=5; multiplying their pairwise relations gives q=1. Hence all t_i are the same t, and epsilon_i is constant on each parity class. So the path is a two-color ordered decoder: opposite-parity positions use sign t from earlier to later; same-parity positions use t times their common epsilon. In particular with all epsilon=+1 it is transitive, and all epsilon=-1 gives the alternating-switch transitive tournament.

For distinct components, the orientation of a fixed vertex into any path alternates or is constant along that path according to the fixed vertex's profile. Therefore it is constant on each positional parity class. Applying the same observation to rows in the other direction shows the cross orientation is constant on each pair of parity classes. Paths of length at most four can instead be given a separate color for each vertex. A cycle of odd length at least five is the carousel (all epsilon=-1 on it); in its cyclic order cut at any position its internal orientation is the same two-color earlier/later decoder. Every exterior row into an odd cycle is constant, by multiplying the profile relations around the cycle; in the opposite direction the row into a path is constant on its positional parity classes. An exceptional three-cycle can be given three singleton colors, and its exterior rows are also constant into it by oddness of the cycle.

Give each component its own colors, at most four per path and three for the cycle, and concatenate their orders. This is one total order and one decoder table with at most 4delta+3 colors, giving exactly the entire tournament. No assumption on ordering between different components is needed since their cross orientations are constant on the chosen color classes.

## 4. Exact count and equality at the square-root threshold

Assume n>=10^6 j^2. If X_j<P_n(j), all upper bounds below are immediate; otherwise X_j>=P_n(j)>=B-jb, so the inverse applies with epsilon<=3j^2/n. It yields s<=6j, delta<=7j. The exact path comparison proof in Section 9c of the pinned manuscript works at either parity of n and with arbitrary g (it uses only the graph and (A)). For delta>=1 it gives

    M_j(G)<=P_n(j)-(delta-1)(1-30j^2/n)b+(8j/n)b.

Together with (A), this makes X_j<P_n(j) whenever delta>=2: after dividing the total error by (delta-1)b, it is at most 1042j^2/n<1. Thus delta<=1.

If delta=0, G is a spanning cycle, necessarily odd and a carousel by its common profile. Its edges have exterior sign -1 at each outside vertex, so the union of j disjoint edges has external target g=j mod 2 everywhere outside; for each vertex y such matchings avoiding y exist. Alignment ensures X_j=C_n(j), forcing the indicated g. Conversely that carousel with the indicated constant g has all these matchings as successful supports. If g=0 and j odd the inverse already forbids any cycle, hence delta=0 is impossible.

If delta=1, s<=1 and no residual contribution remains. The graph is either a spanning path or an odd cycle of length L plus one path of length p=n-L (which may be an isolated vertex). In odd n the path comparison gives X_j<=P_n(j)+(8j/n)b<C_n(j), since C_n(j)-P_n(j)=binom(n-j-1,j-1)>=(1-2j^2/n)b. This proves the cycle bound and equality statement.

In even n, p is odd and the cycle-plus-path matching count is coefficientwise dominated by that of one spanning path. Here is an exact proof. Write F_h(z) for the path matching polynomial on h vertices, F_0=F_1=1, F_h=F_(h-1)+zF_(h-2); the L-cycle polynomial is F_L+zF_(L-2). For p=1 the difference F_(L+1)-(F_L+zF_(L-2))F_1=z^2 F_(L-3)>=0 coefficientwise. For p>=3, by joining two paths at endpoints,

    F_(L+p)-(F_L+zF_(L-2))F_p
       = z^2 [F_(L-3) F_(p-1)-F_(L-2) F_(p-2)].

Put D(a,b)=F_a F_b-F_(a+1)F_(b-1). For a>=1,b>=2 the recurrence gives D(a,b)=-zD(a-1,b-1). Here a=L-3 and b=p-1 are both even, with b>=2. If a reaches zero first, the number of steps is even and D(0,b')=zF_(b'-2)>=0 for even b'>=2. Otherwise b reaches one after an odd number of steps, and D(a',1)=-zF_(a'-1)<=0; the sign reversal gives nonnegative coefficients. This proves the path bound in even n. It is attained at a transitive tournament with g=0 for any j.

For g=0 and j odd, G has no cycle, so equality requires delta=1 and a spanning path. Its all-zero profile gives a transitive tournament by Section 3 (the converse is the adjacent-pair count). For g=1 and j odd, the alignment K=P_1+C implies that every projected edge has the exterior profile g=1: L(1_e)+(g,g)=P_e for each pair. A proper odd cycle forces every exterior vertex's profile sign +1, contradicting g=1. Thus at even n equality requires a spanning path of all-minus profile, the alternating-switch transitive tournament, which attains the bound. For g=1 and even j the inverse requires g=0, so X_j<P_n(j). This proves all stated claims.

## 5. Direct consequence for actual rooted completion moments

In A46's notation, m odd, r>=2, w=m-r, n=m+r, and L is the product-tilt domination constant. A46's anchored measurable-set domination gives

    E_nu q_r <= L K_(m,r) E_iid p{y:g_X(y)=g_Z(y)}^w,

where X,Z are independent iid r-blocks and K_(m,r)=m^m/[(m)_r w^w]. By exchangeability the final agreement probability is E X_r(A,0)/binom(n,2r) for the sampled n-tournament (also valid with independently sampled stochastic arcs for this unconditioned agreement event). Using (C), whenever n>=10^6r^2, yields the exact improved finite agreement numerator

    E_nu q_r <= L K_(m,r) binom(m,r) [1+(r/m)1_(r even)]
                              /binom(m+r,2r).

With the completion-spectrum identity E binom(D,r)=binom(m,r) E_nu q_r this becomes

    E binom(D,r) <= L K_(m,r) binom(2r,r)
         [binom(m,r)/binom(m+r,r)] [1+(r/m)1_(r even)].

Unlike the previous graph-code leading-order layer bound, the finite agreement extremum and its equality cases are exact over all sampled tournaments in this range. The odd-r extremum is transitive, the even-r extremum carousel. The direct inverse additionally controls *nearly* saturated agreement counts: if E X_j(A,g)>=(1-eta)B in a random pooled host (with any target, possibly host-dependent), the elementary bound X_j<=B+4b implies that, with probability at least 1-sqrt(eta+4j/n), X_j>=(1-sqrt(eta+4j/n))B, by applying Markov to its deficit from B+4b. Whenever sqrt(eta+4j/n)+4j/n<=10^-3, the exact ordered-decoder conclusion applies to all these hosts, with delta<=2n[sqrt(eta+4j/n)+4j/n]/j+1.

This is a deterministic inverse to the near-sharp collision count. It does NOT show that a divergent optimizing sequence must saturate the count, nor does it bound the large-r part of E 2^D. The central open problem still requires that step or a different rare-completion/full-order-energy argument. No original-solution count. External priority and independent review remain pending; proofs in prose, not kernel-certified end-to-end.

## 6. Success-conditioned support-hitting obstruction and mixed-layer exclusion

This is an additional exact consequence that does not assume near-saturation, optimizing weights, or the sparse inverse. It explains a strong incompatibility of the odd-half-size exterior layer with actual successful near-full hosts.

Let T be an n-vertex tournament, B a successful m-subset with odd m=n-l and m>2j. Its common incoming parity is c_m=(m-1)/2 mod 2. Let g be any fixed exterior target whose restriction to B is a constant t DIFFERENT from j mod 2. Then EVERY exterior support S counted by X_j(A,g) intersects D=V minus B.

Proof: if S were contained in B, every vertex y of the odd nonempty set B minus S would have incoming parity c_m+t there, because exactly the incoming parity g_y=t is removed. But the common required parity on that set is c_(m-2j)=c_m+j. This is a contradiction. In particular with g=0 and j odd, S must hit the omitted set of EVERY successful m-subset. More generally, if m>2j but g is not constant on B, the necessary parity identity for an exterior support S contained in B is sum_{y in B minus S}g_y=j mod 2, by summing the induced degree equations.

There are two quantitative consequences. In the following, F_l(T) denotes the number of successful m-subsets of T, and b=j binom(n,j)/n=binom(n-1,j-1).

**(i) Suppression by a single success.** Whenever such a successful B exists,

    X_j(A,g) <= 2l binom(n-2,j-1)+2 sum_{a<j} binom(n-1,a).        (19)

In fact choose the two disjoint information sets of C of size n-1 used in Section 2. At most the second term in (19) actual words are unbalanced (one of the two projections has weight below j). Every balanced word has exactly j slots selected in each information set and no leftover slot selected. Since its actual support meets D, at least one of the at most 2l slots belonging to D is selected in one of the two information sets. Injectivity of projection onto that information set bounds the number for each specified slot by binom(n-2,j-1). A union bound proves (19); no independence of the two projections is assumed. When j<=n/4, the lower binomial sum is at most 2b by its geometric downward ratio, so

    X_j(A,g) <= (2l+4)b.

For l=0 the parity obstruction itself gives exactly zero. In particular for fixed l and odd j, on ANY host containing a successful m-subset, the normalized exterior-zero layer X_j(A,0)/binom(n,j) is O_l,j(1/n), not merely separated from one by a constant.

**(ii) The mixed-layer dichotomy.** For g=0 and odd j, if X_j(A,0)>0, fix one exterior support S. Every successful m-subset's deletion set meets S. Therefore

    F_l(T) <= 2j M_(l-1)(n-1),                                     (20)

where M is the maximum successful deletion count in the indicated smaller host (if l=0, X_j=0 whenever F_0>0). Indeed for each v in S, the number of deletions containing v is at most M_(l-1)(n-1), and the union of those 2j stars covers all deletions. More generally (20) holds with any collection of successful subsets on which g is constant with the incompatible value. Equivalently, if the deletion family has hitting number >2j, no such exterior support exists. In particular 2j+1 pairwise disjoint successful deletions imply this conclusion.

For l=2h even, whenever the exact odd-margin (2h-1) count of the [near-full theorem](near-full-parity-extremizers-agent10.md) applies at n-1 (including h=1 by the universal two-deletion bound), (20) is the explicit dichotomy

    X_j(A,0)>0  =>  F_(2h)(T) <= 4j binom(n-h-1,h-1)
                              = (4 j h/n) L(n,n-2h).

Here L is the exact carousel maximum; the final equality uses L=n/(n-h) binom(n-h,h). Thus if n is in the square-root range and jh=o(n), any constant-fraction near-maximal even deletion layer eliminates the ENTIRE odd-half-size exterior-zero layer. This is stronger than merely knowing the two exact extremizers are different; it holds with no proximity or structural assumptions on T.

**(iii) Consequence for the Palm law of actual successful samples.** Draw a successful m-sample from any kernel's actual conditional law and add l independent fresh iid labels, with their ordinary arcs; forget the marked ordering if desired. Conditional on the full pooled host, choose a uniform independent 2j-subset of its n vertices. For odd j and m>2j, its probability of zero exterior parity is at most the right side of (19) divided by binom(n,2j). In particular this is O_l,j(n^(-j-1)) for fixed l,j, one power of n smaller than the sharp unconditioned exterior-layer probability of order n^(-j). This is an exact success-conditioned collision suppression, including stochastic kernels through their realized pooled tournaments.

The independence of the chosen support in (iii) is essential. The union of two actual completion blocks is selected dependently on the marked first successful sample and the proposals, so (iii) cannot simply be substituted into the anchored agreement bound to gain another factor n^-1 in E_nu q_j. The support-hitting and mixed-layer facts do narrow what the sharp unconditioned agreement moments can describe: for odd j their near-extremal pooled hosts do not carry even one successful near-full sample, and high successful even-deletion layers and nonzero odd exterior layers are mutually exclusive. Turning this obstruction into a bound for the full dependent completion spectrum remains open.
