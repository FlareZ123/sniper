// Exact capped witness search for Agent 32's two-triangle diamond-chain A.7 theorem.
// Build g++ -std=c++17 -O3 diamond_repair32.cpp -o /tmp/diamond32
// Run /tmp/diamond32 4 20000 > witnesses.csv
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <unordered_set>
#include <vector>
using namespace std;using U=__uint128_t;using ull=uint64_t;
int N,R,B;U ALL,BASE;
inline int pc(U x){return __builtin_popcountll((ull)x)+__builtin_popcountll((ull)(x>>64));}
inline int low(U x){return (ull)x?__builtin_ctzll((ull)x):64+__builtin_ctzll((ull)(x>>64));}
inline U bit(int x){return U(1)<<x;}
struct Hash{size_t operator()(U x)const{return (ull)x^((ull)(x>>64)*0x9e3779b97f4a7c15ULL);}};
struct Graph{array<U,128>a{};U frozen=0;void edge(int x,int y){a[x]|=bit(y);a[y]|=bit(x);}bool has(int x,int y){return a[x]>>y&1;}bool connected()const{U s=1,f=1;while(f){int v=low(f);f&=f-1;U t=a[v]&~s;f|=t;s|=t;}return s==ALL;}};
int allowed(const Graph&g,U red){int delta[6]={};for(int c=0;c<2;++c){U col=c?(ALL^red):red,rem=col;while(rem){U v=rem&-rem;int x=low(v);U nb=g.a[x]&col;int d=pc(nb);if(d>2)return -1;U comp=v,front=nb;int size=1,es=d;while(front){int y=low(front);front&=front-1;U t=g.a[y]&col;int dy=pc(t);if(dy>2||++size>5)return -1;es+=dy;U z=bit(y);comp|=z;front|=t&~comp;}if(es!=2*(size-1))return -1;rem&=~comp;if(size>=3)delta[size]+=c?-1:1;}}int phi=abs(delta[3])+abs(delta[4])+abs(delta[5]);return phi>1?-1:phi;}
struct Result{int distance,visited;vector<int> flips;};
Result repair(const Graph&g,int cap,int maxdist=5){U start=0;int first=-1;for(int x=0;x<R;++x){if(!(g.a[x]&BASE)||g.frozen&bit(x))continue;U blue=g.a[x]&~BASE;bool safe=false;while(blue){int y=low(blue);blue&=blue-1;if(!(g.a[y]&~BASE))safe=true;}if(!safe)continue;start=BASE^bit(x);first=x;assert(allowed(g,start)==1);break;}if(!start)return {-3,0,{}};struct Node{U s;int d,par,x,y;};vector<Node>q{{start,0,-1,-1,-1}};unordered_set<U,Hash>seen{start};seen.reserve(min(cap,20000));for(size_t i=0;i<q.size();++i){auto [s,d,par,u,v]=q[i];if(d>=maxdist)return {-2,(int)seen.size(),{}};for(U r=s&~g.frozen;r;r&=r-1){U x=r&-r;for(U b=(ALL^s)&~g.frozen;b;b&=b-1){U y=b&-b,t=s^x^y;if(seen.count(t))continue;int a=allowed(g,t);if(a<0)continue;if(!a){vector<int>fl{low(y),low(x)};for(int j=i;q[j].par>=0;j=q[j].par){fl.push_back(q[j].y);fl.push_back(q[j].x);}fl.push_back(first);reverse(fl.begin(),fl.end());return {d+1,(int)seen.size(),fl};}seen.insert(t);q.push_back({t,d+1,(int)i,low(x),low(y)});if((int)seen.size()>=cap)return {-2,(int)seen.size(),{}};}}}return {-1,(int)seen.size(),{}};}
Graph modules(int shape,array<int,3> len,int p,int q,int cap,int freeze){int t=accumulate(len.begin(),len.end(),0);N=4*t+6;R=2*t+4;B=N-R;assert(N<128);ALL=bit(N)-1;BASE=bit(R)-1;Graph g;int a[2][3]={{0,1,R},{2,3,R+1}};for(auto &u:a)for(int i=0;i<3;i++)for(int j=i+1;j<3;j++)g.edge(u[i],u[j]);for(int i=0;i<t;i++){int x=4+2*i,y=R+2+2*i;g.edge(x,x+1);for(int u=x;u<x+2;u++)for(int v=y;v<y+2;v++)g.edge(u,v);}
 auto chain=[&](int u,int v,int l,int&cur){if(freeze&&l==cap){int i=cur+cap/2-1;for(int j=i;j<=i+1;j++){int x=4+2*j,y=R+2+2*j;g.frozen|=bit(x)|bit(x+1)|bit(y)|bit(y+1);}}for(int i=0;i<l;i++){int w=R+2+2*cur++;g.edge(u,w);u=w+1;}g.edge(u,v);};int cur=0;
 if(shape==0){for(int i=0;i<3;i++)chain(a[0][i],a[1][(i+q)%3],len[i],cur);}else{chain(a[0][p],a[1][q],len[0],cur);chain(a[0][(p+1)%3],a[0][(p+2)%3],len[1],cur);chain(a[1][(q+1)%3],a[1][(q+2)%3],len[2],cur);}return g;}
bool valid(const Graph&g){for(int v=0;v<N;v++)if(g.has(v,v)||pc(g.a[v])!=3||pc(g.a[v]&(v<R?BASE:~BASE))>1)return false;return g.connected();}
int main(int argc,char**argv){int C=argc>1?atoi(argv[1]):4,cap=argc>2?atoi(argv[2]):20000;assert(C==4);int ct[10]={};int total=0;for(int l=0;l<=C;l++)for(int m=0;m<=C;m++)for(int k=0;k<=C;k++)for(int shape=0;shape<2;shape++)for(int p=0;p<(shape?3:1);p++)for(int q=0;q<3;q++){if(shape&&(m==0||k==0))continue;Graph g=modules(shape,{l,m,k},p,q,C,1);if(!valid(g))continue;total++;auto r=repair(g,cap);ct[max(0,r.distance+3)]++;cout<<shape<<","<<l<<","<<m<<","<<k<<","<<p<<","<<q<<","<<r.distance<<","<<r.visited;for(int x:r.flips)cout<<","<<x;cout<<"\n";if(r.distance<0||r.distance>4){cerr<<"FAILED "<<shape<<" "<<l<<","<<m<<","<<k<<" p,q="<<p<<","<<q<<" dist="<<r.distance<<"\n";return 1;}}cerr<<"total="<<total<<" counts ";for(int x:ct)cerr<<x<<",";cerr<<"\n";assert(total==936);return 0;}
