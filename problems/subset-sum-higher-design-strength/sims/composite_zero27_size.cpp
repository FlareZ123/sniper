// Exact finite residual for fixed composite odd E, after the analytic size cutoff.
// g++ -O3 -std=c++17 composite_zero27_size.cpp -o composite_zero27_size
// ./composite_zero27_size --range 25 10000 OR ./composite_zero27_size E [E ...]
#include <algorithm>
#include <cmath>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <stdexcept>
#include <string>
#include <vector>
using namespace std;
using I=__int128_t; using U=__uint128_t; using ll=long long;
static U isqrt(U n){
  U r=static_cast<U>(sqrtl(static_cast<long double>(n)));
  while(r*r>n)--r;
  while((r+1)*(r+1)<=n)++r;
  return r;
}
static bool prime(ll n){
  if(n<2||n%2==0)return n==2;
  for(ll p=3;p<=n/p;p+=2)if(n%p==0)return false;
  return true;
}
static int cutoff(int E){
  for(int h=3;h<=63;++h)if((U(1)<<(2*h-2))>U(3)*h*h*h*E*E*E)return h;
  throw runtime_error("cutoff overflow");
}
static bool run(int E,bool skip=false){
  // With E<=1e6 and h<=63, A,B,C and B^2, 4AC fit signed 128-bit.
  if(E<25||E>1000000||E%2==0||E%3==0){if(skip)return false;throw runtime_error("need 25<=E<=1e6, least prime >=5");}
  vector<int> ps;int rem=E,phi=E;
  for(int p=2;p<=rem/p;++p)if(rem%p==0){ps.push_back(p);while(rem%p==0)rem/=p;phi=phi/p*(p-1);}
  if(rem>1){ps.push_back(rem);phi=phi/rem*(rem-1);}
  if(ps.size()==1&&ps[0]==E){if(skip)return false;throw runtime_error("need composite E");}
  int H=cutoff(E);ll a=0,cnt=0;
  uint64_t profiles=0,squares=0,roots=0,reduced=0,group=0,centered=0;
  for(int u=1;u<E;++u){
    a+=cnt; if(gcd(u,E)==1)++cnt;
    if(u<2||u>E-2)continue;
    I A=I(2)*a;
    if(A<=0)throw runtime_error("hinge positivity");
    for(int h=1;h<H;++h){
      ++profiles;
      I B=I(6)*a+I(phi)*h*(E+2*u),C=I(4)*a+I(4)*phi*h*u+I(2)*phi*E*h*h;
      I D=B*B-4*A*C;if(D<0)continue;
      unsigned z=unsigned(D&63);if(((uint64_t(0x0202021202030213)>>z)&1)==0)continue;
      U s=isqrt(U(D));if(s*s!=U(D))continue;++squares;
      for(int sign: {-1,1}){
        if(sign==1&&s==0)continue;
        I top=B+sign*I(s);if(top<=0||top%(2*A)!=0)continue;
        I Mi=top/(2*A);
        if(A*Mi*Mi-B*Mi+C!=0)throw runtime_error("quadratic root");
        ++roots;
        I k=I(E)*h+u-1,n=I(E)*Mi;
        if(Mi<3||Mi%2==0||2*k>n-3||Mi>2*I(E)*E+1)continue;
        ++reduced;
        ll M=ll(Mi),d=M;for(ll p:ps)while(d%p==0)d/=p;
        if(!prime(d)||gcd(d,ll(E))!=1)continue;
        ++group;
        if((k+1)%d)continue;
        ++centered;
        cout<<"candidate E="<<E<<" M="<<M<<" d="<<d<<" h="<<h<<" u="<<u<<" k="<<ll(k)<<"\n";
      }
    }
  }
  cout<<"E="<<E<<" phi="<<phi<<" H="<<H<<" profiles="<<profiles<<" square="<<squares<<" integer_roots="<<roots<<" reduced="<<reduced<<" group="<<group<<" centered="<<centered<<"\n";
  return true;
}
int main(int argc,char**argv){
  if(argc<2){cerr<<"usage: composite_zero27_size E [E ...] OR --range lo hi\n";return 2;}
  if(string(argv[1])=="--range"){
    if(argc!=4)return 2;
    int lo=stoi(argv[2]),hi=stoi(argv[3]),n=0;
    if(lo<25||hi>1000000||lo>hi)return 2;
    for(int E=lo;E<=hi;++E)n+=run(E,true);
    cout<<"exponents="<<n<<"\n";
  }else for(int i=1;i<argc;++i)run(stoi(argv[i]));
}
