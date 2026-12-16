// Exact two-branch IRDCS cover search. No pruning by time or heuristic failure.
// Usage: pair N M [require_2_in_first_and_3_in_second]
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <tuple>
#include <vector>
using namespace std;
using U=uint64_t; using P=__uint128_t;
const int W=40;
struct Row{int br,m,r;P pts;int sz;};
struct Bits{array<U,W> a{};void set(int i){a[i>>6]|=1ull<<(i&63);}};
int N,M,T,K; vector<Row> R;vector<Bits> col,mod,conf;vector<int> sol;uint64_t nodes=0;
Bits operator&(const Bits&a,const Bits&b){Bits c;for(int i=0;i<K;i++)c.a[i]=a.a[i]&b.a[i];return c;}
Bits minusb(const Bits&a,const Bits&b){Bits c;for(int i=0;i<K;i++)c.a[i]=a.a[i]&~b.a[i];return c;}
int cntand(const Bits&a,const Bits&b,int best){int s=0;for(int i=0;i<K;i++){s+=__builtin_popcountll(a.a[i]&b.a[i]);if(s>=best)return s;}return s;}
bool dfs(P rem,const Bits& av){
 if(!rem)return true;
 ++nodes;int best=1000000,pi=-1;
 for(int p=0;p<T;p++)if((rem>>p)&1){int s=cntand(av,col[p],best);if(s<best){best=s;pi=p;if(!s)return false;if(s==1)break;}}
 auto bs=av&col[pi];
 for(int w=0;w<K;w++){U v=bs.a[w];while(v){int i=64*w+__builtin_ctzll(v);v&=v-1;sol.push_back(i);if(dfs(rem&~R[i].pts,minusb(av,conf[i])))return true;sol.pop_back();}}
 return false;
}
int main(int argc,char**argv){
 assert(argc==3||argc==4);N=stoi(argv[1]);M=stoi(argv[2]);T=N+M;assert(N>=1&&M>=1&&T<=128);bool req=argc==4;
 for(int b=0;b<2;b++){int n=b?M:N,base=b?N:0;for(int m=2;m<n;m++)for(int r=1;r<=min(m,n-m);r++){
  if(req&&((b==1&&m==2)||(b==0&&m==3)))continue;
  P s=0;int sz=0;for(int j=r;j<=n;j+=m){s|=P(1)<<(base+j-1);sz++;}R.push_back({b,m,r,s,sz});}}
 sort(R.begin(),R.end(),[](auto a,auto b){return tie(a.sz,a.m,a.br,a.r)>tie(b.sz,b.m,b.br,b.r);});K=(R.size()+63)/64;assert(K<=W);col.resize(T);mod.resize(max(N,M));conf.resize(R.size());Bits av;
 for(int i=0;i<(int)R.size();i++){av.set(i);auto r=R[i];mod[r.m].set(i);for(int p=0;p<T;p++)if((r.pts>>p)&1)col[p].set(i);}
 for(int i=0;i<(int)R.size();i++){auto r=R[i];conf[i]=mod[r.m];for(int p=0;p<T;p++)if((r.pts>>p)&1)for(int w=0;w<K;w++)conf[i].a[w]|=col[p].a[w];}
 P full=T==128?~P(0):((P(1)<<T)-1);bool ok=false;
 if(req){for(int i=0;i<(int)R.size()&&!ok;i++)if(R[i].br==0&&R[i].m==2)for(int j=0;j<(int)R.size()&&!ok;j++)if(R[j].br==1&&R[j].m==3){sol={i,j};ok=dfs(full&~R[i].pts&~R[j].pts,minusb(minusb(av,conf[i]),conf[j]));}}
 else ok=dfs(full,av);
 cout<<(ok?"SAT":"UNSAT")<<" "<<nodes<<"\n";
 if(ok){for(int i:sol){auto r=R[i];cout<<r.br<<","<<r.m<<","<<r.r<<" ";}cout<<"\n";}
}
