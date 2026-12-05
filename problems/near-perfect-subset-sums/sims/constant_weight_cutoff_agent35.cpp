#include <cassert>
#include <cstdint>
#include <cstdio>
#include <boost/multiprecision/cpp_int.hpp>
using boost::multiprecision::cpp_int;
using i64=long long;
cpp_int powi(cpp_int a,int n){cpp_int p=1;for(;n;n>>=1,a*=a)if(n&1)p*=a;return p;}
bool power_gt(i64 a,int n,__int128 threshold){__int128 p=1;while(n--){if(p>threshold/a)return true;p*=a;}return p>threshold;}
bool exact_bound(int m,int r,int w){
  i64 den=(i64)m*(r+1-w)+(i64)w*w;if(den<=0)return false;
  i64 K=(i64)m*(r+1)/den;
  int k=w-r,a=m-w+1;
  __int128 threshold=(__int128)2*(w+1)*K*K;
  if(power_gt(a/w,2*k,threshold))return true;
  return powi(a,2*k)>cpp_int(2)*(w+1)*K*K*powi(w,2*k);
}
bool small_r(int m,int r){
 int w=r+(i64)r*r/m;
 for(;w<=m/2;++w){if((i64)m*(r+1-w)+(i64)w*w<=0)break;if(exact_bound(m,r,w))return true;}
 return false;
}
int main(){
 // Analytic tail exact block base inequalities, all k beyond these bases follow by induction.
 assert(powi(30,6)*31*31*15>powi(5041*4,3));
 assert(powi(14,28)>2*powi(1024*15+1,3));
 assert(powi(6,118)>2*powi(256*60+1,3));
 assert(powi(2,472)>2*powi(64*237+1,3));
 // Middle regime: 11/9 exponent floor(m/20), compare to m+1.
 assert(powi(11,294)>cpp_int(20*295+1)*powi(9,294));
 assert(11*(20*295+1)>9*(20*296+1));
 // Near-central regime: compare 2^m/(m+1)^2 to m*8^floor(m/5)*(5/4)^m
 // Use integer blocks m=5k+u, with (4096/3125)^k > (13/10)^k.
 assert(4096*10>3125*13);
 assert(powi(13,100)>125*powi(101,3)*powi(10,100));
 assert(powi(13,1)*powi(101,3)>10*powi(102,3));
 int maxbad=0;long long n=0;for(int m=1000;m<15123;++m){int bad=0;
  for(int r=m/71+1;r<=m/4;++r){++n;if(!small_r(m,r)){maxbad=m;++bad;if(m>=5800)printf("residual %d %d\n",m,r);}}
  if(m%1000==0)printf("progress m=%d bad=%d maxbad=%d\n",m,bad,maxbad);
 }
 printf("tested %lld, maxbad=%d\n",n,maxbad);assert(maxbad==5892);
}
