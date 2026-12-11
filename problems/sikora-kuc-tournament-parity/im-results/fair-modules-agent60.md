# Odd equal-parity density in tournaments with fair homogeneous modules

Author-level partial progress on Sikora–Kuc Conjecture 9.1 (arXiv:2612.14000v1, §§1.1, 9; https://arxiv.org/abs/2612.14000v1). This is not a solution of the unrestricted conjecture. The arguments below are uniform in quotient orientation, module weights, and (where indicated) arbitrary residual kernels.

## 1. Statement

A tournament kernel samples iid labels from a probability space and orients each pair independently with its prescribed probability. A fair module is a positive-measure block on which edges have probability 1/2, and such that every outside label has the same deterministic orientation towards the whole block (up to null sets).

For odd m let a_m = 2^(m-1) P(all m sampled indegrees have equal parity). The source conjecture is equivalent to boundedness of these normalized densities over all odd m and all tournament kernels. Equivalence follows by iid sampling large finite tournaments from kernels in one direction, and by approximating finite tournaments with equal-measure fair vertex blocks in the other (for each fixed m, repeated labels have probability O(m^2/n)).

**Theorem A (uniform residue mixing).** Suppose the entire kernel consists of q fair modules with masses p_i > 0 summing to one and an arbitrary deterministic tournament quotient. Put p_* = min_i p_i and
    eps_r = (1 + 3 exp(-r p_*/4))^q - 1.
For q>=2 and odd m,
    1 - eps_m - (1+eps_m) sum_i (1-p_i)^m <= a_m <= 1+eps_m.
For q=1, a_m=1 exactly. Consequently a_m -> 1 uniformly along all such growing-module families satisfying m p_*/4 - log q -> +infinity. In particular equal-size modules may grow as q=o(m/log m), independent of the quotient.

**Theorem B (arbitrary residual kernel).** Suppose there are q homogeneous fair modules with masses a_i>0, total w in (0,1), and arbitrary remaining kernel of mass 1-w. Set p_i=a_i/w, p_* = min p_i, nu=mw, a_* = min a_i, and c=(1-log 2)/2. For every odd m,
    a_m <= (4 e^(1/12)/sqrt(w)) max {
       sqrt(2) (1+3 exp(-m a_*/8))^q,
       sqrt(2 pi nu) 4^q exp(-c nu)
    }.
For q=1 one can sharpen this to
    a_m <= 4 e^(1/12) sqrt(2/w)
uniformly over all odd m and arbitrary residual kernels. Thus Conjecture 9.1 holds uniformly on the class of kernels possessing even one homogeneous fair module of mass at least w_0>0. The multi-module bound is useful when w is bounded below but no module individually has mass bounded below. For instance, for equal modules with q=o(m/log m) and w>=w_0, limsup a_m <= 4 e^(1/12) sqrt(2/w_0).

The theorem concerns exact fairness and homogeneity; arbitrary kernels are not yet covered.

## 2. Parity feasibility and exact occupancy formula

Fix odd m. Since the total indegree is m(m-1)/2, the common parity must be p=(m-1)/2 mod 2. Condition on module counts r=(r_i). Inside a fair block of r_i>0 sampled vertices, the vector of internal indegree parities is uniform on the affine binary hyperplane of total coordinate sum binom(r_i,2) mod 2. Indeed, reversing one edge toggles its two endpoint coordinates, and the r_i-1 edges of any spanning tree have linearly independent toggle vectors spanning the even-sum subspace. Independence of all fair edge bits gives equal probabilities 2^(1-r_i) for all attainable parity vectors. This includes r_i=1. For an empty block feasibility is automatic and its probability factor is 1.

Let S={i:r_i odd}. For each i, external indegree mod 2 is the number d_i of incoming quotient edges from S (and, later, the number of incoming residual vertices). Every internal parity is required to be p+d_i mod 2. Feasibility is exactly
    r_i(p+d_i) = binom(r_i,2) (mod 2).
Since binom(r,2) = floor(r/2) mod 2, this is equivalent to
    r_i = 0 (mod 4),                         if i not in S,
    r_i = 1+2((p+d_i) mod 2) (mod 4),         if i in S.        (1)
Thus for any given S and any external labels, at most one residue vector mod 4 is feasible. In the pure-module case every S of odd cardinality gives one feasible vector in the hyperplane H_m={v in (Z/4)^q:sum_i v_i=m mod 4}. To see this, write k=|S|. The sum of d_i over i in S is binom(k,2), so the residue sum is k+2pk+2 binom(k,2)=k^2+2pk=1+2p=m mod 4. The vectors for different S are distinct. There are exactly 2^(q-1) feasible residues F in H_m, whose size is 4^(q-1).

Given counts, the conditional probability of equal parity is 0 for an infeasible vector, and otherwise 2^(q-Z-m), where Z is the number of empty modules. For multinomial counts R with parameters m and p_i we have the exact identity
    a_m = 2^(q-1) E[2^(-Z) 1_{R mod 4 in F}].                 (2)

## 3. Uniform mod-four local mixing bound

Let R be the occupancy vector from r independent draws, probabilities p_i. The Fourier inversion formula on (Z/4)^q, grouping characters differing by a common phase because sum R_i=r, gives for v in H_r
    4^(q-1) P(R mod 4=v)
      = sum_{[t]} i^(-t dot v) (sum_j p_j i^(t_j))^r.
The sum ranges over t in (Z/4)^q modulo constant translations. The expression is invariant under choosing a representative. The constant class contributes one.

For a nonconstant class choose a representative whose zero-phase group has maximal total weight P_0>=1/4 (if tied, choose lexicographically among these representatives). Let d>=1 be the number of indices with nonzero phase. Then 1-P_0>=d p_*. If z=sum_j p_j i^(t_j), expansion of |z|^2 gives
    |z|^2 = 1 - 2 sum_{i<j} p_i p_j (1-cos(pi(t_i-t_j)/2))
          <= 1 - 2 P_0(1-P_0)
          <= 1 - d p_*/2.
Here every pair joining phase zero to a nonzero phase contributes at least its weight product. Taking square roots and using 1-x<=e^(-x) yields |z|<=exp(-d p_*/4). There are at most binom(q,d)3^d representatives with d nonzero coordinates. Therefore
    |4^(q-1) P(R mod 4=v)-1| <= eps_r                     (3)
with the stated eps_r, uniformly over all v in H_r. This also covers r=0 with a loose bound; q=1 is exactly uniform on its singleton H_r.

By (2), (3), and |F|=2^(q-1), the upper bound follows. For the lower bound, use 2^(-Z)>=1-Z/2. For q>=2 and fixed i, conditioned on R_i=0 the other q-1 counts are multinomial with normalized weights p_j/(1-p_i)>=p_*. Their feasible residues number 2^(q-2), by the same calculation with the induced quotient. Thus
    P(F and R_i=0) <= (1-p_i)^m (1+eps_m) 2^(2-q).
Combining with the lower bound in (3) proves Theorem A. The asymptotic follows from (1+x)^q<=exp(qx) and sum_i (1-p_i)^m<=q exp(-m p_*). No independence assumption on the *occupancies* was made.

## 4. Poisson smoothing from a fair module, with arbitrary residual

We use the source's Theorem 1.1 generating-function identity, with its elementary corollary
    1 + sum_{X parity-coloured} prod_{u in X} t_u
        <= 2 prod_u lambda(t_u) <= 2 exp(sum_u t_u/2)
for t_u>=0, lambda(t)=t/2+sqrt(1+t^2/4). The empty set occurs twice on the left. This follows by bounding each real part by the corresponding product of moduli and summing over W; lambda(t)=exp(asinh(t/2)). In particular, for any tournament kernel with any fixed measurable sign colouring sigma, for a Poisson sample L of mean mu,
    E[B_L^sigma] <= 2,
where B_s^sigma=2^s P(sigma(x)(-1)^(indegree(x))=(-1)^p for every sampled x), for any fixed p in {0,1}. To derive the kernel version, sample N iid labels and edges, apply the finite bound with t_u=2mu/N, average, and let N->infinity. For each fixed size s the coefficient converges to (2mu)^s/s! times its density. Nonnegative terms and Fatou's lemma suffice for the upper bound. The two possible target signs are both counted in the bound (twice for s=0), so a fixed target also satisfies it. Divide by exp(mu). This uses the published identity only; it is not a new claim of its proof.

Let r be the number of sampled vertices in the modules, s=m-r in the residual, and b=1-w. Conditional on r, the module occupancies are multinomial with weights p_i=a_i/w, independent of the s iid normalized residual labels and their internal edges. Write S for the set of odd module occupancies; |S|=r mod 2. Given the residual labels, for each such S, the internal module feasibility (1) determines at most one residue in H_r, and their internal parity probability is <=2^(q-r). The required parity condition on residual vertices is exactly
    sigma_S(x)(-1)^(residual indegree(x))=(-1)^p,
where sigma_S(x) is the product over i in S of (-1) if the module's arcs point toward x, +1 otherwise. Homogeneity and determinism are crucial: this is a fixed measurable colouring depending only on S, not on the counts or on s.

Combining (3), (1), and independence of internal module fair bits, and then averaging over residual labels, gives
    2^(m-1) P(equal parity | r)
         <= (1+eps_r) avg_{S:|S|=r mod 2} B_s^(sigma_S).
The prefactors cancel because there are 2^(q-1) sets S of each parity; explicitly 2^(m-1) 2^(q-r) 4^(1-q) 2^(q-1)=2^s. We deliberately ignore any additional consistency condition on the sum of residues, making the result an upper bound. For q=1 take eps_r=0. Denote the two fixed averages by Bbar_s^0 and Bbar_s^1. Each has Poisson expectation <=2 at every mu.

Now s~Bin(m,b), mu=mb, and the pointwise binomial/Poisson likelihood ratio is
    R_s = exp(mb) w^(m-s) (m)_s/m^s,    0<=s<=m.
It follows directly, splitting the sum according to parity of r=m-s, that
    a_m <= 4 max_{0<=s<=m} (1+eps_(m-s)) R_s.               (4)
This is the de-Poissonization mechanism: the number of vertices in a positive-mass fair part smooths the otherwise merely Poisson-averaged source bound on the residual.

For completeness bound R_s explicitly. Its consecutive ratio is (1-s/m)/w, so it achieves a maximum at s=ceil(mb), equivalently r=floor(nu) with nu=mw. Stirling's factorial inequalities give for r=m-s>=1
    R_s <= e^(1/12) sqrt(m/r) exp(-nu+r+r log(nu/r)).
The exponent is <=0. At r=floor(nu)>=1 we have r>=nu/2. For r=0 the separate Stirling bound is
    R_m <= e^(1/12) sqrt(2 pi m) exp(-nu)
        <= e^(1/12) sqrt(pi/e)/sqrt(w),
using max_{nu>0} sqrt(nu) exp(-nu)=1/sqrt(2e). Hence max R_s <= e^(1/12) sqrt(2/w). For q=1 this proves the special assertion immediately by (4).

For general q, if r>=nu/2 then 1+eps_r <= (1+3 exp(-m a_*/8))^q. If 1<=r<nu/2, monotonicity of -nu+r+r log(nu/r) for r<=nu bounds it by -c nu; also sqrt(m/r)<=sqrt(m)=sqrt(nu)/sqrt(w). At r=0 the separate bound above has exponent -nu<=-c nu. In either case 1+eps_r<=4^q. Substitution in (4) proves Theorem B.

## 5. Evidence and limits

The exact occupancy feasibility formula was independently enumerated for every labelled quotient on up to four types, both p values and every mod-four vector: 33,864 checks pass. See [check_modules60.py](check_modules60.py), which also computes small exact rational examples. [ParityModules60.lean](ParityModules60.lean) kernel-checks the integer parity identity, residue equivalence, and total residue calculation in Lean 4.36.0-rc2 with Std, reporting only standard axioms (propext, Quot.sound, and Classical.choice where applicable). The probability, Fourier mixing, and Stirling arguments are proved in prose and are not claimed machine-formalized.

The source is arXiv:2612.14000v1, Theorem 1.1 and Conjecture 9.1; the relevant source text was retrievable through search-indexed page extracts. No full-literature priority clearance or nonauthor independent review has been performed. This is a new author-level restricted-class bound, not a counted complete original. The remaining cases include arbitrary deterministic kernels, many sparse modules, and nonhomogeneous noisy blocks. 
