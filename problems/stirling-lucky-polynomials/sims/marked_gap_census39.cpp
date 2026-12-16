// Exact normalized large-layout census for pure Stirling reverse entry states.
// C++17, assertions must remain enabled. No floating-point decisions.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <limits>
#include <string>
#include <unordered_map>
#include <vector>
using u64=uint64_t; using u128=__uint128_t;
static constexpr int PL=6; // carry<=63, adequate for declared n and t<32
static constexpr u64 ALL=~u64(0);
static inline int ctz(u64 x){assert(x);return __builtin_ctzll(x);}
static inline int pc(u64 x){return __builtin_popcountll(x);}
static inline int msb(u64 x){assert(x);return 63-__builtin_clzll(x);}
static inline u64 bit(int j){assert(j>=0&&j<64);return 1ULL<<j;}
static inline u64 low(int j){return j==64?ALL:bit(j)-1;}
struct State{
 u64 dbl=0,one=0,up=0,pos=0;std::array<u64,PL> q{};
 inline void refresh(){pos=0;for(auto a:q)pos|=a;}
 inline void dec(u64 m){assert((m&~pos)==0);for(int i=0;m&&i<PL;++i){u64 b=m&~q[i];q[i]^=m;m=b;}assert(!m);refresh();}
 inline u64 eligible() const{if(!one)return dbl;int h=msb(one);return bit(h)|(dbl&~low(h+1));}
 inline int endpoint(int j)const{u64 z=~pos&~low(j);assert(z);return ctz(z);}
 inline void normalize(){while(true){u64 a=eligible()&~(pos&(pos>>1));if(!a)return;int j=msb(a);u64 b=bit(j);bool isdbl=dbl&b;if(isdbl){assert(pos&b);dbl^=b;}else{assert(one&b);one^=b;}if(pos&b)dec(b);}}
 inline State large(int j,int b,int eps)const{State s=*this;u64 z=bit(j);if(s.dbl&z){s.dbl^=z;s.one|=z;}else{assert(s.one&z);s.one^=z;}s.up&=~bit(j+eps);s.dec(low(b)^low(j));s.normalize();return s;}
};
struct H128{size_t operator()(u128 a)const noexcept {u64 x=u64(a)^((u64(a>>64)*0x9e3779b97f4a7c15ULL));x^=x>>30;x*=0xbf58476d1ce4e5b9ULL;x^=x>>27;x*=0x94d049bb133111ebULL;return x^(x>>31);}};
static u128 fact(int n){assert(n>=0&&n<=34);u128 f=1;for(int i=2;i<=n;++i)f*=i;return f;}
static std::string show(u128 n){if(!n)return "0";std::string s;while(n){s+=char('0'+n%10);n/=10;}std::reverse(s.begin(),s.end());return s;}
static int E,B,K,TLO,TMAX,L;static u64 UP0;static u128 CAP;
static std::unordered_map<u128,u128,H128> sums;
static u64 states=0,layouts=0,groups=0,nodes=0,fail=0;static u128 maxw=0,maxnum=0,maxden=1;
static u64 initial_dbl;static std::string current_shape;static std::vector<int> current_gaps;static int current_t;
static void record(u128 key,u64 even,u64 odd){
 int r=pc(even&odd);assert(r<=B&&r<=K);int q=pc(UP0&even&~(odd|(odd<<1))&~(even<<1));assert(q<=B);
 unsigned denom=std::max<unsigned>(unsigned(fact(B-r)),1u<<q);assert(24%denom==0);
 u128 &v=sums[key];v+=24/denom;++layouts;
}
static void dfs(const State&s,int b,int k,u128 key,u64 even,u64 odd){
 ++nodes;int m=b+k,u=pc(s.up);if(u>m)return;
 if(!m){if(!s.dbl&&!s.one){assert(!s.up&&!s.pos);record(key,even,odd);}return;}
 if(!s.dbl&&!s.one)return;
 u64 a=s.eligible();assert((a&~(s.pos&(s.pos>>1)))==0); // normalized state
 while(a){int j=ctz(a);a&=a-1;int end=s.endpoint(j),d=end-j,eps=d&1;assert(d>=2&&d<64);if(eps?!k:!b)continue;
  if(u==m&&!(s.up&bit(j+eps)))continue;
  State q=s.large(j,end,eps);u64 z=bit(j);assert(!(eps?odd&z:even&z));
  dfs(q,b-!eps,k-eps,(key<<6)|unsigned(d),even|(!eps?z:0),odd|(eps?z:0));
 }
}
static void process(const std::vector<int>&a,const std::string&shape){
 int U=shape.size()/2,n=a[2*U-E]-1,t=(n+E+1)/2;assert(n+E+1==2*t&&t<=TMAX&&2*t<64);current_t=t;
 State s;int h=0,x=0,sp=0;u64 dbl=0,up=0;std::vector<int> R(2*t);int rr=0;
 for(int j=0;j<2*t;++j){int sg=0;if(sp<(int)a.size()&&a[sp]==j){sg=shape[sp]=='+'?1:-1;++sp;}if(sg==1){assert(x==1);x=1;up|=bit(j);}else if(sg==-1){assert(x==0);x=0;}else{x=1-x;}if(j>=n)assert(x==0);
  if(j<n&&x)dbl|=bit(j);
  h=std::max(0,h+2*x-1);rr+=sg;assert(rr>=0);assert(h-(j<n?x:0)==rr);if(j<n&&h==0)assert(x==0); // occupied prefix follows from valid shape
  for(int p=0;p<PL;++p)if(h>>p&1)s.q[p]|=bit(j);
 }
 assert(sp==(int)a.size()&&h==0&&rr==0&&pc(dbl)==t&&pc(up)==U);
 s.dbl=dbl;s.up=up;s.refresh();s.normalize();UP0=up;initial_dbl=dbl;
 int tt=std::max(t,TLO);CAP=24*fact(tt-(E+1)/2)/fact(tt-K);assert(tt>=K);
 sums.clear();dfs(s,B,K,0,0,0);++states;groups+=sums.size();
 for(auto [key,w]:sums){maxw=std::max(maxw,w);if(w*maxden>maxnum*CAP){maxnum=w;maxden=CAP;}
  if(w>CAP){++fail;if(fail<=20){std::cerr<<"FAIL shape="<<shape<<" t="<<t<<" a=";for(int z:a)std::cerr<<z<<",";std::cerr<<" dbl="<<dbl<<" word=";std::vector<int>ds;auto kk=key;while(kk){ds.push_back(int(kk&63));kk>>=6;}for(auto i=ds.rbegin();i!=ds.rend();++i)std::cerr<<*i<<",";std::cerr<<" weight="<<show(w)<<" cap="<<show(CAP)<<"\n";}}
 }
}
static void enum_gap(std::vector<int>&a,const std::string&shape,int i,int slack){
 int U=shape.size()/2,M=2*U-E; if(i> M){for(int j=M+1;j<2*U;++j)a[j]=a[j-1]+1;process(a,shape);return;}
 int base=shape[i]==shape[i-1]?1:2;
 for(int g=0;g<=slack;++g){a[i]=a[i-1]+base+2*g;enum_gap(a,shape,i+1,slack-g);}
}
int main(int argc,char**argv){
 if(argc!=7){std::cerr<<"usage: gap_census E B K tlo tmax shape\n";return 2;}E=atoi(argv[1]);B=atoi(argv[2]);K=atoi(argv[3]);TLO=atoi(argv[4]);TMAX=atoi(argv[5]);current_shape=argv[6];L=B+K;
 assert(B==3&&K>=4&&L<=21&&TLO>=K&&TMAX>=TLO&&TMAX<=31&&current_shape.size()%2==0);
 int U=current_shape.size()/2,M=2*U-E,h=0;assert(E<=U&&U<=L&&current_shape[0]=='+');
 for(int j=0;j<2*U;++j){assert(current_shape[j]=='+'||current_shape[j]=='-');h+=current_shape[j]=='+'?1:-1;assert(h>=0);if(j>=M)assert(current_shape[j]=='-');}assert(!h);
 int nmin=0;for(int j=1;j<=M;++j)nmin+=current_shape[j]==current_shape[j-1]?1:2;assert((nmin+E+1)%2==0);int tmin=(nmin+E+1)/2;
 std::vector<int>a(2*U);a[0]=1;if(tmin<=TMAX)enum_gap(a,current_shape,1,TMAX-tmin);
 std::cout<<current_shape<<" tmax="<<TMAX<<" tmin="<<tmin<<" states="<<states<<" nodes="<<nodes<<" layouts="<<layouts<<" groups="<<groups<<" failures="<<fail<<" max_scaled_weight="<<show(maxw)<<" max_ratio="<<show(maxnum)<<"/"<<show(maxden)<<"\n";
 return fail?1:0;
}
