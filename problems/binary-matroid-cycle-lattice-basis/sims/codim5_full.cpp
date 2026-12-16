// Exact finite certificate for arbitrary systematic binary codes of codimension five.
// Compile: g++ -std=c++17 -O3 codim5_full.cpp -o codim5 && ./codim5
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
#include <unordered_set>
#include <map>
#include <set>
using namespace std;
using Mask=uint32_t;
using Rows=array<int,5>;
using V=array<long long,5>;
const Mask ALL=0xfffffffeu;
vector<int> bits(Mask x){vector<int> v;while(x){int i=__builtin_ctz(x);x&=x-1;v.push_back(i);}return v;}
int pc(Mask x){return __builtin_popcount(x);}
Mask rm(const Rows &r){Mask x=0;for(int a:r)x|=1u<<a;return x;}
Rows from_mask(Mask m){Rows r{};int j=0;for(int x:bits(m))r[j++]=x;assert(j==5);return r;}
V bv(int t){V v{};for(int j=0;j<5;j++)v[j]=t>>j&1;return v;}
long long det(array<V,5> a){long long prev=1,sign=1;
 for(int k=0;k<4;k++){
  int p=k;while(p<5&&!a[p][k])p++;if(p==5)return 0;
  if(p!=k){swap(a[p],a[k]);sign=-sign;}
  long long x=a[k][k];for(int i=k+1;i<5;i++){for(int j=k+1;j<5;j++){long long t=x*a[i][j]-a[i][k]*a[k][j];assert(t%prev==0);a[i][j]=t/prev;}a[i][k]=0;}prev=x;
 }
 return sign*a[4][4];
}
long long bdet(const Rows &r){array<V,5>a{};for(int i=0;i<5;i++)a[i]=bv(r[i]);return det(a);}
vector<array<int,32>> perms;
void init(){array<int,5> p={0,1,2,3,4};do{array<int,32> f{};for(int x=0;x<32;x++)for(int j=0;j<5;j++)if(x>>j&1)f[x]|=1<<p[j];perms.push_back(f);}while(next_permutation(p.begin(),p.end()));}
Mask canon(const Rows &r){Mask z=~0u;for(auto &f:perms){Mask t=0;for(int a:r)t|=1u<<f[a];z=min(z,t);}return z;}
// All maximal cliques via Bron--Kerbosch with a pivot.
template<class F> void bk(const array<Mask,32>& adj,Mask R,Mask P,Mask X,F &callback){
 if(!(P|X)){callback(R);return;}
 int u=-1,best=-1;for(int i:bits(P|X)){int n=pc(P&adj[i]);if(n>best){best=n;u=i;}}
 for(int v:bits(P&~adj[u])){Mask b=1u<<v;bk(adj,R|b,P&adj[v],X&adj[v],callback);P^=b;X|=b;}
}
Mask pairmask(Mask T,Mask doubles){Mask p=doubles;auto ts=bits(T);for(size_t i=0;i<ts.size();i++)for(size_t j=0;j<i;j++)if(int x=ts[i]&ts[j])p|=1u<<x;return p;}
// A basis candidate obtained by fraction-free min-v2 pivoting. The candidate
// is ALWAYS checked by direct exact determinant divisibility; correctness
// of the search heuristic is not an assumption of the certificate.
vector<int> choose(const vector<V>& rows,int shift){int m=rows.size();vector<V>D;vector<int>I;for(int i=0;i<m;i++){int j=(i+shift)%m;D.push_back(rows[j]);I.push_back(j);}long long prev=1;
 for(int k=0;k<5;k++){
  int pi=-1,pj=-1,w=100;for(int i=k;i<m;i++)for(int j=k;j<5;j++)if(D[i][j]){int z=__builtin_ctzll((unsigned long long)llabs(D[i][j]));if(z<w){w=z;pi=i;pj=j;}}
  if(pi<0)return {};
  swap(D[pi],D[k]);swap(I[pi],I[k]);if(pj!=k)for(auto &r:D)swap(r[pj],r[k]);long long p=D[k][k];
  for(int i=k+1;i<m;i++){long long c=D[i][k];for(int j=k+1;j<5;j++){long long x=p*D[i][j]-c*D[k][j];assert(x%prev==0);D[i][j]=x/prev;}D[i][k]=0;}prev=p;
 }
 I.resize(5);return I;
}
long long verify(const vector<V>& rows,const vector<int>& ii){if(ii.size()!=5)return 0;array<V,5>B;for(int j=0;j<5;j++)B[j]=rows[ii[j]];long long d=det(B);if(!d)return 0;
 // Check all rows with Cramer's rule. Rows are small: int64 is exact.
 for(auto &r:rows)for(int j=0;j<5;j++){auto A=B;A[j]=r;if(det(A)%d)return 0;}
 return llabs(d);
}
bool valid(Mask T,Mask D){auto ts=bits(T);for(int i=0;i<5;i++){int n=0;for(int t:ts)if(t>>i&1)n+=1+((D>>t)&1);if(n<2)return false;for(int j=0;j<i;j++){bool diff=false;for(int t:ts)if((t>>i&1)!=(t>>j&1))diff=true;if(!diff)return false;}}return true;}
vector<V> gen(Mask T,Mask D,bool expanded){vector<int>ts=bits(T);if(expanded)for(int t:bits(D))ts.push_back(t);assert(ts.size()<20);set<V> rows;int n=ts.size();
 // In the non-expanded case all subsets of distinct types, plus the vector
 // of every doubled type, generate the full lattice by the duplicate-pair identity.
 for(int mask=1;mask<(1<<n);mask++){V v{};for(int i=0;i<n;i++)if(mask>>i&1)for(int j=0;j<5;j++)v[j]+=ts[i]>>j&1;for(auto &x:v)x/=2;if(v!=V{})rows.insert(v);}
 if(!expanded)for(int t:bits(D))rows.insert(bv(t));
 return vector<V>(rows.begin(),rows.end());
}
int main(){init();map<int,long> hist;map<int,set<Mask>> reps;long n=0;
 for(int a=1;a<32;a++)for(int b=a+1;b<32;b++)for(int c=b+1;c<32;c++)for(int d=c+1;d<32;d++)for(int e=d+1;e<32;e++){
  Rows r{a,b,c,d,e};int v=llabs(bdet(r));hist[v]++;assert(v<=5);if(v>1&&v%2)reps[v].insert(canon(r));n++;
 }
 cout<<"binary square matrices "<<n<<"\n";for(auto [d,k]:hist)cout<<"det "<<d<<" count "<<k<<" odd-bad orbits "<<reps[d].size()<<"\n";
 long oddCl=0,oddHit=0;Mask EX=0;for(int t:{15,23,27,29,30})EX|=1u<<t;
 for(auto &[v,rr]:reps)for(Mask m:rr){Rows r=from_mask(m);Mask allow=0;for(int x=1;x<32;x++){
  bool good=true;for(int j=0;j<5;j++){Rows z=r;z[j]=x;if(llabs(bdet(z))==1){good=false;break;}}
  if(good)allow|=1u<<x;
 }
 array<Mask,32> adj{};for(int a=1;a<32;a++)for(int c=1;c<32;c++)if(a!=c&&(!(a&c)||(allow>>(a&c)&1)))adj[a]|=1u<<c;
 auto cb=[&](Mask T){oddCl++;Mask P=pairmask(T,T&allow);if((P&m)==m){oddHit++;assert(T==EX);assert(!(T&allow));Mask missing=0;for(int z:r){assert(pc(z)==3);missing|=31^z;}assert(missing==31);}};
 bk(adj,0,ALL,0,cb);
 }
 cout<<"odd-case maximal cliques "<<oddCl<<" realizing "<<oddHit<<"\n";
 // Explicit basis in exceptional configuration: all-ones from three types,
 // and four pair vectors corresponding to edges of a five-vertex path.
 array<V,5> exc{bv(31),bv(31^3),bv(31^6),bv(31^12),bv(31^24)};
 assert(llabs(det(exc))==1);
 for(int h:{4,5}){
  int ns=(1<<h)-1;array<Mask,32> adj{};Mask even=0;for(int a=1;a<32;a++){
   if(!(pc(a&ns)%2))even|=1u<<a;
   for(int b=1;b<32;b++)if(a!=b&&!(pc(a&b&ns)%2))adj[a]|=1u<<b;
  }
  unordered_set<uint64_t> seen;long cl=0,configs=0,valids=0,attempts=0,expanded=0;map<long long,long> inds;
  auto cb=[&](Mask T){cl++;auto ts=bits(T);auto rec=[&](auto&&self,int i,Mask P,Mask D)->void{
   if(i<(int)ts.size()){int t=ts[i];Mask b=1u<<t;self(self,i+1,P,D);self(self,i+1,P|b,D);if(even&b)self(self,i+1,P|b,D|b);return;}
   uint64_t key=uint64_t(P)|(uint64_t(D)<<32);if(!seen.insert(key).second)return;configs++;if(!valid(P,D))return;valids++;
   auto rows=gen(P,D,false);long long d=0;for(int sh=0;sh<(int)rows.size()&&!d;sh++){attempts++;d=verify(rows,choose(rows,sh));}
   if(!d){expanded++;auto all=gen(P,D,true);for(int sh=0;sh<(int)all.size()&&!d;sh++){attempts++;d=verify(all,choose(all,sh));}}
   if(!d){cerr<<"FAILED h="<<h<<" types="<<P<<" doubles="<<D<<" generators="<<rows.size()<<"\n";exit(1);}assert((d&(d-1))==0);inds[d]++;
  };rec(rec,0,0,0);};
  bk(adj,0,ALL,0,cb);cout<<"null-weight "<<h<<" maximal cliques "<<cl<<" distinct configs "<<configs<<" valid "<<valids<<" attempts "<<attempts<<" expanded "<<expanded<<" indices";for(auto [d,n]:inds)cout<<" "<<d<<":"<<n;cout<<"\n";
 }
 cout<<"PASS\n";
}
