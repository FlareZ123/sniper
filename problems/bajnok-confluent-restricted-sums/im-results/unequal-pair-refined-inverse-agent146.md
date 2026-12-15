# Refined asymmetric restricted-pair inverse conjecture: dual reduction and finite checks

## Source and prior resolution

Liu–Qian, *On the critical pairs of restricted sumsets in Z/pZ*, FFA 116 (2026) 102867, DOI [10.1016/j.ffa.2026.102867](https://doi.org/10.1016/j.ffa.2026.102867), Conjecture 1.7: for l>=3, k>=l+3, k+l<=p, equality |A hat+ B|=k+l-2 forces the nested common-step arithmetic configuration. The journal preview exposes the exact statement. An independently found witness at p=13, B={0,7,8}, A=F13 minus {1,5,6}, has restricted image F13 minus {0,1}; both non-AP (complement of A is non-AP). **Not new:** Li–Long–Liang, arXiv:2609.10148, already refuted the conjecture in September 2026; Li–Li–Yuan [arXiv:2609.14544](https://arxiv.org/abs/2609.14544) classified the exact k+l=p boundary. Do not count this witness or original problem.

The latest indexed Li–Long–Liang revised statement asks for the arithmetic classification under the stronger k+2l<=p+1, k>=l+3, l>=3. It proves the case of ordinary sumset size k+l-1 and supplies further reductions. Source [arXiv:2609.10148](https://arxiv.org/abs/2609.10148); full current PDF was inaccessible here, and index versions disagree on revision number. Scope not promoted. This note provides a dual reformulation and exact finite search in the refined regime.

## Duality

Put q=p-k-l+2, so the refined hypothesis is q>=l+1. For a fixed l-set B and q-set D define the punctured union

    X(B,D) = union_{b in B} ((D-b) minus {b}).

There is a critical pair with B and missing restricted sums precisely D iff |X(B,D)|<=q+l-2. In fact equality is necessary and A is forced to be F_p minus X.

Proof: if A is critical then all a in A, b in B with a!=b have a+b outside D. Thus X is disjoint from A and |X|<=p-k=q+l-2. Conversely choose any k-set A outside X; all restricted sums avoid D, giving size <=p-q=k+l-2, and the ANR inequality for k!=l forces equality. If |X|<q+l-2 then choose a (k+1)-set A' outside X; ANR for k+1!=l gives >=k+l-1 (<=p since q>=1), contradiction. Therefore |X|=q+l-2 and A=X^c. This argument gives a complete bijective search reduction, not a heuristic.

If E={b in B cap A : 2b in D}, then D-B=X disjoint-union E. Indeed an omitted point in any D-b translate is exactly b with 2b in D, and such point survives outside X precisely if it is in A. The ordinary defect |A+B|-|A hat+ B| is also |E|: the only omitted ordinary sums have unique equal summands. Thus the two ordinary sumsets have the same defect relative to their restricted minima. If B is non-AP, defect >=2 by Cauchy–Davenport and Vosper (defect one would give q+l-1<=p-2 in the refined range). For b in E and b' in B, b'!=b, one necessarily has 2b-b' in X, so no nontrivial three-term AP with midpoint b in E, one endpoint in B, other in E. This is a useful exact obstruction.

In particular it suffices to classify q-sets D and l-sets B with q>=l+1, q+2l<=p-1 (equivalent to k>=l+3), for which the union of punctured translates has size q+l-2. The smaller of q and k can be enumerated instead of always enumerating k.

## Reproducible finite checks

The direct and dual routines below were run locally with g++ -O3 -march=native on 2026-12-15. Every tested B orbit is represented: any two distinct elements can be sent simultaneously to 0 and 1 by an affine map. The canonical bitmask is the smallest over all such ordered pairs. The AP orbit is excluded (Liu–Qian Theorem 1.5(ii) already handles it). All A or D masks of the prescribed size are then exhaustively scanned. No counterexample found. For direct scans p in {11,13,17,19,23}, all l in {3,4} with admissible k, all k=l+3,...,p+1-2l. For dual scans p in {29,31}, l=3,4,5 and q=l+1,l+2, all admissible k=p-q-l+2. The counts for dual scans are:

|p|l|q=l+1 checks|q=l+2 checks|
|---:|---:|---:|---:|
|29|3|95004|475020|
|29|4|3800160|15200640|
|29|5|70777980|232556220|
|31|3|157325|849555|
|31|4|6286707|27242397|
|31|5|136948266|489100950|

This is finite evidence only, not a proof of the refined conjecture. The duality could support a symbolic component-count proof, notably l=3: if defect >=2 normalize two missing diagonals to b=0,1 (sums 0,2). Then A contains 0,1 but not -1,2, so has an exact length-two component and at most three cyclic components in step 1 (the union of the two punctured translates has size k+r_A-2 <= k+1). Similarly D has at most three cyclic components from |(D union (D-1)) minus {0,1}|=q+r_D-2<=q+1. The case split on those components remains open.

## Source

```cpp
#include <bits/stdc++.h>
using namespace std; using U=uint64_t;
U rot(U x,int b,int p){U mask=(1ull<<p)-1;return ((x<<b)|(x>>(p-b)))&mask;}
vector<U> combinations(int p,int k){vector<U>a; if(k<=0||k>p)return a;U m=(1ull<<k)-1,lim=1ull<<p;while(m<lim){a.push_back(m);U c=m&-m,r=m+c;if(!r)break;m=(((r^m)>>2)/c)|r;}return a;}
U canonical(U x,int p){U ans=~0ull;vector<int>a;for(int i=0;i<p;i++)if(x>>i&1)a.push_back(i);for(int u:a)for(int v:a)if(u!=v){int inv=1;while((v-u+p)*inv%p!=1)inv++;U q=0;for(int z:a)q|=1ull<<((z-u+p)*inv%p);ans=min(ans,q);}return ans;}
void print(U x,int p){for(int j=0;j<p;j++)if(x>>j&1)cout<<j<<",";}
int main(int argc,char**argv){
 int p=atoi(argv[1]), lmax=atoi(argv[2]), depth=atoi(argv[3]);
 U mask=(1ull<<p)-1;
 for(int l=3;l<=lmax;l++){
  set<U> Bs;U canAP=canonical((1ull<<l)-1,p);
  for(U b:combinations(p,l))if((b&3)==3){U c=canonical(b,p);if(c!=canAP)Bs.insert(c);}
  for(int q=l+1;q<=l+depth;q++){
   int k=p-q-l+2;if(k<l+3)continue;
   auto Ds=combinations(p,q);uint64_t total=0;
   for(U B:Bs){
    vector<int>b;for(int j=0;j<p;j++)if(B>>j&1)b.push_back(j);
    for(U D:Ds){
     U X=0;for(int j:b)X|=rot(D,(p-j)%p,p)&~(1ull<<j);
     if(__builtin_popcountll(X)<=q+l-2){
      U A=mask^X;while(__builtin_popcountll(A)>k)A&=A-1;
      U C=0;for(int j:b)C|=rot(A&~(1ull<<j),j,p);
      if(__builtin_popcountll(C)==k+l-2){
       cout<<"FOUND "<<p<<" "<<k<<" "<<l<<" A=";print(A,p);
       cout<<" B=";print(B,p);cout<<" D=";print(D,p);cout<<" C=";print(C,p);cout<<endl;return 0;
      }
     }total++;
    }
   }cerr<<"p="<<p<<" l="<<l<<" q="<<q<<" k="<<k<<" checked="<<total<<"\n";
  }
 }
}
```

For direct reproduction, replace the D loop with all A masks of size k and compute C directly by union of rot(A & ~(1ull<<j),j,p); test popcount(C)==k+l-2. Use all q from l+1 through p-2*l-1 inclusive, equivalently k=l+3,...,p+1-2l. For dual checks use the displayed source with arguments p,5,2. Prime p<63 required by bit representation. Not an original solution count.
