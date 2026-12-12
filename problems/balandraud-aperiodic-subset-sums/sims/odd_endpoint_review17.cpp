// Independent endpoint enumeration: cyclic symmetric <=5-run envelopes.
// Direct bitwise OR of cyclic interval masks, not author folded-union code.
#include <algorithm>
#include <array>
#include <cassert>
#include <bitset>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <numeric>
#include <vector>
using U=uint64_t;
int F(int m){return 1+(m+1)*(m+1)/4;}
int T(int m){return m*(m+1)/2;}
int root(int n){int r=0;while((r+1)*(r+1)<=n)++r;return r;}
std::vector<int> primes(int n){std::vector<int> p;for(int l=2;l<=n;++l)if(n%l==0){p.push_back(l);while(n%l==0)n/=l;}return p;}
struct R{int c,u,l;};
struct E{
 int k,M,h,q,H,w,cap,L,lim;std::vector<int> ps;std::vector<R> runs;
 U rows=0,small=0,capbad=0,genbad=0,triangle=0,periodic=0,fail=0;
 std::bitset<1024> mask;
 E(int k_,int h_):k(k_),M(k*k+k+1),h(h_),q(M/h),H((h-1)/2),w((h+63)/64),cap(k),L(h-1),lim(4*k+3),ps(primes(M)){
  if(q>1){cap=0;while(F(cap+1)<h&&q*F(cap+1)<F(2*k))++cap;
   if(primes(h).size()==1&&primes(h)[0]==h)while(T(cap)+1>=h)--cap;
   for(int p:primes(h))L=std::min(L,h/p*(p==3?2:root(4*p-5)));
  }
  for(int x=0;x<M;++x)mask[x]=1;
 }
 int mod(int a,int b){a%=b;return a<0?a+b:a;}
 void add(int c,int u,int l){if(l>0)runs.push_back({c,mod(u,h),l});}
 void pair(int c,int u,int l){if(l<=0)return;add(c,u,l);add(c? q-c:0,-u-l+1-(c!=0),l);}
 void origin(int r,int t){runs.clear();add(0,-r,2*r+1);add(0,H-t+1,2*t);}
 bool doubles(){
  // Count only newly ORed bits in the occupied coset slices.
  U seen[1024];std::fill_n(seen,q*w,U(0));int total=0;
  auto put=[&](int c,int a,int b){ // half-open interval [a,b)
   while(a<b){int j=a/64,end=std::min(b,64*(j+1)),len=end-a;
    U s=(len==64?~U(0):(U(1)<<len)-1)<<(a%64);U &v=seen[c*w+j];
    total+=__builtin_popcountll(s&~v);v|=s;a=end;
   }
  };
  for(unsigned i=0;i<runs.size();++i)for(unsigned j=i;j<runs.size();++j){
   R a=runs[i],b=runs[j];int c=(a.c+b.c)%q,u=(a.u+b.u+(a.c+b.c)/q)%h,l=std::min(h,a.l+b.l-1);
   put(c,u,std::min(h,u+l));if(u+l>h)put(c,0,u+l-h);
   if(total>lim)return false;
  }return true;
 }
 std::bitset<1024> rot(const std::bitset<1024>&b,int a){return ((b<<a)|(b>>(M-a)))&mask;}
 void check(){++rows;if(!doubles())return;++small;
  std::bitset<1024> a;for(auto [c,u,l]:runs)for(int j=0;j<l;++j)a[c+q*((u+j)%h)]=1;
  assert(a.count()==unsigned(2*k+1)&&a[0]);int g=M;for(int j=1;j<M;++j){assert(a[j]==a[M-j]);if(a[j])g=std::gcd(g,j);}if(g!=1){++genbad;return;}
  for(int p:ps){int d=M/p;std::vector<int> c(d);for(int j=0;j<M;++j)if(a[j])++c[j%d];int b=p==3?2:root(4*p-5),ac=p==3?1:std::min(root(4*p-5)-1,(root(8*p-15)-1)/2);if(c[0]>2*ac+1){++capbad;return;}for(int j=1;j<d;++j)if(c[j]>b){++capbad;return;}}
  std::bitset<1024> b;b[0]=1;for(int j=1;j<=M/2;++j)if(a[j])b|=rot(b,j);
  if(b.count()>unsigned(T(k))){++triangle;return;}for(int p:ps)if(rot(b,M/p)==b){++periodic;return;}
  ++fail;std::printf("BAD k%d h%d subset sums %zu\n",k,h,b.count());std::fflush(stdout);
 }
 void unit(){
  // Choose occupied prefix r, occupied suffix t, and 0,1,2 interior
  // intervals of the positive half of the cyclic coordinates.
  for(int r=0;r<=k;++r)for(int t=0;t<=k-r;++t){int l=k-r-t;origin(r,t);
   if(!l){check();continue;}
   for(int a=r+2;a+l-1<=H-t-1;++a){origin(r,t);pair(0,a,l);check();}
   if(t)continue;
   for(int x=1;x<l;++x){int y=l-x;
    for(int a=r+2;a+x-1<=H-y-2;++a){origin(r,0);pair(0,a,x);auto base=runs;
     for(int b=a+x+1;b+y-1<=H-1;++b){runs=base;pair(0,b,y);check();}
    }
   }
  }
 }
 void outside_one(int r,int t,int l,int a,int n){
  origin(r,t);pair(0,a,l);auto base=runs;
  for(int c=1;c<=q/2;++c)for(int u=0;u<h;++u){runs=base;pair(c,u,n);check();}
 }
 void proper(){
  for(int r=0;r<=std::min(cap,k-1)&&2*r+1<h;++r){
   for(int t=0;t<=std::min(cap-r,k-r-1)&&r+t<=H-1;++t){int n=k-r-t;if(n<=L&&n<h)outside_one(r,t,0,0,n);}
   for(int l=1;l<=std::min(cap-r,k-r-1);++l){int n=k-r-l;if(n>L||n>=h)continue;for(int a=r+2;a+l-1<=H-1;++a)outside_one(r,0,l,a,n);}
   for(int n=1;n<k-r;++n){int l=k-r-n;if(n>L||l>L||n>=h||l>=h)continue;
    origin(r,0);auto base=runs;
    for(int c=1;c<=q/2;++c)for(int d=c;d<=q/2;++d){
     for(int u=0;u<h;++u){runs=base;pair(c,u,n);auto one=runs;
      if(c==d){if(n+l>L)continue;for(int gap=1;gap<=h-n-l-1;++gap){runs=one;pair(d,u+n+gap,l);check();}}
      else for(int v=0;v<h;++v){runs=one;pair(d,v,l);check();}
     }
    }
   }
  }
 }
 void run(){if(q==1)unit();else proper();std::printf("k%d M%d h%d rows%llu small%llu capbad%llu genbad%llu triangle%llu periodic%llu fail%llu\n",k,M,h,(unsigned long long)rows,(unsigned long long)small,(unsigned long long)capbad,(unsigned long long)genbad,(unsigned long long)triangle,(unsigned long long)periodic,(unsigned long long)fail);std::fflush(stdout);assert(fail==0);}
};
int main(int argc,char**argv){for(int k:{13,19,25,31}){if(argc>1&&k!=std::atoi(argv[1]))continue;int M=k*k+k+1;for(int h=7;h<=M;++h)if(M%h==0){if(argc>2&&h!=std::atoi(argv[2]))continue;E e(k,h);e.run();}}}
