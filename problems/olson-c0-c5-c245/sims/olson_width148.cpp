// Independent uniform-fiber lower-bound recurrence; no external dependencies.
#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using Mask=uint32_t;
constexpr int N=759375;
constexpr int pows[5]={1,15,225,3375,50625};
Mask shift(Mask a,int x,int y){
  Mask b=0;
  for(int v=0;v<5;++v) {
    unsigned row=(a>>(5*v))&31u;
    unsigned rot=((row<<x)|(row>>(5-x)))&31u;
    b|=rot<<(5*((v+y)%5));
  }
  return b;
}
int main(){
  vector<array<int,2>> opts;
  int ix[5][5]{};
  for(int a=0;a<=4;++a)for(int b=0;b<=4-a;++b){ix[a][b]=opts.size();opts.push_back({a,b});}
  vector<Mask> sums(N,1);vector<int> B(N,-100);
  int cnt[21]{},mn[21],viol[21]{};fill(mn,mn+21,100);
  int leaf=0;
  for(int id=0;id<N;++id){
    array<array<int,2>,5> c{};int r=0,sub=-1,si=0,sc=0;
    for(int i=0;i<5;++i){c[i]=opts[(id/pows[i])%15];for(int t=0;t<2;++t)if(c[i][t]){
      r+=c[i][t];int q=ix[c[i][0]-(t==0)][c[i][1]-(t==1)];
      sub=id+(q-(id/pows[i])%15)*pows[i];si=i;sc=t+1;
    }}
    if(id){assert(sub>=0&&sub<id);sums[id]=sums[sub]|shift(sums[sub],si*sc%5,sc);}
    int w=100;
    for(int y=0;y<5;++y){unsigned row=(sums[id]>>(5*y))&31u;if(!row){w=-100;break;}
      int d=4;
      for(int start=0;start<5;++start){unsigned rot=((row>>start)|(row<<(5-start)))&31u;int maxpos=0;while(rot>>=1)++maxpos;d=min(d,maxpos);}
      w=min(w,d);
    }
    bool heavy=false;
    for(int i=0;i<5;++i)for(int j=i+1;j<5;++j)for(int t=0;t<2;++t)if(c[i][t]&&c[j][t]){
      int q=ix[c[i][0]-(t==0)][c[i][1]-(t==1)],qq=ix[c[j][0]-(t==0)][c[j][1]-(t==1)];
      int smaller=id+(q-(id/pows[i])%15)*pows[i]+(qq-(id/pows[j])%15)*pows[j];
      assert(0<=smaller&&smaller<id);
      int d=(j-i)*(t+1)%5;d=min(d,5-d);heavy|=(d==2);
      if(B[smaller]>=0)w=max(w,B[smaller]+d);
    }
    B[id]=w;cnt[r]++;mn[r]=min(mn[r],w);viol[r]+=(r>=9&&w<r-8);leaf+=(r>=9&&!heavy);
  }
  int total=0;
  cout<<"r profiles uniform_min failures\n";
  for(int r=0;r<=20;++r){cout<<r<<' '<<cnt[r]<<' '<<mn[r]<<' '<<viol[r]<<'\n';total+=cnt[r];assert(!viol[r]);}
  assert(total==N);cout<<"profiles="<<total<<" no-heavy-leaves-r>=9="<<leaf<<'\n';
}
