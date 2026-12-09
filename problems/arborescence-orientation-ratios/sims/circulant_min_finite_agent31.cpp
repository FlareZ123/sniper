#include <array>
#include <vector>
#include <algorithm>
#include <iostream>
#include <cstdint>
#include <cassert>
#include <chrono>
using namespace std;
using I=int64_t; using V=array<I,64>;
struct Edge{int t; array<int,3> out;array<array<int,3>,64> next;};
vector<Edge> T[64];
int encode(int a,int b,int c){return a*16+b*4+c;}
void prep(int f){
 for(auto &v:T)v.clear();
 for(int s=0;s<64;s++)if(__builtin_popcount(s)==f){
  int h=((s>>0)&1)+((s>>1)&1)+((s>>3)&1);
  for(int m=0;m<8;m++)if(__builtin_popcount(m)==h){
   int t=((s>>2)&1)|(((s>>4)&1)<<1)|(((s>>5)&1)<<2)|(m<<3);
   Edge e{};e.t=t;int p=0;
   if(!(s&1))e.out[p++]=-3;if(!(s&2))e.out[p++]=-2;if(!(s&8))e.out[p++]=-1;
   for(int j=0;j<3;j++)if(m&(1<<j))e.out[p++]=j+1;
   assert(p==3);
   for(int x=0;x<64;x++){
    int a[3]={x/16,(x/4)%4,x%4};
    for(int k=0;k<3;k++){
     int y=e.out[k],sink=y<0?a[y+3]:y+1;
     if(sink==1){e.next[x][k]=-1;continue;}
     auto g=[&](int j){int z=a[j]==1?sink:a[j];return z?z-1:0;};
     e.next[x][k]=encode(g(1),g(2),sink?sink-1:0);
    }
   }
   T[s].push_back(e);
  }
 }
}
I tree(int n,const vector<array<int,3>>& out){
 // Lazy Bareiss. At stage k the current entry is a[i][j]*prev/scale[i][j].
 I a[32][32]{},sc[32][32]{};int m=n-1;
 for(int i=0;i<m;i++){
  a[i][i]=3;
  for(int j:out[i]){int k=(i+j+n)%n;if(k<m)a[i][k]--;}
  for(int j=0;j<m;j++)sc[i][j]=1;
 }
 I prev=1;
 auto get=[&](int i,int j){__int128 v=(__int128)a[i][j]*prev;assert(v%sc[i][j]==0);return I(v/sc[i][j]);};
 for(int k=0;k<m-1;k++){
  I pivot=get(k,k);assert(pivot>0);
  for(int i=k+1;i<m;i++)if(a[i][k]){
   I aik=get(i,k);
   for(int j=k+1;j<m;j++)if(a[k][j]){
    __int128 z=(__int128)get(i,j)*pivot-(__int128)aik*get(k,j);
    assert(z%prev==0);a[i][j]=I(z/prev);sc[i][j]=pivot;
   }
  }
  prev=pivot;
 }
 return get(m-1,m-1);
}
I zero(int n){return tree(n,vector<array<int,3>>(n,{1,2,-3}));}
int n,L,startmask,flux;I target;vector<int> masks;vector<array<int,3>> outs;
I nodes,prunes,leaves,minval; vector<int> minword;I dp[32][64][64];bool poss[32][64];
void build_dp(){
 for(int s=0;s<64;s++)poss[0][s]=(s==startmask);
 for(int r=1;r<=n;r++)for(int s=startmask;s<64;s++){
  poss[r][s]=false;for(auto &e:T[s])if(e.t>=startmask&&poss[r-1][e.t])poss[r][s]=true;
 }
 for(int s=startmask;s<64;s++)if(poss[3][s])for(int x=0;x<64;x++)dp[0][s][x]=1;
 for(int r=1;r<=L;r++)for(int s=startmask;s<64;s++)if(poss[r+3][s])for(int x=0;x<64;x++){
  I v=INT64_MAX;for(auto &e:T[s])if(e.t>=startmask&&poss[r+2][e.t]){
   I z=0;for(int y:e.next[x])if(y>=0)z+=dp[r-1][e.t][y];v=min(v,z);
  }dp[r][s][x]=v;
 }
}
// Canonical rotation test; comparisons only after cyclic closure.
bool canon(){for(int j=1;j<n;j++)if(masks[j]==startmask){for(int i=1;i<n;i++){int a=masks[i],b=masks[(i+j)%n];if(a>b)return false;if(a<b)break;}}return true;}
void finish(int d,int s){
 if(d==n){
  if(s!=startmask||!canon())return;
  ++leaves; I z=tree(n,outs);if(z<minval){minval=z;minword=masks;}
  if(z<=target){
   bool uniform=(flux==3&&(masks[0]==26||masks[0]==37)&&all_of(masks.begin(),masks.end(),[&](int x){return x==masks[0];}));
   assert(z==target&&uniform);
  }return;
 }
 for(auto &e:T[s])if(e.t>=startmask&&poss[n-d-1][e.t]){
  masks.push_back(s);outs.push_back(e.out);finish(d+1,e.t);masks.pop_back();outs.pop_back();
 }
}
void search(int d,int s,const V &v){
 ++nodes;
 I lower=0;for(int x=0;x<64;x++)lower+=v[x]*dp[L-d][s][x];
 if((__int128)29085*lower>(__int128)8464*target){++prunes;return;}
 if(d==L){finish(d,s);return;}
 for(auto &e:T[s])if(e.t>=startmask&&poss[n-d-1][e.t]){
  V w{};for(int x=0;x<64;x++)if(v[x])for(int y:e.next[x])if(y>=0)w[y]+=v[x];
  masks.push_back(s);outs.push_back(e.out);search(d+1,e.t,w);masks.pop_back();outs.pop_back();
 }
}
int main(int argc,char**argv){int f=argc>1?atoi(argv[1]):2;assert(f>=1&&f<=3);flux=f;prep(f);int lo=argc>2?atoi(argv[2]):9,hi=argc>3?atoi(argv[3]):19;
 assert(lo>=9&&hi<=25&&lo<=hi);
 for(n=lo;n<=hi;n++){
  auto st=chrono::steady_clock::now();L=n-3;target=zero(n);nodes=prunes=leaves=0;minval=INT64_MAX;minword.clear();
  for(startmask=0;startmask<64;startmask++)if(__builtin_popcount(startmask)==f){
   build_dp();if(!poss[n][startmask])continue;V v{};v[0]=1;search(0,startmask,v);
  }
  cout<<"flux "<<f<<" n "<<n<<" target "<<target<<" nodes "<<nodes<<" prunes "<<prunes<<" determinants "<<leaves<<" min_unpruned "<<minval<<endl;
 }
}
