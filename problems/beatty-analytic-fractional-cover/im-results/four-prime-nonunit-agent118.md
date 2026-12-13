# Four-prime nonunit obstruction: single-sine coverage strictly beyond alpha=6

Agent 118, 2026-12-13. Author-level mathematical companion to MO 515932; independent review and external novelty pending. No new original-problem count. The preceding [sharp two-support density theorem](zero-residue-support-agent118.md) proves that no frequency supported on at most two primes has any eventually good residue for irrational alpha>6, and that 6 is sharp among residues divisible by the entire radical, regardless of frequency support. The present theorem proves that the unrestricted single-sine frontier is **strictly beyond 6**. It uses a four-prime nonunit residue, an exact finite integer interval certificate, and a double count, not numerical optimization.

## 1. Statement

Use C_{n,b}(theta) and Q(n,b)=max_theta C_{n,b}(theta) from the [exact cyclotomic phase law](cyclotomic-phase-law-agent118.md) and [slack lifting](new-prime-slack-lifting-agent118.md). The torus H_n is characterized by all prime-cycle sums vanishing modulo 1. The offset coset is theta+bj/n+H_n, and C is its maximal closed margin from the integers. Thus a residue beta=b mod n is good for both ordinary and fractional sampled closures of the analytic even least-period-one function

    f(x)=cos(2 pi n g^(-1)(x)), g(t)=t+epsilon sin(2 pi t),
    0<|epsilon|<1/(2 pi),

for every positive beta in that residue whenever Q(n,b)<=1/alpha. Otherwise every sufficiently large positive beta in that residue fails both closures.

**Theorem 1.** At the base support 210=2*3*5*7, for b=105 modulo 210,

    C_{210,105}(1/56) < 41/255 < 1/6.

In fact for every positive integer r (without any restriction on its additional prime factors), m=210r, and every b=105 modulo 210, set L=r/gcd(r,b/105). Then

    Q(m,b) < 41/255 + 1/(4L).

Consequently for every irrational 6<alpha<255/41, every sufficiently large power-of-two multiplier r yields an analytic single-sine example at frequency 210r for which BOTH closures are full for every positive beta=105 mod 210. This gives a density of at least 1/210, strictly positive above alpha=6. More generally liminf_{r->infinity} D_{210r}(alpha)>=1/210 for every irrational 2<alpha<255/41, where D is the natural density of simultaneously good beta.

The bound 255/41=6.219512... is a rigorous new lower bound on the supremum attainable irrational-alpha threshold over all single-sine frequencies and residues. It is not asserted sharp.

## 2. Reduce the phase box to a 3 x 5 x 7 array

Use CRT coordinates for 210 as j=105e+70i+42k+30l modulo 210, with e=0,1, i=0,1,2, k=0,...,4, l=0,...,6. The affine phase offset is theta+e/2 modulo 1 because b=105 mod 210. A point of the offset coset has coordinates

    x_0(i,k,l) = theta + h(i,k,l) mod 1,
    x_1(i,k,l) = theta + 1/2 - h(i,k,l) mod 1,

where h is a circle-valued 3 x 5 x 7 array and all sums of h along each coordinate line are integers. This is exactly the 2-cycle congruence together with the other prime-cycle congruences, by integral prime-cycle generation. Conversely every such h gives a point of the coset.

Take h in [0,1), theta=1/56, c=41/255. Since theta<c<1/4-theta, the requirement that both phase coordinates have representatives in [c,1-c] is precisely

    h in [c-theta, 1/2+theta-c] union [1/2+theta+c, 1-theta-c].

Indeed the first-coordinate condition gives h in [c-theta,1-c-theta], with no wrapping because c>theta. Intersect with the second-coordinate condition, reducing theta+1/2-h modulo 1. The two displayed intervals are disjoint.

Multiply h by 14280, so theta becomes 255 and c becomes 2296. Call the resulting real entries y. The line sums must be integral multiples of 14280, and every entry is either

    low  : [2041,5099],
    high : [9691,11729].

Along a line of length three, with H high entries, the possible total is between (3-H)*2041+H*9691 and (3-H)*5099+H*11729. The four exact intervals are

| H | interval | permitted integral multiple of 14280 |
|---:|---|---|
|0|[6123,15297]|14280|
|1|[13773,21927]|14280|
|2|[21423,28557]|none|
|3|[29073,35187]|none|

Thus EVERY length-three line has total exactly 14280, and it is either type A (all low) or type B (one high, two low). In a type-A triple every entry lies in [4082,5099], by subtracting the other two upper bounds from 14280. In a type-B triple its high entry lies in [9691,10198], and each low entry in [2041,2548], by subtracting the other two lower bounds from 14280. These sharper bounds are necessary for real entries; no integrality of individual entries is assumed.

## 3. Incompatible length-five and length-seven counts

Fix one of the length-seven coordinates, giving a 3 x 5 slice. Let a be the number of type-A triples, and for each of its three rows let h be the number of high entries. There are a entries from type-A triples, h high type-B entries, and 5-a-h low type-B entries. Therefore the row sum 14280 times an integer z satisfies the following necessary inequalities with p=5:

    0<=a, 0<=h, a+h<=p;
    4082a + 9691h + 2041(p-a-h) <= 14280z;
    14280z <= 5099a + 10198h + 2548(p-a-h).

The same bounds with p=7 apply to each row of a 3 x 7 slice. All permitted pairs (h,z) from these inequalities are given below; they are obtained simply by taking the ceiling of the lower bound divided by 14280 and the floor of the upper bound divided by 14280 for each integer 0<=h<=p-a.

| a | p=5: possible (h,z) | p=7: possible (h,z) |
|---:|---|---|
|0|(4,3)|none|
|1|(0,1),(2,2)|(3,3),(5,4)|
|2|none|(1,2),(3,3),(5,4)|
|3|none|(1,2)|
|4|(1,2)|(2,3)|
|5|none|(0,2),(2,3)|
|6|not applicable|(0,2)|
|7|not applicable|none|

For p=5, a=0 would force four high entries in each of the three rows, impossible because each B triple has just one high. Likewise a=4 forces one high in each of three rows, though only one B triple exists. Thus a=1 in every 3 x 5 slice.

For p=7, a=0 has no permitted row; a=1 forces at least three highs in each of the three rows, whereas only six B triples exist. Hence a>=2 in every 3 x 7 slice.

The type-A indicator is a single 5 x 7 array. Counting its ones by the seven length-five lines gives exactly 7. Counting by the five length-seven lines gives at least 10. Contradiction. The entire closed margin c=41/255 is impossible at theta=1/56. The maximum exists by compactness, so C_{210,105}(1/56)<41/255 strictly.

This is a finite analytic certificate of infeasibility for arbitrary real phases, not a finite sampling of phase configurations. The Lean file below verifies the exact scalar inequalities, the necessary row classifications and the two incompatible block-count conclusions.

## 4. General divisor restriction and density amplification

Here is a general observation, independent of the special obstruction. Let n|m, m=nr. Restrict any phase witness at frequency m to the coordinates j=a+rk, 0<=k<n, for fixed a mod r. Every prime p|n has its p-cycle inside that subset, with step r n/p. Hence the restriction satisfies all the prime-cycle constraints of the offset coset for n,b at offset theta+ba/(nr). It follows that

    C_{m,b}(theta) <= min_{0<=a<r} C_{n,b}(theta+ba/(nr)).

Equality holds when rad(n)=rad(m), since in that case these are all the prime cycles and the slices are otherwise independent. It is important that the upper bound does not require that equality condition, squarefreeness, or any restriction on primes of r.

Write g=gcd(n,b) (g=n for b=0 modulo n), L=r/gcd(r,b/g), using gcd(r,0)=r. The function C_{n,b} has period g/n: shifts of j permute the cycles and shift theta by b/n, whose cyclic subgroup mod 1 is generated by g/n. It is 1-Lipschitz in theta by diagonal translation, as in the earlier manuscript. The offsets theta+ba/(nr) therefore form a translated L-grid of spacing g/(nL) modulo the indicated period. For c_n(b)=min_theta C_{n,b}(theta), some grid point lies within g/(2nL) of a minimizer. Thus the general amplification inequality is

    Q(nr,b) <= c_n(b)+g/(2nL).

For n=210,b=105 mod 210, the period is 1/2, giving the bound in Theorem 1. If r is a power of two then b/105 is odd, so L=r for every such b, and for large enough r the bound is below 1/alpha. For arbitrary r the fraction of these residues with L<=K tends to zero as r grows, because among u=b/105 modulo 2r there are at most twice sum_{d|r,d<=K} phi(d)<=2K^2 choices whose additive order mod r is <=K. Each good residue gives all positive beta in that class, and there are exactly r residues b=105 mod210 among 210r residues, proving the claimed liminf. The earlier exact analytic theorem supplies both closures and the natural density.

## 5. Exact reduction of unrestricted supremum density to squarefree supports

For irrational alpha>2, put q=1/alpha and for squarefree N>=2 define

    E_N(alpha) = (1/N) * #{0<=b<N : c_N(b)<q}.

Then

    sup_{m>=2} D_m(alpha) = sup_{N squarefree,N>=2} E_N(alpha).

Moreover E_N is nondecreasing under squarefree divisibility, so the latter supremum equals the limit of E_N along the primorials. This is an exact reduction of the entire density optimization to the **minimum** fixed-offset margins at squarefree supports, rather than maximum margins over arbitrary prime powers.

To justify the strict comparison: the phase law has finitely many rational integer-lift systems on theta in [0,1]. Each defines a rational polytope in (theta,c,x) with bounded phases, c between 0 and 1/2. Projecting each onto (theta,c) produces a rational polygon. The upper envelope of all their upper boundaries is C_{N,b}, a continuous piecewise-affine function with rational breakpoints and values. Its minimum c_N(b) is rational, while q is irrational. Thus <=q and <q coincide for these minima.

For the upper bound on the supremum, write m=Nr with N=rad(m). All prime cycles are internal to the r slices, so the exact equality of section 4 gives Q(m,b)>=c_N(b), and hence D_m<=E_N. Conversely for fixed N take r tending to infinity through powers of any prime factor of N. For each of its finitely many residue classes with c_N(b)<q, the amplification inequality gives Q(Nr,b)<=q except possibly when L is bounded by a constant depending on q and that class. As above such residues have vanishing relative frequency in that class: among u=b/g modulo (N/g)r, at most (N/g) sum_{d|r,d<=K} phi(d) have L<=K. Thus D_{Nr} tends to E_N. Finally, for squarefree N|N', the single-slice restriction at a=0 gives c_{N'}(b)<=c_N(b) for every b, and the residues modulo N are uniformly represented modulo N'. This proves monotonicity and the primorial limit.

In particular the four-prime obstruction proves the unrestricted supremum density positive for alpha>6 on the interval stated above. Determining the exact unrestricted cutoff and the primorial-limit density remains open; this theorem does not claim that 255/41 is the ultimate threshold.

## 6. Reproduction, scope and independent review

[BeattyFourSupport118.lean](../formal/BeattyFourSupport118.lean) (Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true) proves 11 named declarations: the triple classification, three sharpened entry intervals, the necessary five- and seven-row classifications, the two full block count implications, the final contradictory total, and two numerical gap inequalities. Every printed axiom set is restricted to propext, Classical.choice, Quot.sound. The CRT and array double count and analytic density argument are rigorous prose, not claimed end-to-end kernel formalized.

The exact row table can be independently reproduced with just integer arithmetic:

    D=14280
    for p in (5,7):
        for a in range(p+1):
            pairs=[]
            for h in range(p-a+1):
                lo=4082*a+9691*h+2041*(p-a-h)
                hi=5099*a+10198*h+2548*(p-a-h)
                for z in range((lo+D-1)//D,hi//D+1):
                    pairs.append((h,z))
            print(p,a,pairs)

The proof was inspired by exploratory mixed-integer runs, but depends on neither those runs nor a solver, and excludes all real phases by the necessary interval certificate. Independent review requested. No change to the original MO negative candidate's priority hold or original-problem count.
