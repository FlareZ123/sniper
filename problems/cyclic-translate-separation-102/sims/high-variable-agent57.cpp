// Fixed-high-point exact separation solver, Agent 57.
#include <algorithm>
#include <array>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using namespace std;
constexpr int N=102,V=204,K=19;
struct B {
 uint64_t w[4]={};
 void set(int p){w[p>>6]|=1ull<<(p&63);}
 void reset(int p){w[p>>6]&=~(1ull<<(p&63));}
 bool test(int p)const{return w[p>>6]>>(p&63)&1;}
 bool any()const{return w[0]||w[1]||w[2]||w[3];}
 int count()const{return __builtin_popcountll(w[0])+__builtin_popcountll(w[1])+__builtin_popcountll(w[2])+__builtin_popcountll(w[3]);}
 B operator&(B b)const{return {{w[0]&b.w[0],w[1]&b.w[1],w[2]&b.w[2],w[3]&b.w[3]}};}
 B operator|(B b)const{return {{w[0]|b.w[0],w[1]|b.w[1],w[2]|b.w[2],w[3]|b.w[3]}};}
 B operator-(B b)const{return {{w[0]&~b.w[0],w[1]&~b.w[1],w[2]&~b.w[2],w[3]&~b.w[3]}};}
 int pop(){for(int j=0;j<4;++j)if(w[j]){int i=__builtin_ctzll(w[j]);w[j]&=w[j]-1;return 64*j+i;}return -1;}
};
B covers[N],compat[V],all;
array<int,10> sets[V];int lim[N],wt[N],chosen[K],E=0;
bool high[N];vector<int> H;long long nodes=0,cap=0;bool capped=false;
long long prMissing=0,prInc=0,prCand=0;
void init(){
 const int A[]={0,1,4,43,54,71,74,85,98,100},B0[]={0,2,10,22,34,40,47,55,66,89};
 for(int s=0;s<V;++s){all.set(s);for(int j=0;j<10;++j){int x=((s<N?A[j]:B0[j])+s)%N;sets[s][j]=x;covers[x].set(s);}}
 for(int i=0;i<V;++i)for(int j=i+1;j<V;++j){int c=0;for(int x:sets[i])if(!high[x])c+=covers[x].test(j);if(c<=1){compat[i].set(j);compat[j].set(i);}}
}
B insert(int v,B a){a=a&compat[v];for(int x:sets[v])if(++wt[x]==lim[x])a=a-covers[x];return a;}
void undo(int v){for(int x:sets[v])--wt[x];}
bool checkfull(int z){
 int s[N]={};
 for(int j=0;j<K;++j)for(int x:sets[chosen[j]])s[x]|=1<<j;
 for(int x=0;x<N;++x){if(high[x]?__builtin_popcount((unsigned)s[x])<3:__builtin_popcount((unsigned)s[x])>2)return false;if(z>=0&&x==z&&s[x])return false;for(int y=0;y<x;++y)if(s[x]==s[y])return false;}
 if(z==-1)for(int x=0;x<N;++x)if(!s[x])return false;
 if(z>=0&&s[z])return false;
 return true;
}
bool dfs(B a,int k,int z){
 if(cap&&nodes>=cap){capped=true;return false;}++nodes;
 int r=K-k;
 if(a.count()<r)return false;
 if(!r){if(!checkfull(z))return false;cout<<"FOUND";for(int s:chosen)cout<<" "<<s;cout<<"\n";return true;}
 int emin=0;for(int x:H)emin+=max(1,wt[x]-2);
 int missMax=5+(z==-1?0:2)-emin;
 if(missMax<0){++prMissing;return false;}
 int missing=0,single[K][10],cnt[K]={},forced=0;
 for(int i=0;i<k;++i){
  for(int x:sets[chosen[i]])if(!high[x]&&wt[x]==1)single[i][cnt[i]++]=x;
  if(!cnt[i])++missing;
  forced+=max(0,cnt[i]-1);
 }
 if(missing>missMax){++prMissing;return false;}
 int U=0,hd=0;
 for(int x=0;x<N;++x)if(x!=z){if(high[x])hd+=max(0,3-wt[x]);else U+=wt[x]==0;}
 int un=U-(z==-2&&U>0);
 if(hd+forced+un+max(0,un-r)>10*r){++prInc;return false;}
 bool tight=(missing==missMax);
 if(tight)for(int i=0;i<k;++i)if(cnt[i]==1)a=a-covers[single[i][0]];
 if(a.count()<r){++prCand;return false;}
 bool change=true;
 while(change){
  change=false;B q=a;while(q.any()){
   int v=q.pop(),bad=0,eligible=0,extra=0;
   for(int x:sets[v])if(high[x]&&wt[x]>=3)++extra;
   if(extra>missMax-missing){a.reset(v);change=true;continue;}
   for(int x:sets[v])if(!high[x]&&!wt[x]){++eligible;if(!(covers[x]&a&compat[v]).any()&&++bad>1)break;}
   if(bad>1||(tight&&!eligible)){a.reset(v);change=true;}
  }
  if(a.count()<r){++prCand;return false;}
 }
 B opts[N];int best=V+1,branchzero=-1;B branch;
 auto choose=[&](B q,int optional=-1){int n=q.count()+(optional>=0);if(n<best){best=n;branch=q;branchzero=optional;}};
 for(int x=0;x<N;++x){opts[x]=covers[x]&a;if(x==z)continue;
  if(high[x]){int d=max(0,3-wt[x]);if(d){if(opts[x].count()<d)return false;choose(opts[x]);}}
  else if(!wt[x]){if(!opts[x].any()&&z!=-2)return false;choose(opts[x],z==-2?x:-1);}
 }
 for(int i=0;i<k;++i){
  int perm=0;for(int j=0;j<cnt[i];++j)perm+=!opts[single[i][j]].any();if(perm>1)return false;
  for(int j=0;j<cnt[i];++j)for(int l=j+1;l<cnt[i];++l){B q=opts[single[i][j]]|opts[single[i][l]];if(!q.any())return false;choose(q);}
 }
 for(int i=0;i<(int)H.size();++i)for(int j=i+1;j<(int)H.size();++j){
  int x=H[i],y=H[j];if(wt[x]!=wt[y])continue;
  bool same=true;for(int t=0;t<k;++t)if(covers[x].test(chosen[t])!=covers[y].test(chosen[t])){same=false;break;}
  if(same){B q=(opts[x]-opts[y])|(opts[y]-opts[x]);if(!q.any())return false;choose(q);}
 }
 int futurePossible=0;B q=a;while(q.any()){int v=q.pop();for(int x:sets[v])if(!high[x]&&!wt[x]){++futurePossible;break;}}
 if(missing+max(0,r-futurePossible)>missMax){++prMissing;return false;}
 if(best==V+1){branch=a;branchzero=-1;}
 if(branchzero>=0){if(dfs(a-covers[branchzero],k,branchzero))return true;if(capped)return false;}
 if(!branch.any())return false;
 vector<pair<int,int>> order;
 while(branch.any()){int v=branch.pop();int g=0;for(int x:sets[v])g+=(!wt[x]?2:1);order.push_back({-g,v});}
 sort(order.begin(),order.end());
 for(auto [g,v]:order){a.reset(v);chosen[k]=v;B b=insert(v,a);if(dfs(b,k+1,z))return true;undo(v);if(capped)return false;}
 return false;
}
int main(int argc,char**argv){
 int z=argc>1?atoi(argv[1]):-2;cap=argc>2?atoll(argv[2]):0;fill(lim,lim+N,2);
 for(int i=3;i<argc;++i){int x=atoi(argv[i]);if(x<0||x>=N||x==z||high[x])return 2;high[x]=true;E++;H.push_back(x);}
 if(E>7||(z==-1&&E>5))return 2;
 for(int x:H)lim[x]=10-E;
 init();bool sat=false;
 if(z>=0)sat=dfs(all-covers[z],0,z);else if(!H.empty())sat=dfs(all,0,z);else if(z==-1){for(int v:{0,102}){chosen[0]=v;B b=insert(v,all);sat=dfs(b,1,z);undo(v);if(sat||capped)break;}}else sat=dfs(all,0,z);
 cout<<"RESULT "<<(sat?"SAT":capped?"CAPPED":"UNSAT")<<" nodes="<<nodes<<" missing="<<prMissing<<" incidence="<<prInc<<" candidate="<<prCand<<"\n";
 return 0;
}
