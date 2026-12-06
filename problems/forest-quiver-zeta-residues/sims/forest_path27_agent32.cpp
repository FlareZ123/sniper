// Exact weighted path-core certificate, M=27, q=2, n=2.
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <vector>
#include <omp.h>
using namespace std;
using U=uint32_t;using V=uint64_t;
constexpr int M=27;
constexpr U bit(int i){return U(1)<<i;}
constexpr U range(int lo,int hi){return lo>hi?0:((bit(hi+1)-1)^(bit(lo)-1));}
int first(U x){assert(x);return __builtin_ctz(x);}
int last(U x){assert(x);return 31-__builtin_clz(x);}
int sumpos(U x){int s=0;while(x){s+=first(x);x&=x-1;}return s;}
int sumsuf(U x){return M*__builtin_popcount(x)-sumpos(x);}

template<U P,U X>struct Ring{
 array<U,2*M+1> power,inv,plus;
 U add(U a,U b)const{U c=a+b;return c>=P?c-P:c;}
 U neg(U a)const{return a?P-a:0;}
 U mul(U a,U b)const{return V(a)*b%P;}
 U pow(U a,U b)const{U z=1;while(b){if(b&1)z=mul(z,a);a=mul(a,a);b>>=1;}return z;}
 Ring(){
  for(U d=2;V(d)*d<=P;d++)assert(P%d);
  power[0]=1;for(int e=1;e<=2*M;e++)power[e]=mul(power[e-1],X);assert(power[M]==2);
  for(int e=1;e<=2*M;e++){U d=add(1,neg(power[e]));assert(d);inv[e]=pow(d,P-2);assert(mul(d,inv[e])==1);plus[e]=neg(mul(power[e],inv[e]));}
 }
 U H(U negmask,U posmask)const{
  U cs[M]={1};int bs[M]={0};int k=1;U all=negmask|posmask;
  while(all){int j=first(all);all&=all-1;
   if(negmask&bit(j)){int b=M+j;U c=0;for(int i=0;i<k;i++){cs[i]=mul(cs[i],inv[b-bs[i]]);c=add(c,cs[i]);}bs[k]=b;cs[k++]=neg(c);}
   else{cs[0]=mul(cs[0],plus[j]);for(int i=1;i<k;i++)cs[i]=mul(cs[i],inv[bs[i]-j]);}
  }
  U s=0;for(int i=1;i<k;i++)s=add(s,mul(cs[i],inv[2*M-bs[i]]));
  return add(cs[0],mul(add(1,neg(power[2*M])),s));
 }
};
const Ring<1999979,173476> R1;
const Ring<2000003,193377> R2;
struct Stats{V gen=0,prior=0,unit=0,test=0,z1=0,z2=0,checksum=0;void merge(Stats const&s){gen+=s.gen;prior+=s.prior;unit+=s.unit;test+=s.test;z1+=s.z1;z2+=s.z2;checksum=(checksum+s.checksum)%1999979;}};
// Initial coefficient parity, counting every source at minimum and the unique
// full interior negative ideal.  Only used for paths with >=2 sources.
bool leading_unit(U ne,U po,int a,int b){int B=sumsuf(ne),d=a+b,count=1,sources=0;U all=ne|po;bool wasneg=false;
 while(all){int j=first(all);all&=all-1;bool n=ne&bit(j);
  if(!n&&wasneg){sources++;if(B<d){d=B;count=1;}else if(B==d)count++;}
  B+=n?-(M-j):j;wasneg=n;
 }assert(sources>=2);return count&1;
}
bool prior_covered(U all,int a,int b){int need=max(a,b),old=a;all&=~bit(a);while(all){int j=first(all);all&=all-1;if(j-old<need)return false;old=j;}return true;}
void check(U ne,U po,int a,int b,Stats &st){st.gen++;assert(!(ne&po)&&first(ne|po)==a&&last(ne|po)==M-b&&(ne&bit(a))&&(po&bit(M-b)));
 if(prior_covered(ne|po,a,b)){st.prior++;return;}
 if(leading_unit(ne,po,a,b)){st.unit++;return;}
 st.test++;U z=R1.H(ne,po);st.checksum=(st.checksum+z)%1999979;if(z)return;st.z1++;
 if(R2.H(ne,po))return;
 st.z2++;
 #pragma omp critical
 cerr<<"DOUBLE ZERO ne="<<ne<<" po="<<po<<" a="<<a<<" b="<<b<<endl;
}
template<class F>void subsets(int lo,int hi,int s,U ne,F &f){if(!s){f(ne);return;}for(int r=lo;r<=min(hi,s);r++)subsets(r+1,hi,s-r,ne|bit(M-r),f);}
Stats equal_boundary(int a,int b){Stats st;int D=a+b;V expect=0;auto f=[&](U bad){assert(bad&&sumsuf(bad)==D);int lim=first(bad),freeN=M-a-b-2-__builtin_popcount(bad);assert(freeN>=0);expect+=V(lim-a-1)<<freeN;
 for(int p=a+1;p<lim;p++){U free=range(a+1,M-b-1)&~(bad|bit(p));assert(__builtin_popcount(free)==freeN);U low=range(a+1,p-1);for(U s=free;;s=(s-1)&free){U ne=bit(a)|bad|(s&low);U po=bit(p)|bit(M-b)|(s&~low);check(ne,po,a,b,st);if(!s)break;}}
 };subsets(b+1,M-a-2,D,0,f);assert(st.gen==expect);return st;}
Stats equal_below(int a,int b){Stats st;V expect=0;for(int p=a+1;p<min(a+b,M-b);p++){auto f=[&](U bad){assert(bad&&sumsuf(bad)==p&&first(bad)>p);U lo=range(a+1,p-1),hi=range(last(bad)+1,M-b-1),free=lo|hi;expect+=V(1)<<__builtin_popcount(free);
  for(U s=free;;s=(s-1)&free){check(bit(a)|bad|(s&lo),bit(p)|bit(M-b)|(s&hi),a,b,st);if(!s)break;}
 };subsets(b+1,M-p-1,p,0,f);}assert(st.gen==expect);return st;}
int main(){vector<pair<int,int>> pairs;for(int a=1;a<M-1;a++)for(int b=1;a+b<M-1;b++)if(a!=1||b!=1)pairs.emplace_back(a,b);vector<Stats>A(pairs.size()),B(pairs.size());auto start=chrono::steady_clock::now();
 #pragma omp parallel for schedule(dynamic,1)
 for(int i=0;i<(int)pairs.size();i++){auto [a,b]=pairs[i];A[i]=equal_boundary(a,b);if(a>=b)B[i]=equal_below(a,b);
  if(A[i].gen>=1000000){
   #pragma omp critical
   cerr<<"a="<<a<<" b="<<b<<" gen="<<A[i].gen<<" test="<<A[i].test<<" z1="<<A[i].z1<<" z2="<<A[i].z2<<endl;
  }
 }
 Stats x,y;for(auto s:A)x.merge(s);for(auto s:B)y.merge(s);auto report=[](const char*n,Stats s){cout<<n<<" gen="<<s.gen<<" prior="<<s.prior<<" leading_unit="<<s.unit<<" tested="<<s.test<<" z1="<<s.z1<<" z2="<<s.z2<<" checksum="<<s.checksum<<endl;assert(s.gen==s.prior+s.unit+s.test);};report("equal_boundary",x);report("equal_below",y);cout<<"seconds="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;assert(!x.z2&&!y.z2);}
