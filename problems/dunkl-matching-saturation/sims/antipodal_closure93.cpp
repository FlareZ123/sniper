// Exhaustive all-field certificate for perfect antipodal lifts through k=7.
// g++ -O3 -std=c++17 antipodal_closure93.cpp -o antipodal_closure93
// ./antipodal_closure93 7
// No atlas or numerical rank computation: exact gauge orbit enumeration,
// balanced-cut certificates, and integral three-pair Garnir closure.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <unordered_map>
#include <vector>
using namespace std;
using U=uint64_t;
using I=uint32_t;

struct Gauge {
 int k, bits;
 int id[8][8]{};
 vector<pair<int,int>> pairs;
 Gauge(int k_):k(k_){
  for(int i=1;i<k;i++)for(int j=i+1;j<k;j++){
   id[i][j]=id[j][i]=pairs.size();pairs.push_back({i,j});
  }
  bits=pairs.size();
 }
 int sign(I m,int i,int j)const{return i==j||i==0||j==0?0:((m>>id[i][j])&1);}
 vector<I> representatives()const{
  vector<char> seen(1u<<bits); vector<I> reps;
  vector<int> p(k-1);iota(p.begin(),p.end(),1);
  vector<vector<int>> maps;
  do{vector<int> v;for(auto [i,j]:pairs)v.push_back(id[p[i-1]][p[j-1]]);maps.push_back(v);}while(next_permutation(p.begin(),p.end()));
  for(I m=0;m<seen.size();m++)if(!seen[m]){
   reps.push_back(m);
   for(auto const&v:maps){I q=0;for(int z=0;z<bits;z++)if(m&(1u<<z))q|=1u<<v[z];seen[q]=1;}
  }
  return reps;
 }
 int max_components(I m)const{
  int best=0;
  for(int s=0;s<(1<<k);s+=2){
   int adj[8]{};
   for(int i=0;i<k;i++)for(int j=i+1;j<k;j++)if(sign(m,i,j)^((s>>i)&1)^((s>>j)&1)){adj[i]|=1<<j;adj[j]|=1<<i;}
   int rest=(1<<k)-1,nc=0;
   while(rest){
    int seen=rest&-rest,q=seen;
    while(q){int v=__builtin_ctz(q);q&=q-1;int add=adj[v]&~seen;seen|=add;q|=add;}
    rest&=~seen;nc++;
   }
   best=max(best,nc);
  }
  return best;
 }
};

struct Closure {
 int k,n,R;
 vector<U> ms;
 unordered_map<U,I> ids;
 vector<I> next;
 Closure(int k_):k(k_),n(2*k),R(k*(k-1)/2){
  generate((1<<n)-1,0);
  ids.reserve(ms.size()*2);
  for(I i=0;i<ms.size();i++)ids.emplace(ms[i],i);
  next.resize(ms.size()*R*2);
  for(I i=0;i<ms.size();i++){
   U m=ms[i];vector<pair<int,int>> es;
   for(int a=0;a<n;a++){int b=partner(m,a);if(a<b)es.push_back({a,b});}
   int pos=0;
   for(int u=0;u<k;u++)for(int v=u+1;v<k;v++){
    auto [a,b]=es[u];auto [c,d]=es[v];
    U base=m&~((15ull<<(4*a))|(15ull<<(4*b))|(15ull<<(4*c))|(15ull<<(4*d)));
    U m1=base|paircode(a,c)|paircode(b,d),m2=base|paircode(a,d)|paircode(b,c);
    next[(size_t(i)*R*2)+pos++]=ids.at(m1);next[(size_t(i)*R*2)+pos++]=ids.at(m2);
   }
   assert(pos==2*R);
  }
  cerr<<"k="<<k<<" all perfect matchings="<<ms.size()<<"\n";
 }
 static U paircode(int a,int b){return (U(b)<<(4*a))|(U(a)<<(4*b));}
 static int partner(U m,int a){return (m>>(4*a))&15;}
 void generate(int mask,U code){
  if(!mask){ms.push_back(code);return;}
  int a=__builtin_ctz(mask);mask&=mask-1;
  for(int q=mask;q;q&=q-1){int b=__builtin_ctz(q);generate(mask^(1<<b),code|paircode(a,b));}
 }
 size_t closure(Gauge const&g,I m,size_t &seed_count)const{
  vector<uint8_t> good(ms.size());vector<I> q;q.reserve(ms.size());
  for(I i=0;i<ms.size();i++){
   bool ok=true;U code=ms[i];
   for(int a=0;a<n;a++){
    int b=partner(code,a);if(a>b||a/2==b/2)continue;
    if(((a^b)&1)!=g.sign(m,a/2,b/2)){ok=false;break;}
   }
   if(ok){good[i]=1;q.push_back(i);}
  }
  seed_count=q.size();
  for(size_t t=0;t<q.size();t++){
   I i=q[t];const I* row=&next[size_t(i)*R*2];
   for(int j=0;j<R;j++){
    I a=row[2*j],b=row[2*j+1];
    if(good[a]&&!good[b]){good[b]=1;q.push_back(b);}
    else if(good[b]&&!good[a]){good[a]=1;q.push_back(a);}
   }
  }
  return q.size();
 }
};

int main(int argc,char**argv){
 int maxk=argc>1?stoi(argv[1]):7;assert(maxk<=7);
 size_t total=0,sat=0,obs=0;
 for(int k=2;k<=maxk;k++){
  Gauge g(k);Closure c(k);auto reps=g.representatives();
  int full=0,defect=0;size_t minseed=c.ms.size();
  vector<int> cutcounts(k+1);
  for(I m:reps){
   int nc=g.max_components(m);cutcounts[nc]++;
   if(nc>=3){defect++;continue;} // mathematical obstruction, not rank inference
   size_t seed=0;size_t got=c.closure(g,m,seed);minseed=min(minseed,seed);
   if(got!=c.ms.size()){
    cerr<<"UNRESOLVED k="<<k<<" gauge="<<m<<" closure="<<got<<" / "<<c.ms.size()<<"\n";return 1;
   }
   full++;
  }
  cout<<"k="<<k<<" rooted gauges="<<reps.size()<<" integral full="<<full<<" cut obstruction="<<defect<<" min initial matchings="<<minseed<<" max-component histogram:";
  for(int j=0;j<=k;j++)if(cutcounts[j])cout<<" "<<j<<":"<<cutcounts[j];
  cout<<"\n"<<flush;total+=reps.size();sat+=full;obs+=defect;
 }
 cout<<"PASS "<<total<<" rooted gauge representatives, "<<sat<<" integral saturation closures, "<<obs<<" rigorous cut obstructions\n";
}
