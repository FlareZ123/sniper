// Exact capped min-plus automaton; no bound on leaf counts.
// Compile: g++ -O3 -std=c++17 check-five-cross-signatures-agent6.cpp -o check && ./check
#include <array>
#include <vector>
#include <unordered_set>
#include <map>
#include <set>
#include <iostream>
#include <algorithm>
#include <cstdint>
#include <cassert>
using namespace std;
constexpr int CAP=149, MAXC=8, LIM=154;
struct State { array<uint16_t,64> a{}; bool operator==(const State&o)const{return a==o.a;} };
struct Hash { size_t operator()(const State&s)const{uint64_t h=0x9e3779b97f4a7c15ull; for(int i=0;i<64;i+=4){uint64_t v=uint64_t(s.a[i])|(uint64_t(s.a[i+1])<<16)|(uint64_t(s.a[i+2])<<32)|(uint64_t(s.a[i+3])<<48);h^=v+0x9e3779b97f4a7c15ull+(h<<6)+(h>>2);}return h;} };
struct Term{int col,mask,cost,n;};
array<vector<Term>,LIM+1> blocks;
inline int cost(int v){return (v-1)/CAP;}
inline int countv(int v){return (v-1)%CAP+1;}
inline uint16_t enc(int c,int n){return c*CAP+min(n,CAP);}
inline void add(uint16_t&x,int c,int n){if(c>MAXC||!n)return; if(!x||c<cost(x))x=enc(c,n);else if(c==cost(x))x=enc(c,countv(x)+n);}
void initblocks(){
 for(int l=0;l<=LIM;l++) for(int col=0;col<4;col++)for(int mask=1;mask<16;mask++){
  if(!(mask>>col&1))continue;
  int cnt=0,sm=0,mn=9;
  for(int j=0;j<4;j++)if(j!=col&&(mask>>j&1)){cnt++;sm+=j;mn=min(mn,j);}
  if(l==0){if(!cnt)blocks[l].push_back({col,mask,col,1});}
  else if(cnt&&cnt<=l){int c=col+sm+(l-cnt)*mn,n=1;for(int j=0;j<cnt-1;j++)n=min(CAP,n*(l-j));if(c<=MAXC)blocks[l].push_back({col,mask,c,n});}
 }
}
State initstate(int l){State s;for(auto t:blocks[l])s.a[t.col*16+t.mask]=enc(t.cost,t.n);return s;}
State prevstate(const State&s){State p; for(int m=1;m<16;m++)for(int c=0;c<4;c++)for(int k=0;k<4;k++)if(c!=k){int v=s.a[k*16+m];if(v)add(p.a[c*16+m],cost(v),countv(v));}return p;}
State trans(const State&p,int l){State s;for(auto t:blocks[l])for(int m=1;m<16;m++){int v=p.a[t.col*16+m];if(v)add(s.a[t.col*16+(m|t.mask)],cost(v)+t.cost,countv(v)*t.n);}return s;}
using Sig=array<int,4>;
Sig sig(const State&s){int m3=99,c3=0,m4=99,c4=0;for(int c=0;c<4;c++)for(int m=1;m<16;m++){int v=s.a[c*16+m];if(!v)continue;int pc=__builtin_popcount(m),w=countv(v),x=cost(v);if(pc==2||pc==3){w*=4-pc;if(x<m3){m3=x;c3=min(CAP,w);}else if(x==m3)c3=min(CAP,c3+w);}else if(pc==4){if(x<m4){m4=x;c4=w;}else if(x==m4)c4=min(CAP,c4+w);}}return {m3,c3,m4,c4};}
int main(){
 initblocks();
 array<unordered_set<State,Hash>,6> states;
 for(int l=1;l<=LIM;l++)states[l%6].insert(initstate(l));
 map<int,set<Sig>> sigs;
 const int expected_states[]={0,0,1367,1575,1882,4123,6981,8037,5812,3766};
 const int expected_sigs[]={0,0,53,30,35,84,91,52,12,1};
 for(int L=2;L<=9;L++){
  array<unordered_set<State,Hash>,6> nxt;
  for(int rem=0;rem<6;rem++)for(const auto&s:states[rem]){
   auto p=prevstate(s);
   for(int l=0;l<=LIM;l++){
    auto ns=trans(p,l);
    if(all_of(ns.a.begin(),ns.a.end(),[](auto x){return x==0;}))continue;
    nxt[rem].insert(ns);
    if(l&&(L<=5||rem*l%6==0)){auto si=sig(ns);if(si[2]<=8)sigs[L].insert(si);}
   }
  }
  states.swap(nxt);
  size_t total=0;for(auto&m:states)total+=m.size();
  assert(total==expected_states[L]&&sigs[L].size()==expected_sigs[L]);
  cout<<L<<" states "<<total<<" signatures "<<sigs[L].size()<<endl;
 }
 const int expected_hits[]={0,0,0,0,0,0,19,15,1,0};
 set<Sig> residual;
 for(int L=2;L<=9;L++)if(L!=5){
  int hit=0;for(auto&si:sigs[L])if(sigs[5].count(si)){residual.insert(si);hit++;}
  assert(hit==expected_hits[L]);cout<<L<<" hits "<<hit<<endl;
 }
 int z=0,unmatched=0;for(auto&si:sigs[5]){
  assert(si[0]<=8&&si[1]<CAP&&si[3]<CAP);
  if(si[2]<8){z++;if(!residual.count(si))unmatched++;}
 }
 assert(sigs[5].size()==84&&z==34&&unmatched==34&&residual.size()==26);
 for(auto&si:residual){for(auto x:si)cout<<x<<" ";cout<<endl;}
 // Directly certify the all-positive, all-counts-at-least-two class:
 array<unordered_set<State,Hash>,6> pp;
 for(int l=2;l<=LIM;l++)pp[l%6].insert(initstate(l));
 set<Sig> all_ge2;
 for(int L=2;L<=5;L++){
  array<unordered_set<State,Hash>,6> nn;
  for(int rem=0;rem<6;rem++)for(const auto&s:pp[rem]){
   auto p=prevstate(s);for(int l=2;l<=LIM;l++){
    auto ns=trans(p,l);nn[rem].insert(ns);
    if(L==5)all_ge2.insert(sig(ns));
   }
  }
  pp.swap(nn);
 }
 for(auto&si:all_ge2)assert(sigs[5].count(si)&&!residual.count(si));
 assert(all_ge2.size()==3);
 cout<<"PASS: 84 five-spine signatures; 34 zero-bearing and 24 positive excluded from every other length; 26 residual signatures; all >=2 excluded."<<endl;
}
