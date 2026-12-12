// Exact finite five-run rectification for odd-II endpoints below 10000.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdio>
#include <cstdlib>
#include <cstdint>
using I=int64_t;
struct R{int a,b;};
struct U{std::array<R,8> v{};int n=0,total=0;void add(int a,int b){assert(a<=b);int i=0;while(i<n&&v[i].b<a-1)++i;int j=i;while(j<n&&v[j].a<=b+1){a=std::min(a,v[j].a);b=std::max(b,v[j].b);total-=v[j].b-v[j].a+1;++j;}if(i==j){assert(n<8);for(int k=n;k>i;--k)v[k]=v[k-1];++n;}else{for(int k=j;k<n;++k)v[i+1+k-j]=v[k];n-=j-i-1;}v[i]={a,b};total+=b-a+1;assert(n<=8);}};
void fold(U& u,int lo,int hi,int N){int M=2*N+1;assert(lo>=0&&hi<M);if(hi<=N)u.add(lo,hi);else if(lo>N)u.add(M-hi,M-lo);else u.add(std::min(lo,M-hi),N);}
bool rect(int N,int r,int l,int j,int t,int a,int b){int M=2*N+1;R runs[4]={{0,r},{a,a+l-1},{b,b+j-1},{N-t+1,N+t}};for(int q=1;q<=5;++q){bool ok=true;for(int i=0;i<4&&ok;++i){auto [lo,hi]=runs[i];if(lo>hi)continue;bool good=false;for(int w=0;w<=q;++w){if(4*q*lo>=(4*w-1)*M&&4*q*hi<=(4*w+1)*M){good=true;break;}}ok=good;}if(ok)return true;}return false;}
int main(int argc,char**argv){int kmin=argc>1?atoi(argv[1]):37,kmax=argc>2?atoi(argv[2]):99;I rows=0,partial=0,small=0;for(int k=kmin;k<=kmax;++k){if(k%2==0||k%3!=1)continue;int M=k*k+k+1;if(M>=10000)continue;int P=M/3,N=(P-1)/2;for(int w=k-1;w<=k;++w){int target=2*w+4;I one=0,two=0;for(int r=0;r<=w;++r)for(int l=0;l<=w-r;++l){int rem=w-r-l;for(int shape=0;shape<2;++shape){int t=shape?rem:0,j=shape?0:rem;if(!shape&&j&&!l)continue;if(!shape&&!j&&l==0&&r!=w)continue;if(shape&&!t)continue;int amin=l?r+2:0,amax=l?N-l-j-t:0;for(int a=amin;a<=amax;++a){int central=std::max({2*r,l-1,j-1,2*t-1});U base;base.add(0,central);if(l){fold(base,a-r,a+l+r-1,N);fold(base,2*a,2*(a+l-1),N);}if(t){fold(base,N-t+1-r,N+t+r,N);if(l)fold(base,a+N-t+1,a+N+t+l-1,N);}if(base.total>target){++partial;continue;}int bmin=j?a+l+1:0,bmax=j?N-j:0;for(int b=bmin;b<=bmax;++b){++rows;U u=base;if(j){fold(u,b-r,b+j+r-1,N);if(u.total>target)continue;fold(u,2*b,2*(b+j-1),N);if(u.total>target)continue;fold(u,a+b,a+b+l+j-2,N);if(u.total>target)continue;fold(u,b-a-l+1,b-a+j-1,N);}if(u.total>target)continue;++small;if(j)++two;else ++one;if(!rect(N,r,l,j,t,a,b)){printf("FAIL k%d w%d N%d r%d l%d j%d t%d a%d b%d count%d\n",k,w,N,r,l,j,t,a,b,u.total);return 1;}}}}}printf("k %d w %d small one %lld two %lld rows %lld partial %lld\n",k,w,(long long)one,(long long)two,(long long)rows,(long long)partial);fflush(stdout);}}printf("PASS rows %lld partial %lld small %lld\n",(long long)rows,(long long)partial,(long long)small);}
