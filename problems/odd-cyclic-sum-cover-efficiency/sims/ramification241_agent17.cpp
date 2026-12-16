#include <array>
#include <cstdint>
#include <iostream>
using namespace std;
constexpr int P=241; int mod(long long x){x%=P;return x<0?x+P:x;}
struct F{int a=0,b=0,c=0; bool zero()const{return !a&&!b&&!c;}};
F operator+(F x,F y){return {mod(x.a+y.a),mod(x.b+y.b),mod(x.c+y.c)};}
F operator*(F x,F y){ // t^3=-t^2+2t+1, t^4=3t^2-t-1
 long long v0=x.a*y.a,v1=x.a*y.b+x.b*y.a,v2=x.a*y.c+x.b*y.b+x.c*y.a,v3=x.b*y.c+x.c*y.b,v4=x.c*y.c;
 return {mod(v0+v3-v4),mod(v1+2*v3-v4),mod(v2-v3+3*v4)};
}
F sig(F x){ // t -> t^2-2, (t^2-2)^2=3-? evaluate t^4-4t^2+4=3-t-t^2
 return {mod(x.a-2*x.b+3*x.c),mod(-x.c),mod(x.b-x.c)};
}
int main(){for(int t=0;t<P;++t)if(mod(1LL*t*t*t+t*t-2*t-1)==0)return 2;
 uint64_t nminus=0,nplus=0,all=0;int maxmult=0;array<uint64_t,8> counts{};
 for(int a=0;a<P;++a)for(int b=0;b<P;++b)for(int c=0;c<P;++c){F x{a,b,c},y=sig(x),z=sig(y);F N=x*y*z;++all;if(N.b||N.c)return 3;if(N.a==1)++nplus;if(N.a!=P-1)continue;++nminus;
  array<F,8>A{};A[1]={1,0,0};for(F q:{x,y,z,x,y,z}){array<F,8>B{};for(int i=1;i<8;++i){B[i]=B[i]+q*A[i];for(int j=1;i+j<8;++j)B[i+j]=B[i+j]+A[i]*A[j];}A=B;}
  A[1]=A[1]+F{P-1,0,0};int mult=0;for(int i=1;i<8;++i)if(!A[i].zero()){mult=i;break;}if(!mult){cerr<<"unexpected high root "<<a<<' '<<b<<' '<<c<<endl;return 4;}++counts[mult];maxmult=max(maxmult,mult);
 }
 cout<<"field elements="<<all<<" norm_plus="<<nplus<<" norm_minus="<<nminus<<" maxmult_minus="<<maxmult<<" counts";for(int i=1;i<8;++i)if(counts[i])cout<<' '<<i<<':'<<counts[i];cout<<endl;
}
