// Exact integer sparse-potential certificate for even rail counts 8,10,12,14.
// g++ -O3 -std=c++17 -DRAILS=8 even-rail-potential-agent9.cpp -o cert && ./cert
// See ../im-results/even-rail-exact-slopes-agent9.md for state/weight semantics.
#ifdef NDEBUG
#error Assertions must be enabled for this certificate.
#endif
#include <bits/stdc++.h>
using namespace std;
using U=uint64_t;using K=__uint128_t;
struct HashK { size_t operator()(K k) const {return uint64_t(k)^(uint64_t(k>>64)*0x9e3779b97f4a7c15ULL);} };
#ifndef RAILS
#define RAILS 10
#endif
constexpr int r=RAILS,full=(1<<r)-1,target=3*r-4,limit=5,bits=4*r;
constexpr U low=(U(1)<<bits)-1;
static_assert(r>=8&&r<=14&&r%2==0);
int get(U x,int b){return (x>>(4*b))&15;}
U put(U x,int b,int v){return x|(U(v)<<(4*b));}
int pop(int x){return __builtin_popcount((unsigned)x);}
int sg(int mask,int b){return (mask>>b&1)?1:-1;}
struct Idata{array<int,r> to,from,cover; bool uniform;};
Idata idata(int mask){Idata z;z.uniform=(mask==0||mask==full);for(int b=0;b<r;b++){int s=sg(mask,b),c=b,cov=1<<b;do{c=(c+s+r)%r;cov|=1<<c;}while(sg(mask,c)!=s);z.to[b]=c;z.from[c]=b;z.cover[b]=cov;}return z;}
struct Geo{U l,rr;uint32_t xl,xr;array<uint8_t,2*r> out;int w,allowed,outer,xturn;};
vector<Geo> gs;
unordered_map<U,vector<int>> byturn;
// Enumerate every local column geometry with w > target-limit.
// Lower-weight columns cannot violate the potential inequality.
void generate(){
 for(int inner=0;inner<=full;inner++){
  auto d=idata(inner);
  for(int e=-1;e<=1;e++){
   if(d.uniform?(e==0):(e!=0))continue;
   for(int mark=0;mark<=full;mark++){
    int u=r-pop(mark),w=3*u+6*e;if(w<=target-limit)continue;
    if(e!=-1){int cov=0;for(int b=0;b<r;b++)if(mark>>b&1)cov|=d.cover[b];if(cov!=full)continue;}
    int allowed=0;for(int b=0;b<r;b++)if((mark>>b&1)||(mark>>d.from[b]&1))allowed|=1<<b;
    for(int outer=0;outer<=full;outer++){
     int unmarked=full^mark,notgood=0;for(int b=0;b<r;b++)if((unmarked>>b&1)&&sg(outer,b)==sg(outer,d.to[b]))notgood|=1<<b;
     if(w-pop(notgood)<=target-limit)continue;
     int opt=unmarked^notgood;
     for(int s=opt;;s=(s-1)&opt){
       int bad=notgood|s,clean=unmarked^bad,ww=w-pop(bad);
       if(ww>target-limit){
        Geo z{};z.outer=outer;z.allowed=allowed;z.w=ww;
        for(int b=0;b<r;b++){
          int c=d.to[b],s=sg(outer,b),t=sg(outer,c);
          z.out[s==1?b:r+b]=t==1?r+c:c;z.out[s==1?r+b:b]=s==1?b:r+b;
          if(clean>>b&1){if(s==1)z.l=put(z.l,b,c+1);else z.rr=put(z.rr,c,b+1);}
          if(bad>>b&1){z.xturn|=1<<(s==1?b:r+b);if(s==1)z.xl|=1<<b;else z.xr|=1<<(r+b);if(t==1)z.xr|=1<<c;else z.xl|=1<<(r+c);}
        }
        gs.push_back(z);
       }
       if(!s)break;
     }
    }
   }
  }
 }
 auto tup=[](const Geo&g){return tie(g.l,g.rr,g.xl,g.xr,g.out,g.w,g.allowed,g.outer,g.xturn);};
 sort(gs.begin(),gs.end(),[&](auto&a,auto&b){return tup(a)<tup(b);});gs.erase(unique(gs.begin(),gs.end(),[&](auto&a,auto&b){return tup(a)==tup(b);}),gs.end());
 gs.shrink_to_fit();for(int i=0;i<(int)gs.size();i++)byturn[gs[i].l].push_back(i);
}
// Boundary: clean paired darts (matching), exceptional unmarked darts (mask).
// Remaining darts belong to marked faces.
struct State{K b;U p;bool operator==(const State&o)const{return b==o.b&&p==o.p;}};
struct Hash{size_t operator()(const State&s)const{K x=s.b^(K(s.p)*0x9e3779b97f4a7c15ULL);x^=x>>30;x*=0xbf58476d1ce4e5b9ULL;x^=x>>27;x*=0x94d049bb133111ebULL;return x^(x>>31);}};
K boundary(U u,int x){return (K(x)<<bits)|u;}
int maskU(U u){int m=0;for(int b=0;b<r;b++)if(get(u,b))m|=(1<<b)|(1<<(r+get(u,b)-1));return m;}
// Check that geometry admits given left boundary. Return right boundary if so.
bool match(const Geo&g,K lb,K&rb){
 U lu=lb&low,tu=g.l;if((lu&tu)!=tu)return false;
 int lx=lb>>bits;if((lx&g.xl)!=g.xl)return false;
 // Nibbles with a nonzero local turn must agree exactly.
 for(int b=0;b<r;b++)if(get(tu,b)&&get(lu,b)!=get(tu,b))return false;
 U straight=lu^tu;
 int sm=maskU(straight),sx=lx^g.xl,allowed=0;
 // left straight darts: rightward on sign -, leftward on sign +.
 for(int b=0;b<r;b++)if(g.allowed>>b&1)allowed|=1<<((g.outer>>b&1)?r+b:b);
 if(((sm|sx)&~allowed)||(sm&sx))return false;
 // straight pairs/masks persist across the column. Disjointness from right turns follows from sign geometry.
 U ru=g.rr|straight;int rx=g.xr|sx;
 assert(!(maskU(ru)&rx));
 rb=boundary(ru,rx);return true;
}
// Join marked path connectivity and count newly closed marked faces.
int apply(const Geo&g,State s,K rb,U &p2){
 U lu=s.b&low,ru=rb&low;int lx=s.b>>bits,rx=rb>>bits,ml=maskU(lu)|lx,mr=maskU(ru)|rx;
 int used=0,freeIn=full,markRIn=full^(mr>>r),markLIn=full^(ml&full);
 for(int b=0;b<r;b++)if(int q=get(s.p,b))freeIn^=1<<(q-1);freeIn&=markLIn;
 auto walk=[&](int i){while(!(used>>i&1)){used|=1<<i;int o=g.out[i];if(o>=r){assert(!(mr>> (o-r)&1));return o-r;}assert(!(ml>>(r+o)&1));int q=get(s.p,o);if(!q)return -1;i=q-1;}return -2;};
 p2=0;
 for(int b=0;b<r;b++)if(markRIn>>b&1){int q=walk(r+b);assert(q!=-2);if(q>=0)p2=put(p2,b,q+1);}
 for(int b=0;b<r;b++)if(freeIn>>b&1){int q=walk(b);assert(q!=-2);}
 int close=0;for(int b=0;b<r;b++)if((markLIn>>b&1)&&!(used>>b&1)){assert(walk(b)==-2);close++;}return close;
}
struct Trans{int gi;K rb;};
vector<Trans> outgoing(K lb,int d){
 U lu=lb&low;vector<U> sub{0};for(int b=0;b<r;b++)if(get(lu,b)){int n=sub.size();for(int j=0;j<n;j++)sub.push_back(put(sub[j],b,get(lu,b)));}
 vector<Trans> out;for(U u:sub){auto it=byturn.find(u);if(it==byturn.end())continue;for(int i:it->second){auto&g=gs[i];if(d+g.w<=target)continue;K rb;if(match(g,lb,rb))out.push_back({i,rb});}}return out;
}

// p and q: marked and exceptional-unmarked internal partial bijections.
// c: capped (0..3) number of exceptional inner paths per paired q component.
// Unpaired paths meet the initial cut; their credits are zero.
struct StateX{K b;U p,q,c;bool operator==(const StateX&o)const{return b==o.b&&p==o.p&&q==o.q&&c==o.c;}};
struct HashX{size_t operator()(const StateX&s)const{K x=s.b^(K(s.p)*0x9e3779b97f4a7c15ULL)^(K(s.q)*0xa24baed4963ee407ULL)^(K(s.c)*0x94d049bb133111ebULL);x^=x>>30;x*=0xbf58476d1ce4e5b9ULL;x^=x>>27;x*=0x94d049bb133111ebULL;return x^(x>>31);}};
int count(U x,int i){return (x>>(2*i))&3;}
U store(U x,int i,int v){assert(v<=3);return x|(U(v)<<(2*i));}
// Returns lost credits in units of X inner paths; -1 is invalid closure (<3 turns).
// Cap at three on internal components; discard all credit on seam components.
int applyX(const Geo&g,StateX s,K rb,U &q2,U &c2){
 int lx=s.b>>bits,rx=rb>>bits,used=0,freeIn=lx&full,rin=rx>>r,lost=0,k=0;
 for(int b=0;b<r;b++)if(int q=get(s.q,b))freeIn^=1<<(q-1);
 auto walk=[&](int i){while(!(used>>i&1)){used|=1<<i;k+=(g.xturn>>i)&1;int o=g.out[i];if(o>=r){assert(rx>>(o-r)&1);return o-r;}assert(lx>>(r+o)&1);k+=count(s.c,o);int q=get(s.q,o);if(!q)return -1;i=q-1;}return -2;};
 auto cap=[&](){if(k>3){lost+=k-3;k=3;}return k;};
 q2=c2=0;
 for(int b=0;b<r;b++)if(rin>>b&1){k=0;int q=walk(r+b);assert(q!=-2);if(q>=0){q2=put(q2,b,q+1);c2=store(c2,b,cap());}else lost+=k;}
 for(int b=0;b<r;b++)if(freeIn>>b&1){k=0;int q=walk(b);assert(q!=-2);lost+=k;}
 for(int b=0;b<r;b++)if((lx>>b&1)&&!(used>>b&1)){k=0;assert(walk(b)==-2);if(k<3)return -1;cap();}
 return lost;
}
array<array<int,r>,2*r> sym;
array<array<int,1<<r>,2*r> bm;
U transU(U u,int i){U v=0;for(int b=0;b<r;b++)if(int q=get(u,b))v=put(v,sym[i][b],sym[i][q-1]+1);return v;}
int transMask(int x,int i){return bm[i][x&full]|(bm[i][x>>r]<<r);}
U transC(U c,int i){U v=0;for(int b=0;b<r;b++){v=store(v,sym[i][b],count(c,b));v=store(v,r+sym[i][b],count(c,r+b));}return v;}
void sym_init(){for(int i=0;i<2*r;i++){for(int b=0;b<r;b++)sym[i][b]=(i%r+(i>=r?-b:b)+r)%r;for(int x=0;x<=full;x++){int y=0;for(int b=0;b<r;b++)if(x>>b&1)y|=1<<sym[i][b];bm[i][x]=y;}}}
struct Canon{K b;int syms;};
unordered_map<K,Canon,HashK>ccache;
StateX canonical(StateX s){auto it=ccache.find(s.b);if(it==ccache.end()){K best=~K(0);int mask=0;for(int i=0;i<2*r;i++){K k=boundary(transU(s.b,i),transMask(s.b>>bits,i));if(k<best){best=k;mask=0;}if(k==best)mask|=1<<i;}it=ccache.emplace(s.b,Canon{best,mask}).first;}
 StateX t{it->second.b,UINT64_MAX,UINT64_MAX,UINT64_MAX};for(int m=it->second.syms;m;m&=m-1){int i=__builtin_ctz((unsigned)m);U p=transU(s.p,i),q=transU(s.q,i);if(tie(p,q)>tie(t.p,t.q))continue;U c=transC(s.c,i);if(tie(p,q,c)<tie(t.p,t.q,t.c)){t.p=p;t.q=q;t.c=c;}}
 return t;
}
// Seed every possible positive-weight edge from any state, then relax from
// positive-potential states only. Missing entries have potential zero.
int main(){
 sym_init();generate();cerr<<"GEOMS "<<gs.size()<<" LEFT TURN STATES "<<byturn.size()<<"\n";
 unordered_map<StateX,int,HashX>d;deque<StateX>todo;long long seeds=0,seededges=0,relax=0,scans=0;
 auto inc=[&](StateX s,int v,StateX p,int i){if(v<=0)return;StateX z=canonical(s);s=z;int &x=d[s];if(v<=x)return;if(v>limit){cerr<<"BOUND FAILURE "<<v<<" states "<<d.size()<<"\n";exit(3);}x=v;todo.push_back(s);relax++;};
 for(int i=0;i<(int)gs.size();i++){
  auto&g=gs[i];if(g.w<=target)continue;
  int plus=g.allowed&(~g.outer)&full,minus=g.allowed&g.outer;
  auto straights=[&](auto&&self,int a,int b,U s)->void{
   if(a){int j=__builtin_ctz((unsigned)a);a^=1<<j;self(self,a,b,s);for(int q=b;q;q&=q-1){int k=__builtin_ctz((unsigned)q);self(self,a,b^(1<<k),put(s,j,k+1));}return;}
   int sm=maskU(s),avail=(plus|(minus<<r))&~sm;
   for(int x=avail;;x=(x-1)&avail){K lb=boundary(g.l|s,g.xl|x),rb;assert(match(g,lb,rb));int lm=maskU(U(lb))|(lb>>bits),outs=full^(lm>>r),ins=full^(lm&full);
     if(canonical({lb,0,0,0}).b!=lb){if(!x)break;continue;}
     auto enumerate=[&](auto&&rec,int a,int b,U p)->void{if(!a){
       auto enumX=[&](auto&&recX,int a,int b,U q)->void{if(!a){
          int slots=0;for(int j=0;j<r;j++)if(get(q,j))slots|=1<<j; // only internal paired paths carry credit
          auto credits=[&](auto&&recC,int a,U c)->void{if(a){int j=__builtin_ctz((unsigned)a);a^=1<<j;for(int n=0;n<4;n++)recC(recC,a,store(c,j,n));return;}
           seeds++;StateX st{lb,p,q,c};U p2,q2,c2;int cl=apply(g,{lb,p},rb,p2),loss=applyX(g,st,rb,q2,c2);seededges++;if(loss>=0)inc({rb,p2,q2,c2},g.w-6*cl-2*loss-target,st,i);
          };credits(credits,slots,0);return;
       }int j=__builtin_ctz((unsigned)a);a^=1<<j;recX(recX,a,b,q);for(int z=b;z;z&=z-1){int k=__builtin_ctz((unsigned)z);recX(recX,a,b^(1<<k),put(q,j,k+1));}};
       enumX(enumX,(lb>>bits)>>r,(lb>>bits)&full,0);return;
     }int j=__builtin_ctz((unsigned)a);a^=1<<j;rec(rec,a,b,p);for(int q=b;q;q&=q-1){int k=__builtin_ctz((unsigned)q);rec(rec,a,b^(1<<k),put(p,j,k+1));}};
     enumerate(enumerate,outs,ins,0);if(!x)break;
   }
  };
  straights(straights,plus,minus,0);
 }
 cerr<<"SEED states "<<seeds<<" edges "<<seededges<<" positive dests "<<d.size()<<"\n";
 unordered_map<K,vector<Trans>,HashK>cache;
 while(!todo.empty()){StateX s=todo.front();todo.pop_front();int v=d.at(s);auto it=cache.find(s.b);if(it==cache.end())it=cache.emplace(s.b,outgoing(s.b,limit)).first;for(auto [i,rb]:it->second){auto&g=gs[i];if(v+g.w<=target)continue;U p2,q2,c2;int cl=apply(g,{s.b,s.p},rb,p2);int loss=applyX(g,s,rb,q2,c2);scans++;if(loss>=0)inc({rb,p2,q2,c2},v+g.w-6*cl-2*loss-target,s,i);}}
 // Independently check every potentially nontrivial outgoing inequality.
 vector<long long>hist(limit+1);for(auto [s,v]:d){hist[v]++;for(auto [i,rb]:cache.at(s.b)){auto&g=gs[i];if(v+g.w<=target)continue;U p2,q2,c2;int cl=apply(g,{s.b,s.p},rb,p2),loss=applyX(g,s,rb,q2,c2);if(loss<0)continue;int nd=v+g.w-6*cl-2*loss-target;if(nd>0){auto it=d.find(canonical({rb,p2,q2,c2}));assert(it!=d.end()&&it->second>=nd);}}}
 cerr<<"PASS FULL X potential positive states "<<d.size()<<" relax "<<relax<<" scans "<<scans<<" cache "<<cache.size()<<" histogram";for(int i=1;i<=limit;i++)cerr<<" "<<hist[i];cerr<<"\n";
}
