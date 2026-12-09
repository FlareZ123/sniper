#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <unordered_set>
#include <vector>
using namespace std;
using Mask=uint32_t;
using Weight=uint64_t;
using State=vector<pair<Mask,Weight>>;
int n; Mask ALL; vector<array<Mask,2>> nexts; vector<Weight> cap,acc; vector<Mask> touched;
vector<int> pref,bestword; Weight best; uint64_t nodes=0,pruned=0,duplicates=0,leaves=0;
chrono::steady_clock::time_point start;
array<Mask,2>& nx(Mask H,int a){return nexts[uint64_t(H)*n+a];}
Weight binom(int n,int k){Weight b=1;for(int i=1;i<=k;i++)b=b*(n-i+1)/i;return b;}
void prep(){ALL=(Mask(1)<<n)-1;nexts.resize(uint64_t(ALL+1)*n);cap.resize(ALL+1);acc.resize(ALL+1);cap[0]=1;
 for(Mask H=1;H<=ALL;H++){
  for(int a=0;a<n;a++){
   auto &t=nx(H,a);Mask bit=Mask(1)<<a;
   if(H&bit)t={H^bit,UINT32_MAX};
   else{Mask lo=H&(bit-1),hi=H&~(bit-1);if(lo&&hi)t={H^(Mask(1)<<(31-__builtin_clz(lo))),H^(hi&-hi)};else if(lo)t={H^(Mask(1)<<(31-__builtin_clz(lo))),UINT32_MAX};else t={H^(hi&-hi),UINT32_MAX};}
   Weight q=cap[t[0]]+(t[1]!=UINT32_MAX?cap[t[1]]:0);cap[H]=max(cap[H],q);
  }
 }
}
void record(Weight t,int d,int p=-1){if(t<=best)return;best=t;bestword=pref;if(p>=0)bestword[d]=p;cerr<<"NEW n="<<n<<" best="<<best<<" nodes="<<nodes<<" word=";for(int i=0;i<n;i++)cerr<<bestword[i]+1<<",";cerr<<"\n";}
void dfs(const State &s,int d,Weight upper){++nodes;if(upper<=best){++pruned;return;}if((nodes&((1<<20)-1))==0){cerr<<"progress n="<<n<<" nodes="<<nodes<<" pruned="<<pruned<<" best="<<best<<" elapsed="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<"\n";}
 if(d==n-2){++leaves;Weight total=0;array<int64_t,32> diff{};for(auto [H,w]:s){total+=w;int l=__builtin_ctz(H),r=31-__builtin_clz(H);if(l+1<r){diff[l+1]+=w;diff[r]-=w;}}int64_t b=0;for(int a=0;a<n;a++){b+=diff[a];record(total+b,d,a);}return;}
 vector<pair<Weight,pair<int,State>>> choices;choices.reserve(n);
 for(int a=0;a<n;a++){
  if(d==0&&a>(n-1)/2)break;
  Weight bound=0;touched.clear();
  for(auto [H,w]:s){auto t=nx(H,a);for(auto h:t){if(h==UINT32_MAX)continue;if(!acc[h])touched.push_back(h);acc[h]+=w;bound+=w*cap[h];}}
  if(bound>best){sort(touched.begin(),touched.end());State t;t.reserve(touched.size());for(auto h:touched)t.push_back({h,acc[h]});bool dupe=false;for(auto &q:choices)if(q.first==bound&&q.second.second==t){dupe=true;break;}if(!dupe)choices.push_back({bound,{a,move(t)}});else ++duplicates;}
  else ++pruned;
  for(auto h:touched)acc[h]=0;
 }
 sort(choices.begin(),choices.end(),[](auto &a,auto &b){return a.first>b.first;});
 for(auto &q:choices){pref[d]=q.second.first;dfs(q.second.second,d+1,q.first);}
}
int main(int argc,char **argv){n=atoi(argv[1]);assert(n>=3&&n<=20);start=chrono::steady_clock::now();prep();pref.assign(n,0);bestword.assign(n,(n-1)/2);best=binom(n-1,(n-1)/2);Weight rootcap=cap[ALL];dfs(State{{ALL,1}},0,rootcap);cout<<"n="<<n<<" max="<<best<<" rootcap="<<rootcap<<" nodes="<<nodes<<" pruned="<<pruned<<" duplicates="<<duplicates<<" terminal="<<leaves<<" word=";for(int a:bestword)cout<<a+1<<",";cout<<" elapsed="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<"\n";}
