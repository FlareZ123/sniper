#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <map>
#include <vector>
#include <unordered_map>
#include <string>
#include <cmath>
using ll=long long; using W=__int128_t; using UW=__uint128_t;
constexpr ll S=1LL<<44, LIM=1LL<<61;
struct Reject { const char* reason; }; struct Split {};
ll narrow(W x){if(x<-W(LIM)||x>W(LIM))throw Split{};return ll(x);}
W fl(W a,W b){if(b<0){a=-a;b=-b;} W q=a/b,r=a%b;return q-(r<0);}
W ce(W a,W b){return -fl(-a,b);}
struct I {
 ll l,h;
 I(ll v=0):l(narrow(W(v)*S)),h(l){}
 static I raw(ll a,ll b){if(a>b)throw Reject{"empty"};if(a<-LIM||b>LIM)throw Split{};I z;z.l=a;z.h=b;return z;}
 static I pt(ll a){return raw(a,a);}
 static I rat(ll a,ll b){return raw(narrow(fl(W(a)*S,b)),narrow(ce(W(a)*S,b)));}
 ll width()const{return h-l;}
 bool zero()const{return l<=0&&h>=0;}
};
I operator+(I a,I b){return I::raw(narrow(W(a.l)+b.l),narrow(W(a.h)+b.h));}
I operator-(I a){return I::raw(-a.h,-a.l);} I operator-(I a,I b){return a+-b;}
I operator*(I a,I b){std::array<W,4> p={W(a.l)*b.l,W(a.l)*b.h,W(a.h)*b.l,W(a.h)*b.h};return I::raw(narrow(fl(*std::min_element(p.begin(),p.end()),S)),narrow(ce(*std::max_element(p.begin(),p.end()),S)));}
I operator/(I a,I b){if(b.zero())throw Split{};W lo=W(LIM)+1,hi=-W(LIM)-1;for(ll x:{a.l,a.h})for(ll y:{b.l,b.h}){lo=std::min(lo,fl(W(x)*S,y));hi=std::max(hi,ce(W(x)*S,y));}return I::raw(narrow(lo),narrow(hi));}
I sq(I a){W lo=a.zero()?0:std::min(W(a.l)*a.l,W(a.h)*a.h),hi=std::max(W(a.l)*a.l,W(a.h)*a.h);return I::raw(narrow(fl(lo,S)),narrow(ce(hi,S)));}
UW isqrt(UW x){ // exact bit-by-bit integer square root
 UW a=0, b=UW(1)<<126;while(b>x)b>>=2;while(b){if(x>=a+b){x-=a+b;a=(a>>1)+b;}else a>>=1;b>>=2;}return a;
}
I rt(I a){if(a.h<0)throw Reject{"negative sqrt"};UW x=UW(std::max(a.l,0LL))*S,y=UW(a.h)*S;UW l=isqrt(x),h=isqrt(y);return I::raw(narrow(W(l)),narrow(W(h+(h*h<y))));}
I clip(I a,I b){return I::raw(std::max(a.l,b.l),std::min(a.h,b.h));}
I pos(I a){if(a.h<=0)throw Reject{"strict positive"};if(a.l<=0)throw Split{};return a;}
void needpos(I a){if(a.h<=0)throw Reject{"strict positive"};} void needge(I a){if(a.h<0)throw Reject{"nonnegative"};} void needzero(I a){if(!a.zero())throw Reject{"equality"};}
struct V {I x,y;}; V operator+(V a,V b){return {a.x+b.x,a.y+b.y};} V operator-(V a){return {-a.x,-a.y};} V operator-(V a,V b){return a+-b;} V operator*(I s,V a){return {s*a.x,s*a.y};}
I dot(V a,V b){return a.x*b.x+a.y*b.y;} I cross(V a,V b){return a.x*b.y-a.y*b.x;}
I norm(V a){return rt(sq(a.x)+sq(a.y));} V perp(V a){return {-a.y,a.x};} V conj(V a){return {a.x,-a.y};} V rot(V a,V b){return {a.x*b.x-a.y*b.y,a.y*b.x+a.x*b.y};}
V n(I x){I s=sq(x);return {(1-s)/(1+s),2*x/(1+s)};}
I E(I k,I z){I kk=sq(k),zz=sq(z);return kk*(1+zz)*(2*k+1-kk*zz)/sq(1+kk*zz);}
I rootk(I U,I z,I opp){
 ll lo=S,hi=I::rat(3,2).h;if(U.l>opp.h)hi=std::min(hi,(I::pt(U.l)/(I::pt(U.l)-I::pt(opp.h))).h);
 if(hi<=lo){throw Reject{"k bound"};}
 I v=sq(U),zl=I::pt(z.l),zh=I::pt(z.h);if(E(I::pt(hi),zl).h<v.l||E(I::pt(lo),zh).l>v.h)throw Reject{"tie"};
 ll l=lo,r=hi;for(int i=0;i<15;i++){ll m=(l+r)/2;if(E(I::pt(m),zl).h<v.l)l=m;else r=m;}ll low=l;l=lo;r=hi;for(int i=0;i<15;i++){ll m=(l+r)/2;if(E(I::pt(m),zh).l>v.h)r=m;else l=m;}return I::raw(low,r);
}
I eps(I k,I z){return sq(k-1)*(1-k*sq(z))/(k*(1+sq(z))*(k+1));}
struct Peak {I p,q,U,ha,hb,kp,kq;V b,t,N,F,P,Q,wl,wr,qa,pb;};
struct Key{ll a,b,c,d;bool operator==(const Key&k)const{return a==k.a&&b==k.b&&c==k.c&&d==k.d;}};
struct KH{size_t operator()(const Key&k)const{uint64_t h=0x9e3779b97f4a7c15ULL;for(ll v:{k.a,k.b,k.c,k.d})h^=uint64_t(v)+0x9e3779b97f4a7c15ULL+(h<<6)+(h>>2);return h;}};
std::unordered_map<Key,Peak,KH> cache;
Peak peak(I p,I q){
 Key key{p.l,p.h,q.l,q.h};auto it=cache.find(key);if(it!=cache.end())return it->second;
 needpos(I::rat(3,5)-p-q);needpos(1-p*q);needge(2*(p+q)-(1-p*q));needge(1-p*q-I::rat(79,50)*(p+q));if((p+q).l<=0)throw Split{};
 I Ul=(1-I::pt(p.h)*I::pt(q.h))/(I::pt(p.h)+I::pt(q.h)),Uh=(1-I::pt(p.l)*I::pt(q.l))/(I::pt(p.l)+I::pt(q.l));
 I U=clip(I::raw(Ul.l,Uh.h),I::raw(I::rat(79,50).l,2*S));needpos(sq(U)-I::rat(5,2));needpos((1+sq(U))*(1+sq(p))-4);needpos((1+sq(U))*(1+sq(q))-4);
 I kp=rootk(U,p,q),kq=rootk(U,q,p),wp=kp*p,wq=kq*q,up=U*(1+sq(wp))/(sq(kp)*(1+sq(p))),uq=U*(1+sq(wq))/(sq(kq)*(1+sq(q)));
 needpos(up-wp);needpos(uq-wq);needpos(4-(1+sq(up))*(1+sq(wp)));needpos(4-(1+sq(uq))*(1+sq(wq)));
 V b=n(1/U),t=n(p);I ha=2*U*sq(p)/(1+sq(p)),hb=2*U*sq(q)/(1+sq(q));V N={ha,-U*p*t.x+p*q},F=U*q*perp(t)-p*q*perp(b);
 I ep=eps(kp,p),eq=eps(kq,q);needge(q-U*ep);needge(p-U*eq);
 V P={ha,N.y-U*q*eq},Q=F+U*p*ep*perp(b),wl=n(wp),wr=rot(b,conj(n(wq))),qa=-conj(n(up)),pb=rot(b,-n(uq));
 Peak ans{p,q,U,ha,hb,kp,kq,b,t,N,F,P,Q,wl,wr,qa,pb};if(cache.size()<200000)cache.emplace(key,ans);return ans;
}
struct Geo{Peak T,B;V c,d,r,s,P,Q,R,Z;I lP,lZ;};
Geo geom(const std::array<I,4>&box){
 Peak T=peak(box[0],box[1]),B=peak(box[2],box[3]);needpos(T.ha-B.ha);needpos(B.hb-T.hb);V P=T.P,Q=T.Q,PS=B.P,QS=B.Q;I rr2=sq(PS.x)+sq(PS.y);I lp=-PS.y,lr=rt(rr2-sq(T.ha));V R={T.ha,-lr};I ds=clip(T.ha-B.ha,I::raw(0,LIM));I sn=clip(ds*(lp+PS.x*(T.ha+PS.x)/(lp+lr))/rr2,I::raw(0,S));V c={rt(1-sq(sn)),sn};needpos(c.x);needpos(c.y);V d=rot(c,B.b),t2=rot(c,B.t),Z=rot(c,QS);I lZ=norm(QS),lP=norm(P);V r=rot(c,(1/lZ)*V{QS.y,-QS.x}),s=(1/lP)*V{-P.y,P.x};V b=T.b,t=T.t;
 std::array<V,8> ns={V{1,0},c,r,t,t2,s,b,d};for(size_t i=0;i+1<ns.size();i++)needge(cross(ns[i],ns[i+1]));needpos(cross(c,b));needpos(cross(b,d));needpos(cross(c,r));needpos(cross(r,s));needzero(dot(d,Q)-B.hb);needge(R.y-T.N.y);needge(R.y-P.y);
 for(V w:{T.wl,T.wr,rot(c,B.wl),rot(c,B.wr)}){needpos(cross(r,w));needpos(cross(w,s));}
 return {T,B,c,d,r,s,P,Q,R,Z,lP,lZ};
}
void supports(const Geo&g){
 auto [T,B,c,d,r,s,P,Q,R,Z,lP,lZ]=g;(void)lP;(void)lZ;V t2=rot(c,B.t),qa2=rot(c,B.qa),pb2=rot(c,B.pb),wl2=rot(c,B.wl),wr2=rot(c,B.wr);
 std::array<V,9> verts={P,Q,R,Z,T.N,T.F,rot(c,B.N),rot(c,B.F),V{0,0}};
 std::array<std::pair<V,I>,16> lines={{{V{1,0},T.ha},{c,B.ha},{T.b,T.hb},{d,B.hb},{-r,0},{-s,0},{-T.t,0},{-t2,0},{T.qa,dot(T.qa,Q)},{T.pb,dot(T.pb,P)},{qa2,dot(qa2,Z)},{pb2,dot(pb2,R)},{-T.wl,0},{-T.wr,0},{-wl2,0},{-wr2,0}}};
 for(auto vv:verts)for(auto [nn,h]:lines)needge(h-dot(nn,vv));
}
bool wrong(const Geo&g){auto [T,B,c,d,r,s,P,Q,R,Z,lP,lZ]=g;(void)d;(void)s;(void)Q;(void)R;(void)lP;(void)lZ;I cb=dot(T.b,r),sb=cross(r,T.b),J=dot(r,P);needpos(cb);needpos(sb);needpos(J);I Vmax=sb/(1+cb),den=pos(cross(c,T.b));I U=2*Vmax*J/(1+sq(Vmax));I L0=cb*T.U*(T.p-T.q*c.y/den);if(L0.l>0&&(sq(L0)-U).l>0)return true;I L=dot(perp(r),Z-T.F)+cb*(B.ha-dot(c,T.F))/den;return L.l>0&&(sq(L)-U).l>0;}
struct Box {std::array<I,4> x;int depth;};
int main(int argc,char**argv){
 int shards=argc>1?std::atoi(argv[1]):1,shard=argc>2?std::atoi(argv[2]):0;ll maxvisit=argc>3?std::atoll(argv[3]):0;assert(shards>0&&shard>=0&&shard<shards);
 ll max=I::rat(3,5).h;I all=I::raw(0,max),a=I::raw(ll(W(max)*shard/shards),ll(W(max)*(shard+1)/shards));std::vector<Box>stack={{{a,all,all,all},0}};std::map<std::string,ll>count;ll visited=0;int maxdepth=0;
 while(!stack.empty()){
  Box box=stack.back();stack.pop_back();visited++;maxdepth=std::max(maxdepth,box.depth);
  try{Geo g=geom(box.x);if(wrong(g)){count["wrong"]++;continue;}supports(g);}catch(Reject e){count[e.reason]++;continue;}catch(Split){}
  if(box.depth>=100){std::cerr<<"UNRESOLVED depth "<<box.depth;for(auto x:box.x)std::cerr<<" ["<<x.l<<","<<x.h<<"]";std::cerr<<"\n";return 2;}
  int k=0;for(int i=1;i<4;i++)if(box.x[i].width()>box.x[k].width())k=i;I v=box.x[k];ll m=(v.l+v.h)/2;if(m<=v.l||m>=v.h)return 3;Box l=box,h=box;l.depth++;h.depth++;l.x[k]=I::raw(v.l,m);h.x[k]=I::raw(m,v.h);stack.push_back(l);stack.push_back(h);count["split"]++;
  if(maxvisit&&visited>=maxvisit){std::cerr<<"INCOMPLETE visited "<<visited<<" stack "<<stack.size()<<" maxdepth "<<maxdepth<<"\n";return 4;}
 }
 std::cout<<"CERTIFIED wrong contact shard "<<shard<<"/"<<shards<<" visited "<<visited<<" depth "<<maxdepth<<"\n";for(auto [k,v]:count)std::cout<<k<<" "<<v<<"\n";
}
