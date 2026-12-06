#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <limits>
#include <vector>
#ifdef __BMI2__
#include <immintrin.h>
#endif
using U=uint32_t; using V=uint64_t; using namespace std;
struct Bits { vector<V> a; explicit Bits(int n):a((V(1)<<n)/64){} bool has(U x)const{return (a[x>>6]>>(x&63))&1;} void put(U x){a[x>>6]|=V(1)<<(x&63);} };
int k,m,n;U rim,full;vector<U> reps;
U rot(U a){return ((a<<1)&rim)|(a>>(m-1));}
U reflect(U a){U b=0;for(int i=0;i<m;i++)if(a>>i&1)b|=U(1)<<((m-i)%m);return b;}
template<class F> void orbit(U x,F f){U z=x&~rim,a=x&rim,b=reflect(a);for(int i=0;i<m;i++){f(a|z);f(b|z);a=rot(a);b=rot(b);}}
U next(U x){U lo=x&-x,y=x+lo;return (((y^x)>>2)/lo)|y;}
U deposit(U x,U mask){
#ifdef __BMI2__
 return _pdep_u32(x,mask);
#else
 U y=0;for(;x;x>>=1,mask&=mask-1)if(x&1)y|=mask&-mask;return y;
#endif
}
int empty_windows(U a){int h=0;a&=rim;for(int i=0;i<m;i++){h+=!(a&7);a=rot(a);}return h;}
int main(int argc,char**argv){assert(argc==2); k=stoi(argv[1]);assert(k>=3 && k<=10); n=3*k;m=n-1;rim=(U(1)<<m)-1;full=(U(1)<<n)-1;V total=0;{Bits seen(n);for(U a=(U(1)<<k)-1;a<=full;a=next(a)){total++;if(seen.has(a))continue;reps.push_back(a);orbit(a,[&](U b){seen.put(b);});}} Bits burned(n);for(U a:reps)if(!(a>>m)&&empty_windows(a)==0)orbit(a,[&](U b){burned.put(b);});cout<<"k="<<k<<" all="<<total<<" orbits="<<reps.size()<<endl;
for(int t=1;t<=20;t++){Bits pending(n);V tests=0;auto add=[&](U a){if(!burned.has(a)&&!pending.has(a))orbit(a,[&](U b){pending.put(b);});};
 if(t<=4){vector<U> old; for(U a:reps)if(burned.has(a))orbit(a,[&](U b){old.push_back(b);});sort(old.begin(),old.end());old.erase(unique(old.begin(),old.end()),old.end());for(U a:reps)if(burned.has(a))for(U b:old){tests++;if(!(a&b))add(full^a^b);}}
 else {for(U a:reps){if(burned.has(a))continue; U C=full^a,l=C&-C,rest=C^l,lim=U(1)<<(2*k-1);for(U p=(U(1)<<(k-1))-1;p<lim;p=next(p)){U W=l|deposit(p,rest);tests++;if(burned.has(W)&&burned.has(C^W)){add(a);break;}}}}
 int added=0,left=0,mn[2]={1000000,1000000},mx[2]={-1,-1};for(U a:reps){if(pending.has(a)){assert(!burned.has(a));added++;}bool yes=pending.has(a)||burned.has(a);int z=a>>m,h=empty_windows(a)-2*z;if(yes)mx[z]=max(mx[z],h);else{left++;mn[z]=min(mn[z],h);}}
 for(size_t j=0;j<burned.a.size();j++)burned.a[j]|=pending.a[j];cout<<"t="<<t<<" added="<<added<<" left="<<left<<" min_unburned="<<mn[0]<<","<<mn[1]<<" max_burned="<<mx[0]<<","<<mx[1]<<" tests="<<tests<<endl; if(!left)break;assert(added);}
}
