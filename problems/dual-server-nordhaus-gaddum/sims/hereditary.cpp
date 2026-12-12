#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <cstdio>
#include <string>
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

// For an n-vertex graph, r(G)>=n-w is equivalent to W(G)<=w.
// W is induced-subgraph monotone. Therefore prune a graph if neither
// orientation of the target W caps remains possible at this order.
struct Cap {int x,y;};
bool qualifies(int a,int b,int n,const std::vector<Cap>&caps){int x=n-a,y=n-b;if(x>y)std::swap(x,y);for(auto c:caps)if(x<=c.x&&y<=c.y)return true;return false;}
int main(int argc,char **argv){
 int target=argc>1?std::atoi(argv[1]):11;assert(target>=11&&target<=MAXN);
 int M=3*(target-1); if(argc>2)M=std::atoi(argv[2]);
 std::vector<Cap> caps;
 for(int b=2;b<=target;++b){int a=std::max(b,M/b+1);if(a<=target&&a+b<=target+2)caps.push_back({target-a,target-b});}
 // Remove dominated cap pairs (smaller caps are subsets).
 std::vector<Cap> cc;for(auto c:caps){bool dom=false;for(auto d:caps)if(d.x>=c.x&&d.y>=c.y&&(d.x>c.x||d.y>c.y))dom=true;if(!dom)cc.push_back(c);}caps=cc;
 std::cerr<<"target="<<target<<" M="<<M<<" caps=";for(auto c:caps)std::cerr<<c.x<<","<<c.y<<";";std::cerr<<std::endl;
 std::vector<U> prev{0};
 for(int n=2;n<=target;++n){auto st=std::chrono::steady_clock::now();std::unordered_set<U> seen;int shift=(n-1)*(n-2)/2;
  for(U g:prev)for(U s=0;s<(1u<<(n-1));++s)seen.insert(canon(g|(s<<shift),n));
  std::vector<U> cur;cur.reserve(seen.size());std::map<std::pair<int,int>,size_t> hist;int best=0;U witness=0;size_t exceeding=0;for(U g:seen){int a=r(g,n),b=r(fullkey(n)^g,n);if(a>b)std::swap(a,b);if(!qualifies(a,b,n,caps))continue;cur.push_back(g);++hist[{a,b}];if(a*b>best||(a*b==best&&g<witness)){best=a*b;witness=g;}if(a*b>M)++exceeding;}
  std::sort(cur.begin(),cur.end());std::cout<<"n="<<n<<" checked="<<seen.size()<<" kept="<<cur.size()<<" max="<<best<<" witness="<<witness<<" exceed_M="<<exceeding<<" hist=";for(auto [ab,count]:hist)std::cout<<ab.first<<","<<ab.second<<":"<<count<<";";std::cout<<" seconds="<<std::chrono::duration<double>(std::chrono::steady_clock::now()-st).count()<<std::endl;
  if(n==target-1){std::string name="parents_"+std::to_string(target)+"_"+std::to_string(M)+".bin";FILE *f=fopen(name.c_str(),"wb");assert(f);assert(fwrite(cur.data(),sizeof(U),cur.size(),f)==cur.size());fclose(f);}
  prev=std::move(cur);
 }
}
