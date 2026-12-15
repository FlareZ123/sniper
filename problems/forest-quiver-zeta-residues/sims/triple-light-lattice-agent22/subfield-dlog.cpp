#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using U=uint64_t;using W=__uint128_t;
constexpr int MAXD=22, LANES=6;
using V=std::array<uint32_t,MAXD>;
using Pack=std::array<U,LANES>;
U p;int d;V relation;
V one(){V a{};a[0]=1;return a;}
V times_x(V a){U last=a[d-1];for(int i=d-1;i>=0;--i)a[i]=(last*relation[i]+(i?a[i-1]:0))%41;return a;}
V mul(const V&a,const V&b){std::array<U,2*MAXD> tmp{};for(int i=0;i<d;i++)for(int j=0;j<d;j++)tmp[i+j]+=a[i]*b[j];for(int k=2*d-2;k>=d;k--){U v=tmp[k]%41;for(int j=0;j<d;j++)tmp[k-d+j]+=v*relation[j];}V c{};for(int i=0;i<d;i++)c[i]=tmp[i]%41;return c;}
V power(V a,U n){V b=one();while(n){if(n&1)b=mul(a,b);n>>=1;if(n)a=mul(a,a);}return b;}
W key(const V&v){W k=0;for(int i=d-1;i>=0;i--)k=k*41+v[i];return k;}
struct Record{U lo,hi,index;};
bool less(const Record&a,const Record&b){return a.hi!=b.hi?a.hi<b.hi:a.lo<b.lo;}
Record record(const V&v,U i){W k=key(v);return {(U)k,(U)(k>>64),i};}
int main(){int n;std::cin>>p>>d>>n;assert((d==11||d==22)&&n==6);for(int i=0;i<d;i++){std::cin>>relation[i];assert(relation[i]<41);}std::vector<V> targets(n);for(auto&v:targets)for(int i=0;i<d;i++){std::cin>>v[i];assert(v[i]<41);}assert(std::cin);V x{};x[1]=1;assert(power(x,p)==one()&&x!=one());
 U B=1;while(B*B<p&&B<(1ULL<<23))B*=2;if(p>1000000000000ULL)B=1ULL<<23;
 assert(B<p);std::vector<Record> tab;tab.reserve(B);V a=one();for(U i=0;i<B;i++){tab.push_back(record(a,i));a=times_x(a);}std::sort(tab.begin(),tab.end(),less);for(U i=1;i<B;i++)assert(less(tab[i-1],tab[i]));std::cerr<<"subgroup "<<p<<" baby steps "<<B<<"\n";
 V back=power(x,p-B);std::array<Pack,MAXD> cols{};V v=back;for(int i=0;i<d;i++){for(int k=0;k<d;k++)cols[i][k/4]|=(U)v[k]<<(16*(k%4));v=times_x(v);}assert(d*40*40<65536);
 auto giant=[&](const V&v){Pack out{};for(int i=0;i<d;i++)for(int k=0;k<(d+3)/4;k++)out[k]+=cols[i][k]*v[i];V z{};for(int i=0;i<d;i++)z[i]=((out[i/4]>>(16*(i%4)))&65535)%41;return z;};
 for(auto h:targets){assert(power(h,p)==one());assert(giant(h)==mul(h,back));V v=h;bool ok=false;for(U i=0;i<=p/B;i++){auto r=record(v,0);auto it=std::lower_bound(tab.begin(),tab.end(),r,less);if(it!=tab.end()&&!less(r,*it)&&!less(*it,r)){U z=(i*B+it->index)%p;assert(power(x,z)==h);std::cout<<z<<"\n";std::cerr<<"log verified "<<z<<"\n";ok=true;break;}v=giant(v);}assert(ok);}
}
