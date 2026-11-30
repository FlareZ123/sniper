// Exact compatibility graph of long insertion-square witnesses.
// C++17; optional -march=native -fopenmp. Assertions enabled.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <cstring>
#include <iostream>
#include <numeric>
#include <vector>
#ifdef __AVX512BW__
#include <immintrin.h>
#endif
using namespace std;
using U=__uint128_t;using u64=uint64_t;
constexpr int M=128;
struct Node{int a,p,b,c;array<unsigned char,M> cls{};vector<pair<unsigned char,unsigned char>> eq;};
vector<Node> vs;
struct DSU{array<unsigned char,M>d{};DSU(int n){for(int i=0;i<n;++i)d[i]=i;}DSU(const Node&v){d=v.cls;}int root(int a){while(a!=d[a]){d[a]=d[d[a]];a=d[a];}return a;}void merge(int a,int b){a=root(a);b=root(b);if(a!=b)d[b]=a;}void classes(int n){for(int i=0;i<n;++i)d[i]=root(i);}};
inline bool run(U x,int p){if(p==1)return x!=0;int len=1;U y=x;while(2*len<=p){y&=y>>len;len*=2;if(!y)return false;}if(p>len)y&=y>>(p-len);return y!=0;}
bool squarefree(const unsigned char* a,int n,int P){
#ifdef __AVX512BW__
  int t0=min(64,n),t1=max(0,n-64);u64 m0=t0==64?~0ull:(1ull<<t0)-1,m1=t1==64?~0ull:(1ull<<t1)-1;
  __m512i x0=_mm512_maskz_loadu_epi8(m0,a),x1=_mm512_maskz_loadu_epi8(m1,a+64);
  for(int p=1;p<=P&&2*p<=n;++p){int s=n-p,t0=min(64,s),t1=max(0,s-64);u64 m0=t0==64?~0ull:(1ull<<t0)-1,m1=t1==64?~0ull:(1ull<<t1)-1;
    auto y0=_mm512_maskz_loadu_epi8(m0,a+p),y1=_mm512_maskz_loadu_epi8(m1,a+p+64);
    U eq=U(_mm512_cmpeq_epi8_mask(x0,y0)&m0)|(U(_mm512_cmpeq_epi8_mask(x1,y1)&m1)<<64);
    if(run(eq,p))return false;
  }return true;
#else
  for(int p=1;p<=P&&2*p<=n;++p){int r=0;for(int i=p;i<n;++i){r=a[i]==a[i-p]?r+1:0;if(r>=p)return false;}}return true;
#endif
}
int oldpos(int i,int b){assert(i!=b);return i-(i>b);}
int sign(const Node&v){return v.b<v.a+v.p?1:-1;}
void inserted(const Node&v,const unsigned char*a,int n,unsigned char*t){memcpy(t,a,v.b);t[v.b]=a[v.c];memcpy(t+v.b+1,a+v.b,n-v.b);}
bool minimal(const Node&v,const unsigned char*a,int n){unsigned char t[M+64]{};inserted(v,a,n,t);if(!squarefree(t,n+1,v.p-1))return false;int p=v.p;int lo=max(0,v.b-2*p+1),hi=min(v.b,n+1-2*p);for(int s=lo;s<=hi;++s){if(sign(v)==1){if(s<=v.a||v.b>=s+p)continue;}else{if(s>=v.a||v.b<s+p)continue;}if(memcmp(t+s,t+s+p,p)==0)return false;}return true;}
void generate(int n,int p0,int p1){vs.clear();for(int p=p0;p<=p1&&2*p-1<=n;++p)for(int a=0;a+2*p-1<=n;++a)for(int b=a;b<a+2*p;++b){if(b==a+p-1||b==a+p)continue;Node v;v.a=a;v.p=p;v.b=b;v.c=oldpos(b<p+a?b+p:b-p,b);DSU d(n);for(int j=0;j<p;++j){int x=a+j,y=x+p;if(x==b||y==b)continue;int i=oldpos(x,b),k=oldpos(y,b);d.merge(i,k);v.eq.emplace_back(i,k);}d.classes(n);v.cls=d.d;if(squarefree(v.cls.data(),n,n/2)&&minimal(v,v.cls.data(),n))vs.push_back(move(v));}}
int phi(int p,int q){if(p==q)return p;if(p+1<q&&3*q<=4*p)return 4*p-3*q+2;if(4*p<3*q&&2*q<3*p)return 1;if(2*p<3*q&&q<p-1)return q;return 0;}
bool compatible(const Node&u,const Node&v,int n){if(sign(u)==sign(v)){int a=sign(u)==1?u.a:n-(u.a+2*u.p-1);int b=sign(v)==1?v.a:n-(v.a+2*v.p-1);if(a<=b&&phi(u.p,v.p)>b-a)return false;if(b<=a&&phi(v.p,u.p)>a-b)return false;}DSU d(u);for(auto [a,b]:v.eq)d.merge(a,b);d.classes(n);if(u.b==v.b&&d.d[u.c]==d.d[v.c])return false;if(!squarefree(d.d.data(),n,n/2))return false;if(!minimal(u,d.d.data(),n)||!minimal(v,d.d.data(),n))return false;return true;}
vector<vector<u64>> adj;int best;long long calls;vector<int>witness,stackv;
inline bool has(int u,int v){return adj[u][v/64]>>(v%64)&1;}
void search(vector<int> a,int size){++calls;if(size>best){best=size;witness=stackv;}if(size+(int)a.size()<=best)return;
 vector<int> ord,colors;int color=0;
 while(!a.empty()){++color;vector<int>left;vector<u64> blocked(adj[0].size());for(int u:a){if(!(blocked[u/64]>>(u%64)&1)){ord.push_back(u);colors.push_back(color);for(size_t i=0;i<blocked.size();++i)blocked[i]|=adj[u][i];}else left.push_back(u);}a.swap(left);}
 for(int i=(int)ord.size()-1;i>=0;--i){if(size+colors[i]<=best)return;int u=ord[i];vector<int>b;for(int j=0;j<i;++j)if(has(u,ord[j]))b.push_back(ord[j]);stackv.push_back(u);search(b,size+1);stackv.pop_back();}
}
void solve(int n,int p0,int p1){assert(n<M);generate(n,p0,p1);int N=vs.size();adj.assign(N,vector<u64>((N+63)/64));long long E=0;vector<int>degree(N);
#pragma omp parallel for schedule(dynamic,32) reduction(+:E)
 for(int i=0;i<N;++i)for(int j=0;j<i;++j)if(compatible(vs[i],vs[j],n)){adj[i][j/64]|=1ull<<(j%64);++E;}
 for(int i=0;i<N;++i)for(int k=0;k<(i+63)/64;++k){u64 b=adj[i][k];while(b){int j=k*64+__builtin_ctzll(b);b&=b-1;if(j<i){adj[j][i/64]|=1ull<<(i%64);++degree[i];++degree[j];}}}
 vector<int>a(N);iota(a.begin(),a.end(),0);sort(a.begin(),a.end(),[&](int i,int j){return degree[i]>degree[j];});best=0;calls=0;witness.clear();stackv.clear();if(N)search(a,0);cout<<n<<" "<<p0<<" "<<p1<<" vertices "<<N<<" edges "<<E<<" max "<<best<<" calls "<<calls<<" witness";for(int i:witness){auto&v=vs[i];cout<<" ("<<v.a<<","<<v.p<<","<<v.b<<")";}cout<<endl;}
int main(int argc,char**argv){assert(argc==5);int lo=atoi(argv[1]),hi=atoi(argv[2]),p=atoi(argv[3]),q=atoi(argv[4]);for(int n=lo;n<=hi;++n)solve(n,p,q);}
