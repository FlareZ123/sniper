// Exact cyclic triple convolution for the p=29 LPP trace-norm count.
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <algorithm>
using namespace std;
#ifdef ALT_MOD
constexpr int MOD=754974721,ROOT=11;
#else
constexpr int MOD=998244353,ROOT=3;
#endif
int power(int a,int e){int r=1;for(;e;e>>=1,a=(int)((int64_t)a*a%MOD))if(e&1)r=(int)((int64_t)r*a%MOD);return r;}
void ntt(vector<int>&a,bool inv){
 int n=a.size(); assert((MOD-1)%n==0);
 for(int i=1,j=0;i<n;++i){int bit=n>>1;for(;j&bit;bit>>=1)j^=bit;j^=bit;if(i<j)swap(a[i],a[j]);}
 for(int len=2;len<=n;len<<=1){int w0=power(ROOT,(MOD-1)/len);if(inv)w0=power(w0,MOD-2);
  for(int i=0;i<n;i+=len){int w=1;for(int j=0;j<len/2;++j){int u=a[i+j],v=(int)((int64_t)a[i+j+len/2]*w%MOD);int s=u+v,t=u-v;a[i+j]=s>=MOD?s-MOD:s;a[i+j+len/2]=t<0?t+MOD:t;w=(int)((int64_t)w*w0%MOD);}}
 }
 if(inv){int z=power(n,MOD-2);for(auto&v:a)v=(int)((int64_t)v*z%MOD);}
}
int main(){
 int p,q,m,L;cin>>p>>q>>m>>L;assert(p==29&&q==p*p*p&&m==q-1&&L==p*m);
 for(int j=2;(int64_t)j*j<=MOD;++j)assert(MOD%j!=0);
#ifdef ALT_MOD
 for(int l:{2,3,5})assert(power(ROOT,(MOD-1)/l)!=1);
#else
 for(int l:{2,7,17})assert(power(ROOT,(MOD-1)/l)!=1);
#endif
 assert(power(ROOT,MOD-1)==1);
 assert((int64_t)m*m<MOD);
 int n=1;while(n<3*L-2)n<<=1;vector<int>a(n);
 for(int i=0;i<m;++i){int j;cin>>j;assert(0<=j&&j<L&&j%m==i&&a[j]==0);a[j]=1;}
 vector<int>target(m);for(int i=0;i<m;++i){cin>>target[i];assert(0<=target[i]&&target[i]<L&&target[i]%m==i);}
 assert(cin);ntt(a,false);for(auto&v:a)v=(int)((int64_t)v*v%MOD*v%MOD);ntt(a,true);
 vector<int>c(L);for(int i=0;i<3*L-2;++i){int s=c[i%L]+a[i];c[i%L]=s>=MOD?s-MOD:s;}
 // Each coefficient is an ordinary nonnegative integer: for a fixed product, two factors determine the third.
 int64_t total=0,triples=0;for(int j=0;j<m;++j){int64_t sum=0;for(int t=0;t<p;++t)sum+=c[j+t*m];assert(sum==(int64_t)m*m);total+=sum;triples+=c[target[j]];}
 assert(total==(int64_t)m*m*m);
 int64_t base=3LL*m*(q/p),zeros=base+triples;assert(zeros%2==0);
 assert(triples==500183036274LL&&zeros==500244567198LL);
 cout<<"NTT length "<<n<<"; all product fibers verified; total triples "<<total<<"\n";
 cout<<"selected triples "<<triples<<"; base "<<base<<"; zeros per scalar period "<<zeros<<"; zeros per minimal paired period "<<zeros/2<<"\n";
}
