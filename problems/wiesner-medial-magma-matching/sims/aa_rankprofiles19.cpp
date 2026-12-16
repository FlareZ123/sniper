// Enumerate all one-color symmetric 11x11 AA profiles of signed cost <= S.
#include <array>
#include <vector>
#include <algorithm>
#include <cstdint>
#include <iostream>
#include <set>
#include <tuple>
#include <cstdlib>
using namespace std;
constexpr int A=11;
struct E{int r,t,w;};
vector<E> edge;
array<int,A> deg{};
int S=12, f=0, d=0;
uint64_t leaves=0, monoleaves=0, diagleaves=0;
set<tuple<uint64_t,int,int,int>> ans;
void diag(int r,int budget,int p){
 if(r==A){++diagleaves;uint64_t key=0;for(int i=0;i<A;i++){key|=uint64_t(deg[i])<<(4*i);}int exact=14-d-5*f;for(int i=0;i<A;i++)exact+=i*deg[i];if(exact!=p)abort();ans.emplace(key,d,f,p);return;}
 for(int b=0;b<=1;b++){
  int w=(r<1)?(1-b)*(1-r):b*(r-1);if(w>budget)continue;
  deg[r]+=b;d+=b;
  diag(r+1,budget-w,p+w);
  d-=b;deg[r]-=b;
 }
}
void off(int k,int budget,int p){
 if(k==(int)edge.size()){
  ++leaves;
  ++monoleaves;diag(0,budget,p);return;
 }
 auto [r,t,w]=edge[k];
 for(int b=0;b<=1;b++){
  int q=w<0?(-w)*(1-b):w*b;if(q>budget)continue;
  if(b){++deg[r];++deg[t];++f;}
  off(k+1,budget-q,p+q);
  if(b){--deg[r];--deg[t];--f;}
 }
}
int main(int argc,char**argv){if(argc>1)S=atoi(argv[1]);for(int r=0;r<A;r++)for(int t=r+1;t<A;t++)edge.push_back({r,t,r+t-5});
 // Expensive slots first, reduces branching before the many zero/low cost slots.
 sort(edge.begin(),edge.end(),[](auto a,auto b){return abs(a.w)>abs(b.w);});
 off(0,S,0);
 cerr<<"S="<<S<<" offleaves="<<leaves<<" monotone-potential="<<monoleaves<<" diag-leaves="<<diagleaves<<" profiles="<<ans.size()<<"\n";
 for(auto [key,d,f,p]:ans){cout<<p<<' '<<d<<' '<<f;for(int r=0;r<A;r++)cout<<' '<<((key>>(4*r))&15);cout<<'\n';}
}
