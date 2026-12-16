#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using namespace std;
using U=uint64_t;
int add(U *b,U v){while(v){int j=63-__builtin_clzll(v);if(!b[j]){b[j]=v;return 1;}v^=b[j];}return 0;}
int rk(const vector<U>&r){U b[64]={};int n=0;for(U v:r)n+=add(b,v);return n;}
vector<U> ortho(const vector<U>&r){U b[64]={};for(U v:r)add(b,v);vector<U> out;for(int i=0;i<35;i++)if(!b[i]){U v=1ULL<<i;for(int j=i+1;j<35;j++)if(b[j]&&__builtin_parityll(v&b[j]))v|=1ULL<<j;out.push_back(v);}return out;}
struct Mask{U a,b;};vector<Mask> parts;vector<U> projmask;
void init(){for(int m=0;m<2187;m++){int x=m,c[3]={},first=0;U a=0,b=0;bool ok=1;for(int i=0;i<7;i++){int j=x%3;x/=3;if(j>first){ok=0;break;}if(j==first)first++;c[j]++;U v=31ULL<<(5*i);if(j!=1)a|=v;if(j!=0)b|=v;}if(ok&&*max_element(c,c+3)<=3)parts.push_back({a,b});}for(int m=0;m<128;m++)if(__builtin_popcount(m)==4){U v=0;for(int i=0;i<7;i++)if(m>>i&1)v|=31ULL<<(5*i);projmask.push_back(v);}assert(parts.size()==175&&projmask.size()==35);}
struct Cond{array<uint8_t,1024> l; array<uint8_t,512> h;};
bool accept(uint8_t v){int x=v&7,y=v>>3;return x&&y&&x!=y;}
vector<U> extend(const vector<U>&r){assert(r.size()==16);U b[64]={};for(U v:r)if(!add(b,v))return {};vector<int> comp;for(int i=0;i<35;i++)if(!b[i])comp.push_back(i);assert(comp.size()==19);vector<Cond> cond;cond.reserve(175);for(auto p:parts){vector<U> v;for(U x:r){v.push_back(x&p.a);v.push_back(x&p.b);}auto o=ortho(v);if(o.size()!=3)return {};Cond c{};uint8_t coeff[19]={};for(int j=0;j<19;j++){U w=1ULL<<comp[j];for(int i=0;i<3;i++){coeff[j]|=((o[i]&p.a&w)!=0)<<i;coeff[j]|=((o[i]&p.b&w)!=0)<<(i+3);}}for(int j=1;j<1024;j++)c.l[j]=c.l[j&(j-1)]^coeff[__builtin_ctz(j)];for(int j=1;j<512;j++)c.h[j]=c.h[j&(j-1)]^coeff[10+__builtin_ctz(j)];cond.push_back(c);}
vector<int> cand;for(int x=1;x<(1<<19);x++){uint8_t y=cond[0].l[x&1023]^cond[0].h[x>>10];if(accept(y))cand.push_back(x);}for(size_t i=1;i<cond.size()&&!cand.empty();i++){auto &c=cond[i];size_t n=0;for(int x:cand)if(accept(c.l[x&1023]^c.h[x>>10]))cand[n++]=x;cand.resize(n);}for(int x:cand){U v=0;for(int j=0;j<19;j++)if(x>>j&1)v|=1ULL<<comp[j];auto z=r;z.push_back(v);bool ok=1;for(U m:projmask){vector<U> a;for(U y:z)a.push_back(y&m);if(rk(a)!=17){ok=0;break;}}if(ok)return z;}return {};}
int main(int argc,char**argv){init();vector<U> R={0x6739ce739ULL,0x7bdef7bdeULL,0x645bde402ULL,0xb7bc8059ULL,0x6f7900b22ULL,0x3b3fb9911ULL,0x67f73222eULL,0x7ee6445d9ULL,0x70ded6082ULL,0x1bdac105cULL,0x7b5820b86ULL,0x41ead57e5ULL,0x3d5aafcb0ULL,0x2b55f960fULL,0x613d2b234ULL,0x27a564698ULL,0x74ac8d309ULL};assert(rk(R)==17);for(U m:projmask){vector<U> a;for(U x:R)a.push_back(x&m);assert(rk(a)==17);}int bad=0;for(auto p:parts){vector<U> a;for(U x:R){a.push_back(x&p.a);a.push_back(x&p.b);}int k=rk(a);assert(k>=33);bad+=k<34;}assert(bad==7);
int start=argc>1?atoi(argv[1]):1,end=argc>2?atoi(argv[2]):131072;assert(1<=start&&start<=end&&end<=131072);for(int f=start;f<end;f++){int piv=__builtin_ctz(f);vector<U> r;for(int i=0;i<17;i++)if(i!=piv)r.push_back(R[i]^((f>>i&1)?R[piv]:0));auto z=extend(r);if(!z.empty()){cerr<<"SUCCESS f="<<f<<"\n";for(U v:z)cout<<hex<<v<<" ";cout<<"\n";return 1;}if(f%1000==0)cerr<<"checked through f="<<f<<"\n";}cout<<"NO REPAIR: ["<<start<<","<<end<<")\n";}
