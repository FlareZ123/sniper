// Exact GMP replay of Class 2 dominance-rectangle criterion.
// A positive union/intersection kernel is transformed first; the negative
// product is a rank-one outer product and can be subtracted only at the end.
#include <gmpxx.h>
#include <algorithm>
#include <cassert>
#include <chrono>
#include <iostream>
#include <numeric>
#include <vector>
#include <map>
#include <cstdint>
using namespace std;
struct Masks{
 vector<int> m;
 vector<pair<int,int>> ops;
 vector<mpz_class> sums;
};
int main(int argc,char**argv){
 int n=argc>1?atoi(argv[1]):10;
 assert(2<=n&&n<=15);
 int full=(1<<(n+1))-1, maxpow=n*(n+1)/2;
 int md=n*(n-1)+maxpow;
 mpz_class fact=1;for(int i=1;i<=n;++i)fact*=i;
 int b=2*mpz_sizeinbase(fact.get_mpz_t(),2)+md+2*(n+1)+3;
 mpz_class B=mpz_class(1)<<b,q=B+1;
 vector<mpz_class> pw(maxpow+1);pw[0]=1;
 for(int k=1;k<=maxpow;++k)pw[k]=pw[k-1]*q;
 vector<int> sw(full+1),cnt(full+1);
 for(int u=1;u<=full;++u){int i=__builtin_ctz(u);int v=u&(u-1);sw[u]=sw[v]+i;cnt[u]=cnt[v]+1;}
 vector<mpz_class> Q(full+1);
 int core=full^1^(1<<n);
 for(int u=0;u<=full;++u)if((u&core)==u){
   vector<mpz_class> v(1,1);
   for(int j=2;j<=n;++j){
     mpz_class W=0;for(auto &a:v)W+=a;
     vector<mpz_class> w(j);
     mpz_class tail=W;
     for(int k=0;k<j;++k){
       if(u>>(j-1)&1)w[k]=pw[k]*W;
       else w[k]=W+(pw[k]-1)*tail;
       if(k<int(v.size()))tail-=v[k];
     }
     v.swap(w);
   }
   for(auto&a:v)Q[u]+=a;
 }
 for(int u=0;u<=full;++u)if((u&core)!=u)Q[u]=Q[u&core];
 vector<Masks> masks(n+2);
 for(int r=1;r<=n+1;++r){
   vector<vector<int>> ts;
   for(int u=1;u<=full;++u)if(cnt[u]==r){
     vector<int> a;for(int j=0;j<=n;++j)if(u>>j&1)a.push_back(j);ts.push_back(a);
   }
   sort(ts.begin(),ts.end());
   map<int,int> idx;
   auto &m=masks[r];
   for(int i=0;i<int(ts.size());++i){
     int u=0;for(int j:ts[i])u|=1<<j;idx[u]=i;m.m.push_back(u);m.sums.push_back(Q[u]);
   }
   for(int j=0;j<r;++j)for(int i=int(ts.size())-1;i>=0;--i){
     int a=ts[i][j];
     if(a+1<(j+1<r?ts[i][j+1]:n+1)){
       int v=m.m[i]^(1<<a)^(1<<(a+1));auto it=idx.find(v);assert(it!=idx.end());
       m.ops.push_back({i,it->second});
     }
   }
   for(auto [i,j]:m.ops)m.sums[i]+=m.sums[j];
 }
 mpz_class sig=0;
 for(int j=0;j<=md;++j)mpz_setbit(sig.get_mpz_t(),size_t(j)*b+b-1);
 long long total=0;
 auto start=chrono::steady_clock::now();
 int rlo=argc>2?atoi(argv[2]):1, rhi=argc>3?atoi(argv[3]):n+1;
 for(int r=rlo;r<=rhi;++r){
   auto &R=masks[r];size_t nr=R.m.size();
   for(int s=r;s<=n+1;++s){
     auto &S=masks[s];size_t ns=S.m.size();
     vector<mpz_class> A(nr*ns);
     for(size_t i=0;i<nr;++i)for(size_t j=0;j<ns;++j){
       int u=R.m[i],v=S.m[j];
       A[i*ns+j]=Q[u|v]*pw[sw[u&v]];
     }
     for(auto [i,j]:R.ops)for(size_t k=0;k<ns;++k)A[i*ns+k]+=A[j*ns+k];
     for(size_t i=0;i<nr;++i){
       for(auto [j,k]:S.ops)A[i*ns+j]+=A[i*ns+k];
       mpz_class h,bits;
       for(size_t j=0;j<ns;++j){
         mpz_mul(h.get_mpz_t(),A[i*ns+j].get_mpz_t(),Q[0].get_mpz_t());
         mpz_submul(h.get_mpz_t(),R.sums[i].get_mpz_t(),S.sums[j].get_mpz_t());
         if(h<0){cerr<<"FAIL NEG "<<n<<" "<<r<<" "<<s<<" "<<R.m[i]<<" "<<S.m[j]<<endl;return 1;}
         mpz_and(bits.get_mpz_t(),h.get_mpz_t(),sig.get_mpz_t());
         if(bits!=0){cerr<<"FAIL DIGIT "<<n<<" "<<r<<" "<<s<<" "<<R.m[i]<<" "<<S.m[j]<<endl;return 1;}
       }
     }
     total+=nr*ns;
     cout<<n<<" "<<r<<" "<<s<<" "<<nr*ns<<" PASS "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;
   }
 }
 cout<<"PASS "<<n<<" "<<total<<" b="<<b<<endl;
}
