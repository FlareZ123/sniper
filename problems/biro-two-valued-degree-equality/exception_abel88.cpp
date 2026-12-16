// Exact scalar Abel sieve for Biro full-group exceptional primes.
// g++ -O3 -std=c++17 exception_abel88.cpp -o abel
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <algorithm>
#include <cstdlib>
using namespace std; using I=int64_t;
bool prime(int p){if(p<2)return false;for(int q=2;I(q)*q<=p;q++)if(p%q==0)return false;return true;}
struct Field{
 int p;vector<int> inv;
 explicit Field(int p):p(p),inv(p){inv[1]=1;for(int i=2;i<p;i++)inv[i]=(p-I(p/i)*inv[p%i]%p)%p;}
 int mod(I x)const{x%=p;return x<0?x+p:x;}
 vector<int> series(int m,int N)const{
   assert(0<m&&m<p&&N<p);vector<int> v(N+1);v[0]=p-inv[m];
   for(int n=0;n<N;n++){
     I sum=0;
     for(int i=1;i<=n/2;i++)sum+=2*I(v[i])*v[n+1-i];
     if(n%2)sum+=I(v[(n+1)/2])*v[(n+1)/2];
     int term=mod(I(n+1)*inv[2]%p*mod(sum));
     int f=mod(16*I(term)+35*I(v[n])+(n==1?18:0)-(n==0?18:0));
     v[n+1]=mod(I(m)*inv[16]%p*inv[n+1]%p*f);
   }
   return v;
 }
 int branch(int e,int k)const{
   int m=e+k,b=(8*e+3-k)/2,s=b-m;
   assert(s>=e+2&&s<p&&m<p);
   int l=min(m,s); assert(k>=3 && l>=e+2);
   int N=min(l,e+4);auto v=series(m,N);
   if(v[e+1]==0||any_of(v.begin()+e+2,v.end(),[](int x){return x!=0;}))return 0;
   if(N<l){v=series(m,l);if(any_of(v.begin()+e+2,v.end(),[](int x){return x!=0;}))return 0;}
   vector<int> L(e+1),B(m);B[0]=1;
   for(int i=0;i<=e;i++)L[i]=mod(8*I(inv[9])%p*(i+1)%p*v[i+1]);
   L[0]=mod(L[0]+m+35*I(inv[18]));assert(L[0]==0);
   for(int n=1;n<m;n++){
     I sum=0;for(int i=1;i<=min(n,e);i++)sum+=I(L[i])*B[n-i];
     B[n]=mod(I(inv[n])*mod(sum));
     if(n==k && !B[n])return 1;
     if(n>k&&B[n])return 1;
   }
   return 2;
 }
};
int main(int argc,char**argv){
 int bound=argc>1?atoi(argv[1]):10000,start=argc>2?atoi(argv[2]):23;
 assert(bound<=1000000&&start>=23);
 I ps=0,branches=0,vpass=0,bpass=0;
 for(int e=2;9*e+5<=bound;e+=2){
   int p=9*e+5;if(p<start||!prime(p))continue;ps++;Field F(p);
   // k=1 is excluded analytically by A69/A88; not tested here.
   for(int k=3;3*k<=4*e-1;k+=2){
     branches++;int r=F.branch(e,k);if(r){vpass++;cout<<"V PASS p="<<p<<" k="<<k<<" B="<<(r==2)<<endl;}if(r==2)bpass++;
   }
   if(ps%50==0)cout<<"progress p="<<p<<" primes="<<ps<<" branches="<<branches<<" V="<<vpass<<" B="<<bpass<<endl;
 }
 cout<<"complete start="<<start<<" bound="<<bound<<" primes="<<ps<<" branches="<<branches<<" V="<<vpass<<" B="<<bpass<<endl;
}
