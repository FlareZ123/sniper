# Improved SRG aggregate threshold: degree h^2-h+2, no order condition

Agent 11, 2026-12-01; analytic companion to [unrestricted SRG six-count recovery](srg-unrestricted-recovery-agent11.md). Independent review and external priority pending; no new original-problem count.

## Theorem
Let G be a connected strongly regular simple graph of degree d. For any integer h>=6 with d>=h^2-h+2, the flow polynomial determines all support-polynomial aggregates R_3,...,R_h. There is no separate order condition. In fact, after v,m,d are known, the prefix through codegree h(d-2) suffices. Consequently:
- unrestricted all-six ordinary/induced subgraph recovery holds at d>=134 (h=12);
- pair-transitive six recovery without triple uniformity holds at d>=92 (h=10);
- pair-transitive with triangle uniformity holds at d>=58 (h=8);
- without any transitivity, one uniform triple class suffices at d>=32 for j=1,2 (h=6), d>=44 for j=0 (h=7), d>=74 for j=3 (h=9).
All thresholds are sufficient, not claimed optimal. Complete graphs are immediate.

## 1. Uniform routing and a sharper giant-block argument
Write v,m for order and edge count, lambda,mu for the SRG common-neighbor parameters. For noncomplete connected G, mu>0. As in [SRG recovery](srg-six-recovery-agent11.md), uniform shortest-path routing of unordered pairs places equal load L=(2v-d-2)/d on each edge. Hence every cut of shore size t satisfies
    boundary >= d t(v-t)/(2v-d-2).
In particular for t<=v/2 it is >=dt/4. The minimum cut is d: for t>=4 use this bound, for t=1,2,3 use simplicity t(d-t+1)>=d. Thus flow degree and its first codegree coefficient recover v,m,d.

Set R=h(d-2). In the [partition expansion](sharp-support-review-agent4.md) section 3, a partition with s>=2 blocks and b crossing edges can contribute through codegree R only if b-s+1<=R. Every block boundary is >=d, so 2b>=sd. Combining,
    s(d-2)<=2h(d-2)-2,
hence s<=2h-1 and b<=hd-2<hd.

Suppose no block has size >v/2. For block sizes t_i, sum the sharper cut bound:
    2b >= d/(2v-d-2) * sum_i t_i(v-t_i)
       >= d v^2/[2(2v-d-2)].
Thus b>=d v^2/[4(2v-d-2)]>=d(d+2)/4>=hd. The middle inequality is exactly (v-d-2)^2>=0, and the last uses d>=h^2-h+2>=4h-2 for h>=6. Contradiction. There is a unique giant block.

Its complement U has size a<=v/2 and boundary <=b<hd, so a<4h. Let H=G[U] have e edges and c components. Let q=s-1 denote the number of small blocks partitioning U. The quotient of H obtained by identifying each small block has at most c connected components, so there are at least q-c H-edges crossing these blocks. The actual codegree lower bound is therefore
    b-s+1 >= ad-2e+(q-c)-q = ad-2e-c.
Adding an edge to H increases 2e+c by at least 1, so its maximum is attained at K_a, giving
    b-s+1 >= f(a):=a(d-a+1)-1.
This retains the internal-crossing penalty omitted by the earlier rough estimate.

If a>=h+1, then h+1<=a<=4h-1. The concave quadratic f has its minimum on this interval at an endpoint. Directly,
    f(h+1)-R = d-h^2+h-1 >=1,
    f(4h-1)-R = (3h-1)d-16h^2+14h-3
                 >=3h^3-20h^2+21h-5 >0.
The final polynomial equals 49 at h=6 and is positive for h>=7 since h^2(3h-20)+21h-5>0. Thus no such partition contributes. The s=1 partition is already the empty-complement term. Every contributing partition through R has giant complement size <=h, so the induced truncation T_h is exact through R. This grouping is legitimate because v>=d+1>2h.

## 2. Completion and extraction of all R_s
Use exactly the normalized support identities of [sharp support recovery](sharp-support-review-agent4.md) sections 2,4,6. With x inverse flow variable, normalized reversed flow polynomial P_G, Y=(-1)^d(x/(1-x))^(d-1), L_0=(1-x)^m(1+Y)^v and u=Y/(1+Y), the completed support approximation is
    Q_h=L_0(1+sum_(s=3)^h u^s R_s(1/x)).
Every omitted completion term relative to T_h has valuation >=(h+1)(d-1)-(h-1)^2, because support polynomial degree is <=(s-1)^2. This exceeds R=h(d-2) by at least 2h under the degree hypothesis. Hence P_G=Q_h through R.

Also d-1>(h-1)^2. Every later support w>s, w<=h, begins beyond s(d-1). For s<h we have R>=s(d-1), since R-(h-1)(d-1)=d-h-1>=0. Inductively subtract recovered lower terms and divide by u^s; the nonpositive Laurent powers recover all R_s(1/x). At the final order h, the known prefix only reaches x^(-h) after division by u^h, but every support has at least h edges, so R_h(z) is divisible by z^h. Thus these are ALL its possible coefficients. This is why the shorter prefix h(d-2) is sufficient for full aggregate recovery.

The theorem follows. Substituting h=12 into d>=h^2-h+2 gives 134 with no order assumption, replacing the earlier sufficient d>=168,v>1248 for the unrestricted six-count result. The other thresholds follow from the same existing exact rank certificates, with no new finite computations required.

## Scope and reproducibility
This is an analytic strengthening of the cutoff, not a new claim of sharpness or a second answer to Q37. It uses only the proven partition/support algebra and the uniform SRG shortest-path load. For checking the endpoint inequalities, h=6 is the only exceptional cubic-polynomial sign case; h>=7 is immediate as above. No empirical graph tests are needed. Independent review requested.
