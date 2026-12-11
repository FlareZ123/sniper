#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cmath>
#include <vector>
using namespace std;
using I=int64_t;
struct Word {int b,l,r; vector<int> inner;};
Word parse(int w){Word z;vector<int> g(1);int n=31-__builtin_clz((unsigned)w);for(int j=n-1;j>=0;--j)if((w>>j)&1)g.push_back(0);else ++g.back();z.b=g.size()-1;assert(z.b>=1);z.l=g.front();z.r=g.back();z.inner.assign(g.begin()+1,g.end()-1);assert(z.l<=5&&z.r<=5);return z;}
struct Edge{int i,r,b;I w;double priority;};
struct ReturnCuts {
 int n,f,K,limit; const int* words;const int* p;const double* x;
 array<vector<Edge>,6> e;I pw[11]{};vector<int> used,support;I* row;I rhs;int root,visits;int dist[6];
 ReturnCuts(int n_,int f_,const int* w_,const int* p_,const double* x_,int K_,int limit_):n(n_),f(f_),K(K_),limit(limit_),words(w_),p(p_),x(x_),used(n){assert(K<=10);int d=0;for(int j=0;j<=10;++j){assert(p[j]>=0);d+=p[j];}assert(d<=16&&d>0);pw[0]=1;for(int i=1;i<=K;++i)pw[i]=pw[i-1]*d;assert((__int128)pw[K]*(limit+1)*K*n<((__int128)1<<62));
  for(int i=0;i<n;++i){auto z=parse(words[i]);I w=1;for(int j:z.inner)w*=p[j];if(w==0||z.b>K)continue;for(int s=0;s<6;++s){I a=w*p[s+z.l];if(a>0&&(i<f||x[i-f]>1e-9))e[s].push_back({i,z.r,z.b,a,(i<f?1:x[i-f])*double(a)/pw[z.b]});}}
  for(auto& v:e)sort(v.begin(),v.end(),[](auto a,auto b){return a.priority>b.priority;});
 }
 void dfs(int s,int b,I w,double cost){if(visits++>=limit)return;
  for(const auto& z:e[s]){if(visits>=limit)return;int bb=b+z.b;if(bb>K)continue;if(z.r!=root&&bb+dist[z.r]>K)continue;bool fresh=z.i>=f&&!used[z.i];double c=cost+(fresh?1-x[z.i-f]:0);if(c>=1-1e-8)continue;if(fresh)support.push_back(z.i-f);++used[z.i];I ww=w*z.w;
   if(z.r==root){I weight=ww*pw[K-bb];rhs+=weight*(int(support.size())-1);for(int i:support)row[i]+=weight;}
   else dfs(z.r,bb,ww,c);
   --used[z.i];if(fresh)support.pop_back();
  }
 }
 int run(int r,I* row_,I* b){root=r;row=row_;fill(row,row+n-f,0);rhs=pw[K];visits=0;fill(dist,dist+6,1000);dist[r]=0;
  for(int k=0;k<6;++k)for(int s=0;s<6;++s)for(auto z:e[s])dist[s]=min(dist[s],z.b+dist[z.r]);
  dfs(r,0,1,0);*b=rhs;return visits;
 }
};
extern "C" int gap_return(int n,int f,const int* words,const int* p,const double* x,int K,int limit,int64_t* rows,int64_t* rhs){ReturnCuts E(n,f,words,p,x,K,limit);int v=0;for(int r=0;r<6;++r)v+=E.run(r,rows+r*(n-f),rhs+r);return v;}
