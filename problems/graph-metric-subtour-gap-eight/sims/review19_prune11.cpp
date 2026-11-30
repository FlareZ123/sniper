#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>
#include <unordered_set>
#include <vector>
using namespace std;
using U=uint64_t;
#define main enum_main
#include "review19_enum10.cpp"
#undef main
constexpr int N=10,F=(1<<N)-1;
int a[N],bad[N];
int endpoints(int u){
 int dp[1<<N]={},extra[1<<N]={};dp[1<<u]=1<<u;
 for(int s=1<<u;s<=F;++s){if(!(s>>u&1))continue;
  int ds=dp[s];while(ds){int v=__builtin_ctz(ds);ds&=ds-1;int w=a[v];extra[s]|=w&s;w&=~s;while(w){int j=__builtin_ctz(w);w&=w-1;dp[s|1<<j]|=1<<j;}}
  ds=extra[s];while(ds){int v=__builtin_ctz(ds);ds&=ds-1;int w=a[v]&~s;while(w){int j=__builtin_ctz(w);w&=w-1;extra[s|1<<j]|=1<<j;}}
 }
 return dp[F]|extra[F];
}
bool two_connected(int S){int b[11];for(int i=0;i<N;++i)b[i]=a[i]|((S>>i&1)<<N);b[N]=S;constexpr int full=(1<<11)-1;
 for(int v=0;v<N;++v){int allowed=full^(1<<v),seen=allowed&-allowed,front=seen;while(front){int x=__builtin_ctz(front);front&=front-1;int z=b[x]&allowed&~seen;seen|=z;front|=z;}if(seen!=allowed)return false;}return true;}
int main(int argc,char**argv){int lo=atoi(argv[1]),hi=atoi(argv[2]);int id=0,base=0,pass=0,bc=0;U m;unordered_set<U> out;Canon<11> canon;while(cin>>m){if(id++<lo)continue;if(id>hi)break;++base;fill(a,a+N,0);for(int j=1;j<N;++j)for(int i=0;i<j;++i)if(m>>(j*(j-1)/2+i)&1){a[i]|=1<<j;a[j]|=1<<i;}
 int deg[N],mn=N;for(int i=0;i<N;++i){deg[i]=__builtin_popcount(a[i]);mn=min(mn,deg[i]);}
 vector<int> eligible;int relevant=0;
 for(int d=2;d<=mn+1;++d){int req=0;for(int i=0;i<N;++i)if(deg[i]<d)req|=1<<i;int add=d-__builtin_popcount((unsigned)req);if(add<0)continue;int rest=F^req;for(int z=rest;;z=(z-1)&rest){if(__builtin_popcount((unsigned)z)==add){int S=req|z;eligible.push_back(S);relevant|=S;}if(!z)break;}}
 if(eligible.empty())continue;
 fill(bad,bad+N,0);for(int w=relevant;w;w&=w-1){int u=__builtin_ctz(w);bad[u]=endpoints(u);}
 for(int S:eligible){bool good=false;for(int w=S;w&&!good;w&=w-1)good=(bad[__builtin_ctz(w)]&S)!=0;if(good)continue;++pass;if(!two_connected(S))continue;++bc;out.insert(canon(m|(U(S)<<45)));}
 }
 vector<U> v(out.begin(),out.end());sort(v.begin(),v.end());for(U g:v)cout<<g<<'\n';cerr<<lo<<' '<<hi<<" bases "<<base<<" pass "<<pass<<" 2conn "<<bc<<" distinct "<<v.size()<<'\n';}
