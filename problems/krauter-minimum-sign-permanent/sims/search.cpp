#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <random>
#include <vector>
using U=__uint128_t;using V=uint64_t;using I=int64_t;
#ifndef ORDER
#define ORDER 34
#endif
constexpr int N=ORDER,M=N-2,Odd=M%2;
#ifndef PAIRS
#define PAIRS ((ORDER-2)/2)
#endif
constexpr int E=M-2*PAIRS;
constexpr int log2floor(int x){int i=0;while(x>1){x>>=1;i++;}return i;}constexpr int shift=M-log2floor(M+1)+(Odd?M-1:(E?-1:0));constexpr int W=(128-shift<64?128-shift:64);constexpr V Mask=~V(0)>>(64-W), SubMask=Mask>>1;
constexpr V Target=V(1)<<((N-log2floor(N+1))-(M-log2floor(M+1)));
constexpr int L=(N-1)/2,R=N-1-L;constexpr unsigned H=1u<<L,J=1u<<R,T=1u<<(L+2);
struct Slot {V key;uint32_t tag;uint32_t mask;};
std::vector<Slot> table(T);std::vector<V> sums1(H),sums2(J);
V mix(V x){x^=x>>30;x*=0xbf58476d1ce4e5b9ULL;x^=x>>27;x*=0x94d049bb133111ebULL;return x^(x>>31);}
void make_sums(const std::array<V,N>& b,int off,std::vector<V>& ss){ss[0]=0;for(unsigned m=1;m<ss.size();m++){unsigned low=m&-m;ss[m]=(ss[m-low]+b[off+__builtin_ctz(low)])&SubMask;}}
int main(int argc,char**argv){assert(argc>=4);std::ifstream f(argv[1]);std::array<std::array<V,N>,N> c{};unsigned maxbits=0;for(int i=0;i<N;i++)for(int j=i+1;j<N;j++){V hi,lo;assert(bool(f>>hi>>lo));U raw=(U(hi)<<64)|lo;assert((raw&((U(1)<<shift)-1))==0);V a=V(raw>>shift)&Mask;c[i][j]=c[j][i]=a;V ab=std::min(a,(-a)&Mask);if(ab)maxbits=std::max(maxbits,64u-__builtin_clzll(ab));}
 V tot=0,g=0;for(int i=0;i<N;i++){V s=0;for(int j=0;j<N;j++){s+=c[i][j];g|=4*c[i][j];}g|=2*s;tot+=s;}V gg=g&-g;std::cerr<<"base total mod 2*target="<<(tot%(2*Target))<<" difference gcd power2="<<gg<<"\n";if(gg&&(tot-Target)%gg&&(tot+Target)%gg){std::cout<<"modular obstruction: no completion\n";return 2;}
 std::cerr<<"n="<<N<<" normalized modulus bits="<<W<<" max representative bits="<<maxbits<<" target="<<Target<<"\n";V seed=std::stoull(argv[2]);int trials=std::stoi(argv[3]);std::mt19937_64 rng(seed);auto st=std::chrono::steady_clock::now();int hits=0,maxhits=argc>=5?std::stoi(argv[4]):1;
 for(int it=1;it<=trials;it++){
  V bits=rng();std::array<int,N>x{},y{};x[0]=1;for(int i=1;i<N;i++)x[i]=((bits>>(i-1))&1)?1:-1;
  std::array<V,N>b{};V sum=0;for(int j=0;j<N;j++){V z=0;for(int i=0;i<N;i++){if(x[i]>0)z+=c[i][j];else z-=c[i][j];}b[j]=z&Mask;sum+=z;}sum&=Mask;if((sum-Target)&1)continue;
  make_sums(b,1,sums1);make_sums(b,1+L,sums2);uint32_t tag=it;
  for(unsigned i=0;i<H;i++){V key=sums1[i];unsigned idx=mix(key)&(T-1);while(table[idx].tag==tag&&table[idx].key!=key)idx=(idx+1)&(T-1);table[idx]={key,tag,i};}
  for(int sgn:{1,-1}){V tar=((sum-(sgn>0?Target:-Target))&Mask)>>1;for(unsigned j=0;j<J;j++){V key=(tar-sums2[j])&SubMask;unsigned idx=mix(key)&(T-1);while(table[idx].tag==tag&&table[idx].key!=key)idx=(idx+1)&(T-1);if(table[idx].tag==tag){unsigned m=table[idx].mask;y[0]=1;for(int i=1;i<=L;i++)y[i]=(m>>(i-1)&1)?-1:1;for(int i=1+L;i<N;i++)y[i]=(j>>(i-1-L)&1)?-1:1;V check=0;for(int i=0;i<N;i++)for(int k=0;k<N;k++){if(x[i]==y[k])check+=c[i][k];else check-=c[i][k];}assert((check&Mask)==((sgn>0?Target:-Target)&Mask));std::cout<<"found trial "<<it<<" seed "<<seed<<" sign "<<sgn<<"\n";for(int a:x)std::cout<<(a>0?'+':'-');std::cout<<"\n";for(int a:y)std::cout<<(a>0?'+':'-');std::cout<<"\n"<<std::flush;if(++hits>=maxhits)return 0;}}}
  if(it%1000==0)std::cerr<<"trial "<<it<<" seconds "<<std::chrono::duration<double>(std::chrono::steady_clock::now()-st).count()<<"\n";
 }
 std::cout<<"finished "<<hits<<" hits\n";
}
