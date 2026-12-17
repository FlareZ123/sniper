// Independent exact orbit coefficients for MO515934, k=2, r=1, active labels n<=6.
// Output every nonzero partition coefficient; 128-bit range checked via total word count.
#include <algorithm>
#include <array>
#include <cstdint>
#include <cstdlib>
#include <functional>
#include <iostream>
#include <map>
#include <stdexcept>
#include <string>
#include <unordered_map>
#include <vector>
using U=__uint128_t;using I=__int128_t;using K=uint64_t;
using Vec=std::vector<int>;
struct AB{uint64_t a=0,b=0;};
struct Table{std::unordered_map<K,AB> ab;std::unordered_map<K,uint64_t>d;};
static U fact[32];static int n;
K key(const Vec&x){K k=0;for(int i=0;i<n;++i)k|=K(x[i])<<(6*i);return k;}
int norm2(int r,const Vec&x){int a=r,b=0;for(int i:x)if(i>=a){b=a;a=i;}else if(i>b)b=i;return a+b;}
std::string str(U x){if(!x)return "0";std::string s;while(x){s.push_back('0'+x%10);x/=10;}std::reverse(s.begin(),s.end());return s;}
std::string str(I x){return x<0?"-"+str(U(-x)):str(U(x));}
uint64_t coeff(int t,const Vec&x){U v=fact[t],d=1;for(int i:x)d*=fact[i];if(v%d)throw std::runtime_error("factorial nondivisibility");v/=d;if(v>UINT64_MAX)throw std::runtime_error("single coefficient overflow");return uint64_t(v);}
void comps(int i,int rem,Vec&x,const std::function<void()>&f){if(i==n-1){x[i]=rem;f();return;}for(x[i]=0;x[i]<=rem;++x[i])comps(i+1,rem-x[i],x,f);}
void parts(int i,int rem,int cap,Vec&x,const std::function<void()>&f){if(i==n-1){if(rem<=cap){x[i]=rem;f();}return;}for(int k=std::min(cap,rem);k>=0;--k){if(rem-k>(n-i-1)*k)break;x[i]=k;parts(i+1,rem-k,k,x,f);}}
Table table(int t){Table T;Vec x(n);comps(0,t,x,[&]{auto c=coeff(t,x);auto k=key(x);int base=norm2(2,x);if(norm2(1,x)-base==-1)T.d[k]=c;for(int j=0;j<n;++j){++x[j];int inc=norm2(1,x)-base;K z=k+(K(1)<<(6*j));if(inc==1)T.ab[z].a+=c;else if(inc==-1)T.ab[z].b+=c;else if(inc!=0)throw std::runtime_error("delta");--x[j];}});return T;}
AB getab(const Table&T,K k){auto it=T.ab.find(k);return it==T.ab.end()?AB{}:it->second;}
uint64_t getd(const Table&T,K k){auto it=T.d.find(k);return it==T.d.end()?0:it->second;}
// Visit componentwise splits x+y=lambda with prescribed |x|; pack without carries.
template<class F> void splits(const Vec&lam,const Vec&suf,int i,int rem,K x,F&f){if(i==n-1){if(0<=rem&&rem<=lam[i])f(x+(K(rem)<<(6*i)));return;}int lo=std::max(0,rem-suf[i+1]),hi=std::min(rem,lam[i]);for(int k=lo;k<=hi;++k)splits(lam,suf,i+1,rem-k,x+(K(k)<<(6*i)),f);}
I evaluate(const Vec&lam,int t,int typ,const Table&P,const Table&Q){K lk=key(lam);Vec suf(n+1);for(int i=n-1;i>=0;--i)suf[i]=suf[i+1]+lam[i];I d=0;if(typ==1){auto f=[&](K x){AB q=getab(Q,x),p=getab(P,lk-x);d+=I(q.a)*I(p.b)-I(q.b)*I(p.a);};splits(lam,suf,0,t+2,0,f);}else{auto f=[&](K x){d+=I(getab(Q,x).a)*I(getd(P,lk-x));};splits(lam,suf,0,t+2,0,f);auto g=[&](K x){d-=I(getab(P,x).a)*I(getd(Q,lk-x));};splits(lam,suf,0,t+1,0,g);}return d;}
uint64_t orbit(const Vec&x){U d=1;int run=1;for(int i=1;i<=n;++i){if(i<n&&x[i]==x[i-1])++run;else{d*=fact[run];run=1;}}return uint64_t(fact[n]/d);}
std::array<U,3> totals(const Table&T){std::array<U,3> s{};for(auto&v:T.ab){s[0]+=v.second.a;s[1]+=v.second.b;}for(auto&v:T.d)s[2]+=v.second;return s;}
int main(int argc,char**argv){if(argc!=4)return 2;n=std::atoi(argv[1]);int lo=std::atoi(argv[2]),hi=std::atoi(argv[3]);if(n<3||n>6||lo<1||hi>18||hi<lo)return 2;fact[0]=1;for(int i=1;i<32;++i)fact[i]=fact[i-1]*i;U limit=1;for(int i=0;i<2*hi+3;++i){if(limit>((U(1)<<126)-1)/n)throw std::runtime_error("product bound");limit*=n;}Table P=table(lo);for(int t=lo;t<=hi;++t){Table Q=table(t+1);for(int typ=1;typ<=2;++typ){int d=2*t+4-typ; // typ=1 => 2t+3; typ=2 => 2t+2
Vec lam(n);int ct=0,neg=0;I mass=0;std::cout<<"BEGIN "<<n<<" "<<t<<" "<<typ<<"\n";parts(0,d,d,lam,[&]{I c=evaluate(lam,t,typ,P,Q);if(c){++ct;neg+=c<0;mass+=c*I(orbit(lam));for(int i:lam)std::cout<<i<<" ";std::cout<<str(c)<<"\n";}});auto p=totals(P),q=totals(Q);I expected=I(q[0]*p[typ])-I(p[0]*q[typ]);if(mass!=expected)throw std::runtime_error("orbit mass mismatch");std::cout<<"END "<<ct<<" "<<neg<<" "<<str(expected)<<"\n"<<std::flush;std::cerr<<n<<" "<<t<<" "<<typ<<" orbits="<<ct<<" negative="<<neg<<"\n";}
P=std::move(Q);} }
