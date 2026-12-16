// Seven occupied bins, a high pair, explicit complete orbit reduction.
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
vector<Perm> orbit_reps(int mode,int missing){
 // Slot i maps to bin p[i], rather than bin maps to slot.
 vector<array<int,8>> g;
 for(int a=1;a<8;a++)for(int b=1;b<8;b++)if(b!=a)for(int c=1;c<8;c++)if(c!=a&&c!=b&&c!=(a^b)){
  if(mode!=0&&a!=1)continue;
  array<int,8> q{};for(int e=1;e<8;e++)q[e]=((e&1)?a:0)^((e&2)?b:0)^((e&4)?c:0);
  if(q[missing]==missing)g.push_back(q);
 }
 assert(g.size()==(mode==0?24:mode==1?24:4));
 set<Perm> seen;vector<Perm> reps;vector<int> regular;
 for(int e=1;e<8;e++)if(e!=missing&&(mode==0||e!=1))regular.push_back(e);
 for(int doublebin:regular){if(regular.size()==6&&doublebin!=regular[0])continue;
  auto bins=regular;if(bins.size()==5)bins.push_back(doublebin);sort(bins.begin(),bins.end());Perm p;copy(bins.begin(),bins.end(),p.begin());
  do{if(seen.count(p))continue;reps.push_back(p);for(auto&a:g){array<int,3> h{0,1,2};do{Perm q{};for(int i=0;i<6;i++)q[2*h[i/2]+i%2]=a[p[i]];seen.insert(q);}while(next_permutation(h.begin(),h.end()));}}while(next_permutation(p.begin(),p.end()));
 }
 assert(seen.size()==(mode==2?1800:720));return reps;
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
 assert(argc==11);int mode=atoi(argv[1]);int missing=mode==2?2:1, P=mode==0?8:1;int first=atoi(argv[2]),last=atoi(argv[3]);
 for(int d=1;d<8;d++)for(int x=0;x<M;x++){good[d][x]=true;for(int z=1;z<8;z++)if(image(x,z)==0||image(x,z)==d){good[d][x]=false;break;}}
 auto reps=orbit_reps(mode,missing);last=min(last,(int)reps.size());assert(0<=first&&first<last);int cases=0;cerr<<"mode "<<mode<<" orbits "<<reps.size()<<" range "<<first<<".."<<last<<"\n";
 for(int orb=first;orb<last;orb++){
  Lists D,base;base[0]={0,P};
  for(int m=0;m<M;m++){
   if(m!=0&&m!=P)D[0].push_back(m);
   for(int e=1;e<8;e++)if(e!=missing&&good[e][m]&&good[e][m^P]){
    bool ok=mode!=0&&e==1;for(int s=0;s<6;s++)if(reps[orb][s]==e){int z=array<int,3>{2,4,6}[s/2],v=P^((s&1)?e:0);if(image(m,z)==v)ok=true;}
    if(ok)D[e].push_back(m);
   }
  }
  // Fix one member of a single-slot regular bin, modulo stabilizing shears.
  int e0=-1;for(int e=1;e<8;e++)if(count(reps[orb].begin(),reps[orb].end(),e)==1){e0=e;break;}assert(e0>=0);
  vector<int> reps2;set<int> seen2;for(int m:D[e0]){if(seen2.count(m))continue;reps2.push_back(m);for(int k:{0,2,4,6})for(int t=0;t<(mode==0?1:8);t++)for(int p=0;p<2;p++){int x=m^image(m,k)^(p?P:0);for(int i=0;i<3;i++)if(x>>(4*i+3)&1)x^=t<<(4*i);seen2.insert(x);}}assert(seen2==set<int>(D[e0].begin(),D[e0].end()));
  Target t{};for(int e=0;e<7;e++)t[e]=argv[4+e][0]-'0';sort(t.begin(),t.end());
  do{if(t[missing]!=0||t[0]<2)continue;cases++;
   for(int m:reps2){Lists S=base,E=D;S[e0]={m};for(int e=0;e<8;e++){vector<int>w;for(int n:D[e])if(e==e0?n!=m:good[e^e0][n^m])w.push_back(n);E[e]=move(w);}
   if(search(E,S,t)){
    cerr<<"SAT orbit "<<orb<<" target";for(int x:t)cerr<<" "<<x;cerr<<"\n";
    for(int e=0;e<8;e++){cerr<<e<<":";for(int m:S[e])cerr<<" "<<m;cerr<<"\n";}return 1;
   }
  }}while(next_permutation(t.begin(),t.end()));
  cerr<<"orbit "<<orb<<" cumulative cases "<<cases<<" nodes "<<nodes<<" branches "<<branches<<"\n";
 }
 cout<<"UNSAT all "<<cases<<" cases; nodes "<<nodes<<" branches "<<branches<<"\n";
}
