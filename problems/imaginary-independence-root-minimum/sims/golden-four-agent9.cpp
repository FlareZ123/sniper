// Exact four-independent replacement: subset residues and integer support cuts.
// Derives the 43 initial directions from Agent44's triple-replacement method.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <climits>
#include <vector>
#include <utility>
#include <omp.h>
using U=uint32_t;using K=uint64_t;using S=std::array<int16_t,4>;using R=std::array<int,4>;using P=std::array<int,12>;
const U full=(1u<<27)-1;
const U adj[27]={38322174,30441469,85131259,36683767,53264367,44941279,16809919,44351359,48840447,37584383,7126015,111917055,117878783,36478975,115573318,50166973,85117736,32856076,116045496,120893241,82543110,119467960,118932739,85379490,116068438,23919545,33380356};
std::vector<S> f;
R widen(S a){return {a[0],a[1],a[2],a[3]};}R target(S a){return {-a[1],3*a[0]-a[2],-a[3],a[0]};}
K key(R a){return K(int64_t(a[0]))+(K(int64_t(a[1]))<<16)+(K(int64_t(a[2]))<<32)+(K(int64_t(a[3]))<<48);}
P project(R v){int a=v[0]*89-v[2]*34,b=v[1]*89-v[3]*34,c=v[0]*34-v[2]*89,d=v[1]*34-v[3]*89;return {a,b,c,d,a+b,a-b,2*a+b,a+2*b,2*a-b,a-2*b,c+d,c-d};}
extern "C" void init(){for(int i=0;i<27;i++){assert(!(adj[i]>>i&1));for(int j=0;j<27;j++)assert(((adj[i]>>j)&1)==((adj[j]>>i)&1));}f.resize(1u<<27);f[0]={1,0,0,0};for(U s=1;s<=full;s++){int v=__builtin_ctz(s);U p=s&(s-1);R a=widen(f[p]),b=widen(f[p&adj[v]]);a[0]-=b[3];a[1]+=b[0];a[2]+=b[1]-3*b[3];a[3]+=b[2];for(int j=0;j<4;j++){assert(abs(a[j])<16000);f[s][j]=a[j];}}assert(f[full]==S{});}
const R dirs[]={
{89,0,-34,0},{0,89,0,-34},{34,0,-89,0},{0,34,0,-89},
{89,89,-34,-34},{89,-89,-34,34},{178,89,-68,-34},{178,-89,-68,34},
{89,178,-34,-68},{89,-178,-34,68},{34,34,-89,-89},{34,-34,-89,89},
{924,-1780,-429,680},{890,-1746,-340,591},{856,-1780,-251,680},{890,-1814,-340,769},
{924,-1335,-429,510},{890,-1301,-340,421},{856,-1335,-251,510},{890,-1369,-340,599},
{924,-890,-429,340},{890,-856,-340,251},{856,-890,-251,340},{890,-924,-340,429},
{-4187,8153,1789,-3578},{32,8283,-918,-5528},{1215,-6268,3134,-7029},
{6519,6464,-2590,-3003},{-964,9160,544,-3857},{-225,9042,506,-4234},{-6015,6780,2601,-3330},
{-1262,9121,662,-3843},{-2517,8669,659,-4251},{-7002,6172,2661,-2408},
{-850,9113,571,-3989},{2307,6074,-7584,-518},{2101,8988,-600,-3799},{-2626,8799,1193,-3777},
{167,9261,126,-3766},{-631,9109,524,-4044},{-940,9184,570,-3801},
{-1604,8979,879,-4005},{-6088,6824,2539,-3151}};
int dot(R a,R b){int q=0;for(int i=0;i<4;i++)q+=a[i]*b[i];return q;}
struct Entry {R r;P p;K k;U s;};
std::vector<Entry> library(U B,R T){P tp=project(T),lo,hi;lo.fill(INT_MAX);hi.fill(INT_MIN);for(U s=B;;s=(s-1)&B){P p=project(widen(f[s]));for(int j=0;j<12;j++){lo[j]=std::min(lo[j],p[j]);hi[j]=std::max(hi[j],p[j]);}if(!s)break;}for(int j=0;j<12;j++)if(tp[j]<4*lo[j]||tp[j]>4*hi[j])return {};
std::vector<std::pair<K,U>> a;for(U s=B;;s=(s-1)&B){auto r=widen(f[s]);auto p=project(r);bool ok=true;for(int j=0;j<12;j++)if(tp[j]-p[j]<3*lo[j]||tp[j]-p[j]>3*hi[j]){ok=false;break;}if(ok)a.push_back({key(r),s});if(!s)break;}std::sort(a.begin(),a.end());a.erase(std::unique(a.begin(),a.end(),[](auto a,auto b){return a.first==b.first;}),a.end());std::vector<Entry> out;out.reserve(a.size());for(auto [k,s]:a){R r=widen(f[s]);out.push_back({r,project(r),k,s});}
for(;;){size_t n=out.size();for(R d:dirs){if(out.empty())return out;int mn=INT_MAX,mx=INT_MIN,t=dot(T,d);for(auto &a:out){int q=dot(a.r,d);mn=std::min(mn,q);mx=std::max(mx,q);}if(t<4*mn||t>4*mx)return {};out.erase(std::remove_if(out.begin(),out.end(),[&](const Entry &a){int q=t-dot(a.r,d);return q<3*mn||q>3*mx;}),out.end());}if(n==out.size())break;}return out;}
extern "C" int32_t * getlibrary(U B,U *n){assert((B&~full)==0);auto a=library(B,target(f[B]));*n=a.size();int32_t *p=(int32_t*)malloc(5*sizeof(int32_t)*a.size());assert(p||a.empty());for(size_t i=0;i<a.size();i++){for(int j=0;j<4;j++)p[5*i+j]=a[i].r[j];p[5*i+4]=a[i].s;}return p;}
extern "C" void gettarget(U B,int32_t*t){auto z=target(f[B]);std::copy(z.begin(),z.end(),t);}
extern "C" void freeme(void*p){free(p);}
// All support extrema over submasks, computed by Boolean-lattice zeta DP.
extern "C" U global_filter(U *bases,U n,int first,int last,U *counts){assert(first>=0&&last<=43&&first<=last);using I=std::array<int,2>;std::vector<I> bounds(1u<<27);for(int h=first;h<last;h++){R d=dirs[h];
#pragma omp parallel for schedule(static)
 for(U s=0;s<=full;s++){int z=dot(d,widen(f[s]));bounds[s]={z,z};}
 for(U bit=1;bit<=full;bit<<=1){
#pragma omp parallel for schedule(static)
 for(U j=0;j<(1u<<26);j++){U lo=(j&(bit-1))|((j&~(bit-1))<<1),hi=lo|bit;bounds[hi][0]=std::min(bounds[hi][0],bounds[lo][0]);bounds[hi][1]=std::max(bounds[hi][1],bounds[lo][1]);}
 }U k=0;for(U i=0;i<n;i++){U b=bases[i];int z=dot(d,target(f[b]));if(z>=4LL*bounds[b][0]&&z<=4LL*bounds[b][1])bases[k++]=b;}n=k;counts[h-first]=n;}return n;}
