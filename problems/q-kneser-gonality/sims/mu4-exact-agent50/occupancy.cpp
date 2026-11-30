// Exact normalized eight-bin occupancy classifier over F_2. C++17, no dependencies.
// Agent 50. Inspired by Agent 9's mu3-matrix-classification.cpp.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <set>
#include <vector>
using namespace std;
constexpr int M=4096;
using Perm=array<int,6>;
using Lists=array<vector<int>,8>;
using Target=array<int,8>;
static bool good[8][M];
static uint64_t nodes=0,branches=0;
int image(int m,int x){int z=0;for(int j=0;j<3;j++)if(x>>j&1)z^=(m>>(4*j))&15;return z;}
vector<Perm> orbit_reps(){
 vector<Perm> g;
 for(int b=2;b<8;b++)for(int c=2;c<8;c++)if(c!=b&&c!=(b^1)){
  Perm p{};for(int e=2;e<8;e++)p[e-2]=(((e&1)?1:0)^((e&2)?b:0)^((e&4)?c:0))-2;g.push_back(p);
 }
 assert(g.size()==24);
 set<Perm> seen;vector<Perm> reps;Perm p{0,1,2,3,4,5};
 do{if(seen.count(p))continue;reps.push_back(p);for(const auto&a:g){array<int,3> h{0,1,2};do{
  Perm q{};for(int i=0;i<6;i++)q[a[i]]=2*h[p[i]/2]+p[i]%2;seen.insert(q);
 }while(next_permutation(h.begin(),h.end()));}}while(next_permutation(p.begin(),p.end()));
 assert(seen.size()==720&&reps.size()==10);return reps;
}
bool search(const Lists&,Lists&,const Target&);
bool choose(const Lists&D,Lists&S,const Target&t,int d,int n,int start){
 if(n==0)return search(D,S,t);
 const auto&v=D[d];
 for(int i=start;i+n<=(int)v.size();i++){
  int x=v[i];branches++;Lists E;bool ok=true;
  for(int e=0;e<8;e++)if(e!=d&&(int)S[e].size()<t[e]){
   int need=t[e]-S[e].size();auto&w=E[e];w.reserve(D[e].size());
   for(int y:D[e])if(good[d^e][x^y])w.push_back(y);
   if((int)w.size()<need){ok=false;break;}
  }
  if(!ok)continue;E[d]=v;S[d].push_back(x);
  if(choose(E,S,t,d,n-1,i+1))return true;
  S[d].pop_back();
 }
 return false;
}
bool search(const Lists&D,Lists&S,const Target&t){
 nodes++;int d=-1;uint64_t best=1ULL<<63;
 for(int j=0;j<8;j++){int n=t[j]-S[j].size();if(n<=0)continue;uint64_t m=D[j].size();if(m<(uint64_t)n)return false;
  uint64_t c=1;for(int i=1;i<=n;i++)c=c*(m-i+1)/i;if(c<best){best=c;d=j;}}
 if(d<0)return true;return choose(D,S,t,d,t[d]-S[d].size(),0);
}
int main(int argc,char**argv){
 assert(argc==11);
 for(int d=1;d<8;d++)for(int x=0;x<M;x++){good[d][x]=true;for(int z=1;z<8;z++)if(image(x,z)==0||image(x,z)==d){good[d][x]=false;break;}}
 auto reps=orbit_reps();int first=argc>1?atoi(argv[1]):0,last=argc>2?atoi(argv[2]):10;
 assert(0<=first&&first<last&&last<=10);int cases=0;
 for(int orb=first;orb<last;orb++){
  Lists D,base;base[0]={0,1};
  for(int m=0;m<M;m++){
   if(m>1)D[0].push_back(m);
   if(good[1][m])D[1].push_back(m); // horizontal perturbation is killed by quotient in bin 1
   for(int e=2;e<8;e++){
    int s=reps[orb][e-2],z=array<int,3>{2,4,6}[s/2],v=1^((s&1)?e:0);
    if(image(m,z)==v&&good[e][m]&&good[e][m^1])D[e].push_back(m);
   }
  }
  vector<int> reps2;set<int> seen2;for(int m:D[2]){if(seen2.count(m))continue;reps2.push_back(m);for(int k:{0,2,4,6})for(int t=0;t<8;t++)for(int p=0;p<2;p++){int x=m^image(m,k)^p;for(int i=0;i<3;i++)if(x>>(4*i+3)&1)x^=t<<(4*i);seen2.insert(x);}}assert(seen2==set<int>(D[2].begin(),D[2].end()));cerr<<"regular reps "<<reps2.size()<<"\n";
  Target t;for(int e=0;e<8;e++) t[e]=atoi(argv[3+e]);sort(t.begin(),t.end());
  do{if(t[0]<2)continue;cases++;
   for(int m:reps2){Lists S=base,E=D;S[2]={m};for(int e=0;e<8;e++){vector<int>w;for(int n:D[e])if(e==2?n!=m:good[e^2][n^m])w.push_back(n);E[e]=move(w);}
   if(search(E,S,t)){
    cerr<<"SAT orbit "<<orb<<" target";for(int x:t)cerr<<" "<<x;cerr<<"\n";
    for(int e=0;e<8;e++){cerr<<e<<":";for(int m:S[e])cerr<<" "<<m;cerr<<"\n";}return 1;
   }
  }}while(next_permutation(t.begin(),t.end()));
  cerr<<"orbit "<<orb<<" cumulative cases "<<cases<<" nodes "<<nodes<<" branches "<<branches<<"\n";
 }
 cout<<"UNSAT all "<<cases<<" cases; nodes "<<nodes<<" branches "<<branches<<"\n";
}
