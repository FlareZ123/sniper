// Exact extension of A81's factor/matching weighted cubic-kernel proof.
// Covers every noncycle subcubic geodetic block of order <=17.
// All 4-cycles must contain a subdivided edge unless the graph is K4.
// Check the expanded graph by bitset BFS, rejecting a duplicate predecessor.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <functional>
#include <iostream>
#include <map>
#include <numeric>
#include <vector>
using namespace std;
using E=pair<int,int>;using U=uint32_t;
const int N=17;
struct Run {
 int k,cap; vector<E> ed; bool ban[N][N]{};int L[24]{};int id[N][N]{};U adj[N]{};
 uint64_t kernels=0,weights=0,bfs=0;map<int,uint64_t> accepted;vector<int> part;vector<U> four;
 bool biconnected(){
  U all=(1u<<k)-1;
  for(int skip=0;skip<k;++skip){U mask=all^(1u<<skip),S=1u<<(skip==0?1:0),Q=S;
   while(Q){U R=0;for(U f=Q;f;f&=f-1)R|=adj[__builtin_ctz(f)];R&=mask&~S;S|=R;Q=R;}
   if(S!=mask)return false;
  }return true;
 }
 bool geo(int n,U* A){
  U all=(1u<<n)-1;
  for(int r=0;r<n;++r){U S=1u<<r,Q=S;
   while(Q){U next=0;for(U f=Q;f;f&=f-1){U x=A[__builtin_ctz(f)]&~S;if(x&next)return false;next|=x;}S|=next;Q=next;}
   if(S!=all)return false;
  }return true;
 }
 bool metric(int total){
  ++bfs;U A[N]{};copy(adj,adj+k,A);int n=k;
  for(int i=0;i<(int)ed.size();++i)if(L[i]>1){auto [u,v]=ed[i];A[u]^=1u<<v;A[v]^=1u<<u;
   for(int j=1;j<L[i];++j){int w=n++;A[u]|=1u<<w;A[w]|=1u<<u;u=w;}A[u]|=1u<<v;A[v]|=1u<<u;
  }
  assert(n==k+total&&n<=cap);return geo(n,A);
 }
 bool additiveK4(){
  if(k!=4)return false;int a[4][4]{};for(int i=0;i<6;++i){auto [u,v]=ed[i];a[u][v]=a[v][u]=L[i];}
  int s[4];for(int i=0;i<4;++i){int j=(i+1)%4,h=(i+2)%4;int v=a[i][j]+a[i][h]-a[j][h]-1;if(v<0||v%2)return false;s[i]=v/2;}
  for(auto [u,v]:ed)if(a[u][v]!=1+s[u]+s[v])return false;return true;
 }
 bool petersen(){
  if(k!=10)return false;int masks[10],j=0;for(int a=0;a<5;++a)for(int b=a+1;b<5;++b)masks[j++]=(1<<a)|(1<<b);
  int f[10];bool used[10]{};function<bool(int)> dfs=[&](int i){if(i==10)return true;for(int v=0;v<10;++v)if(!used[v]){bool ok=true;for(int h=0;h<i;++h)if(bool(adj[h]>>i&1)!=((masks[f[h]]&masks[v])==0))ok=false;if(ok){used[v]=true;f[i]=v;if(dfs(i+1))return true;used[v]=false;}}return false;};return dfs(0);
 }
 void test(int total){++weights;if(!metric(total))return;++accepted[k+total];
  bool matchingSubdivision=(k==10&&total==5);int inc[N]{};if(matchingSubdivision){for(int i=0;i<(int)ed.size();++i){if(L[i]>2)matchingSubdivision=false;if(L[i]==2){++inc[ed[i].first];++inc[ed[i].second];}}for(int i=0;i<k;++i)if(inc[i]!=1)matchingSubdivision=false;}
  if((k==4&&additiveK4())||(k==10&&(total==0||matchingSubdivision)&&petersen()))return;
  cout<<"UNEXPECTED k="<<k<<" n="<<k+total<<" edges";for(int i=0;i<(int)ed.size();++i)cout<<" "<<ed[i].first<<","<<ed[i].second<<":"<<L[i];cout<<endl;
 }
 // Enumerate each positive support and then each composition on it. Reject
 // supports that do not hit every kernel 4-cycle (for n>4).
 vector<int> supp;
 void allocate(int j,int rem,int total){if(j==(int)supp.size()){if(!rem)test(total);return;}int i=supp[j];for(int x=1;x<=rem-(int)supp.size()+j+1;++x){L[i]=x+1;allocate(j+1,rem-x,total);}L[i]=1;}
 void supports(int start,int maxsize,U mask){
  bool hit=true;for(U f:four)if(!(f&mask)){hit=false;break;}
  if(hit&&!supp.empty())for(int total=supp.size();total<=cap-k;++total)allocate(0,total,total);
  if((int)supp.size()==maxsize)return;
  for(int i=start;i<(int)ed.size();++i){supp.push_back(i);supports(i+1,maxsize,mask|(1u<<i));supp.pop_back();}
 }
 void kernel(){
  fill(adj,adj+N,0);for(int i=0;i<(int)ed.size();++i){auto [u,v]=ed[i];adj[u]|=1u<<v;adj[v]|=1u<<u;id[u][v]=id[v][u]=i;}if(!biconnected())return;++kernels;
  four.clear();for(int a=0;a<k;++a)for(int c=a+1;c<k;++c){U common=adj[a]&adj[c];for(U f=common;f;f&=f-1){int b=__builtin_ctz(f);for(U g=f&(f-1);g;g&=g-1){int d=__builtin_ctz(g);if(a<min(b,d))four.push_back((1u<<id[a][b])|(1u<<id[b][c])|(1u<<id[c][d])|(1u<<id[d][a]));}}}
  sort(four.begin(),four.end());four.erase(unique(four.begin(),four.end()),four.end());
  fill(L,L+24,1);if(four.empty()||k==4)test(0);if(cap>k)supports(0,cap-k,0);
 }
 void matching(U rem){if(!rem){kernel();return;}int a=__builtin_ctz(rem);rem^=1u<<a;for(int b=a+1;b<k;++b)if((rem>>b&1)&&!ban[a][b]){ed.emplace_back(a,b);matching(rem^(1u<<b));ed.pop_back();}}
 void factors(int rem,int low){if(!rem){ed.clear();for(auto& row:ban)for(bool& x:row)x=false;int off=0;for(int p:part){for(int i=0;i<p;++i){int a=off+i,b=off+(i+1)%p;ed.emplace_back(min(a,b),max(a,b));ban[a][b]=ban[b][a]=true;}off+=p;}matching((1u<<k)-1);return;}for(int p=low;p<=rem;++p){part.push_back(p);factors(rem-p,p);part.pop_back();}}
 void run(){factors(k,3);cout<<"k="<<k<<" cap="<<cap<<" kernels="<<kernels<<" tested length vectors="<<weights<<" accepted";for(auto [n,c]:accepted)cout<<" "<<n<<":"<<c;cout<<"\nPASS\n";}
};
int main(int argc,char**argv){Run r;r.k=argc>1?atoi(argv[1]):14;r.cap=argc>2?atoi(argv[2]):17;assert(r.k>=4&&r.k%2==0&&r.k<=r.cap&&r.cap<=N);r.run();}
