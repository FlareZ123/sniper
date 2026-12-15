#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <unordered_map>
#include <vector>
#include <omp.h>
using U=uint64_t;
using W=__uint128_t;
using namespace std;
string dec(W x){string s;do{s.push_back('0'+x%10);x/=10;}while(x);reverse(s.begin(),s.end());return s;}
int pc(U x){return __builtin_popcountll(x);} int ct(U x){return __builtin_ctzll(x);} int f(U x){return x?63-__builtin_clzll(x):0;}
bool gap(U s,int x){return x<64&&((s>>x)&1);}
int mult(U s){return ct((~s)&~1ull);}
vector<U> children(U s){int F=f(s),m=mult(s);vector<U> out;for(int x=F+1;x<=F+m;x++){bool gen=true;for(int i=m;i*2<=x;i++)if(!gap(s,i)&&!gap(s,x-i)){gen=false;break;}if(gen){assert(x<64 && x<=2*pc(s)+1);out.push_back(s|(1ull<<x));}}return out;}
// Count independent sets of the comparability graph of the gap poset.
// This equals the number of antichains, hence normalized ideals.
struct IC{
 array<U,64> nb{};unordered_map<U,U> memo;
 U rec(U M){if(!M)return 1;auto it=memo.find(M);if(it!=memo.end())return it->second;
  U rest=M;int maxd=0,v=0;while(rest){int i=ct(rest);rest&=rest-1;int d=pc(nb[i]&M);if(d>maxd){maxd=d;v=i;}}
  if(maxd==1)return 1ull<<pc(M);
  // factor connected components, in particular isolated vertices
  U comp=1ull<<v,front=comp;while(front){int i=ct(front);front&=front-1;U add=nb[i]&M&~comp;comp|=add;front|=add;}
  U ans;if(comp!=M)ans=rec(comp)*rec(M&~comp);else ans=rec(M&~(1ull<<v))+rec(M&~nb[v]);
  memo.emplace(M,ans);return ans;
 }
 U count(U s){vector<int> g;U t=s;while(t){g.push_back(ct(t));t&=t-1;}int n=g.size();for(int i=0;i<n;i++)nb[i]=1ull<<i;for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)if(!gap(s,g[j]-g[i])){nb[i]|=1ull<<j;nb[j]|=1ull<<i;}memo.clear();return rec((1ull<<n)-1);}
};
// independent direct subset check of ideal property (used for all semigroups g<=10).
U direct(U s){vector<int> g;U t=s;while(t){g.push_back(ct(t));t&=t-1;}U ans=0;int n=g.size();vector<U> req(n);for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)if(!gap(s,g[j]-g[i]))req[i]|=1ull<<j;for(U M=0;M<(1ull<<n);M++){bool ok=true;U R=M;while(R){int i=ct(R);R&=R-1;if((req[i]&M)!=req[i]){ok=false;break;}}ans+=ok;}return ans;}
int main(int argc,char**argv){
 int N=argc>1?atoi(argv[1]):30;assert(0<=N && N<=30);
 vector<U> level={0};W prev=0;
 for(int h=0;h<=N;h++){
  W total=0;int nt=omp_get_max_threads();vector<vector<U>> parts(nt);
  #pragma omp parallel reduction(+:total)
  {
   IC ic;auto &next=parts[omp_get_thread_num()];
   #pragma omp for schedule(dynamic,256)
   for(size_t j=0;j<level.size();j++){
    U s=level[j];assert(pc(s)==h);U w=ic.count(s);if(h<=10)assert(w==direct(s));total+=w;
    if(h<N){auto ch=children(s);next.insert(next.end(),ch.begin(),ch.end());}
   }
  }
  assert(h==0||total>prev);
  cout<<h<<","<<level.size()<<","<<dec(total)<<","<<(h==0?"-":dec(total-prev))<<endl;
  prev=total;size_t nn=0;for(auto &p:parts)nn+=p.size();level.clear();level.reserve(nn);
  for(auto &p:parts)level.insert(level.end(),p.begin(),p.end());
 }
}
