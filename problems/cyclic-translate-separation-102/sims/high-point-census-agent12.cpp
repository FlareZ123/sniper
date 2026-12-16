// Exact prescribed high-point census for 19 cyclic translates, Agent12.
#include <array>
#include <vector>
#include <algorithm>
#include <iostream>
#include <cstdint>
#include <chrono>
#include <cstdlib>
using namespace std;
constexpr int N=102,V=204,K=19;
struct B{uint64_t w[4]={};void set(int p){w[p>>6]|=1ULL<<(p&63);}void reset(int p){w[p>>6]&=~(1ULL<<(p&63));}bool any()const{return w[0]||w[1]||w[2]||w[3];}int count()const{return __builtin_popcountll(w[0])+__builtin_popcountll(w[1])+__builtin_popcountll(w[2])+__builtin_popcountll(w[3]);}B operator&(const B&b)const{return {{w[0]&b.w[0],w[1]&b.w[1],w[2]&b.w[2],w[3]&b.w[3]}};}B operator|(const B&b)const{return {{w[0]|b.w[0],w[1]|b.w[1],w[2]|b.w[2],w[3]|b.w[3]}};}B operator-(const B&b)const{return {{w[0]&~b.w[0],w[1]&~b.w[1],w[2]&~b.w[2],w[3]&~b.w[3]}};}bool test(int p)const{return w[p>>6]>>(p&63)&1;}int pop(){for(int j=0;j<4;j++)if(w[j]){int k=__builtin_ctzll(w[j]);w[j]&=w[j]-1;return 64*j+k;}return -1;}};
B covers[N], compat[V], all;int lim[N];bool high[N];array<int,10> sets[V];int weight[N],chosen[K],zero;uint64_t nodes=0;uint64_t cap=0;int maxDepth=0;bool capped=false;int part=0,parts=1;int rootbranches=0;
void init(){int A[]={0,1,4,43,54,71,74,85,98,100},B0[]={0,2,10,22,34,40,47,55,66,89};for(int v=0;v<V;v++){all.set(v);int j=0;for(int x:(v<N?A:B0)){int a=(x+v%N)%N;sets[v][j++]=a;covers[a].set(v);}}for(int i=0;i<V;i++)for(int j=i+1;j<V;j++){int n=0;for(int x:sets[i])if(!high[x])n+=covers[x].test(j);if(n<=1){compat[i].set(j);compat[j].set(i);}}}
B insert(int v,B a){a=a&compat[v];for(int x:sets[v])if(++weight[x]==lim[x])a=a-covers[x];return a;}
void undo(int v){for(int x:sets[v])--weight[x];}
bool dfs(B a,int k,int z){if(cap && nodes>=cap){capped=true;return false;}nodes++;maxDepth=max(maxDepth,k);if(a.count()<K-k)return false;
 // Remove candidates that would necessarily have two singleton points.
 bool again=true;while(again){again=false;B q=a;while(q.any()){int v=q.pop(),bad=0;for(int x:sets[v])if(!high[x]&&weight[x]==0){B options=covers[x]&a&compat[v];if(!options.any()&&++bad>1)break;}if(bad>1){a.reset(v);again=true;}}if(a.count()<K-k)return false;}
 B opts[N];B branch;int best=205;int forced=0, uncovered=0;int branchzero=-1;
 for(int x=0;x<N;x++){opts[x]=covers[x]&a;if(x==z)continue;if(high[x]){int deficit=lim[x]-weight[x];if(deficit>0){uncovered+=deficit;int n=opts[x].count();if(n<deficit)return false;if(n<best){best=n;branch=opts[x];branchzero=-1;}}continue;}if(weight[x]==0){uncovered++;int n=opts[x].count()+(z==-2);if(!n)return false;if(n<best){best=n;branch=opts[x];branchzero=(z==-2?x:-1);}}}
 // Every pair of current singleton points in a selected set requires another cover.
 for(int j=0;j<k;j++){int v=chosen[j],sing[10],cnt=0,perm=0;for(int x:sets[v])if(!high[x]&&weight[x]==1){sing[cnt++]=x;if(!opts[x].any())perm++;}if(perm>1)return false;forced+=max(0,cnt-1);for(int i=0;i<cnt;i++)for(int j=i+1;j<cnt;j++){B q=opts[sing[i]]|opts[sing[j]];int n=q.count();if(!n)return false;if(n<best){best=n;branch=q;branchzero=-1;}}}
 // At a full family check the low-point conditions and distinct equal-weight high signatures.
 if(k==K){if(uncovered>(z==-2?1:0)||forced)return false;for(int x=0;x<N;x++)if(high[x]&&weight[x]!=lim[x])return false;for(int x=0;x<N;x++)if(high[x])for(int y=x+1;y<N;y++)if(high[y]&&lim[x]==lim[y]){bool diff=false;for(int j=0;j<k;j++)if(covers[x].test(chosen[j])!=covers[y].test(chosen[j]))diff=true;if(!diff)return false;}cerr<<"FOUND";for(int j=0;j<k;j++)cerr<<" "<<chosen[j];cerr<<"\n";return true;}
 if(best==205){branch=a;best=a.count();branchzero=-1;}if(branchzero>=0){if(dfs(a-covers[branchzero],k,branchzero))return true;if(capped)return false;}if(!branch.any())return false;
 // Branch on smallest outstanding requirement, excluding earlier alternatives in later siblings.
 vector<pair<int,int>> order;while(branch.any()){int v=branch.pop();int g=0;for(int x:sets[v])g+=(weight[x]==0?2:1);order.push_back({-g,v});}sort(order.begin(),order.end());
 for(auto [g,v]:order){a.reset(v);if(k==0&&parts>1&&(rootbranches++%parts)!=part)continue;chosen[k]=v;B b=insert(v,a);if(dfs(b,k+1,z))return true;undo(v);if(capped)return false;}return false;}
int main(int argc,char**argv){zero=argc>1?atoi(argv[1]):-1;cap=argc>2?strtoull(argv[2],nullptr,10):0;fill(lim,lim+N,2);int H=0;for(int j=3;j<argc;j++){int x,m;if(sscanf(argv[j],"%d:%d",&x,&m)!=2||x<0||x>=N||m<3||x==zero||high[x])return 2;high[x]=true;lim[x]=m;H++;}init();bool found=false;if(zero>=0)found=dfs(all-covers[zero],0,zero);else if(H)found=dfs(all,0,zero);else{for(int v:{0,102}){chosen[0]=v;B b=insert(v,all);found=dfs(b,1,zero);undo(v);if(found||capped)break;}}
 cerr<<"RESULT "<<(found?"SAT":capped?"CAPPED":"UNSAT")<<" zero="<<zero<<" nodes="<<nodes<<" maxDepth="<<maxDepth<<" part="<<part<<"/"<<parts<<"\n";}
