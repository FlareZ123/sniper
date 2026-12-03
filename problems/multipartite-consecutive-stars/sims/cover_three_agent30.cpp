// Exact bounded-cover certificate for decompositions into 3- and 4-stars.
// A cover vertex has a neighbor outside a minimum cover. Scores are offsets
// plus core outdegree minus emissions of at most P outside vertices.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using namespace std;
using U=uint64_t;
constexpr int MAXN=7, MAXE=MAXN*(MAXN-1)/2, P=3, BASE=P+1, CAP=6+P;
using Vec=array<int,MAXN>;
bool legal(int s){return s==0||s==3||s==4||s>=6;}
struct Stats{
 U cores=0,coarse=0,coarseBad=0,expanded=0,branches=0,lossTests=0,pairTests=0,unresolved=0;
};
struct Core{
 int n,mask,words;
 Vec d{};
 vector<Vec> autos;
 // allowed[i][s+1] gives core outdegree profiles legal at offset s,
 // where 1-P<=s<=CAP. All core profiles are stored as three-bit fields.
 vector<U> allowed[MAXN][CAP+P];
 bool feasible(const Vec& a)const{
  const U* b[MAXN];int k=0;
  for(int i=0;i<n;i++)if(a[i]<6){assert(a[i]>=1-P);b[k++]=allowed[i][a[i]+P-1].data();}
  if(k==0)return true;
  for(int j=0;j<words;j++){
   U x=b[0][j];for(int i=1;i<k&&x;i++)x&=b[i][j];
   if(x)return true;
  }
  return false;
 }
 bool canonical(const Vec&a)const{
  for(const Vec&p:autos)for(int i=0;i<n;i++){
   if(a[p[i]]<a[i])return false;
   if(a[p[i]]>a[i])break;
  }
  return true;
 }
};
struct Suite{
 int n,E,typesN,lossN,pu[MAXE],pv[MAXE],idx[MAXN][MAXN]{};
 Vec pow3{};
 vector<vector<int>> emissions;
 vector<Vec> perms;
 vector<array<int,MAXE>> maps;
 vector<uint32_t> visited;
 uint32_t epoch=0;
 Stats stats;
 Suite(int n):n(n),E(n*(n-1)/2),typesN(1<<n),lossN(1),emissions(typesN),visited(1u<<(3*n)){
  for(int i=0;i<n;i++){pow3[i]=lossN;lossN*=BASE;}
  int e=0;for(int u=0;u<n;u++)for(int v=u+1;v<n;v++){pu[e]=u;pv[e]=v;idx[u][v]=idx[v][u]=e++;}
  Vec p{};for(int i=0;i<n;i++)p[i]=i;
  do{array<int,MAXE> q{};for(int i=0;i<E;i++)q[i]=idx[p[pu[i]]][p[pv[i]]];perms.push_back(p);maps.push_back(q);}while(next_permutation(p.begin(),p.begin()+n));
  for(int t=1;t<typesN;t++)for(int s=t;s;s=(s-1)&t)if(legal(__builtin_popcount(unsigned(s)))){
   int z=0;for(int i=0;i<n;i++)if(s>>i&1)z+=pow3[i];emissions[t].push_back(z);
  }
 }
 // Enumerate all distinct outdegree vectors by adding the two orientations
 // of each edge to the preceding exact vector set. No field carry occurs.
 void setOrientations(Core& c,const vector<int>& es){
  vector<uint32_t> cur{0};
  for(int e:es){
   ++epoch;assert(epoch!=0);vector<uint32_t> next;
   for(uint32_t x:cur)for(int v:{pu[e],pv[e]}){
    uint32_t y=x+(1u<<(3*v));if(visited[y]!=epoch){visited[y]=epoch;next.push_back(y);}
   }
   cur.swap(next);
  }
  c.words=int((cur.size()+63)/64);
  for(int i=0;i<n;i++)for(int s=1-P;s<=CAP;s++){
   auto&b=c.allowed[i][s+P-1];b.assign(c.words,0);
   for(size_t j=0;j<cur.size();j++)if(legal(s+int((cur[j]>>(3*i))&7u)))b[j/64]|=U(1)<<(j%64);
  }
 }
 struct Test{
  Suite& S;const Core& c;Vec a,dd{},cnt{};int critical=0;
  vector<int8_t> cache;
  vector<int> types,chosen;
  Test(Suite&S,const Core&c,const Vec&a):S(S),c(c),a(a),cache(S.lossN,-1){
   for(int i=0;i<S.n;i++){dd[i]=a[i]+c.d[i];if(dd[i]<=7)critical|=1<<i;}
   // Only sources touching a critical vertex need be considered. A real
   // counterexample cannot contain a type that repairs the core by itself.
   for(int t=1;t<S.typesN;t++)if((t&critical)&&__builtin_popcount(unsigned(t))>=3){
    int sz=__builtin_popcount(unsigned(t));bool ok=true;
    for(int i=0;i<S.n;i++)if(t>>i&1)if(dd[i]+sz<10)ok=false;
    if(ok&&!one(t))types.push_back(t);
   }
  }
  bool good(int z){
   assert(0<=z&&z<S.lossN);
   if(cache[z]>=0)return cache[z]!=0;
   ++S.stats.lossTests;Vec b=a;
   for(int i=0;i<S.n;i++){b[i]-=z%BASE;z/=BASE;}
   // Recover the base-(P+1) cache index from the coordinate losses.
   int k=0;for(int i=0;i<S.n;i++)k+=(a[i]-b[i])*S.pow3[i];
   bool ok=c.feasible(b);cache[k]=ok;return ok;
  }
  bool one(int t){for(int e:S.emissions[t])if(good(e))return true;return false;}
  // L[j] contains all losses from exactly j activated occurrences among
  // the selected multiset. Only j=1,...,P-1 are needed to test an addition.
  using LossSets=array<vector<int>,P>;
  bool admissible(int t,const LossSets& L){
   for(int i=0;i<S.n;i++)if((t>>i&1)&&a[i]<CAP&&cnt[i]>=a[i])return false;
   for(int e:S.emissions[t])for(int j=1;j<P;j++)for(int l:L[j])if(good(e+l))return false;
   return true;
  }
  LossSets add(int t,const LossSets& L){
   LossSets M=L;
   for(int j=1;j<P;j++){
    for(int e:S.emissions[t])for(int l:L[j-1])M[j].push_back(e+l);
    sort(M[j].begin(),M[j].end());M[j].erase(unique(M[j].begin(),M[j].end()),M[j].end());
   }
   return M;
  }
  bool badConfiguration(const LossSets& L){
   ++S.stats.branches;int v=-1;vector<int> opts,valid;
   bool unmet=false;for(int i=0;i<S.n;i++)if((critical>>i&1)&&cnt[i]<a[i])unmet=true;
   if(!unmet)return true;
   for(int t:types)if(admissible(t,L))valid.push_back(t);
   for(int i=0;i<S.n;i++)if((critical>>i&1)&&cnt[i]<a[i]){
    vector<int>q;for(int t:valid)if(t>>i&1)q.push_back(t);
    if(q.empty())return false;
    if(v<0||q.size()<opts.size()){v=i;opts=move(q);}
   }
   for(int t:opts){
    for(int i=0;i<S.n;i++)cnt[i]+=t>>i&1;
    chosen.push_back(t);
    if(badConfiguration(add(t,L)))return true;
    chosen.pop_back();for(int i=0;i<S.n;i++)cnt[i]-=t>>i&1;
   }
   return false;
  }
  bool badConfiguration(){LossSets L;L[0]={0};return badConfiguration(L);}
 };
 bool degreeOK(const Core& c,const Vec&a)const{
  for(int i=0;i<n;i++)if(a[i]+c.d[i]<10-n)return false;
  for(int e=0;e<E;e++)if(c.mask>>e&1)if(a[pu[e]]+c.d[pu[e]]+a[pv[e]]+c.d[pv[e]]<10)return false;
  return true;
 }
 bool checkCore(const Core& c){
  Vec a{};
  auto expand=[&](auto&&self,int i)->bool{
   if(i<n&&i<MAXN){if(a[i]!=6)return self(self,i+1);for(int x=6;x<=CAP;x++){a[i]=x;if(!self(self,i+1))return false;}a[i]=6;return true;}
   if(!degreeOK(c,a))return true;
   ++stats.expanded;
   Test t(*this,c,a);
   if(!t.badConfiguration())return true;
   ++stats.unresolved;
   cerr<<"UNRESOLVED n="<<n<<" core="<<c.mask<<" offsets=";
   for(int j=0;j<n;j++)cerr<<a[j]<<',';
   cerr<<" nonrepairing types=";for(int q:t.chosen)cerr<<q<<',';cerr<<'\n';
   return false;
  };
  auto coarse=[&](auto&&self,int i)->bool{
   if(i<n&&i<MAXN){for(int x=min(6,max(1,10-n-c.d[i]));x<=6;x++){
    a[i]=x;bool ok=true;
    for(int j=0;j<i;j++)if(c.mask>>idx[i][j]&1)if((x==6?CAP:x)+c.d[i]+(a[j]==6?CAP:a[j])+c.d[j]<10)ok=false;
    if(ok&&!self(self,i+1))return false;
   }return true;}
   if(!c.canonical(a))return true;
   ++stats.coarse;
   if(c.feasible(a))return true;
   ++stats.coarseBad;
   return expand(expand,0);
  };
  return coarse(coarse,0);
 }
 bool run(){
  vector<bool> seen(1u<<E);
  for(int m=0;m<(1<<E);m++)if(!seen[m]){
   Core c;c.n=n;c.mask=m;vector<int> es;
   for(int e=0;e<E;e++)if(m>>e&1){es.push_back(e);++c.d[pu[e]];++c.d[pv[e]];}
   for(size_t i=0;i<maps.size();i++){
    int t=0;for(int e:es)t|=1<<maps[i][e];seen[t]=true;if(t==m)c.autos.push_back(perms[i]);
   }
   ++stats.cores;
   setOrientations(c,es);
   if(!checkCore(c))return false;
   if(n>=7&&stats.cores%100==0)cerr<<"progress n="<<n<<" cores="<<stats.cores<<" coarse="<<stats.coarse<<" expanded="<<stats.expanded<<'\n';
  }
  cout<<"PASS n="<<n<<" cores="<<stats.cores<<" coarse="<<stats.coarse<<" coarse_bad="<<stats.coarseBad<<" expanded="<<stats.expanded<<" branches="<<stats.branches<<" loss_tests="<<stats.lossTests<<" pair_tests="<<stats.pairTests<<" unresolved="<<stats.unresolved<<'\n';
  return true;
 }
};
int main(int argc,char**argv){
 int lo=7,hi=7;
 if(argc==2)lo=hi=atoi(argv[1]);
 if(lo<2||hi>MAXN||lo>hi)return 2;
 for(int n=lo;n<=hi;n++){Suite s(n);if(!s.run())return 1;}
 return 0;
}
