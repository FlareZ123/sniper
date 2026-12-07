#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <functional>
#include <iostream>
#include <vector>
using namespace std;
// Compile with -DDEG=12 or -DDEG=13 (default 12).
#ifndef DEG
#define DEG 12
#endif
static_assert(DEG==12 || DEG==13);
constexpr unsigned Q=1u<<DEG, M=DEG==12?0x1053:0x201b, RHS=1u<<21;
constexpr int H=DEG==12?5:6, TARGET=DEG-1;
unsigned mul(unsigned x,unsigned y){unsigned z=0;while(y){if(y&1)z^=x;y>>=1;x<<=1;if(x&Q)x^=M;}return z;}
unsigned sq(unsigned x){return mul(x,x);}
unsigned tr(unsigned x){unsigned y=x;for(int i=1;i<DEG;i++){x=sq(x);y^=x;}assert(y<2);return y;}
unsigned dot(unsigned x,unsigned y){return __builtin_parity(x&y);}
unsigned rkadd(unsigned x,unsigned *b){while(x){int i=31-__builtin_clz(x);if(b[i])x^=b[i];else{b[i]=x;return 1;}}return 0;}
unsigned wedge[64][64], diag[64], xbas[H],ybas[H],logg[Q],expp[2*Q];
unsigned product(unsigned x,unsigned y){return expp[logg[x]+logg[y]];}
uint64_t total=0,target=0,pass=0,rankhist[DEG+1]={},nullhist[22]={};
void examine(const vector<unsigned>& b){assert(b.size()==6);unsigned w[64]={};for(unsigned x=1;x<64;x++)w[x]=w[x&(x-1)]^b[__builtin_ctz(x)];unsigned gb[DEG]={};unsigned d=0;for(int i=0;i<6;i++)for(int j=i;j<6;j++)d+=rkadd(product(b[i],b[j]),gb);assert(d<=TARGET);++total;++rankhist[d];if(d!=TARGET)return;++target;
 unsigned rows[Q]={};for(unsigned x=1;x<64;x++){rows[product(w[x],w[x])]^=diag[x]^RHS;for(unsigned y=x+1;y<64;y++)rows[product(w[x],w[y])]^=wedge[x][y]^RHS;}
 unsigned piv[21]={},r=0;for(unsigned p=1;p<Q;p++){unsigned x=rows[p];while(x&(RHS-1)){int i=31-__builtin_clz(x&(RHS-1));if(piv[i])x^=piv[i];else{piv[i]=x;r++;x=0;break;}}if(x==RHS)return;}
 ++pass;++nullhist[21-r];if(pass<=10){cout<<"PASS W:";for(auto x:b)cout<<" "<<x;cout<<" nullity="<<21-r<<endl;}
}
unsigned eval(unsigned x,const unsigned *b){unsigned y=0;for(int i=0;i<H;i++)if(x>>i&1)y^=b[i];return y;}
void lift(vector<unsigned> a){int k=a.size();vector<unsigned> ann;unsigned p[H]={};for(unsigned y=1;y<(1u<<H);y++){bool ok=true;for(auto x:a)if(dot(x,y))ok=false;if(ok&&rkadd(y,p))ann.push_back(y);}assert(ann.size()==H-k);vector<unsigned> dual;for(int i=0;i<k;i++){unsigned target=1u<<i;for(unsigned y=0;y<(1u<<H);y++){unsigned v=0;for(int j=0;j<k;j++)v|=dot(a[j],y)<<j;if(v==target){dual.push_back(y);break;}}}assert(dual.size()==k);
 for(unsigned s=0;s<(1u<<(k*(k+1)/2));s++){unsigned B[H]={};int l=0;for(int i=0;i<k;i++)for(int j=i;j<k;j++,l++)if(s>>l&1){B[i]|=1u<<j;B[j]|=1u<<i;}vector<unsigned>b;if(DEG==12)b.push_back(1);for(int i=0;i<k;i++){unsigned y=0;for(int j=0;j<k;j++)if(B[i]>>j&1)y^=dual[j];b.push_back(eval(a[i],xbas)^eval(y,ybas));}for(auto y:ann)b.push_back(eval(y,ybas));examine(b);}
}
int main(){// verify x is primitive, hence modulus irreducible via full multiplicative cycle
 unsigned x=1;bool seen[Q]={};for(unsigned i=0;i<Q-1;i++){assert(x&& !seen[x]);seen[x]=true;logg[x]=i;expp[i]=x;x=mul(x,2);}assert(x==1);for(unsigned i=Q-1;i<2*Q;i++)expp[i]=expp[i-(Q-1)];
 // Symplectic pairs in trace-zero: quotient by <1> for DEG=12; nondegenerate for DEG=13.
 for(int i=0;i<H;i++){for(unsigned u=2;u<Q;u++){if(tr(u))continue;bool ok=true;for(int j=0;j<i;j++)if(tr(mul(u,xbas[j]))||tr(mul(u,ybas[j])))ok=false;if(!ok)continue;for(unsigned v=2;v<Q;v++){if(tr(v)||!tr(mul(u,v)))continue;bool ok2=true;for(int j=0;j<i;j++)if(tr(mul(v,xbas[j]))||tr(mul(v,ybas[j])))ok2=false;if(ok2){xbas[i]=u;ybas[i]=v;break;}}if(xbas[i])break;}assert(xbas[i]&&ybas[i]);}
 unsigned p[DEG]={};if(DEG==12)assert(rkadd(1,p));for(int i=0;i<H;i++){assert(rkadd(xbas[i],p));assert(rkadd(ybas[i],p));}cout<<"symplectic basis";for(int i=0;i<H;i++)cout<<" "<<xbas[i]<<":"<<ybas[i];cout<<endl;
 for(unsigned x=0;x<64;x++){diag[x]=x;unsigned k=6;for(int i=0;i<6;i++)for(int j=i+1;j<6;j++,k++)if((x>>i&1)&&(x>>j&1))diag[x]|=1u<<k;for(unsigned y=0;y<64;y++){k=6;for(int i=0;i<6;i++)for(int j=i+1;j<6;j++,k++)if(((x>>i&1)&(y>>j&1))^((x>>j&1)&(y>>i&1)))wedge[x][y]|=1u<<k;}}
 // RREF of every projection onto X. Enumerate pivot masks, then all free entries to the right of each pivot.
 for(unsigned piv=0;piv<(1u<<H);piv++){vector<unsigned>a;vector<pair<int,int>> free;for(int i=0;i<H;i++)if(piv>>i&1){int row=a.size();a.push_back(1u<<i);for(int j=i+1;j<H;j++)if(!(piv>>j&1))free.push_back({row,j});}for(unsigned mask=0;mask<(1u<<free.size());mask++){auto b=a;for(unsigned i=0;i<free.size();i++)if(mask>>i&1)b[free[i].first]|=1u<<free[i].second;lift(b);}}
 cout<<"total="<<total<<" target="<<target<<" mod4pass="<<pass<<endl;for(int i=0;i<=DEG;i++)if(rankhist[i])cout<<"d="<<i<<" count="<<rankhist[i]<<endl;for(int i=0;i<=21;i++)if(nullhist[i])cout<<"nullity="<<i<<" count="<<nullhist[i]<<endl;assert(total==(DEG==12?75735:4922775));assert(target==(DEG==12?75642:4918680));assert(pass==0);
}
