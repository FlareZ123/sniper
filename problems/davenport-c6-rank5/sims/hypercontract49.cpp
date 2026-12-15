// Exact low-weight ternary-word restrictions for pair-free O=1..27.
// Input: O F number_of_additional_masks [masks], from divisible_pairs49.cpp.
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <vector>
#include <algorithm>
using U=uint32_t;
int pc(U x){return __builtin_popcount(x);}int first(U x){return __builtin_ctz(x);}
U rot[4][256],pack[4][256];
U cyc(U x){return rot[0][x&255]|rot[1][x>>8&255]|rot[2][x>>16&255]|rot[3][x>>24];}
U tr(U x){return (x&0x33333333u)|((x&0x44444444u)<<1)|((x&0x88888888u)>>1);}
U idx(U x){return pack[0][x&255]|pack[1][x>>8&255]|pack[2][x>>16&255]|pack[3][x>>24];}
std::vector<uint64_t> F(1u<<26,~uint64_t(0));
U base=0x0ffffffe;
struct E{U o;uint64_t f;};
std::vector<std::vector<U>> bad;
U invcyc(U m){return ((m<<5)&((1u<<25)-1))|(m>>20);}
U invtr(U m){return m^((m&31)<<5);}
U ident=1|(2<<5)|(4<<10)|(8<<15)|(16<<20);
U maptype(U m,int g){int a=0;for(int j=0;j<5;j++)if(g>>j&1)a^=m>>(5*j)&31;return a;}
U mapmask(U m,U s){U t=0;for(;s;s&=s-1)t|=1u<<maptype(m,first(s));return t;}
void init(){int pos[32],np=0;for(int i=0;i<32;i++)pos[i]=pc(i)>1?np++:-1;assert(np==26);for(int i=0;i<4;i++)for(int b=0;b<256;b++)for(int j=0;j<8;j++)if(b>>j&1){int v=8*i+j;int w=((v<<1)|(v>>4))&31;rot[i][b]|=1u<<w;if(pos[v]>=0)pack[i][b]|=1u<<pos[v];}for(int v=0;v<32;v++){assert(maptype(invcyc(ident),first(cyc(1u<<v)))==v);assert(maptype(invtr(ident),first(tr(1u<<v)))==v);}
 U o,f;long long n=0;std::vector<E> q;q.reserve(3000000);int k;while(scanf("%x %x %d",&o,&f,&k)==3){std::vector<U> z;for(int i=0;i<k;i++){U u;assert(scanf("%x",&u)==1);z.push_back(u);}for(int g=0;g<32;g++)if(f>>g&1)z.push_back(1u<<g);if(pc(o)>23)continue;U id=bad.size();bad.push_back(z);assert(F[idx(o)]==~uint64_t(0));q.clear();uint64_t tag=(uint64_t(id)<<25)|ident;q.push_back({o,tag});F[idx(o)]=tag;for(size_t j=0;j<q.size();j++){E e=q[j];U m=e.f&((1u<<25)-1);uint64_t high=e.f^m;if(j%1024==0)assert(mapmask(m,e.o)==o);for(E v:{E{cyc(e.o),high|invcyc(m)},E{tr(e.o),high|invtr(m)}}){uint64_t&g=F[idx(v.o)];if(g==~uint64_t(0)){g=v.f;q.push_back(v);}else assert((g>>25)==id);}}n+=q.size();}assert(n==15033977&&bad.size()==34);printf("labelled admissible supports n<=23: %lld\n",n);fflush(stdout);}
long long tested=0;
bool ok(U o,U p,const int* a,int n){tested++;for(int j=0;j<n;j++){int g=a[j];if(!g)return false;U m=1u<<g;if(o&m)p|=m;o^=m;}if((o&1)||pc(o)>23)return false;uint64_t tag=F[idx(o)];if(tag==~uint64_t(0))return false;U m=tag&((1u<<25)-1),t=mapmask(m,p);for(U b:bad[tag>>25])if((t&b)==b)return false;return true;}
int xors(U s){int a=0;for(;s;s&=s-1)a^=first(s);return a;}
bool six(U s){U left=s^(s&-s);int f=first(s),t=xors(s);for(U b=left;b;b&=b-1){int j=first(b);for(U c=b&(b-1);c;c&=c-1){int a=f^j^first(c),B[2]={a,a^t};if(!ok(base^s,0,B,2))return false;}}return true;}
bool seven(U s,U neg){U pos=s^neg;int x=first(neg),y=first(neg&(neg-1)),t=xors(pos);for(U a=pos;a;a&=a-1){int p=first(a);for(U b=pos^(1u<<p);b;b&=b-1){int q=first(b),B[3]={x^p,y^q,t^p^q};if(!ok(base^s,0,B,3))return false;}}return true;}
bool eight(U s,U neg){U pos=s^neg;int a[4],b[4],k=0;for(U u=neg;u;u&=u-1)a[k++]=first(u);k=0;for(U u=pos;u;u&=u-1)b[k++]=first(u);do{int B[4];for(int i=0;i<4;i++)B[i]=a[i]^b[i];if(!ok(base^s,0,B,4))return false;}while(std::next_permutation(b,b+4));return true;}
int main(){init();long long n6=0,g6=0,n7=0,g7=0,n8=0,g8=0,shape7=0,shape8=0;for(U s=base;s;s=(s-1)&base){int k=pc(s);if(k==6){n6++;if(six(s)){g6++;printf("six %08x\n",s);}}else if(k==7){n7++;for(U a=s;a;a&=a-1)for(U b=a&(a-1);b;b&=b-1){U neg=(a&-a)|(b&-b);shape7++;if(seven(s,neg))g7++;}}else if(k==8){n8++;U low=s&-s;for(U neg=s;neg;neg=(neg-1)&s)if(pc(neg)==4&&(neg&low)){shape8++;if(eight(s,neg))g8++;}}}printf("six %lld %lld seven %lld shapes %lld good %lld eight %lld shapes %lld good %lld tested %lld\n",n6,g6,n7,shape7,g7,n8,shape8,g8,tested);assert(n6==296010&&g6==20820&&n7==888030&&shape7==18648630&&g7==1494120&&n8==2220075&&shape8==77702625&&g8==1588332&&tested==331674450);}
