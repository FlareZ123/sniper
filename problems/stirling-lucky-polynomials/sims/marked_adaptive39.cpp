// Adaptive-parity metric-free bound, pure reverse entry states (A39).
// The recurrence may choose remaining parity order separately in each subtree.
// C++17. Every arithmetic decision is integral. Keep assertions enabled.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <string>
#include <unordered_map>
#include <vector>
using U=uint64_t;
static inline U bit(int i){assert(0<=i&&i<64);return 1ULL<<i;}
static inline U low(int i){return i==64?~0ULL:bit(i)-1;}
static inline int pc(U x){return __builtin_popcountll(x);}
static inline int msb(U x){assert(x);return 63-__builtin_clzll(x);}
static inline int ctz(U x){assert(x);return __builtin_ctzll(x);}
static inline U insert(U x,int i){return (x&low(i))|((x&~low(i))<<1);}
static constexpr U fac[]={1,1,2,6};
static U nodes=0;static int B=3;
struct S{
 U p=0,ou=0,od=0,u=0,d=0,ex=0,g=0,ev=0,ov=0,pe=0,po=0;
 int m=0;
 inline bool equal(int i,int e,int j,int f)const{
  if(i==j)return e==f;
  if(i>j){std::swap(i,j);std::swap(e,f);}
  return j==i+1&&((g>>i)&1)&&e==0&&f==1;
 }
 inline bool less(int i,int e,int j,int f)const{return !equal(i,e,j,f)&&(i<j||(i==j&&e>f));}
 inline bool initdouble(int i,int e)const{
  U z=bit(i);if(ex&z)return false;if(ou&z)return true;if(od&z)return false;
  U q=(ou|od)&low(i);assert(q);int j=msb(q);
  return bool(((ou>>j)^(p>>j)^(p>>i)^e)&1);
 }
 inline bool seen(int i,int e)const{
  if(e)return (ov&bit(i))||(i>0&&(g&bit(i-1))&&(ev&bit(i-1)));
  return (ev&bit(i))||((g&bit(i))&&(ov&bit(i+1)));
 }
 inline void ins(int i,int par,bool gl,bool gr){
  p=insert(p,i)|(par?bit(i):0);ou=insert(ou,i);od=insert(od,i);u=insert(u,i);d=insert(d,i);ex=insert(ex,i);
  ev=insert(ev,i);ov=insert(ov,i);pe=insert(pe,i);po=insert(po,i);
  g=insert(g&~bit(i-1),i)|(gl?bit(i-1):0)|(gr?bit(i):0);++m;
 }
 inline int leaf(int r)const{
  assert(r>=0&&r<=B);
  int q=pc(ou&ev&~(ov|((ov>>1)&g)|((ev&g)<<1)));
  assert(q<=B);int den=std::max<int>(fac[B-r],1<<q);assert(24%den==0);return 24/den;
 }
};
static U recur(const S&,int,U,int);
static U recur_raw(const S&,int,U,int);
static U recur_par(const S&,int,U,int,int);
// Here eps is the COUNT of remaining odd large events, not a bit word.
// Direct-mapped exact cache. Hash collisions overwrite; all key fields are compared.
struct Cache { S s; U eps=0, val=0; int n=-1,r=0; };
static constexpr unsigned CB=19;
static std::vector<Cache> cache(1<<CB);
static U hits=0, misses=0;
static inline U mix(U h, U a){return (h^a)*0x9e3779b97f4a7c15ULL+(h>>29);}
static inline bool same(const S&a,const S&b){return a.p==b.p&&a.ou==b.ou&&a.od==b.od&&a.u==b.u&&a.d==b.d&&a.ex==b.ex&&a.g==b.g&&a.ev==b.ev&&a.ov==b.ov&&a.pe==b.pe&&a.po==b.po&&a.m==b.m;}
static U recur(const S&s,int n,U eps,int r){
 if(n<3)return recur_raw(s,n,eps,r);
 U h=eps+((U)n<<24)+((U)r<<30);h=mix(h,s.p);h=mix(h,s.ou);h=mix(h,s.od);h=mix(h,s.u);h=mix(h,s.d);h=mix(h,s.ex);h=mix(h,s.g);h=mix(h,s.ev);h=mix(h,s.ov);h=mix(h,s.pe);h=mix(h,s.po);h=mix(h,s.m);
 unsigned idx=(h^(h>>32))&((1<<CB)-1);Cache &c=cache[idx];
 if(c.n==n&&c.r==r&&c.eps==eps&&same(c.s,s)){++hits;return c.val;}
 ++misses;U val=recur_raw(s,n,eps,r);c={s,eps,val,n,r};return val;
}
static inline U step(S z,int i,int e,int R,int n,U eps,int r){
 U v=bit(i);bool hit=z.seen(i,e);int top=-1,te=0;
 if(z.pe|z.po){top=msb(z.pe|z.po);te=!(z.pe&bit(top));if(z.less(i,e,top,te))return 0;}
 if(hit){
  if(top<0||!z.equal(i,e,top,te)||te==e||(R&1)||(!e&&R<2))return 0;
  if(te)z.po^=bit(top);else z.pe^=bit(top);
  if(e)z.ov|=v;else z.ev|=v;
  return recur(z,n,eps,r);
 }
 if(top>=0&&!z.less(top,te,i,e))return 0;
 if(((R+1)&1)!=e)return 0;
 if(e)z.ov|=v;else z.ev|=v;
 U w=0;if(R==(e?0:1))w=recur(z,n,eps,r);
 if(r<B&&(!e||R>=2)&& (e?(n-eps):eps)){
  // If all remaining events must consume upsteps, a mate must be a live upstep.
  bool mate=n>pc(z.u);
  if(!mate){
   if(e)mate=i>0&&(z.g&bit(i-1))&&(z.u&bit(i-1));
   else mate=(z.g&v)&&(z.u&bit(i+1));
  }
  if(mate){if(e)z.po|=v;else z.pe|=v;w+=recur(z,n,eps,r+1);}
 }
 return w;
}
static U recur_raw(const S&s,int n,U eps,int r){
 ++nodes;int u=pc(s.u);if(u>n||pc(s.pe)>eps||pc(s.po)>n-eps)return 0;
 if(!n)return !s.u&&!s.d&&!s.pe&&!s.po?s.leaf(r):0;
 if(!u)return 0;U a=eps<n?recur_par(s,n,eps,r,0):0; U b=eps?recur_par(s,n,eps,r,1):0;return std::max(a,b);
}
static U recur_par(const S&s,int n,U eps,int r,int e){
 int u=pc(s.u);U rest=eps-e;U ans=0;
 int h=0,left=0;
 for(int j=0;j<s.m;++j){U bj=bit(j);h+=bool(s.u&bj)-bool(s.d&bj);assert(h>=0);if(h)continue;
  if(!(s.d&bj)){left=j+1;continue;}
  int pp=bool(s.p&bj),hh=0;U best=0;
  for(int i=left;i<j;++i){U bi=bit(i);int si=bool(s.u&bi)-bool(s.d&bi);bool par=bool(s.p&bi);
   if(par==pp&&!(s.ex&bi)&&(si==1||(!si&&hh>0&&n>u))&&s.initdouble(i,e)){
    S z=s;z.d^=bj;if(si==1)z.u^=bi;else z.d|=bi;
    best=std::max(best,step(z,i,e,hh+(e?0:si),n-1,rest,r));
   }
   hh+=si;
   if(n>u&&hh>0&&!(s.g&bi)&&!(s.ex&bi)){
    // Any actual new flat start in this gap has parity pp. Test initial double
    // using the last original slope, and retain adjacency to non-down markers.
    U q=(s.ou|s.od)&low(i+1);assert(q);int k=msb(q);
    bool x=(((s.ou>>k)^(s.p>>k)^pp^e)&1);if(!x)continue;
    int glmax=(par!=pp)&&!(s.od&bi),grmax=(bool(s.p&bit(i+1))!=pp)&&!(s.od&bit(i+1));
    for(int gl=0;gl<=glmax;++gl)for(int gr=0;gr<=grmax;++gr){
     S z=s;z.d^=bj;z.ins(i+1,pp,gl,gr);z.d|=bit(i+1);
     best=std::max(best,step(z,i+1,e,hh,n-1,rest,r));
    }
   }
  }
  assert(ans<=~0ULL-best);ans+=best;left=j+1;
 }
 return ans;
}
static U one_shape(const std::string&shape,int E,int K){
 int m=shape.size(),L=K+B;assert(m%2==0&&m<=2*L&&L<=20&&m+L-m/2<64);
 S base;base.m=m;int par=1;U maybe=0;int h=0;
 for(int i=0;i<m;++i){bool up=shape[i]=='+';assert(up||shape[i]=='-');if(i&&shape[i]==shape[i-1])par^=1;
  if(par)base.p|=bit(i);if(up){base.ou|=bit(i);h++;if(i&&shape[i-1]=='+')maybe|=bit(i-1);}else{base.od|=bit(i);h--;}
  if(i>=m-E){assert(!up);base.ex|=bit(i);}assert(h>=0);
 }assert(!h);base.u=base.ou;base.d=base.od;U best=0;
 // Initial distances between consecutive original upsteps are either one or >one.
 // All gaps involving original downsteps are relaxed, since no large label starts there.
 for(U g=maybe;;g=(g-1)&maybe){S z=base;z.g=g;
  best=std::max(best,recur(z,L,K,0));
  if(!g)break;
 }
 return best;
}
int main(int argc,char**argv){
 if(argc!=4){std::cerr<<"usage: marked_bound E K shape\n";return 2;}int E=atoi(argv[1]),K=atoi(argv[2]);std::string sh=argv[3];U v=one_shape(sh,E,K);
 std::cout<<sh<<" U="<<sh.size()/2<<" scaled_bound="<<v<<" nodes="<<nodes<<" hits="<<hits<<" misses="<<misses<<"\n";
}
