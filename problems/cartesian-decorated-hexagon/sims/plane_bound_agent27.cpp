#include <array>
#include <vector>
#include <map>
#include <tuple>
#include <iostream>
#include <algorithm>
#include <cassert>
using namespace std;
int a[5],col[5],mr[5],mc[5],pop[32];
long long tested=0,passed=0;map<tuple<int,int,int,int,int>,pair<long long,array<int,5>>> stats;
// Test all alternating 6-cycles that have rich edges. A cycle corresponds to
// the six off-diagonal cells in a triple of rows and matched triple of cols.
// A line has distinct witness unless both row and column are forced to use
// their unique shared off-diagonal (missing diagonal) cell.
bool richC6(int color,int rm,int cm){
  for(int r0=0;r0<5;r0++) if(rm>>r0&1)
  for(int r1=r0+1;r1<5;r1++) if(rm>>r1&1)
  for(int r2=r1+1;r2<5;r2++) if(rm>>r2&1){
    int r[3]={r0,r1,r2};
    for(int c0=0;c0<5;c0++)if(cm>>c0&1)
    for(int c1=0;c1<5;c1++)if(c1!=c0&&(cm>>c1&1))
    for(int c2=0;c2<5;c2++)if(c2!=c1&&c2!=c0&&(cm>>c2&1)){
      int c[3]={c0,c1,c2};bool ok=true,conflict=false;
      for(int i=0;i<3;i++){
        for(int j=0;j<3;j++)if(j!=i&&((a[r[i]]>>c[j]&1)!=color))ok=false;
        if((a[r[i]]>>c[i]&1)==color&&mr[r[i]]==3&&mc[c[i]]==3)conflict=true;
      }
      if(ok&&!conflict)return true;
    }
  }return false;
}
void eval(){
 ++tested;int rm=0,cm=0,m=0,L=0,s=0,es=0,E=0;int b[5]={};
 for(int j=0;j<5;j++){col[j]=0;for(int i=0;i<5;i++)col[j]|=(a[i]>>j&1)<<i;}
 for(int i=0;i<5;i++){
   int t=pop[a[i]];if(t>=3)rm|=1<<i;mr[i]=max(t,5-t);L+=mr[i]-3;E+=mr[i]*(mr[i]-1)/2;
   t=pop[col[i]];if(t>=3)cm|=1<<i;mc[i]=max(t,5-t);L+=mc[i]-3;E+=mc[i]*(mc[i]-1)/2;
 }
 for(int i=0;i<5;i++)for(int j=0;j<5;j++)if((a[i]>>j&1)==(rm>>i&1)&&(a[i]>>j&1)==(cm>>j&1)){b[i]|=1<<j;++m;}
 int er[5]={},ec[5]={};
 for(int i=0;i<5;i++)for(int k=i+1;k<5;k++){
   int z=b[i]&b[k]; if(pop[z]<2)continue;
   s+=pop[z]*(pop[z]-1)/2;
   // row edge represented by column pair code; col edge by row pair code
   for(int j=0;j<5;j++)if(z>>j&1)for(int l=j+1;l<5;l++)if(z>>l&1){
     er[i]|=1<<(j*5+l);er[k]|=1<<(j*5+l);ec[j]|=1<<(i*5+k);ec[l]|=1<<(i*5+k);
   }
 }
 for(int i=0;i<5;i++)es+=__builtin_popcount((unsigned)er[i])+__builtin_popcount((unsigned)ec[i]);
 if(richC6(1,rm,cm)||richC6(0,31^rm,31^cm))return;
 assert(1100*m-660*L-9300-610*es+61*E<=-10); ++passed;array<int,5> w;copy(a,a+5,w.begin());auto &r=stats[{m,L,s,es,E}];if(r.first++==0)r.second=w;
}
void dfs(int i,int lo){if(i==5){eval();return;}for(int x=lo;x<32;x++){a[i]=x;dfs(i+1,x);}}
int main(){for(int i=0;i<32;i++)pop[i]=__builtin_popcount((unsigned)i);dfs(0,0);cerr<<"tested="<<tested<<" passed="<<passed<<" distinct="<<stats.size()<<"\n";for(auto &[k,v]:stats){auto [m,L,s,es,E]=k;cout<<m<<" "<<L<<" "<<s<<" "<<es<<" "<<E<<" "<<v.first;for(int x:v.second)cout<<" "<<x;cout<<"\n";}}
