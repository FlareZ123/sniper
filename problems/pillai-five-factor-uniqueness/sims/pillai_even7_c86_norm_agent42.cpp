// Specialized exact lower-q normalized-wheel hybrid for c=86 prefix 2,5,109,11719.
// g++ -O3 -march=native -std=c++17 -fopenmp c86_norm.cpp -o c86_split
#include <algorithm>
#include <array>
#include <cmath>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <stdexcept>
#include <string>
#include <vector>
#include <omp.h>
using L=uint64_t;using U=__uint128_t;using I=__int128_t;
constexpr L A=12773710,B=137317383,C=86*A;
constexpr U MAX=~U(0);constexpr L M=3*5*7*11*13;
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
constexpr L qr64=0x202021202030213ULL;
std::array<L,64> qr{};
std::array<std::array<L,64>,64> dm{}; // direct admissibility masks by prime and q residue
std::vector<std::vector<uint16_t>> directwheel(M),sumwheel(M);
std::array<std::array<L,64>,64> nm{},ni{};
std::array<std::array<bool,64>,64> nt{};
std::array<L,64> ce{};
constexpr std::array<L,12> primes={3,5,7,11,13,17,19,23,29,31,43,47};
void init_wheels(){for(L p:primes){for(L x=0;x<p;++x)qr[p]|=L(1)<<(x*x%p);for(L q=1;q<p;++q){L b=B%p*((2*q+p-1)%p)%p,d=2*(q+p-B%p)%p,H=(b+1)*((p+1)/2)%p;bool tr=C%p==0;
 for(L x=1;x<p;++x){if(tr&&(2*x+p-1)%p==0)continue;for(L y=1;y<p;++y){if(tr&&(2*y+p-1)%p==0)continue;if((d*x%p*y+H)%p==b*(x+y)%p){dm[p][q]|=L(1)<<x;break;}}}
 // Normalized sum coordinate a increases by 1 per lattice point.
 // If d is a unit take a=t/d; otherwise take a=Q/(2b).
 if(!d&&!b)continue;nt[p][q]=d!=0;ni[p][q]=inv(d?d:(2*b)%p,p);
 for(L a=0;a<p;++a){L t,Q;if(d){t=d*a%p;Q=(2*b*a+p-H*ni[p][q]%p)%p;}else{Q=2*b*a%p;t=H*ni[p][q]%p;}
 if(Q&&(!tr||(4*Q+4*p+1-4*t)%p!=0)&&((qr[p]>>((t*t+p-Q)%p))&1))nm[p][q]|=L(1)<<a;}
 }}
 for(L p:{3,5,7,11,13})ce[p]=(M/p)*inv((M/p)%p,p);
 for(L q=0;q<M;++q){if(std::gcd(q,M)!=1)continue;for(int which=0;which<2;++which){std::vector<L> r{0};L m=1;for(L p:{3,5,7,11,13}){std::vector<L> next;L mask=(which?nm:dm)[p][q%p];for(L a:r)for(L k=0;k<p;++k){L b=a+m*k;if((mask>>(b%p))&1)next.push_back(b);}r.swap(next);m*=p;}auto& out=(which?sumwheel:directwheel)[q];out.reserve(r.size());for(L a:r)out.push_back(uint16_t(which?a:((a&1)?a:a+M)));std::sort(out.begin(),out.end());}}
}
struct Stat{L prime=0,compat=0,tasks=0,empty=0;U rawD=0,rawS=0,divs=0,squares=0;std::vector<std::string> hits;};
void merge(Stat&a,const Stat&b){a.prime+=b.prime;a.compat+=b.compat;a.tasks+=b.tasks;a.empty+=b.empty;a.rawD+=b.rawD;a.rawS+=b.rawS;a.divs+=b.divs;a.squares+=b.squares;a.hits.insert(a.hits.end(),b.hits.begin(),b.hits.end());}
struct Task{L q,b,d,H,lo,hi;U K;};
void record(const Task&t,U x,U y,Stat&st){if(x<t.lo||x>t.hi||x>=y||!(x&1)||!(y&1))return;U u=mul(t.d,x)-t.b,v=mul(t.d,y)-t.b;req(u>0&&t.K%u==0&&t.K/u==v,"invalid hit");st.hits.push_back(std::to_string(t.q)+","+str(x)+","+str(y));}
#define ALLOW(P,X,MASK) (((MASK)[P]>>((X)%P))&1)
void direct(const Task&t,L hi,Stat&st){if(hi<t.lo)return;L n=(hi-t.lo)/2+1;st.rawD+=n;
 const auto& w=directwheel[t.q%M];if(w.empty())return;std::array<L,64> mask{};for(L p:primes)mask[p]=dm[p][t.q%p];L block=t.lo/(2*M)*(2*M);auto it=std::lower_bound(w.begin(),w.end(),t.lo-block);
 while(block<=hi){for(;it!=w.end();++it){L x=block+*it;if(x>hi)return;
 if(!(ALLOW(17,x,mask)&&ALLOW(19,x,mask)&&ALLOW(23,x,mask)&&ALLOW(29,x,mask)&&ALLOW(31,x,mask)&&ALLOW(43,x,mask)&&ALLOW(47,x,mask)))continue;
 L u=narrow(U(t.d)*x-t.b);++st.divs;if(t.K%u==0){U v=t.K/u;req((v+t.b)%t.d==0,"automatic divisibility");record(t,x,(v+t.b)/t.d,st);}}
 if(hi-block<2*M)break;block+=2*M;it=w.begin();}
}
struct Range{L first=0,width=0;};
Range range(const Task&t,L lo,L hi){if(lo>hi)return {};U u0=U(t.d)*lo-t.b,u1=U(t.d)*hi-t.b;req(u0>0&&u0<=u1&&u1*u1<t.K,"factor interval");L low=ceildiv(u1+t.K/u1+(t.K%u1!=0)+2*U(t.b),2*U(t.d));L high=narrow((u0+t.K/u0+2*U(t.b))/(2*U(t.d)));L res=U((t.b+1)/4+t.d/2)%t.d*inv(t.b,t.d)%t.d;L first=narrow(U(low)+(U(res)+t.d-low%t.d)%t.d);if(first>high)return {};return {first,(high-first)/t.d+1};}
L sum_mask(const Task&t,L first,U Q0,L p){L ans=0,t0=first%p,Q=Q0%p,dt=t.d%p,dQ=2*t.b%p;bool tr=p!=64&&C%p==0;L squares=p==64?qr64:qr[p];for(L j=0;j<p;++j){if((p==64||Q)&&(!tr||(4*Q+4*p+1-4*t0)%p!=0)&&((squares>>((t0*t0+p-Q)%p))&1))ans|=L(1)<<j;t0+=dt;if(t0>=p)t0-=p;Q+=dQ;if(Q>=p)Q-=p;}return ans;}
void sums(const Task&t,Range r,Stat&st){if(!r.width){++st.empty;return;}st.rawS+=r.width;U n0=2*U(t.b)*r.first;req(n0>=t.H&&(n0-t.H)%t.d==0,"lattice formula");U Q0=(n0-t.H)/t.d;req(Q0&1,"odd product");U T=U(r.first)+U(t.d)*(r.width-1);mul(T,T);add(Q0,mul(2*U(t.b),r.width-1));
 const auto& w=sumwheel[t.q%M];if(w.empty())return;L shift=0;for(L p:{3,5,7,11,13}){L q=t.q%p;req(ni[p][q]!=0,"bad normalized coordinate");L z=(nt[p][q]?r.first%p:L(Q0%p))*ni[p][q]%p;shift+=ce[p]*z;}shift%=M;
 std::array<L,64> mask{};mask[0]=sum_mask(t,r.first,Q0,64);if(!mask[0])return;for(L p:{17,19,23,29,31,43,47}){mask[p]=sum_mask(t,r.first,Q0,p);if(!mask[p])return;}
 req(r.width<=UINT64_MAX-M,"sum interval overflow");L end=r.width+shift-1;L block=0;auto it=std::lower_bound(w.begin(),w.end(),shift);
 while(block<=end){for(;it!=w.end();++it){L pos=block+*it;if(pos>end)return;L j=pos-shift;
 if(!((mask[0]>>(j%64))&1))continue;if(!(ALLOW(17,j,mask)&&ALLOW(19,j,mask)&&ALLOW(23,j,mask)&&ALLOW(29,j,mask)&&ALLOW(31,j,mask)&&ALLOW(43,j,mask)&&ALLOW(47,j,mask)))continue;
 U t0=U(r.first)+U(t.d)*j,Q=Q0+2*U(t.b)*j,tt=t0*t0;++st.squares;if(tt>Q){U delta=tt-Q;L h=root(delta);if(U(h)*h==delta&&h<t0)record(t,t0-h,t0+h,st);}}
 if(end-block<M)break;block+=M;it=w.begin();}

}
void testq(L q,Stat&st,L weight){++st.prime;if(B%q==0||std::gcd(C,2*q-1)!=1)return;++st.compat;L b=B*(2*q-1),d=2*(q-B),H=(b+1)/2;req(b%4==3&&d%2==0&&std::gcd(b,d)==1,"terminal invariant");U K=U(b)*b-U(d)*H;L lo=std::max(q+2,b/d+1);if(!(lo&1))++lo;L hi=narrow((U(b)+root(K-1))/d);if(!(hi&1))--hi;if(lo>hi)return;++st.tasks;
 Task t{q,b,d,H,lo,hi,K};U cut=root(K/d/weight),u0=U(d)*lo-b,u1=U(d)*hi-b;
 if(cut<u0){sums(t,range(t,lo,hi),st);return;}if(cut>=u1){direct(t,hi,st);return;}
 L h=narrow((cut-u0)/(2*U(d)));L mid=narrow(U(lo)+2*U(h));req(mid>=lo&&mid<hi,"split interval");direct(t,mid,st);sums(t,range(t,mid+2,hi),st);
}
int main(int argc,char**argv){try{req(argc==3||argc==4,"usage lo hi [weight]");L lo=std::stoull(argv[1]),hi=std::stoull(argv[2]),weight=argc==4?std::stoull(argv[3]):4;req(lo>B&&hi<=3*B-1&&lo<=hi&&weight>0,"outside residual interval");sieve_base(hi);init_wheels();constexpr L BS=1<<18;L n=(hi-lo)/BS+1;std::vector<Stat> stats(n);std::vector<std::string> errors(n);double start=omp_get_wtime();
 #pragma omp parallel for schedule(dynamic,1)
 for(L i=0;i<n;++i){try{L a=lo+i*BS,b=std::min(hi,a+BS-1);auto p=segment(a,b);for(L q=a|1;q<=b;q+=2)if(p[q-a])testq(q,stats[i],weight);}catch(const std::exception&e){errors[i]=e.what();}}
 Stat total;for(L i=0;i<n;++i){req(errors[i].empty(),errors[i].c_str());merge(total,stats[i]);}for(auto&s:total.hits)std::cout<<"PAIR "<<s<<"\n";std::cout<<"COMPLETE lo="<<lo<<" hi="<<hi<<" weight="<<weight<<" segments="<<n<<" primeq="<<total.prime<<" compatibleq="<<total.compat<<" tasks="<<total.tasks<<" empty="<<total.empty<<" raw-direct="<<str(total.rawD)<<" raw-sums="<<str(total.rawS)<<" divisor-tests="<<str(total.divs)<<" square-tests="<<str(total.squares)<<" pairs="<<total.hits.size()<<" seconds="<<omp_get_wtime()-start<<"\n";
}catch(const std::exception&e){std::cerr<<"ABORT "<<e.what()<<"\n";return 1;}}
