// Exact c=86, seven-factor even residual (2,5,109,11719,q,x,y).
// Specialized upper-q sweep using the ordered half-sum lattice.
// Build: g++ -O3 -march=native -std=c++17 -fopenmp c86_top.cpp -o c86_top
#include <algorithm>
#include <array>
#include <cassert>
#include <cmath>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <stdexcept>
#include <string>
#include <vector>
#include <omp.h>
using L=uint64_t; using U=__uint128_t; using I=__int128_t;
constexpr L A=12773710,B=137317383,C=86*A;
constexpr U MAX=~U(0);
static_assert(8*B-C==4 && B%4==3);
void req(bool b,const char*s){if(!b)throw std::runtime_error(s);}
std::string str(U a){if(!a)return "0";std::string s;while(a){s+=char('0'+a%10);a/=10;}std::reverse(s.begin(),s.end());return s;}
L narrow(U a){req(a<=UINT64_MAX,"u64 overflow");return L(a);}
U add(U a,U b){req(a<=MAX-b,"add overflow");return a+b;}
U mul(U a,U b){req(!b||a<=MAX/b,"multiply overflow");return a*b;}
L root(U n){L s=(L)sqrtl((long double)n);while(U(s)*s>n)--s;while(s<UINT64_MAX&&U(s+1)*(s+1)<=n)++s;return s;}
L ceildiv(U a,U b){return narrow(a/b+(a%b!=0));}
L inv(L a,L m){I t=0,u=1;L x=m,y=a%m;while(y){L k=x/y,z=x%y;x=y;y=z;I v=t-I(k)*u;t=u;u=v;}req(x==1,"nonunit");t%=I(m);if(t<0)t+=m;return L(t);}
std::vector<L> base;
void sieve_base(L hi){L cap=root(hi);std::vector<bool> p(cap+1,true);p[0]=p[1]=false;for(L i=2;i<=cap;++i)if(p[i]){base.push_back(i);if(i<=cap/i)for(L j=i*i;j<=cap;j+=i)p[j]=false;}}
std::vector<bool> segment(L lo,L hi){std::vector<bool> p(hi-lo+1,true);for(L d:base){if(d>hi/d)break;L s=std::max(d*d,((lo+d-1)/d)*d);for(L j=s;j<=hi;j+=d)p[j-lo]=false;}return p;}
constexpr uint64_t qr64=0x202021202030213ULL;
struct Stat {L primes=0,compat=0,tasks=0,empty=0;U raw=0,tests=0;std::vector<std::string> hits;};
void merge(Stat&a,const Stat&b){a.primes+=b.primes;a.compat+=b.compat;a.tasks+=b.tasks;a.empty+=b.empty;a.raw+=b.raw;a.tests+=b.tests;a.hits.insert(a.hits.end(),b.hits.begin(),b.hits.end());}
struct Wheel{L m=1;std::vector<L> offsets{0};};
void extend(Wheel&w,L p,const std::vector<bool>&ok,L width){req(std::gcd(w.m,p)==1,"wheel noncoprime");std::vector<L> out;for(L j:w.offsets)for(L k=0;k<p;++k){L z=j+w.m*k;if(z<width&&ok[z%p])out.push_back(z);}w.offsets.swap(out);w.m*=p;}
void testq(L q,Stat& st){++st.primes;if(B%q==0||std::gcd(C,2*q-1)!=1)return;++st.compat;
 L b=B*(2*q-1),d=2*(q-B),H=(b+1)/2;
 req(b%4==3&&d%2==0&&std::gcd(b,d)==1,"terminal invariant");
 U K=U(b)*b-U(d)*H;L lo=std::max(q+2,b/d+1);if(!(lo&1))++lo;L hi=narrow((U(b)+root(K-1))/d);if(!(hi&1))--hi;if(lo>hi){++st.empty;return;}++st.tasks;
 U u0=U(d)*lo-b,u1=U(d)*hi-b;req(u0>0&&u0<=u1&&u1*u1<K,"factor interval");
 L low=ceildiv(u1+(K/u1)+(K%u1!=0)+2*U(b),2*U(d));
 L high=narrow((u0+K/u0+2*U(b))/(2*U(d)));
 L res=U((b+1)/4+d/2)%d*inv(b,d)%d;
 L first=narrow(U(low)+(U(res)+d-low%d)%d);
 if(first>high){++st.empty;return;}
 L width=(high-first)/d+1;st.raw+=width;
 U n0=2*U(b)*first;req(n0>=H&&(n0-H)%d==0,"lattice formula");U Q0=(n0-H)/d;req(Q0%2==1,"odd product");
 U lastT=U(first)+U(d)*(width-1),lastQ=add(Q0,mul(2*U(b),width-1));mul(lastT,lastT);(void)lastQ;
 Wheel w;
 auto local=[&](L m,bool prime){std::vector<bool> squares(m,false),ok(m,false);for(L h=0;h<m;++h)squares[h*h%m]=true;bool tr=prime&&((U(C)*q)%m==0);for(L j=0;j<m;++j){L t=(first%m+U(d%m)*j)%m,Q=(Q0%m+U(2*b%m)*j)%m;if(prime&&!Q)continue;if(tr&&(4*Q+4*m+1-4*t)%m==0)continue;ok[j]=squares[(t*t+m-Q)%m];}return ok;};
 if(width>=128)extend(w,64,local(64,false),width);
 for(L p:{3,5,7,11,13,17,19,23,29,31}){if(w.offsets.empty()||U(width)<U(w.m)*32||U(w.offsets.size())*p>20000)break;extend(w,p,local(p,true),width);}
 for(L j0:w.offsets){if(j0>=width)continue;L j=j0;U t=U(first)+U(d)*j,Q=Q0+2*U(b)*j,step=U(d)*w.m,qstep=2*U(b)*w.m;for(;;){++st.tests;U tt=t*t;if(tt>Q){U delta=tt-Q;if((qr64>>L(delta%64))&1){L h=root(delta);if(U(h)*h==delta&&h<t){U x=t-h,y=t+h;if(x>=lo&&x<=hi&&y>x&&(x&1)&&(y&1)){U u=U(d)*x-b,v=U(d)*y-b;req(K%u==0&&K/u==v,"invalid hit");st.hits.push_back(std::to_string(q)+","+str(x)+","+str(y));}}}}if(width-1-j<w.m)break;j+=w.m;t+=step;Q+=qstep;}}
}
int main(int argc,char**argv){try{L lo=2*B+1,hi=3*B-1;if(argc==3){lo=std::stoull(argv[1]);hi=std::stoull(argv[2]);}else req(argc==1,"usage: [lo hi]");req(lo>=2*B+1&&hi<=3*B-1&&lo<=hi,"outside upper-q region");sieve_base(hi);constexpr L BS=1<<20;L n=(hi-lo)/BS+1;std::vector<Stat> stats(n);std::vector<std::string> errors(n);double start=omp_get_wtime();
 #pragma omp parallel for schedule(dynamic,1)
 for(L i=0;i<n;++i){try{L a=lo+i*BS,b=std::min(hi,a+BS-1);auto p=segment(a,b);for(L q=a|1;q<=b;q+=2)if(p[q-a])testq(q,stats[i]);}catch(const std::exception&e){errors[i]=e.what();}}
 Stat total;for(L i=0;i<n;++i){req(errors[i].empty(),errors[i].c_str());merge(total,stats[i]);}for(auto&s:total.hits)std::cout<<"PAIR "<<s<<"\n";std::cout<<"COMPLETE lo="<<lo<<" hi="<<hi<<" segments="<<n<<" primeq="<<total.primes<<" compatibleq="<<total.compat<<" tasks="<<total.tasks<<" empty="<<total.empty<<" raw-sums="<<str(total.raw)<<" tested-sums="<<str(total.tests)<<" pairs="<<total.hits.size()<<" seconds="<<omp_get_wtime()-start<<"\n";
}catch(const std::exception&e){std::cerr<<"ABORT "<<e.what()<<"\n";return 1;}}
