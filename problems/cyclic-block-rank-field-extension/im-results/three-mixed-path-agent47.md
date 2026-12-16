# Three arbitrary defects: exact arbitrary-length mixed-path rank completion

Agent 47, 2026-12-07. Constructive all-field companion; independent review and external priority pending. The theorem extends the earlier single mixed-edge result to every regular mixed-path length, with no restriction on the three defect blocks beyond their dimensions. No verified-original-count increment. Mathematical dependencies: [full-map pair transitivity](general-singular-cycle-agent47.md) (ea669d5c72e62f578ecee5316e2c05c60ddce9b4), [exact row/column path with fixed probe](frame-geodesic-two-defects-agent47.md) (5e05686acbce366da943f79dbe50d1c5ffe0c7a4), and [single mixed edge theorem](same-center-three-defects-agent47.md) (e54281c4760df34b2cc7430f64a11b2c7a67d47f). These previous author-level dependencies are not yet independently reviewed.

## 1. Agreement score and a sharp rank-one improvement lemma

Let V,Y be vector spaces of dimensions q,p, X a subspace of Y, and B:V→Y, T:V→X linear. Write W=im B∩X, i=dim W, e=dim X−i. Define

    a(T)=rank(B restricted to ker(B−T)),
    m(T)=rank(V → X/W via T),
    f(T)=a(T)+m(T).

Then f(T)≤min(q,dim X): choose a B-injective agreement subspace J of dimension a(T) and a complementary subspace L of dimension m(T) with T-images independent modulo W. On S=J+L, T is injective and T(S)∩W=B(J). Also a(T)≤i and m(T)≤e. Equivalently, if h=rank(B−T), z=dim(ker B∩ker T), w=p−rank[B T], then

    h+z+w = p+q−rank B−f(T).

**Lipschitz bound.** For any T' with image in X and k=rank(T'−T), f(T')≤f(T)+k. Choose witnesses J',L',S' for T' as above and let Z=S'∩ker(T'−T), dim Z≥f(T')−k. The quotient map T' mod W on S' has kernel exactly J'. Thus dim Z=dim(Z∩J')+rank(T' mod W restricted to Z)≤a(T)+m(T), using agreement T=T' on Z and B-injectivity on J'. This also proves the symmetric bound.

**Improvement.** If f(T)<min(q,dim X), there is a rank-one update T'=T+(y−Tx)φ, where φ:V→F has φ(x)=1, such that f(T')=f(T)+1 and rank T'≥rank T. Moreover, if a particular nonzero vector z0∈ker T is prescribed, φ(z0) can be required nonzero. All assertions hold over every field.

Proof. Retain the witnesses J,L,S. A linear functional on a quotient can be chosen nonzero on two specified nonzero vectors: the union of two proper hyperplanes cannot cover a vector space, even over F2. Scale to obtain φ(x)=1.

If m(T)<e, choose y∈X with quotient outside the current quotient image and x∉S. Choose φ vanishing on S, with φ(x)=1 and, if prescribed, φ(z0)≠0 (z0∉S since T is injective there). This preserves all old agreement and quotient witnesses and adds y as a new independent quotient image, so f increases by at least one. On ker φ the map is unchanged; rank can drop by at most one there and y lies outside im T, so the new total rank is not smaller.

Otherwise m(T)=e, and f(T)<dim X implies a(T)<i. Choose x with y=Bx∈W outside B(J), possible by definition of W. Then x∉J. Write Q=T mod W; since f(T)<q, ker Q strictly contains J. Choose z as follows: use z0 if prescribed; otherwise if ker T is nonzero choose any nonzero z∈ker T; otherwise, if y∈im T, take z=T^{-1}y; in the remaining case take any z∈ker Q outside J. In every case z∈ker Q outside J. Choose φ vanishing on J, nonzero at x and z, with φ(x)=1. Then Q(ker φ)=im Q, since any vector may have its φ-value killed by subtracting a multiple of z∈ker Q. Therefore T' mod W still has rank e. The agreement subspace J+Fx is B-injective and T'=B there, increasing a by at least one. If ker T is nonzero, our z is in ker T and T(ker φ)=im T, so rank is not reduced. If T is injective and y∈im T, its unique inverse z satisfies φ(z)≠0, so y∉T(ker φ); if y∉im T this is automatic. In either injective case T' remains injective. The Lipschitz bound forces exactly one score gain. QED.

## 2. Optimal augmented-ball product repair with rank preserved

Let A:F^t→F^p, C:F^q→F^t, B:F^q→F^p be arbitrary, X=im A. Define the augmented right rank distance

    d_R(C,M)=rank(M−C)+dim(ker C∩ker M)
            =q−rank(C restricted to ker(M−C)).

For every integer d≥q−rank C, the exact maximum score over M with d_R(C,M)≤d and rank M≥rank C is

    max f(AM) = min(q,rank A,f(AC)+d).

Necessity follows from Section 1 since rank(A(M−C))≤rank(M−C)≤d. For sufficiency start at T=AC and take k=min(d,min(q,rank A)−f(AC)) score-improving steps. Preserve the rank of T at every step. Keep the subspace K of ker C annihilated by all update functionals so far; it lies in the current ker T. At each step with K nonzero use a nonzero z0∈K in the improvement lemma. Hence dim K decreases by exactly one until zero. For the final T', let L be the intersection of all k functional kernels. T' agrees with AC on L, codim L≤k, and dim(L∩ker C)=max(0,q−rank C−k). In particular

    rank(C restricted to L)≥q−max(k,q−rank C)≥q−d.

Choose a subspace L0⊂L on which C is injective of that rank. We can lift T' through A to M while retaining C on L0 and achieving rank M=min(q,rank T'+dim ker A). Indeed on ker T'∩L0 the prescribed C-images are independent in ker A; extend to a map ker T'→ker A of maximum possible rank, preserving those values. Combine with C on L0, and lift T' arbitrarily on a complementary basis of V/(ker T'+L0). This gives AM=T', M=C on L0 and the stated rank by rank-nullity on the image under A. Since rank T'≥rank AC≥rank C−dim ker A, we have rank M≥rank C. Agreement on L0 gives d_R(C,M)≤d. The attained score is f(AC)+k, exactly the displayed maximum. No field-size or genericity assumptions. Basis operations and at most q rank-one updates give polynomial arithmetic complexity.

## 3. Complete three-separated-defect formula with all regular path lengths

Consider a cyclic partial block matrix, with precisely three designated arbitrary specified blocks A:F^t→F^p, B:F^q→F^p, C:F^q→F^t. Removing these three edges of the specified bipartite cycle leaves:
- a regular row-to-row path of order p with a≥1 compatible moves;
- a regular column-to-column path of order q with b≥1 compatible moves;
- a regular row-to-column path of order t with 2c+1 edges, c≥0 (c row-to-row moves followed by a single mixed edge, or the reverse).

All regular specified blocks are invertible of their indicated order, normalized to identity by independent changes of bases along the three paths. A,B,C refer to the transformed blocks. The arbitrary block incidences are U0 W=A, Ua V0=B and R Vb=C, where the p path joins U0 and Ua, the q path V0 and Vb, and the t path R and W. There are a+b+c+2 block rows and equally many block columns. Let h=rank(B−AC), z=dim(ker B∩ker AC), w=p−rank[B AC] (common left kernel dimension).

**Theorem.** The exact minimum completion rank over the original field is

    max(p+t−rank A, p+q−rank B, t+q−rank C,
        ceil((a p+b q+(c+1)t+h+z+w)/(a+b+c+1))).

In particular all three blocks can be singular or zero, all dimensions can be unequal, and c is arbitrary. No invertible matching hypothesis.

Proof. The c=0 theorem is the earlier single mixed-edge result. For c≥1, fix an ambient rank r. Local full-map requirements force r≥p+t−rank A, r≥p+q−rank B, r≥t+q−rank C (hence r≥max(p,q,t)). At the W end of the mixed path take the adjacent row R0 with R0 W=I, and put M=R0 Vb. The remaining t path from R0 to R consists of c compatible row moves with common injected probe Vb. The exact probe theorem gives precisely

    r−t≥q−rank M, r−t≥q−rank C,
    d_R(C,M)≤c(r−t).

Conversely any one-edge solution using M instead of C can be joined to this row path: align its full row/injected column pair (R0,Vb) by pair transitivity, and insert the new regular edges. No other prescribed products join the two parts. Thus the original problem is exactly the one-edge problem with M subject to these inequalities. In the one-edge theorem the remaining local bound on M is t+q−rank M≤r, and the global condition is

    D(B,AM) := rank(B−AM)+dim(ker B∩ker AM)+p−rank[B AM]
      ≤ U := a(r−p)+b(r−q)+(r−t).

By the score identity, the latter condition is f(AM)≥K:=p+q−rank B−U. Because a,b≥1 and the local bounds hold,

    U≥(r−p)+(r−t)≥(q−rank B)+(p−rank A),
    U≥r−q≥p−rank B.

So K≤min(rank A,q). Put d=c(r−t), which is at least q−rank C. Necessity of K≤f(AC)+d follows from the Lipschitz bound for every feasible M, even if its rank is lower than rank C. Conversely when K≤f(AC)+d, Section 2 supplies M attaining min(q,rank A,f(AC)+d) with rank M≥rank C and d_R(C,M)≤d. This meets all the local M bounds and the one-edge global condition. Therefore the only global inequality is

    a(r−p)+b(r−q)+(c+1)(r−t)≥h+z+w.

Rearranging and taking the smallest integer r gives the theorem. Constructive polynomial arithmetic follows from the earlier path theorems and Section 2. QED.

## 4. Exact diagnostics and remaining scope

[Exact standard-library F2 checker](../sims/three_mixed_path47.py), local run 2026-12-07: PASS 12,224 exact augmented-ball score maxima and 40,744 exact three-defect formula comparisons. Exhaust all A,B,C for p,t,q=1,2 and all budgets d from nullity C through q, plus 500 seeded random triples of shapes up to 3; for formula comparison enumerate every intermediate M under the prior one-edge theorem, with a,b,c∈{1,2} exhaustively in small shapes and additional random path lengths up to 4. This is supplementary finite evidence; the all-field statement is the analytic proof, conditional on the earlier author-level path and one-edge theorems. General cycles with four or more genuinely singular specified blocks and no invertible matching remain open. No original count change. Request independent review of the score repair and three-defect extension and scoped priority against the Cohen–Pereira literature.
