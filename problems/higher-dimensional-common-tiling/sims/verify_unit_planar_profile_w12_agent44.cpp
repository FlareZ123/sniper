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
  for(auto e:G[s])if(!(e.r&~avail)&&dfs(e.dst,rem-e.weight))return memo.emplace(key,true).first->second;
  return memo.emplace(key,false).first->second;
 }
 bool query(const std::vector<int>&v){
  assert((int)v.size()==w);U rem=0;for(int i=0;i<w;++i){assert(v[i]>=0&&v[i]*2<128);rem|=U(v[i]*2)<<(7*i);}
  if(memo.size()>3000000)memo.clear();return dfs(0,rem);
 }
};
int main(){std::map<int,Oracle>o;int w;while(std::cin>>w){assert(w>=1&&w<=12);std::vector<int>v(w);for(int&x:v)std::cin>>x;auto it=o.find(w);if(it==o.end())it=o.try_emplace(w,w).first;auto& a=it->second;bool ok=a.query(v);std::cout<<ok<<'\n'<<std::flush;}}
