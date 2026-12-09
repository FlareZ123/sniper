// Exact common-word threshold; canonical states delete unoccupied coordinates
// and all trailing zero digits. No probabilistic/hash-only equality pruning.
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstring>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using U=uint64_t; using W=__uint128_t;
constexpr int MAXN=22,D=44,CB=26; constexpr U CM=(1ull<<CB)-1;
int n=22,pre=19,depth=3; U pw[MAXN+1],target; W fact[MAXN+1];
vector<uint8_t> tab,enc; array<U,256> val{};
struct State{int c[MAXN],q[MAXN],len,top,e,height,twos,occ;};
State decode(U x){State s{};s.top=-1;int q=0;while(x){int j=s.len++,a=x%3;x/=3;s.c[j]=a;if(a==1)s.top=j;if(a==2)++s.twos;if(q+a)s.occ++;q=max(0,q+a-1);s.q[j]=q;s.height=max(s.height,q);}s.e=q;return s;}
struct Edge{U next;int d;};
int edges(U x,const State&s,Edge* es,bool compress){int end=s.len-1+s.e,k=0;for(int j=s.len-1;j>=0;--j){if(s.q[j]==0)end=j;if((s.c[j]==1&&j==s.top)||(s.c[j]==2&&j>s.top)){int d=end-j;assert(d>=0&&d<D);U y=x-pw[j];if(compress&&end<s.len){assert((y/pw[end])%3==0);y=y%pw[end]+(y/pw[end+1])*pw[end];}es[k++]={y,d};}}return k;}
U clip(W x){return x>target?target+1:U(x);}
U simple(const State&s,bool conditional=true){
 // One-event skeleton + linear extensions of inherited singleton blocking order.
 int t=0,r[2]={};W denom[2]={1,1};
 for(int j=0;j<s.len;++j){if(s.c[j]==2)++t;else if(s.c[j]==1){int k=s.q[j]&1;++r[k];denom[k]*=t+r[k];}}
 U a=min(clip(fact[t+r[0]]/denom[0]),clip(fact[t+r[1]]/denom[1]));
 if(s.occ<n||(conditional&&s.occ==n))a=min(a,clip(fact[(s.occ+1)/2])); // lower orders, and minimal-counterexample descendants
 if(s.height<=1){int unmatched=0,m=0;for(int j=s.len-1;j>=0;--j)if(s.c[j]==1){if(s.q[j])++unmatched;else if(unmatched){--unmatched;++m;}}a=min(a,clip(fact[s.twos+m]/fact[m]));}
 return a;
}
void encoding(){val[0]=0;int k=0;for(U x=1;x<=min<U>(32,target+1);++x)val[++k]=x;
 while(val[k]<target+1){assert(k<255);U z=val[k];val[++k]=min<U>(target+1,(1080*z+999)/1000);}
 enc.resize(target+2);int j=0;for(U x=0;x<=target+1;++x){while(val[j]<x)++j;enc[x]=j;assert(val[j]>=x);}}
U ix(U x){assert(x&&x%3);return x-x/3-1;}
U gettab(U x){if(!x)return 1;while(x%3==0)x/=3;assert(x<pw[pre]);return val[tab[ix(x)]];}
U mix(U x){x^=x>>30;x*=0xbf58476d1ce4e5b9ULL;x^=x>>27;x*=0x94d049bb133111ebULL;return x^(x>>31);}
struct CacheEnt{U key;uint32_t cap;uint8_t depth;};
vector<CacheEnt> cache(1<<22);
U upper(U x,int lev){if(x<pw[pre])return gettab(x);if(!x)return 1;
 auto &ce=cache[mix(x)&(cache.size()-1)];if(ce.key==x&&ce.depth>=lev)return ce.cap;
 State s=decode(x);assert(s.occ==s.len);U v=simple(s);if(lev>0&&v>1&&s.height>1){Edge es[MAXN];int k=edges(x,s,es,true);U sums[D]={},mx=0;for(int i=0;i<k;++i){auto e=es[i];U a=upper(e.next,lev-1);sums[e.d]+=a;mx=max(mx,sums[e.d]);if(mx>=v)break;}v=min(v,mx);}
 ce={x,uint32_t(v),uint8_t(lev)};return v;}
// Variable-length exact profile table. Each record is [header, hash, packed entries...].
// Header = length in high 32 bits and gcd factor in low 32 bits.
struct Profiles{
 vector<U> a;vector<uint32_t> slot;size_t num=0;
 void reset(){a.clear();num=0;fill(slot.begin(),slot.end(),0);}
 void resize_slots(size_t cap){size_t m=16;while(m<cap)m*=2;slot.assign(m,0);for(size_t i=0;i<a.size();){size_t k=a[i+1]&(m-1);while(slot[k])k=(k+1)&(m-1);assert(i<UINT32_MAX);slot[k]=uint32_t(i+1);i+=2+(a[i]>>32);}}
 void add(const vector<U>&v,U factor){assert(factor<=target&&v.size()<=UINT32_MAX);if(slot.empty()||num*10>=slot.size()*7)resize_slots(max<size_t>(16,slot.size()*2));U h=0x9e3779b97f4a7c15ULL;for(U x:v)h=mix(h^mix(x));size_t k=h&(slot.size()-1);while(slot[k]){size_t i=slot[k]-1;if(a[i+1]==h&&(a[i]>>32)==v.size()&&!memcmp(a.data()+i+2,v.data(),v.size()*8)){a[i]=max(a[i],(U(v.size())<<32)|factor);return;}k=(k+1)&(slot.size()-1);}assert(a.size()<UINT32_MAX);slot[k]=uint32_t(a.size()+1);a.push_back((U(v.size())<<32)|factor);a.push_back(h);a.insert(a.end(),v.begin(),v.end());++num;}
};
U packed(U code,U count){assert(count<=CM);return (code<<CB)|count;}
bool bound(const vector<U>&v,U factor,int lev){U s=0;for(U ent:v){U c=ent&CM,u=upper(ent>>CB,lev);assert(u&&c);if(c>(target-s)/u)return false;s+=c*u;}return factor<=target/s;}

struct Pattern{U suffix;int h,q;};
array<vector<Pattern>,MAXN+1> patterns;
U M[MAXN+2][MAXN+2]={}; U roots=0,ambiguous=0,seedtested=0,seedpruned=0;
void suffixes(int h,int goal,int j,int carry,U code,int*c,int*cs){
 if(j==n){if(carry<2||c[n-1]!=2)return;int end=n-1+carry;U mask=0;bool amb=false;
  for(int k=n-1;k>=max(0,h-1);--k){if(cs[k]==0)end=k;if(c[k]==2||(h&&k==h-1)){int d=end-k;assert(d>0||k==h-1);U bit=1ull<<d;if(mask&bit){amb=true;break;}mask|=bit;}}
  if(amb){patterns[carry].push_back({code,h,goal});ambiguous+=h?M[h-1][goal]:1;}return;}
 if(carry&&j<n-1){c[j]=0;cs[j]=carry-1;suffixes(h,goal,j+1,carry-1,code,c,cs);}c[j]=2;cs[j]=carry+1;suffixes(h,goal,j+1,carry+1,code+2*pw[j-h],c,cs);
}
void prepare_patterns(){M[0][0]=1;for(int i=1;i<=n;++i)for(int j=0;j<=i;++j){M[i][j]=M[i-1][j]+(j?M[i-1][j-1]:0)+M[i-1][j+1];}int c[MAXN]={},q[MAXN]={};suffixes(0,0,0,0,0,c,q);for(int h=1;h<n;++h)for(int b=0;b<h;++b){if(!M[h-1][b])continue;c[h-1]=1;q[h-1]=b;suffixes(h,b,h,b,0,c,q);}size_t p=0;for(int e=2;e<=n;++e)p+=patterns[e].size();cerr<<"ambiguous root patterns="<<p<<" actual states="<<ambiguous<<"\n";}
// All root prefixes are occupied Motzkin walks; the last singleton is fixed.
// Prefix enumeration is repeated only for patterns that have an ambiguous first move.
void seed_one(U x,Profiles&cur){++roots;State s=decode(x);assert(s.len==n&&s.occ==n&&s.e>=2&&s.c[n-1]==2);if(simple(s,false)<=target)return;
 Edge es[MAXN];int k=edges(x,s,es,true);array<vector<U>,D> by;for(int i=0;i<k;++i)by[es[i].d].push_back(packed(es[i].next,1));
 for(auto&a:by)if(a.size()>1){++seedtested;sort(a.begin(),a.end());size_t w=0;for(U b:a){if(w&&(a[w-1]>>CB)==(b>>CB))a[w-1]++;else a[w++]=b;}a.resize(w);if(bound(a,1,0)||(depth&&bound(a,1,depth))){++seedpruned;continue;}U g=0;for(U b:a)g=gcd(g,b&CM);assert(g);for(U&b:a)b=packed(b>>CB,(b&CM)/g);cur.add(a,g);}
}
void prefixes(int i,int len,int q,int goal,U code,U high,Profiles&cur){if(i==len){assert(q==goal);seed_one(code+high,cur);return;}int rem=len-i-1;
 if(q&&abs((q-1)-goal)<=rem)prefixes(i+1,len,q-1,goal,code,high,cur);
 if(abs(q-goal)<=rem)prefixes(i+1,len,q,goal,code+pw[i],high,cur);
 if(abs((q+1)-goal)<=rem)prefixes(i+1,len,q+1,goal,code+2*pw[i],high,cur);
}
void seed(int e,Profiles&cur){for(auto p:patterns[e]){U high=p.suffix*pw[p.h];if(!p.h)seed_one(high,cur);else prefixes(0,p.h-1,0,p.q,0,high+pw[p.h-1],cur);}}
int main(int argc,char**argv){if(argc>1)n=atoi(argv[1]);if(argc>2)pre=atoi(argv[2]);if(argc>3)depth=atoi(argv[3]);assert(n>1&&n<=MAXN&&pre>=1&&pre<min(n,21)&&depth>=0&&depth<256);pw[0]=1;fact[0]=1;for(int i=1;i<=MAXN;++i){pw[i]=3*pw[i-1];fact[i]=i*fact[i-1];}target=U(fact[(n+1)/2]);assert(target<CM);encoding();
 auto t0=chrono::steady_clock::now();auto secs=[&](){return chrono::duration<double>(chrono::steady_clock::now()-t0).count();};prepare_patterns();
 tab.resize(2*(pw[pre]/3));for(U b=1;b<pw[pre];b+=3)for(U x=b;x<=b+1;++x){State s=decode(x);U v=simple(s);if(v>1&&s.height>1){Edge es[MAXN];int k=edges(x,s,es,false);U sums[D]={},mx=0;for(int i=0;i<k;++i){auto e=es[i];assert(e.next<x);sums[e.d]+=gettab(e.next);mx=max(mx,sums[e.d]);if(mx>=v)break;}v=min(v,mx);}tab[ix(x)]=enc[v];}
 cerr<<"precomputed "<<tab.size()<<" states in "<<secs()<<"s; target="<<target<<"\n";
 Profiles cur,nxt;array<vector<U>,D> by;U tested=0,pruned=0;size_t peak=0;
 for(int remain=2*n-1;remain>=1;--remain){int e=remain-n+1;if(e>=2&&e<=n)seed(e,cur);peak=max(peak,cur.num);cerr<<"remain "<<remain<<" seeded roots="<<roots<<" seedtested="<<seedtested<<" seedpruned="<<seedpruned<<" profiles="<<cur.num<<" entries="<<cur.a.size()<<" elapsed="<<secs()<<"\n";
  nxt.reset();if(nxt.slot.size()<cur.num*2)nxt.resize_slots(cur.num*2);for(size_t i=0;i<cur.a.size();){U len=cur.a[i]>>32,factor=uint32_t(cur.a[i]);for(size_t j=i+2;j<i+2+len;++j){U x=cur.a[j]>>CB,c=cur.a[j]&CM;State s=decode(x);assert(s.occ==s.len);Edge es[MAXN];int k=edges(x,s,es,true);for(int l=0;l<k;++l)by[es[l].d].push_back(packed(es[l].next,c));}i+=2+len;
   for(int d=0;d<2*n;++d){auto&a=by[d];if(a.empty())continue;++tested;sort(a.begin(),a.end());size_t w=0;for(U b:a){if(w&&(a[w-1]>>CB)==(b>>CB)){U c=(a[w-1]&CM)+(b&CM);if(c>target/factor){cerr<<"VIOLATION remain="<<remain<<" count="<<c<<" factor="<<factor<<endl;return 2;}a[w-1]=packed(b>>CB,c);}else a[w++]=b;}a.resize(w);
    if(bound(a,factor,0)||(depth&&bound(a,factor,depth))){++pruned;a.clear();continue;}
    if(remain==1){cerr<<"VIOLATION terminal\n";return 2;}U g=0;for(U b:a)g=gcd(g,b&CM);assert(g&&factor<=target/g);for(U&b:a)b=packed(b>>CB,(b&CM)/g);nxt.add(a,factor*g);a.clear();
   }
  }swap(cur,nxt);peak=max(peak,cur.num);cerr<<" after expand "<<cur.num<<" tested="<<tested<<" pruned="<<pruned<<" elapsed="<<secs()<<"\n";
 }
 assert(!cur.num&&roots==ambiguous);cout<<"n="<<n<<" exact_max="<<target<<" ambiguous_roots="<<roots<<" seedtested="<<seedtested<<" seedpruned="<<seedpruned<<" peak="<<peak<<" tested="<<tested<<" pruned="<<pruned<<" PASS\n";
}
