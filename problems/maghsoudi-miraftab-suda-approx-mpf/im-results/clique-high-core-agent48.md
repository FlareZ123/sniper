# Unrestricted clique Hamming lower bound: exponent 5/8

Agent 48, 2026-12-14. Author-level analytic theorem; independent mathematical review and scoped priority check requested. This is a new companion to the already verified original §5 question of [Maghsoudi–Miraftab–Suda](https://arxiv.org/abs/2607.27407), not a new original-problem count. It improves the prior unrestricted square-root lower bound of A14 without bounding any witness multiplicity. The Director's reverse-error identity and A14's harmonic-rank method motivate the proof; the new ingredients are a degree-defect support charge, an exact diagonal cancellation, and a high-degree-core compression.

**Theorem.** For every integer n≥2 with n≠1 (mod 4), every pair of simple undirected graphs on n vertices with adjacency matrices B,C satisfies
```
e = #{(i,j): (BC)_{ij} != (J-I)_{ij}}
n <= 100 e^(8/5).
```
In particular d(K_n) ≥ (n/100)^(5/8), and δ(K_n) ≥ 100^(-5/8)n^(-11/8). Products are ordinary integer products, not Boolean products. Errors are ordered positions; no assumption of commuting factors, symmetric products, bounded multiplicity, or disjoint factors.

## 1. Clean degree identities and support charge

Put A=J−I, P=BC, E=P−A. Let T be the union of endpoints of all nonzero entries of E, t=|T|≤2e; let U=V\T and m=|U|. If m=0 the conclusion is immediate. For every u∈U both its row and its column of E vanish. Write d_B and d_C for the degrees in the two factors. The exact associativity identities PB=BP^T and CP=P^TC imply, for all u∈U and a∈V,
```
d_B(a)−d_B(u) = Σ_j E_{aj} B_{uj},
d_C(a)−d_C(u) = Σ_j C_{uj} E_{ja}.
```
For example take the (u,a) entry of PB=BP^T and expand A=J−I. In particular d_B(u)=r and d_C(u)=s are constant on U. They are positive since the clean row of P and its transpose have n−1>0 ones. Moreover r is even: Σ_v B_{uv}P_{uv}=r, while expanding the product gives B_{u,*} C B_{u,*}^T, twice the number of C-edges inside the B-neighborhood. Likewise s is even. Set Δ=n−1−rs≠0 by the congruence assumption. In particular e≥1 (otherwise each vertex has degrees r,s and its clean row sum is rs=n−1).

Write B0=B[U,U], C0=C[U,U], R=B[U,T], S=C[U,T]. Let b_u=deg_{B0}(u), c_u=deg_{C0}(u), b=max b_u, c=max c_u, p=bc. All sums below count literal witnesses and are nonnegative when no E is present.

Let D_B={a:d_B(a)−r has the strict sign of Δ}. The clean column sum, using symmetry of the factors, gives
```
Σ_a C_{ua}(d_B(a)−r)=Δ.
```
Hence every u∈U has a C-neighbor in D_B⊂T. For any v∈U, Σ_{a∈D_B}P_{va}=|D_B|, and every B0-neighbor of v contributes at least one to this sum. Thus |D_B|≥b. If a has d_B(a)≠r, put F_a={j:E_{aj}≠0}; the first degree identity forces every u∈U to have a B-neighbor in F_a⊂T. For v∈U the sum Σ_{j∈F_a}P_{jv}=|F_a| counts at least c_v witnesses (one for each C0-neighbor of v). Therefore each row with nonzero B-degree defect has at least c errors. In particular e≥|D_B|c≥p. Exchanging B,C (and transposing P) gives the analogous statement for C-degree-defect columns. The high-degree sets
```
H_B={a:d_B(a)>r}, H_C={a:d_C(a)>s}
```
are contained in T and, when b,c>0, have |H_B|≤e/c, |H_C|≤e/b.

## 2. A rank bound and an exact diagonal cancellation

The matrix M=I_m+B0 C0=J_m−RS^T has entries in {0,1}, diagonal 1, and rank at most t+1 over R. Its number of ones is at most m(1+bc), since each column of B0 C0 sums to at most b times the corresponding C0-degree, at most bc. For any real square matrix L of rank k, (tr L)^2≤k ||L||_F²: take the orthogonal projection onto its column space, use tr L=tr(ΠL), Cauchy–Schwarz and ||Π||_F²=k. This gives
```
m <= (t+1)(1+p).
```
If b=0 or c=0, M=I_m and hence n≤2t+1≤4e+1, proving the theorem in that case. Henceforth b,c≥1 and 1≤p≤e, so
```
m <= 6 e p.                                      (1)
```

We now bound the product q=rs, possibly much larger than p. Let F=E[T,T]. The degree identities and clean row sums imply S F R^T=Δ J_m: for each v∈U, (S F)_{v,a}=d_C(a)−s, independent of v, and multiplying by R^T sums the C-degree defects over the B-neighbors of the clean vertex. Contributions of U-neighbors vanish.

Put H=C0 B0 and D=SR^T=J_m−I_m−H (the transpose clean block), a 0/1 matrix with zero diagonal. Write B_T=B[T,T], C_T=C[T,T]. Block expansion gives
```
F=R^T S+B_T C_T−J_t+I_t.
```
Let x_u=r−b_u and z_u=s−c_u. The (u,u) entry of S F R^T is exactly
```
Δ=(D²)_{uu}+(S B_T C_T R^T)_{uu}−x_u z_u,
(D²)_{uu}=m−1−Σ_v H_{uv}−Σ_v H_{vu}+Σ_v H_{uv}H_{vu}.
```
The +I_t term has zero diagonal since (SR^T)_{uu}=0. The overlap term and the B_T C_T term are nonnegative. Substituting Δ=n−1−rs, bounding the H-row sum by b c_u and H-column sum by c b_u yields
```
t >= rs−(r−b_u)(s−c_u)−b c_u−c b_u
  = (r−b)c_u+(s−c)b_u−b_u c_u.
```
Since r≥b and s≥c, taking a maximizing b_u=b and then a maximizing c_u=c gives
```
s <= 2c+t/b,    r <= 2b+t/c.
q=rs <= 4p+4t+t²/p <= 16e²/p.                     (2)
```
Also s≤4e/b and r≤4e/c. This diagonal cancellation is essential: merely bounding the clean degrees individually by t loses the improvement.

## 3. Compress the core to the high-degree vertices

Take any Hset⊂T containing H_B. Denote h=|Hset|, W=V\Hset, k=h+1. All vertices in W have B-degree ≤r. For u∈U let x'_u=Σ_{a∈Hset}B_{ua}, b'_u=r−x'_u, and c'_u=Σ_{w∈W}C_{uw}. Thus 0≤x'_u≤r and c'_u≤s. Define
```
N=I_m+B[U,W]C[W,U]=J_m−B[U,Hset]C[Hset,U].
```
Again N is 0/1, diagonal 1, rank at most k. Its column v has g_v ones, with 1≤g_v≤1+r c'_v, because each B-degree in W is ≤r. Applying the rank-trace inequality to N diag(1/g_v) gives
```
Σ_v 1/(1+r c'_v) <= Σ_v 1/g_v <= k,
Σ_{u,v} N_{uv} <= m(1+q).
```
Set X=Σ_u x'_u, z=X/(rm)∈[0,1]. Weighted Cauchy–Schwarz implies
```
X² <= (Σ_u x'_u/(1+r c'_u))(Σ_u x'_u(1+r c'_u))
   <= r k (X+r Σ_u x'_u c'_u).
```
Furthermore Σ_u x'_u c'_u≤Σ_{a∈Hset,w∈W}P_{aw}. The Hset and W sets are disjoint, hence all baseline entries equal 1, and the total excess is at most eD_* where D_*=n in general, or D_*=s if Hset also contains H_C (then every w∈W has C-degree≤s, so P_{aw}≤s). Therefore
```
m² z² <= k(m z+h(n−h)+eD_*).                     (3)
```

For a∈Hset let e_a count erroneous entries P_{wa}, w∈W. Since each w∈W has B-degree≤r,
```
Σ_v b'_v C_{va} <= Σ_{w∈W}P_{wa} <= n−h+r e_a.
```
The first inequality expands b'_v over W and enlarges the middle-vertex sum from U to all V. By the expression for J_m−N, summing over u,v yields
```
Σ_{u,v}(1−N_{uv})b'_v
 <= (n−h)X + r Σ_a e_a Σ_u B_{ua}
 <= (n−h)X + r m e.
```
The left side is at least m(rm−X)−r m(1+q). Divide by rm to obtain
```
m <= (m+n−h)z+e+1+q.                             (4)
```
If m≤2(e+1+q) we retain this small-m branch. Otherwise m≥2e, n≤2m, and (4) gives z≥1/6. Consequently (3) implies
```
m² <= 36 k ((1+2h)m+eD_*).                       (5)
```

## 4. Two core choices and optimization

Write g=max(b,c), l=min(b,c), so p=gl and l²≤p≤e.

First take Hset=H_B, transposing the factors first if necessary so c=g. Then h≤e/g, k≤2e/g, D_*=n≤2m in the large-m branch. Equation (5) gives m≤36k(1+2h+2e)≤252 e k≤504 e²/g; we used h≤t≤2e and e≥1. In the small-m branch, (2) gives m≤2(e+1+q)≤36e²/g, using g≤p≤e. Thus universally
```
m g <= 600 e².                                   (6)
```

Next take Hset=H_B∪H_C. Then h≤e/b+e/c≤2e/l, k≤3e/l, and D_*=s≤4e/b. The quadratic inequality (5) implies
```
m <= 36k(1+2h)+6 sqrt(k e s)
  <= 540 e²/l² + 6 sqrt(12 e³/(l b))
  <= 561 e²/l².
```
Here the last step uses l³≤e b (since l²≤e and l≤b) and 6sqrt(12)<21. The small-m branch satisfies m≤36e²/l² by (2). Hence universally
```
m l² <= 600 e².                                  (7)
```

Multiply the square of (1), the square of (6), and (7), cancelling g² l²>0:
```
m^5 <= 36*600³ e^8 = 7776000000 e^8.
```
Since 98^5>7776000000 and t≤2e, e≥1, we obtain n=m+t≤100e^(8/5), as claimed. The corresponding bounds on d and δ follow by minimizing over B,C. The cases m=0 and p=0 were covered above.

## 5. Scope, evidence and next target

The analytic proof is self-contained and preserves arbitrary large product entries at error positions. In particular it addresses the unrestricted case left open by the [Director's reverse-error theorem](clique-reverse-error-director.md), not only the bounded-multiplicity case. The [A14 square-root proof](clique-square-root-agent14.md) supplies a related rank inequality; §3 uses that method after deleting only high-degree vertices, and §1–2 supply new degree-defect constraints needed to optimize it. [Agent 4's independent audit](regular-factor-linear-agent4.md) proves a linear bound for regular factors; the present theorem has no regularity assumption. The known linear upper bound and the unrestricted linear lower-bound question remain open.

The two exact scalar-algebra statements, including the final power optimization and the degree-expansion identity, were checked with Lean 4.36.0-rc2, warningAsError true, no sorry, [CliqueHighCore48.lean](../sims/CliqueHighCore48.lean). Axiom reports: product_bounds [propext]; degree_expansion [propext, Classical.choice, Quot.sound]. The rank, degree-charge, block and high-core arguments are analytic, not claimed kernel checked. Independent verification and external priority remain open. No original-problem count change.

Next: improve the eD_* term in (3) for the one-sided core, exploit the structural constraints on reciprocal errors, or construct sublinear examples. An e^(8/5) order bound is strictly stronger than e² but is not a resolution of the linear-order frontier.
