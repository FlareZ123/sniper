/* Exact enumeration of a possible unique depth-three vertex x in WOWII 186.
 * Rooted BFS layer sizes; previous-layer projected automorphism groups;
 * nondecreasing nonempty backward masks; canonical multisets under previous
 * group; internal edge masks up to the induced group on the new layer.
 * No external packages. Compile g++ -O3 -std=c++17.
 */
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <functional>
#include <iostream>
#include <numeric>
#include <unordered_map>
#include <vector>
using namespace std;
using U=uint32_t;
using V=vector<int>;
const int N=13,K=7;
struct Graph{int n=0; array<U,N>a{};};
inline int pc(U x){return __builtin_popcount(x);} inline int ct(U x){return __builtin_ctz(x);}
inline U expand(const Graph&g,U v){U u=0;while(v){int i=ct(v);v&=v-1;u|=g.a[i];}return u;}
inline void edge(Graph&g,int i,int j){g.a[i]|=1u<<j;g.a[j]|=1u<<i;}
inline bool within(const Graph&g,int v,int r,U full){U f=1u<<v,s=f;for(int j=0;j<r;j++){f=expand(g,f)&~s;s|=f;if(s==full)return true;}return false;}
int ecc(const Graph&g,int v,U full){U s=1u<<v,f=s;int d=0;while(s!=full){f=expand(g,f)&~s;s|=f;++d;assert(f);}return d;}
bool connected(const Graph&g,U mask){U s=mask&-mask;while(1){U t=s|(expand(g,s)&mask);if(t==s)return s==mask;s=t;}}
bool bip(const Graph&g,U s){while(s){U a=0,b=0,f=s&-s;a=f;while(f){U u=expand(g,f)&s;if(u&a)return false;u&=~(a|b);b|=u;swap(a,b);f=u;}s&=~(a|b);}return true;}
pair<int,int> exact(const Graph&g){U full=(1u<<g.n)-1;int b=0,c=g.n; for(U s=1;s<=full;s++){int k=pc(s);if(k>b&&bip(g,s))b=k;if(k<c&&((expand(g,s)|s)==full)&&connected(g,s))c=k;}return {b,c};}
void printg(const Graph&g,U S,int r,int b,int c){cout<<"METRIC EXAMPLE n="<<g.n<<" R="<<r<<" b="<<b<<" gamma="<<c<<" S="<<S<<" edges=";for(int i=0;i<g.n;i++)for(int j=i+1;j<g.n;j++)if(g.a[i]>>j&1)cout<<" ("<<i<<","<<j<<")";cout<<endl;}
struct Perm{array<int,K> p{}; array<U,1<<K> vm{}; array<U,K*(K-1)/2> em{};};
vector<Perm> perms[K+1]; unordered_map<int,int> perm_id[K+1];
int encode(const int*p,int k){int a=0;for(int i=0;i<k;i++)a=(a<<3)|p[i];return a;}
int eindex[K+1][K][K];
void init(){for(int k=1;k<=K;k++){int z=0;for(int i=0;i<k;i++)for(int j=i+1;j<k;j++)eindex[k][i][j]=eindex[k][j][i]=z++;V p(k);iota(p.begin(),p.end(),0);do{Perm q;for(int i=0;i<k;i++)q.p[i]=p[i];for(U x=1;x<(1u<<k);x++)q.vm[x]=q.vm[x&(x-1)]|(1u<<p[ct(x)]);for(int i=0;i<k;i++)for(int j=i+1;j<k;j++)q.em[eindex[k][i][j]]=1u<<eindex[k][p[i]][p[j]];perm_id[k][encode(p.data(),k)]=perms[k].size();perms[k].push_back(q);}while(next_permutation(p.begin(),p.end()));}}
inline U transform(U e,const Perm&p){U u=0;while(e){u|=p.em[ct(e)];e&=e-1;}return u;}
struct Count{uint64_t total=0,first2=0,geom=0,exact=0,slack2=0;array<uint64_t,14> slack{};};
Count stats; V a,start;int n,d;bool found=false;int minslack=999; bool verbose=false;
// Necessary conditions on the root x (the sole vertex at distance 3 from S).
// When d<=5, root layers 1,2,3 cannot be singletons; when d=6, layer 2 cannot.
// All layer-1 vertices reach a layer-3 vertex in two steps, via layer 2.
void inspect(const Graph&g){++stats.total;U full=(1u<<n)-1;
 // R>=4, and all root layers <=2 lie outside S.  Reject if any has ecc<=4.
 for(int v=1;v<start[3];v++)if(within(g,v,4,full))return;
 ++stats.first2;
 U S=0;int R=4;
 for(int r=4;r<d;r+=2){S=0;for(int v=start[3];v<start[min(r+1,d+1)];v++)if(within(g,v,r,full))S|=1u<<v;
  if(S){R=r;break;} // if any nearer vertex becomes central before this, reject at test below
  // Once any root-layer<=2 vertex is central at this threshold, x cannot be deep.
  for(int v=1;v<start[3];v++)if(within(g,v,r,full))return;
 }
 if(!S)return;
 for(int v=1;v<start[3];v++)if(within(g,v,R,full))return;
 if(!(S&(((1u<<a[3])-1)<<start[3])))return;
 U B=S|expand(g,S),C=B|expand(g,B);
 if(C!=(full^1u))return;
 for(U t=S;t;t&=t-1){int v=ct(t);U b=g.a[v]|expand(g,g.a[v]);if(!(b&S&~(1u<<v)))return;}
 ++stats.geom;
 auto [b,c]=exact(g);++stats.exact;assert(b-c>=1);++stats.slack[b-c];
 if(b-c<minslack){minslack=b-c;if(verbose)printg(g,S,R,b,c);}
 if(b-c<=2){++stats.slack2;found=true;printg(g,S,R,b,c);}
}
void extend(int level,const Graph&g,const V&H);
void incidence(int level,const Graph&g,const V&H,V&cols,int pos,int low){
 if(found)return;int prev=a[level-1],k=a[level],L=start[level-1],M=start[level];
 if(pos<k){for(int m=low;m<(1<<prev);m++){cols[pos]=m;incidence(level,g,H,cols,pos+1,m);if(found)return;}return;}
 U cover=0;for(int m:cols)cover|=m;
 if(level==2&&cover!=((1u<<prev)-1))return;
 if(level==3){U reached=0;for(U t=cover;t;t&=t-1)reached|=g.a[L+ct(t)];U all1=((1u<<a[1])-1)<<start[1];if((reached&all1)!=all1)return;}
 // Canonical multiset of nonzero backward neighborhoods modulo H.
 // Collect all distinct induced images (unsorted) of the incidence list
 // that preserve its sorted multiset. Their lifts plus within-block permutations
 // give exactly the projected extension group G0.
 vector<V> images;images.reserve(H.size());V mapped(k),sorted(k);
 for(int h:H){for(int j=0;j<k;j++)mapped[j]=perms[prev][h].vm[cols[j]];sorted=mapped;sort(sorted.begin(),sorted.end());if(sorted<cols)return;if(sorted==cols&&find(images.begin(),images.end(),mapped)==images.end())images.push_back(mapped);}
 // In the common k=1 case no within-layer graph, and its stabilizer is trivial.
 Graph h=g;for(int j=0;j<k;j++)for(U t=cols[j];t;t&=t-1)edge(h,L+ct(t),M+j);
 if(k==1){extend(level+1,h,V{0});return;}
 vector<char> seenperm(perms[k].size(),false); V G0; array<int,K> p{};
 auto lift=[&](auto&&self,const V&im,int j,U used)->void{if(j==k){int id=perm_id[k].at(encode(p.data(),k));if(!seenperm[id]){seenperm[id]=1;G0.push_back(id);}return;}for(int l=0;l<k;l++)if(!(used>>l&1)&&cols[l]==im[j]){p[j]=l;self(self,im,j+1,used|(1u<<l));}};
 for(auto&im:images)lift(lift,im,0,0);
 assert(!G0.empty());
 const U lim=1u<<(k*(k-1)/2);vector<char> seen(lim,false);V stabilizer;
 for(U e=0;e<lim;e++)if(!seen[e]){stabilizer.clear();for(int id:G0){U f=transform(e,perms[k][id]);seen[f]=1;if(f==e)stabilizer.push_back(id);}assert(!stabilizer.empty());Graph q=h;for(int i=0;i<k;i++)for(int j=i+1;j<k;j++)if(e>>eindex[k][i][j]&1)edge(q,M+i,M+j);extend(level+1,q,stabilizer);if(found)return;}
}
void extend(int level,const Graph&g,const V&H){if(found)return;if(level>d){inspect(g);return;}V cols(a[level]);incidence(level,g,H,cols,0,1);}
void comp(int i,int rem){if(found)return;if(i>d){if(rem)return;
 if(d==5&&(a[1]==1||a[2]==1||a[3]==1))return;
 if(d==6&&a[2]==1)return;
 start.assign(d+2,0);for(int j=0;j<=d;j++)start[j+1]=start[j]+a[j];assert(start[d+1]==n);Graph g;g.n=n;extend(1,g,V{0});return;}
 for(int k=1;k<=rem-(d-i);k++){assert(k<=K);a[i]=k;comp(i+1,rem-k);if(found)return;}}
int main(int argc,char**argv){init();int lo=argc>1?atoi(argv[1]):7,hi=argc>2?atoi(argv[2]):12;assert(lo>=6&&hi<=12);verbose=argc>3;for(n=lo;n<=hi&&!found;n++){stats=Count{};minslack=999;auto t=chrono::steady_clock::now();for(d=5;d<n&&!found;d++){a.assign(d+1,1);comp(1,n-1);cout<<"n="<<n<<" d<="<<d<<" rooted="<<stats.total<<" first2="<<stats.first2<<" metric="<<stats.geom<<" exact="<<stats.exact<<" slack<=2="<<stats.slack2<<" time="<<chrono::duration<double>(chrono::steady_clock::now()-t).count()<<endl;}cout<<"HIST n="<<n;for(int i=0;i<14;i++)if(stats.slack[i])cout<<" "<<i<<":"<<stats.slack[i];cout<<endl;}}
