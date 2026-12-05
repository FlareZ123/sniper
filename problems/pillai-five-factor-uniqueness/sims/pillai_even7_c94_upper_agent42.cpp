// Uncapped upper fifth-prime half for c=92 or 94, fixed 3-prime prefixes.
// g++ -O3 -march=native -std=c++17 -fopenmp ... -o upper
#include <boost/multiprecision/cpp_int.hpp>
#include <algorithm>
#include <cmath>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <stdexcept>
#include <string>
#include <vector>
#include <omp.h>
using L=uint64_t;using U=__uint128_t;using I=__int128_t;using W=boost::multiprecision::uint256_t;
void req(bool b,const char*s){if(!b)throw std::runtime_error(s);}
std::string str(U n){if(!n)return "0";std::string s;while(n){s+=char('0'+n%10);n/=10;}std::reverse(s.begin(),s.end());return s;}
L narrow(U n){req(n<=UINT64_MAX,"u64 overflow");return L(n);}
L root(U n){L s=L(sqrtl((long double)n));while(U(s)*s>n)--s;while(s<UINT64_MAX&&U(s+1)*(s+1)<=n)++s;return s;}
L inv(L a,L m){req(a<m&&m<(L(1)<<62),"inverse domain");int64_t t=0,u=1;L x=m,y=a;while(y){L k=x/y,r=x%y;x=y;y=r;int64_t v=t-int64_t(k)*u;t=u;u=v;}req(x==1,"nonunit");if(t<0)t+=m;return L(t);}
std::vector<uint32_t> primes;
void sieve_base(L limit){std::vector<bool> a(limit+1,true);a[0]=a[1]=false;for(L p=2;p<=limit;++p)if(a[p]){primes.push_back(p);if(p<=limit/p)for(L j=p*p;j<=limit;j+=p)a[j]=false;}}
// Only odd integers are represented. Every excluded position is a proper
// multiple of a prime; every composite has a prime divisor <= sqrt(hi).
template<class F> void prime_interval(L lo,L hi,F f){if(lo>hi)return;lo|=1;constexpr L S=1<<20;std::vector<uint8_t>a;for(L l=lo;l<=hi;){L h=std::min(hi,l+2*S-2);L count=(h-l)/2+1;a.assign(count,1);for(L p:primes){if(p==2)continue;if(p>h/p)break;L start=std::max(p*p,((l+p-1)/p)*p);if(!(start&1))start+=p;if(start<=h)for(L j=(start-l)/2;j<count;j+=p)a[j]=0;}for(L j=0;j<count;++j)if(a[j])f(l+2*j);if(hi-h<2)break;l=h+2;}}
struct Prefix{L p,A,B,C,h,lo,hi;};
bool ratio3(L B,L C,L q){return W(B)*W(2*q-1)*(2*q-1)*(2*q-1)<W(C)*q*q*q;}
struct Stat{L pcount=0,compat=0,cand=0,nonempty=0;U raw=0;std::vector<std::string> hits;};
void merge(Stat&a,const Stat&b){a.pcount+=b.pcount;a.compat+=b.compat;a.cand+=b.cand;a.nonempty+=b.nonempty;a.raw+=b.raw;a.hits.insert(a.hits.end(),b.hits.begin(),b.hits.end());}
void testq(const Prefix&t,L q,Stat&s){++s.pcount;if(t.B%q==0||std::gcd(t.C,2*q-1)!=1)return;++s.compat;
 U b=U(t.B)*(2*q-1),H=(b+1)/2;L d=2*(t.h*q-t.B),x0=q+2;req(d>=2*t.B&&d%4==0&&b%4==3,"upper invariant");U den=U(d)*x0-b;req(den>=U(2)*d+t.B,"positive denominator");U num=U(d)*x0*x0-H;L hi=narrow(num/(2*den)),lo=q+3;if(hi<lo)return;++s.nonempty;
 // Multiply the odd-product congruence by four: b(4T-1)=1+2d mod 4d.
 // b is odd; its inverse i modulo 4d is 3 mod 4; 4T-1=i+2d mod 4d.
 L m=4*d,i=inv(L(b%m),m),r=((i+2*d)%m+1)/4;req(i%4==3&&r<d,"residue");L T=lo+(r+d-lo%d)%d;if(T>hi)return;
 // Since 2b may exceed u64 but d is small, compute Q using quotient/remainder
 // to avoid a potentially >128-bit intermediate 2b*T.
 U base=(2*b)/d,rem=(2*b)%d;
 for(;;){++s.cand;U Q=base*T;U delta=rem*T;if(delta>=H){req((delta-H)%d==0,"Q integrality");Q+=(delta-H)/d;}else{req((H-delta)%d==0&&Q>=(H-delta)/d,"Q negative/inexact");Q-=(H-delta)/d;}
  if(Q&&(Q&1)&&U(T)*T>Q){U z=U(T)*T-Q;L k=root(z);if(U(k)*k==z&&k<T){L x=T-k,y=T+k;if(x>q&&x<y&&(x&1)&&(y&1)){req(W(d)*x*y+W(H)==W(b)*(W(x)+y),"bad terminal pair");s.hits.push_back(std::to_string(t.p)+","+std::to_string(q)+","+std::to_string(x)+","+std::to_string(y));}}}
  if(hi-T<d)break;T+=d;
 }
}
int main(int argc,char**argv){try{req(argc==4,"usage quotient p4lo p4hi");L c=std::stoull(argv[1]),pl=std::stoull(argv[2]),ph=std::stoull(argv[3]);req(c==92||c==94,"quotient");L A0=c==92?3926:7946,B0=c==92?22575:46683,C0=c*A0,D0=16*B0-C0;req(D0==(c==92?8:4),"prefix");L lo=8*B0/D0+1,hi=(32*B0-1)/D0;req(pl>=lo&&pl<=ph&&ph<=hi,"p4 range");
 // The global raw q5 cap follows by decreasing (2p-1)/(D0 p-8B0)
 // in p. The first compatible p4 is checked separately before setting sieve.
 sieve_base(100000);std::vector<Prefix> tasks;L totalp=0,eligible=0;
 prime_interval(pl,ph,[&](L p){++totalp;if(B0%p==0||std::gcd(C0,2*p-1)!=1)return;U a=2*p-1;if(U(B0)*a*a*a*a>=U(C0)*p*p*p*p)return;L A=A0*p,B=B0*(2*p-1),C=c*A,D=8*B-C;req(D>0&&D%4==0&&B%4==3,"four-prefix invariant");L h=D/4,L0=std::max(p+2,B/h+1),U0=(3*B-1)/h;if(L0>U0||!ratio3(B,C,L0))return;L a0=L0,b0=U0;while(a0<b0){L mid=a0+(b0-a0+1)/2;if(ratio3(B,C,mid))a0=mid;else b0=mid-1;}U0=a0;++eligible;L qlo=std::max(L0,(2*B+h-1)/h);if(qlo>U0)return;req(U0<=10000000000ULL&&root(U0)<=100000,"q5 sieve bound");req(U(U0+2)*(U0+2)/4<(U(1)<<63),"upper T bound");tasks.push_back({p,A,B,C,h,qlo,U0});});
 std::sort(tasks.begin(),tasks.end(),[](auto&a,auto&b){return a.hi-a.lo>b.hi-b.lo;});std::vector<Stat> stats(tasks.size());std::vector<std::string> err(tasks.size());double start=omp_get_wtime();
 #pragma omp parallel for schedule(dynamic,1)
 for(size_t j=0;j<tasks.size();++j){try{const auto&t=tasks[j];auto&s=stats[j];s.raw=t.hi-t.lo+1;prime_interval(t.lo,t.hi,[&](L q){testq(t,q,s);});}catch(const std::exception&e){err[j]=e.what();}}
 Stat total;for(size_t j=0;j<tasks.size();++j){req(err[j].empty(),err[j].c_str());merge(total,stats[j]);}for(auto&h:total.hits)std::cout<<"PAIR "<<h<<"\n";std::cout<<"COMPLETE c="<<c<<" p4lo="<<pl<<" p4hi="<<ph<<" p4prime="<<totalp<<" eligible="<<eligible<<" upper-prefixes="<<tasks.size()<<" raw-q="<<str(total.raw)<<" primeq="<<total.pcount<<" compatibleq="<<total.compat<<" nonempty="<<total.nonempty<<" sum-candidates="<<total.cand<<" pairs="<<total.hits.size()<<" seconds="<<omp_get_wtime()-start<<"\n";
}catch(const std::exception&e){std::cerr<<"ABORT "<<e.what()<<"\n";return 1;}}
