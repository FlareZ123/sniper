// Exact positive-certificate proof for every conference switch of order <=26.
// g++ -O3 -std=c++17 conference_switch_cover.cpp -o cover
// ./cover conference_switch_census.g6
// Do not compile with -DNDEBUG: assertions check all witness conditions.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <numeric>
#include <string>
#include <vector>
using namespace std;
using U=uint64_t;
U bit(int i){return U(1)<<i;}
int pc(U x){return __builtin_popcountll(x);}
int fst(U x){assert(x);return __builtin_ctzll(x);}
vector<U> graph6(const string&s){
 int q=s.at(0)-63;assert(q==5||q==9||q==13||q==17||q==25);
 assert(s.size()==1+(q*(q-1)/2+5)/6);vector<U>a(q+1);int k=0;
 for(int j=1;j<q;j++)for(int i=0;i<j;i++,k++)if(((s.at(1+k/6)-63)>>(5-k%6))&1){a[i]|=bit(j);a[j]|=bit(i);}
 for(int i=0;i<q;i++){a[i]|=bit(q);a[q]|=bit(i);}
 for(int i=0;i<=q;i++)for(int j=i+1;j<=q;j++)assert(pc((a[i]^a[j])&~(bit(i)|bit(j)))==(q-1)/2);
 return a;
}
struct P{int u,v,p;U F;}; // signed transposition, parity p = x_u XOR x_v
struct Solver{
 vector<U>a;int n,k;U all,remaining;vector<U>uncovered;vector<P>ps;
 vector<vector<int>>adj;vector<int>cur;vector<vector<int>>good[6];
 U nodes=0,used=0;
 Solver(vector<U>aa):a(move(aa)),n(a.size()),k(n/2+2),all(bit(n)-1),remaining(bit(n-1)),uncovered((remaining+63)/64,~U(0)){
  if(remaining<64)uncovered[0]=bit(remaining)-1;
  for(int u=0;u<n;u++)for(int v=u+1;v<n;v++)for(int p=0;p<2;p++){
   U F=a[u]^a[v];if(!p)F=~F;F&=all&~(bit(u)|bit(v));ps.push_back({u,v,p,F});
  }
  adj.resize(ps.size());for(int i=0;i<(int)ps.size();i++)for(int j=i+1;j<(int)ps.size();j++){
   auto [u,v,p,F]=ps[i];auto [w,z,q,G]=ps[j];
   if(u==w||u==z||v==w||v==z)continue;
   if((((a[u]>>w)^(a[v]>>z))&1)!=(p^q))continue;
   if((((a[u]>>z)^(a[v]>>w))&1)!=(p^q))continue;
   adj[i].push_back(j);
  }
 }
 void enumerate(const vector<int>&cand,U F){
  ++nodes;int t=cur.size();
  if(t&&2*t+pc(F)>=k){good[t].push_back(cur);return;}
  if(t==5||2*(t+(int)cand.size())+pc(F)<k)return;
  for(int i:cand){vector<int>next;set_intersection(cand.begin(),cand.end(),adj[i].begin(),adj[i].end(),back_inserter(next));cur.push_back(i);enumerate(next,F&ps[i].F);cur.pop_back();}
 }
 void cover(const vector<int>&ids){
  U x=0,M=0,F=all;vector<U>components;vector<int>pi(n);iota(pi.begin(),pi.end(),0);
  for(int i:ids){auto [u,v,p,G]=ps[i];assert(!(M&(bit(u)|bit(v))));M|=bit(u)|bit(v);F&=G;
   if(p)x|=bit(v);pi[u]=v;pi[v]=u;components.push_back(bit(u)|bit(v));
  }
  for(U w=all&~M;w;w&=w-1)components.push_back(bit(fst(w)));
  if(x&bit(n-1))x^=all;assert(!(x&bit(n-1)));
  U domain=M|F;assert(M&&pc(domain)>=k);
  auto edge=[&](int u,int v){return ((a[u]>>v)^(x>>u)^(x>>v))&1;};
  for(U w=domain;w;w&=w-1){int u=fst(w);for(U y=w&(w-1);y;y&=y-1){int v=fst(y);assert(edge(u,v)==edge(pi[u],pi[v]));}}
  // Every switch mask with the same parity on each swapped pair has this witness.
  // Its affine family is x XOR arbitrary unanchored component toggles.
  vector<U>lo,hi;for(U c:components)if(!(c&bit(n-1))){if(c<64)lo.push_back(c);else hi.push_back(c);}
  U patterns[64];for(int j=0;j<64;j++){U mask=bit(j);for(U c:lo){U todo=mask;while(todo){int h=fst(todo);todo&=todo-1;mask|=bit(h^c);}}patterns[j]=mask;}
  U old=remaining,z=x;for(U j=0;j<bit(hi.size());j++){
   if(j)z^=hi[fst(j)];assert(z>>6<uncovered.size());U remove=uncovered[z>>6]&patterns[z&63];uncovered[z>>6]^=remove;remaining-=pc(remove);
  }
  used+=(remaining<old);
 }
 void solve(){vector<int>allp(ps.size());iota(allp.begin(),allp.end(),0);enumerate(allp,all);
  for(int t=1;t<=5&&remaining;t++)for(auto&ids:good[t]){cover(ids);if(!remaining)break;}
  assert(remaining==0);for(U w:uncovered)assert(!w);
 }
};
int main(int argc,char**argv){assert(argc==2);ifstream in(argv[1]);assert(in);string s;int id=0,counts[27]{};U total=0;
 while(getline(in,s)){if(s.empty())continue;Solver sol(graph6(s));sol.solve();counts[sol.n]++;total+=bit(sol.n-1);
  cout<<"record "<<id++<<": n="<<sol.n<<", positive templates contributing="<<sol.used<<", masks="<<bit(sol.n-1)<<", enumeration nodes="<<sol.nodes<<" PASS\n";
 }
 assert(counts[6]==1&&counts[10]==1&&counts[14]==1&&counts[18]==1&&counts[26]==15&&id==19);
 cout<<"TOTAL "<<total<<" normalized masks covered; PASS\n";
}
