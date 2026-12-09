// Exact logarithmic-derivative sieve for Biro full-group exceptional primes.
// g++ -O3 -std=c++17 exception_ode88.cpp -o ode
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <algorithm>
#include <cstdlib>
using namespace std;
using I=int64_t;
bool prime(int p){if(p<2)return false;for(int q=2;I(q)*q<=p;q++)if(p%q==0)return false;return true;}
struct Field{
 int p; vector<int> inv;
 explicit Field(int p):p(p),inv(p){inv[1]=1;for(int i=2;i<p;i++)inv[i]=(p-I(p/i)*inv[p%i]%p)%p;}
 int mod(I x)const{x%=p;return x<0?x+p:x;}
 int conv(const vector<int>& a,const vector<int>& b,int n)const{I t=0;for(int i=0;i<=n;i++)t+=I(a[i])*b[n-i];return mod(t);}
 vector<int> series(int e,int k,int gamma,int N)const{
   int m=e+k,b=(8*e+3-k)/2,s=b-m;
   assert(0<N&&N<p&&s>0);
   vector<int> j(N+1),S(N+1),B(N+1),j2(N+1),j3(N+1),S3(N+1),h(N+1);
   j[0]=m; S[0]=B[0]=1;
   for(int n=0;n<N;n++){
     j2[n]=conv(j,j,n); j3[n]=conv(j2,j,n);
     int f=mod(j[n]+I(inv[16])*mod(18*I(j3[n])+35*I(j2[n])));
     if(gamma && n>=s-1){
       int z=n-s+1;
       S3[z]=conv(B,S,z); h[z]=mod(j2[z]+3*I(inv[2])*j3[z]);
       f=mod(f-I(gamma)*conv(S3,h,z));
     }
     j[n+1]=mod(I(inv[n+1])*mod(I(n)*j[n]-f));
     I u=0,v=0;
     for(int i=1;i<=n+1;i++){
       u+=I(j[i])*B[n+1-i];
       if(gamma)v+=I(j[i])*S[n+1-i];
     }
     B[n+1]=mod(-I(inv[n+1])*mod(u));
     if(gamma)S[n+1]=mod(-I(inv[2])*inv[n+1]%p*mod(v));
   }
   return B;
 }
 int affine(const vector<int>& a,const vector<int>& c,int k)const{
   int g=-1;
   for(int i=k+1;i<(int)a.size();i++){
     int d=mod(c[i]-a[i]);
     if(d==0){if(a[i]!=0)return -2;continue;}
     int z=mod(-I(a[i])*inv[d]);
     if(z==0 || (g>=0 && g!=z))return -2;
     g=z;
   }
   if(g>=0 && mod(a[k]+I(g)*mod(c[k]-a[k]))==0)return -2;
   if(g==-1 && a[k]==0 && c[k]==0)return -2;
   return g;
 }
 vector<int> candidates(int e,int k)const{
   int m=e+k,b=(8*e+3-k)/2,s=b-m;
   int N=min(m-1,k+2),Naff=min(m-1,2*s-1);
   assert(N>k && N<=Naff && m<p);
   auto a=series(e,k,0,N);
   if(N<s){
     if(a[k]==0 || any_of(a.begin()+k+1,a.end(),[](int x){return x!=0;}))return {};
   }
   auto c=N<s?a:series(e,k,1,N);
   int g=affine(a,c,k);
   if(g==-2)return {};
   if(g==-1 && N<Naff){
      a=series(e,k,0,Naff);c=Naff<s?a:series(e,k,1,Naff);
      g=affine(a,c,k); if(g==-2)return {};
   }
   vector<int> ans;
   for(int x=(g<0?1:g);x<=(g<0?p-1:g);x++){
      auto B=series(e,k,x,m-1);
      if(B[k]!=0 && none_of(B.begin()+k+1,B.end(),[](int z){return z!=0;}))ans.push_back(x);
   }
   return ans;
 }
};
int main(int argc,char**argv){
 int bound=argc>1?atoi(argv[1]):1500,start=argc>2?atoi(argv[2]):23;
 assert(bound<=1000000 && start>=23);
 I branches=0,ps=0,survivors=0;
 for(int e=2;9*e+5<=bound;e+=2){
   int p=9*e+5;if(p<start||!prime(p))continue;ps++;Field F(p);
   for(int k=1;3*k<=4*e-1;k+=2){
     branches++;
     auto ans=F.candidates(e,k);
     if(!ans.empty()){
       survivors+=ans.size();cout<<"SURVIVOR p="<<p<<" e="<<e<<" k="<<k<<" gammas="<<ans.size()<<" first="<<ans[0]<<endl;
     }
   }
   if(ps%50==0)cout<<"progress p="<<p<<" primes="<<ps<<" branches="<<branches<<" survivors="<<survivors<<endl;
 }
 cout<<"complete start="<<start<<" bound="<<bound<<" primes="<<ps<<" branches="<<branches<<" survivors="<<survivors<<endl;
}
