#include <array>
#include <vector>
#include <iostream>
#include <numeric>
#include <algorithm>
#include <cassert>
#include <cstdint>
using namespace std;
using Arr=array<int,16>;
struct Layer {Arr a; int zero;};
vector<Layer> layers(int n){
 int nn=1;for(int i=0;i<n;++i)nn*=n;
 vector<Layer> ret;
 for(int code=0;code<nn;++code){int v=code,used=0,zero=0;Arr a{};
  for(int j=0;j<n;++j){a[j]=v%n;v/=n;used|=1<<a[j];if(a[j]==0)zero|=1<<j;}
  if(used&&(used&(used+1))==0)ret.push_back({a,zero});
 }
 return ret;
}
void closure(Arr &a,int n){for(int k=0;k<n;++k)for(int j=0;j<n;++j)if(a[j]>>k&1)a[j]|=a[k];}
Arr old_rule(int n,const Arr&F,const vector<pair<int,int>>&S){
 Arr ans{};int all=(1<<n)-1;
 for(int a=0;a<(1<<S.size());++a){Arr H=F;
  for(int e=0;e<(int)S.size();++e)if(a>>e&1)H[S[e].second]|=1<<S[e].first;
  closure(H,n);int sign=__builtin_parity((unsigned)a)?-1:1;
  for(int r=0;r<n;++r)if(H[r]==all)ans[r]+=sign;
 }
 return ans;
}
Arr layer_rule(int n,const Arr&F,const vector<pair<int,int>>&S,const vector<Layer>&L,uint64_t &survive){
 Arr ans{};
 for(const auto& l:L){const auto& a=l.a;int r=-1;
  for(int i=0;i<n;++i)if(F[i]==l.zero){r=i;break;}
  if(r<0)continue;
  bool ok=true;int minmask=(1<<n)-1;
  for(int i=0;i<n&&ok;++i)for(int j=0;j<n;++j)if(i!=j&&(F[i]>>j&1)){
    if(a[i]<a[j]){ok=false;break;}
    if(a[i]==a[j])minmask&=~(1<<j);
  }
  if(!ok)continue;
  int adjacent=0;
  for(auto [u,v]:S){if(a[u]<=a[v]){ok=false;break;}if(a[u]==a[v]+1)adjacent|=1<<u;}
  if(!ok)continue;
  int needed=minmask&~l.zero;
  if(adjacent!=needed)continue;
  ++survive;ans[r]+=__builtin_parity((unsigned)needed)?-1:1;
 }
 return ans;
}
Arr and_rule(int n,const Arr&F,const vector<pair<int,int>>&S){
 Arr ans{},need{};int targets=0,all=(1<<n)-1;
 for(auto [u,v]:S){need[u]|=1<<v;targets|=1<<u;}
 for(int chosen=targets;;chosen=(chosen-1)&targets){
   int sign=__builtin_parity((unsigned)chosen)?-1:1;
   for(int r=0;r<n;++r){int reached=F[r],prev=-1;
      while(reached!=prev){prev=reached;
        for(int u=0;u<n;++u)if((chosen>>u&1)&&((need[u]&reached)==need[u]))reached|=F[u];
      }
      if(reached==all)ans[r]+=sign;
   }
   if(chosen==0)break;
 }
 return ans;
}
int main(){uint64_t cases=0,roots=0,survive=0,nonzero=0,multiple=0;int maxabs=0;
 for(int n=1;n<=5;++n){auto L=layers(n);vector<pair<int,int>>edges;for(int u=0;u<n;++u)for(int v=u+1;v<n;++v)edges.emplace_back(u,v);
  int count=1;for(auto e:edges)count*=3;
  for(int code=0;code<count;++code){Arr F{};for(int i=0;i<n;++i)F[i]=1<<i;vector<pair<int,int>>S;int a=code;
    for(auto [u,v]:edges){int x=a%3;a/=3;if(x){F[u]|=1<<v;if(x==2)S.emplace_back(u,v);}}
    closure(F,n);auto x=old_rule(n,F,S);auto y=layer_rule(n,F,S,L,survive);
    if(x!=y || x!=and_rule(n,F,S)){cerr<<"mismatch "<<n<<" "<<code<<"\n";return 1;}
    ++cases;roots+=n;int countnz=0;for(int i=0;i<n;++i){if(x[i]){++nonzero;++countnz;}maxabs=max(maxabs,abs(x[i]));}if(countnz>1)++multiple;
  }
  cout<<"n="<<n<<" cases="<<cases<<" root coefficients="<<roots<<" survivor layers="<<survive<<" nonzero="<<nonzero<<" multiple roots="<<multiple<<" maxabs="<<maxabs<<endl;
 }
 for(int m=2;m<=5;++m){int n=1+m+m*(m-1)/2;
   if(n>16)break;Arr F{};vector<pair<int,int>> S;for(int u=0;u<n;++u)F[u]=1<<u;
   for(int i=1;i<=m;++i){F[i]|=1<<0;S.emplace_back(i,0);}
   int k=m+1;for(int i=1;i<=m;++i)for(int j=i+1;j<=m;++j){for(int v=1;v<=m;++v)F[k]|=1<<v;S.emplace_back(k,i);S.emplace_back(k,j);++k;}
   closure(F,n);auto x=and_rule(n,F,S);int expected=((m*(m-1)/2)&1)?-(m-1):(m-1);
   assert(x[0]==expected);for(int u=1;u<n;++u)assert(x[u]==0);
   cout<<"threshold m="<<m<<" n="<<n<<" coeff="<<x[0]<<endl;
 }
 cout<<"PASS"<<endl;
}
