#include <fstream>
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
using Mask=uint64_t;
using Rows=array<int,6>;
using V=array<long long,6>;
const Mask ALL=~Mask(1);
vector<int> bits(Mask x){vector<int> v;while(x){int i=__builtin_ctzll(x);x&=x-1;v.push_back(i);}return v;}
int pc(Mask x){return __builtin_popcountll(x);}
Mask rm(const Rows &r){Mask x=0;for(int a:r)x|=Mask(1)<<a;return x;}
Rows from_mask(Mask m){Rows r{};int j=0;for(int x:bits(m))r[j++]=x;assert(j==6);return r;}
V bv(int t){V v{};for(int j=0;j<6;j++)v[j]=t>>j&1;return v;}
long long det(array<V,6> a){long long prev=1,sign=1;
 for(int k=0;k<5;k++){
  int p=k;while(p<6&&!a[p][k])p++;if(p==6)return 0;
  if(p!=k){swap(a[p],a[k]);sign=-sign;}
  long long x=a[k][k];for(int i=k+1;i<6;i++){for(int j=k+1;j<6;j++){long long t=x*a[i][j]-a[i][k]*a[k][j];assert(t%prev==0);a[i][j]=t/prev;}a[i][k]=0;}prev=x;
 }
 return sign*a[5][5];
}
long long bdet(const Rows &r){array<V,6>a{};for(int i=0;i<6;i++)a[i]=bv(r[i]);return det(a);}
vector<array<int,64>> perms;
void init(){array<int,6> p={0,1,2,3,4,5};do{array<int,64> f{};for(int x=0;x<64;x++)for(int j=0;j<6;j++)if(x>>j&1)f[x]|=1<<p[j];perms.push_back(f);}while(next_permutation(p.begin(),p.end()));}
Mask canon(const Rows &r){Mask z=~Mask(0);for(auto &f:perms){Mask t=0;for(int a:r)t|=Mask(1)<<f[a];z=min(z,t);}return z;}
// All maximal cliques via Bron--Kerbosch with a pivot.
template<class F> void bk(const array<Mask,64>& adj,Mask R,Mask P,Mask X,F &callback){
 if(!(P|X)){callback(R);return;}
 int u=-1,best=-1;for(int i:bits(P|X)){int n=pc(P&adj[i]);if(n>best){best=n;u=i;}}
 for(int v:bits(P&~adj[u])){Mask b=Mask(1)<<v;bk(adj,R|b,P&adj[v],X&adj[v],callback);P^=b;X|=b;}
}
Mask pairmask(Mask T,Mask doubles){Mask p=doubles;auto ts=bits(T);for(size_t i=0;i<ts.size();i++)for(size_t j=0;j<i;j++)if(int x=ts[i]&ts[j])p|=Mask(1)<<x;return p;}
// A basis candidate obtained by fraction-free min-v2 pivoting. The candidate
// is ALWAYS checked by direct exact determinant divisibility; correctness
// of the search heuristic is not an assumption of the certificate.
vector<int> choose(const vector<V>& rows,int shift){int m=rows.size();vector<V>D;vector<int>I;for(int i=0;i<m;i++){int j=(i+shift)%m;D.push_back(rows[j]);I.push_back(j);}long long prev=1;
 for(int k=0;k<6;k++){
  int pi=-1,pj=-1,w=100;for(int i=k;i<m;i++)for(int j=k;j<6;j++)if(D[i][j]){int z=__builtin_ctzll((unsigned long long)llabs(D[i][j]));if(z<w){w=z;pi=i;pj=j;}}
  if(pi<0)return {};
  swap(D[pi],D[k]);swap(I[pi],I[k]);if(pj!=k)for(auto &r:D)swap(r[pj],r[k]);long long p=D[k][k];
  for(int i=k+1;i<m;i++){long long c=D[i][k];for(int j=k+1;j<6;j++){long long x=p*D[i][j]-c*D[k][j];assert(x%prev==0);D[i][j]=x/prev;}D[i][k]=0;}prev=p;
 }
 I.resize(6);return I;
}
long long verify(const vector<V>& rows,const vector<int>& ii){if(ii.size()!=6)return 0;array<V,6>B;for(int j=0;j<6;j++)B[j]=rows[ii[j]];long long d=det(B);if(!d)return 0;
 // Check all rows with Cramer's rule. Rows are small: int64 is exact.
 for(auto &r:rows)for(int j=0;j<6;j++){auto A=B;A[j]=r;if(det(A)%d)return 0;}
 return llabs(d);
}
bool valid(Mask T,Mask D){auto ts=bits(T);for(int i=0;i<6;i++){int n=0;for(int t:ts)if(t>>i&1)n+=1+((D>>t)&1);if(n<2)return false;for(int j=0;j<i;j++){bool diff=false;for(int t:ts)if((t>>i&1)!=(t>>j&1))diff=true;if(!diff)return false;}}return true;}
vector<V> gen(Mask T,Mask D,bool expanded){vector<int>ts=bits(T);if(expanded)for(int t:bits(D))ts.push_back(t);assert(ts.size()<20);set<V> rows;int n=ts.size();
 // In the non-expanded case all subsets of distinct types, plus the vector
 // of every doubled type, generate the full lattice by the duplicate-pair identity.
 for(int mask=1;mask<(1<<n);mask++){V v{};for(int i=0;i<n;i++)if(mask>>i&1)for(int j=0;j<6;j++)v[j]+=ts[i]>>j&1;for(auto &x:v)x/=2;if(v!=V{})rows.insert(v);}
 if(!expanded)for(int t:bits(D))rows.insert(bv(t));
 return vector<V>(rows.begin(),rows.end());
}
using Config=pair<Mask,Mask>;
long checks=0,attempts=0,expanded=0;map<long long,long> inds;
long long check_config(Mask P,Mask D){
 auto rows=gen(P,D,false);long long d=0;
 for(int sh=0;sh<(int)rows.size()&&!d;sh++){attempts++;d=verify(rows,choose(rows,sh));}
 if(!d){expanded++;auto all=gen(P,D,true);for(int sh=0;sh<(int)all.size()&&!d;sh++){attempts++;d=verify(all,choose(all,sh));}}
 if(!d){cerr<<"FAILED types="<<P<<" doubles="<<D<<" generators="<<rows.size()<<"\n";exit(1);}
 assert((d&(d-1))==0);inds[d]++;checks++;return d;
}
void report(){cout<<" verified "<<checks<<" attempts "<<attempts<<" expanded "<<expanded<<" indices";for(auto [d,n]:inds)cout<<" "<<d<<":"<<n;cout<<"\n";checks=attempts=expanded=0;inds.clear();}
template<class F> void configurations(Mask T,Mask doubles,F &cb){auto ts=bits(T);auto rec=[&](auto&&self,int i,Mask P,Mask D)->void{if(i==(int)ts.size()){cb(P,D);return;}int t=ts[i];Mask b=Mask(1)<<t;self(self,i+1,P,D);self(self,i+1,P|b,D);if(doubles&b)self(self,i+1,P|b,D|b);};rec(rec,0,0,0);}
int main(int argc,char**argv){assert(argc==2);ifstream fin(argv[1]);assert(fin);long long count=0;int d;Mask B,A,T;set<Config> seen;
 while(fin>>d>>B>>A>>T){assert((d&1)&&d>1);count++;auto cb=[&](Mask P,Mask D){if((pairmask(P,D)&B)!=B)return;if(!seen.insert({P,D}).second)return;assert(valid(P,D));assert(check_config(P,D)==1);};configurations(T,T&A,cb);}
 cout<<"odd-case maximal cliques "<<count;report();
 for(int h:{4,5,6}){int ns=(1<<h)-1;array<Mask,64> adj{};Mask even=0;for(int a=1;a<64;a++){if(!(pc(a&ns)%2))even|=Mask(1)<<a;for(int b=1;b<64;b++)if(a!=b&&!(pc(a&b&ns)%2))adj[a]|=Mask(1)<<b;}
  seen.clear();long cl=0,validcl=0,configs=0,valids=0;
  auto cb=[&](Mask T){cl++;if(!valid(T,T&even))return;validcl++;auto f=[&](Mask P,Mask D){if(!seen.insert({P,D}).second)return;configs++;if(!valid(P,D))return;valids++;assert(check_config(P,D)>=2);};configurations(T,T&even,f);};bk(adj,0,ALL,0,cb);
  cout<<"null-weight "<<h<<" maximal cliques "<<cl<<" feasible maximal cliques "<<validcl<<" distinct configs "<<configs<<" valid "<<valids;report();}
 cout<<"PASS\n";}
