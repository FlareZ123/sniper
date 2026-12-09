// Necessary supergraph and exact block-count tour lower bound for near-maximal tree-insertion orders.
#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <map>
#include <vector>
using namespace std;
constexpr int N=20;
using Adj=array<uint32_t,N>;
using Mat=array<array<int,N>,N>;
int U,R,root,B,TARGET,TMAX;int att[N],q[N],loss[N];Adj H;Mat D;
long long cases,patterns,passed,byU[N],passU[N];map<int,long long> histogram;
struct Bound{int x,y,d;};
void edge(Adj&a,int u,int v){a[u]|=1u<<v;a[v]|=1u<<u;}
Mat dist(const Adj&a){Mat D;for(int u=0;u<N;u++){D[u].fill(100);D[u][u]=0;uint32_t m=1u<<u,q=m;int k=0;while(q){k++;uint32_t p=0;while(q){int x=__builtin_ctz(q);q&=q-1;p|=a[x];}q=p&~m;m|=q;for(uint32_t s=q;s;s&=s-1)D[u][__builtin_ctz(s)]=k;}}return D;}
int timer,disc[N],low[N],blocks;
void dfs(const Adj&a,int v,int p){disc[v]=low[v]=++timer;for(uint32_t b=a[v];b;b&=b-1){int w=__builtin_ctz(b);if(w==p)continue;if(!disc[w]){dfs(a,w,v);low[v]=min(low[v],low[w]);if(low[w]>=disc[v])blocks++;}else low[v]=min(low[v],disc[w]);}}
int blockbound(const Adj&a){timer=blocks=0;fill(disc,disc+N,0);dfs(a,0,-1);assert(timer==N);return N-1+blocks;}
void check(){patterns++;byU[U]++;vector<Bound> L;for(int i=1;i<R;i++)for(int j=0;j<i;j++)L.push_back({U+i,U+j,max(2,q[i]+2-loss[i])});L.push_back({U,root,max(1,D[U][root]-loss[0])});Adj P=H;
 for(int x=0;x<U;x++)for(int y=x+1;y<N;y++)if(!(P[x]>>y&1)){bool ok=true;for(auto l:L){assert(D[l.x][l.y]>=l.d);if(min(D[l.x][x]+1+D[y][l.y],D[l.x][y]+1+D[x][l.y])<l.d){ok=false;break;}}if(ok)edge(P,x,y);}
 int lb=blockbound(P);Mat C=dist(P);for(int i=0;i<N;i++)for(int j=0;j<N;j++)lb=max(lb,2*C[i][j]);histogram[lb]++;if(lb<=TMAX){passed++;passU[U]++;cout<<"PASS "<<U<<" "<<R<<" "<<root<<" "<<B<<" "<<lb;for(auto p:P)cout<<" "<<p;cout<<" ; H";for(auto h:H)cout<<" "<<h;cout<<" ; att";for(int i=0;i<R;i++)cout<<" "<<att[i];cout<<" ; q";for(int i=1;i<R;i++)cout<<" "<<q[i];cout<<" ; loss";for(int i=0;i<R;i++)cout<<" "<<loss[i];cout<<"\n";}}
void rec(int i,int rem){if(i==R){check();return;}for(int l=0;l<=rem;l++){loss[i]=l;rec(i+1,rem-l);}}
int main(int argc,char**argv){assert(argc==4);TARGET=stoi(argv[2]);TMAX=stoi(argv[3]);ifstream f(argv[1]);assert(f);while(f>>U>>R>>root>>B){assert(U+R==N&&B>=TARGET);H.fill(0);for(int i=0;i<U;i++)assert(f>>H[i]);for(int i=0;i<R;i++){assert(f>>att[i]);edge(H,att[i],U+i);}for(int i=1;i<R;i++)assert(f>>q[i]);D=dist(H);int s=2*N-U-1+D[att[0]][root];for(int i=1;i<R;i++){int d=100;for(int j=0;j<i;j++)d=min(d,D[att[i]][att[j]]);assert(d==q[i]);s+=q[i];}assert(s==B);cases++;rec(0,B-TARGET);}cerr<<"cases "<<cases<<" patterns "<<patterns<<" passed "<<passed<<endl;for(int u=0;u<N;u++)if(byU[u])cerr<<"u "<<u<<" patterns "<<byU[u]<<" passed "<<passU[u]<<endl;for(auto [k,v]:histogram)cerr<<"lb "<<k<<" count "<<v<<endl;}
