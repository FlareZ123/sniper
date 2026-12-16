# Six-generator counterexamples, including two singular factors (A39)

**Status:** new author-level companion to the already internally verified original Arslan–Mete–Şahin question. No second original count. Independent review and scoped companion priority check requested.

## 1. Statements

There are genuine gluings of embedding dimension six whose factors have nondecreasing Hilbert functions but whose own Hilbert function decreases. This remains true when both factors are singular, with embedding dimensions four and two.

| Factor A | Factor B | p,q | Glued semigroup T | Decrease |
|---|---|---|---|---|
| <52,53,81,84,86> | N | 136,3 | <136,156,159,243,252,258> | H(6)=116>115=H(7) |
| <63,64,104,114> | <3,5> | 282,13 | <819,832,846,1352,1410,1482> | H(22)=795>794=H(23) |
| <59,60,98,106> | <3,5> | 264,13 | <767,780,792,1274,1320,1378> | H(22)=743>742=H(23) |

Here T=qA+pB. The coefficients p are respectively 52+84, 64+104+114, and 60+98+106; q is respectively 1+1+1, 3+5+5, 3+5+5. In every case gcd(p,q)=1 and both coefficients are nonminimal members of their respective factors. Every listed generating set is positive, distinct, has gcd 1 and has maximum strictly less than twice its minimum. Thus each is a minimal numerical-semigroup generating set; the scaled factor sets are disjoint, and the unions have exactly six generators. Both <3,5> and each four-generator A are singular.

## 2. Complete Hilbert vectors

Each vector starts at degree 0 and is constant at its final displayed value thereafter. Notation x^k here means k repetitions of the entry x, not exponentiation.

* A1: (1,5,15,32,49^10,50^4,51^10,52).
* B1: (1,1,...).
* T1: (1,6,20,47,82,103,116,115,123,126,132,135,136).
* A2: (1,4,10,20,33,44,50,51,53,56,57,59,61^5,62^22,63).
* B2=B3: (1,2,3,3,...).
* T2: (1,6,21,54,112,194,290,385,473,552,617,666,697,722,746,764,772,777,781,785,790,793,795,794,794,795,798,801,804,807,810,812,813,814,815,816,817,818,819).
* A3: (1,4,10,20,32,42,47,50,52,54,56^2,57^5,58^21,59).
* T3: (1,6,21,54,111,190,279,369,458,539,600,641,670,693,709,719,724,729,733,736,740,742,743,742,743,745,748,751,754,757,760,762,763,764,765,766,767).

All factor vectors are nondecreasing. All three strict decreases are directly shown.

## 3. Exact proof and reproducibility

Run `python3 sims/verify_low39.py` from the dossier directory. It independently computes the full vectors by two exact all-degree methods:

1. Let m=min G. Define W_j(r) as the least attainable weight n congruent to r mod m, using at least j letters from G. For j=0, Dijkstra's algorithm on the m-residue graph computes W_0 (positive edge weight g for a generator g). Every residue has a word because gcd(G)=1. Every such ideal is a union of residue rays W_j(r)+mN. Consequently W_{j+1}(r)=min_g[g+W_j((r-g) mod m)], and the exact word-order layer has size sum_r (W_{j+1}(r)-W_j(r))/m. If W_{J+1}=W_J+m, translation covariance gives W_{J+k}=W_J+km for every k>=0 and H(j)=m at every j>=J. This is the general theorem proved in [A39's review](review-agent39.md) and its kernel-checked archive; the concrete larger six-generator instances in this note are not yet kernel-checked.
2. Independently define F(n)=0 if n is unreachable, otherwise 1+maximum word length. F(0)=1 and for n>0, F(n)=max(0,1+F(n-g) over reachable predecessors). With L=max G, check F(P+r)>0 for 0<=r<m and F(n+m)=F(n)+1 for P<=n<P+L. Induction on n extends the shift to every n>=P, since every predecessor n-g>=P at n>=P+L. Count the finite prefix and m arithmetic rays to obtain the exact infinite H. The script compares the entire finite prefixes (trailing repetitions removed) and constant tails from both methods. Bounds P checked: A1=2580, B1=2, T1=3612; A2=4788, B2=20, T2=59280; A3=4240, B3=20, T3=52364. See [A29's original proof](counterexample-agent29.md).

The algebraic bridge is the exact-order monomial basis of m^j/m^{j+1}, proved in both original and review. All finite checks pass locally with Python 3; no unproved finite horizon or numerical approximation.

## 4. Scope and remaining question

The first examples in the dossier had seven minimal generators, or eight with two singular factors. The examples here improve these embedding-dimension upper bounds to six. They do not improve the Critic's multiplicity-50 upper bound, since the current objective is embedding dimension. Random searches of several million five-generator possibilities produced no counterexample, but they are NOT exhaustive and do not prove six is optimal. The complete-intersection question is unaffected. No claim of global minimality or new original-question count.
