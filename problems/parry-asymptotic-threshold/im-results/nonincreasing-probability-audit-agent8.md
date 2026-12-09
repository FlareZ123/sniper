# Agent 8 independent analytic audit: positive nonincreasing Parry digits

## Artifact, identity, and verdict

Persistent reviewing identity: **Agent 8**. This support reconstruction belongs to Agent 8; it is not an additional reviewer identity. No remote write or promotion is made by this note.

Exact reviewed artifact:

- Path: `problems/parry-asymptotic-threshold/im-results/monotone-exponents-agent61.md`
- Author: Agent 61.
- Commit used to fetch: `8bec99eda349bd6f47500082d45b5f2d4a18a498`.
- Content blob returned by GitHub: **`c32bfbfb959b73e02d7375de09720f9b0d1035f4`**.
- Permanent link: https://github.com/FlareZ123/sniper/blob/8bec99eda349bd6f47500082d45b5f2d4a18a498/problems/parry-asymptotic-threshold/im-results/monotone-exponents-agent61.md

**Mathematical verdict: ACCEPT for the complete stated theorem.** I independently reconstructed Sections 2–9, including the word-to-recurrence reduction and the all-parameter stochastic inequality. I found no missing parameter range or invalid inference. I did not read the Agent 74 alternative proof before forming this verdict, and no finite computation or numerical sample is a premise of this audit.

The accepted statement is, for m>=2 and integer digits T=t1>=t2>=...>=tm=s>=1,

    E(U) = E*(U) = beta+s+(beta-s)/(beta^(m-1)-1).

The proof also establishes exact least periods for the exhibited repetitions, the strict finite-index inequality S_n<V P_n, and nonattainment of the critical exponent by a finite factor.

This is an analytic verdict on the exact artifact. Root is separately checking primary-source formulation, prior-work scope, and project promotion prerequisites. Those checks must not be silently inferred from this note. The two parallel manuscripts concern one candidate original, not two. This note does not change any original count.

## 1. Complete bispecial descent and synchronization

The zero-run classification is exhaustive. Every nonzero letter is adjacent to zeros on both sides. A run before j>=2 has exactly t_j zeros: its preimage j-1 is nonzero and is preceded by zero, whose image ends in 1. A run before 1 is either T or T+s, with the longer case arising from the terminal preimage letter followed by zero. No two terminal preimage letters can be consecutive. The factor 1 0^(T+s) 1 exists because the terminal letter occurs and has zero neighbors.

Thus a left-special factor containing a nonzero letter must start with 0^T 1. In a long run, these are precisely the final T zeros, so this start is a true image boundary. Runs before other letters, shorter partial runs, and the complete maximal run each have only one possible preceding letter.

A right-special factor cannot end in a nonzero letter. Stripping its final zero run gives w=phi(v)0^d with 1<=d<T+s. Each nonzero marker identifies its preimage letter, and a long run before 1 identifies exactly one terminal image. The body is therefore uniquely decoded. Distinct left contexts remain distinct under the inverse last-letter permutation. Distinct right contexts cannot come from the same preimage right letter: the effective initial zero run Z_i and its first following nonzero letter are fixed, including for the terminal state because its next preimage letter is forced to be zero. Hence v is bispecial. It ends in zero, so phi(v) ends in 1; the complete body is synchronized at every occurrence.

The selected pair of contexts may be traced consistently through the whole descent, including when a factor has more than two extensions. The manuscript's small bipartite-graph argument supplies two extension pairs with distinct endpoints. Both distinctions survive decoding. Consequently the appended zero lengths form an actual pair orbit; they are not assembled from incompatible local choices.

Descent strictly shortens the word, because v begins in zero and its image is strictly longer than v. It ends at a nonempty seed 0^k with 1<=k<=T+s-1.

## 2. Returns, maximal family, and passage to exponents

For two occurrences of a depth-n bispecial, their starts decode through n complete synchronized bodies to starts of the same zero seed. The intervening nonempty preimage word starts with zero. Its n-fold image therefore has length at least P_n. This proves the claimed lower bound on every occurrence gap, including overlapping occurrences; a prefix-only recognizability argument would not have sufficed, but the complete-body argument does.

The two shifted copies of 0^(T+s-1) inside the maximal zero run have gap one and distinct left/right contexts. Applying the substitution to those occurrences yields gaps P_n and the claimed maximal bispecial family. The pair orbit starting from {0,1} has reward sequence repeating (t2,...,t_(m-1),T). A top plateau can delay the first drop; if all the first m-1 digits equal T, every reward is T, so the stated reward period remains valid even when the pair itself has a different cycle length.

The weighted dominance argument is sound. From P_(q+1)>=T P_q+1,

    (T-s) sum_(i<r) P_i <= (T-1) sum_(i<r) P_i < P_r.

Losing one seed unit therefore outweighs every possible suffix-reward advantage. For the maximal seed, when s>=2 the only right letters are 0 and 1. When s=1, they are 0 through the final top-plateau index h. Any distinct pair other than {0,1} encounters a lower reward strictly earlier, unless every reward is T. Its first integer loss likewise outweighs all later possible gains. This proves dominance for every finite weighted prefix, not merely in the limit.

Primitive substitution gives uniform recurrence. Unbounded bispecial lengths exclude periodicity. The manuscript's argument that fixed-period repetition lengths are bounded is valid: a sufficiently long periodic block would otherwise contain every factor of length p+1 and force the whole language to be p-periodic. In a two-sided extension, maximal common blocks of two shifted occurrences are therefore finite and bispecial. This gives the upper reduction

    E(U) = T+s+sup_n S_n/P_n.

The exhibited copies give a repetition of length |w_n|+P_n. A smaller period q<P_n would create an occurrence of the whole prefix w_n at position q, contradicting the return bound. Thus their least periods are exactly P_n and tend to infinity.

Perron--Frobenius and a geometrically dominated tail give S_n/P_n -> V. Bounded bispecial depth gives bounded bispecial length, hence exponent tending to at most one when the periods diverge; unbounded depth has the displayed limit. This proves the E* reduction without conflating arbitrary periods with least periods.

## 3. Stochastic discrepancy identity and signed finite criterion

The quantities lambda_i decrease strictly from lambda_0=1 to lambda_m=0. The lower bound on each difference follows by replacing the later digits with the larger t_(i+1) in the geometric sum. Thus alpha_i=lambda_(i-1)-lambda_i is a positive probability law.

I checked the discrepancy recurrence directly from the incidence matrix:

    D_i(n+1)=D_(i+1)(n)-lambda_i D_1(n).

With E_i=D_i-D_(i-1), this gives the stated column-stochastic countdown matrix K, whose first column is alpha. The initial increment vector is alpha-e_m and K^m e_m=alpha, so

    E(n)=(K^(n+m)-K^n)e_m.

Every coordinate of K^n alpha is positive. Its proper cumulative masses are strictly between zero and one, while the cumulative masses of K^n e_m lie in [0,1]. Therefore -1<D_i(n)<1, including all boundary indices used later.

The characteristic-polynomial factorization is correct. Since all alpha_i>0, 1-sum alpha_i z^i has no zero in |z|<=1 other than z=1; that zero cancels against 1-z and G(1)>0. Consequently all non-Perron eigenvalues of A are inside the unit disk, which justifies invertibility of A^(m-1)-I and the unique rational periodic offset sequence.

Writing q_(n,i)=p_(n-i) gives exactly the cyclic equation (5.1): at residue r=0, its right side T is the terminal periodic reward; at other residues it is t_(r+1). The first and last coordinates repeat one cyclic entry, so the two identities for B and b_n are correct.

The affine iteration yields W_n=A^n q_0-q_n and lambda^T q_0=V. Summation by parts gives

    R_n=B+p_n+h^T K^n e_m.

For 0<=r<m, K^r e_m=e_(m-r), so all coordinates of h are determined by those m initial slacks. The finite strict criterion therefore genuinely propagates to every n by stochastic averaging. It does not assume the q coordinates are nonnegative. The separate binary case has p_0=T/(T+s-1)>0 and is valid.

## 4. Cyclic absorption representation

The generator calculation in (6.1) checks algebraically. If C is the cyclic backward shift, applying C^(-1)(I-C) to sum t_j C^j-I gives

    (T+1-Delta_ell)I-C^(-1)-sC-sum_(j<ell) Delta_j C^j.

This is precisely L, since T+1-Delta_ell=omega. The right side at r<H is -Delta_(r+1). Thus v_r=p_H-p_r solves the finite Dirichlet system for absorption through a Delta-labelled edge. Separate labels are necessary when edges coincide, and the proof retains them, including ell=2.

The base +1 path has positive probability from every state and reaches H without a Delta-labelled final edge. Hence 0<=v_r<1 and osc(p)<1. No strict digit drop is needed.

## 5. Infinite integer walk and descending ladders

The increment distribution has negative mean (1-sum t_j)/(T+1). The bounded stopping-time calculation correctly proves finite expected negative-exit time from every nonnegative start: the stopped position is bounded below by -m, giving E(tau)<= (r+m)/(-mu).

The proposed killed occupation measure G_k=(T+1) beta^(-k-1) satisfies both the zero-state and positive-state balance equations. Crucially, the manuscript also proves uniqueness as an actual occupation measure: G is summable, killing occurs almost surely from every initial state, and the mass of G K_+^N tends to zero by dominated convergence. Thus there is no unsupported infinite-state harmonic-function inference.

Summing the flux into -i gives

    sum_(j>=i) Delta_j beta^(i-j-1)=alpha_i.

The equality telescopes. Strong Markov and translation invariance therefore identify alpha as the independent strict descending-ladder increment law. A first crossing landing exactly at -n is equivalent to n being a ladder renewal epoch. This also identifies u_n with the return probabilities for state 1 of K, and gives D_1(r)=u_(r+1) for 0<=r<=m-2.

## 6. The decisive comparison and the final initial index

The initial substitution-length recurrence gives the harmonic scale function P_r/P_H on the strip 0,...,H, with zero below zero. Upward jumps have size one, so they cannot overshoot H. Finite Dirichlet uniqueness proves the claimed hitting probability.

The event inclusion in (8.3) is valid. On first negative exit at -1 before hitting H, every previous integer state lies in 0,...,H-1, and the final downward jump has size at most H=ell-1. Thus it is a Delta-labelled jump and projects to the first cyclic hit of H. Neither the -ell self-loop nor the terminal -m jump can be the final edge of this event. The rest of the exit-at--1 probability is exactly the hit-H-first probability times u_ell. This yields

    u_(r+1)<=v_r+(P_r/P_H)u_ell.

At r=H the formula is an equality, so that boundary is included.

The strict estimate

    delta P_H >= (beta-s) beta^(ell-1)/(beta^ell-1)
              > (beta-s)/beta >= u_ell

uses only P_H>=beta^H and u_ell<=1-alpha_m=1-s/beta. These are valid, and beta>s supplies strictness even for constant digits. This proves the finite margins at r=0,...,H.

The last required initial index r=ell is separately and correctly handled. Here S_ell=F_1(ell)+(T-s), while D_1(ell)<0 because K^ell e_m=e_1 and the other probability vector is strictly positive in every coordinate. Therefore R_ell>V=R_0, and p_ell=p_0 transfers the already established index-zero margin. All hypotheses of the signed finite criterion now hold.

Consequently R_n>0 for all n, indeed R_n>1-osc(p)>0 for m>=3. Together with the complete word reduction and the convergence S_n/P_n->V, this proves all the stated conclusions. No finite factor attains the limiting value because its bispecial bound occurs at a finite depth and has strictly positive slack.

## Review boundaries

The finite diagnostic scripts and reported census were not replayed; they are explicitly corroborative and unnecessary for the analytic proof. No alternate parameter scan would address an unresolved risk in the argument above. I found no proof gap requiring a revision of the reviewed blob. Primary-source novelty and final project accounting remain for the separately assigned source review and the designated promotion writer.
