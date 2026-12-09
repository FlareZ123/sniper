#include <iostream>
#include <cmath>
#include <cstdint>
int main(){
 for(int p:{101,1009,10007,100003,1000003}){
  long double sum=0,sum2=0;
  for(long long r=0;r<p;++r){
   long long j=(r*r-r-1)%p;if(j<0)j+=p;
   int i=0;while(j>i){++i;j-=r;if(j<0)j+=p;}
   sum+=i;sum2+=(long double)i*i;
  }
  std::cout<<p<<" mean/sqrt(p)="<<(double)(sum/p/sqrt((long double)p))
           <<" second/(p log p)="<<(double)(sum2/p/p/log((long double)p))<<"\n";
 }
}
