#include <algorithm>
#include <boost/multiprecision/cpp_int.hpp>
#include <cassert>
#include <chrono>
#include <cmath>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using I=__int128_t;
using U=__uint128_t;
using boost::multiprecision::cpp_int;
I ab(I a){return a<0?-a:a;}
I mod(I a,I m){I x=a%m;return x<0?x+m:x;}
I sq(I a){return a*a;}
// Floating point is only a starting estimate. Both corrections and the square test are exact.
U isqrt(U z){U r=(U)sqrtl((long double)z);while(r*r>z)--r;while((r+1)*(r+1)<=z)++r;return r;}
string str(I z){if(!z)return "0";bool n=z<0;if(n)z=-z;string r;while(z){r+=char('0'+z%10);z/=10;}if(n)r+='-';reverse(r.begin(),r.end());return r;}
bool prime(I n){if(n<2)return false;if(n%2==0)return n==2;for(I t=3;t*t<=n;t+=2)if(n%t==0)return false;return true;}
struct Stats{uint64_t cases=0,large=0,linear=0,discs=0,squares=0,integral=0,range=0,digit=0,oriented=0,scalar=0,primes=0,zeroK=0;};
Stats stats[2];
void examine(int a,int b,int d,int j,bool flip){
 Stats &s=stats[flip]; ++s.cases;
 I M=a+b, D=M*j-I(a)*(d-1), A=D*D-M*d*D-I(a)*b*d*d;
 I B=2*(I(a)-I(b)*d)*D+I(a)*(b-a)*d,C=I(a)*a+4*I(b)*D;
 I pmin=I(d)*d+2;
 if(!C)++s.zeroK;
 if(A && ab(A)*pmin*pmin>ab(B)*pmin+ab(C)){++s.large;return;}
 I roots[2]={0,0}; int nr=0;
 if(A==0){++s.linear;if(!B){if(!C){cerr<<"identically zero polynomial\n";exit(2);}return;}if((-C)%B==0)roots[nr++]=-C/B;}
 else{++s.discs;I disc=B*B-4*A*C;if(disc<0)return;I r=I(isqrt(U(disc)));if(r*r!=disc)return;++s.squares;
      for(I t:{-B+r,-B-r})if(t%(2*A)==0){I p=t/(2*A);if(nr==0||roots[0]!=p)roots[nr++]=p;}}
 for(int ri=0;ri<nr;ri++){I p=roots[ri];++s.integral;assert(cpp_int(A)*p*p+cpp_int(B)*p+C==0);
  if(p<pmin||p==d||p%2!=1||p> (4*I(d)*d+8)*M*M/d)continue;
  ++s.range;
  if((p-1)%M)continue;
  I u=(I(a)*p+b)/M;if((I(a)*p+b)%M||u<2||u>p-2)continue;
  I twice=u-1+I(j)*p;if(twice%2)continue;I l=twice/2;if(l<1||l>=I(d)*p)continue;
  ++s.digit;
  if(flip){u=p-u;l=I(d)*p-l-1;}
  if(u<2||u>p-2||l<1||l>=I(d)*p||u%(I(d)*d)||l%d||mod(2*l-u+1,p))continue;
  I pd=p-1,ud=u;while(pd%d==0){pd/=d;if(ud%d){ud=-1;break;}ud/=d;}if(ud<0||ud%(I(d)*d))continue;
  if(u*(u-1)*(d-1)*(d-2)%(p-1))continue;
  ++s.oriented;
  I m=I(d)*p;
  // Literal scalar check uses arbitrary precision.
  cpp_int L=cpp_int(u)*(u-1)*(m-1)*(m-2);
  cpp_int R=cpp_int(p-1)*l*(cpp_int(p+2*u)*m-4*u-cpp_int(2)*p*l);
  if(L!=R){cerr<<"polynomial bridge discrepancy\n";exit(3);}++s.scalar;
  if(!prime(p))continue;
  ++s.primes;
  cout<<"SURVIVOR M="<<str(M)<<" a="<<a<<" b="<<b<<" d="<<d<<" j="<<j<<" p="<<str(p)<<" u="<<str(u)<<" l="<<str(l)<<" flip="<<flip<<"\n";
 }
}
int main(int argc,char**argv){int H=argc>1?atoi(argv[1]):128;if(H<2||H>256)return 1;int N=4*H*H;vector<bool> isp(N+1,true);isp[0]=isp[1]=false;for(int p=2;p*p<=N;p++)if(isp[p])for(int j=p*p;j<=N;j+=p)isp[j]=false;
 vector<vector<int>> as(H+1);for(int M=2;M<=H;M++)for(int a=1;a<M;a++)if(gcd(a,M)==1)as[M].push_back(a);
 for(int d=3;d<=N;d+=2)if(isp[d]){
  vector<int> inv(H+1);inv[1]=1;for(int b=2;b<=H;b++)if(b<d)inv[b]=d-int((int64_t(d/b)*inv[d%b])%d);else inv[b]=inv[b%d];
  int lo=2;while(4*lo*lo<d)++lo;
  for(int M=lo;M<=H;M++)for(int a:as[M]){int b=M-a;
    if(a%d && b%d){int j=d-int(int64_t(a%d)*inv[b]%d);assert(j>0&&j<d);examine(a,b,d,j,false);examine(a,b,d,j+d,false);}
    if(I(d)*d<=b && b%(d*d)==0)for(int j=0;j<2*d;j++)examine(a,b,d,j,true);
  }
 }
 cout<<"max reduced cofactor="<<H<<" max d="<<N<<"\n";
 for(int i=0;i<2;i++){auto s=stats[i];cout<<(i?"complement":"direct")<<" cases="<<s.cases<<" large="<<s.large<<" linear="<<s.linear<<" discriminants="<<s.discs<<" square="<<s.squares<<" integral="<<s.integral<<" range="<<s.range<<" digit="<<s.digit<<" oriented="<<s.oriented<<" scalar="<<s.scalar<<" prime="<<s.primes<<" zeroK="<<s.zeroK<<"\n";}
 return stats[0].primes||stats[1].primes?4:0;
}
