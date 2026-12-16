// Exact maximum-clique switch lattice profiles for a missing matching.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <functional>
#include <iostream>
#include <map>
#include <vector>
using namespace std;
using I=int64_t;
constexpr int Q=7,R=12;
struct Data {
 array<I,Q+1> near{};
 array<array<I,R+1>,Q+1> lowT{},highT{},lowF{},highF{};
 I maxedge=0,samples=0;
};
I C[30][30];
int main(int argc,char**argv){
 int r=argc>1?atoi(argv[1]):10,q=argc>2?atoi(argv[2]):7;
 assert(1<=q&&q<=Q&&q<r&&r<=R);
 for(int n=0;n<30;n++){C[n][0]=1;for(int k=1;k<=n;k++)C[n][k]=(n?C[n-1][k-1]+C[n-1][k]:0);}
 map<array<I,Q+1>,Data> out;array<I,Q+1> posets{},realisations{};
 for(int n=0;n<=q;n++){
  vector<pair<int,int>> pairs;for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)pairs.emplace_back(i,j);
  for(uint32_t code=0;code<(1u<<pairs.size());code++){
   unsigned up[Q]={},cov[Q]={};for(int i=0;i<n;i++)up[i]=1u<<i;
   for(int i=0;i<(int)pairs.size();i++)if(code>>i&1u)up[pairs[i].first]|=1u<<pairs[i].second;
   bool ok=true;for(int i=0;i<n&&ok;i++)for(int j=i+1;j<n;j++)if((up[i]>>j&1u)&&(up[j]&~up[i])){ok=false;break;}
   if(!ok)continue;posets[n]++;
   int covers=0;for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)if(up[i]>>j&1u){bool cover=true;for(int k=i+1;k<j;k++)if((up[i]>>k&1u)&&(up[k]>>j&1u)){cover=false;break;}if(cover){cov[i]|=1u<<j;covers++;}}
   int weights[Q]={};
   function<void(int,int)> rec=[&](int i,int active){
    if(i<n){for(int w=1;w<=q-active-(n-i-1);w++){weights[i]=w;rec(i+1,active+w);}return;}
    realisations[n]++; unsigned blocks[Q]={},closure[Q]={};int loc=0,extra=q-active+covers;
    for(int k=0;k<n;k++){blocks[k]=((1u<<weights[k])-1)<<loc;loc+=weights[k];if(weights[k]>1)extra+=weights[k];}
    for(int k=0;k<n;k++){unsigned b=0;for(int j=0;j<n;j++)if(up[k]>>j&1u)b|=blocks[j];for(int j=0;j<active;j++)if(blocks[k]>>j&1u)closure[j]=b;}
    array<I,Q+1> g{},edge{};Data data;unsigned U[1<<Q]={};bool f[1<<Q]={};
    I histlo[Q+1][R+1]={},histhi[Q+1][R+1]={};unsigned activeMask=(1u<<active)-1;
    for(unsigned S=0;S<(1u<<q);S++){
      int s=__builtin_popcount(S);bool allActive=!(S&~activeMask);
      if(allActive){if(S){unsigned b=S&-S;U[S]=U[S^b]|closure[__builtin_ctz(b)];}f[S]=(U[S]==S);g[s]+=f[S];}
      int lo=allActive?r-__builtin_popcount(U[S]):0;
      unsigned full=0,partial=0,empty=0;for(int k=0;k<n;k++){unsigned b=S&blocks[k];if(b==blocks[k])full|=1u<<k;else if(b)partial|=1u<<k;else empty|=1u<<k;}
      unsigned forced=partial;for(int k=0;k<n;k++)if(full>>k&1u)forced|=cov[k]&empty;
      int hi=r-s-__builtin_popcount(forced)-(!allActive);
      assert(0<=lo&&lo<=hi&&hi<=r-s);if(allActive)assert(f[S]==(hi==r-s));
      histlo[s][lo]++;histhi[s][hi]++;
    }
    for(unsigned S=0;S<(1u<<active);S++)if(f[S]){int s=__builtin_popcount(S);for(int j=0;j<active;j++)if(!(S>>j&1u)&&f[S|(1u<<j)])edge[s]++;}
    for(int s=0;s<q;s++){data.near[s]=(s+1)*g[s+1]-edge[s];assert(data.near[s]>=0);}
    for(int s=1;s<=q;s++)for(int j=1;j<=r-s;j++)for(int k=0;k<=r-s;k++){
      if(k>=j){data.lowT[s][j]+=histlo[s][k];data.highT[s][j]+=histhi[s][k];}
      data.lowF[s][j]+=histlo[s][k]*C[k][j];data.highF[s][j]+=histhi[s][k]*C[k][j];
    }
    data.maxedge=I(r)*q-q-extra;data.samples=1;assert(data.maxedge>=data.lowF[1][1]);
    auto it=out.find(g);if(it==out.end())out.emplace(g,data);else{Data &a=it->second;a.maxedge=max(a.maxedge,data.maxedge);a.samples++;for(int s=0;s<=q;s++){a.near[s]=min(a.near[s],data.near[s]);for(int j=1;j<=r-s;j++){
     a.lowT[s][j]=min(a.lowT[s][j],data.lowT[s][j]);a.highT[s][j]=max(a.highT[s][j],data.highT[s][j]);
     a.lowF[s][j]=min(a.lowF[s][j],data.lowF[s][j]);a.highF[s][j]=max(a.highF[s][j],data.highF[s][j]);
    }}}
   };rec(0,0);
  }
 }
 cerr<<"NATURAL POSETS";for(int i=0;i<=q;i++)cerr<<' '<<posets[i];cerr<<"\nWEIGHTED";for(int i=0;i<=q;i++)cerr<<' '<<realisations[i];cerr<<"\nSIGNATURES "<<out.size()<<"\n";
 for(auto const&[g,a]:out){for(int s=0;s<=q;s++)cout<<g[s]<<' ';cout<<a.maxedge<<' '<<a.samples;for(int s=0;s<q;s++)cout<<' '<<a.near[s];for(int s=1;s<=q;s++)for(int j=1;j<=r-s;j++)cout<<' '<<a.lowT[s][j]<<' '<<a.highT[s][j]<<' '<<a.lowF[s][j]<<' '<<a.highF[s][j];cout<<'\n';}
}
