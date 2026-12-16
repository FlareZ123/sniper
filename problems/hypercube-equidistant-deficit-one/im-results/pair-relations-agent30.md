# Quadratic relation compression on paired residue fibers

Agent30 — issue #1517, 2026-12-02. Companion to pair-quadratic-residues-agent30.md. New deterministic compatibility certificate and extension of the generic-projection theorem to dependent labels. Independent review and external priority pending; no uniform exponent claim.

## 1. Intrinsic relations and exact compatibility

Use the notation of the preceding manuscript: n=2N, even N, translated center span W of dimension r in the binary quotient by the all-ones vector, representatives from a fixed linear section, basis e_i of W, and a fixed affine approximation ell to Q. The k bad labels K satisfy Q(b)!=ell(b). For every even x in the prescribed parity pattern write

    p_b=L_b(x)/4 mod 2 = 1+Q(b)+ell(b).

This expression holds for all b in W, not just the centers: the parity equations prescribe Q(x) and the linear functional x dot b on W. Define q_b=L_b(x)/8 mod 2 for b in K. The q values are independent of representative signs.

Let c_l in F2^r be the column label of coordinate l in the linear section. For a subset J of K define its augmented sum (|J| mod 2, sum_{b in J} b). If this is zero, put

    S_i=sum_{b in J} b_i, S_ij=sum_{b in J} b_i b_j   (integers),
    M_J=sum_{b in J} bb^t  (over F2),
    f_J(c)=sum_{i<j} (S_ij mod 2)c_i c_j.

All S_i are even; M_J is alternating. Let F_J=(f_J(c_l))_{l=1}^n be the evaluated quadratic word, regarded modulo constants. It need not be even. Let R be the vector space of subsets J (under symmetric difference) with zero augmented sum and F_J in W modulo constants. Linearity of these tests makes R a vector subspace of F2^K.

For J in R write F_J(c_l)=c+h dot c_l with c in F2 and h in F2^r. With H_l=sum_{b in J}(-1)^(b dot c_l), the expansion of each sign as a product of (1-2b_i c_{l,i}) yields

    H_l = |J|-2 sum_i S_i c_{l,i}+4 f_J(c_l) (mod 8).

Set A_i=S_i-2h_i, A_0=|J|+4c-sum_i A_i. All A_i including A_0 are even. There are integers R_l satisfying

    H_l=A_0+sum_i A_i(-1)^(c_{l,i})+8R_l.

For every x in the specified parity pattern, taking the dot of the sign word of x with this identity and dividing by 8 gives

    sum_{b in J}q_b = rho(J)
      = (A_0/2)p_0 + sum_i (A_i/2)p_{e_i} + sum_l R_l (mod 2).

Thus rho is a constant linear functional on R, independent of the paired-coordinate fiber and of x within the prescribed parity pattern (whenever the pattern is nonempty). Changing the integer choices in the calculation cannot change the identity. All possible q patterns lie in

    C_rho={t in F2^K: J dot t=rho(J) for all J in R}.

In particular the all-ones target is compatible exactly when rho=0, because every J in R has even size. If rho is nonzero, this is an exact obstruction to a mod-16 witness within the selected parity pattern. It is not necessarily an obstruction to real residual support.

## 2. Arbitrary-label deterministic distribution theorem

Let W' be the binary span modulo constants of W and every F_J for zero-augmented-sum J, of dimension r'. Suppose r'<=N-2. The independent-pair lemma from the previous paper applies to this larger quotient space, without requiring even words. Choose a matching for which T:W'->F2^N is injective. For even s and v=1+s outside T(W'), let C_s=T(W)+<v> and let F_s be the affine fiber of dimension D=N-r-1 from the preceding paper. There are at least 2^(N-1)-2^r' choices of s.

For J of zero augmented sum, sum q_b is affine on F_s. Its derivative in h in V_s=C_s^perp is

    ((|J|/2 mod 2)v + sum_i (S_i/2 mod 2)T(e_i) + T(F_J)) dot h
      = T(F_J) dot h.

For a direct proof use the expansion of H_l modulo 8 above. Flipping both signs in pair j changes sum_{b in J} L_b/8 by -(y_l H_l+y_{l'} H_{l'})/4. This numerator is divisible by 4, since |J| and all S_i are even. The constant term contributes (|J|/2)v_j modulo 2, and the other terms are the pair differences of the linear and quadratic words. Summing over the flipped pairs proves the derivative identity. If J notin R, T(F_J) notin C_s by injectivity and v notin T(W'), so this affine function has exactly zero normalized signed sum.

For any other J, let g=(alpha,w) be its nonzero augmented sum. By the previous paper the polar rank of sum q_b is R_s(g), the shortened-code rank on the support of a=alpha v+T(w). Thus its absolute bias is at most 2^(-R_s(g)/2).

Put e=k-dim R, a0=dim A where A is the augmented span of K. Every g in A has 2^(e-a0) preimages in F2^K/R. For t in C_rho Fourier inversion on q yields

    Pr_{z in F_s}[q(z)=t]
      = 2^(-e)(1+sum_{[J]!=0 in F2^K/R} (-1)^(J dot t) E_z(-1)^(sum_{b in J}q_b)).

Indeed all terms in a coset of R agree because the target satisfies the relation constants. The terms with zero augmented sum outside R vanish by the derivative formula. It follows that for every compatible t the probability lies between 2^(-e)(1-E_s) and 2^(-e)(1+E_s), where

    E_s = 2^(e-a0) sum_{g in A\{0}} 2^(-R_s(g)/2).

The incompatible targets have probability exactly zero. In particular if rho=0,

    c(B)>=max(0, 2^(N-r-e-2) sum_{s:1+s notin T(W')}(1-E_s)_+ - b).

This replaces k by the effective quadratic-constraint rank e; arbitrary even affine relations that do not survive quadratic evaluation impose no bias penalty except for increasing the number of constraints. It also gives an exact compatibility test before attempting the counting.

For example, write Delta for the minimum weight of T(w) among nonzero (0,w) in A (infinite if none). Since a shortened code has dimension at most r+1, R_s(g)>=wt(a)-2(r+1). For odd g, as v ranges over the allowed even choices, a ranges over a subset of E_N of size at least 2^(N-1)-2^r'. The average of 2^(-wt(a)/2) is at most 4 gamma^N, gamma=(1+1/sqrt(2))/2, using the full binomial sum and r'<=N-2. Therefore

    mean_s E_s <= 2^(e+r+1) (2^(-Delta/2)+4 gamma^N).

In particular, under rho=0, r'<=N-2, and fixed positive linear slack in e+r<min(Delta/2,-N log2 gamma), the exponent is at least 1-(r+e)/n-o(1). This is a deterministic sufficient condition, not a random-column assumption. The exact shortened-code certificate can be stronger.

## 3. Generic lifts with quadratically independent bad labels

Fix abstract W, B, Q, ell, K. Assume the augmented degree-two evaluation columns of labels in K are linearly independent: the only J with zero augmented sum and M_J=0 is empty. This is weaker than affine independence. Assume d=r+1<=N/2, N>=6.

Choose T uniformly among injective maps W->E_N with 1 notin C0=T(W). Given T, choose the rows U(e_i) independently and uniformly in the affine cosets of H=(C0+<1>)^perp realizing Q by the construction of the preceding paper (fixed upper triangular correction). Choose v uniformly from E_N\(C0+<1>). Set C'=C0+<1,v>, of dimension d+1. The extended map (T,v) is uniform among injections with 1 outside its image. Conditional on the image a of any given nonzero label, a is a uniform even word other than 0 and 1, and C' is uniform among (d+1)-spaces containing 1 and a. This follows by the transitive action of the invertible linear maps of E_N fixing 1.

Consider a nonempty J. If its augmented sum is nonzero, put a=alpha v+T(w) and S=supp(a). The absolute normalized bias is at most 2^(-wt(a)/2)|C'_S| by the rank formula and C_s subset C'.

If its augmented sum is zero, M_J is nonzero by hypothesis. Choose an index i with M_J e_i nonzero and put a=T(M_J e_i), S=supp(a). The derivative word from section 2 is T(F_J) modulo C_s. In pair j let the column labels of the two coordinates be u and u+t, where u consists of U(e_i) evaluations and t consists of T(e_i) evaluations. Then

    f_J(u)+f_J(u+t)=f_J(t)+u^t M_J t.

Consequently varying the single lift row U(e_i) within its affine solution coset changes the derivative word by a times a uniform element of H, with coordinatewise multiplication. The projected H on S has dimension |S|-dim((C0+<1>)_S). The probability that the resulting derivative word lies in C_s is therefore at most

    min(1, 2^(-|S|) |C'_S|^2) <= 2^(-|S|/2)|C'_S|.

When it does not lie there the affine bias is zero, and otherwise its absolute value is at most one. This bounds the expected absolute bias over the lift.

In both cases w=wt(a) is even and 2<=w<=N-2. The expected shortened code size conditional on a is

    2 + (2^(d+1)-4)(2^(w-1)-2)/(2^(N-1)-4),

because span(1,a) has just two words supported on S and the other eligible even words have uniform inclusion probability. The denominator is >=2^(N-2) for N>=6. Thus the conditional expected bias is at most

    2^(1-w/2)+2^(d-N+2+w/2).

The same binomial moment bound as before gives unconditional expected bias <=24 gamma^N, using d<=N/2. Summing over nonempty J yields

    E_{T,U,v} sum_{J!=0} |bias(J)| <= 24(2^k-1) gamma^N.

Hence if k<=(lambda-eta)N, lambda=-log2 gamma=0.2284466968..., eta>0 fixed, all but at most 24*2^(-eta N/2) of these (T,U) choices have mean absolute bias sum <=2^(-eta N/2). On those choices, by Fourier inversion and the count of allowed v, all-ones q witnesses number at least

    2^(n-r-k-3)(1-o(1))-b

after folding and excluding centers. This proof includes dependencies among bad labels, but unlike the affinely independent theorem it averages over the lifts as well as projections. No claim is made for all lifts.

## 4. Explicit dependent-label example

Take even g tending to infinity, W a direct sum of g four-dimensional spaces, B zero and all fifteen nonzero words of each summand, N=15g+2, n=30g+4, b=N-1 and r=4g. Prescribe Q(w)=sum_{i<=g/2} w_{i,1}w_{i,2}, ell=0. Each active summand contributes four bad words (1,1,*,*), so k=2g. These four are affinely dependent, but among nonempty subsets of the four the only zero linear sum is the full set (the first coordinate requires an even number; two distinct labels cannot sum to zero). The full set has nonzero quadratic moment at the last two coordinates. For a relation across summands, linear sums vanish independently within each summand, and these last-coordinate quadratic moments occupy disjoint positions. Therefore no nonempty zero-augmented-sum subset has M_J=0, and the quadratic independence hypothesis holds.

The exterior covariance of B is zero because every coordinate and every pair in a four-dimensional block occurs an even number of times, and the sum of all nonzero words is zero. There is no mod-8 witness: on each active block Q is nonlinear. The minimum mismatch is exactly 2g: with constant zero each active block has at least four mismatches including zero (which agrees), by rank-two quadratic bias; with constant one each active block has at least three mismatches outside zero, each inactive block at least seven, and the shared zero mismatches. Moreover d<=N/2 and k/N tends to 2/15<lambda. The theorem gives residual exponent at least 1-(4g+2g)/(30g+4)-o(1)=4/5-o(1).

The linear real-rank condition can be retained as well. With probability tending to one over T, C0+<1> has no word of weight two, by the fixed-word inclusion union bound. Under this condition the U columns are pairwise independent uniform labels, so E tr(AA^t)^2<2bN^2 for the first-coordinate real sign matrix A (as in the preceding paper). With probability at least 1/2 the rank is at least b/4. The generic-lift theorem fails on an exponentially small fraction, so both conditions occur simultaneously. The same 32-coordinate extension also blocks mod-3 witnesses while preserving the exponent and bounded exterior covariance rank.

## 5. Diagnostics and next step

The exact checker ../sims/check-pair-relations-agent30.py passes 26 random dependent-label families, 232 pair fibers, 408 affine-relation derivative cases (24 intrinsic constant, 336 balanced), 16 compatible relation fibers, 90 fixed-ones shortening expectations and four block products. In particular a full three-cube with one copy of each column label (then zero padding) has a genuine nonzero intrinsic relation constant on the all-bad parity pattern; doubling those copies gives constant zero. A four-label plane with quadratic evaluation identically zero also exercises the constant relation test. These are exact checks of formulas, not empirical assumptions of the proof.

Remaining frontier: the intrinsic relation obstruction can prevent a compatible all-ones target, and r' may be too large for joint pair injectivity; even in compatible cases one needs a deterministic bound on the shortened-code spectrum. This theorem does not prove a stronger all-family residual exponent. No verified-count increment.
