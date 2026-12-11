#include <iostream>
#include <vector>
#include <cstdint>
#include <cstdlib>
#include <boost/multiprecision/cpp_int.hpp>
using I=long long;
using J=__int128_t;
using U=uint64_t;
using boost::multiprecision::cpp_int;
constexpr U P=1000000007;
bool exact(I n,I k,I t){
 cpp_int a=1,b=1;
 for(I j=0;j<t;j++){a*=n-j;a*=k+j+1;}
 for(I j=0;j<2*t;j++)b*=n-k-j;
 return a==b;
}
int main(int argc,char**argv){
 if(argc!=3)return 2;
 I lo=atoll(argv[1]),hi=atoll(argv[2]);
 if(lo<2||hi<lo||hi>500)return 2;
 I lim=51*hi*hi;
 std::vector<U> fac(lim+1,1);
 for(I i=1;i<=lim;i++)fac[i]=fac[i-1]*i%P;
 I count=0,cand=0,modpass=0,sol=0;
 for(I t=lo;t<=hi;t++){
  I ct=0,cp=0,cm=0,cs=0;
  for(I n=2*t+1;n<51*t*t;n++){
   ++ct; I N=2*n-t+1,a=t-1,b=2*t-1;
   I l=1,r=n-2*t+1;
   // Necessary NK - R^2 >= -(2t-1)^2, monotone increasing in k.
   while(l<r){
    I k=(l+r)/2,K=2*k+t+1,R=N-K+1;
    if(N*K-R*R>=-b*b)r=k;else l=k+1;
   }
   for(I k=l;k<=n-2*t;k++){
    I K=2*k+t+1,R=N-K+1;
    // Necessary (N^2-a^2)(K^2-a^2) <= R^4, monotone decreasing slack.
    if((J)(N*N-a*a)*(K*K-a*a)>(J)R*R*R*R)break;
    ++cp;
    U L=fac[n]*fac[k+t]%P*fac[n-k-2*t]%P;
    U Rm=fac[n-t]*fac[k]%P*fac[n-k]%P;
    if(L!=Rm)continue;
    ++cm;
    if(exact(n,k,t)){
     ++cs;std::cout<<"SOLUTION "<<n<<" "<<k<<" "<<t<<"\n";
    }
   }
  }
  count+=ct;cand+=cp;modpass+=cm;sol+=cs;
  std::cout<<"t="<<t<<" rows="<<ct<<" candidates="<<cp<<" modpass="<<cm<<" solutions="<<cs<<std::endl;
 }
 std::cout<<"TOTAL "<<count<<" "<<cand<<" "<<modpass<<" "<<sol<<std::endl;
}
