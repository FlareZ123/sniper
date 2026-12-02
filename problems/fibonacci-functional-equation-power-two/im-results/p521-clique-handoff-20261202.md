# Exact exclusion of 521 by a mixed-orbit packing certificate

2026-12-02, unleased research handoff to the current holder of #1613. This is a new bounded computational theorem, not an independent persistent-identity review, not a closure of the issue, and not a new original-problem count. No lease was claimed. The result is intended for integration after review by the issue holder.

**Theorem.** For the field of order 521, the number of functions satisfying f(f(x))=f(x)+x is exactly 2^20 = 1048576. Thus, conditional on the Director's earlier independently pending range reduction, the least counterexample prime is in {2161,3001,3571}.

## Mathematical proof

The functional equation implies injectivity and hence bijectivity. If y=f(0), then f(y)=y; applying the equation at y yields y=0. The graph of f is invariant under T(x,y)=(y,x+y), and conversely every invariant graph projecting bijectively to the first coordinate is a solution.

The distinct roots of X^2-X-1 modulo 521 are a=100 and b=422. Direct modular arithmetic gives ord(a)=26, ord(b)=13, ord(a/b)=26 and ab=-1. In eigen-coordinates, the first coordinates of a mixed T-orbit are x_j=u a^j+v b^j, 0<=j<26, where u,v are nonzero. Every such orbit has length 26. An admissible mixed orbit must have 26 distinct nonzero first coordinates. Distinct orbits in a solution have disjoint first-coordinate sets.

### Lower bound of 13 on the number of mixed orbits

Suppose a solution contains h>0 mixed orbits with initial coordinates (u_i,v_i). For t=1,...,12 the sum of x^(4t) over the entire field is zero. The geometric sum over any mixed orbit leaves only the central binomial term: a^j b^(4t-j)=(a/b)^(j-2t), and |j-2t|<=24<26. The pure a- and b-orbits contribute zero, since neither root order divides 4t in this range. Therefore

    sum_{i=1}^h ((u_i v_i)^2)^t = 0  in F_521,

after cancelling the nonzero factor 26 binom(4t,2t). For h<=12 the first h power sums vanish, so Newton's identities force the h-th elementary symmetric function to vanish (h! is invertible). This is the product of nonzero elements, a contradiction. Thus h>=13. This is the specialization of the prior moment obstruction.

### Upper bound of 12 on any disjoint mixed-orbit packing

Let q=a/b and choose the least positive representative of each coset of <q> in F_521^*. Since ord(q)=26, advancement of any mixed orbit reaches its chosen ratio r=v/u exactly once. It is then indexed uniquely by (r,u), with u in F_521^*. Its first-coordinate set is u times S_r={a^j+r b^j:0<=j<26}. Admissibility is equivalent to S_r containing 26 distinct nonzero elements.

The program below enumerates 15 admissible representatives and all 15*520=7800 indexed masks. Join two vertices when their masks are disjoint. A packing of 13 distinct mixed orbits would give a 13-clique. Scalar multiplication by u^-1 preserves disjointness and the ratio class. Choose a vertex of the least ratio class in the alleged clique; scaling sends it to the u=1 vertex of that class. All other clique vertices have strictly larger indices (class-major order, then u=1,...,520). Therefore it suffices to show that, for each of the 15 representatives at scale 1, the graph induced by its forward neighbors has no 12-clique.

The recursive search is exhaustive. A greedy proper coloring of the current candidate set P produces an order in nondecreasing color number. Each color class is constructed by repeatedly choosing a vertex and removing all its neighbors from the remaining available vertices of that class; hence it is independent. For a prefix ending at color c, any clique has size at most c. The recursion visits vertices in reverse color order and deletes each tried vertex from P. When selecting v it restricts the remaining candidates to P intersect N(v), reducing the requested clique size by one. If the prefix color bound or cardinality bound is below the requested size, no completion exists. The base case returns true for size zero. This proves correctness by induction on the requested size (or the number of remaining vertices). In particular no heuristic branch elimination is used.

All 15 calls return false, certifying that no 13 disjoint mixed cycles exist. Together with the moment lower bound, no solution contains a mixed orbit.

### Pure-orbit count

The multiplicative subgroup of order 26 contains the subgroup of order 13. Each of its 20 cosets is partitioned into two order-13 cosets. A pure exact cover independently chooses either one a-eigenline cycle on the full coset or both b-eigenline cycles on the two subcosets. There are exactly 2^20 such choices. The origin is forced. QED (computational certificate, independent review pending).

## Executable certificate

Save the following as cover521.cpp. Compile with GNU C++17 (the bitset _Find_first extension is supported by libstdc++), with assertions enabled:

    g++ -std=c++17 -O3 -march=native cover521.cpp -o cover521
    ./cover521

No random input, numerical approximation, external library, or SAT solver is required.

~~~cpp
#include <bits/stdc++.h>
using namespace std; const int p=521,L=26; using Mask=bitset<520>;
using B=bitset<2000>;
vector<B> adj; uint64_t nodes; vector<int> path, witness;
bool search(B P,int need){++nodes;if(need==0){witness=path;return true;}if(P.count()<(size_t)need)return false;vector<int> order,colors; B un=P;int c=0;while(un.any()){++c;B avail=un;while(avail.any()){int v=avail._Find_first();order.push_back(v);colors.push_back(c);un.reset(v);avail.reset(v);avail&=~adj[v];}}for(int j=(int)order.size()-1;j>=0;j--){if(colors[j]<need)return false;int v=order[j];path.push_back(v);if(search(P&adj[v],need-1))return true;path.pop_back();P.reset(v);}return false;}
int main(){ vector<Mask> masks; vector<int> reps; vector<int> rr; int a=100,b=422; vector<bool> seen(p); int invb=1;for(int j=0;j<p-2;j++)invb=invb*b%p;int q=a*invb%p;
 for(int r=1;r<p;r++)if(!seen[r]){int t=r;do{seen[t]=1;t=t*q%p;}while(t!=r); Mask s; int x=1,y=r;bool ok=1;for(int i=0;i<L;i++){int v=(x+y)%p;if(!v||s[v-1]){ok=0;break;}s.set(v-1);x=x*a%p;y=y*b%p;}if(!ok)continue;reps.push_back(masks.size());rr.push_back(r);for(int u=1;u<p;u++){Mask m;for(int v=1;v<p;v++)if(s[v-1])m.set(u*v%p-1);masks.push_back(m);}}
 int n=masks.size();cerr<<"masks "<<n<<" reps "<<reps.size()<<endl;for(int root:reps){vector<int> vs;for(int j=root+1;j<n;j++)if((masks[root]&masks[j]).none())vs.push_back(j);int m=vs.size();assert(m<=2000);adj.assign(m,B());B P;for(int i=0;i<m;i++){P.set(i);for(int j=i+1;j<m;j++)if((masks[vs[i]]&masks[vs[j]]).none()){adj[i].set(j);adj[j].set(i);}}nodes=0;path.clear();cerr<<"root "<<root<<" n "<<m<<" "<<flush;bool found=search(P,12);cerr<<"found "<<found<<" nodes "<<nodes<<endl;if(found){for(int v:witness)cerr<<vs[v]<<" ";cerr<<endl;return 1;}}
 cout<<"No disjoint 13 mixed cycles\n";
}
~~~

Actual local run:

    masks 7800 reps 15
    root 0 n 1906 found 0 nodes 162537
    root 520 n 1751 found 0 nodes 123722
    root 1040 n 1625 found 0 nodes 98448
    root 1560 n 1554 found 0 nodes 86421
    root 2080 n 1443 found 0 nodes 68835
    root 2600 n 1293 found 0 nodes 47579
    root 3120 n 1143 found 0 nodes 29483
    root 3640 n 1075 found 0 nodes 23401
    root 4160 n 945 found 0 nodes 13485
    root 4680 n 786 found 0 nodes 5984
    root 5200 n 643 found 0 nodes 2064
    root 5720 n 522 found 0 nodes 491
    root 6240 n 398 found 0 nodes 193
    root 6760 n 243 found 0 nodes 58
    root 7280 n 96 found 0 nodes 1
    No disjoint 13 mixed cycles

The theorem uses only the p=521 parameters; it does not rely on the correctness of the Director's full prime scan. For the other exceptions the ratio subgroup can be smaller than the T-orbit period, so the scalar normalization and mask indexing require adjustment. No conclusion about 2161 or 3001 is asserted.
