#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <vector>
using namespace std;
using U=uint32_t;
struct Result {int z,uz,zir,ZIR; bool maximalPair;};
Result check(const vector<U>& adj, int core){
 int n=adj.size(); U full=(1u<<n)-1,C=(1u<<core)-1; vector<U> cl(full+1); vector<char> irr(full+1);
 for(U S=0;S<=full;S++){
  U cur=S;
  while(1){U old=cur;for(U b=cur;b;b&=b-1){int v=__builtin_ctz(b); U w=adj[v]&~cur;if(w && !(w&(w-1)))cur|=w;}if(old==cur)break;}
  cl[S]=cur;
 }
 int z=n+1,uz=-1,zir=n+1,ZIR=-1; bool mp=false;
 for(U S=0;S<=full;S++){
  bool ok=true; for(U b=S;b;b&=b-1){U bit=b&-b;if(cl[S^bit]&bit){ok=false;break;}}
  irr[S]=ok;if(!ok)continue;int k=__builtin_popcount(S);ZIR=max(ZIR,k);if(cl[S]==full){z=min(z,k);uz=max(uz,k);}
 }
 for(U S=0;S<=full;S++)if(irr[S]){bool maximal=true;for(U b=full^S;b;b&=b-1)if(irr[S|(b&-b)]){maximal=false;break;}if(maximal){int k=__builtin_popcount(S);zir=min(zir,k);if(k==2 && (S&~C)==0 && cl[S]==C)mp=true;}}
 return {z,uz,zir,ZIR,mp};
}
int main(){
 long total=0,wf=0,eligible=0,gap1=0,gap2=0,noPairWf=0;map<array<int,4>,int> counts; map<int,long> corecounts;
 // path vertices 0..p-1, d=p, two d-leaves p+1,p+2; if e>=0, two e-leaves p+3,p+4.
 for(int two=0;two<=1;two++)for(int p=1;p<=(two?7:3);p++)for(int e=(two?0:-1);e<(two?p:0);e++){
  if(two && (e>3 || p-1-e>3))continue;
  for(U mask=1;mask<(1u<<p);mask++){
   int n=p+3+2*two;vector<U> adj(n);auto edge=[&](int i,int j){adj[i]|=1u<<j;adj[j]|=1u<<i;};
   for(int i=1;i<p;i++)edge(i-1,i);
   for(int i=0;i<p;i++)if(mask&(1u<<i))edge(i,p);
   edge(p,p+1);edge(p,p+2);if(two){edge(e,p+3);edge(e,p+4);}
   Result r=check(adj,p+1);total++;corecounts[p+1]++;
   if(r.z==r.uz){wf++;if(true){if(!r.maximalPair){noPairWf++;continue;}eligible++;counts[{r.zir,r.z,r.uz,r.ZIR}]++;if(r.ZIR==r.z+1)gap1++;if(r.ZIR>=r.z+2){gap2++;cerr<<"counterexample p="<<p<<" e="<<e<<" mask="<<mask<<" tuple="<<r.zir<<","<<r.z<<","<<r.uz<<","<<r.ZIR<<"\n";}}}
  }
 }
 cout<<"total="<<total<<" wf="<<wf<<" eligible="<<eligible<<" gap1="<<gap1<<" gap2="<<gap2<<" other_wf_pair="<<noPairWf<<"\n";for(auto [k,v]:corecounts)cout<<"core "<<k<<" "<<v<<"\n";for(auto [k,v]:counts)cout<<"tuple "<<k[0]<<","<<k[1]<<","<<k[2]<<","<<k[3]<<" "<<v<<"\n";return gap2?1:0;
}
