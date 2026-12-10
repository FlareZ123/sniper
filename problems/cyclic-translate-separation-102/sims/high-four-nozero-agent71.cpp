#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
#include <fstream>
#include <chrono>
using namespace std; using U=__uint128_t;
constexpr int N=102,V=204,K=19;
struct B {uint64_t w[4]={};
 void set(int p){w[p>>6]|=1ull<<(p&63);} void reset(int p){w[p>>6]&=~(1ull<<(p&63));}
 bool test(int p)const{return w[p>>6]>>(p&63)&1;}
 bool any()const{return w[0]||w[1]||w[2]||w[3];}
 int count()const{return __builtin_popcountll(w[0])+__builtin_popcountll(w[1])+__builtin_popcountll(w[2])+__builtin_popcountll(w[3]);}
 B operator&(B b)const{return {{w[0]&b.w[0],w[1]&b.w[1],w[2]&b.w[2],w[3]&b.w[3]}};}
 B operator|(B b)const{return {{w[0]|b.w[0],w[1]|b.w[1],w[2]|b.w[2],w[3]|b.w[3]}};}
 B operator-(B b)const{return {{w[0]&~b.w[0],w[1]&~b.w[1],w[2]&~b.w[2],w[3]&~b.w[3]}};}
 int pop(){for(int j=0;j<4;++j)if(w[j]){int i=__builtin_ctzll(w[j]);w[j]&=w[j]-1;return 64*j+i;}return -1;}
};
int pc(U x){return __builtin_popcountll((uint64_t)x)+__builtin_popcountll((uint64_t)(x>>64));}
int pop(U& x){int i=(uint64_t)x?__builtin_ctzll((uint64_t)x):64+__builtin_ctzll((uint64_t)(x>>64));x&=x-1;return i;}
constexpr U full=(U(1)<<N)-1;
B covers[N],compat[V],all; U sm[V],low[V],highmask; vector<pair<int,U>> badpairs[V];
array<int,10> sets[V];int lim[N],wt[N],chosen[K];
vector<int> H;long long nodes=0,cap=0;bool capped=false;int zeroMode=0;
long long prMissing=0,prInc=0,prCand=0,prColor=0,prFuture=0;
int light[20][103]; U uniontable[32][256];
U coverunion(B b){U u=0;for(int j=0;j<4;j++){uint64_t w=b.w[j];for(int i=0;i<8;i++,w>>=8)u|=uniontable[j*8+i][w&255];}return u;}
void init(){
 const int A[]={0,1,4,43,54,71,74,85,98,100},B0[]={0,2,10,22,34,40,47,55,66,89};
 for(int s=0;s<V;++s){all.set(s);for(int j=0;j<10;++j){int x=((s<N?A[j]:B0[j])+s)%N;sets[s][j]=x;sm[s]|=U(1)<<x;covers[x].set(s);}}
 for(int j=0;j<32;j++)for(int k=1;k<256;k++){int i=8*j+__builtin_ctz(k);uniontable[j][k]=uniontable[j][k&(k-1)]|(i<V?sm[i]:0);}
 for(int i=0;i<V;++i)for(int j=0;j<V;++j)if(i!=j){U x=sm[i]&sm[j];if(pc(x)>=2)badpairs[i].push_back({j,x});}
 for(int r=0;r<=19;r++){int k=0,tot=0;uint64_t b=1;for(int t=0;t<=r&&k<102;t++){for(uint64_t j=0;j<b&&k<102;j++)light[r][++k]=(tot+=t);b=b*(r-t)/(t+1);}for(;k<102;)light[r][++k]=1000000;}
}
void prep(){highmask=0;for(int x:H)highmask|=U(1)<<x;for(int v=0;v<V;++v){low[v]=sm[v]&~highmask;compat[v]=all;compat[v].reset(v);for(auto [j,x]:badpairs[v])if(pc(x&~highmask)>=2)compat[v].reset(j);}fill(lim,lim+N,2);for(int x:H)lim[x]=2+5+2*zeroMode-int(H.size())+1;fill(wt,wt+N,0);nodes=0;capped=false;prMissing=prInc=prCand=prColor=prFuture=0;}
B insert(int v,B a){a=a&compat[v];for(int x:sets[v])if(++wt[x]==lim[x])a=a-covers[x];return a;}
void undo(int v){for(int x:sets[v])--wt[x];}
bool checkfull(int z){
 int s[N]={};for(int j=0;j<K;++j)for(int x:sets[chosen[j]])s[x]|=1<<j;
 for(int x=0;x<N;++x){int w=__builtin_popcount((unsigned)s[x]);if((highmask>>x&1)?w<3:w>2)return false;if(z>=0&&x==z&&s[x])return false;if(!zeroMode&&!w)return false;for(int y=0;y<x;++y)if(s[x]==s[y])return false;}return true;
}
// Greedy coloring bounds maximum possible size of a compatible completion.
bool colorok(B a,int r){for(int c=0;c<r;++c){if(!a.any())return false;B q=a;while(q.any()){int v=q.pop();a.reset(v);q=q-compat[v];}}return true;}
bool dfs(B a,int k,int z,U once,U twice){
 if(cap&&nodes>=cap){capped=true;return false;}++nodes;int r=K-k;
 if(a.count()<r)return false;
 if(!r){if(!checkfull(z))return false;cout<<"FOUND";for(int s:chosen)cout<<" "<<s;cout<<"\n";return true;}
 int emin=0,hd=0;for(int x:H){emin+=max(1,wt[x]-2);hd+=max(0,3-wt[x]);}
 int missMax=5+(zeroMode?2:0)-emin;
 if(missMax<0){++prMissing;return false;}
 U singles=once&~twice&~highmask,uncovered=full&~once&~highmask;
 if(z>=0)uncovered&=~(U(1)<<z);
 int Uc=pc(uncovered),un=Uc-(z==-2&&Uc>0);
 int missing=0,forced=0,inc=light[r][Uc+(z>=0)],cnt[K];U priv[K];
 for(int i=0;i<k;++i){priv[i]=sm[chosen[i]]&singles;cnt[i]=pc(priv[i]);missing+=cnt[i]==0;forced+=max(0,cnt[i]-1);inc+=light[r][cnt[i]];}
 for(int i=0;i<k;++i)if(cnt[i]>r+1){++prInc;return false;}
 if(missing>missMax){++prMissing;return false;}
 // Final zero class includes any designated zero and all currently uncovered high points.
 // light[r] applied to a SUBCLASS of zero signatures, hence safe even ignoring high points.
 if(hd+forced+un+max(0,un-r)>10*r || inc>10*r){++prInc;return false;}
 bool tight=(missing==missMax);
 if(tight)for(int i=0;i<k;++i)if(cnt[i]==1){U t=priv[i];a=a-covers[pop(t)];}
 if(a.count()<r){++prCand;return false;}
 // Filter candidates: more than one low point forced singleton for new set, or too much high excess.
 bool change=true;while(change){change=false;B q=a;while(q.any()){
  int v=q.pop(),bad=0;int extra=pc(sm[v]&highmask&twice); // wt=2->3 not excess beyond mandatory
  if(extra>missMax-missing){extra=0;U h=sm[v]&highmask;while(h){int x=pop(h);extra+=wt[x]>=3;}if(extra>missMax-missing){a.reset(v);change=true;continue;}}
  U elig=low[v]&uncovered;
  if(tight&&!elig){a.reset(v);change=true;continue;}
  B remain=a&compat[v];
  if(remain.count()<r-1||pc(elig)>r){a.reset(v);change=true;continue;}
  U cov=coverunion(remain), absent=full&~cov&~sm[v];
  if(pc(absent&uncovered)>(z==-2)){a.reset(v);change=true;continue;}
  bool reject=false;
  for(int i=0;i<k;++i)if(pc(absent&priv[i])>1){reject=true;break;}
  if(reject||pc(elig&~cov)>1){a.reset(v);change=true;continue;}
  for(int x:H)if((covers[x]&remain).count()+covers[x].test(v)<max(0,3-wt[x])){reject=true;break;}
  if(reject){a.reset(v);change=true;continue;}
 }if(a.count()<r){++prCand;return false;}}
 // Candidate-color bound is useful at depths where many low constraints are already enforced.
 if(r>=5&&a.count()<=r*5&&!colorok(a,r)){++prColor;return false;}
 B opts[N];int best=V+1,branchzero=-1;B branch;
 auto choose=[&](B q,int optional=-1){int n=q.count()+(optional>=0);if(n<best){best=n;branch=q;branchzero=optional;}};
 // Prioritize high points on equal branching counts.
 for(int x:H){opts[x]=covers[x]&a;int d=max(0,3-wt[x]);if(d){if(opts[x].count()<d)return false;choose(opts[x]);}}
 U unc=uncovered;while(unc){int x=pop(unc);opts[x]=covers[x]&a;if(!opts[x].any()&&z!=-2)return false;choose(opts[x],z==-2?x:-1);}
 for(int i=0;i<k;++i){U t=priv[i];int ps[10],nn=0,perm=0;while(t){int x=pop(t);ps[nn++]=x;opts[x]=covers[x]&a;perm+=!opts[x].any();}if(perm>1)return false;
  for(int j=0;j<nn;++j)for(int l=j+1;l<nn;++l){B q=opts[ps[j]]|opts[ps[l]];if(!q.any())return false;choose(q);}}
 for(int i=0;i<(int)H.size();++i)for(int j=i+1;j<(int)H.size();++j){int x=H[i],y=H[j];if(wt[x]!=wt[y])continue;bool same=true;for(int t=0;t<k;++t)if(covers[x].test(chosen[t])!=covers[y].test(chosen[t])){same=false;break;}if(same){B q=(opts[x]-opts[y])|(opts[y]-opts[x]);if(!q.any())return false;choose(q);}}
 int futurePossible=0;B q=a;while(q.any()){int v=q.pop();futurePossible+=(low[v]&uncovered)!=0;}if(missing+max(0,r-futurePossible)>missMax){++prMissing;return false;}
 if(best==V+1){branch=a;branchzero=-1;}
 if(branchzero>=0){if(dfs(a-covers[branchzero],k,branchzero,once,twice))return true;if(capped)return false;}
 // Deterministic order, no hidden pruning.
 vector<pair<int,int>> order;while(branch.any()){int v=branch.pop();int g=pc(sm[v]&~once)+2*pc(sm[v]&highmask&~twice);order.push_back({-g,v});}sort(order.begin(),order.end());
 for(auto [g,v]:order){a.reset(v);chosen[k]=v;B b=insert(v,a);if(dfs(b,k+1,z,once|sm[v],twice|(once&sm[v])))return true;undo(v);if(capped)return false;}
 return false;
}
int main(int argc,char**argv){init();if(argc<3){cerr<<"usage high4 mode rootfile [cap]\n";return 2;}zeroMode=atoi(argv[1]);cap=argc>3?atoll(argv[3]):0;ifstream f(argv[2]);int h,root=0;long long total=0;while(f>>h){H.resize(h);for(int& x:H)f>>x;prep();bool sat=dfs(all,0,zeroMode?-2:-1,0,0);++root;total+=nodes;cout<<(sat?"SAT":capped?"CAPPED":"UNSAT")<<" root="<<root<<" nodes="<<nodes<<" total="<<total<<" H=";for(int x:H)cout<<x<<",";cout<<" p="<<prMissing<<","<<prInc<<","<<prCand<<","<<prColor<<endl;if(sat)return 1;}cout<<"DONE "<<root<<" "<<total<<endl;}
