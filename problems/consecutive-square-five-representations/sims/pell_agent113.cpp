// Agent113: exact bounded Pell-family divisor scan; C++17, GNU u128.
#include <algorithm>
#include <cassert>
#include <cmath>
#include <cstdint>
#include <iostream>
#include <map>
#include <numeric>
#include <random>
#include <string>
#include <vector>
using namespace std;
using u64=uint64_t; using u128=__uint128_t;
string str(u128 x){if(!x)return "0";string s;while(x){s+=char('0'+x%10);x/=10;}reverse(s.begin(),s.end());return s;}
u64 mul(u64 a,u64 b,u64 m){return (u128)a*b%m;}
u64 power(u64 a,u64 n,u64 m){u64 r=1;for(;n;n>>=1,a=mul(a,a,m))if(n&1)r=mul(r,a,m);return r;}
bool prime(u64 n){if(n<2)return false;for(u64 p:{2,3,5,7,11,13,17,19,23,29,31,37})if(n%p==0)return n==p;u64 d=n-1,s=0;while(!(d&1))d>>=1,++s;for(u64 a:{2ULL,325ULL,9375ULL,28178ULL,450775ULL,9780504ULL,1795265022ULL}){if(a%n==0)continue;u64 x=power(a%n,d,n);if(x==1||x==n-1)continue;bool pass=false;for(u64 j=1;j<s;j++){x=mul(x,x,n);if(x==n-1){pass=true;break;}}if(!pass)return false;}return true;}
mt19937_64 rng(113); u64 rho(u64 n){if(n%2==0)return 2;if(n%3==0)return 3;for(;;){u64 y=rng()%(n-1)+1,c=rng()%(n-1)+1,m=128,g=1,r=1,q=1,x=0,ys=0;auto f=[&](u64 z){return (u128(mul(z,z,n))+c)%n;};while(g==1){x=y;for(u64 i=0;i<r;i++)y=f(y);q=1;for(u64 k=0;k<r&&g==1;k+=m){ys=y;for(u64 i=0;i<min(m,r-k);i++){y=f(y);q=mul(q,x>y?x-y:y-x,n);}g=gcd(q,n);}r*=2;if(r>(1ULL<<28))break;}if(g==n){do{ys=f(ys);g=gcd(x>ys?x-ys:ys-x,n);}while(g==1);}if(g>1&&g<n)return g;}}
vector<int> small; void init(){vector<bool>s(10001,true);for(int i=2;i<=10000;i++)if(s[i]){small.push_back(i);if(i<=100)for(int j=i*i;j<=10000;j+=i)s[j]=false;}}
void factor0(u64 n,map<u64,int>&f){if(n==1)return;if(prime(n)){f[n]++;return;}u64 p=rho(n);factor0(p,f);factor0(n/p,f);}
void factor(u64 n,map<u64,int>&f){for(auto p:small){if((u64)p*p>n)break;while(n%p==0){++f[p];n/=p;}}factor0(n,f);}
u128 isqrt(u128 x){if(!x)return 0;u128 r=(u128)sqrtl((long double)x);while(r&&r>x/r)--r;while(r+1<=x/(r+1))++r;return r;}
u64 icbrt(u128 x){u64 r=(u64)cbrtl((long double)x);while((u128)r*r*r>x)--r;while((u128)(r+1)*(r+1)*(r+1)<=x)++r;return r;}
const int MOD=64*3*5*7*11; bool residue[MOD];
struct Rep{u64 d;u128 start;};u64 leaves=0,cases=0;int best=0; u128 bestN=0;vector<Rep> reps;vector<pair<u64,int>> fac;u128 S;u64 lim;
void check(u64 d){++leaves;u128 q=S/d;if(q+1<(u128)d*d)return;u128 z=q-(u128)d*d+1;if(!residue[z%MOD]||z%3)return;z/=3;u128 m=isqrt(z);if(m*m!=z||m<d+1||((m+d)&1)==0)return;u128 s=(m-d+1)/2;reps.push_back({d,s});}
void rec(size_t i,u64 d){if(i==fac.size()){check(d);return;}auto [p,e]=fac[i];rec(i+1,d);if(p==2){if(e<2)return;for(int j=0;j<e-1;j++){if(d>lim/p)return;d*=p;}rec(i+1,d);return;}if(p==3||p%12==5||p%12==7){for(int j=0;j<e;j++){if(d>lim/p)return;d*=p;}rec(i+1,d);return;}for(int j=1;j<=e;j++){if(d>lim/p)return;d*=p;rec(i+1,d);}}
void scan(u128 S0,const vector<u64>&parts,const string&tag){assert(S0%12==0);map<u64,int> fs;u128 p=1;for(auto a:parts){assert(a>0);p*=a;factor(a,fs);}assert(p==S0);p=1;for(auto [q,e]:fs){assert(prime(q));for(int j=0;j<e;j++)p*=q;}assert(p==S0);S=S0;lim=icbrt(S/4);fac.assign(fs.begin(),fs.end());reps.clear();rec(0,1);++cases;assert(reps.size()>=2);if((int)reps.size()>best||reps.size()>=4){if((int)reps.size()>best){best=reps.size();bestN=S/12;}cout<<tag<<" N="<<str(S/12)<<" reps="<<reps.size()<<" ";sort(reps.begin(),reps.end(),[](auto a,auto b){return a.d<b.d;});for(auto r:reps)cout<<"["<<str(r.start)<<","<<str(r.start+r.d-1)<<"] ";cout<<"\n";cout.flush();}}
int main(int argc,char**argv){init();for(int i=0;i<MOD;i++)residue[(3LL*i*i)%MOD]=true;string mode=argc>1?argv[1]:"full";u64 lo=argc>2?stoull(argv[2]):1,hi=argc>3?stoull(argv[3]):20000;int pow=argc>4?stoi(argv[4]):2;assert(lo>=1&&lo<=hi);assert((mode=="full"&&pow==2&&hi<=20000)||(mode=="halfminus"&&hi<=36000));for(u64 h=lo;h<=hi;h++){
 if(mode=="full"){
  u128 m=h+1,n=h;for(int j=0;j<pow;j++){u128 mm=(2*(u128)h+1)*m+2*(u128)(h+1)*n,nn=2*(u128)h*m+(2*(u128)h+1)*n;m=mm;n=nn;}if(m>=(u128(1)<<62))continue;u128 S0=(u128)h*(3*m*m+(u128)h*h-1);u128 base=2*(u128)h*(h+1)*(2*(u128)h+1);assert(S0%base==0);u128 Q=S0/base;if(Q>UINT64_MAX)continue;assert(S0==(u128)(h+1)*(3*n*n+(u128)(h+1)*(h+1)-1));assert(m>=h+1&&n>=h+2&&((m+h)&1)&&((n+h+1)&1));scan(S0,{2,h,h+1,2*h+1,(u64)Q},"full j="+to_string(pow)+" h="+to_string(h));
 }else if(mode=="halfminus"){
  u64 x=h;if(x<3||!(x&1))continue;u128 xx=(u128)x*x;u128 Q=12*xx*xx-11*xx+1;if(Q>UINT64_MAX)continue;u128 S0=xx*(xx-1)*Q;u128 m=(u128)x*(2*xx-1),n=2*(u128)x*(xx-1);assert(S0==(xx-1)*(3*m*m+(xx-1)*(xx-1)-1));assert(S0==xx*(3*n*n+xx*xx-1));assert(((m+xx-1)&1)&&((n+xx)&1));scan(S0,{x,x,x-1,x+1,(u64)Q},"minus x="+to_string(x));
 }
 if(h%1000==0)cerr<<"progress "<<h<<" cases="<<cases<<" leaves="<<leaves<<"\n";
}cout<<"DONE mode="<<mode<<" lo="<<lo<<" hi="<<hi<<" j="<<pow<<" cases="<<cases<<" leaves="<<leaves<<" best="<<best<<" N="<<str(bestN)<<"\n";}
