#include <boost/multiprecision/cpp_int.hpp>
#include <iostream>
#include <cstdlib>
using boost::multiprecision::cpp_int;
int main(int argc,char**argv){
  int tmax=argc>1?std::atoi(argv[1]):100, tmin=argc>2?std::atoi(argv[2]):2;
  long long total=0,hits=0;
  for(long long t=tmin;t<=tmax;++t){
    long long n=t,w=t+1,k=n+w-t;
    cpp_int R=1,L=1;
    for(long long j=0;j<2*t;++j)R*=w-t+j;
    for(long long i=1;i<=t;++i){L*=n-t+i;L*=k+i;}
    for(w=t+1;w<4*t*t;++w){
      if(w>t+1){R*=w+t-1;R/=w-t-1;L*=k+t+1;L/=k+1;++k;}
      while(L<R){L*=(n+1)*(k+t+1);L/=(n-t+1)*(k+1);++n;++k;}
      if(L==R){std::cout<<"HIT "<<t<<" "<<n<<" "<<k<<" "<<-w<<std::endl;++hits;}
      ++total;
    }
    if(t%10==0||t==tmax)std::cout<<"t "<<t<<" total "<<total<<" hits "<<hits<<std::endl;
  }
  std::cout<<"COMPLETE "<<tmin<<" "<<tmax<<" "<<total<<" "<<hits<<std::endl;
}
