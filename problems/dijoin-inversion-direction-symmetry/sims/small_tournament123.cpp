// Exact small-order tournament inversion certificates. C++17.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <unordered_set>
#include <vector>
using U=uint64_t; using R=uint16_t; using A=std::array<R,12>;
struct Canon {
 int n; U calls=0; explicit Canon(int n):n(n){assert(n<=11);}
 A decode(U x) const {A a{};int k=0;for(int j=0;j<n;++j)for(int i=0;i<j;++i,++k){if(x>>k&1)a[j]|=R(1)<<i;else a[i]|=R(1)<<j;}return a;}
 U encode(const A&a,const int*p) const {U x=0;int k=0;for(int j=0;j<n;++j)for(int i=0;i<j;++i,++k)x|=U((a[p[j]]>>p[i])&1)<<k;return x;}
 U search(const A&a,int*p,int start,int*g,int ng,U best) const {if(start==ng)return std::min(best,encode(a,p));int lo=g[2*start],hi=g[2*start+1];do{best=search(a,p,start+1,g,ng,best);}while(std::next_permutation(p+lo,p+hi));return best;}
 U operator()(const A&a){++calls;int c[12],nc[12],p[12],g[24];U sig[12],w[12];int colors=0;R used=0;for(int i=0;i<n;++i){c[i]=__builtin_popcount((unsigned)a[i]);used|=R(1)<<c[i];}for(int i=0;i<n;++i)c[i]=__builtin_popcount((unsigned)(used&((R(1)<<c[i])-1)));colors=__builtin_popcount((unsigned)used);
  while(colors<n){for(int i=0;i<n;++i)w[i]=U(1)<<(4*c[i]);for(int i=0;i<n;++i){U s=U(c[i])<<48;unsigned b=a[i];while(b){int j=__builtin_ctz(b);b&=b-1;s+=w[j];}sig[i]=(s<<4)|i;}std::sort(sig,sig+n);int newcolors=0;for(int i=0;i<n;++i){if(!i||(sig[i]>>4)!=(sig[i-1]>>4))++newcolors;nc[sig[i]&15]=newcolors-1;}for(int i=0;i<n;++i)c[i]=nc[i];if(newcolors==colors)break;colors=newcolors;}
  for(int i=0;i<n;++i){p[i]=i;}
  std::sort(p,p+n,[&](int i,int j){return c[i]!=c[j]?c[i]<c[j]:i<j;});if(colors==n)return encode(a,p);int ng=0;for(int i=0,j;i<n;i=j){for(j=i+1;j<n&&c[p[j]]==c[p[i]];++j);if(j-i>1){g[2*ng]=i;g[2*ng+1]=j;++ng;}}return search(a,p,0,g,ng,~U(0));
 }
 A invert(A a,R s) const {for(int i=0;i<n;++i)if(s>>i&1)a[i]^=s^(R(1)<<i);return a;}
};
A extend(A a,int n,R b){a[n]=b;for(int i=0;i<n;++i){a[i]&=(R(1)<<n)-1;if(!(b>>i&1))a[i]|=R(1)<<n;}return a;}
std::vector<U> all(int n){std::vector<U> cur{0};for(int m=2;m<=n;++m){Canon old(m-1),cf(m);std::unordered_set<U> next;if(m>=9)next.reserve(cur.size()*30);for(U x:cur){A a=old.decode(x);for(R b=0;b<(R(1)<<(m-1));++b)next.insert(cf(extend(a,m-1,b)));}cur.assign(next.begin(),next.end());std::sort(cur.begin(),cur.end());std::cerr<<"all n="<<m<<" count="<<cur.size()<<"\n";}return cur;}
std::unordered_set<U> ball(int n,int k){Canon cf(n);auto first=cf(cf.decode(0));std::unordered_set<U> seen{first};std::vector<U> frontier{first};for(int i=1;i<=k;++i){std::vector<U> next;for(U x:frontier){A a=cf.decode(x);for(R s=0;s<(R(1)<<n);++s)if(__builtin_popcount((unsigned)s)>=2){U y=cf(cf.invert(a,s));if(seen.insert(y).second)next.push_back(y);}}std::cerr<<"ball n="<<n<<" k="<<i<<" frontier="<<next.size()<<" total="<<seen.size()<<" calls="<<cf.calls<<"\n";frontier.swap(next);}return seen;}
A remove(const A&a,int n,int v){A b{};R low=(R(1)<<v)-1;for(int i=0,j=0;i<n;++i)if(i!=v){b[j++]=(a[i]&low)|((a[i]>>(v+1))<<v);}return b;}
A peel(const A&a,int n,int v,bool sink){R full=(R(1)<<n)-1;R s=sink?a[v]:(full^(R(1)<<v)^a[v]);A b=a;for(int i=0;i<n;++i)if(s>>i&1)b[i]^=s^(R(1)<<i);return remove(b,n,v);}
// A standalone, deterministic certificate: no precomputed lists or random input.
int main(){
 // Check the known small-order upper bounds without any external data.
 const int small[9]={0,0,0,1,1,2,2,3,3};
 for(int n=1;n<=8;++n){
  auto reps=all(n);auto low=ball(n,small[—JNÂˆ\ÜÙ\
™\ËœÚ^™J
OO[ÝËœÚ^™J
JNÂˆ›ÜŠH›ÝÊX\ÜÙ\
ÝŽ˜š[˜\žWÜÙX\˜Ú
™\Ë˜™YÚ[Š
K™\Ë™[™

K
JNÂˆBˆ]]ÈÏX[
JNØ\ÜÙ\
ËœÚ^™J
OOLNLMLÍŠNÂˆ]]ÈX˜[
KÊNØ\ÜÙ\
‹œÚ^™J
OOLNLL
NÂˆ›ÜŠH˜ŠX\ÜÙ\
ÝŽ˜š[˜\žWÜÙX\˜Ú
Ë˜™YÚ[Š
KË™[™

K
JNÂˆÝŽ™XÝÜOˆ\™Ù›ÜŠHÊZYŠX‹˜ÛÝ[

JZ\™œ\ÚØ˜XÚÊ
NÂˆ\ÜÙ\
\™œÚ^™J
OOMLÍŠNÜÝŽ˜Ù\œš\™OH\™œÚ^™J
Oˆš\œÝØÛÙOH\™™œ›Û

O—ˆŽÂˆØ[›ÛˆÎJJKÌL
L
NÕHØ\Ù\ÏL\ÜÙYLÛÝ\˜ÙWÛÛ›OLÜÝŽ˜\œ˜^OKŒOˆ\ÝÙÜ˜[^ßNÂˆËÈHÛÝ[\™^[\H]LLØ[››Ý]™H[žHÛÝ\˜ÙHY[Ùˆ[™\œÚ[ÛˆLË‚ˆËÈY[]È\Ý™\^ÈH™\ÚYX[\È\ÛÛ[ÜœXÈÈÛ™H\™HÛÙK‚ˆËÈ™XÛÝ™\ˆ]žHY[™ÈHÛÝ\˜ÙH[™\Z[™ÈÛ™HÙˆ[—ŽH[™\œÚ[ÛœÂˆËÈÛÛZ[š[™È]ÛÝ\˜ÙKˆ\ÈÙ[™\˜]\È]™\žHÜÜÚX›HÛÝ[\™^[\K‚ˆ›ÜŠHš\™
^ÐHOXÎK™XÛÙJ
NÙ›ÜŠˆÏLÜÏLLŽÊÊÜÊ^ÂˆHXÌLš[™\
^[™
KKLLJKßLLŠNÊÊØØ\Ù\ÎÂˆ[ÝXØÙ\ÜÙ\ÏLÜ˜ÏLÂˆ›ÜŠ[LÝLÊÊÝŠY›ÜŠ[Ú[šÏLÜÚ[šÏŽÊÊÜÚ[šÊ^ÂˆYŠ‹˜ÛÝ[
ÎJY[
L‹Ú[šÊJJJ^ÊÊÜÝXØÙ\ÜÙ\ÎÚYŠ\Ú[šÊJÊÜÜ˜ÎßBˆBˆ\ÜÙ\
ÝXØÙ\ÜÙ\ÏŒ
NÊÊÜ\ÜÙYÜÛÝ\˜ÙWÛÛ›JÏ\Ü˜ÏŒÊÊÚ\ÝÙÜ˜[VÜÝXØÙ\ÜÙ\×NÂˆ_Bˆ\ÜÙ\
Ø\Ù\ÏOLÍÌ‰‰œ\ÜÙYOXØ\Ù\É‰œÛÝ\˜ÙWÛÛ›OOXØ\Ù\ÊNÂˆÝŽ˜Ù\œ˜Ø\Ù\ÏHØ\Ù\Ïˆ\ÜÙYH\ÜÙYˆÚ]ÜÛÝ\˜ÙOHÛÝ\˜ÙWÛÛ›O—ˆŽÂˆ›ÜŠ[OLNÚOLŒÊÊÚJZYŠ\ÝÙÜ˜[VÚWJ\ÝŽ˜Ù\œœÝXØÙ\ÜÙ[ÜY[ÏHOˆØ\Ù\ÏH\ÝÙÜ˜[VÚWO—ˆŽÂˆÝŽ˜ÛÝ]š[ŠJOZ[ŠL
OMÈ[\]X[Y˜XÝÜˆˆœÈŠÌˆZ\œÈ™\]Z\™HLM—ˆŽÂŸB