// Exact h=2 nested-parity exclusion. C++17, no external dependencies.
// Inspired by Agent35's h=1 endpoint-interior enumeration; new h=2 hull/base catalogue.
#include <algorithm>
#include <array>
#include <bitset>
#include <cassert>
#include <cstdint>
#include <functional>
#include <iostream>
#include <map>
#include <string>
#include <unordered_set>
#include <unordered_map>
#include <vector>
using namespace std;
using Vec=vector<int>;
const int N=512,OFF=256;
using Mask=bitset<N>;
Mask mask(const Vec&v){Mask m;for(int x:v){assert(-OFF<=x&&x<N-OFF);m.set(x+OFF);}return m;}
Mask shift(const Mask&m,int d){assert(abs(d)<N);Mask r=d>=0?m<<d:m>>(-d);assert(r.count()==m.count());return r;}
Vec unmask(const Mask&m){Vec v;for(int i=0;i<N;++i)if(m[i])v.push_back(i-OFF);return v;}
Mask rsum(const Vec&a){Mask m;for(size_t i=0;i<a.size();++i)for(size_t j=i+1;j<a.size();++j){int x=a[i]+a[j];assert(-OFF<=x&&x<N-OFF);m.set(x+OFF);}return m;}
Mask sum_mask(const Vec&a,const Mask&b,int d=0){Mask m;for(int x:a)m|=shift(b,x+d);return m;}
void choose_holes(int a,int b,int k,const function<void(const Vec&)>&visit){
 if(k<0||k>b-a+1)return;
 Vec holes;
 function<void(int,int)> rec=[&](int p,int left){if(!left){Vec v;size_t j=0;for(int x=a;x<=b;++x){if(j<holes.size()&&holes[j]==x){++j;continue;}v.push_back(x);}visit(v);return;}for(int x=p;x<=b-left+1;++x){holes.push_back(x);rec(x+1,left-1);holes.pop_back();}};rec(a,k);
}
vector<Vec> hulls(int v,int kmax){vector<Vec> out;assert(v>=2);for(int k=0;k<=kmax;++k)choose_holes(1,v+k-2,k,[&](const Vec&mid){Vec a{0};a.insert(a.end(),mid.begin(),mid.end());a.push_back(v+k-1);assert((int)a.size()==v);out.push_back(a);});return out;}
struct Shape{Vec small,large;int cmax,rlmin,rlmax;Mask ms,ml,mc,mrs,mrl;};
vector<Shape> shapes(int t){
 vector<Shape> out;
 for(int s=2;s<=5;++s){auto small=hulls(s,s==3?3:2);auto large=hulls(t-s,s==2?1:s==3?3:2);
  for(const auto&o:large){Mask ml=mask(o),rl=rsum(o);if((int)rl.count()>2*t-6)continue;for(const auto&e:small){Mask cross=sum_mask(e,ml);int c=cross.count()-(t-1);if(c<1||c>2)continue;
   if(s==5&&c==1)continue;
   if(c<=s-2&&(e.back()+1-s>c||o.back()+1-(t-s)>c))continue; // ordinary inverse
   if(s<=3&&o.back()+1-(t-s)>2*s-3)continue; // Lev/cap; safe for every s<=3
   Mask rs=rsum(e);out.push_back({e,o,e.back()+o.back(),o[0]+o[1],o[o.size()-2]+o.back(),mask(e),ml,cross,rs,rl});
  }}
 }
 return out;
}
struct Fiber{Vec v;Mask m;int extra;};
// Given a fixed H_b with e<=1 extra allowed, enumerate all D of size v, without any label cutoff.
vector<Fiber> fibers(const Mask&mh,int B,int e,int v,int delta){
 int L=(2-delta)/2,U=(B-delta-1)/2;assert(B-delta-1>=0);
 unordered_map<Mask,Fiber> found;
 auto addColor=[&](int x,int&extra)->bool{assert(-OFF<=x&&x<N-OFF);if(mh.test(x+OFF))return true;if(!e||(extra!=N&&extra!=x))return false;extra=x;return true;};
 for(int l=0;l<=e;++l)for(int r=0;r<=e-l;++r){int inner=v-2-l-r,holes=U-L+1-inner;if(inner<1||holes<0)continue;
  choose_holes(L,U,holes,[&](const Vec&mid){int midextra=N;for(size_t i=0;i<mid.size();++i)for(size_t j=i+1;j<mid.size();++j)if(!addColor(mid[i]+mid[j]+delta,midextra))return;
   int a=mid.front(),b=mid.back();vector<pair<Vec,int>> lows,highs;
   auto addLow=[&](Vec low){int ex=midextra;for(int x:low)for(int y:mid)if(!addColor(x+y+delta,ex))return;if(low.size()==2&&!addColor(low[0]+low[1]+delta,ex))return;lows.push_back({low,ex});};
   auto addHigh=[&](Vec high){int ex=midextra;for(int x:high)for(int y:mid)if(!addColor(x+y+delta,ex))return;if(high.size()==2&&!addColor(high[0]+high[1]+delta,ex))return;highs.push_back({high,ex});};
   if(!l){for(int x=-delta-a;x<a;++x)addLow({x});}else{for(int x=-delta-a;x<a-1;++x)for(int y=x+1;y<a;++y)addLow({x,y});}
   if(!r){for(int x=b+1;x<=B-delta-b;++x)addHigh({x});}else{for(int x=b+1;x<B-delta-b;++x)for(int y=x+1;y<=B-delta-b;++y)addHigh({x,y});}
   for(const auto&lo:lows)for(const auto&hi:highs){if(lo.second!=N&&hi.second!=N&&lo.second!=hi.second)continue;int ex=lo.second==N?hi.second:lo.second;bool ok=true;for(int x:lo.first)for(int y:hi.first)if(!addColor(x+y+delta,ex))ok=false;if(!ok)continue;
    Vec d=lo.first;d.insert(d.end(),mid.begin(),mid.end());d.insert(d.end(),hi.first.begin(),hi.first.end());assert((int)d.size()==v);Mask m=mask(d);found.emplace(m,Fiber{d,m,ex});}
  });
 }
 vector<Fiber> out;for(auto&kv:found)out.push_back(move(kv.second));return out;
}
struct Placement{Mask even,odd,ex;int nex;};
int ceil2(int n){return n>=0?(n+1)/2:n/2;}int floor2(int n){return n>=0?n/2:(n-1)/2;}
struct Counts{uint64_t shapes=0,bases=0,fibers=0,pairs=0,vs=0,placements=0,packs=0;};
void run(int t){
 Counts c;auto ss=shapes(t);c.shapes=ss.size();
 unordered_set<Mask> bases,smallCross;for(const auto&sh:ss){if((int)sh.mc.count()==t+1)bases.insert(sh.mc);else {assert((int)sh.mc.count()==t);smallCross.insert(sh.mc);}}
 // If both c=1, normalize one minimum to zero and translate the other by a>=0.
 // Their intersection has >=t-1 colors, so a<=max(first). No guessed span.
 for(const Mask&A:smallCross){int maxA=unmask(A).back();for(const Mask&B:smallCross)for(int a=0;a<=maxA;++a){Mask C=A|shift(B,a);if((int)C.count()<=t+1)bases.insert(C);}}
 c.bases=bases.size();int cap=2*t-6,vmin=(t-3)/2,vmax=(t+4)/2; // ceil((t-4)/2)=(t-3)/2
 assert(vmin>=7);size_t bi=0;
 for(const Mask&H:bases){++bi;Vec hv=unmask(H);assert(hv.front()==0);int B=hv.back();int e=t+1-(int)H.count();assert(e==0||e==1);
  vector<pair<const Shape*,int>> fits;for(const auto&sh:ss)for(int a=0;a+sh.cmax<=B;++a)if((shift(sh.mc,a)&~H).none())fits.emplace_back(&sh,a);
  if(fits.empty())continue;
  map<int,vector<Fiber>> jj,kk;for(int v=vmin;v<=vmax;++v){jj[v]=fibers(H,B,e,v,0);kk[v]=fibers(H,B,e,v,1);c.fibers+=jj[v].size()+kk[v].size();}
  unordered_set<Mask> vs;for(int j=vmin;j<=vmax;++j){int k=t-j;if(k<vmin||k>vmax)continue;for(const auto&a:jj[j])for(const auto&b:kk[k]){if(a.extra!=N&&b.extra!=N&&a.extra!=b.extra)continue;++c.pairs;Mask V=sum_mask(a.v,b.m,1);if((int)V.count()<=cap)vs.insert(V);}}
  c.vs+=vs.size();
  // Group complete self palettes before combining with any V. This is a lossless
  // quotient: a pair of groups is allowed iff some corresponding label pair is disjoint.
  if(vs.empty())continue;
  int lowV=N,highV=-N;for(const Mask&V:vs){auto vv=unmask(V);lowV=min(lowV,vv.front());highV=max(highV,vv.back());}
  struct Labels{Mask even,odd;};
  array<unordered_map<Mask,vector<Labels>>,2> groups;
  for(const auto&[sh,a]:fits)for(int phase=0;phase<2;++phase){int lo=ceil2(lowV-sh->rlmax-phase),hi=floor2(highV-sh->rlmin-phase);
   for(int u=lo;u<=hi;++u){int w=a-u;Mask pal=shift(sh->mrl,2*u+phase)|shift(sh->mrs,2*w+1-phase);if((int)pal.count()>cap)continue;
    Mask large=shift(sh->ml,u),small=shift(sh->ms,w);groups[phase][pal].push_back(phase==0?Labels{large,small}:Labels{small,large});++c.placements;}
  }
  unordered_set<Mask> unions;
  for(const auto&[P,lp]:groups[0])for(const auto&[Q,lq]:groups[1]){Mask W=P|Q;if((int)W.count()>cap||unions.count(W))continue;
   bool ok=false;for(const auto&a:lp){for(const auto&b:lq)if((a.even&b.even).none()&&(a.odd&b.odd).none()){ok=true;break;}if(ok)break;}
   if(ok)unions.insert(W);
  }
  for(const Mask&W:unions)for(const Mask&V:vs)if((int)(W|V).count()<=cap){++c.packs;cerr<<"SURVIVOR t="<<t<<" H=";for(int x:hv)cerr<<x<<",";cerr<<"\nV=";for(int x:unmask(V))cerr<<x<<",";cerr<<"\nW=";for(int x:unmask(W))cerr<<x<<",";cerr<<"\n";exit(1);}
  if(bi%20==0)cerr<<"t="<<t<<" base="<<bi<<"/"<<bases.size()<<" fits="<<fits.size()<<" V="<<vs.size()<<" groups="<<groups[0].size()<<"/"<<groups[1].size()<<" unions="<<unions.size()<<" placements-so-far="<<c.placements<<"\n";
 }
 cout<<t<<" "<<c.shapes<<" "<<c.bases<<" "<<c.fibers<<" "<<c.pairs<<" "<<c.vs<<" "<<c.placements<<" "<<c.packs<<endl;
}
int main(int argc,char**argv){int a=argc>1?stoi(argv[1]):17,b=argc>2?stoi(argv[2]):38;assert(17<=a&&a<=b&&b<=38);cout<<"t shapes bases fibers compatible-fiber-pairs V-palettes precomputed-placements survivors\n";for(int t=a;t<=b;++t)run(t);}
