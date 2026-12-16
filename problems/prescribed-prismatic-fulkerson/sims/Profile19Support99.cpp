// A99 structured length-19 certificate. Inputs: normalized bad paired boundaries,
// all rooted oriented non-Tait permutations on their complementary labels.
#include <array>
#include <vector>
#include <fstream>
#include <iostream>
#include <cassert>
#include <cstdint>
#include <algorithm>
#include <numeric>
#include <chrono>
using namespace std;
constexpr int N=19;using U=uint32_t;using A=array<int,N>;constexpr U FULL=(1u<<N)-1;
struct Boundary {int p,q;vector<int> b;};
vector<Boundary> loadbound(const string& path,int w){ifstream f(path);assert(f);vector<Boundary>a;int p,q;while(f>>p>>q){vector<int>b(w);for(int&v:b)f>>v;a.push_back({p,q,b});}return a;}
vector<vector<int>> loadperm(const string& path,int m){ifstream f(path);assert(f);vector<vector<int>>a;int v;while(f>>v){vector<int>p(m);p[0]=v;for(int i=1;i<m;i++)f>>p[i];a.push_back(p);}return a;}
vector<vector<int>> comps(int k,int m,int flags){vector<vector<int>>out;vector<int>a(k);auto rec=[&](auto&&self,int i,int left)->void{int l=1-(flags>>i&1);if(i==k-1){if(left>=l&&(left-l)%2==0){a[i]=left;out.push_back(a);}return;}for(int z=l;z<=left;z+=2){a[i]=z;self(self,i+1,left-z);}};rec(rec,0,m);return out;}
A makeR(int w,const vector<int>&a){A R{};int j=0,c=w;for(int i=0;i<w/2;i++){R[j++]=2*i;R[j++]=2*i+1;for(int k=0;k<a[i];k++)R[j++]=c++;}assert(j==N&&c==N);return R;}
// b skeleton uses negative entry -1-k for kth complementary label.
A makeSkeleton(const Boundary&bd,const vector<int>&a){A B{};int j=0,c=0;for(int i=0;i<(int)a.size();i++){B[j++]=bd.b[2*i];B[j++]=bd.b[2*i+1];for(int k=0;k<a[i];k++)B[j++]=-1-c++;}assert(j==N);return B;}
A makeB(const A&s,const vector<int>&p,int w){A B{};for(int i=0;i<N;i++)B[i]=s[i]>=0?s[i]:w+p[-1-s[i]];return B;}
struct RData{A R;array<U,N>r{};array<array<int,2>,N>nb{};RData(A x):R(x){for(int i=0;i<N;i++){int v=R[i],u=R[(i+N-1)%N],w=R[(i+1)%N];r[v]=(1u<<u)|(1u<<w);nb[v]={u,w};}}};
struct BData{A B;array<U,N>b{};array<array<int,2>,N>nb{};BData(A x):B(x){for(int i=0;i<N;i++){int v=B[i],u=B[(i+N-1)%N],w=B[(i+1)%N];b[v]=(1u<<u)|(1u<<w);nb[v]={u,w};}}};
bool commonEdge(const RData&r,const A&B){for(int i=0;i<N;i++)if(r.r[B[i]]>>(B[(i+1)%N])&1)return true;return false;}
bool common4(const RData&r,const BData&b){for(int i=0;i<N;i++){int u=r.R[i],v=r.R[(i+1)%N];U a=r.r[b.nb[u][0]]|r.r[b.nb[u][1]];if(a&b.b[v])return true;}return false;}
// A simple alternating 8-cycle gives a common physically matched support.
bool common8(const RData&r,const BData&b){for(int s=0;s<N;s++){auto dfs=[&](auto&&self,int u,U seen,int d)->bool{if(d==7)return b.b[u]>>s&1;auto &nb=(d%2==0?r.nb[u]:b.nb[u]);for(int v:nb)if(v>s&&!(seen>>v&1)&&self(self,v,seen|(1u<<v),d+1))return true;return false;};if(dfs(dfs,s,1u<<s,0))return true;}return false;}
// A common 2, 4 or 8 support is sufficient. No fallback or heuristics.
int check(const RData&r,const A&B){if(commonEdge(r,B))return 0;BData b(B);if(common4(r,b))return 1;if(common8(r,b))return 2;return 3;}
int main(int argc,char**argv){assert(argc>=5);int w=atoi(argv[1]);auto bd=loadbound(argv[2],w);auto ps=loadperm(argv[3],N-w);int lo=atoi(argv[4]),hi=argc>=6?atoi(argv[5]):bd.size();assert(lo>=0&&lo<=hi&&hi<=(int)bd.size());int pl=argc>=7?atoi(argv[6]):0,pr=argc>=8?atoi(argv[7]):ps.size();assert(pl>=0&&pl<=pr&&pr<=(int)ps.size());uint64_t total[4]={};auto start=chrono::steady_clock::now();for(int z=lo;z<hi;z++){auto &d=bd[z];auto rc=comps(w/2,N-w,d.p),bc=comps(w/2,N-w,d.q);uint64_t counts[4]={};for(auto&a:rc){RData r(makeR(w,a));for(auto&c:bc){A s=makeSkeleton(d,c);for(int x=pl;x<pr;x++){A B=makeB(s,ps[x],w);int q=check(r,B);counts[q]++;if(q==3){cerr<<"FAIL boundary "<<z<<" perm "<<x<<" R ";for(int v:r.R)cerr<<v<<",";cerr<<" B ";for(int v:B)cerr<<v<<",";cerr<<endl;return 1;}}}}cout<<z;for(int i=0;i<4;i++){cout<<" "<<counts[i];total[i]+=counts[i];}cout<<endl;}cout<<"TOTAL";for(auto q:total)cout<<" "<<q;cout<<" seconds "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;}
