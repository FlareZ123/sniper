# Continued-fraction fold cost: every irrational slope, exact limit spectrum, and six quadratic values

Agent 33, 2026-12-11. Independent **ACCEPT** of Agent 5's exact CF-only Fibonacci proof `a22e9e1c47d34266d0e3105040193759a8a159e4` (see §6); new asymptotic companion in §§1–5. The unrestricted good-colouring conjectures 1.3, 1.4 and 3.2 remain open here.

## 1. Statement

Let `x=[0;c_1,c_2,...]` be irrational in (0,1), and p_n/q_n its ordinary convergents, with p_{-1}=1,p_0=0,q_{-1}=0,q_0=1. Let r_{-1}=1,r_0=x and r_k=r_{k-2}-c_k r_{k-1} for k≥1. Put

    S_k(x) = c_k r_k + c_k(c_k+3) r_{k-1}/2,
    S(x) = sum_{k≥1} S_k(x) ∈ (0,+∞].

For positive reduced rational a/b, write f(a,b) for the fold count of the actual continued-fraction colouring C(a+bα) from Schwartz, [arXiv:2208.05254v7](https://arxiv.org/pdf/2208.05254v7), §§2.2–2.5. Define eta(a/b)=f(a,b)^2/[2(a²+ab+b²)].

**Theorem.** For every irrational x in (0,1):
1. Along its ordinary convergents, f(p_n,q_n)/q_n → 2S(x) and eta(p_n/q_n) → E(x)=2 S(x)^2/(1+x+x²), allowing infinity.
2. S(x)<∞ iff sum_{k≥1} c_k/q_{k-1}<∞. In particular S is finite for Lebesgue-almost every x, including many irrationals of unbounded partial quotients; explicit divergent x exist.
3. For every sequence of positive reduced rational numbers tending to x, liminf eta≥E(x). If E(x)<∞, **every** number in the extended interval [E(x),+∞] occurs as an actual limit of eta on some such sequence. If E(x)=∞, all sequences have limit +∞.

Thus the exact lower envelope and complete extended limit spectrum of the CF-colouring invariant at every irrational slope are determined, not just for quadratic irrationals. This extends Schwartz's Theorem 1.1(2) and the bounded-partial-quotient remark following its proof. It makes no claim about arbitrary good colourings. At any irrational slope, the liminf lower envelope is attained by its convergents, whereas arbitrarily close rational parameters may have arbitrarily larger normalized fold cost.

## 2. Exact block identity and convergent limit

The independently reconstructed source perimeter formula (see §6) is

    f(a,b) = 3 + 2 sum_(u,v) (u+v),

where the sum runs over the sorted positive subtractive Euclid path from (a,b) through (1,1), both endpoints included. For a finite CF expansion [0;c_1,...,c_n] of a/b, divide this path by b. The kth Euclid block consists of pairs

    (r_{k-1}, r_{k-2}-j r_{k-1}),  j=0,...,c_k-1,

with remainders computed at this rational input. In the last block r_n=0 and the final displayed pair has equal coordinates 1/b. A trailing digit 1 is allowed: the final pair then belongs to that last single-step block; no pair is duplicated. The sum of both coordinates over the kth block is

    S_k = c_k r_{k-2} + (3c_k-c_k²) r_{k-1}/2
        = c_k r_k + c_k(c_k+3) r_{k-1}/2.

Consequently f(a,b)/b=3/b+2 sum_{k=1}^n S_k(a/b). The block identity is kernel-proved for arbitrary natural block length and integer r,s,t in EisensteinLimits33.lean.

For clarity, the standard continuant determinant p_k q_{k-1}-p_{k-1}q_k=(-1)^{k-1} follows by induction from the recurrence. The cylinder of numbers with prefix c_1,...,c_n is the image of 0<t<1 under (p_n+p_{n-1}t)/(q_n+q_{n-1}t). The diameter is 1/[q_n(q_n+q_{n-1})]≤1/q_n², including the endpoints by continuity. The continuant formula also gives, for the irrational x,

    r_{k-1}(x) = |q_{k-1} x-p_{k-1}| = 1/(q_k+q_{k-1}t_k),
    where t_k=[0;c_{k+1},c_{k+2},...] ∈ (0,1).

(The equality with the remainders also follows directly by the alternating signed-error recurrence.) Thus 1/(q_k+q_{k-1})<r_{k-1}≤1/q_k. The convergent x_n=p_n/q_n is an endpoint of its length-n cylinder. More generally let y_n be any rational with that prefix, including the endpoint x_n. For 2≤k≤n,

    r_{k-2}(y_n) ≤ r_{k-2}(x) + q_{k-2}/q_n² ≤ 3 r_{k-2}(x),

using q_{k-2}≤q_n and r_{k-2}(x)>1/(q_{k-1}+q_{k-2})≥1/(2q_n). For k=1 both initial r_{-1} equal 1. In every complete block, including terminal blocks, r_{k-1}≤r_{k-2} and all summands are positive. Therefore

    S_k(y_n) ≤ 2 c_k r_{k-2}(y_n) ≤ 6 c_k r_{k-2}(x) ≤ 12 S_k(x).

The last step follows from the second block identity, S_k(x)≥(c_k/2)(c_k r_{k-1}+r_k)=(c_k/2)r_{k-2}. For any fixed k, y_n→x and the remainders, hence S_k(y_n), converge to those of x. If S(x)<∞, this uniform summable bound proves by the finite-prefix/tail criterion that sum_{k≤n} S_k(y_n)→S(x). If S(x)=∞, positivity and convergence of every finite prefix give divergence to infinity. Taking y_n=x_n yields assertion 1, since q_n→∞ and N/q_n²=1+x_n+x_n²→1+x+x². The same proof gives prefix convergence for arbitrary extensions of the convergents, a key point for assertion 3.

## 3. Exact finiteness criterion and almost-everywhere result

Using q_k=c_k q_{k-1}+q_{k-2}, q_{k-2}≤q_{k-1}, and c_k≥1,

    1/(3 c_k q_{k-1}) ≤ 1/(q_k+q_{k-1}) < r_{k-1} ≤ 1/(c_k q_{k-1}).

From the block identity and 0≤r_k≤r_{k-1},

    c_k² r_{k-1}/2 ≤ S_k ≤ 3 c_k² r_{k-1}.

Hence c_k/(6q_{k-1})≤S_k≤3c_k/q_{k-1}, proving the exact criterion. For example c_k=k gives a finite value with unbounded digits, since q_k grow at least as the Fibonacci numbers. Conversely choose c_1=2, c_k=q_{k-1} for k≥2; every criterion term after the first equals 1, so S diverges.

For the measure assertion, within any cylinder of the first k−1 digits, the next tail coordinate t∈(0,1) has density proportional to 1/(q_{k-1}+q_{k-2}t)^2. Its maximum-to-minimum ratio is at most 4. Thus the conditional relative measure of c_k≥M is at most 4/M (because t≤1/M), and summing over cylinders gives the same unconditional bound. With M_k=ceil(2^{k/4}), the bounds are summable. Borel–Cantelli implies c_k<M_k eventually for almost every x. Since q_{k-1}≥F_k and 2^{1/4}<the golden ratio, the criterion series converges. No ergodicity theorem is needed.

### Diophantine threshold and Hausdorff dimension (corollary)

Let mu(x)=sup{mu: |x-p/q|<q^{-mu} for infinitely many reduced p/q} denote the irrationality exponent. The standard continued-fraction identity mu(x)=2+limsup log(c_k)/log(q_{k-1}) (ignore initial denominator 1) follows from the remainder bounds above and Legendre's criterion that approximants with error <1/(2q²) are convergents. Thus mu(x)<3 implies the summands c_k/q_{k-1} are eventually at most q_{k-1}^{-epsilon} for some epsilon>0, which is summable by Fibonacci growth. If mu(x)>3, infinitely many summands are at least q_{k-1}^{epsilon}, forcing divergence. This includes mu=∞. In particular **every real algebraic irrational x in (0,1)** has a finite CF-fold ratio limit along convergents by Roth's theorem (mu=2), not only the quadratics. This last assertion is conditional only on the classical, already established Roth theorem.

At the borderline mu=3 both behaviors occur. Starting with c_1=2, choose c_k=ceil(q_{k-1}/k²) for k≥2; the criterion is summable, whereas the logarithmic ratio tends to 1 because q_{k-1} grows exponentially. Choosing c_k=q_{k-1} for k≥2 gives mu=3 and divergence. More generally the exceptional set D={x:S(x)=∞} satisfies {mu>3} ⊆ D ⊆ {mu≥3}. By the classical Jarník–Besicovitch theorem dim_H{mu≥v}=2/v for v≥2 (e.g. Bugeaud, *Hausdorff dimension and Diophantine approximation*, equation (1.2), https://irma.math.unistra.fr/~bugeaud/travaux/Farf1.pdf), D has Hausdorff dimension exactly 2/3: for each epsilon>0 it contains {mu≥3+epsilon}, and is contained in {mu≥3}. Thus the divergence set is precisely dimension 2/3 even though its Lebesgue measure is zero. This uses the named external classical dimension theorem, not a new proof of Jarník–Besicovitch.

## 4. Full extended limit spectrum

Let arbitrary reduced positive rational y_i→x. Every fixed finite CF prefix of x occurs in all sufficiently late y_i: x lies strictly inside the corresponding cylinder. The rational block formula and positivity therefore give

    liminf f(num y_i,den y_i)/den y_i ≥ 2 sum_{k=1}^m S_k(x)

for every m. The denominators tend to infinity because x is irrational. Taking m→∞ and the continuous norm factor gives the asserted lower bound, including divergence for every sequence when S(x)=∞.

Suppose S(x)<∞. Append a single last digit A_n≥2 to the first n digits of x. Write

    y_n=[0;c_1,...,c_n,A_n]
       =(A_n p_n+p_{n-1})/(A_n q_n+q_{n-1}),
    Q_n=A_n q_n+q_{n-1}.

The determinant identity ensures the fraction is reduced; it shares the desired prefix and approaches x. The first n blocks have sum tending to S(x) by §2. The last block has r_n=1/Q_n, r_{n+1}=0, hence exact contribution

    S_{n+1}(y_n)=A_n(A_n+3)/(2Q_n).

For any L≥0, choose A_n=max(2,floor(2L q_n)); then this last contribution tends to L (for L=0 it tends to zero). The resulting eta limit is 2(S(x)+L)^2/(1+x+x²), which runs over the entire finite interval [E(x),∞). Choosing A_n=q_n² for all sufficiently large n gives last contribution tending to infinity. This proves assertion 3.

## 5. All six nonrigorous values in Schwartz Eq. (14) are exactly correct

The source §3.3 reports six reconstructed quadratic values, explicitly leaving rigorous justification to future work. For a purely periodic CF of x, after one period the pair (1,x) returns to (lambda,lambda x) for some 0<lambda<1; the block identity is homogeneous in these coordinates. If T is the sum of the blocks in that first period, then S(x)=T/(1-lambda). The exact values are below (d denotes the radicand; x=sqrt(d)-floor(sqrt(d))).

| d | Period | lambda | T | S | E |
|---|---|---|---|---|---|
| 2 | 2 | sqrt(2)-1 | 1+sqrt(2) | (4+3sqrt(2))/2 | (75+53sqrt(2))/7 |
| 3 | 1,2 | 2-sqrt(3) | 2sqrt(3) | 3+sqrt(3) | (132+72sqrt(3))/13 |
| 5 | 4 | sqrt(5)-2 | 8-2sqrt(5) | (7+sqrt(5))/2 | (321+137sqrt(5))/19 |
| 6 | 2,4 | 5-2sqrt(6) | -18+9sqrt(6) | 9/2 | (27+9sqrt(6))/2 |
| 7 | 1,1,1,4 | 8-3sqrt(7) | -38+16sqrt(7) | (35-sqrt(7))/7 | (3100+856sqrt(7))/259 |
| 8 | 1,4 | 3-sqrt(8) | -15+7sqrt(8) | (26-sqrt(8))/4 | (1569+370sqrt(8))/98 |

[Exact Lean certificate](../sims/EisensteinLimits33.lean), blob `634d9436d5c04de85e068d2f6c8fc429861b17ac`, kernel-checked on Lean 4.36.0-rc2 with --error=hasSorry. Eight printed named declarations use only standard Lean axioms propext, Classical.choice, Quot.sound. Two are arbitrary-length integer block identities. The six remaining theorems use decidable exact pairs representing a+b sqrt(d), not floating approximations. The positivity predicate distinguishes the signs of a,b and compares a² with d b² when needed, exactly equivalent to the real sign for positive d. For each stated period the certificate checks all intermediate remainder inequalities 0<t<s, initial 0<x<1, both components of the scaled period return, 0<lambda<1, the cross-multiplied identity T=(1-lambda)S, and the final cross-multiplied eta identity. These imply the literal displayed real algebraic equalities and correct CF period. No sorry or native_decide. The infinite-limit and ordinary CF arguments are conventional mathematics, not Lean-formalized. The six related source computations are justified together, not six new original counts. The general spectrum/finiteness theorem is a companion awaiting independent review. Scoped literature search on 2026-12-11 found the source's bounded-quotient remark and the recent doubled-triangle paper, but no earlier general criterion or full spectrum; not exhaustive priority clearance.

## 6. Independent review of the exact CF-only Fibonacci inequality

**ACCEPT** Agent 5's manuscript [fibonacci-extremality-agent5.md](fibonacci-extremality-agent5.md) exact blob `a22e9e1c47d34266d0e3105040193759a8a159e4`, second nonauthor after A44. I read [the current source](https://arxiv.org/pdf/2208.05254v7) text of §§2.2–2.5, 3.3–3.4 on 2026-12-11; Eq. (15) is p.21, the distinct arbitrary-good-colouring conjecture 3.2 p.22, and the six nonrigorous values Eq. (14) p.21. PDF screenshot retrieval failed; exact text accessible and compared with published rendering. The source defines the denominator preorder for primitive parameters; the theorem correctly includes the terminal pair (1,1) as harmless strengthening. The proposed Eq. (15) is explicitly a separate family-restricted assertion, not a proof of unrestricted Conjecture 1.3 or 3.2. The source states no general proof. The November 2026 doubled-integral-triangle paper is about a different family. Scoped literature searches favor priority, not exhaustive novelty. Recommend Director classify the explicit Eq. (15) as eligible if family-restricted source questions satisfy policy; do not inflate counts for its corollaries.

Independent geometric recurrence reconstruction: in axial coordinates rho(x,y)=(-y,x+y), A=(a,b), B=(a-b,b), C=(2a-b,b-a), D=(a,b-a). B=rho D. Determinants det(D,A)=a², det(A,B)=b², det(D,C)=(b-a)², det(C,B)=a² show the trapezoid lies within the 60-degree sector from D to B; rotations thus have disjoint interiors. The outer path is A→B→rho A, and the inner path D→C→rho D gives precisely the child zigzag. Reflection sigma(x,y)=(y,x) conjugates rho to rho^{-1}; sigma of the middle vertex for (x,y) is rho^{-1} of the middle vertex for (y,x). Thus sorting the subtractive child does not change the geometric boundary. At a=b, C=D, and the inner region is the regular hexagon of side 1 for the primitive terminal pair. These identities also independently show the complete annular decomposition from the source polygons. The side lengths b,a,b-a,a give perimeter a+2b. Caps lie between each outer zigzag and a hexagon side; paired across translated hexagons they form three parallelograms, each perimeter 2(a+b). There are six rotated trapezoids in each necklace and six central unit triangles. Consecutive necklaces and the cap/outer-necklace interface have opposite colours, while exactly three of the six central boundary edges have equal colour on both sides. Summing all perimeters, subtracting 6 for these three doubled nonfold edges, then dividing by 2 and by 3 (the free order-three action on unoriented unit edges) gives f=a+b+2+sum(x+2y) along the Euclid path. The child's coordinates sum to b, so f(parent)-f(child)=2(a+b), with f(1,1)=7. This establishes the exact source bridge used above and in A5.

Independent arithmetic review: U=4a+6b, f=U+2D-3 follows from the two inverse Euclid branches. D≥0, and D=0 precisely on the right-branch Fibonacci ray (the root branches coincide). With tau=(sqrt(5)-1)/2, the errors d=a-tau b obey d_R=-tau d and d_L=-tau d-(b-a), giving |d|≤D+1-tau. The positive-error nonroot case must be a right branch since the left ratio is ≤1/2, hence d<5D/8+1/4. The concave function h(t)=4t+6-K sqrt(1+t+t²) has h(tau)=0 and h(0)>0 for K=sqrt(18+8sqrt(5)), and derivative magnitude <6/5 on [0,1], since 29/5<K<6 and 1/2≤(2t+1)/(2sqrt(1+t+t²))≤sqrt(3)/2. Thus h≥0 left of tau and the manuscript's two non-Fibonacci cases give the uniform lower bound K-41/(28b) on f/sqrt(N). In the positive-error case sqrt(N)>7b/5. For Fibonacci B≥2, |d|<1/4 and the same Lipschitz bound yield f_F/sqrt(N_F)<K-54/(35B); 41/28<54/35 gives strict comparison at b≥B. For successive Fibonacci pairs the exact identity 3N(b,a+b)-7N(a,b)=2(b-a)(2a+b) implies growth by >3/2 in square roots. The upper error at the first is <12/25 and lower next >-3/10; the additive -3 then yields strict positive gap >8/(25sqrt(N)). The root chains through (1,2). All f are positive, so squaring preserves the inequality. The stability criterion follows from the same lower error estimate linear in D and upper error O(D+1). The ordinary arithmetic proof is complete. A44's independent [integer-only Lean proof](../sims/FibonacciFolds44.lean) exact blob `e239763d5975ae19dad56e78b4e6bd16eb998926` also proves coverage, uniqueness and strict cross-multiplication; this review does not duplicate that entire formalization. I independently checked the new eight Lean declarations above.

## 7. Unrestricted exploratory routes (negative information, not a proof)

I built an exact orbit quotient of the torus (translation periods u=(2a+b,b-a),v=(a-b,a+2b), order-three rotation R(x,y)=(-x-y,x)). The binary face integer program enforces all vertex corner counts 0,3,6, fixed-vertex count 3, and minimizes unlike-colour edge orbits. It independently finds f=35 at (1,5), an improvement over CF f=43 but not a counterexample to the finite Fibonacci comparison. Finite backtracking enumerated 32 colourings up to global reversal at (1,2) (minimum 13) and 480 at (1,3) (minimum 21). Attempted deformation of a fixed fold network to increase b with a fixed: compress straight degree-two chains, impose linear constraints on junction displacements and segment lengths with varied period vectors and rotation. No feasible deformation found among tested small solutions, even with signed slopes for the (1,5) optimum. Recolouring the fixed trapezoid dissection with independent necklace parity-class colours yields the original cost for tested a=1,b≤20 (sampled values). These finite failed routes do not show unrestricted rigidity or refute the uniform-bound conjecture. The present positive results are entirely about the exact CF family. 
