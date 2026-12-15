// Exact finite weight-profile certificate for the coplanar H>=15 exclusion.
#include <algorithm>
#include <array>
#include <cassert>
#include <iostream>
#include <vector>
using namespace std;
int B(int k,int c){int q=k/c,r=k%c;return c*q*(q-1)/2+r*q;}
int main(){
 const long long expected_all[3]={3843718,2029921,134973};
 const long long expected[3][8]={{660,640,544,430,110,70,0,0},{142,133,8,0,0,0,0,0},{45,45,1,0,0,0,0,0}};
 for(int H=15;H<=17;H++){
  long long allH=0,stH[8]{};
  for(int e=0;e<=13;e++){
   int D=13-e,T=85-e;
   if(H<4+e || (H==17)!=(D==0) || D<17-H)continue;
   long long stages[8]{},all=0;
   for(int K=7;K<=T;K++){
    int high=H*B(K,5);
    if(high>K*(K-1))continue;
    assert(K<=11);
    vector<int>dp(D+1,1000000);dp[0]=0;
    for(int t=0;t<17-H;t++){
      vector<int>nd(D+1,1000000);
      for(int c=5;c<=min(K,17);c++){
       int d=max(1,min(c,(T+c-1)/c)-5);
       for(int x=0;x+d<=D;x++)nd[x+d]=min(nd[x+d],dp[x]+B(K,c));
      }
      dp=nd;
    }
    int L=*min_element(dp.begin(),dp.end());
    vector<int>w(K);
    auto rec=[&](auto&&self,int at,int left,int minw)->void{
      if(at<K){int mn=max(minw,left-17*(K-at-1)),mx=min(17,left/(K-at));for(int a=mn;a<=mx;a++){w[at]=a;self(self,at+1,left-a,a);}return;}
      assert(left==0);++all;
      int p=0,deg[11]{},n8=0,cap[11][11]{};
      for(int i=0;i<K;i++){n8+=w[i]==8;for(int j=i+1;j<K;j++){int c=max(0,min(2,18-w[i]-w[j]));cap[i][j]=c;p+=c;deg[i]+=c;deg[j]+=c;}}
      if(p<high+L)return;++stages[0];
      for(int i=0;i<K;i++)if(w[i]<17-e&&deg[i]<H)return;
      ++stages[1];
      int slack=p-high-L;
      if(K==10 && (w[0]+w[1]+w[2]>17 || H-slack>=11))return;
      if(K==10)slack-=H-10;
      ++stages[2];
      if(n8-slack>=5)return;
      ++stages[3];
      if(K==11){
       vector<array<int,3>>tr;
       for(int i=0;i<K;i++)for(int j=i+1;j<K;j++)for(int k=j+1;k<K;k++)if(w[i]+w[j]+w[k]<=17)tr.push_back({i,j,k});
       if(tr.empty())return;
       bool edge[11][11]{};for(auto a:tr){edge[a[0]][a[1]]=edge[a[0]][a[2]]=edge[a[1]][a[2]]=true;}
       int E=0;for(int i=0;i<K;i++)for(int j=i+1;j<K;j++)if(edge[i][j])E+=cap[i][j];
       if(E<3*H)return;
       ++stages[4];
       for(int r=1;r<=K;r++){
        bool cover=true;for(auto a:tr)if(a[1]>=r){cover=false;break;}
        if(cover){int v=0;for(int i=0;i<r;i++)for(int j=i+1;j<r;j++)v+=cap[i][j];if(v<H)return;}
       }
       ++stages[5];
       int td[11]{};for(int i=0;i<K;i++)for(int j=i+1;j<K;j++)if(edge[i][j]){td[i]+=cap[i][j];td[j]+=cap[i][j];}
       for(int m=1;m<(1<<K);m++){
        int v=0;for(int i=0;i<K;i++)if(m>>i&1)v+=td[i]/2;
        if(v>=H)continue;
        bool hit=true;for(auto a:tr)if(!(m&((1<<a[0])|(1<<a[1])|(1<<a[2])))){hit=false;break;}
        if(hit)return;
       }
       ++stages[6];
      }
      ++stages[7];
      cout<<"SURV "<<e<<' '<<H<<' '<<K<<" L="<<L<<" P="<<p<<" slack="<<slack<<" weights";for(int a:w)cout<<' '<<a;cout<<'\n';
    };rec(rec,0,T,1);
   }
   cout<<"H="<<H<<" e="<<e<<" profiles="<<all<<" stages";for(auto x:stages)cout<<' '<<x;cout<<'\n';
   allH+=all;for(int i=0;i<8;i++)stH[i]+=stages[i];
  }
  cout<<"TOTAL H="<<H<<" profiles="<<allH<<" stages";for(auto x:stH)cout<<' '<<x;cout<<'\n';
  assert(allH==expected_all[H-15]);
  for(int i=0;i<8;i++)assert(stH[i]==expected[H-15][i]);
  assert(stH[7]==0);
 }
 cout<<"PASS: no H>=15 coplanar twelve-line profile\n";
}
