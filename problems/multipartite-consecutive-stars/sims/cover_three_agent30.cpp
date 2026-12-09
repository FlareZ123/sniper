// Exact n=7 critical-incidence certificate for consecutive 3/4 stars.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <unordered_map>
#include <vector>
using namespace std;
using U=uint64_t;
constexpr int N=7,E=21,CAP=9,T=1<<N,L=1<<(2*N);
using Vec=array<int,N>;
bool legal(int s){return s==0||s==3||s==4||s>=6;}
int pc(int s){return __builtin_popcount(unsigned(s));}
struct Stats {U cores=0,coarse=0,coarseBad=0,expanded=0,branches=0,goodTests=0,pairs=0,triples=0,unresolved=0;};
struct Core {
 int mask=0,words=0;
 Vec d{};vector<Vec> autos;
 vector<U> allowed[N][8]; // offsets -2..5
 bool feasible(const Vec&a)const{
  const U* b[N];int k=0;
  for(int i=0;i<N;i++)if(a[i]<6){assert(a[i]>=-2);b[k++]=allowed[i][a[i]+2].data();}
  if(k==0)return true;
  for(int j=0;j<words;j++){
   U z=b[0][j];for(int i=1;i<k&&z;i++)z&=b[i][j];if(z)return true;
  }
  return false;
 }
 bool canonical(const Vec&a)const{
  for(const Vec&p:autos)for(int i=0;i<N;i++){
   if(a[p[i]]<a[i])return false;
   if(a[p[i]]>a[i])break;
  }
  return true;
 }
};
struct Suite {
 int pu[E],pv[E],idx[N][N]{};
 vector<Vec> perms;vector<array<int,E>> maps;
 vector<uint32_t> visited=vector<uint32_t>(1u<<(3*N));
 uint32_t epoch=0;Stats stats;
 vector<int> emissions[T];int radix[T]{};
 Suite(){
  int e=0;for(int u=0;u<N;u++)for(int v=u+1;v<N;v++){pu[e]=u;pv[e]=v;idx[u][v]=idx[v][u]=e++;}
  Vec p{};for(int i=0;i<N;i++)p[i]=i;
  do{array<int,E> q{};for(int i=0;i<E;i++)q[i]=idx[p[pu[i]]][p[pv[i]]];perms.push_back(p);maps.push_back(q);}while(next_permutation(p.begin(),p.end()));
  for(int t=1;t<T;t++)for(int i=0;i<N;i++)if(t>>i&1)radix[t]|=1<<(2*i);
  for(int t=1;t<T;t++)for(int s=t;s;s=(s-1)&t)if(legal(pc(s)))emissions[t].push_back(radix[s]);
 }
 void setOrientations(Core& c,const vector<int>& es){
  vector<uint32_t> cur{0};
  for(int e:es){++epoch;assert(epoch);vector<uint32_t> next;
   for(uint32_t x:cur)for(int v:{pu[e],pv[e]}){uint32_t y=x+(1u<<(3*v));if(visited[y]!=epoch){visited[y]=epoch;next.push_back(y);}}
   cur.swap(next);
  }
  auto quality=[&](uint32_t v){int q=0;for(int i=0;i<N;i++){int a=2*int((v>>(3*i))&7u)-c.d[i];q+=a*a;}return q;};
  vector<pair<int,uint32_t>> ranked;ranked.reserve(cur.size());for(auto v:cur)ranked.emplace_back(quality(v),v);
  sort(ranked.begin(),ranked.end());for(size_t i=0;i<cur.size();i++)cur[i]=ranked[i].second;
  c.words=int((cur.size()+63)/64);
  for(int i=0;i<N;i++)for(int a=-2;a<6;a++){
   auto& b=c.allowed[i][a+2];b.assign(c.words,0);
   for(size_t j=0;j<cur.size();j++)if(legal(a+int((cur[j]>>(3*i))&7u)))b[j/64]|=U(1)<<(j%64);
  }
 }
 struct Test{
  Suite&S;const Core&c;Vec a,dd{},cnt{};int critical=0;
  array<int8_t,L> goodCache{};array<int8_t,T*T> pairCache{};
  unordered_map<int,bool> tripleCache;vector<int> types,chosen;
  Test(Suite&S,const Core&c,const Vec&a):S(S),c(c),a(a){
   goodCache.fill(-1);pairCache.fill(-1);goodCache[0]=0;
   for(int i=0;i<N;i++){dd[i]=a[i]+c.d[i];if(dd[i]<=7)critical|=1<<i;}
   for(int t=1;t<T;t++)if((t&critical)&&pc(t)>=3){bool ok=true;int sz=pc(t);
    for(int i=0;i<N;i++)if((t>>i&1)&&dd[i]+sz<10)ok=false;
    if(ok&&!one(t))types.push_back(t);
   }
  }
  bool good(int z){
   assert(0<=z&&z<L);if(goodCache[z]>=0)return goodCache[z];++S.stats.goodTests;
   Vec b=a;for(int i=0;i<N;i++)b[i]-=(z>>(2*i))&3;
   goodCache[z]=c.feasible(b);return goodCache[z]!=0;
  }
  bool one(int t){for(int e:S.emissions[t])if(good(e))return true;return false;}
  bool two(int t,int u){
   int k=t*T+u,l=u*T+t;if(pairCache[k]>=0)return pairCache[k];++S.stats.pairs;
   bool ok=false;for(int e:S.emissions[t]){for(int f:S.emissions[u])if(good(e+f)){ok=true;break;}if(ok)break;}
   pairCache[k]=pairCache[l]=ok;return ok;
  }
  bool three(int t,int u,int v){
   if(t>u)swap(t,u);
   if(u>v)swap(u,v);
   if(t>u)swap(t,u);
   int key=(t*T+u)*T+v;auto it=tripleCache.find(key);if(it!=tripleCache.end())return it->second;
   ++S.stats.triples;bool ok=false;array<bool,L> seen{};
   for(int e:S.emissions[t]){for(int f:S.emissions[u]){int z=e+f;if(seen[z])continue;seen[z]=true;for(int g:S.emissions[v])if(good(z+g)){ok=true;break;}if(ok)break;}if(ok)break;}
   tripleCache.emplace(key,ok);return ok;
  }
  bool admissible(int t){
   for(int i=0;i<N;i++)if((t>>i&1)&&a[i]<CAP&&cnt[i]>=a[i])return false;
   for(int u:chosen)if(two(t,u))return false;
   for(size_t j=0;j<chosen.size();j++)for(size_t k=0;k<j;k++)if(three(t,chosen[j],chosen[k]))return false;
   return true;
  }
  bool badConfiguration(){
   ++S.stats.branches;int v=-1;vector<int> opts;
   for(int i=0;i<N;i++)if((critical>>i&1)&&cnt[i]<a[i]){
    vector<int> q;for(int t:types)if((t>>i&1)&&admissible(t))q.push_back(t);
    if(q.empty())return false;
    if(v<0||q.size()<opts.size()){v=i;opts=move(q);}
   }
   if(v<0)return true;
   for(int t:opts){for(int i=0;i<N;i++)cnt[i]+=t>>i&1;chosen.push_back(t);
    if(badConfiguration())return true;
    chosen.pop_back();for(int i=0;i<N;i++)cnt[i]-=t>>i&1;
   }return false;
  }
 };
 bool degreeOK(const Core& c,const Vec&a)const{
  for(int i=0;i<N;i++)if(a[i]+c.d[i]<3)return false;
  for(int e=0;e<E;e++)if(c.mask>>e&1)if(a[pu[e]]+c.d[pu[e]]+a[pv[e]]+c.d[pv[e]]<10)return false;
  return true;
 }
 bool checkCore(const Core&c){
  Vec a{};
  auto expand=[&](auto&&self,int i)->bool{
   if(i<N){if(a[i]!=6)return self(self,i+1);for(int x=6;x<=CAP;x++){a[i]=x;if(!self(self,i+1))return false;}a[i]=6;return true;}
   if(!degreeOK(c,a))return true;
   ++stats.expanded;
   Test t(*this,c,a);if(!t.badConfiguration())return true;
   ++stats.unresolved;cerr<<"UNRESOLVED core="<<c.mask<<" offsets=";for(int x:a)cerr<<x<<',';cerr<<" types=";for(int q:t.chosen)cerr<<q<<',';cerr<<'\n';return false;
  };
  auto coarse=[&](auto&&self,int i)->bool{
   if(i<N){for(int x=min(6,max(1,3-c.d[i]));x<=6;x++){
    a[i]=x;bool ok=true;for(int j=0;j<i;j++)if(c.mask>>idx[i][j]&1)if((x==6?CAP:x)+c.d[i]+(a[j]==6?CAP:a[j])+c.d[j]<10)ok=false;
    if(ok&&!self(self,i+1))return false;
   }return true;}
   if(!c.canonical(a))return true;
   ++stats.coarse;
   if(c.feasible(a))return true;
   ++stats.coarseBad;return expand(expand,0);
  };return coarse(coarse,0);
 }
 bool run(int lo,int hi){
  vector<bool> seen(1u<<E);int ordinal=0;
  for(int m=0;m<(1<<E);m++)if(!seen[m]){
   Core c;c.mask=m;vector<int> es;
   for(int e=0;e<E;e++)if(m>>e&1){es.push_back(e);++c.d[pu[e]];++c.d[pv[e]];}
   for(size_t i=0;i<maps.size();i++){
    int t=0;for(int e:es)t|=1<<maps[i][e];seen[t]=true;if(t==m)c.autos.push_back(perms[i]);
   }
   ++ordinal;if(ordinal<lo||ordinal>hi)continue;
   ++stats.cores;setOrientations(c,es);if(!checkCore(c))return false;
   if(stats.cores%10==0)cerr<<"progress ordinal="<<ordinal<<" cores="<<stats.cores<<" coarse="<<stats.coarse<<" expanded="<<stats.expanded<<" branches="<<stats.branches<<'\n';
  }
  if(ordinal!=1044||stats.cores!=U(hi-lo+1)){cerr<<"ORBIT COUNT MISMATCH\n";return false;}
  cout<<"PASS n=7 ordinal="<<lo<<".."<<hi<<" cores="<<stats.cores<<" coarse="<<stats.coarse<<" coarse_bad="<<stats.coarseBad<<" expanded="<<stats.expanded<<" branches="<<stats.branches<<" good_tests="<<stats.goodTests<<" pairs="<<stats.pairs<<" triples="<<stats.triples<<" unresolved="<<stats.unresolved<<'\n';return true;
 }
};
int main(int argc,char**argv){int lo=1,hi=1044;if(argc==3){lo=atoi(argv[1]);hi=atoi(argv[2]);}else if(argc!=1)return 2;if(lo<1||hi>1044||lo>hi)return 2;Suite s;return !s.run(lo,hi);}
