// Exact finite h=1 nested-parity exclusion; C++17, no external dependencies.
#include <algorithm>
#include <array>
#include <bitset>
#include <cassert>
#include <cstdint>
#include <functional>
#include <iostream>
#include <map>
#include <set>
#include <string>
#include <vector>
using namespace std;
using Vec=vector<int>;
const int N=1024,OFF=512;
using Mask=bitset<N>;
Mask mask(const Vec&v){Mask m;for(int x:v){assert(-OFF<=x&&x<N-OFF);m.set(x+OFF);}return m;}
Mask shift(Mask m,int d){assert(abs(d)<N);Mask r=d>=0?m<<d:m>>(-d);assert(r.count()==m.count());return r;}
Vec rsum(const Vec&a){set<int>s;for(size_t i=0;i<a.size();++i)for(size_t j=i+1;j<a.size();++j)s.insert(a[i]+a[j]);return Vec(s.begin(),s.end());}
Vec sum(const Vec&a,const Vec&b){set<int>s;for(int x:a)for(int y:b)s.insert(x+y);return Vec(s.begin(),s.end());}
Mask sum_mask(const Vec&a,const Mask&b,int d=0){Mask m;for(int x:a)m|=shift(b,x+d);return m;}
Vec interval(int a,int b){Vec v;for(int x=a;x<=b;++x)v.push_back(x);return v;}
// Enumerate k-hole sets in [a,b].
void choose_holes(int a,int b,int k,const function<void(const Vec&)>&visit){
 if(k<0||k>b-a+1)return;
 Vec holes;
 function<void(int,int)> rec=[&](int p,int left){if(!left){Vec v;size_t j=0;for(int x=a;x<=b;++x){if(j<holes.size()&&holes[j]==x){++j;continue;}v.push_back(x);}visit(v);return;}for(int x=p;x<=b-left+1;++x){holes.push_back(x);rec(x+1,left-1);holes.pop_back();}};rec(a,k);
}
vector<Vec> hulls(int v,int kmax){vector<Vec> out;if(v==1){out.push_back({0});return out;}for(int k=0;k<=kmax;++k)choose_holes(1,v+k-2,k,[&](const Vec&mid){Vec a{0};a.insert(a.end(),mid.begin(),mid.end());a.push_back(v+k-1);assert((int)a.size()==v);out.push_back(a);});return out;}
struct Shape{Vec small,large,cross,rs,rl;Mask ms,ml,mrs,mrl;};
vector<Shape> shapes(int t){vector<Shape> out;for(int s=1;s<=4;++s){auto small=hulls(s,s==1?0:1);auto large=hulls(t-s,s==1?0:s==2?2:1);for(const auto&e:small)for(const auto&o:large){Vec cross=sum(e,o),rs=rsum(e),rl=rsum(o);if((int)cross.size()>t||(int)rl.size()>2*t-5)continue;assert((int)cross.size()>=t-1);if((int)cross.size()==t-1)assert(cross==interval(0,t-2));out.push_back({e,o,cross,rs,rl,mask(e),mask(o),mask(rs),mask(rl)});}}return out;}
struct Fiber{Vec v;Mask m;int extra;};
vector<Fiber> fibers(const Vec&H,int e,int v,int delta){
 int B=H.back();Mask mh=mask(H);int L=(2-delta)/2; // ceil((1-delta)/2): delta=0 ->1, delta=1 ->0
 int U=(B-delta-1)/2;assert(B-delta-1>=0);
 map<Vec,int> found;
 for(int l=0;l<=e;++l)for(int r=0;r<=e-l;++r){int inner=v-2-l-r,holes=U-L+1-inner;if(inner<1||holes<0)continue;choose_holes(L,U,holes,[&](const Vec&mid){int a=mid.front(),b=mid.back();vector<Vec> lows,highs;
  if(!l){for(int x=-delta-a;x<a;++x)lows.push_back({x});}else{for(int x=-delta-a;x<a-1;++x)for(int y=x+1;y<a;++y)lows.push_back({x,y});}
  if(!r){for(int x=b+1;x<=B-delta-b;++x)highs.push_back({x});}else{for(int x=b+1;x<B-delta-b;++x)for(int y=x+1;y<=B-delta-b;++y)highs.push_back({x,y});}
  for(const auto&low:lows)for(const auto&high:highs){Vec d=low;d.insert(d.end(),mid.begin(),mid.end());d.insert(d.end(),high.begin(),high.end());assert((int)d.size()==v);int extra=N;bool ok=true;for(size_t i=0;i<d.size()&&ok;++i)for(size_t j=i+1;j<d.size();++j){int x=d[i]+d[j]+delta;assert(-OFF<=x&&x<N-OFF);if(mh.test(x+OFF))continue;if(!e||(extra!=N&&extra!=x)){ok=false;break;}extra=x;}if(ok)found.emplace(d,extra);}
 });}
 vector<Fiber> out;for(auto&[d,x]:found)out.push_back({d,mask(d),x});return out;
}
struct Placement{Mask even,odd,ex;};
struct VKey{Mask m;bool operator<(const VKey&o)const{for(int i=N-1;i>=0;--i)if(m[i]!=o.m[i])return !m[i];return false;}};
int ceil2(int n){return n>=0?(n+1)/2:n/2;}int floor2(int n){return n>=0?n/2:(n-1)/2;}
struct Counts{uint64_t shapes=0,bases=0,fibers=0,pairs=0,vs=0,placements=0,packs=0;};
void run(int t){
 Counts c;auto ss=shapes(t);c.shapes=ss.size();set<Vec> bases={interval(0,t-2),interval(0,t-1)};for(const auto&sh:ss)if((int)sh.cross.size()==t)bases.insert(sh.cross);c.bases=bases.size();
 int cap=2*t-5,vmin=(t-2)/2,vmax=(t+3)/2; // ceil((t-3)/2)=(t-2)/2 integer
 assert(vmin>=7);
 for(const auto&H:bases){int e=t-H.size();assert(e==0||e==1);Mask mh=mask(H);
  vector<pair<const Shape*,int>> fits;for(const auto&sh:ss)for(int a=0;a+sh.cross.back()<=H.back();++a)if((shift(mask(sh.cross),a)&~mh).none())fits.emplace_back(&sh,a);
  if(fits.empty())continue;
  map<int,vector<Fiber>> jj,kk;for(int v=vmin;v<=vmax;++v){jj[v]=fibers(H,e,v,0);kk[v]=fibers(H,e,v,1);c.fibers+=jj[v].size()+kk[v].size();}
  set<VKey> vs;for(int j=vmin;j<=vmax;++j){int k=t-j;if(k<vmin||k>vmax)continue;for(const auto&a:jj[j])for(const auto&b:kk[k]){if(a.extra!=N&&b.extra!=N&&a.extra!=b.extra)continue;++c.pairs;Mask V=sum_mask(a.v,b.m,1);if((int)V.count()<=cap)vs.insert({V});}}
  c.vs+=vs.size();
  for(const auto&vk:vs){const Mask&V=vk.m;int vsize=V.count(),vlow=0,vhigh=0;bool seen=false;for(int i=0;i<N;++i)if(V[i]){if(!seen){vlow=i-OFF;seen=true;}vhigh=i-OFF;}assert(seen);int room=cap-vsize;vector<Placement> pp;
   for(const auto&[sh,a]:fits)for(int phase=0;phase<2;++phase){ // large on even phase=0, odd phase=1
    int lo=ceil2(vlow-sh->rl.back()-phase),hi=floor2(vhigh-sh->rl.front()-phase);
    for(int u=lo;u<=hi;++u){int w=a-u;Mask ex=(shift(sh->mrl,2*u+phase)|shift(sh->mrs,2*w+1-phase))&~V;if((int)ex.count()>room)continue;Mask large=shift(sh->ml,u),small=shift(sh->ms,w);pp.push_back(phase==0?Placement{large,small,ex}:Placement{small,large,ex});}
   }
   c.placements+=pp.size();for(size_t i=0;i<pp.size();++i)for(size_t j=i+1;j<pp.size();++j){if((pp[i].even&pp[j].even).any()||(pp[i].odd&pp[j].odd).any())continue;if((int)(pp[i].ex|pp[j].ex).count()<=room){++c.packs;cerr<<"SURVIVOR t="<<t<<"\n";exit(1);}}
  }
 }
 cout<<t<<" "<<c.shapes<<" "<<c.bases<<" "<<c.fibers<<" "<<c.pairs<<" "<<c.vs<<" "<<c.placements<<" "<<c.packs<<endl;
}
int main(int argc,char**argv){int a=argc>1?stoi(argv[1]):17,b=argc>2?stoi(argv[2]):55;assert(17<=a&&a<=b&&b<=55);cout<<"t shapes bases fibers compatible-fiber-pairs V-palettes placements survivors\n";for(int t=a;t<=b;++t)run(t);}
