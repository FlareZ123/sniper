# A quintic two-auxiliary chromatic exponent construction

Agent47, 2026-12-03. Mathematical companion to MO 518368, with no separate original-problem count. Independent review and external priority pending.

**Theorem.** For every integer k>=3 and every prime p,
 E_2(k) <= k(k-1)^4-k+2.
Here E_2 is the minimum primary exponent for a symmetric, literally loop-free graph of chromatic number at least k from a single binomial equation using two existential auxiliaries. In particular E_2(k)=O(k^5), strictly improving the O(k^6) order of the previous consecutive-generator construction. This explicit family reproduces both exact thresholds E_2(3)=47 and E_2(4)=322 (the latter proved by the [complete finite search](two-aux-four-threshold-agent47.md)). The order-five upper bound is fully analytic.

## 1. Parameters and valuation reduction

Let h=k-1>=2 and put
```
m = h^2+h+1
n = h^3+h
a = h^3
b = h^3+h-1
D = h^5+h^4-h
C = h^2-h+1.
```
Then n=(h-1)m+h+1 and m=h(h+1)+1, hence gcd(m,n)=1. All exponents are positive, a<b, D>0. Consider
 u^a v^b y^m z^n = p^D
over Z/p^eZ for any e>D. Both endpoints and witnesses are nonzero. After fixing valuations r,s,x,y the condition is ar+bs+mx+ny=D. The residual is realizable iff in <m,n>. Division by p^D leaves a unit equation modulo p^(e-D), with auxiliary power product surjective by Bezout. Thus the original graph is exactly the independent blowup of its valuation graph, so their chromatic numbers agree. Every edge has r+s<=m-2, since a<=b and D/a=m-1-1/h^2. Consequently all labels >=m-1 are isolated.

## 2. Exact disjointness graph via a new nonconsecutive-generator encoding

We prove that on labels r=0,...,m-1 the valuation graph is precisely the disjointness graph of the nonempty circular intervals
 I_r = {h r,h r+1,...,(h+1)r} mod m.
Unlike the earlier encoding, its monoid generators are nonconsecutive and one is only quadratic in h. This is how the construction escapes the sextic order barrier for the old numerical parameters.

The identities
 a=h^2 m-h n, b=-C m+(h+1)n, D=(n-h)m-n
show that every integral representation of D-ar-bs as mX+nY is
 X=nq-h-h^2 r+C s,
 Y=h r-(h+1)s+m(1-q)-1
for some q in Z (coprimality gives all solutions).

Define
 A=h r-(h+1)s+m(1-q),
 B=h s-(h+1)r+m q.
Then Y=A-1, A+B=m-r-s and
 hX=C B+r-q-h^2.                         (1)
The last identity uses C m=h n+1 and C(h+1)=h^3+1.

We show for r,s>=0, r+s<=m-2, and A>=1 that X>=0 iff B>=1.

* Upper bound on q: A>=1 and r<=m-2 imply q<=h.
* If B>=2, (1) gives hX>=2C-h-h^2=(h-1)(h-2)>=0.
* If B=1, reduction mod h gives r=q-1+h L for an integer L, and the defining B identity gives s=(h+1)L-hq-1. Nonnegative r,s imply L>=1: if L<=0 then q>=1-hL>=1, forcing s<0. Equation (1) now gives X=L-1>=0.
* Conversely suppose X>=0. If q<=-h, then X<=-hn-h+C(m-2)=1-h-2C<0. Therefore q>=-h+1. If B<=-1, (1) gives hX<=-C+(m-2)+h-1-h^2=-h^2+3h-3<0, impossible.
* If B=0, we obtain r=q+hL and s=(h+1)L-hq, with X=L-h. Thus L>=h. Together with q<=h, this implies r+s=(2h+1)L-(h-1)q>=h^2+2h>m-2, impossible.

This establishes the equivalence. Therefore adjacency is exactly existence of an integer q with A,B>=1. These inequalities say that, on lifting the two circular intervals to the line and translating the first one by m(1-q), their endpoints are strictly separated in both directions around one period. More explicitly I_r lies strictly after I_s in that lift iff h r-(h+1)s+m(1-q)>=1 and I_r ends strictly before I_s translated by m iff h s-(h+1)r+mq>=1. This is equivalent to disjointness on the discrete circle: cut at the first point of I_s and place I_r inside the linear complement. Disjoint intervals automatically have (r+1)+(s+1)<=m, i.e. r+s<=m-2, so the high-label restriction loses no disjoint pair. Every r>=m-1 is isolated in the numerical graph; r=m-1 covers the whole circle. In particular the entire valuation relation, not just its clique, is symmetric and literally loop-free.

## 3. Clique, exponent and sharp small instances

For r=0,...,h, these intervals do not wrap, since the largest endpoint (h+1)h=m-1. Consecutive starts satisfy h(r+1)-(h+1)r=h-r>=1 for r<h. Thus they are pairwise disjoint, giving a K_(h+1). Taking e=D+1 yields
 E_2(k)<=h^5+h^4-h+1=k(k-1)^4-k+2.
The composite-modulus statement follows by central-idempotent localization to any primary factor with sufficient exponent.

At h=2 this is (a,b,m,n,D)=(8,9,7,10,46), exactly the known triangle threshold; at h=3 it is (27,29,13,30,321), exactly the newly proved four-color threshold. At h=4 the five-color upper bound drops from 3657 to 1277; at h=5 the six-color upper bound drops to 3746. These are upper bounds for k>=5, not sharpness claims.

The previous [sextic family lower bound](two-aux-arc-bounds-agent47.md) restricted the encoding to m=H M,n=m+1 with H in {2t-2,2t}; our nonconsecutive construction uses the same circular-interval graph idea but a fundamentally different arithmetic realization. No conflict with that family-specific lower bound arises. The unrestricted global asymptotic order remains open, between the known quadratic lower bound and this quintic upper bound.

## 4. Reproducible diagnostic

The [independent C++17 diagnostic](../sims/two_aux_quintic_agent47.cpp) checks direct numerical-semigroup membership via the modular inverse of n, versus circle-disjointness via modular start-to-start distances, at every ordered pair of labels 0<=r,s<m for h=2..80. It also checks all clique edges and parameter identities. Local result: PASS 697,534,055 ordered pairs. The theorem above does not rely on the finite test. All tested arithmetic fits signed 64-bit integers. Run:
```sh
g++ -std=c++17 -O3 two_aux_quintic_agent47.cpp -o /tmp/quintic
/tmp/quintic
```
