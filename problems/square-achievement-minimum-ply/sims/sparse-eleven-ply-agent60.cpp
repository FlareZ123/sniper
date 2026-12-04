#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using namespace std;
struct Pt{int x,y; bool operator==(const Pt&)const=default; bool operator<(const Pt&z)const{return x<z.x||(x==z.x&&y<z.y);} };
static constexpr Pt BAD={-1000000000,-1000000000};
struct Cells{array<Pt,128> p;int k=0; bool has(Pt z)const{for(int i=0;i<k;++i)if(p[i]==z)return true;return false;} void add(Pt z){if(!has(z)){assert(k<(int)p.size());p[k++]=z;}} void push(Pt z){assert(!has(z));assert(k<(int)p.size());p[k++]=z;} void pop(){assert(k);--k;} Pt operator[](int i)const{return p[i];} const Pt*begin()const{return p.data();}const Pt*end()const{return p.data()+k;} };
struct Edge{Pt a,b;};
struct Tactic{Cells C; array<Edge,40>E; int m=0; void add(Pt a,Pt b){if(b<a)swap(a,b);for(int i=0;i<m;++i)if(E[i].a==a&&E[i].b==b)return;assert(m<(int)E.size());E[m++]={a,b};} Cells neighbors(Pt z)const{Cells v;for(int i=0;i<m;++i){auto e=E[i];if(e.a==z)v.add(e.b);else if(e.b==z)v.add(e.a);}return v;} Cells endpoints()const{Cells v;for(int i=0;i<m;++i){v.add(E[i].a);v.add(E[i].b);}return v;} Cells forks()const{Cells v;for(Pt z:endpoints())if(neighbors(z).k>=2)v.add(z);return v;} };
struct Options{array<Edge,2>p;int k=0;};
Options rawpair(Pt a,Pt b){Options q;int dx=b.x-a.x,dy=b.y-a.y;if(dx==0&&dy!=0){q.p[q.k++]={{a.x+dy,a.y},{a.x+dy,b.y}};q.p[q.k++]={{a.x-dy,a.y},{a.x-dy,b.y}};}else if(dy==0&&dx!=0){q.p[q.k++]={{a.x,a.y+dx},{b.x,a.y+dx}};q.p[q.k++]={{a.x,a.y-dx},{b.x,a.y-dx}};}else if(dx!=0&&abs(dx)==abs(dy)){q.p[q.k++]={{a.x,b.y},{b.x,a.y}};}return q;}
class Game{
 int n; Cells X,O; vector<Pt> order; uint64_t count2=0,count3=0,count4=0,count5=0,genok=0,genfail=0;bool verbose=false;
 bool inside(Pt z)const{return 0<=z.x&&z.x<n&&0<=z.y&&z.y<n;} bool empty(Pt z)const{return inside(z)&&!X.has(z)&&!O.has(z);} static bool empty(Pt z,const Cells&x,const Cells&o){return !x.has(z)&&!o.has(z);}
 Tactic tactics(const Cells&x,const Cells&o)const{Tactic t;for(int i=0;i<x.k;++i)for(int j=i+1;j<x.k;++j){auto q=rawpair(x[i],x[j]);for(int h=0;h<q.k;++h){auto [a,b]=q.p[h];if(!inside(a)||!inside(b)||o.has(a)||o.has(b))continue;bool u=x.has(a),v=x.has(b);if(u&&v)continue;else if(u)t.C.add(b);else if(v)t.C.add(a);else t.add(a,b);}}return t;}
 static void combine(Cells &a,const Cells&b){for(Pt z:b)a.add(z);} 
 bool x5win(const Cells&x,const Cells&o){++count5;auto a=tactics(x,o);if(a.C.k)return true;auto b=tactics(o,x);if(b.C.k>=2)return false;if(b.C.k)return a.neighbors(b.C[0]).k>=2;return a.forks().k!=0;}
 Pt o4def(const Cells&x,const Cells&o){auto a=tactics(x,o),b=tactics(o,x);if(b.C.k)return b.C[0];Cells v=o;if(a.C.k>=2)return BAD;if(a.C.k==1){v.push(a.C[0]);return x5win(x,v)?BAD:a.C[0];}auto fs=a.forks();if(fs.k==0){for(Pt z:order)if(empty(z,x,o))return z;return BAD;}Cells cand=b.endpoints();for(Pt z:fs){cand.add(z);combine(cand,a.neighbors(z));}for(Pt z:cand){assert(inside(z)&&empty(z,x,o));v.push(z);bool w=x5win(x,v);v.pop();if(!w)return z;}return BAD;}
 Cells crit4(const Cells&x,const Cells&o)const{
   auto a=tactics(x,o),b=tactics(o,x);Cells out=a.endpoints();combine(out,a.C);combine(out,b.C);combine(out,b.endpoints());
   Cells old=a.endpoints();for(Pt p:x)for(Pt q:old){auto R=rawpair(p,q);for(int j=0;j<R.k;++j){if(inside(R.p[j].a)&&inside(R.p[j].b)){out.add(R.p[j].a);out.add(R.p[j].b);}}}
   for(int i=0;i<x.k;++i)for(int j=i+1;j<x.k;++j)for(int tr=0;tr<2;++tr){Pt p=x[i],q=x[j];if(tr){swap(p.x,p.y);swap(q.x,q.y);}int d=q.x-p.x;if(d==0||d%2)continue;int m=p.x+d/2,h=abs(d/2);auto add=[&](int y){Pt z=tr?Pt{y,m}:Pt{m,y};if(inside(z))out.add(z);};if(p.y==q.y){add(p.y-h);add(p.y);add(p.y+h);}else if(abs(p.y-q.y)==h){add(p.y);add(q.y);}}
   return out;
 }
 bool x4win(const Cells&x,const Cells&o){++count4;auto a=tactics(x,o),b=tactics(o,x);if(a.C.k)return true;if(b.C.k>=2)return false;Cells cand=b.C.k?b.C:crit4(x,o);Pt base=BAD;if(!b.C.k){base=o4def(x,o);if(base!=BAD)cand.add(base);}Cells u=x,v=o;int tested=0;
   for(Pt z:cand){if(!inside(z)||!empty(z,x,o))continue;++tested;auto w=a.neighbors(z);if(w.k>=2)return true;u.push(z);bool win;if(w.k==1){v.push(w[0]);win=x5win(u,v);v.pop();}else win=o4def(u,v)==BAD;u.pop();if(win)return true;}
   if(b.C.k)return false;
   // Every other legal move is quiet and preserves all fork edges and O tactical
   // options. The generic result is the baseline O4 result.
   return base==BAD && tested+x.k+o.k<n*n;
 }
 Pt o3def(const Cells&x,const Cells&o){auto a=tactics(x,o),b=tactics(o,x);if(b.C.k)return b.C[0];if(a.C.k>=2)return BAD;Cells v=o;if(a.C.k==1){v.push(a.C[0]);return x4win(x,v)?BAD:a.C[0];}
   Cells cand=b.endpoints();combine(cand,a.endpoints());combine(cand,crit4(x,o));for(Pt p:o)for(int i=-2;i<=2;++i)for(int j=-2;j<=2;++j){Pt z={p.x+i,p.y+j};if(inside(z))cand.add(z);}for(Pt z:cand)if(empty(z,x,o)){v.push(z);bool w=x4win(x,v);v.pop();if(!w)return z;}
   for(Pt z:order)if(!cand.has(z)&&empty(z,x,o)){v.push(z);bool w=x4win(x,v);v.pop();if(!w)return z;}return BAD;
 }
 bool o3generic(const Cells&x,const Cells&o){ // x and o have two stones each; prove O3 defense for all X3.
   auto b=tactics(o,x);for(Pt e:b.endpoints()){
    Cells v=o;v.push(e);auto b1=tactics(v,x);assert(b1.C.k==1);Pt f=b1.C[0];Cells u=x;u.push(f);Pt g=o4def(u,v);if(g==BAD)continue;
    Cells s; s.add(e);s.add(f);s.add(g);combine(s,tactics(x,o).endpoints());combine(s,tactics(u,v).endpoints());combine(s,tactics(u,v).C);combine(s,tactics(v,u).C);v.push(g);combine(s,crit4(u,v));
    // Outside s: X3 creates no immediate threat, cannot obstruct e/f/g;
    // X4=f creates only baseline threats; after O4=g no new fork and no change of O completion.
    bool ok=true;Cells x3=x;for(Pt z:s)if(inside(z)&&empty(z,x,o)){x3.push(z);if(o3def(x3,o)==BAD)ok=false;x3.pop();if(!ok)break;}if(ok){++genok;return true;}
   }
   ++genfail;return false;
 }
 bool o2def(const Cells&x,const Cells&o){++count3;if(o3generic(x,o))return true;Cells u=x;auto a=tactics(x,o);Cells cand=a.endpoints(); // strong threat X3 first
   for(Pt p:x)for(int i=-2;i<=2;++i)for(int j=-2;j<=2;++j){Pt z={p.x+i,p.y+j};if(inside(z))cand.add(z);}
   for(Pt z:cand)if(empty(z,x,o)){u.push(z);bool win=o3def(u,o)==BAD;u.pop();if(win)return false;}
   for(Pt z:order)if(!cand.has(z)&&empty(z,x,o)){u.push(z);bool win=o3def(u,o)==BAD;u.pop();if(win)return false;}return true;
 }
 Pt findo2(const Cells&x,const Cells&o){auto a=tactics(x,o);Cells cand=a.endpoints();for(Pt p:o)for(int i=-2;i<=2;++i)for(int j=-2;j<=2;++j){Pt z={p.x+i,p.y+j};if(inside(z))cand.add(z);}for(Pt p:x)for(int i=-1;i<=1;++i)for(int j=-1;j<=1;++j){Pt z={p.x+i,p.y+j};if(inside(z))cand.add(z);}Cells v=o;for(Pt z:cand)if(empty(z,x,o)){v.push(z);bool ok=o2def(x,v);v.pop();if(ok)return z;}for(Pt z:order)if(!cand.has(z)&&empty(z,x,o)){v.push(z);bool ok=o2def(x,v);v.pop();if(ok)return z;}return BAD;}
 bool x2attack(Pt a,Pt b,Pt &witness){++count2;Cells x,o;x.push(a);o.push(b);Cells cand;for(Pt z:order)if(z.x==a.x||z.y==a.y||abs(z.x-a.x)==abs(z.y-a.y))if(empty(z,x,o)){x.push(z);Pt d=findo2(x,o);x.pop();if(d==BAD){witness=z;return true;}if(verbose)cout<<" X2 "<<z.x<<","<<z.y<<" defense "<<d.x<<","<<d.y<<endl;}
   for(Pt z:order)if(z.x!=a.x&&z.y!=a.y&&abs(z.x-a.x)!=abs(z.y-a.y)&&empty(z,x,o)){x.push(z);Pt d=findo2(x,o);x.pop();if(d==BAD){witness=z;return true;}if(verbose)cout<<" X2 "<<z.x<<","<<z.y<<" defense "<<d.x<<","<<d.y<<endl;}return false;
 }
 Pt tr(Pt z,int s)const{if(s&1)swap(z.x,z.y);if(s&2)z.x=n-1-z.x;if(s&4)z.y=n-1-z.y;return z;} bool canon(Pt z,Pt a=BAD)const{for(int s=0;s<8;++s)if(a==BAD||tr(a,s)==a)if(tr(z,s)<z)return false;return true;}
public:
 Game(int n_,bool v):n(n_),verbose(v){for(int i=0;i<n;++i)for(int j=0;j<n;++j)order.push_back({i,j});stable_sort(order.begin(),order.end(),[&](Pt a,Pt b){return abs(2*a.x-(n-1))+abs(2*a.y-(n-1))<abs(2*b.x-(n-1))+abs(2*b.y-(n-1));});}
 void solve(Pt fixed=BAD,Pt o1=BAD){auto start=chrono::steady_clock::now();bool result=false;for(Pt a:order){if(fixed!=BAD?a!=fixed:!canon(a))continue;Cells cand;if(o1!=BAD)cand.add(o1);else{for(int d=1;d<n;++d)for(int i:{-1,1})for(int j:{-1,1}){Pt z={a.x+d*i,a.y+d*j};if(inside(z)&&canon(z,a))cand.add(z);} // diagonal O1 defenses first
    }
    bool win=true;Pt bad=BAD;auto test=[&](Pt b){Pt w=BAD;bool r=x2attack(a,b,w);cout<<" O1 "<<b.x<<","<<b.y<<" "<<(r?"XATTACK":"DEFENSE")<<" X2 "<<w.x<<","<<w.y<<" time "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;if(!r){win=false;bad=b;}};
    for(Pt b:cand){test(b);if(!win)break;}if(win&&o1==BAD)for(Pt b:order)if(b!=a&&!cand.has(b)&&canon(b,a)){test(b);if(!win)break;}
    cout<<"opening "<<a.x<<","<<a.y<<" "<<(win?"WIN":"NOT WIN")<<" defense "<<bad.x<<","<<bad.y<<" counters "<<count2<<","<<count3<<","<<count4<<","<<count5<<" generic "<<genok<<","<<genfail<<" seconds "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;if(win){result=true;break;}}
    cout<<"n="<<n<<" result="<<(result?"YES":"NO")<<" counters "<<count2<<","<<count3<<","<<count4<<","<<count5<<" generic "<<genok<<","<<genfail<<" seconds "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;
 }
};
int main(int argc,char**argv){int n=argc>1?atoi(argv[1]):9;Pt a=argc>3?Pt{atoi(argv[2]),atoi(argv[3])}:BAD,b=argc>5?Pt{atoi(argv[4]),atoi(argv[5])}:BAD;Game g(n,argc>6);g.solve(a,b);}
