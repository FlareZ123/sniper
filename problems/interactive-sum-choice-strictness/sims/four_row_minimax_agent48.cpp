// Exact upper-bound game certificate for K_{4,q}, 4<=q<=15.
// Build: g++ -O3 -std=c++17 four_row_minimax_agent48.cpp -o four_row
// Run: ./four_row  (all 12 budgets; nonzero exit if any losing state)
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <string>
#include <unordered_map>
#include <utility>
#include <vector>
using namespace std;
using Mask=uint32_t;
using State=vector<Mask>;
int p=4,q,n; Mask am,bm;
long long calls,hits,repair_hits;
unordered_map<string,uint8_t> memo;
int pop(Mask x){return __builtin_popcount(x);}

// A sound finishing strategy: choose one color for each vertex on one side.
// Then every opposite list contained in the chosen set C needs at most
// |C|-|L|+1 more requests; all other opposite vertices are already safe.
int bestrepair(const State&s,bool side,int limit){
  int k=s.size(); Mask rows=side?am:bm, other=side?bm:am; int best=limit+1;
  vector<uint64_t> list(n,0); assert(k<64);
  for(int i=0;i<k;i++)for(int v=0;v<n;v++)if(s[i]>>v&1)list[v]|=1ull<<i;
  auto go=[&](auto&&self,Mask covered,uint64_t chosen,int ct)->void{
    if((covered&rows)==rows){
      int cost=0;
      for(int v=0;v<n;v++)if(other>>v&1){
        if((list[v]&~chosen)==0){
          cost+=ct-__builtin_popcountll(list[v])+1;
          if(cost>=best)return;
        }
      }
      best=cost;return;
    }
    int v=-1,sz=100;
    for(int w=0;w<n;w++)if((rows>>w&1)&&!(covered>>w&1)){
      int t=__builtin_popcountll(list[w]);if(t<sz){v=w;sz=t;}
    }
    assert(v>=0);uint64_t opts=list[v];
    while(opts){
      int i=__builtin_ctzll(opts);opts&=opts-1;
      self(self,covered|s[i],chosen|(1ull<<i),ct+1);
      if(best==0)return;
    }
  };go(go,0,0,0);return best;
}
string key(const State&s,int rem){
  string k; k.reserve(1+4*s.size()); k.push_back(char(rem));
  for(auto x:s){
    k.push_back(char(x&255));k.push_back(char(x>>8));
    k.push_back(char(x>>16));k.push_back(char(x>>24));
  }
  return k;
}
bool win(const State&s,int rem){
  ++calls;
  if(bestrepair(s,true,rem)<=rem||bestrepair(s,false,rem)<=rem){++repair_hits;return true;}
  if(rem==0)return false;
  string k=key(s,rem);auto it=memo.find(k);
  if(it!=memo.end()){++hits;return it->second;}
  // Vertex permutations within each side preserve the game; identical lists
  // on one side therefore need only one representative query.
  vector<pair<int,int>> choices;vector<uint64_t> lists(n);
  for(int i=0;i<(int)s.size();i++)for(int v=0;v<n;v++)if(s[i]>>v&1)lists[v]|=1ull<<i;
  for(int v=0;v<n;v++){
    bool dup=false;for(int u=(v<p?0:p);u<v;u++)if(lists[u]==lists[v])dup=true;
    if(!dup)choices.emplace_back(__builtin_popcountll(lists[v]),v);
  }
  sort(choices.begin(),choices.end());
  for(auto [size,v]:choices){
    bool all=true; Mask bit=1u<<v;vector<pair<int,int>> outcomes;
    // Every existing color absent from this vertex is legal, plus one fresh
    // color. Identical incidence columns yield identical child multisets.
    for(int i=0;i<(int)s.size();i++)if(!(s[i]&bit)&&(i==0||s[i]!=s[i-1])){
      int priority=pop(s[i]&(v<p?bm:am))*4-pop(s[i]&(v<p?am:bm));
      outcomes.emplace_back(-priority,i);
    }
    sort(outcomes.begin(),outcomes.end());outcomes.emplace_back(100,-1);
    for(auto [prio,i]:outcomes){
      State t=s;if(i<0)t.push_back(bit);else t[i]|=bit;
      sort(t.begin(),t.end());
      if(!win(t,rem-1)){all=false;break;}
    }
    if(all){memo.emplace(move(k),1);return true;}
  }
  memo.emplace(move(k),0);return false;
}
// Initial color classes form a multiset of nonzero pairs (a,b)
// with total (p,q). Enumerate these multisets in lexicographic order.
void initial(int a,int b,int lo,vector<pair<int,int>>& parts,vector<State>&out){
  if(a==0&&b==0){
    State s;int ai=0,bi=p;
    for(auto [x,y]:parts){
      Mask m=0;for(int j=0;j<x;j++)m|=1u<<ai++;
      for(int j=0;j<y;j++)m|=1u<<bi++;s.push_back(m);
    }
    sort(s.begin(),s.end());out.push_back(move(s));return;
  }
  for(int x=0;x<=a;x++)for(int y=0;y<=b;y++){
    int i=x*(q+1)+y;if(i<lo||i==0)continue;
    parts.emplace_back(x,y);initial(a-x,b-y,i,parts,out);parts.pop_back();
  }
}
int isqrt(int x){int k=0;while((k+1)*(k+1)<=x)++k;return k;}
int main(){
  int total_losses=0;
  for(q=4;q<=15;q++){
    int budget=2*q+2+isqrt(12*q+4);
    n=p+q;assert(n<=30&&budget<64);am=(1u<<p)-1;bm=((1u<<n)-1)^am;
    calls=hits=repair_hits=0;memo.clear();
    vector<State> states;vector<pair<int,int>> parts;initial(p,q,1,parts,states);
    int loss=0;for(auto&s:states)if(!win(s,budget-n))loss++;
    total_losses+=loss;
    cout<<"p="<<p<<" q="<<q<<" budget="<<budget<<" states="<<states.size()
        <<" losses="<<loss<<" calls="<<calls<<" memo="<<memo.size()
        <<" hits="<<hits<<" repair="<<repair_hits<<"\n";
  }
  return total_losses!=0;
}
