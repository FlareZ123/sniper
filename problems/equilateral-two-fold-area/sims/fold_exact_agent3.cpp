// Exact rational global exclusion for equilateral triangle two-fold area.
// g++ -O3 -std=c++17 fold_exact.cpp -lgmpxx -lgmp -o fold_exact
#include <gmpxx.h>
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <optional>
#include <vector>
using namespace std;
using Q=mpq_class;
Q q(long n,long d=1){return Q(n,d);}
Q mn(const Q&a,const Q&b){return a<b?a:b;}
Q mx(const Q&a,const Q&b){return a>b?a:b;}
Q absq(const Q&a){return a<0?-a:a;}
struct I{Q l,h;I(long a=0):l(a),h(a){} I(Q a):l(a),h(a){} I(Q a,Q b):l(a),h(b){assert(a<=b);}};
I operator+(const I&a,const I&b){return {Q(a.l+b.l),Q(a.h+b.h)};}
I operator-(const I&a){return {Q(-a.h),Q(-a.l)};}
I operator-(const I&a,const I&b){return a+(-b);}
I operator*(const I&a,const I&b){Q x=a.l*b.l,y=a.l*b.h,z=a.h*b.l,w=a.h*b.h;return {mn(mn(x,y),mn(z,w)),mx(mx(x,y),mx(z,w))};}
I operator/(const I&a,const I&b){assert(b.l>0||b.h<0);return a*I(Q(1/b.h),Q(1/b.l));}
I sq(const I&a){Q l=a.l*a.l,h=a.h*a.h;return {a.l<=0&&a.h>=0?Q(0):mn(l,h),mx(l,h)};}
struct H{I a,b,c;};
struct M{I a,b,c,d,e,f;}; // affine map (a*x+b*y+c,d*x+e*y+f)
M refl(I a,I b){I D=I(3)+sq(a);return {(I(3)-sq(a))/D,I(2)*a/D,-I(2)*a*b/D,I(6)*a/D,(sq(a)-I(3))/D,I(6)*b/D};}
M compose(const M&p,const M&q){return {p.a*q.a+p.b*q.d,p.a*q.b+p.b*q.e,p.a*q.c+p.b*q.f+p.c,p.d*q.a+p.e*q.d,p.d*q.b+p.e*q.e,p.d*q.c+p.e*q.f+p.f};}
H pull(const H&f,const M&m){return {f.a*m.a+f.b*m.d,f.a*m.b+f.b*m.e,f.a*m.c+f.b*m.f+f.c};}
struct Point{Q x,y; bool operator==(const Point&b)const{return x==b.x&&y==b.y;}};
using Poly=vector<Point>;
Poly square(){return {{-5,-5},{5,-5},{5,5},{-5,5}};}
void push(Poly&p,const Point&v){if(p.empty()||!(p.back()==v))p.push_back(v);}
void clip(Poly&p,const Q&a,const Q&b,const Q&c){if(p.empty())return;Poly out;Point u=p.back();Q du=a*u.x+b*u.y+c;
 for(const Point&v:p){Q dv=a*v.x+b*v.y+c;if((du>=0)!=(dv>=0)){Q t=du/(du-dv);push(out,{Q(u.x+t*(v.x-u.x)),Q(u.y+t*(v.y-u.y))});}if(dv>=0)push(out,v);u=v;du=dv;}
 if(out.size()>1&&out.front()==out.back())out.pop_back();p=move(out);
}
void coreclip(Poly&p,const H&h){clip(p,h.a.l,h.b.l,h.c.l);if(h.a.h!=h.a.l)clip(p,h.a.h,h.b.l,h.c.l);if(h.b.h!=h.b.l){clip(p,h.a.l,h.b.h,h.c.l);if(h.a.h!=h.a.l)clip(p,h.a.h,h.b.h,h.c.l);}}
Q area(const Poly&p){Q z=0;for(size_t i=0;i<p.size();i++){const auto&a=p[i];const auto&b=p[(i+1)%p.size()];z+=a.x*b.y-a.y*b.x;}assert(z>=0);return z/2;}
struct Line{Q m,b;Q at(const Q&x)const{return m*x+b;}};
struct Segment{Line f;Q l,h;};
struct Slab{Q lo,hi;array<Line,4> end;int n;};
vector<Slab> slabs(const array<Poly,2>&p){vector<Q>x;array<vector<Segment>,2> seg;
 for(int i=0;i<2;i++)if(area(p[i])>0){for(size_t j=0;j<p[i].size();j++){Point a=p[i][j],b=p[i][(j+1)%p[i].size()];x.push_back(a.x);if(a.x!=b.x){if(a.x>b.x)swap(a,b);Q m=(b.y-a.y)/(b.x-a.x);seg[i].push_back({{m,Q(a.y-m*a.x)},a.x,b.x});}}}
 for(const auto&a:seg[0])for(const auto&b:seg[1])if(a.f.m!=b.f.m){Q t=(b.f.b-a.f.b)/(a.f.m-b.f.m);if(t>mx(a.l,b.l)&&t<mn(a.h,b.h))x.push_back(t);}
 sort(x.begin(),x.end());x.erase(unique(x.begin(),x.end()),x.end());vector<Slab>out;
 for(size_t j=1;j<x.size();j++){Q a=x[j-1],b=x[j],mid=(a+b)/2;array<array<Line,2>,2> f;bool ok[2]={};
  for(int i=0;i<2;i++){vector<Line> lines;for(const auto&e:seg[i])if(e.l<mid&&e.h>mid)lines.push_back(e.f);if(lines.empty())continue;assert(lines.size()>=2);sort(lines.begin(),lines.end(),[&](const Line&u,const Line&v){return u.at(mid)<v.at(mid);});f[i]={lines.front(),lines.back()};ok[i]=f[i][0].at(mid)<f[i][1].at(mid);}
  Slab s;s.lo=a;s.hi=b;s.n=0;
  if(ok[0]&&ok[1]){if(f[0][0].at(mid)>f[1][0].at(mid))swap(f[0],f[1]);s.end[0]=f[0][0];if(f[0][1].at(mid)>=f[1][0].at(mid)){s.n=1;s.end[1]=f[0][1].at(mid)>f[1][1].at(mid)?f[0][1]:f[1][1];}else{s.n=2;s.end[1]=f[0][1];s.end[2]=f[1][0];s.end[3]=f[1][1];}}
  else if(ok[0]||ok[1]){int i=ok[0]?0:1;s.n=1;s.end[0]=f[i][0];s.end[1]=f[i][1];}if(s.n)out.push_back(move(s));
 }return out;
}
struct Event{Q t,A,B,C;};
// integral of max(0,affine(u)-w) on the slab, multiplied by sign
void addterm(vector<Event>&ev,const Q&a,const Q&b,const Q&width,int sign){if(a==b){Q z=width*sign;ev.push_back({a,0,-z,z*a});return;}Q z=width*sign/(2*(b-a));ev.push_back({b,z,-2*z*b,z*b*b});ev.push_back({a,-z,2*z*a,-z*a*a});}
Q maxpoly(const Q&A,const Q&B,const Q&C,const Q&l,const Q&h){if(l>h)return 0;auto f=[&](const Q&x)->Q{return (A*x+B)*x+C;};Q v=mx(f(l),f(h));if(A<0){Q x=-B/(2*A);if(x>l&&x<h)v=mx(v,f(x));}return v;}
struct Overlap{Q area;vector<Event> ev;};
Overlap overlap(const array<Poly,2>&p){Overlap out;out.area=0;for(const Slab&s:slabs(p)){Q width=s.hi-s.lo;for(int i=0;i<s.n;i++){const auto&l=s.end[2*i];const auto&h=s.end[2*i+1];out.area+=width*(h.at(s.lo)+h.at(s.hi)-l.at(s.lo)-l.at(s.hi))/2;
 for(int j=0;j<s.n;j++)for(int u=0;u<2;u++)for(int v=0;v<2;v++){const auto&f=s.end[2*i+u];const auto&g=s.end[2*j+v];addterm(out.ev,Q(f.at(s.lo)+g.at(s.lo)),Q(f.at(s.hi)+g.at(s.hi)),width,u==v?1:-1);}}}
 sort(out.ev.begin(),out.ev.end(),[](const Event&a,const Event&b){return a.t>b.t;});return out;}
Q foldmin(const Overlap&o,optional<Q> excl={}){const auto&ev=o.ev;Q A=0,B=0,C=0,m=0;for(size_t j=0;j<ev.size();){Q t=ev[j].t;size_t k=j;while(k<ev.size()&&ev[k].t==t){A+=ev[k].A;B+=ev[k].B;C+=ev[k].C;k++;}if(k<ev.size()){Q l=ev[k].t,h=t;if(excl){m=mx(m,maxpoly(A,B,C,l,mn(h,-*excl)));m=mx(m,maxpoly(A,B,C,mx(l,*excl),h));}else m=mx(m,maxpoly(A,B,C,l,h));}j=k;}
 assert(A==0&&B==0&&C==0);assert(m>=0&&m<=o.area);return o.area-m/2;}
const array<H,3>tr={H{1,-1,0},H{1,1,0},H{-1,0,1}};
array<Poly,2> cores(const array<I,3>&x,int vertical,Q&Dmax){I a=x[0],b=x[1],c=x[2],D=vertical?I(1)+I(3)*sq(c):I(1)+sq(c)/I(3);Dmax=D.h;
 M inv=vertical?M{c/D,I(1)/D,0,I(1)/D,-I(3)*c/D,0}:M{I(1)/D,-c/I(3)/D,0,c/D,I(1)/D,0};M r=refl(a,b);H h={-a,1,-b};array<Poly,2>p;
 for(int i=0;i<2;i++){p[i]=square();coreclip(p[i],pull(h,inv));M m=i?compose(r,inv):inv;for(const H&t:tr)coreclip(p[i],pull(t,m));}return p;}
bool geK(const Q&z){if(z>=2)return true;Q w=2-z;return w*w<=3;}
// x <= r=2sqrt(3)-3, or x >= r, all rational exact
bool leR(const Q&x){Q w=x+3;return w<=0||w*w<=12;}
bool geR(const Q&x){Q w=x+3;return w>=0&&w*w>=12;}
struct Box{array<I,3>x;int depth;};
int main(int argc,char**argv){int vertical=argc>1?atoi(argv[1]):0;assert(vertical==0||vertical==1);const Q rad=q(1,131072);uint64_t cap=argc>2?strtoull(argv[2],0,10):10000000;
 vector<Box>st{{{I(0,q(2,25)),I(q(-2,25),q(1,25)),I(-1,1)},0}};uint64_t count=0,prune=0,local=0;int maxd=0;auto start=chrono::steady_clock::now();
 while(!st.empty()){if(count>=cap){cerr<<"INCOMPLETE cap, stack "<<st.size()<<"\n";return 2;}Box z=move(st.back());st.pop_back();count++;maxd=max(maxd,z.depth);auto&x=z.x;
  Q D;auto p=cores(x,vertical,D);bool loc=!vertical&&x[0].h<=rad&&x[1].l>=-rad&&x[1].h<=rad&&geR(x[2].l+rad)&&leR(x[2].h-rad);
  auto o=overlap(p);Q lower=foldmin(o,loc?optional<Q>(2*rad):nullopt)/D;
  if(geK(lower)){prune++;local+=loc;continue;}
  int j=0;Q width=0;const array<Q,3>scale={q(3,2),q(2),q(6,5)};for(int i=0;i<3;i++){Q w=(x[i].h-x[i].l)*scale[i];if(w>width){j=i;width=w;}}
  assert(width>0);Q m=(x[j].l+x[j].h)/2;Box z1=z,z2=z;z1.depth++;z2.depth++;z1.x[j].h=m;z2.x[j].l=m;st.push_back(move(z2));st.push_back(move(z1));
  if(count%1000==0){double sec=chrono::duration<double>(chrono::steady_clock::now()-start).count();cerr<<count<<" nodes, "<<st.size()<<" remain, depth "<<maxd<<", pruned "<<prune<<", local "<<local<<", "<<sec<<"s\n";}
 }
 assert(prune*2==count+1);double sec=chrono::duration<double>(chrono::steady_clock::now()-start).count();cout<<"PASS vertical="<<vertical<<" nodes="<<count<<" leaves="<<prune<<" local="<<local<<" maxdepth="<<maxd<<" seconds="<<sec<<"\n";
}
