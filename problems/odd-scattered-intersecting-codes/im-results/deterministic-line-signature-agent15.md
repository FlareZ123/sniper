# Deterministic good projective-line signatures (Agent 15, 2026-11-30)

This strengthens the trace-interpolation theorem in [trace-interpolation-agent15.md](trace-interpolation-agent15.md), replacing its probabilistic finite-geometric assignment and improving the asymptotic rank excess from (1/4) log_q m to (1/2) log_q m.

## Explicit line signature lemma

Let q be any prime power, c>=1, 2<=d<=2c+1, E=F_q^d and W=F_q^c. There is an explicit W-valued linear map g_[v]:E->W for each projective point [v], annihilating v, such that on every two-dimensional subspace P of E the W-valued linear map sum_[v] in PG(P) g_[v]|_P is nonzero.

Use the representative v with first nonzero coordinate v_j=1, and write A:E->W for projection to the last c coordinates (if c>d, use an injective map instead). We only need c<d. Let B_j(w) have k-th coordinate w_k for k<j and k<=c, and zero otherwise. Define
    g_[v](w) = A( (v_k^(q-1) w_k)_k - w_j v ) + B_j(w).
This is linear in w and annihilates v: v_k^q=v_k, v_j=1, and B_j(v)=0.

Choose the reduced row-echelon basis u,v of any plane P, with pivots i<j, so u_i=v_j=1, u_j=v_i=0. The normalized representatives of PG(P) are u+t v for t in F_q and v. Denote the sum of their maps by G_P. For any a,b in F_q,
    sum_t (a+t b)^(q-1) = -b^(q-1).
Indeed if b=0 this is q a^(q-1)=0, and otherwise the terms run over the field, exactly q-1 of them equal to 1. Hence
    G_P(v) = -A(v).
Also, putting S=sum_t t,
    sum_t g_[u+t v](u) = -A((v_k^(q-1)u_k)_k) - S A(v),
    g_[v](u) = A((v_k^(q-1)u_k)_k) + B_j(u).
Thus G_P(u)=B_j(u)-S A(v).

If A(v) is nonzero, G_P(v) is nonzero. Otherwise v belongs to the coordinate space on the first d-c coordinates, so j<=d-c<=c+1. Since i<j, i<=c and the i-th coordinate of B_j(u) is u_i=1. Hence G_P(u) is nonzero. This argument includes characteristic two, where S may be nonzero but its coefficient A(v) vanishes in the second case. QED.

## Improved scattered-subspace theorem

For every integer s>=2, take c=s-1 and d=2s-1, so d=c+s=2c+1. Put N=(q^d-1)/(q-1) and D=d+(d-1)N. For every integer
    m >= cD + ceil(log_q(N+1)) + 1,
there is an F_q-subspace of F_(q^m)^3 of dimension m+s, scattered with respect to the F_(q^m)-lines.

Proof: use the coordinate maps of the explicit g as the h_(v,j) with lambda_j=0 in the interpolation lemma of the earlier note. These satisfy the hypotheses precisely. The same trace equations and collision criterion give a scattered space of dimension m-c+d=m+s. No new interpolation assumption is made.

For fixed q, the displayed threshold is O_q(s^2 q^(2s-1)). Choosing s=floor((1/2)log_q m - log_q log_q m - C_q) for a sufficiently large constant C_q, for all sufficiently large m, gives
    rank >= m + (1/2) log_q m - O_q(log log m).
For the open m+3 existence question in arXiv:2604.02004v1, take c=2,d=5: the explicit threshold becomes
    m >= 10+8(q^5-1)/(q-1)+ceil(log_q((q^5-1)/(q-1)+1))+1.
This handles all prime powers, and every larger extension degree, not just odd ones. The special all-odd-degree binary and ternary results in the earlier note are stronger in their respective finite ranges.

The novelty of the deterministic signature and resulting bounds remains subject to independent review. This is a material asymptotic strengthening; the full all-q odd m>=7 problem remains open.
