// Solver-free exact support checker for exterior treewidth <=2.
// Input: r q m w0 w1 w2 w3 expected_minimum, one line per certificate.
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <algorithm>
#include <unordered_map>
#include <limits>
using namespace std;using L=int64_t;using K=uint64_t;using R=array<L,4>;using C=array<uint8_t,8>;
const L INF=(1LL<<60);R add(R a,R b){for(int j=0;j<4;j++)a[j]+=b[j];return a;}R X(R a){return {-a[3],a[0],a[1]-3*a[3],a[2]};}L dot(R a,R b){__int128 s=0;for(int j=0;j<4;j++)s+=(__int128)a[j]*b[j];assert(-INF<s&&s<INF);return L(s);}R basis[4][32];
K key(C c,int n,int edge=0){K z=K(edge)<<40;for(int i=0;i<n;i++)z|=K(c[i])<<(5*i);return z;}
struct Bag{L cost;int parent;array<int,3> child;};
struct Level{unordered_map<K,int>idx;vector<Bag>bags;vector<L>F,G;};
struct Solver{int r,q,m,stride;R w;vector<Level>lev;Solver(int r_,int q_,int m_,R w_):r(r_),q(q_),m(m_),stride(m_+1),w(w_),lev(q_){assert(r>=1&&r<=27&&q>=1&&q<=3&&m>=1&&m<=27);for(int b=0;b<q;b++){C c{};genCounts(b,0,r,c);}for(int b=0;b<q;b++){C c{};genBags(b,0,r,c);auto&v=lev[b];v.F.assign(v.idx.size()*stride,INF);v.G.assign(v.bags.size()*stride,INF);for(size_t i=0;i<v.bags.size();i++)v.G[i*stride]=0;}}
 void genCounts(int b,int i,int left,C&c){auto&v=lev[b];int n=1<<b;if(i==n-1){c[i]=left;for(int e=0;e<=(b==2);e++){K k=key(c,n,e);int id=v.idx.size();v.idx.emplace(k,id);}return;}for(int x=0;x<=left;x++){c[i]=x;genCounts(b,i+1,left-x,c);}}
 int marginal(C c,int b,unsigned keep,int edge){int nb=__builtin_popcount(keep),n=1<<(b+1);C d{};for(int j=0;j<n;j++){unsigned k=0,ix=0;for(unsigned u=keep;u;u&=u-1){int v=__builtin_ctz(u);if(j>>v&1)k|=1u<<ix;ix++;}d[k]+=c[j];}return lev[nb].idx.at(key(d,1<<nb,edge));}
 void genBags(int b,int i,int left,C&c){int n=1<<(b+1);if(i==n-1){c[i]=left;for(int e=0;e<=(b==2);e++)for(int a=0;a<(1<<b);a++)makeBag(b,c,e,a);return;}for(int x=0;x<=left;x++){c[i]=x;genBags(b,i+1,left-x,c);}}
 void makeBag(int b,C c,int sepEdge,int newMask){int n=1<<(b+1),vb=1<<b;R res{};int adj[3]={};if(b==2&&sepEdge){adj[0]|=2;adj[1]|=1;}for(int i=0;i<b;i++)if(newMask>>i&1){adj[i]|=vb;adj[b]|=1<<i;}for(int t=1;t<n;t++){bool clique=true;for(int j=0;j<=b;j++)if(t>>j&1)clique&=(adj[j]&t)==(t^(1<<j));if(!clique)continue;int d=0;for(int s=0;s<n;s++)if((s&t)==t)d+=c[s];int k=__builtin_popcount(t);if(d+k>r)return;if(t&vb)res=add(res,basis[k][d]);}Bag a{dot(res,w),marginal(c,b,vb-1,sepEdge),{-1,-1,-1}};if(q>1)a.child[0]=marginal(c,b,vb,0);if(q>2)for(int j=0;j<b;j++)a.child[j+1]=marginal(c,b,vb|(1u<<j),newMask>>j&1);lev[b].bags.push_back(a);}
 L getF(int b,int i,int k){return lev[b].F[size_t(i)*stride+k];}
 L solve(){for(int k=1;k<=m;k++){for(int b=0;b<q;b++){if(k+b>m)continue;auto&v=lev[b];for(size_t a=0;a<v.bags.size();a++){L g=v.G[a*stride+k-1];if(g==INF)continue;L z=v.bags[a].cost+g;auto j=size_t(v.bags[a].parent)*stride+k;if(z<v.F[j])v.F[j]=z;}}
  for(int b=0;b<q;b++){if(k+b+1>m)continue;auto&v=lev[b];for(size_t a=0;a<v.bags.size();a++){auto&bag=v.bags[a];size_t j=a*stride;L best=INF;for(int l=1;l<=k;l++){L h=INF;for(int i=0;i<3;i++)if(bag.child[i]>=0)h=min(h,getF(i?2:1,bag.child[i],l));L g=v.G[j+k-l];if(h==INF||g==INF)continue;best=min(best,h+g);}v.G[j+k]=best;}}}
  vector<L>forest(stride,INF);forest[0]=0;for(int k=1;k<=m;k++)for(int l=1;l<=k;l++){L f=getF(0,0,l);if(f==INF||forest[k-l]==INF)continue;forest[k]=min(forest[k],f+forest[k-l]);}assert(forest[m]!=INF);return dot(basis[0][r],w)+forest[m];}
};
int main(){for(int k=0;k<32;k++){basis[0][k]=k?add(basis[0][k-1],X(basis[0][k-1])):R{1,0,0,0};for(int d=1;d<=3;d++)basis[d][k]=X(basis[d-1][k]);}int r,q,m;R w;L expected;while(cin>>r>>q>>m>>w[0]>>w[1]>>w[2]>>w[3]>>expected){Solver s(r,q,m,w);L val=s.solve();if(expected!=INF)assert(val==expected);cout<<"CERT "<<r<<" "<<q<<" "<<m<<" min="<<val<<endl;}return 0;}
