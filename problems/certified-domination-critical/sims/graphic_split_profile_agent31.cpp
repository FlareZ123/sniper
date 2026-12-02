// Exact independent regression for uniform-neighbourhood graphic split graphs.
// C++17: g++ -O3 -std=c++17 graphic_split_profile_agent31.cpp -o check && ./check
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <algorithm>
using namespace std;
using U=uint64_t;
struct G {
 vector<U> a;
 explicit G(int n):a(n) {assert(n<64);}
 void add(int u,int v){a[u]|=U(1)<<v;a[v]|=U(1)<<u;}
 void flip(int u,int v){a[u]^=U(1)<<v;a[v]^=U(1)<<u;}
 U full() const {return (U(1)<<a.size())-1;}
};
int pc(U x){return __builtin_popcountll(x);}
int low(U x){return __builtin_ctzll(x);}
// Returns ordinary and certified numbers by direct increasing-size enumeration.
pair<int,int> direct(const G&g,U alive){
 int ordinary=-1;
 for(int k=0;k<=pc(alive);k++){
   bool found=false;
   auto rec=[&](auto&&self,U left,int todo,U D)->void{
     if(found)return;
     if(todo==0){
       U dom=D, S=D, O=alive^D; bool cert=true;
       while(S){int v=low(S);S&=S-1;dom|=g.a[v];if(pc(g.a[v]&O)==1)cert=false;}
       if((dom&alive)==alive){if(ordinary<0)ordinary=k;if(cert)found=true;}
       return;
     }
     while(pc(left)>=todo){U bit=left&-left;left^=bit;self(self,left,todo-1,D|bit);if(found)return;}
   };
   rec(rec,alive,k,0);
   if(found)return {ordinary,k};
 }
 assert(false);return {-1,-1};
}
struct Edge{int u,v;};
int cover(int h,const vector<Edge>&E,int in=-1,int out=-1){
 int best=h+1;
 for(int s=0;s<(1<<h);s++){
  if(in>=0&&!(s>>in&1))continue;
  if(out>=0&&(s>>out&1))continue;
  bool ok=true;for(auto e:E)if(!(s>>e.u&1)&&!(s>>e.v&1)){ok=false;break;}
  if(ok)best=min(best,pc(s));
 }
 return best;
}
int main(){
 int graphs=0;uint64_t vertices=0,edges=0;
 for(int h=3;h<=4;h++){
  vector<Edge> all;for(int u=0;u<h;u++)for(int v=u+1;v<h;v++)all.push_back({u,v});
  for(int m=1;m<(1<<all.size());m++){
   vector<Edge>E;int seen=0;for(int i=0;i<(int)all.size();i++)if(m>>i&1){E.push_back(all[i]);seen|=1<<all[i].u;seen|=1<<all[i].v;}
   if(seen!=(1<<h)-1)continue;int tau=cover(h,E);if(tau<2)continue;
   for(int t=2;t<=4;t++){
    const int copies=3,q=copies*E.size(),c=h+(t-2)*q,n=c+q;
    G g(n);for(int u=0;u<c;u++)for(int v=u+1;v<c;v++)g.add(u,v);
    vector<Edge> kind(q);
    for(int i=0;i<q;i++){
      auto e=E[i/copies];kind[i]=e;g.add(c+i,e.u);g.add(c+i,e.v);
      for(int j=0;j<t-2;j++)g.add(c+i,h+i*(t-2)+j);
    }
    auto verify=[&](U alive,int expected){auto p=direct(g,alive);assert(p.first==expected&&p.second==expected);};
    verify(g.full(),tau);graphs++;
    for(int v=0;v<n;v++){verify(g.full()^(U(1)<<v),v<h?cover(h,E,-1,v):tau);vertices++;}
    for(int u=0;u<n;u++)for(int v=u+1;v<n;v++)if(g.a[u]>>v&1){
      int expect=tau;
      if(u<h&&v>=c){auto e=kind[v-c];expect=cover(h,E,u==e.u?e.v:e.u,-1);}
      g.flip(u,v);verify(g.full(),expect);g.flip(u,v);edges++;
    }
   }
  }
 }
 cout<<"PASS "<<graphs<<" uniform graphic split graphs, "<<vertices<<" vertex, "<<edges<<" edge deletions; ordinary and certified optima identical\n";
}
