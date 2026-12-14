#include <algorithm>
#include <cassert>
#include <cmath>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>
#include <array>
using namespace std;
using u64=uint64_t; using u128=__uint128_t;
constexpr u64 PMIN=10000000;
u64 mul(u64 a,u64 b,u64 m){return (u128)a*b%m;}
u64 power(u64 a,u64 b,u64 m){u64 r=1%m;for(;b;b>>=1,a=mul(a,a,m))if(b&1)r=mul(r,a,m);return r;}
bool prime(u64 p){
 if(p<2)return false;
 for(u64 q:{2,3,5,7,11,13,17,19,23,29,31,37})if(p%q==0)return p==q;
 u64 d=p-1;int s=0;while(!(d&1))d>>=1,++s;
 for(u64 a:{2ULL,325ULL,9375ULL,28178ULL,450775ULL,9780504ULL,1795265022ULL}){
  if(!(a%=p))continue; u64 x=power(a,d,p);if(x==1||x==p-1)continue;
  bool pass=false;for(int j=1;j<s;j++){x=mul(x,x,p);if(x==p-1){pass=true;break;}}
  if(!pass)return false;
 }
 return true;
}
u64 isqrt(u128 x){u64 r=sqrtl((long double)x);while((u128)r*r>x)--r;while((u128)(r+1)*(r+1)<=x)++r;return r;}
struct Mod{int q;vector<bool> sq;};
vector<Mod> mods;
bool smallprime(int n){
 if(n<2)return false;for(int d=2;d<=n/d;d++)if(n%d==0)return false;return true;
}
void setup(){
 for(int period:{5040,720720}){
  for(int q=3;q<=period+1;q+=2){
   if(period%(q-1)||!smallprime(q))continue;
   if(period==720720&&5040%(q-1)==0)continue;
   Mod m{q,vector<bool>(q)};for(int i=0;i<q;i++)m.sq[(u64)i*i%q]=true;
   mods.push_back(move(m));
  }
 }
}
int sieve(u64 p,u64 D,u64 c,u128 t){
 vector<int> res{0};int M=1,stage=0;
 for(auto &mo:mods){
  int q=mo.q;if(5040%(q-1))stage=1;
  int p0=p%q;if(!p0)continue;
  int d0=D%q,c0=c%q,t0=t%q;
  vector<bool> ok;int x=1;
  do{
   u64 m=(u64)d0*x%q,P=(u64)p0*x%q;
   u64 f=((u64)c0*c0%q*P%q*P+4ULL*c0*t0%q*((m+q-2)%q)%q*((((u64)(p0+1)*m)%q+q-2)%q))%q;
   ok.push_back(mo.sq[f]);x=(u64)x*p0%q;
  }while(x!=1);
  int L=lcm(M,(int)ok.size());
  vector<int> nxt;
  for(int a:res)for(int b=a;b<L;b+=M)if(ok[b%ok.size()])nxt.push_back(b);
  res.swap(nxt);M=L;
  if(res.empty())return stage;
 }
 return 2;
}
int main(int argc,char**argv){
 int K=argc>1?stoi(argv[1]):5000; int K0=argc>2?stoi(argv[2]):3;
 // p-1 < k^4/2 for k>=20; D<3k^2. The cap keeps D^2 in u64
 // and all norms and pruning products in u128.
 assert(3<=K0 && K0<=K && K<=20000);
 vector<vector<int>> div(K+1);
 for(int i=1;i<=K;i++)for(int j=i;j<=K;j+=i)div[j].push_back(i);
 setup();array<u64,10> cnt{};
 u64 maxp=0,maxk=0;
 for(int k=K0|1;k<=K;k+=2){
  for(int X=1;X<k;X++){
   int Y=k-X;if(gcd(X,Y)!=1)continue;
   for(int n:div[X]){
    u64 C=(u64)X*n;
    // p-2 < 9 X^2 n^3 Y / L^2.
    u64 Lmax=isqrt((u128)9*X*X*n*n*n*Y/(PMIN-2));
    if(!Lmax)continue;
    u64 lo=C>Lmax?(C-Lmax+k-1)/k:1;
    lo=max<u64>(1,lo);
    for(u64 s=lo;s*k<C;s++){
     ++cnt[0];u64 L=C-s*k,D=3*C/L,r=3*C%L;
     if(D<3||!(D&1)||3*r<=2*L)continue;
     if((u128)(D-1)*(D-2)*n*Y<PMIN)continue;
     if((u128)D*r<=2*C)continue;
     u64 M=D*r-2*C;
     if((u128)M*k>=(u128)C*Y)continue;
     u128 num=(u128)(D-1)*(D-2)*n*Y;
     if(num<=UINT64_MAX){
      u64 nn=(u64)num;if(nn%M||nn/M<PMIN)continue;
     }else if(num%M||num/M<PMIN)continue;
     if(gcd(D,(u64)n)!=1)continue;
     assert(num/M<UINT64_MAX);u64 pp=(u64)(num/M+1);
     if(!(pp&1)||(pp-2)%k)continue;
     ++cnt[1];
     {
      u64 np0=gcd((u64)Y,pp-1);
      int B=Y/np0;
      if(M%B)continue;
      u64 J=M/B;if(s%J)continue;
      u64 z=s/J,np=Y/B;
      u64 F=(D-1)*(D-2);if(F%J)continue;
      u64 c=F/J;
      u128 P1=(u128)c*n*np+1;
      if(P1<=PMIN||!(P1&1))continue;
      assert(P1<=UINT64_MAX);u64 p=P1;assert(p==pp);
      ++cnt[2];
      if(gcd(p,D)!=1||gcd((u64)X,p-1)!=(u64)n||gcd((u64)Y,p-1)!=np)continue;
      assert((p-2)%k==0);
      u64 g=(p-2)/k,v=1+g*X,a=g*(X/n),ap=g*B;
      assert((u128)D*D*z*np==v);
      if(v<=200000||p-v<=200000||min(a,ap)<=2||a==4||ap==4)continue;
      u128 H=(u128)a*ap;if(H<=10000000)continue;
      u128 e=H+c;assert(e%((u64)D*D)==0);u128 t=e/((u64)D*D);
      assert(gcd(c,D)==1&&gcd(c,(u64)(t%c))==1);
      ++cnt[3];
      if(!prime(p))continue;
      ++cnt[4];maxp=max(maxp,p);maxk=k;
      int st=sieve(p,D,c,t);++cnt[5+st];
      if(st==2)cout<<"UNRESOLVED "<<k<<" "<<X<<" "<<n<<" "<<B<<" "<<s<<" "<<J<<" "<<D<<" "<<p<<" "<<v<<endl;
     }
    }
   }
  }
  if(k%200==199){cerr<<"k="<<k<<" candidates="<<cnt[4]<<" unresolved="<<cnt[7]<<endl;}
 }
 cout<<"range "<<K0<<" "<<K<<"\n";
 for(int i=0;i<8;i++)cout<<i<<" "<<cnt[i]<<"\n";
 cout<<"maxp "<<maxp<<" maxk "<<maxk<<"\n";
}
