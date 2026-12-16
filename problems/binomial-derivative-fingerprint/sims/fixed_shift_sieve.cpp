#include <boost/multiprecision/cpp_int.hpp>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <algorithm>
using boost::multiprecision::cpp_int;using U=uint64_t;
cpp_int ipow(cpp_int a,unsigned b){cpp_int r=1;while(b){if(b&1)r*=a;a*=a;b>>=1;}return r;}
int main(int argc,char**argv){unsigned R=argc>1?std::atoi(argv[1]):20;uint64_t rows=0,steps=0,hits=0;for(unsigned r=1;r<=R;r++){U row_steps=0;for(unsigned h=1;h<=r;h++){unsigned s=r-h;U num=h==1?13:h==2?5:h,den=h==1?8:h==2?2:1;cpp_int n=2*ipow(num,s+1),d=ipow(den,s+1);for(unsigned i=s+1;i<=r;i++)n*=i;U lo=0,hi=1;while(ipow(hi,h)*d<=n){if(hi>UINT64_MAX/2){std::cerr<<"bound overflow\n";return 1;}hi*=2;}while(hi-lo>1){U m=lo+(hi-lo)/2;if(ipow(m,h)*d<=n)lo=m;else hi=m;}
 U Kmax=std::max<U>(lo,U(r+1)*(r+2)),kmax=Kmax-1,lmax=(num*Kmax+den-1)/den;U l=s+1;cpp_int Hk=r+1,Hl=l;for(U k=r+1;k<=kmax;k++){row_steps++;while(Hl<Hk&&l<lmax){Hl*=l+1;Hl/=l-s;l++;row_steps++;}if(Hl<Hk&&l==lmax)break;if(Hl==Hk&&l>k&&((k-1-r)%2==(l-1-s)%2)&&den*(l+1)<num*(k+1)){std::cout<<k<<' '<<r<<' '<<l<<' '<<s<<'\n';hits++;}Hk*=k+1;Hk/=k-r;}
 rows++;}steps+=row_steps;std::cerr<<"r="<<r<<" steps="<<row_steps<<" hits="<<hits<<"\n";}std::cerr<<"pairs="<<rows<<" steps="<<steps<<" hits="<<hits<<"\n";}
