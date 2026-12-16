#include <algorithm>
#include <array>
#include <bitset>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <random>
#include <string>
#include <vector>
using namespace std;
constexpr int K=12, MAX=1<<(K+1);
int len[MAX],wt[MAX];
int res(int u,int v){if(len[u]>len[v])swap(u,v); int d=len[v]-len[u];return (v>>d)==u?((1<<d)|(v&((1<<d)-1))):0;}
struct Code{
 vector<int>C,Q;bitset<MAX> reach;
 bool add(int w){if(find(C.begin(),C.end(),w)!=C.end())return false; if(reach[w])return false;
   vector<int> more;
   auto push=[&](int t){if(t&&!reach[t]){reach[t]=true;more.push_back(t);}};
   auto fail=[&](){for(int t:more)reach[t]=false;return false;};
   for(int u:C)push(res(u,w));
   for(int t:Q)push(res(t,w));
   for(size_t j=0;j<more.size();++j){int t=more[j];if(t==1)return fail();for(int u:C)push(res(t,u));push(res(t,w));}
   C.push_back(w);Q.insert(Q.end(),more.begin(),more.end());return true;
 }
 int greedy(){long long W[K+1]={};for(int w:C)W[len[w]]+=wt[w];long long A[K+1]={1};for(int k=1;k<=K;++k){for(int i=k;i>=1;--i)A[i]+=A[i-1];auto n=W[k];for(int i=k;i>=0;--i){auto m=min(A[i],n/(1<<i));A[i]-=m;n-=m*(1<<i);}if(n)return k;}return 0;}
 long long mass(int maxk){long long ans=0;for(int w:C){long long m=wt[w];for(int k=len[w];k<maxk;++k)m*=3;ans+=m;}return ans;}
};
string str(int w){string s;for(int j=len[w]-1;j>=0;--j)s+=((w>>j)&1)?'a':'b';return s;}
int main(int argc,char**argv){for(int w=1;w<MAX;++w){len[w]=31-__builtin_clz(w);wt[w]=1<<(__builtin_popcount((unsigned)w)-1);}mt19937_64 rng(7421041);int rounds=argc>1?atoi(argv[1]):100000;int maxk=argc>2?atoi(argv[2]):8;
 vector<int>V;for(int w=2;w<(1<<(maxk+1));++w)V.push_back(w);long long ct=0,best=0;for(int r=0;r<rounds;++r){Code C;int m=1+r%4;C.add(1<<m);if(r%5==0)C.add(3);shuffle(V.begin(),V.end(),rng);int mode=(r/4)%8;
  if(mode==0||mode==1)stable_sort(V.begin(),V.end(),[&](int a,int b){return len[a]+(mode?__builtin_popcount((unsigned)a):0)<len[b]+(mode?__builtin_popcount((unsigned)b):0);});
  if(mode==2)stable_sort(V.begin(),V.end(),[&](int a,int b){return __builtin_popcount((unsigned)a)>__builtin_popcount((unsigned)b);});
  if(mode==3)stable_sort(V.begin(),V.end(),[&](int a,int b){return __builtin_popcount((unsigned)a)<__builtin_popcount((unsigned)b);});
  if(mode==4)stable_sort(V.begin(),V.end(),[&](int a,int b){return len[a]>len[b];});
  int cutoff=100+(rng()%V.size());
  for(int j=0;j<(int)V.size()&&j<cutoff;++j){int w=V[j];if(C.add(w)){ct++;int f=C.greedy();if(f){cout<<"FAIL round="<<r<<" depth="<<f<<" code=";for(int u:C.C)cout<<str(u)<<",";cout<<endl;return 0;}}}
  if(r%1000==0)cerr<<"round "<<r<<" additions "<<ct<<endl;
 }cout<<"NO FAIL additions "<<ct<<endl;
}
