#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <set>
#include <string>
#include <vector>
using namespace std;constexpr int M=4096;
using Mask=array<uint64_t,4>;Mask span(array<int,4>b){Mask m{};for(int z=1;z<16;z++){int x=0;for(int j=0;j<4;j++)if(z>>j&1)x^=b[j];m[x>>6]|=1ull<<(x&63);}return m;}
bool disj(const Mask&a,const Mask&b){return !(a[0]&b[0])&&!(a[1]&b[1])&&!(a[2]&b[2])&&!(a[3]&b[3]);}
int image(int m,int x){int z=0;for(int j=0;j<3;j++)if(x>>j&1)z^=(m>>(4*j))&15;return z;}
static bool good[8][M];static Mask masks[8][M];vector<Mask> xs;vector<array<int,4>> xb;
using Lists=array<vector<int>,9>;using Groups=array<vector<int>,9>;
uint64_t nodes=0,branches=0;
bool compat(int d,int x,int e,int y){if(d==e)return true;if(d==8)return disj(xs[x],masks[e][y]);if(e==8)return disj(masks[d][x],xs[y]);return good[d^e][x^y];}
bool search(Lists &D,Groups &S,const array<int,9>&target);
bool choose(Lists &D,Groups &S,const array<int,9>&target,int d,int n,int start){
 if(n==0)return search(D,S,target);
 auto &v=D[d];
 for(int i=start;i+n<=(int)v.size();i++){
  int x=v[i];branches++;Lists E;bool ok=true;
  for(int e=0;e<9;e++)if(e!=d&&int(S[e].size())<target[e]){
   int need=target[e]-S[e].size();auto &w=E[e];w.reserve(D[e].size());
   for(int y:D[e])if(compat(d,x,e,y))w.push_back(y);
   if(int(w.size())<need){ok=false;break;}
  }
  if(!ok)continue;E[d]=v;S[d].push_back(x);
  if(choose(E,S,target,d,n-1,i+1))return true;
  S[d].pop_back();
 }
 return false;
}
bool search(Lists &D,Groups &S,const array<int,9>&target){nodes++;int d=-1;uint64_t best=1ULL<<63;for(int j=0;j<9;j++){int n=target[j]-S[j].size();if(n<=0)continue;uint64_t m=D[j].size();if(m<(uint64_t)n)return false;uint64_t c=1;for(int i=1;i<=n;i++)c=c*(m-i+1)/i;if(c<best){best=c;d=j;}}if(d<0)return true;return choose(D,S,target,d,target[d]-S[d].size(),0);}
void init(){for(int d=0;d<8;d++)for(int x=0;x<M;x++){array<int,4>b{d|24,0,0,0};for(int j=0;j<3;j++){int c=x>>(4*j)&15;b[j+1]=(32<<j)|(c&7)|((c&8)<<1);}masks[d][x]=span(b);if(d){good[d][x]=true;for(int z=1;z<8;z++)if(image(x,z)==0||image(x,z)==d){good[d][x]=false;break;}}}
 set<Mask> seen;for(int a=1;a<8;a++)for(int b=a+1;b<8;b++)for(int p:{8,16})for(int c=0;c<8;c++)for(int z=1;z<8;z++)for(int t=0;t<32;t++){array<int,4> bas{a,b,c|p,t|(z<<5)};Mask m=span(bas);if(!disj(m,masks[0][0])||!disj(m,masks[0][1]))continue;if(seen.insert(m).second){xs.push_back(m);xb.push_back(bas);}}assert(xs.size()==264);}
int main(){init();int reps[10][6]={{0,1,2,3,4,5},{0,1,2,3,5,4},{0,1,2,4,3,5},{0,1,2,4,5,3},{0,1,2,5,3,4},{0,1,2,5,4,3},{0,2,1,4,3,5},{0,2,1,4,5,3},{0,3,1,4,2,5},{0,3,1,4,5,2}};
 int cases=0;
 for(int orb=0;orb<10;orb++){
  Lists D;Groups base;base[0]={0,1};
  for(int m=0;m<M;m++){
   if(m>1)D[0].push_back(m);
   if(good[1][m])D[1].push_back(m);
   for(int e=2;e<8;e++){
    int s=reps[orb][e-2],z=array<int,3>{2,4,6}[s/2],v=1^((s&1)?e:0);
    if(image(m,z)==v&&good[e][m]&&good[e][m^1])D[e].push_back(m);
   }
  }
  for(int i=0;i<(int)xs.size();i++)D[8].push_back(i);
  for(int a=0;a<8;a++)for(int b=a+1;b<8;b++){
   array<int,9> target;target.fill(2);target[a]=target[b]=3;target[8]=0;
   Groups S=base;cases++;if(search(D,S,target)){cerr<<"unexpected isolated-high solution\n";return 1;}
  }
  array<int,9> target;target.fill(2);target[0]=3;target[8]=1;
  Groups S=base;cases++;if(search(D,S,target)){cerr<<"unexpected two-triangle solution\n";return 1;}
 }
 assert(cases==290);cout<<"UNSAT all "<<cases<<" cases; nodes "<<nodes<<" branches "<<branches<<"\n";
}
