// Independent finite boundary proof for noncyclic 3-primary two-deletion designs.
// No automorphism reduction; full counts by character-order inversion, not insertion DP.
// g++ -O3 -std=c++17 odd3_all_directions_agent6.cpp -o check && ./check
#include <boost/multiprecision/cpp_int.hpp>
#include <algorithm>
#include <cassert>
#include <iostream>
#include <numeric>
#include <vector>
#include <cstdint>
using namespace std;
using Z=boost::multiprecision::cpp_int;
using Table=vector<vector<Z>>;
vector<int> divisors(int e){vector<int>d;for(int i=1;i<=e;i++)if(e%i==0)d.push_back(i);return d;}
struct Group {
 vector<int> m,stride,ds;vector<vector<int>> coords,sub,mul;int n=1,exp=1,K;
 Group(vector<int> factors):m(factors){
   for(int q:m){stride.push_back(n);n*=q;exp=lcm(exp,q);}K=(n-3)/2;
   ds=divisors(exp);coords.resize(n,vector<int>(m.size()));sub.resize(n,vector<int>(n));mul.resize(K+1,vector<int>(n));
   for(int x=0;x<n;x++)for(size_t i=0;i<m.size();i++)coords[x][i]=x/stride[i]%m[i];
   for(int x=0;x<n;x++)for(int y=0;y<n;y++)for(size_t i=0;i<m.size();i++)sub[x][y]+=(coords[x][i]-coords[y][i]+m[i])%m[i]*stride[i];
   for(int j=0;j<=K;j++)for(int y=0;y<n;y++)for(size_t i=0;i<m.size();i++)mul[j][y]+=(j*coords[y][i]%m[i])*stride[i];
 }
 Table full()const{
   // c_e(x) = sum of characters of exact order e at -x.
   // Sum_{d|e} c_d(x)=|G[e]| if x in eG, and 0 otherwise.
   vector<vector<int>> c(ds.size(),vector<int>(n));
   for(size_t h=0;h<ds.size();h++){
     int e=ds[h],g=1;for(int q:m)g*=gcd(e,q);
     for(int x=0;x<n;x++){
       bool in=true;for(size_t i=0;i<m.size();i++)if(coords[x][i]%gcd(e,m[i]))in=false;
       c[h][x]=in?g:0;
       for(size_t j=0;j<h;j++)if(e%ds[j]==0)c[h][x]-=c[j][x];
     }
   }
   Table A(K+1,vector<Z>(n));
   for(size_t h=0;h<ds.size();h++){
      int e=ds[h],s=n/e;Z C=1;
      for(int j=0;e*j<=K;j++){
        for(int x=0;x<n;x++)A[e*j][x]+=C*c[h][x];
        C=C*(s-j)/(j+1);
      }
   }
   Z C=1;for(int k=0;k<=K;k++){
     Z t=0;for(int x=0;x<n;x++){assert(A[k][x]%n==0);A[k][x]/=n;assert(A[k][x]>=0);t+=A[k][x];}
     assert(t==C);C=C*(n-k)/(k+1);
   }
   assert(A[0][0]==1);for(int x=1;x<n;x++)assert(A[0][x]==0);
   return A;
 }
 // Only deconvolution for two deletions; full table independent of subset insertion.
 Table remove(const Table& A,int y)const{
   Table B=A;
   for(int j=1;j<=K;j++)for(int x=0;x<n;x++){B[j][x]-=B[j-1][sub[x][y]];assert(B[j][x]>=0);}
   return B;
 }
 // Direct alternating forced-point sum, no third-deletion table.
 Z incidence(const Table& B,int k,int x,int y)const{
   Z r=0;
   for(int j=1;j<=k;j++){
     const Z& t=B[k-j][sub[x][mul[j][y]]];
     if(j%2)r+=t;else r-=t;
   }
   return r;
 }
};
uint64_t groups=0,dirs=0,profiles=0,positive=0,divisible=0,checked=0,survivors=0;
void check(vector<int> m){
 Group g(m);int n=g.n,K=g.K,v=n-2;auto A0=g.remove(g.full(),0);uint64_t d0=divisible,p0=profiles;groups++;
 for(int a=1;a<n;a++){
   dirs++;auto B=g.remove(A0,a);Z C=1;
   for(int k=0;k<=K;k++){
     Z total=0;for(int x=0;x<n;x++)total+=B[k][x];
     assert(total==C);C=C*(v-k)/(k+1);
     if(k<2)continue;
     for(int x=0;x<n;x++){
       profiles++;const Z& b=B[k][x];if(b==0)continue;positive++;
       Z kr=k*b;
       if(kr%v || kr*(k-1)%(v*(v-1)))continue;
       divisible++;Z r=kr/v;bool ok=true;
       for(int y=1;y<n;y++)if(y!=a){
         checked++;if(g.incidence(B,k,x,y)!=r){ok=false;break;}
       }
       if(ok){survivors++;cerr<<"UNRESOLVED "<<n<<" "<<a<<" "<<k<<" "<<x<<"\n";}
     }
   }
 }
 cout<<"n="<<n<<" factors=";for(int q:m)cout<<q<<",";cout<<" profiles="<<profiles-p0<<" divisible="<<divisible-d0<<endl;
}
void partitions(int rem,int lo,vector<int>& p,vector<vector<int>>& out){
 if(rem==0){out.push_back(p);return;}
 for(int j=lo;j<=rem;j++){p.push_back(j);partitions(rem-j,j,p,out);p.pop_back();}
}
void types(const vector<pair<int,int>>& primes,size_t i,vector<int>& factors){
 if(i==primes.size()){check(factors);return;}
 auto [p,e]=primes[i];vector<int> tmp;vector<vector<int>> ps;partitions(e,1,tmp,ps);
 for(const auto& part:ps){if(p==3&&part.size()<2)continue;size_t len=factors.size();for(int j:part){int q=1;for(int l=0;l<j;l++)q*=p;factors.push_back(q);}types(primes,i+1,factors);factors.resize(len);}
}
int main(){
 for(int n=9;n<243;n+=18){
   int rem=n;vector<pair<int,int>> primes;
   for(int p=3;p<=rem;p+=2)if(rem%p==0){int e=0;do{rem/=p;e++;}while(rem%p==0);primes.push_back({p,e});}
   assert(rem==1&&primes[0].first==3&&primes[0].second>=2);
   vector<int> factors;types(primes,0,factors);
 }
 cout<<"groups="<<groups<<" directions="<<dirs<<" profiles="<<profiles<<" positive="<<positive<<" divisible="<<divisible<<" singleton_tests="<<checked<<" survivors="<<survivors<<endl;
 assert(groups==20&&dirs==2320&&profiles==30787632&&survivors==0);
}
