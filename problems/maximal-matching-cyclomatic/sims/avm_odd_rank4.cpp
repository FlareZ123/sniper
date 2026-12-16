#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <functional>
#include <iostream>
#include <numeric>
#include <set>
#include <string>
#include <utility>
#include <vector>
using namespace std;
using U=uint32_t;using W=__uint128_t;
const int INF=1000;
using Edge=pair<int,int>;
int T[4][16];
int pc(U x){return __builtin_popcount(x);}
void tables(){for(int L=1;L<=3;L++){
  fill(T[L],T[L]+16,INF);
  for(int x=0;x<(1<<L);x++){if(x&(x<<1))continue;
    int p=x&1,q=(x>>(L-1))&1;
    for(int a=0;a<2;a++)for(int b=0;b<2;b++){
      if(p>a||q>b)continue;int cov[4]={};cov[0]=a;cov[L]=b;
      for(int j=1;j<L;j++)cov[j]=((x>>(j-1))&3)!=0;
      bool ok=true;for(int j=0;j<L;j++)if(!cov[j]&&!cov[j+1])ok=false;
      if(ok){int k=(a<<3)|(b<<2)|(p<<1)|q;T[L][k]=min(T[L][k],pc(x));}
    }
  }
}}
uint64_t tests=0,positive=0;
void kernel(int b,const vector<Edge>& E,const vector<vector<int>>& aut){
  int e=E.size();vector<vector<int>> inc(b);for(int i=0;i<e;i++){auto [u,v]=E[i];inc[u].push_back(i);inc[v].push_back(i);}
  vector<int> ch(b);vector<pair<int,vector<int>>> patterns;
  function<void(int)> make=[&](int i){if(i==b){vector<int> p;int covered=0;for(int x:ch)covered+=x>=0;for(int j=0;j<e;j++){auto [u,v]=E[j];p.push_back(((ch[u]>=0)<<3)|((ch[v]>=0)<<2)|((ch[u]==j)<<1)|(ch[v]==j));}patterns.push_back({covered,p});return;}ch[i]=-1;make(i+1);for(int x:inc[i]){ch[i]=x;make(i+1);}};make(0);sort(patterns.begin(),patterns.end());
  vector<int>L(e);set<vector<int>> pos;
  auto key=[&](){vector<int> best;for(auto &p:aut){vector<pair<Edge,int>> a;for(int i=0;i<e;i++){auto [u,v]=E[i];a.push_back({{min(p[u],p[v]),max(p[u],p[v])},L[i]});}sort(a.begin(),a.end());vector<int> z;for(auto [edge,l]:a)z.push_back(l);if(best.empty()||z<best)best=z;}return best;};
  uint64_t local=0;
  function<void(int,int)> rec=[&](int i,int n){
    if(i<e){int mn=1;if(i&&E[i]==E[i-1])mn=max(2,L[i-1]);for(int l=mn;l<=3;l++){L[i]=l;rec(i+1,n+l-1);}return;}
    if(n%2==0)return;tests++;local++;int r=n/2;
    for(auto &pr:patterns){int s=0;for(int j=0;j<e&&s<r;j++)s+=T[L[j]][pr.second[j]];if(s<r)return;}
    pos.insert(key());
  };rec(0,b);
  if(!pos.empty()){
    cout<<"kernel";for(auto [u,v]:E)cout<<" "<<u<<v;cout<<" tested="<<local<<" positive="<<pos.size()<<"\n";
    for(auto z:pos){positive++;int n=b;for(int l:z)n+=l-1;cout<<"  n="<<n<<" lengths";for(int l:z)cout<<" "<<l;cout<<"\n";}
  }
}
void all_kernels(int c){
  int nk=0;
  for(int b=2;b<=2*c-2;b++){
    vector<Edge> pos;for(int i=0;i<b;i++)for(int j=i+1;j<b;j++)pos.push_back({i,j});vector<int> m(pos.size());vector<int>d(b);set<W> seen;
    auto index=[&](int i,int j){if(i>j)swap(i,j);return i*(2*b-i-1)/2+j-i-1;};
    auto connected=[&](int del){U mask=(1u<<b)-1;if(del>=0)mask^=1u<<del;U reach=mask&-mask;bool changed=true;while(changed){changed=false;for(int k=0;k<(int)pos.size();k++)if(m[k]){auto [u,v]=pos[k];if(u==del||v==del)continue;U bits=(1u<<u)|(1u<<v);if((reach&bits)&&((reach&bits)!=bits)){reach|=bits;changed=true;}}}return reach==mask;};
    function<void(int,int)> rec=[&](int i,int left){
      if(i==(int)pos.size()){
        if(left||*min_element(d.begin(),d.end())<3||!connected(-1))return;
        for(int u=0;u<b;u++)if(!connected(u))return;
        vector<int> p(b);iota(p.begin(),p.end(),0);W best=~W(0),orig=0;vector<vector<int>> aut;for(int x:m)orig=(orig<<4)|x;
        do{W x=0;for(int u=0;u<b;u++)for(int v=u+1;v<b;v++)x=(x<<4)|m[index(p[u],p[v])];best=min(best,x);if(x==orig)aut.push_back(p);}while(next_permutation(p.begin(),p.end()));
        if(!seen.insert(best).second)return;nk++;vector<Edge>E;for(int k=0;k<(int)pos.size();k++)for(int j=0;j<m[k];j++)E.push_back(pos[k]);kernel(b,E,aut);return;
      }
      auto [u,v]=pos[i];int deficit=0;for(int x:d)deficit+=max(0,3-x);if(deficit>2*left)return;for(int j=0;j<u;j++)if(d[j]<3)return;
      for(int k=0;k<=left;k++){m[i]=k;d[u]+=k;d[v]+=k;rec(i+1,left-k);d[u]-=k;d[v]-=k;}m[i]=0;
    };rec(0,b+c-1);
    cout<<"b="<<b<<" kernels="<<seen.size()<<"\n";
  }
  cout<<"rank="<<c<<" kernels="<<nk<<" tested="<<tests<<" positive_L_le_3="<<positive<<"\n";
}
int main(int argc,char**argv){tables();int c=argc>1?stoi(argv[1]):4;assert(c>=2&&c<=4);all_kernels(c);}
