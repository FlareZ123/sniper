#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <unordered_set>
#include <array>
#include <chrono>
using namespace std;
constexpr int U=8191,N=13,D=360360;
vector<int> nb[U+1],sup[U+1],sub[U+1];int pop(int x){return __builtin_popcount((unsigned)x);}int choose(int n,int k){int c=1;for(int i=1;i<=k;i++)c=c*(n-i+1)/i;return c;}
int wt[U+1];int C[17],isgood[U+1],intr[U+1],prob=0;vector<int> glist;
struct Undo{int s,old;};vector<Undo> undo;
void insert(int x,int m){
 for(int z:sup[x])if(isgood[z]){int i=intr[z],j=i&x;if(i!=j){undo.push_back({z,i});prob+=(pop(j)-pop(i))*wt[z];intr[z]=j;}}
 for(int i=0;i<m;i++)if(!(C[i]&x)){
 int y=C[i],free=U^(x|y);for(int base:{x,y})for(int t=free;;t=(t-1)&free){int z=base|t;if(!isgood[z]){isgood[z]=1;glist.push_back(z);int a=z;
 for(int l=0;l<=m;l++){int v=l==m?x:C[l];if((v&z)==v)a&=v;}
 intr[z]=a;prob+=pop(a)*wt[z];}if(!t)break;}}
 C[m]=x;
}
void restore(size_t g,size_t u,int p){while(glist.size()>g){isgood[glist.back()]=0;glist.pop_back();}while(undo.size()>u){auto a=undo.back();undo.pop_back();intr[a.s]=a.old;}prob=p;}
int cover(int m){int adj[17]={};for(int i=0;i<m;i++)for(int j=0;j<i;j++)if(!(C[i]&C[j])){adj[i]|=1<<j;adj[j]|=1<<i;}int maxis=0;for(int mask=1;mask<(1<<m);mask++){int p=pop(mask);if(p<=maxis)continue;int z=mask;bool ok=true;while(z){int i=__builtin_ctz((unsigned)z);z&=z-1;if(adj[i]&z){ok=false;break;}}if(ok)maxis=p;}return m-maxis;}
struct Key{array<uint16_t,13> a; bool operator==(const Key&b)const{return a==b.a;}};struct Hash{size_t operator()(const Key&k)const{size_t h=0x9e3779b97f4a7c15ull;for(auto x:k.a)h^=x+0x9e3779b9+(h<<6)+(h>>2);return h;}};
Key key(int m){
 int col[17]={},newcol[17],ord[17];vector<pair<vector<int>,int>> sig;
 for(int step=0;step<m;step++){
 sig.clear();for(int i=0;i<m;i++){vector<int>s;for(int j=0;j<m;j++)s.push_back(8*col[j]+pop(C[i]&C[j]));sort(s.begin(),s.end());s.insert(s.begin(),col[i]);sig.push_back({s,i});}sort(sig.begin(),sig.end());int c=0;for(int i=0;i<m;i++){if(i&&sig[i].first!=sig[i-1].first)c++;newcol[sig[i].second]=c;ord[i]=sig[i].second;}bool done=true;for(int i=0;i<m;i++)if(newcol[i]!=col[i])done=false;copy(newcol,newcol+m,col);if(done||c==m-1)break;}
 Key k{};for(int i=0;i<13;i++)for(int j=0;j<m;j++)if(C[ord[j]]>>i&1)k.a[i]|=1<<j;sort(k.a.begin(),k.a.end());return k;
}
int target=8;int best[17],witness[17][17];long long nodes[17],dups[17],prune[17];unordered_set<Key,Hash> seen[17];
int minedges(int m){return m==16?53:m==15?25:0;}
int maxcover(int m){int z=m-(5*m+12)/13;z=min(z,m-(2*minedges(m)+m-1)/m);if(m>=14)z=min(z,m-5);else if(m>=9)z=min(z,m-4);else if(m>=6)z=min(z,m-3);else if(m>=3)z=min(z,m-2);return z;}
int goal(int t){
 return (127LL*target*56*D+95LL*t*49*D+49LL*56*1287-1)/(49LL*56*1287);
}
bool census=false;
int scores[U+1],scorestamp[U+1],scstamp=0;
bool extension_prune(int m,int lim){
 int t=target-m;if(!t||m<4)return false;
 int penalty=10*(t*t/4);
 if(prob+560*t-penalty<lim)return false;
 ++scstamp;vector<int> touched;
 for(int z:glist){int r=pop(z);if(r==5||!intr[z])continue;
 int w=168/((r-5)*choose(8,r-5));
 for(int x:sub[z]){int k=pop(intr[z]&~x);if(!k)continue;
 if(scorestamp[x]!=scstamp){scorestamp[x]=scstamp;scores[x]=0;touched.push_back(x);}scores[x]+=k*w;}}
 int top[17]={};for(int x:touched){bool in=false;for(int j=0;j<m;j++)if(C[j]==x){in=true;break;}if(in)continue;int v=scores[x];assert(v<=168);for(int j=0;j<t;j++)if(v>top[j])swap(v,top[j]);}
 int s=0;for(int j=0;j<t;j++)s+=top[j];
 return 3LL*prob+1680LL*t-10LL*s-3LL*penalty>=3LL*lim;
}
void rec(int m){
 int t=cover(m);int e=0;for(int i=0;i<m;i++)for(int j=0;j<i;j++)e+=!(C[i]&C[j]);int rem=target-m;if(e+rem*(m-t)+rem*rem/4<minedges(target)){prune[m]++;return;}
 int low=t,high=min(maxcover(target),t+target-m);int lim=0;for(int c=low;c<=high;c++)lim=max(lim,best[c]);if(prob>=lim||extension_prune(m,lim)){prune[m]++;return;}
 if(m==target){if(prob<best[t]){best[t]=prob;copy(C,C+m,witness[t]);cerr<<"witness "<<m<<" "<<t<<" "<<prob<<"\n";}return;}
 Key k=key(m);if(!seen[m].insert(k).second){dups[m]++;return;}nodes[m]++;
 int sig[13]={};for(int j=0;j<13;j++)for(int i=0;i<m;i++)if(C[i]>>j&1)sig[j]|=1<<i;int prev[13];for(int j=0;j<13;j++){prev[j]=-1;for(int k=j-1;k>=0;k--)if(sig[k]==sig[j]){prev[j]=k;break;}}
 int cand[17*56],n=0;for(int i=0;i<m;i++)for(int x:nb[C[i]]){bool ok=true;for(int j=0;j<m;j++)if(C[j]==x){ok=false;break;}if(!ok)continue;for(int j=0;j<13;j++)if((x>>j&1)&&prev[j]>=0&&!(x>>prev[j]&1)){ok=false;break;}if(ok)cand[n++]=x;}sort(cand,cand+n);n=unique(cand,cand+n)-cand;
 for(int j=0;j<n;j++){auto g=glist.size(),u=undo.size();int p=prob;insert(cand[j],m);rec(m+1);restore(g,u,p);}
}
int main(int argc,char**argv){target=argc>1?stoi(argv[1]):8;census=argc>2;assert(target>=4&&target<=16);vector<int> V;for(int x=0;x<=U;x++){int r=pop(x);if(r==5)V.push_back(x);if(r>=5&&r<=8)wt[x]=D/(r*choose(N,r));}for(int x:V){for(int y:V)if(!(x&y))nb[x].push_back(y);for(int z=0;z<=U;z++)if(wt[z]&&(x&z)==x){sup[x].push_back(z);sub[z].push_back(x);}}for(int t=0;t<=target;t++)best[t]=census?D:goal(t);C[0]=31;insert(992,1);rec(2);for(int t=1;t<=target;t++){cout<<t<<" "<<best[t]<<"/"<<D<<" witness";for(int i=0;i<target;i++)cout<<" "<<witness[t][i];cout<<"\n";}for(int m=2;m<=target;m++)cout<<m<<" nodes "<<nodes[m]<<" dups "<<dups[m]<<" prune "<<prune[m]<<"\n";}
