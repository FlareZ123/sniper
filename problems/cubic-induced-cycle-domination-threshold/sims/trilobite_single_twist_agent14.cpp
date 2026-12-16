// Exact local five-pole table and three-sheet bounds for the single far-edge twist theorem.
// g++ -std=c++20 -O3 trilobite_single_twist_agent14.cpp -o check && ./check
#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <iostream>
#include <numeric>
#include <utility>
#include <vector>
using namespace std;
using Mat=array<array<int,4>,4>;
const int INF=100000;
Mat C[8][8],D[8][8];
int adj[13];
void edge(int u,int v){adj[u]|=1<<v;adj[v]|=1<<u;}
void tables(){
 for(int i=0;i<3;i++){edge(i,3+i);edge(3+i,6+i);edge(i,9);edge(3+i,10);if(i)edge(6+i,11);edge(6+i,12);}
 for(int p=0;p<8;p++)for(int e=0;e<8;e++)for(int i=0;i<4;i++){C[p][e][i].fill(-INF);D[p][e][i].fill(INF);}
 for(int s=0;s<(1<<13);s++){
  int p=s&7,c=(s>>11)&1,r=(s>>6)&1,w=popcount((unsigned)s);
  for(int e=0;e<8;e++)for(int a=0;a<2;a++)for(int b=0;b<2;b++){
   bool okc=true,okd=true;
   for(int v=0;v<13;v++){
    int deg=popcount((unsigned)(s&adj[v]));
    if(v<3)deg+=(e>>v)&1;else if(v==11)deg+=a;else if(v==6)deg+=b;
    int x=(s>>v)&1;okc&=!x||deg==2;okd&=deg>=1+x;
   }
   if(okc)C[p][e][2*a+c][2*r+b]=max(C[p][e][2*a+c][2*r+b],w);
   if(okd)D[p][e][2*a+c][2*r+b]=min(D[p][e][2*a+c][2*r+b],w);
  }
 }
}
int trace(int p,int e,int d,bool cycle){
 Mat A=cycle?C[p&7][e&7]:D[p&7][e&7]; int bad=cycle?-INF:INF;
 for(int j=1;j<d;j++){
  const Mat &B=cycle?C[(p>>(3*j))&7][(e>>(3*j))&7]:D[(p>>(3*j))&7][(e>>(3*j))&7];
  Mat R;for(auto &row:R)row.fill(bad);
  for(int a=0;a<4;a++)for(int b=0;b<4;b++)for(int c=0;c<4;c++)if(A[a][c]!=bad&&B[c][b]!=bad){int v=A[a][c]+B[c][b];R[a][b]=cycle?max(R[a][b],v):min(R[a][b],v);}
  A=R;
 }
 int w=bad;for(int a=0;a<4;a++)w=cycle?max(w,A[a][a]):min(w,A[a][a]);return w;
}
int main(){
 tables();
 // role: 0=11, 1=10 (outgoing mixed), 2=01 (incoming mixed).
 // The third (non-active, non-outgoing) port can instead have e=0.
 array<int,3> perm{0,1,2};int regular=0,seam=0;
 do{
  int p=(1<<perm[0])|(1<<perm[1]);
  int role=perm[0]==0?0:perm[1]==0?1:2;
  int out[3]={9,5,7},in[3]={8,8,10};
  for(int e:{1<<perm[0],(1<<perm[0])|(1<<perm[2])}){
   for(int a:{0,2})assert(C[p][e][a][3]>=out[role]);
   assert(C[p][e][3][role==2?2:0]>=in[role]);regular++;
  }
 }while(next_permutation(perm.begin(),perm.end()));
 // Seam: no externally active edge, either zero or two selected ports.
 // Incoming c=0, outgoing c_next=0; p!=0 forces r0=p0 in base witness.
 for(int p:{0,3,5,6})for(int e=0;e<8;e++)if(!(p&e))for(int a:{0,2}){
  assert(C[p][e][a][p&1?2:0]>=6+popcount((unsigned)p));seam++;
 }
 // Three-sheet cycle averaging: four active ports among nine.
 int U=0,nu=0;
 for(int q=0;q<512;q++)if(popcount((unsigned)q)==4){
  int x=trace(q,q,3,true),y=-INF;int free=511^q;
  for(int s=free;;s=(s-1)&free){y=max(y,trace(q|s,q,3,true));if(!s)break;}
  assert(x>=0&&y>=0);U+=x+y;nu++;
 }
 assert(nu==126&&U==5694);
 // Worst relative labels on 3 sheets; 6 relabelings x 6 outgoing subsets.
 vector<array<int,3>> perms;perm={0,1,2};do{perms.push_back(perm);}while(next_permutation(perm.begin(),perm.end()));
 int V=0,nv=0;array<int,3> bytype{};
 for(auto L0:perms)for(auto L1:perms)for(auto L2:perms){
  array<array<int,3>,3>L{L0,L1,L2};int sum=0;
  for(auto roles:perms)for(int O=1;O<7;O++){
   int p=0,e=0;
   for(int j=0;j<3;j++){
    int a=1<<(3*j+L[j][roles[0]]),b=1<<(3*j+L[j][roles[1]]);
    p|=a;e|=a;if((O>>j)&1)p|=b;else e|=b;
   }
   int w=trace(p,e,3,false);assert(w<INF);sum+=w;
  }
  V=max(V,sum);nv++;
  int seen=0;for(auto l:L)for(int k=0;k<3;k++)if(l[k]==0)seen|=1<<k;
  int type=popcount((unsigned)seen)-1;bytype[type]=max(bytype[type],sum);
 }
 assert(nv==216&&V==804&&bytype[0]==804&&bytype[1]==786&&bytype[2]==780);
 cout<<"PASS regular "<<regular<<" seam "<<seam<<"; d=3 cycle U="<<U<<"/252, domination V="<<V<<"/36, relative labelings "<<nv<<"; margins exact\n";
}
