#include <array>
#include <vector>
#include <iostream>
#include <cstdint>
using namespace std;
// Each row is an F3 vector of 13 entries (12 coefficients and RHS), packed in two masks.
struct R {uint16_t a=0,b=0;};
R neg(R x){return {x.b,x.a};}
R add(R x,R y){uint16_t a=(x.a & ~(y.a|y.b)) | (y.a & ~(x.a|x.b)) | (x.b&y.b);uint16_t b=(x.b & ~(y.a|y.b)) | (y.b & ~(x.a|x.b)) | (x.a&y.a);return {a,b};}
bool insert(R x,array<R,12>& B){while((x.a|x.b)&4095){int j=__builtin_ctz((x.a|x.b)&4095);if(x.b>>j&1)x=neg(x);if(!(B[j].a|B[j].b)){B[j]=x;return true;}x=add(x,neg(B[j]));}return !((x.a|x.b)&4096);}
int main(){vector<int>C;for(int e=1;e<4095;e++){int s=0;for(int j=0;j<12;j++)if(e>>j&1)s^=j+4;if(!s)C.push_back(e);}cout<<"proper codewords "<<C.size()<<"\n";
int z[12]={}, lo[64],hi[64]; long long tot=0,pass=0;array<long long,13> hist{};
for(int code=0;code<177147;code++){int t=code,s=0;for(int j=0;j<11;j++){z[j]=t%3;t/=3;s+=z[j];}z[11]=(3-s%3)%3;lo[0]=hi[0]=0;for(int m=1;m<64;m++){int i=__builtin_ctz(m),p=m&(m-1);lo[m]=(lo[p]+z[i])%3;hi[m]=(hi[p]+z[i+6])%3;}
array<R,12>B{};bool ok=insert({4095,4096},B); // total beta = 2
for(int e:C)if((lo[e&63]+hi[e>>6])%3==0){if(!insert({uint16_t(e|4096),0},B)){ok=false;break;}}
tot++;if(ok){pass++;int rank=0;for(auto a:B)rank+=!!(a.a|a.b);hist[rank]++;if(pass<10){cout<<"survivor "<<code<<" z=";for(int v:z)cout<<v;cout<<" rank "<<rank<<"\n";}}}
cout<<"checked "<<tot<<" survivors "<<pass<<"\n";for(int i=0;i<13;i++)if(hist[i])cout<<"rank "<<i<<" count "<<hist[i]<<"\n";
return pass==0 && tot==177147 && C.size()==254 ? 0 : 1;
}
