#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <unordered_set>
#include <unordered_map>
#include <functional>
using namespace std;
using U=uint64_t;
struct State{int m,e,t,p0,p1,p2,v,w;};
// exact caps: max triangle count of a K4-free graph with a given size and edge count.
int cap[10][37];bool actual[10][37][85];
int maxe[10],maxt[10];
void gen(int k){
 for(int n=0;n<=k;n++){
  fill(cap[n],cap[n]+37,-1);
  int edges=n*(n-1)/2;
  vector<U> tri,quad; int idx[10][10]{};int j=0;
  for(int a=0;a<n;a++)for(int b=a+1;b<n;b++)idx[a][b]=j++;
  for(int a=0;a<n;a++)for(int b=a+1;b<n;b++)for(int c=b+1;c<n;c++){
   U t=(1ULL<<idx[a][b])|(1ULL<<idx[a][c])|(1ULL<<idx[b][c]);tri.push_back(t);
   for(int d=c+1;d<n;d++)quad.push_back(t|(1ULL<<idx[a][d])|(1ULL<<idx[b][d])|(1ULL<<idx[c][d]));
  }
  for(U g=0;g<(1ULL<<edges);g++){
   bool ok=true;for(U q:quad)if((g&q)==q){ok=false;break;}if(!ok)continue;
   int e=__builtin_popcountll(g),t=0;for(U q:tri)t+=(g&q)==q;
   cap[n][e]=max(cap[n][e],t);actual[n][e][t]=true;maxe[n]=max(maxe[n],e);maxt[n]=max(maxt[n],t);
  }
 }
}
U enc(State s){
 assert(s.m>=0&&s.m<16&&s.e>=0&&s.e<64&&s.t>=0&&s.t<64);
 assert(s.p0>=-128&&s.p0<128&&s.p1>=-128&&s.p1<128&&s.p2>=-128&&s.p2<128);
 assert(s.v>=-64&&s.v<64&&s.w>=-64&&s.w<64);
 U a=s.m;a=(a<<6)|s.e;a=(a<<6)|s.t;a=(a<<8)|(s.p0+128);a=(a<<8)|(s.p1+128);a=(a<<8)|(s.p2+128);a=(a<<7)|(s.v+64);a=(a<<7)|(s.w+64);return a;
}
// Enumerate all compressed accepting paths, collapsing neutral-state zero self-loops.
void check(int k,int h){
 int E=maxe[k],T=maxt[k];int V=((k+E+T)*(h+1)+2*T)/((h+1)*(h+1));
 struct Result{U paths; int steps;}; unordered_map<U,Result> memo;unordered_set<U> active;
 auto finish=[&](State s){vector<int> out;if(s.t)return out;int y=s.e;
  for(int x=0;x<=s.m;x++){
   int num=s.p0-x+y+2*h*s.v-h*s.w;
   if(num%(h+1))continue;int v0=num/(h+1);if(abs(v0)>V)continue;
   if(s.p1+x-2*y-(s.m-x)==-2*h*v0+h*s.v && s.p2+y+s.m-x+1==h*v0)out.push_back(x);
  }return out;
 };
 auto next=[&](State s,auto f){int base=s.p0+2*h*s.v-h*s.w;
  for(int m=0;m<=s.m;m++)for(int e=0;e<=min(s.e,maxe[m]);e++){
   int tcap=min(s.t,cap[m][e]);if(tcap<0)continue;int x=s.m-m,y=s.e-e;
   int first=(base-x+y-s.t)%(h+1);if(first<0)first+=h+1;first=(h+1-first)%(h+1);
   for(int t=first;t<=tcap;t+=h+1){int z=s.t-t;int v=(base-x+y-z)/(h+1);if(abs(v)>V)continue;
    State dst{m,e,t,s.p1+x-2*y+3*z,s.p2+y-3*z,z,v,s.v};if(enc(dst)!=enc(s))f(dst,x,y,z);
   }
  }
 };
 function<Result(State)> ways=[&](State s)->Result{U u=enc(s);auto it=memo.find(u);if(it!=memo.end())return it->second;
   assert(active.insert(u).second);U n=finish(s).size();int best=n?0:1000000;
   next(s,[&](State dst,int x,int y,int z){Result w=ways(dst);if(w.paths>UINT64_MAX-n){cerr<<"overflow\n";exit(1);}n+=w.paths;if(w.paths)best=min(best,w.steps+1);});active.erase(u);Result out{n,best};memo[u]=out;return out;
 };
 U paths=0;int best=1000000;
 for(int e=0;e<=E;e++)for(int t=0;t<=cap[k][e];t++)if(actual[k][e][t]){State s{k,e,t,0,0,0,0,0};Result n=ways(s);assert(n.paths<=UINT64_MAX-paths);paths+=n.paths;if(n.paths)best=min(best,n.steps);}
 cout<<k<<' '<<h<<' '<<memo.size()<<" PATHS "<<paths<<" MINMAX "<<(paths?best+2:0)<<endl;
 if(k<=6 || h>=3)assert(!paths);
 if(k==7&&h==2){assert(paths==18711);assert(best+2==11);}
}

int main(int argc,char**argv){int kmax=argc>1?atoi(argv[1]):7;assert(kmax>=1&&kmax<=7);gen(kmax);for(int k=1;k<=kmax;k++){cout<<"CAPS "<<k<<' '<<maxe[k]<<' '<<maxt[k]<<endl;for(int h=2;h<=1+k+maxe[k]+maxt[k];h++)check(k,h);}}
