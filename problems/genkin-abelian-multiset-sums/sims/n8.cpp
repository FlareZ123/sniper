// Exact n=8 finite-abelian multiset-sum exclusion, Agent26 2026-12-15.
// Completeness of normal forms is proved in the accompanying manuscript.
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
constexpr int N=8, MAXM=255;
using R = array<array<uint8_t,MAXM>,N+1>;
vector<int> primes(int x){vector<int> p;for(int d=2;d<=x;d++)if(x%d==0){p.push_back(d);while(x%d==0)x/=d;}return p;}
vector<int> divisors(int x){vector<int>d;for(int i=1;i<=x;i++)if(x%i==0)d.push_back(i);return d;}
void fact(int m, int lo, vector<int>& a, vector<vector<int>>& out){
 if(m==1){if(a.size()>1)out.push_back(a);return;}
 for(int d=lo;d<=m;d+=lo==1?1:lo)if(d>=2&&m%d==0){a.push_back(d);fact(m/d,d,a,out);a.pop_back();}
}
vector<vector<int>> targets(){
 vector<vector<int>> out;vector<int>a;
 for(int M=129;M<255;M++){
  vector<vector<int>> z;fact(M,1,a,z);
  for(auto f:z){int ev=count_if(f.begin(),f.end(),[](int d){return d%2==0;});
   if(M%2 || M<192 || (ev==1&&M<248))out.push_back(f);
  }
 }
 return out;
}
struct Search {
 vector<int> f, stride;
 int M=1;
 uint8_t add[MAXM][MAXM]{}, mul[N+1][MAXM]{}, sub[MAXM][MAXM]{};
 uint64_t nodes[N+1]{}, tests[N+1]{}, normal=0, searched=0;
 uint64_t seed_lo=0,seed_hi=UINT64_MAX;
 vector<int> chosen;
 bool used[MAXM]{};
 bool skip_involutions=false;
 Search(vector<int> f):f(f){
  for(int x:f){stride.push_back(M);M*=x;}
  assert(M<MAXM&&f.size()<N);
  for(int x=0;x<M;x++)for(int y=0;y<M;y++){
   int z=0,w=0;
   for(int j=0;j<(int)f.size();j++){
    int a=x/stride[j]%f[j], b=y/stride[j]%f[j];
    z+=((a+b)%f[j])*stride[j];w+=((a-b+f[j])%f[j])*stride[j];
   }add[x][y]=z;sub[x][y]=w;
  }
  for(int k=1;k<=N;k++)for(int x=0;x<M;x++)mul[k][x]=add[mul[k-1][x]][x];
 }
 bool ok(const R& r,int k,int T,int x){ // k = old set cardinality, including 0
  assert(k<N&&!used[x]);tests[k+1]++;
  if(skip_involutions)for(int y:chosen)if(mul[2][sub[x][y]]==0)return false;
  if(r[k+1][add[T][x]])return false;
  for(int t=2;t<=k+1;t++)if(r[k+1-t][sub[T][mul[t-1][x]]])return false;
  return true;
 }
 R extend(const R&r,int x){
  R s=r;
  for(int k=1;k<=N;k++)for(int y=0;y<M;y++)if(s[k-1][y])s[k][add[y][x]]=1;
  return s;
 }
 bool dfs(const R&r,int T,int start){
  int k=chosen.size(); nodes[k]++;
  if(k==N){cerr<<"VALID"; for(int x:chosen)cerr<<" "<<x;cerr<<"\n";return true;}
  if(all_of(r[k+1].begin(),r[k+1].begin()+M,[](int x){return x;}))return false;
  for(int x=start;x<M;x++)if(!used[x]&&ok(r,k,T,x)){
   chosen.push_back(x);used[x]=true;
   if(dfs(extend(r,x),add[T][x],x+1))return true;
   used[x]=false;chosen.pop_back();
  }
  return false;
 }
 bool norm(const R&r,int T,int i){
  if(i<0){uint64_t seed=normal++;if(seed<seed_lo||seed>=seed_hi)return false;searched++;return dfs(r,T,1);}
  int a=f[i];
  vector<int> req;
  if(i>0){req=primes(f[i-1]);assert(req.size()==1);}
  else if(primes(a).size()==1)req=primes(a);
  // In the remaining primary block select a label of maximal p-power order.
  // Other prime components occur only at coordinate i. In the last cyclic
  // quotient (i=0), any nonzero projected label is enough.
  for(int d:divisors(a))if(d<a&&all_of(req.begin(),req.end(),[&](int p){return d%p!=0;})){
   vector<int> candidates;
   auto build=[&](auto&&self,int j,int x)->void{
    if(j==(int)f.size()){candidates.push_back(x);return;}
    for(int y=0;y<(f[j]/a)*d;y++)self(self,j+1,x+y*stride[j]);
   };build(build,i+1,d*stride[i]);
   for(int x:candidates)if(!used[x]&&ok(r,chosen.size(),T,x)){
    chosen.push_back(x);used[x]=true;
    if(norm(extend(r,x),add[T][x],i-1))return true;
    used[x]=false;chosen.pop_back();
   }
  }
  return false;
 }
 bool run(){
  R r{};for(auto& x:r)x[0]=1;
  chosen={0};used[0]=true;
  // Select a pair difference of maximal primary exponent in up to two
  // primes, including every prime occurring in the penultimate factor.
  vector<int> req=primes(f[f.size()-2]);assert(req.size()<=2);
  for(int p:primes(f.back()))if(req.size()<2&&find(req.begin(),req.end(),p)==req.end())req.push_back(p);
  for(int d:divisors(f.back()))if(d<f.back()&&all_of(req.begin(),req.end(),[&](int p){return d%p!=0;})){
   int x=d*stride.back();
   if(!ok(r,1,0,x))continue;
   chosen.push_back(x);used[x]=true;
   if(norm(extend(r,x),x,int(f.size())-2))return true;
   used[x]=false;chosen.pop_back();
  }
  return false;
 }
};
int main(int argc,char**argv){
 auto groups=targets();
 int lo=argc>1?stoi(argv[1]):0,hi=argc>2?stoi(argv[2]):groups.size();
 if(lo==-1){for(int j=0;j<(int)groups.size();j++){cout<<j<<":";for(int f:groups[j])cout<<" "<<f;cout<<"\n";}return 0;}
 assert(0<=lo&&lo<=hi&&hi<=(int)groups.size());
 bool any=false;
 for(int j=lo;j<hi;j++){
  auto begin=chrono::steady_clock::now();Search s(groups[j]);if(argc>3)s.seed_lo=stoull(argv[3]);if(argc>4)s.seed_hi=stoull(argv[4]);
  if(argc>5)s.skip_involutions=stoi(argv[5]);
  bool yes=s.run();any|=yes;
  cout<<j<<" G=";for(int f:groups[j])cout<<f<<",";cout<<" M="<<s.M<<" valid="<<yes<<" seeds="<<s.normal<<" searched="<<s.searched<<" nodes=";for(int k=2;k<=N;k++)cout<<s.nodes[k]<<",";cout<<" tests=";for(int k=2;k<=N;k++)cout<<s.tests[k]<<",";cout<<" sec="<<chrono::duration<double>(chrono::steady_clock::now()-begin).count()<<endl;
 }
 return any?1:0;
}
