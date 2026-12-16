#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <limits>
#include <map>
#include <unordered_set>
#include <utility>
#include <vector>
using U=uint64_t;
using Mask=uint16_t;
constexpr int MAXN=11;
using Adj=std::array<Mask,MAXN>;
struct Partition{std::array<Mask,MAXN> c{};int k=0;};
int pc(Mask x){return std::popcount(x);}
int first(Mask x){return std::countr_zero(x);}
U fullkey(int n){return (U(1)<<(n*(n-1)/2))-1;}
Adj adj(U g,int n){Adj a{};int b=0;for(int j=1;j<n;++j)for(int i=0;i<j;++i,++b)if(g>>b&1){a[i]|=1<<j;a[j]|=1<<i;}return a;}
// Canonical ordered equitable refinement: split each ordered cell by its
// vector of neighbor counts into all existing ordered cells. The packed
// count vector is injective (four bits per entry, n<=11).
Partition refine(const Adj &a,Partition p){
 for(;;){Partition q;for(int i=0;i<p.k;++i){Mask cell=p.c[i];std::array<std::pair<U,Mask>,MAXN> f{};int m=0;
  while(cell){int v=first(cell);cell&=cell-1;U s=0;for(int j=0;j<p.k;++j)s=(s<<4)|pc(a[v]&p.c[j]);f[m++]={s,Mask(1<<v)};}
  std::sort(f.begin(),f.begin()+m);U prev=0;for(int j=0;j<m;++j){if(j==0||f[j].first!=prev)q.c[q.k++]=f[j].second;else q.c[q.k-1]|=f[j].second;prev=f[j].first;}
 }if(q.k==p.k)return q;p=q;}
}
U canon_rec(const Adj &a,Partition p,int n){
 p=refine(a,p);if(p.k==n){U g=0;int b=0;for(int j=1;j<n;++j)for(int i=0;i<j;++i,++b)if(a[first(p.c[i])]&p.c[j])g|=U(1)<<b;return g;}
 int s=-1;for(int i=0;i<p.k;++i)if(pc(p.c[i])>1&&(s<0||pc(p.c[i])<pc(p.c[s])))s=i;
 U best=std::numeric_limits<U>::max();Mask todo=p.c[s],done=0;
 while(todo){int v=first(todo);Mask vb=1<<v;todo&=todo-1;bool twin=false;for(Mask d=done;d;d&=d-1){int w=first(d);Mask wb=1<<w;if(((a[v]^a[w])&~(vb|wb))==0){twin=true;break;}}if(twin)continue;done|=vb;
  Partition q;for(int i=0;i<p.k;++i){if(i==s){q.c[q.k++]=vb;q.c[q.k++]=p.c[i]^vb;}else q.c[q.k++]=p.c[i];}best=std::min(best,canon_rec(a,q,n));
 }return best;
}
U canon(U g,int n){Partition p;p.k=1;p.c[0]=(1<<n)-1;return canon_rec(adj(g,n),p,n);}
// For selected mask S, take one fixed vertex to be red (color symmetry).
// Every possible nonempty blue subset of S not containing that vertex is
// enumerated. Neighborhood union table makes each exact check bitwise.
int r(U g,int n){Adj a=adj(g,n);Mask all=(1<<n)-1;std::array<Mask,1<<MAXN> N{};for(int s=1;s<=all;++s)N[s]=N[s&(s-1)]|a[first(s)];
 for(int k=2;k<n;++k){for(unsigned S=(1u<<k)-1;S<=all;){Mask W=all^S;bool possible=true;for(Mask w=W;w;w&=w-1)if(pc(a[first(w)]&S)<2){possible=false;break;}
   if(possible){Mask T=S&(S-1);for(Mask B=T;B;B=(B-1)&T){Mask R=S^B;if((W&~N[R])==0&&(W&~N[B])==0)return k;}}
   unsigned low=S&-S,hi=S+low;S=hi|(((hi^S)>>2)/low);
 }}return n;
}
int main(int argc,char **argv){int maxn=argc>1?std::atoi(argv[1]):9;assert(2<=maxn&&maxn<=MAXN);std::vector<U> prev{0};std::array<size_t,12> known{1,1,2,4,11,34,156,1044,12346,274668,12005168,1018997864};
 for(int n=2;n<=maxn;++n){auto st=std::chrono::steady_clock::now();std::unordered_set<U> seen;seen.reserve(known[n]);int shift=(n-1)*(n-2)/2;for(U g:prev)for(U s=0;s<(1u<<(n-1));++s)seen.insert(canon(g|(s<<shift),n));assert(seen.size()==known[n]);std::vector<U> cur(seen.begin(),seen.end());std::sort(cur.begin(),cur.end());std::map<std::pair<int,int>,size_t> hist;int best=0;U witness=0;size_t exceeding=0;for(U g:cur){int a=r(g,n),b=r(fullkey(n)^g,n);if(a>b)std::swap(a,b);++hist[{a,b}];if(a*b>best){best=a*b;witness=g;}if(a*b>3*(n-1))++exceeding;}
 std::cout<<"n="<<n<<" graphs="<<cur.size()<<" max="<<best<<" witness="<<witness<<" exceed_star="<<exceeding<<" hist=";for(auto [ab,count]:hist)std::cout<<ab.first<<","<<ab.second<<":"<<count<<";";std::cout<<" seconds="<<std::chrono::duration<double>(std::chrono::steady_clock::now()-st).count()<<std::endl;prev=std::move(cur);
 }
}
