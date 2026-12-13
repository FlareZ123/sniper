// Heuristic target search, not an exhaustive nonexistence certificate.
#include <boost/graph/adjacency_list.hpp>
#include <boost/graph/boyer_myrvold_planar_test.hpp>
#include <array>
#include <vector>
#include <random>
#include <algorithm>
#include <iostream>
#include <unordered_set>
#include <chrono>
using namespace std;using G=boost::adjacency_list<boost::vecS,boost::vecS,boost::undirectedS>;
using T=array<int,3>; using H=vector<T>;using U=uint64_t;
int N;vector<T> tris;vector<array<int,2>> wheel[8];mt19937_64 rng;long long tests=0;
void print(const H&h,int mask){cout<<"mask="<<mask<<" H=";for(auto t:h)cout<<char('a'+t[0])<<char('a'+t[1])<<char('a'+t[2])<<" ";cout<<endl;}
bool valid(H &h){array<int,15> d{};bool pair[15][15]{};for(auto&t:h){sort(t.begin(),t.end());if(t[0]==t[1]||t[1]==t[2])return false;for(int x:t)if(++d[x]>(x<6?2:3))return false;for(int i=0;i<3;i++)for(int j=i+1;j<3;j++){if(pair[t[i]][t[j]])return false;pair[t[i]][t[j]]=1;}}sort(h.begin(),h.end());for(int i=0;i<6;i++)if(d[i]==0)return false;return true;}
bool connected(const H&h){array<int,15> p;for(int i=0;i<N;i++)p[i]=i;auto root=[&](int a){while(a!=p[a])a=p[a];return a;};for(auto t:h){p[root(t[0])]=root(t[1]);p[root(t[0])]=root(t[2]);}for(int i=1;i<6;i++)if(root(i)!=root(0))return false;return true;}
void init(int n){N=n;tris.clear();for(int i=0;i<N;i++)for(int j=i+1;j<N;j++)for(int k=j+1;k<N;k++)tris.push_back({i,j,k});for(int s=0;s<8;s++){vector<int>b;for(int i=0;i<3;i++){int x=(s>>i)&1;b.push_back(2*i+x);b.push_back(2*i+(x^1));}for(int i=0;i<6;i++){wheel[s].push_back({b[i],b[(i+1)%6]});wheel[s].push_back({N,b[i]});}}}
bool check(const H& h,int s,int cs){G g(N+1);bool seen[16][16]{};auto add=[&](int a,int b){if(seen[a][b])return;seen[a][b]=seen[b][a]=1;add_edge(a,b,g);};for(auto e:wheel[s])add(e[0],e[1]);for(auto t:h){int c=cs%3;cs/=3;add(t[c],t[(c+1)%3]);add(t[c],t[(c+2)%3]);}++tests;return boost::boyer_myrvold_planarity_test(g);}
U hashh(const H&h){U z=0;for(auto t:h){U q=t[0]*N*N+t[1]*N+t[2];z=(z^q)*0x9e3779b97f4a7c15ULL;}return z;}
H randomH(int m){H h;array<int,15>d{};bool pair[15][15]{};for(int i=0;i<m;i++){vector<T> c;for(auto t:tris){bool ok=true;for(int x:t)if(d[x]>=(x<6?2:3))ok=false;for(int j=0;j<3;j++)for(int k=j+1;k<3;k++)if(pair[t[j]][t[k]])ok=false;if(ok)c.push_back(t);}if(c.empty())return {};auto t=c[rng()%c.size()];for(int x:t)++d[x];for(int j=0;j<3;j++)for(int k=j+1;k<3;k++)pair[t[j]][t[k]]=1;h.push_back(t);}return h;}
H mutate(H h){int mode=rng()%5;if(mode==0&&h.size()>3){h.erase(h.begin()+rng()%h.size());}else if(mode==1&&h.size()<8){h.push_back(tris[rng()%tris.size()]);}else if(mode==2){int i=rng()%h.size(),j=rng()%h.size(),a=rng()%3,b=rng()%3;swap(h[i][a],h[j][b]);}else{int i=rng()%h.size(),j=rng()%3;h[i][j]=rng()%N;}return h;}
bool state(const H&h,int s){int K=1;for(int i=0;i<(int)h.size();i++)K*=3;int c0=rng()%K;for(int j=0;j<K;j++)if(check(h,s,(c0+j)%K))return true;return false;}
int main(int argc,char**argv){if(argc<4){cerr<<"usage: n m seconds [seed]\n";return 1;}int n=atoi(argv[1]),m=atoi(argv[2]),seconds=atoi(argv[3]);if(n<6||n>15||m<1||m>8)return 1;rng.seed(argc>4?atoll(argv[4]):43);init(n);auto begin=chrono::steady_clock::now();unordered_set<U>seen;vector<H>pool;int best=-1;long long ct=0;int hist[5]{};while(chrono::duration<double>(chrono::steady_clock::now()-begin).count()<seconds){H h=(pool.empty()||rng()%8==0)?randomH(m):mutate(pool[rng()%pool.size()]);if(h.empty()||!valid(h)||!connected(h)||!seen.insert(hashh(h)).second)continue;int s=0;int score=0;if(!state(h,0)){score=1;for(int b:{1,2,4})if(state(h,b)){score++;s|=1<<b;}}++hist[score];++ct;if(score>best){best=score;print(h,s);}if(score==4){int mask=0;for(int i=0;i<8;i++)if(state(h,i))mask|=1<<i;cout<<"FOUND ";print(h,mask);return 0;}if(score>=3){if(pool.size()<100)pool.push_back(h);else pool[rng()%pool.size()]=h;}if(ct%1000==0){cerr<<"ct="<<ct<<" tests="<<tests<<" hist=";for(int i:hist)cerr<<i<<",";cerr<<" pool="<<pool.size()<<endl;}}
 cerr<<"done ct="<<ct<<" tests="<<tests<<" hist=";for(int i:hist)cerr<<i<<",";cerr<<" pool="<<pool.size()<<endl;}
