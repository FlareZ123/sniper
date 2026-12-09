// Exact affine-quotient code certificate for w=T in the rank-five twisted core.
// g++ -O3 -std=c++17 twisted-binary-partial-orbits-agent16.cpp -o check && ./check
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using U=uint64_t;
int mul(int a,int b){int c=0;while(b){if(b&1)c^=a;b>>=1;a<<=1;if(a&32)a^=37;}return c;}
int trace(int a){int r=0;for(int i=0;i<5;i++){r^=a;a=mul(a,a);}assert(r<2);return r;}
int inv(int a){assert(a);for(int b=1;b<32;b++)if(mul(a,b)==1)return b;assert(false);return 0;}
int lin(const std::array<int,5>&a,int x){int y=0;for(int j=0;j<5;j++)if(x>>j&1)y^=a[j];return y;}
const std::array<int,5> pi={1,2,4,14,23},delta={9,3,7,19,15};
const std::array<std::array<int,5>,5> F={{{8,0,0,0,0},{0,0,0,0,16},{0,0,0,22,1},{0,0,26,16,8},{0,4,16,31,12}}};
int bil(int a,int w){int y=0;for(int i=0;i<5;i++)if(a>>i&1)y^=lin(F[i],w);return y;}
int J(int a,int w){return mul(lin(pi,a),w)>>1;}
int psi(int z){return 2*z^trace(2*z);}
int wt(U v){return __builtin_popcountll((v|(v>>1)|(v>>2)|(v>>3))&0x1111111111111111ULL);}
bool add(std::array<U,64>&basis,U x){while(x){int i=63-__builtin_clzll(x);if(basis[i])x^=basis[i];else{basis[i]=x;return true;}}return false;}
int main(){
 std::array<bool,32> a={},b={};
 for(int t=0;t<32;t++){assert(!a[lin(pi,t)]&&!b[lin(delta,t)]);a[lin(pi,t)]=b[lin(delta,t)]=true;if(t){int w=inv(lin(pi,t));assert(!trace(mul(inv(t),lin(delta,w))));assert(trace(mul(inv(t),bil(t,w)))==1);}}
 const int w=2;int t0=0;for(int t=1;t<32;t++)if(!J(t,w)){assert(!t0);t0=t;}assert(t0);int it0=inv(t0),f=bil(t0,w);
 std::array<int,16> j={};for(int z=0;z<16;z++){j[z]=-1;for(int t=0;t<32;t++)if(J(t,w)==z){j[z]=t;break;}assert(j[z]>=0);}for(int a=0;a<16;a++)for(int b=0;b<16;b++)assert(j[a^b]==(j[a]^j[b]));
 auto project=[&](int y,int x){int z=mul(it0,y);z^=trace(z)?(mul(it0,f)^x):0;assert(!trace(z));return z>>1;};
 U q=0;for(int a=0;a<16;a++){int x=psi(a);assert(!trace(x)&&(x>>1)==a);q|=U(project(mul(x,j[a]),x))<<(4*a);}
 std::array<U,64> basis={};std::vector<U> bs;for(int i=0;i<5;i++)for(int k=0;k<5;k++){
  U v=0;for(int a=0;a<16;a++)if(i==4||(a>>i&1))v|=U(project(1<<k,psi(a)))<<(4*a);
  if(add(basis,v))bs.push_back(v);
 }assert(bs.size()==24);
 U word=q;std::array<uint64_t,17> hist={};std::vector<U> minimum;
 for(int i=0;i<(1<<24);i++){if(i)word^=bs[__builtin_ctz((unsigned)i)];int n=wt(word);hist[n]++;assert(n>=8);if(n==8)minimum.push_back(word);}
 const std::array<uint64_t,17> expected={0,0,0,0,0,0,0,0,37,456,4668,34072,212110,993208,3190684,6365928,5976053};
 assert(hist==expected&&minimum.size()==37);
 int pairs=0;for(size_t i=0;i<minimum.size();i++)for(size_t j=0;j<i;j++){
  bool conflict=false;for(int x=0;x<16;x++){int a=(minimum[i]>>(4*x))&15,b=(minimum[j]>>(4*x))&15;if(a&&b&&a!=b)conflict=true;}
  assert(conflict);pairs++;
 }assert(pairs==666);
 std::cout<<"PASS: rank 24, 16777216 words, minimum weight 8, 37 minimum words, 666 conflicting pairs\n";
 for(auto n:hist)std::cout<<n<<",";std::cout<<"\n";
}
