#include "golden_joint_capacity_agent93.hpp"
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <map>
#include <numeric>
#include <unordered_set>
#include <utility>
#include <vector>
using namespace std; using U=__uint128_t;
constexpr int Q=7;
int pc(U x){return __builtin_popcountll((uint64_t)x)+__builtin_popcountll((uint64_t)(x>>64));}
int pop(int x){return __builtin_popcount((unsigned)x);}
struct Cut{U mask;vector<U> del;int deficit;};
int R,W,HIGH,NEED,GMAX, A, m, caplarge; U allowed, diag, largeEdges; vector<Cut> cuts; vector<int> blocks,rel; int T,Z; vector<U> rowMask,colMask;
long long types=0,options=0,solves=0,nodes=0,strict=0;
using Sig=array<int,8>; struct V{int base=-1,pair=-1,joint=-1;};map<Sig,V> res;
using ShapeKey=pair<Sig,pair<int,int>>; map<ShapeKey,V> shaped;
U bit(int i,int j){return U(1)<<(i*R+j);}
// All necessary reachability and large-component connectivity tests are monotone under edge deletion.
bool structural(U live){
 if(pc(live&largeEdges)<caplarge)return false;
 int reach[11]={},und[11]={};for(int i=0;i<R;i++)reach[i]=und[i]=1<<i;
 for(int i=0;i<Q;i++)for(int j=0;j<R;j++)if(live&bit(i,j)){reach[i]|=1<<j;und[i]|=1<<j;und[j]|=1<<i;}
 for(int k=0;k<R;k++)for(int i=0;i<R;i++)if(reach[i]>>k&1)reach[i]|=reach[k];
 for(int i=0;i<A;i++){int target=0;for(int j=0;j<A;j++)if(blocks[i]==blocks[j]||(rel[blocks[i]]>>blocks[j]&1))target|=1<<j;if(reach[i]!=target)return false;}
 int unmatch=((1<<R)-1)^((1<<Q)-1);for(int i=A;i<Q;i++)if(!(reach[i]&unmatch))return false;
 for(int k=0;k<R;k++)for(int i=0;i<R;i++)if(und[i]>>k&1)und[i]|=und[k];
 int component=T|(Z<<Q);if(und[__builtin_ctz((unsigned)T)]!=component)return false;
 return true;
}
void evalshape(const Sig&sig,const vector<int>&switches,U full){
 int bs=pop(T),zs=pop(Z);caplarge=2*bs+zs-1+(R==10?19:14); // vertices = 2b+z; cycle rank = |E|-|V|+1
 allowed=largeEdges=0;for(int i=0;i<Q;i++)for(int j=0;j<R;j++){bool x=T>>i&1,y=j<Q?(T>>j&1):(Z>>(j-Q)&1);if(x==y&&(full&bit(i,j))){allowed|=bit(i,j);if(x)largeEdges|=bit(i,j);}}
 m=pc(allowed);if(m<NEED||!structural(allowed))return;options++;
 cuts.clear();for(int t:switches){U mask=0;for(int i=0;i<Q;i++)if(!(t>>i&1))for(int j=0;j<Q;j++)if(t>>j&1)mask|=bit(i,j);mask&=allowed;if(!mask)continue;vector<U> del;for(int c=0;c<(1<<Q);c++)if(pop(c)==W){U keep=0;for(int i=0;i<Q;i++)if(!(t>>i&1))for(int j=0;j<Q;j++)if(t>>j&1&&((c>>i&1)||(c>>j&1)))keep|=bit(i,j);del.push_back(mask&~keep);}sort(del.begin(),del.end());del.erase(unique(del.begin(),del.end()),del.end());int d=100;for(U x:del)d=min(d,pc(x));if(d)cuts.push_back({mask,move(del),d});}
 int lb=0;for(int i=0;i<(int)cuts.size();i++){auto &c=cuts[i];lb=max(lb,c.deficit);for(int j=0;j<i;j++){auto &d=cuts[j];lb=max(lb,c.deficit+d.deficit-min({c.deficit,d.deficit,pc(c.mask&d.mask)}));}}
 // Independent exact minimum deletions for required high-degree rows/column. Lower bound only, so may be combined with cuts by max.
 int degLB=100;for(int s=0;s<(1<<Q);s++)if(pop(s)==HIGH)for(int j=0;j<R;j++){int sum=0,overlap=0;for(int i=0;i<Q;i++)if(s>>i&1){int d=max(0,pc(allowed&rowMask[i])-(R-6));sum+=d;if(d&&i!=j&&(allowed&bit(i,j)))overlap++;}int d=max(0,pc(allowed&colMask[j])-3);degLB=min(degLB,sum+d-min(d,overlap));}lb=max(lb,degLB);
 int pair=m-lb;auto &v=shaped[{sig,{bs+zs,bs}}];v.base=max(v.base,m);v.pair=max(v.pair,pair);if(pair<NEED||pair<=v.joint)return;
 array<unsigned,7> adj{},expect{};for(int i=0;i<Q;i++)for(int j=0;j<R;j++)if(allowed&bit(i,j))adj[i]|=1u<<j;
 for(int i=0;i<A;i++)for(int j=0;j<A;j++)if(blocks[i]==blocks[j]||(rel[blocks[i]]>>blocks[j]&1))expect[i]|=1u<<j;
 vector<unsigned> sw(switches.begin(),switches.end());joint93::Solver solver(R,W,HIGH,A,T,T|(Z<<Q),caplarge,0,NEED,pair,adj,expect,sw,{});
 int ans=solver.solve();solves++;nodes+=solver.nodes;if(ans<pair)strict++;v.joint=max(v.joint,ans);
}
void eval(const vector<int>& p,const vector<int>& w){int n=p.size();A=accumulate(w.begin(),w.end(),0);blocks.clear();rel=p;for(int i=0;i<n;i++)for(int j=0;j<w[i];j++)blocks.push_back(i);Sig sig{};vector<int> switches;for(int s=0;s<(1<<n);s++){bool ok=1;for(int i=0;i<n;i++)if((s>>i&1)&&(p[i]&~s))ok=0;if(!ok)continue;int t=0;for(int i=0;i<A;i++)if(s>>blocks[i]&1)t|=1<<i;sig[pop(t)]++;switches.push_back(t);}if(accumulate(sig.begin(),sig.end(),0)-1>GMAX)return;U full=0;for(int i=0;i<Q;i++)for(int j=0;j<R;j++)if(i>=A||(j<A&&((p[blocks[i]]>>blocks[j]&1)||blocks[i]==blocks[j])))full|=bit(i,j);if(pc(full)<NEED)return;types++;
 // A weak active component cannot be split. For inactive matched indices and unmatched K indices, canonical initial segments suffice by relabeling.
 vector<int> weak(n);for(int i=0;i<n;i++){weak[i]=1<<i;for(int j=0;j<n;j++)if((p[i]>>j&1)||(p[j]>>i&1))weak[i]|=1<<j;}for(int k=0;k<n;k++)for(int i=0;i<n;i++)if(weak[i]>>k&1)weak[i]|=weak[k];
 int Ucnt=R-Q;for(int s=0;s<(1<<n);s++){bool ok=1;for(int i=0;i<n;i++)if((s>>i&1)&&(weak[i]&~s))ok=0;if(!ok)continue;int t0=0;for(int i=0;i<A;i++)if(s>>blocks[i]&1)t0|=1<<i;
 for(int I=0;I<=Q-A;I++)for(int z=0;z<=Ucnt;z++){if((I==0)!=(z==0))continue;if(I<Q-A&&z==Ucnt)continue;if(z==0&&(s==0||weak[__builtin_ctz((unsigned)s)]!=s))continue;int b=pop(t0)+I,a=b+z;if(b<6||(R==10&&b==6&&a<8))continue;T=t0|(((1<<I)-1)<<A);Z=(1<<z)-1;evalshape(sig,switches,full);}}
}
void weights(vector<int>&p,vector<int>&w,int sum){if(w.size()==p.size()){eval(p,w);return;}for(int x=1;x+sum+(int)p.size()-(int)w.size()-1<=Q;x++){w.push_back(x);weights(p,w,sum+x);w.pop_back();}}
int main(int argc,char**argv){if(argc!=4)return 2;R=atoi(argv[1]);W=atoi(argv[2]);HIGH=atoi(argv[3]);if((R!=10&&R!=11)||W<1||W>3||HIGH<1||HIGH>2)return 2;NEED=R==10?35:31;GMAX=R==10?13:17;rowMask.assign(Q,0);colMask.assign(R,0);diag=0;for(int i=0;i<Q;i++)for(int j=0;j<R;j++){rowMask[i]|=bit(i,j);colMask[j]|=bit(i,j);if(i==j)diag|=bit(i,j);}
 for(int n=0;n<=Q;n++){vector<pair<int,int>> pairs;for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)pairs.push_back({i,j});for(int mask=0;mask<(1<<(int)pairs.size());mask++){vector<int> p(n,0);for(int k=0;k<(int)pairs.size();k++)if(mask>>k&1){auto [i,j]=pairs[k];p[i]|=1<<j;}bool tr=1;for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)if((p[i]>>j&1)&&(p[j]&~p[i]))tr=0;if(!tr)continue;vector<int>w;weights(p,w,0);}}
 for(auto [key,v]:shaped){auto &a=res[key.first];a.base=max(a.base,v.base);a.pair=max(a.pair,v.pair);a.joint=max(a.joint,v.joint);}
 int improved=0,excluded=0,eligible=0;for(auto [s,v]:res){if(v.pair>=NEED){eligible++;if(v.joint<v.pair)improved++;if(v.joint<NEED)excluded++;}}for(auto [key,v]:shaped){for(int x:key.first)cout<<x<<',';cout<<" "<<key.second.first<<" "<<key.second.second<<" "<<v.base<<" "<<v.pair<<" "<<v.joint<<"\n";}
 cerr<<"r="<<R<<" w="<<W<<" h="<<HIGH<<" types="<<types<<" shapes="<<options<<" signatures="<<res.size()<<" pairEligible="<<eligible<<" solves="<<solves<<" strict="<<strict<<" improved="<<improved<<" excluded="<<excluded<<" nodes="<<nodes<<"\n";
}
