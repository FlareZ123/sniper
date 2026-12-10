#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <vector>
using U=uint32_t;using L=int64_t;
struct Field{
 unsigned n,N,poly=0,trmask=0;std::vector<U> ex,lg,sq,iv;
 Field(unsigned n):n(n),N(1u<<n),ex(2*(N-1)),lg(N),sq(N),iv(N){
  for(U p=N|1;p<2*N;p+=2){U a=1,j=0;do{ex[j++]=a;a<<=1;if(a&N)a^=p;}while(a!=1&&j<N-1);if(j==N-1&&a==1){poly=p;break;}}
  assert(poly);for(U j=0;j<N-1;++j){lg[ex[j]]=j;ex[j+N-1]=ex[j];}
  for(U x=1;x<N;++x){sq[x]=mul(x,x);iv[x]=ex[N-1-lg[x]];}
  for(U j=0;j<n;++j){U x=1u<<j,a=x,t=0;for(U k=0;k<n;++k){t^=a;a=sq[a];}assert(t<=1);if(t)trmask|=x;}
 }
 U mul(U a,U b)const{return a&&b?ex[lg[a]+lg[b]]:0;}
 U tr(U x)const{return __builtin_parity(x&trmask);}
};
// Masks 0..5 = (j=0,t=1,2), (j=1,t=1,2), (j=2,t=1,2).
// Every nonempty mask gives an AS curve with 2*wt(mask) simple poles.
int main(int argc,char**argv){unsigned start=argc>1?std::atoi(argv[1]):1,end=argc>2?std::atoi(argv[2]):11;for(unsigned m=start;m<=end;++m){
 Field F(2*m);U r=F.ex[(F.N-1)/3];assert(r!=1&&F.mul(r,r)==(r^1));std::array<U,3> rp{1,r,r^1};
 std::array<std::array<L,64>,7> counts{}; // row 0: no pole; row 1+l: pole of function l.
 for(U z=0;z<F.N;++z){U pat=0,missing=0;for(unsigned j=0;j<3;++j){U a=F.mul(rp[(3-j)%3],z),h=a^F.sq[a];for(unsigned t=1;t<=2;++t){U k=2*j+t-1,den=1^F.mul(1^rp[t],h);if(!den){assert(!missing);missing=k+1;}else pat|=F.tr(F.mul(h^1,F.iv[den]))<<k;}}++counts[missing][pat];}
 std::cout<<m<<","<<F.poly<<","<<counts[0][63]/12;assert(counts[0][63]%12==0);L poles=0;for(unsigned k=1;k<=6;++k){L p=std::accumulate(counts[k].begin(),counts[k].end(),L(0));assert(p==(m%2?0:2));poles+=p;}
 assert(poles==(m%2?0:12));
 for(U mask=1;mask<64;++mask){L S=0;for(U row=0;row<7;++row){if(row&&(mask&(1u<<(row-1))))continue;for(U pat=0;pat<64;++pat)S+=(__builtin_parity(mask&pat)?-1:1)*counts[row][pat];}L chiInf=(m*__builtin_popcount(mask))%2?-1:1;L A=-S-chiInf;std::cout<<","<<A;}
 std::cout<<"\n"<<std::flush;
 }}
