#include <algorithm>
#include <array>
#include <bitset>
#include <cassert>
#include <cstdio>
#include <cstdlib>
#include <cstdint>
#include <numeric>
#include <vector>
using I=int64_t;
int root(int n){assert(n>=0);int r=0;while((r+1)*(r+1)<=n)++r;return r;}
int F(int m){return 1+(m+1)*(m+1)/4;}
int T(int s){return s*(s+1)/2;}
int mod(int a,int m){a%=m;return a<0?a+m:a;}
std::vector<int> primes(int M){std::vector<int> p;for(int l=2;l<=M;++l)if(M%l==0){p.push_back(l);while(M%l==0)M/=l;}return p;}
struct R{int a,b;};
struct U{std::array<R,16> v{};int n=0,total=0;void add(int a,int b){assert(a<=b);int i=0;while(i<n&&v[i].b<a-1)++i;int j=i;while(j<n&&v[j].a<=b+1){a=std::min(a,v[j].a);b=std::max(b,v[j].b);total-=v[j].b-v[j].a+1;++j;}if(i==j){assert(n<16);for(int k=n;k>i;--k)v[k]=v[k-1];++n;}else{for(int k=j;k<n;++k)v[i+1+k-j]=v[k];n-=j-i-1;}v[i]={a,b};total+=b-a+1;assert(n<=16);}};
void fold(U& u,int lo,int hi,int N){int M=2*N+1;assert(lo>=0&&hi<M);if(hi<=N)u.add(lo,hi);else if(lo>N)u.add(M-hi,M-lo);else u.add(std::min(lo,M-hi),N);}
using Bits=std::bitset<1024>;
struct Run{int start,len;};
struct Enum{
 int k,M,h,q,limit,ocap,L;std::vector<int> ps;Bits mask;I rows=0,small=0,aper=0,bad=0,capbad=0,partial=0;std::vector<Run> runs;
 Enum(int k_,int h_):k(k_),M(k*k+k+1),h(h_),q(M/h),limit(4*k+3),ocap(2*k+1),L(2*k),ps(primes(M)){for(int i=0;i<M;++i)mask.set(i);if(q>1){int B=std::min(h-1,(F(2*k)-1)/q);int a=root(4*B-1)-1;auto p=primes(h);if(p.size()==1&&p[0]==h)a=std::min(a,(root(8*h-15)-1)/2);ocap=2*a+1;L=h;for(int l:p)L=std::min(L,l==3?h/3+1:h/l*root(4*l-5));}}
 Bits rot(const Bits&x,int a){return ((x<<a)|(x>>(M-a)))&mask;}
 void add(int start,int len){if(len)runs.push_back({mod(start,M),len});}
 void pair(int start,int len){if(len){add(start,len);add(-start-(len-1)*q,len);}}
 void origin(int r,int l,int t,int a){runs.clear();add(-r*q,2*r+1);pair(a*q,l);add(((h-1)/2-t+1)*q,2*t);}
 bool doubling(){std::array<int,15> cs{};std::array<U,15> us{};int n=0,total=0;for(size_t i=0;i<runs.size();++i)for(size_t j=i;j<runs.size();++j){int x=mod(runs[i].start+runs[j].start,M),c=x%q,t=x/q,len=std::min(h,runs[i].len+runs[j].len-1);int z=0;while(z<n&&cs[z]!=c)++z;if(z==n){assert(n<15);cs[n++]=c;}auto&u=us[z];total-=u.total;if(t+len<=h)u.add(t,t+len-1);else{u.add(t,h-1);u.add(0,t+len-h-1);}total+=u.total;if(total>limit)return false;}return true;}
 void check(bool pre=false){++rows;if(!pre&&!doubling())return;++small;Bits A;for(auto [x,len]:runs)for(int i=0;i<len;++i)A.set(mod(x+i*q,M));assert(A.count()==2*k+1&&A[0]);int g=M;for(int x=1;x<M;++x){assert(A[x]==A[M-x]);if(A[x])g=std::gcd(g,x);}if(g!=1)return;
 for(int l:ps){int d=M/l;std::vector<int> c(d);for(int x=0;x<M;++x)if(A[x])++c[x%d];int b=l==3?2:root(4*l-5);int ac=l==3?1:std::min(root(4*l-5)-1,(root(8*l-15)-1)/2);if(c[0]>2*ac+1){++capbad;return;}for(int i=1;i<d;++i)if(c[i]>b){++capbad;return;}}
 Bits y;y.set(0);for(int x=1;x<=M/2;++x)if(A[x])y|=rot(y,x);if(y.count()>T(k))return;for(int p:ps)if(rot(y,M/p)==y)return;++aper;++bad;printf("BAD k%d h%d size%zu runs",k,h,y.count());for(auto [a,b]:runs)printf(" %d:%d",a,b);puts("");fflush(stdout);
 }
 void unit(){int N=M/2,w=k,target=2*k+2;for(int r=0;r<=w;++r)for(int l=0;l<=w-r;++l){int rem=w-r-l;for(int shape=0;shape<2;++shape){int t=shape?rem:0,j=shape?0:rem;if(!shape&&j&&!l)continue;if(!shape&&!j&&l==0&&r!=w)continue;if(shape&&!t)continue;int amin=l?r+2:0,amax=l?N-l-j-t:0;if(r+t>N-1&&t)continue;for(int a=amin;a<=amax;++a){int central=std::max({2*r,l-1,j-1,2*t-1});U base;base.add(0,central);if(l){fold(base,a-r,a+l+r-1,N);fold(base,2*a,2*(a+l-1),N);}if(t){fold(base,N-t+1-r,N+t+r,N);if(l)fold(base,a+N-t+1,a+N+t+l-1,N);}if(base.total>target){++partial;continue;}int bmin=j?a+l+1:0,bmax=j?N-j:0;for(int b=bmin;b<=bmax;++b){U u=base;if(j){fold(u,b-r,b+j+r-1,N);if(u.total>target){++partial;continue;}fold(u,2*b,2*(b+j-1),N);if(u.total>target){++partial;continue;}fold(u,a+b,a+b+l+j-2,N);if(u.total>target){++partial;continue;}fold(u,b-a-l+1,b-a+j-1,N);}if(u.total>target){++partial;continue;}origin(r,l,t,a);pair(b,j);check(true);}}}}}
 void proper(){int N=h/2;assert(q>1&&h>=7);for(int r=0;2*r+1<h&&r<k&&2*r+1<=ocap;++r){
 for(int mode=0;mode<3;++mode)for(int x=mode?1:0;x<=(mode?k-r-1:0)&&2*(r+x)+1<=ocap;++x){int b=k-r-x;if(b<1||b>L||b>=h)continue;if(mode==1&&r+x>N-1)continue;int amin=mode==2?r+2:0,amax=mode==2?N-x:0;for(int a=amin;a<=amax;++a){origin(r,mode==2?x:0,mode==1?x:0,a);auto base=runs;for(int c=1;c<=q/2;++c)for(int t=0;t<h;++t){runs=base;pair(c+t*q,b);check();}}}
 int w=k-r;for(int b=1;b<w;++b){int d=w-b;if(b>L||d>L||b>=h||d>=h)continue;origin(r,0,0,0);auto base=runs;for(int c=1;c<=q/2;++c)for(int e=c;e<=q/2;++e){if(c==e){if(w>L||w>h-2)continue;for(int t=0;t<h;++t)for(int gap=1;gap<=h-w-1;++gap){runs=base;pair(c+t*q,b);pair(c+mod(t+b+gap,h)*q,d);check();}}else for(int t=0;t<h;++t)for(int u=0;u<h;++u){runs=base;pair(c+t*q,b);pair(e+u*q,d);check();}}}
 }}
 void run(){if(q==1)unit();else proper();printf("k%d M%d h%d rows%lld partial%lld small%lld capbad%lld aperbad%lld\n",k,M,h,(long long)rows,(long long)partial,(long long)small,(long long)capbad,(long long)bad);fflush(stdout);assert(bad==0);}
};
int main(int argc,char**argv){for(int k: {13,19,25,31}){if(argc>1&&k!=atoi(argv[1]))continue;int M=k*k+k+1;for(int h=7;h<=M;++h)if(M%h==0){Enum E(k,h);E.run();}}}
