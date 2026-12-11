// Exact clique search with monotone active-view closure constraints, one fixed sage.
// Mode pure: no extra fully active-covered seat. Mode zero: every extra is
// 3-colorable in the active conflict graph (merge pure extremes), 4 in full.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <map>
#include <numeric>
#include <string>
#include <tuple>
#include <vector>
using namespace std; using B=__uint128_t;
const B ALL=(B(1)<<120)-1;
B bit(int i){return B(1)<<i;}
int first(B x){assert(x);uint64_t l=x;return l?__builtin_ctzll(l):64+__builtin_ctzll(uint64_t(x>>64));}
int count(B x){return __builtin_popcountll(uint64_t(x))+__builtin_popcountll(uint64_t(x>>64));}
vector<array<int,5>> P;int V[120][5];int ID[100],C[120];B S[100],adj[120],actadj[120],chosen=0,extras=0;int ec[100];vector<int> sol;uint64_t nodes=0,reject=0,bound=0,colorfail=0;int K;bool puremode,dsatur;
void init(){array<int,5>p={0,1,2,3,4};map<array<int,3>,int> ids;do{P.push_back(p);}while(next_permutation(p.begin(),p.end()));for(int s=0;s<120;s++)for(int j=0;j<5;j++){auto p=P[s];array<int,3>v={j?p[j-1]:-1,p[j],j<4?p[j+1]:-1};auto [it,b]=ids.emplace(v,ids.size());int i=it->second;V[s][j]=i;ID[i]=p[j];S[i]|=bit(s);}assert(ids.size()==100);for(int s=0;s<120;s++){B c=0,a=0;for(int v:V[s]){c|=S[v];if(ID[v])a|=S[v];}adj[s]=ALL&~c;actadj[s]=a&~bit(s);}}
bool chrom(B U,int k,B* G,int used=0,B* cs=nullptr){B local[5]={};if(!cs)cs=local;if(!U)return true;int v=-1,bs=-1,bd=-1;unsigned mask=0;for(B T=U;T;T&=T-1){int u=first(T);unsigned m=0;for(int j=0;j<used;j++)if(G[u]&cs[j])m|=1u<<j;int sat=__builtin_popcount(m),deg=count(G[u]&U);if(sat>bs||(sat==bs&&deg>bd)){v=u;bs=sat;bd=deg;mask=m;}}if(bs==k)return false;B b=bit(v);U^=b;for(int j=0;j<min(used+1,k);j++)if(!(mask>>j&1)){cs[j]|=b;if(chrom(U,k,G,max(used,j+1),cs)){cs[j]^=b;return true;}cs[j]^=b;}return false;}
B fullconf[120];
bool add(int s){chosen|=bit(s);sol.push_back(s);bool ok=true;for(int v:V[s])if(ID[v])for(B U=S[v];U;U&=U-1){int t=first(U);if(++C[t]==4&&!(chosen&bit(t))){extras|=bit(t);if(puremode)ok=false;for(int w:V[t])if(++ec[w]>(ID[w]?3:4))ok=false;}}if(ok&&!puremode&&dsatur){if(!chrom(extras,3,actadj)||!chrom(extras,4,fullconf)){ok=false;colorfail++;}}return ok;}
void pop(int s){for(int v:V[s])if(ID[v])for(B U=S[v];U;U&=U-1){int t=first(U);if(C[t]--==4&&!(chosen&bit(t))){assert(extras&bit(t));extras^=bit(t);for(int w:V[t])--ec[w];}}assert(sol.back()==s);sol.pop_back();chosen^=bit(s);}
bool dfs(B U){nodes++;int need=K-sol.size();if(!need)return true;if(count(U)<need){bound++;return false;}
 // Greedy proper coloring of compatibility graph bounds clique size.
 int ord[120],col[120],n=0,c=0;B T=U;while(T){c++;B R=T;while(R){int v=first(R);B b=bit(v);ord[n]=v;col[n++]=c;T^=b;R&=~(adj[v]|b);}}
 for(int i=n-1;i>=0;i--){if(col[i]<need){bound++;return false;}int v=ord[i];B b=bit(v);assert(U&b);bool ok=add(v);if(ok&&dfs(U&adj[v]))return true;if(!ok)reject++;pop(v);U^=b;}
 return false;
}
int main(int argc,char**argv){assert(argc>=3);K=atoi(argv[1]);puremode=string(argv[2])=="pure";dsatur=argc>3&&string(argv[3])=="dsatur";init();for(int i=0;i<120;i++)fullconf[i]=ALL&~(adj[i]|bit(i));for(int j=0;j<=2;j++){array<int,5> a;int k=1;for(int i=0;i<5;i++)a[i]=i==j?0:k++;int s=find(P.begin(),P.end(),a)-P.begin();assert(s<120);uint64_t old=nodes;assert(add(s));if(dfs(adj[s])){cout<<"SAT "<<K<<" anchor "<<j<<" nodes "<<nodes<<" seats";for(int t:sol)cout<<" "<<t;cout<<endl;return 0;}pop(s);cout<<"anchor "<<j<<" closed nodes "<<nodes-old<<" cumulative "<<nodes<<" reject "<<reject<<" bound "<<bound<<" colorfail "<<colorfail<<endl;}cout<<"UNSAT "<<K<<" nodes "<<nodes<<" reject "<<reject<<" bound "<<bound<<" colorfail "<<colorfail<<endl;}
