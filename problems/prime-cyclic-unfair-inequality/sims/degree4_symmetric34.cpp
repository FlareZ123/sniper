// Exact rational obstruction for symmetric missing-middle quartic filters.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <vector>
using I=int64_t; using V=std::array<I,4>;
const I P=1000000007;
I mod(I x){x%=P;return x<0?x+P:x;}
V multiply(V x,V y,I r){std::array<I,7> c{};
 for(int i=0;i<4;i++)for(int j=0;j<4;j++)c[i+j]=(c[i+j]+x[i]*y[j])%P;
 for(int i=6;i>=4;i--){I t=c[i],u=t*r%P;c[i-4]=mod(c[i-4]-t);c[i-3]=mod(c[i-3]-u);c[i-1]=mod(c[i-1]-u);}
 return {c[0],c[1],c[2],c[3]};
}
V power(int k,I r){V a{1,0,0,0},b{0,1,0,0};while(k){if(k&1)a=multiply(a,b,r);k/=2;if(k)b=multiply(b,b,r);}return a;}
// All four periodic closure equations in K,u must have rank <=1.
bool passes(int q,int a,int b,const std::vector<I>& inv){I r=b*inv[a]%P,S=2LL*(a+b);V v=power(q-1,r);std::array<std::array<I,2>,4> rows{};
 for(int j=0;j<4;j++){rows[j]={mod(1-std::accumulate(v.begin(),v.end(),0LL)),mod(S*(v[1]-(j==2)))};v=multiply(v,{0,1,0,0},r);}
 for(int i=0;i<4;i++)for(int j=i+1;j<4;j++)if(mod(rows[i][0]*rows[j][1]-rows[i][1]*rows[j][0]))return false;
 return true;
}
std::vector<int> divisors(int n,const std::vector<int>&spf){std::vector<int>d{1};while(n>1){int p=spf[n],z=1,s=d.size();while(n%p==0){n/=p;z*=p;for(int i=0;i<s;i++)d.push_back(z*d[i]);}}return d;}
int main(int argc,char**argv){int N=argc>1?atoi(argv[1]):1000000;assert(11<=N&&N<P/2);
 for(I d=2;d<=P/d;d++)assert(P%d);
 std::vector<int>spf(N+1);for(int i=2;i<=N;i++)if(!spf[i]){spf[i]=i;if(i<=N/i)for(int j=i*i;j<=N;j+=i)if(!spf[j])spf[j]=i;}
 std::vector<I>inv(N/2+1);inv[1]=1;for(int i=2;i<=N/2;i++)inv[i]=P-(P/i)*inv[P%i]%P;
 I primes=0,tests=0,residual=0;std::array<I,8> counts{},pc{};
 for(int q=11;q<=N;q+=2)if(spf[q]==q){++primes;++pc[q%8];int n=(q-1)/2;
  auto test=[&](int a,int b){if(a==b||std::gcd(a,b)!=1||n%(a+b))return;++tests;++counts[q%8];if(passes(q,a,b,inv)){++residual;std::cout<<"RESIDUAL "<<q<<" "<<a<<" "<<b<<"\n";}};
  if(q%8==1){for(int b:divisors(n/2,spf))test(1,b);}
  else if(q%8==7){for(int a:divisors(n-1,spf))test(a,1);}
  else if(q%8==3){auto A=divisors(n-1,spf),B=divisors((n-1)/2,spf);for(int a:A)for(int b:B)test(a,b);}
  else assert(q%8==5);
 }
 std::cout<<"N "<<N<<" primes "<<primes<<" candidates "<<tests<<" modular residuals "<<residual<<"\n";
 for(int r:{1,3,5,7})std::cout<<"class "<<r<<" primes "<<pc[r]<<" candidates "<<counts[r]<<"\n";
 if(N==1000000)assert(primes==78494&&tests==134436&&residual==0);
}
