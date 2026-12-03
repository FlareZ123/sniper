#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <queue>
#include <unordered_map>
#include <vector>
using U=unsigned __int128; using V=uint64_t;
struct State{int a,b;};struct Edge{int dst,r;U weight;};
struct Key{U rem;int s;bool operator==(const Key&o)const{return rem==o.rem&&s==o.s;}};
struct Hash{size_t operator()(const Key&k)const{V x=V(k.rem)^(V(k.rem>>64)*0xa0761d6478bd642fULL)^(V(k.s)*0x9e3779b97f4a7c15ULL);x^=x>>30;x*=0xbf58476d1ce4e5b9ULL;x^=x>>27;x*=0x94d049bb133111ebULL;return x^(x>>31);}};
struct Oracle{
 int w,mask;std::vector<State>S;std::vector<std::vector<Edge>>G;std::vector<char>live;
 std::unordered_map<Key,bool,Hash>memo;uint64_t visits=0;
 Oracle(int W):w(W),mask((1<<W)-1){
  std::vector<std::pair<int,U>>rows;
  for(int r=1;r<=mask;++r){bool ok=true;for(int i=0;i<w;){if(!(r>>i&1)){++i;continue;}if(i+1==w||!(r>>(i+1)&1)){ok=false;break;}i+=2;}
   if(ok){U v=0;for(int i=0;i<w;++i)if(r>>i&1)v|=U(1)<<(7*i);rows.push_back({r,v});}}
  std::unordered_map<int,int>id;auto insert=[&](int a,int b){int k=a|(b<<w);auto it=id.find(k);if(it!=id.end())return it->second;int i=S.size();id[k]=i;S.push_back({a,b});G.emplace_back();return i;};
  insert(0,0);
  for(int i=0;i<(int)S.size();++i){auto [a,b]=S[i];for(auto [r,v]:rows)if(!((a|b)&~r)&&!((r&~b)>>(w-1)&1)){int j=insert(r^a,(r^b)<<1);G[i].push_back({j,r,v});}}
  std::vector<std::vector<int>>rev(S.size());for(int i=0;i<(int)S.size();++i)for(auto e:G[i])rev[e.dst].push_back(i);
  live.assign(S.size(),0);live[0]=1;std::queue<int>q;q.push(0);while(!q.empty()){int i=q.front();q.pop();for(int j:rev[i])if(!live[j])live[j]=1,q.push(j);}
  int count=0,edges=0;for(int i=0;i<(int)S.size();++i)if(live[i]){++count;auto&v=G[i];v.erase(std::remove_if(v.begin(),v.end(),[&](Edge e){return !live[e.dst];}),v.end());std::sort(v.begin(),v.end(),[](Edge a,Edge b){return __builtin_popcount(a.r)>__builtin_popcount(b.r);});edges+=v.size();}
  std::cerr<<"width "<<w<<" reachable "<<S.size()<<" live "<<count<<" edges "<<edges<<"\n";
 }
 bool dfs(int s,U rem){
  ++visits;if(!rem)return s==0;
  auto key=Key{rem,s};auto it=memo.find(key);if(it!=memo.end())return it->second;
  auto [a,b]=S[s];int d=0,h=0,avail=0;
  for(int i=0;i<w;++i){int n=rem>>(7*i)&127;if(n)avail|=1<<i;
   if((n&1)!=(a>>i&1)||n<(b>>i&1))return memo.emplace(key,false).first->second;
   d=n-(b>>i&1)-d;h=n-h;if(d<0||h<0)return memo.emplace(key,false).first->second;
  }
  if(d||h)return memo.emplace(key,false).first->second;
  for(auto e:G[s])if(e.r&&!(e.r&~avail)&&dfs(e.dst,rem-e.weight))return memo.emplace(key,true).first->second;
  return memo.emplace(key,false).first->second;
 }
 bool query(const std::vector<int>&v){
  assert((int)v.size()==w);U rem=0;for(int i=0;i<w;++i){assert(v[i]>=0&&v[i]*2<128);rem|=U(v[i]*2)<<(7*i);}
  if(memo.size()>3000000)memo.clear();return dfs(0,rem);
 }
};

struct PairKey {U a,b;int sa,sb,prev;bool operator==(const PairKey&o)const{return a==o.a&&b==o.b&&sa==o.sa&&sb==o.sb&&prev==o.prev;}};
struct PairHash{size_t operator()(const PairKey&k)const{return Hash{}(Key{k.a,k.sa}) ^ (Hash{}(Key{k.b,k.sb})*0xa0761d6478bd642fULL) ^ (size_t(k.prev)*0xe7037ed1a0b428dbULL);}};
struct PairOracle {
 Oracle &o;std::unordered_map<PairKey,bool,PairHash>memo;uint64_t calls=0;
 PairOracle(Oracle&oo):o(oo){o.G[0].push_back({0,0,0});}
 bool dfs(int sa,int sb,int prev,U a,U b){
  ++calls;
  if(!a&&!b)return sa==0&&sb==0&&prev==0;
  PairKey k{a,b,sa,sb,prev};auto it=memo.find(k);if(it!=memo.end())return it->second;
  if(!o.dfs(sa,a)||!o.dfs(sb,b))return memo.emplace(k,false).first->second;
  int ava=0,avb=0;
  for(int i=0;i<o.w;++i){int u=a>>(7*i)&127,v=b>>(7*i)&127;if(u)ava|=1<<i;if(v)avb|=1<<i;
   if(v<u+int(u>0||((prev>>i)&1)))return memo.emplace(k,false).first->second;
  }
  for(auto ea:o.G[sa])if(!(ea.r&~ava)){
   int req=ea.r|prev;if(req&~avb)continue;
   for(auto eb:o.G[sb])if((ea.r||eb.r)&&!(req&~eb.r)&&!(eb.r&~avb)){
    if(dfs(ea.dst,eb.dst,ea.r,a-ea.weight,b-eb.weight))return memo.emplace(k,true).first->second;
   }
  }
  return memo.emplace(k,false).first->second;
 }
 bool query(const std::vector<int>&v,const std::vector<int>&u){U a=0,b=0;for(int i=0;i<o.w;++i){assert(v[i]>=0&&v[i]*2<128&&u[i]>=0&&u[i]*2<128);a|=U(v[i]*2)<<(7*i);b|=U(u[i]*2)<<(7*i);}if(memo.size()>2000000)memo.clear();if(o.memo.size()>3000000)o.memo.clear();return dfs(0,0,0,a,b);}
};
int main(){std::map<int,Oracle>o;std::map<int,PairOracle>p;int w;while(std::cin>>w){assert(w>=1&&w<=12);std::vector<int>a(w),b(w);for(int&x:a)std::cin>>x;for(int&x:b)std::cin>>x;auto it=o.find(w);if(it==o.end())it=o.try_emplace(w,w).first;auto jt=p.find(w);if(jt==p.end())jt=p.try_emplace(w,it->second).first;auto& q=jt->second;auto before=q.calls;bool ok=q.query(a,b);std::cout<<ok<<'\n'<<std::flush;std::cerr<<"pair "<<q.calls-before<<" memo "<<q.memo.size()<<" answer "<<ok<<"\n";}}
