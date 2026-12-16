// All-size eleven-ply lower-bound certificate for the square achievement game.
// Agent 60, 2026-12-04. Compile with assertions enabled: g++ -O2 -std=c++20 lower.cpp -o lower
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <map>
#include <set>
#include <vector>
using namespace std;
using I=long long;
struct Pt{I x,y; bool operator==(const Pt&)const=default; bool operator<(const Pt&z)const{return x<z.x||(x==z.x&&y<z.y);} };
static constexpr Pt BAD={-1000000000,-1000000000};
struct Cells{array<Pt,512> p;int k=0; bool has(Pt z)const{for(int i=0;i<k;++i)if(p[i]==z)return true;return false;} void add(Pt z){if(!has(z)){assert(k<(int)p.size());p[k++]=z;}} void push(Pt z){assert(!has(z));assert(k<(int)p.size());p[k++]=z;} void pop(){assert(k);--k;} Pt operator[](int i)const{return p[i];} const Pt*begin()const{return p.data();}const Pt*end()const{return p.data()+k;} };
struct Edge{Pt a,b;};
struct Tactic{Cells C; array<Edge,40>E; int m=0; void add(Pt a,Pt b){if(b<a)swap(a,b);for(int i=0;i<m;++i)if(E[i].a==a&&E[i].b==b)return;assert(m<(int)E.size());E[m++]={a,b};} Cells neighbors(Pt z)const{Cells v;for(int i=0;i<m;++i){auto e=E[i];if(e.a==z)v.add(e.b);else if(e.b==z)v.add(e.a);}return v;} Cells endpoints()const{Cells v;for(int i=0;i<m;++i){v.add(E[i].a);v.add(E[i].b);}return v;} Cells forks()const{Cells v;for(Pt z:endpoints())if(neighbors(z).k>=2)v.add(z);return v;} };
struct Options{array<Edge,2>p;int k=0;};
Options rawpair(Pt a,Pt b){Options q;I dx=b.x-a.x,dy=b.y-a.y;if(dx==0&&dy!=0){q.p[q.k++]={{a.x+dy,a.y},{a.x+dy,b.y}};q.p[q.k++]={{a.x-dy,a.y},{a.x-dy,b.y}};}else if(dy==0&&dx!=0){q.p[q.k++]={{a.x,a.y+dx},{b.x,a.y+dx}};q.p[q.k++]={{a.x,a.y-dx},{b.x,a.y-dx}};}else if(dx!=0&&abs(dx)==abs(dy)){q.p[q.k++]={{a.x,b.y},{b.x,a.y}};}return q;}
class Game{ public:
 I n; uint64_t count4=0,count5=0,genok=0,genfail=0; int rad=2;
 bool inside(Pt z)const{return 0<=z.x&&z.x<n&&0<=z.y&&z.y<n;} static bool empty(Pt z,const Cells&x,const Cells&o){return !x.has(z)&&!o.has(z);}
 Tactic tactics(const Cells&x,const Cells&o)const{Tactic t;for(int i=0;i<x.k;++i)for(int j=i+1;j<x.k;++j){auto q=rawpair(x[i],x[j]);for(int h=0;h<q.k;++h){auto [a,b]=q.p[h];if(!inside(a)||!inside(b)||o.has(a)||o.has(b))continue;bool u=x.has(a),v=x.has(b);if(u&&v)continue;else if(u)t.C.add(b);else if(v)t.C.add(a);else t.add(a,b);}}return t;}
 static void combine(Cells &a,const Cells&b){for(Pt z:b)a.add(z);} 
 bool x5win(const Cells&x,const Cells&o){++count5;auto a=tactics(x,o);if(a.C.k)return true;auto b=tactics(o,x);if(b.C.k>=2)return false;if(b.C.k)return a.neighbors(b.C[0]).k>=2;return a.forks().k!=0;}
 Pt fallback(const Cells&x,const Cells&o)const{for(I i=-1;i<=1;++i)for(I j=-1;j<=1;++j){Pt z{o[0].x+i,o[0].y+j};if(inside(z)&&empty(z,x,o))return z;}for(I i=0;i<12&&i<n;++i)for(I j=0;j<12&&j<n;++j){Pt z{i,j};if(empty(z,x,o))return z;}return BAD;}
 Pt o4def(const Cells&x,const Cells&o){auto a=tactics(x,o),b=tactics(o,x);if(b.C.k)return b.C[0];Cells v=o;if(a.C.k>=2)return BAD;if(a.C.k==1){v.push(a.C[0]);return x5win(x,v)?BAD:a.C[0];}auto fs=a.forks();if(fs.k==0)return fallback(x,o);Cells cand=b.endpoints();for(Pt z:fs){cand.add(z);combine(cand,a.neighbors(z));}for(Pt z:cand){assert(inside(z)&&empty(z,x,o));v.push(z);bool w=x5win(x,v);v.pop();if(!w)return z;}return BAD;}
 Cells crit4(const Cells&x,const Cells&o)const{
   auto a=tactics(x,o),b=tactics(o,x);Cells out=a.endpoints();combine(out,a.C);combine(out,b.C);combine(out,b.endpoints());
   Cells old=a.endpoints();for(Pt p:x)for(Pt q:old){auto R=rawpair(p,q);for(int j=0;j<R.k;++j){if(inside(R.p[j].a)&&inside(R.p[j].b)){out.add(R.p[j].a);out.add(R.p[j].b);}}}
   for(int i=0;i<x.k;++i)for(int j=i+1;j<x.k;++j)for(int tr=0;tr<2;++tr){Pt p=x[i],q=x[j];if(tr){swap(p.x,p.y);swap(q.x,q.y);}I d=q.x-p.x;if(d==0||d%2)continue;I m=p.x+d/2,h=abs(d/2);auto add=[&](I y){Pt z=tr?Pt{y,m}:Pt{m,y};if(inside(z))out.add(z);};if(p.y==q.y){add(p.y-h);add(p.y);add(p.y+h);}else if(abs(p.y-q.y)==h){add(p.y);add(q.y);}}
   return out;
 }
 bool x4win(const Cells&x,const Cells&o){++count4;auto a=tactics(x,o),b=tactics(o,x);if(a.C.k)return true;if(b.C.k>=2)return false;Cells cand=b.C.k?b.C:crit4(x,o);Pt base=BAD;if(!b.C.k){base=o4def(x,o);if(base!=BAD)cand.add(base);}Cells u=x,v=o;int tested=0;
   for(Pt z:cand){if(!inside(z)||!empty(z,x,o))continue;++tested;auto w=a.neighbors(z);if(w.k>=2)return true;u.push(z);bool win;if(w.k==1){v.push(w[0]);win=x5win(u,v);v.pop();}else win=o4def(u,v)==BAD;u.pop();if(win)return true;}
   if(b.C.k)return false;return base==BAD && (I)(n>=1000||tested+x.k+o.k<n*n);
 }
 Pt o3def(const Cells&x,const Cells&o){auto a=tactics(x,o),b=tactics(o,x);if(b.C.k)return b.C[0];if(a.C.k>=2)return BAD;Cells v=o;if(a.C.k==1){v.push(a.C[0]);return x4win(x,v)?BAD:a.C[0];}
   Cells cand=b.endpoints();combine(cand,a.endpoints());combine(cand,crit4(x,o));for(Pt p:o)for(int i=-rad;i<=rad;++i)for(int j=-rad;j<=rad;++j){Pt z={p.x+i,p.y+j};if(inside(z))cand.add(z);}for(Pt z:cand)if(empty(z,x,o)){v.push(z);bool w=x4win(x,v);v.pop();if(!w)return z;}
   return BAD;
 }
 bool o3generic(const Cells&x,const Cells&o){auto b=tactics(o,x);for(Pt e:b.endpoints()){
    Cells v=o;v.push(e);auto b1=tactics(v,x);assert(b1.C.k==1);Pt f=b1.C[0];Cells u=x;u.push(f);Pt g=o4def(u,v);if(g==BAD)continue;
    Cells s; s.add(e);s.add(f);s.add(g);combine(s,tactics(x,o).endpoints());combine(s,tactics(u,v).endpoints());combine(s,tactics(u,v).C);combine(s,tactics(v,u).C);v.push(g);combine(s,crit4(u,v));
    bool ok=true;Cells x3=x;for(Pt z:s)if(inside(z)&&empty(z,x,o)){x3.push(z);if(o3def(x3,o)==BAD)ok=false;x3.pop();if(!ok)break;}if(ok){++genok;return true;}
   }++genfail;return false;
 }
 Game(I n_,int r=3):n(n_),rad(r){}
};
#include <numeric>
#include <sstream>
#include <string>
#include <unordered_set>
using namespace std;
// Exact affine rational expressions in integer parameters. Denominator is
// positive; every point used as a legal move must be integral.
constexpr int V=7;
array<I,V> params;
const char *names[V]={"n","a","b","d","u","v","e"};
struct L{
 array<I,V+1> c{}; I den=1;
 L(I k=0){c[V]=k;}
 static L var(int i){L a;a.c[i]=1;return a;}
 L norm()const{L r=*this;I g=r.den;for(I a:r.c)g=gcd(g,a);if(g>1){r.den/=g;for(I &a:r.c)a/=g;}return r;}
 I num()const{I r=c[V];for(int i=0;i<V;++i)r+=c[i]*params[i];return r;}
 I val()const{assert(num()%den==0);return num()/den;}
 bool integral()const{return num()%den==0;}
 bool constant()const{for(int i=0;i<V;++i)if(c[i])return false;return true;}
 string key()const{string s;for(I x:c)s+=to_string(x)+",";return s+"/"+to_string(den);}
 string expr()const{vector<string> t;for(int i=0;i<V;++i)if(c[i]){if(c[i]==1)t.push_back(names[i]);else if(c[i]==-1)t.push_back("(- "+string(names[i])+")");else t.push_back("(* "+numstr(c[i])+" "+names[i]+")");}if(c[V])t.push_back(numstr(c[V]));if(t.empty())return "0";if(t.size()==1)return t[0];string s="(+";for(auto &u:t)s+=" "+u;return s+")";}
 static string numstr(I v){return v>=0?to_string(v):"(- "+to_string(-v)+")";}
};
L operator+(L a,L b){L r;r.den=lcm(a.den,b.den);for(int i=0;i<=V;++i)r.c[i]=a.c[i]*(r.den/a.den)+b.c[i]*(r.den/b.den);return r.norm();}
L operator-(L a){for(I &x:a.c)x=-x;return a;}
L operator-(L a,L b){return a+(-b);}
L operator*(L a,I k){for(I &x:a.c)x*=k;return a.norm();}
L operator/(L a,I k){assert(k>0);a.den*=k;return a.norm();}
constexpr size_t MAX_FORM=256;
struct B{
 bool val; string s; vector<string> req;
 B(bool b):val(b),s(b?"true":"false"){}
 B(bool b,string t):val(b),s(move(t)){if(s!="true"&&s!="false"&&!s.empty())req.push_back(val?s:"(not "+s+")");}
 bool constant()const{return s=="true"||s=="false";}
};
B bn(B a){a.val=!a.val;if(a.constant())a.s=a.val?"true":"false";else if(!a.s.empty()){if(a.s.rfind("(not ",0)==0)a.s=a.s.substr(5,a.s.size()-6);else a.s="(not "+a.s+")";}return a;}
B bop(vector<B> a,bool isand){bool v=isand,compact=true;size_t len=6;vector<string> s;vector<B> terms;for(auto &x:a){v=isand?(v&&x.val):(v||x.val);if(x.constant()){if(x.val!=isand)return B(!isand);}else{compact&=!x.s.empty();len+=x.s.size()+1;if(compact&&len<=MAX_FORM)s.push_back(x.s);terms.push_back(move(x));}}
 if(terms.empty())return B(isand);if(terms.size()==1)return move(terms[0]);
 if(compact&&len<=MAX_FORM){sort(s.begin(),s.end());s.erase(unique(s.begin(),s.end()),s.end());if(s.size()==1)return B(v,s[0]);string t=isand?"(and":"(or";for(auto &u:s)t+=" "+u;return B(v,t+")");}
 B r(v);r.s.clear();if(v==isand){for(auto &x:terms)for(auto &u:x.req)r.req.push_back(move(u));sort(r.req.begin(),r.req.end());r.req.erase(unique(r.req.begin(),r.req.end()),r.req.end());}else{size_t best=SIZE_MAX;for(auto &x:terms)if(x.val==v){size_t cost=0;for(auto &u:x.req)cost+=u.size();if(cost<best){best=cost;r.req=move(x.req);}}assert(best!=SIZE_MAX);}return r;
}
B ba(vector<B> a){return bop(move(a),true);}B bo(vector<B> a){return bop(move(a),false);}B operator&&(B a,B b){return ba({move(a),move(b)});}B operator||(B a,B b){return bo({move(a),move(b)});}B operator!(B a){return bn(move(a));}
B eq(L a,L b){L c=(a-b).norm();if(c.constant())return B(c.c[V]==0);I g=0;for(I x:c.c)g=gcd(g,x);if(g>1)for(I &x:c.c)x/=g;for(I x:c.c)if(x){if(x<0)c=-c;break;}return B(c.num()==0,"(= "+c.expr()+" 0)");}
B le(L a,L b){L c=(a-b).norm();if(c.constant())return B(c.c[V]<=0);I g=0;for(I x:c.c)g=gcd(g,x);if(g>1)for(I &x:c.c)x/=g;return B(c.num()<=0,"(<= "+c.expr()+" 0)");}
B lt(L a,L b){L c=(a-b).norm();if(c.constant())return B(c.c[V]<0);I g=0;for(I x:c.c)g=gcd(g,x);if(g>1)for(I &x:c.c)x/=g;return B(c.num()<0,"(< "+c.expr()+" 0)");}
B inte(L a){if(a.den==1)return B(true);if(a.constant())return B(a.integral());return B(a.integral(),"(= (mod "+a.expr()+" "+to_string(a.den)+") 0)");}
struct P{L x,y; Pt pt()const{return {x.val(),y.val()};}bool integral()const{return x.integral()&&y.integral();}string key()const{return x.key()+":"+y.key();}};
using PS=vector<P>;
P operator+(P a,P b){return {a.x+b.x,a.y+b.y};}
B eq(P a,P b){return eq(a.x,b.x)&&eq(a.y,b.y);}
B in(P a){L n=L::var(0);return ba({inte(a.x),inte(a.y),le(0,a.x),lt(a.x,n),le(0,a.y),lt(a.y,n)});}
B has(const PS &p,P z){vector<B>b;for(auto &x:p)b.push_back(eq(x,z));return bo(move(b));}
B legal(P p,const PS&x,const PS&o){return in(p)&&!has(x,p)&&!has(o,p);}
Cells numeric(const PS&p){Cells z;for(auto &x:p)z.push(x.pt());return z;}
struct SE{P a,b;B guard;};
vector<SE> raw(P p,P q){L dx=q.x-p.x,dy=q.y-p.y;B row=eq(dx,0)&&!eq(dy,0),col=eq(dy,0)&&!eq(dx,0),diag=!eq(dx,0)&&(eq(dx,dy)||eq(dx,-dy));return {
 {{p.x+dy,p.y},{p.x+dy,q.y},row},{{p.x-dy,p.y},{p.x-dy,q.y},row},
 {{p.x,p.y+dx},{q.x,p.y+dx},col},{{p.x,p.y-dx},{q.x,p.y-dx},col},
 {{p.x,q.y},{q.x,p.y},diag}};
}
vector<SE> pairs(const PS &x){vector<SE>e;for(int i=0;i<(int)x.size();++i)for(int j=i+1;j<(int)x.size();++j){for(auto t:raw(x[i],x[j]))if(t.guard.s!="false")e.push_back(move(t));}return e;}
vector<SE> edges(const PS&x,const PS&o){auto e=pairs(x);for(auto &t:e)t.guard=ba({t.guard,legal(t.a,x,o),legal(t.b,x,o)});e.erase(remove_if(e.begin(),e.end(),[](auto &t){return t.guard.s=="false";}),e.end());return e;}
struct SC{P p;B guard;};
vector<SC> completions(const PS&x,const PS&o){vector<SC> c;for(auto &e:pairs(x)){B a=ba({e.guard,has(x,e.b),legal(e.a,x,o)}),b=ba({e.guard,has(x,e.a),legal(e.b,x,o)});if(a.s!="false")c.push_back({e.a,move(a)});if(b.s!="false")c.push_back({e.b,move(b)});}return c;}
B noc(const PS&x,const PS&o){vector<B>b;for(auto &c:completions(x,o))b.push_back(!c.guard);return ba(move(b));}
vector<SC> activec(const PS&x,const PS&o){auto c=completions(x,o);c.erase(remove_if(c.begin(),c.end(),[](auto &a){return !a.guard.val;}),c.end());return c;}
B overlap(SE a,SE b){return bo({eq(a.a,b.a)&&!eq(a.b,b.b),eq(a.a,b.b)&&!eq(a.b,b.a),eq(a.b,b.a)&&!eq(a.a,b.b),eq(a.b,b.b)&&!eq(a.a,b.a)});}
B nofork(const vector<SE>&e){vector<B>b;for(int i=0;i<(int)e.size();++i)for(int j=i+1;j<(int)e.size();++j){auto ov=overlap(e[i],e[j]);if(ov.s!="false")b.push_back(!(e[i].guard&&e[j].guard&&ov));}return ba(move(b));}
B noforkat(const vector<SE>&e,P f){vector<B>bs;vector<P>neighbor;for(auto &t:e)if(t.guard.val){if(eq(t.a,f).val)neighbor.push_back(t.b);if(eq(t.b,f).val)neighbor.push_back(t.a);}if(!neighbor.empty())for(auto &p:neighbor)assert(eq(p,neighbor[0]).val);for(auto &t:e){B a=eq(t.a,f),b=eq(t.b,f);if(!neighbor.empty()){a=a&&!eq(t.b,neighbor[0]);b=b&&!eq(t.a,neighbor[0]);}bs.push_back(!(t.guard&&(a||b)));}return ba(move(bs));}
struct Guard{
 set<string> req;
 void add(B p){assert(p.val);for(auto &q:p.req)req.insert(move(q));}
 string str(){if(req.empty())return "true";if(req.size()==1)return *req.begin();string s="(and";for(auto &q:req)s+=" "+q;return s+")";}
};
void append(PS &ps,P p){for(auto &q:ps)if(p.key()==q.key())return;ps.push_back(move(p));}
PS active_endpoints(const PS&x,const PS&o,Guard *g=nullptr){PS p;for(auto &e:edges(x,o)){if(e.guard.val){append(p,e.a);append(p,e.b);}else if(g)g->add(!e.guard);}return p;}
PS active_completions(const PS&x,const PS&o,Guard *g=nullptr){PS z;for(auto &c:completions(x,o)){if(c.guard.val)append(z,c.p);else if(g)g->add(!c.guard);}return z;}
PS crit(const PS&x,const PS&o,Guard *g=nullptr){PS z=active_endpoints(x,o,g),old=z;for(auto &a:active_endpoints(o,x,g))append(z,a);for(auto &c:active_completions(x,o,g))append(z,c);for(auto &c:active_completions(o,x,g))append(z,c);
 for(auto &p:x)for(auto &q:old)for(auto &t:raw(p,q)){if(t.guard.val){append(z,t.a);append(z,t.b);}else if(g)g->add(!t.guard);}
 for(int i=0;i<(int)x.size();++i)for(int j=i+1;j<(int)x.size();++j)for(int tr=0;tr<2;++tr){P p=x[i],q=x[j];if(tr){swap(p.x,p.y);swap(q.x,q.y);}L d=q.x-p.x,h=d/2,m=p.x+h,dy=q.y-p.y;B common=!eq(d,0)&&inte(h),same=common&&eq(dy,0),diff=common&&(eq(dy,h)||eq(dy,-h));auto add=[&](L y){append(z,tr?P{y,m}:P{m,y});};if(same.val){add(p.y-h);add(p.y);add(p.y+h);if(g)g->add(inte(h));}else if(diff.val){add(p.y);add(q.y);if(g){g->add(!same);g->add(inte(h));}}else if(g)g->add(!(same||diff));}
 return z;
}
// Numeric search proposes witnesses only. Every accepted region is justified by the symbolic predicates below.
struct Prover{
 Game &game; Guard guard;int n3=0,n4=0;
 P lift(Pt z,const PS&cand){for(auto &p:cand)if(p.integral()&&p.pt()==z)return p;return {z.x,z.y};}
 PS tactical_candidates(const PS&x,const PS&o){PS p;for(auto &q:active_endpoints(x,o))append(p,q);for(auto &q:active_endpoints(o,x))append(p,q);for(auto &q:activec(x,o))append(p,q.p);for(auto &q:activec(o,x))append(p,q.p);return p;}
 P o4choice(const PS&x,const PS&o){auto a=numeric(x),b=numeric(o);Pt d=game.o4def(a,b);if(d==BAD)return {BAD.x,BAD.y};auto cand=tactical_candidates(x,o);for(int i=-1;i<=1;++i)for(int j=-1;j<=1;++j)append(cand,{o[0].x+i,o[0].y+j});return lift(d,cand);}
 bool isbad(P p){return p.integral()&&p.pt()==BAD;}
 bool prove_x5(const PS&x,const PS&o,Guard &g){auto nc=noc(x,o);if(!nc.val)return false;g.add(nc);auto a=numeric(x),b=numeric(o);auto tx=game.tactics(a,b),to=game.tactics(b,a);if(to.C.k>=2){auto c=activec(o,x);for(int i=0;i<(int)c.size();++i)for(int j=i+1;j<(int)c.size();++j)if(!eq(c[i].p,c[j].p).val){g.add(c[i].guard);g.add(c[j].guard);g.add(!eq(c[i].p,c[j].p));return true;}assert(false);}auto e=edges(x,o);if(tx.forks().k==0){auto nf=nofork(e);assert(nf.val);g.add(nf);return true;}if(to.C.k==1&&tx.neighbors(to.C[0]).k<2){auto c=activec(o,x);assert(!c.empty());g.add(c[0].guard);g.add(noforkat(e,c[0].p));return true;}return false;}
 bool prove_o4(const PS&x,const PS&o,P d,Guard &g){if(isbad(d))return false;auto ok=legal(d,x,o);if(!ok.val)return false;g.add(ok);for(auto &c:activec(o,x))if(eq(c.p,d).val){g.add(c.guard);g.add(eq(c.p,d));return true;}PS oo=o;oo.push_back(d);return prove_x5(x,oo,g);}
 bool prove_o4_any(const PS&x,const PS&o,Guard &g){
  auto oc=activec(o,x);if(!oc.empty()){g.add(oc[0].guard);return true;}
  auto nc=noc(x,o);auto a=numeric(x),b=numeric(o);auto tx=game.tactics(a,b);
  if(nc.val&&tx.forks().k==0){g.add(nc);auto nf=nofork(edges(x,o));assert(nf.val);g.add(nf);return true;}
  return prove_o4(x,o,o4choice(x,o),g);
 }
 bool prove_o3(const PS&x,const PS&o,P d){++n3;auto ok=legal(d,x,o);if(!ok.val)return false;guard.add(ok);PS oo=o;oo.push_back(d);auto nc=noc(x,oo);if(!nc.val)return false;guard.add(nc);
  auto oc=activec(oo,x);if(!oc.empty()){
    P z=oc[0].p;guard.add(oc[0].guard);PS xx=x;xx.push_back(z);++n4;return prove_o4_any(xx,oo,guard);
  }
  guard.add(noc(oo,x));PS cand=crit(x,oo,&guard);
  auto ax=numeric(x),ao=numeric(oo);if(game.tactics(ax,ao).forks().k==0){auto nf=nofork(edges(x,oo));assert(nf.val);guard.add(nf);}else{P base=o4choice(x,oo);if(!prove_o4(x,oo,base,guard))return false;append(cand,base);}
  for(auto &z:cand){auto okz=legal(z,x,oo);if(!okz.val){guard.add(!okz);continue;}PS xx=x;xx.push_back(z);++n4;if(!prove_o4_any(xx,oo,guard))return false;}
  return true;
 }
 bool prove(const PS&x,const PS&o){auto a=numeric(x),b=numeric(o);Pt d=game.o3def(a,b);if(d==BAD)return false;PS cand=tactical_candidates(x,o);for(auto &q:crit(x,o))append(cand,q);for(auto &p:o)for(int i=-3;i<=3;++i)for(int j=-3;j<=3;++j)append(cand,{p.x+i,p.y+j});P dp=lift(d,cand);return prove_o3(x,o,dp);}
};
// Certify O2 against every X3 using a generic forced reply plus a finite
// exceptional set. Each exception is proved by the same O3 prover.
bool prove_o2_plan(Prover &p,const PS&x,const PS&o,SE edge,bool swapends){
 P e=swapends?edge.b:edge.a,f=swapends?edge.a:edge.b;
 auto &g=p.guard;g.add(edge.guard);
 PS xx=x,oo=o;xx.push_back(f);oo.push_back(e);
 P q=p.o4choice(xx,oo);if(p.isbad(q)||!p.prove_o4(xx,oo,q,g))return false;
 PS s;append(s,e);append(s,f);append(s,q);
 for(auto &z:active_endpoints(x,o,&g))append(s,z);
 for(auto &z:active_endpoints(xx,oo,&g))append(s,z);
 for(auto &z:active_completions(xx,oo,&g))append(s,z);
 for(auto &z:active_completions(oo,xx,&g))append(s,z);
 oo.push_back(q);for(auto &z:crit(xx,oo,&g))append(s,z);
 for(auto &z:s){auto l=legal(z,x,o);if(!l.val){g.add(!l);continue;}PS x3=x;x3.push_back(z);if(!p.prove(x3,o))return false;}
 return true;
}
PS o2_candidates(const PS&x,const PS&o,int rad){PS s=active_endpoints(x,o);for(auto &p:o)for(int i=-rad;i<=rad;++i)for(int j=-rad;j<=rad;++j)append(s,{p.x+i,p.y+j});for(auto &p:x)for(int i=-1;i<=1;++i)for(int j=-1;j<=1;++j)append(s,{p.x+i,p.y+j});L dx=x[1].x-x[0].x,dy=x[1].y-x[0].y;for(L d:{dx,dy})for(int i:{-1,1})for(int j:{-1,1}){append(s,{x[0].x+d*i,x[0].y+d*j});append(s,{o[0].x+d*i,o[0].y+d*j});}return s;}
int generic_main(int argc,char**argv){int mode=argc>1?atoi(argv[1]):0;while(cin>>params[0]>>params[1]>>params[2]>>params[3]>>params[4]>>params[5]>>params[6]){for(I t:params)assert(-1000000<=t&&t<=1000000);L a=L::var(1),b=L::var(2),c=L::var(3),d=L::var(4),u=L::var(5),v=L::var(6);P x1{a,b},x2{c,d},o1{a+1,b+1};if(mode==1)x2={a+c,b};if(mode==2)x2={a,b+c};PS x={x1,x2},o={o1};Game game(params[0],3);bool ok=false;string out;int n3=0,n4=0;
 for(auto &q:o2_candidates(x,o,3)){auto l=legal(q,x,o);if(!l.val)continue;PS oo=o;oo.push_back(q);auto ax=numeric(x),ao=numeric(oo);if(!game.o3generic(ax,ao))continue;
  for(auto &ed:edges(oo,x))if(ed.guard.val)for(bool sw:{false,true}){Prover p{game};p.guard.add(l);if(prove_o2_plan(p,x,oo,ed,sw)){ok=true;out=p.guard.str();n3=p.n3;n4=p.n4;break;}}if(ok)break;
 }
 if(ok)cout<<"OK "<<n4<<" "<<out.size()<<"\n"<<out<<endl;else cout<<"FAIL\n"<<endl;
  } return 0; }
int diagonal_main(int argc,char**argv){int sx=argc>1?atoi(argv[1]):1,sy=argc>2?atoi(argv[2]):1,mode=argc>3?atoi(argv[3]):0,line=argc>4?atoi(argv[4]):0;while(cin>>params[0]>>params[1]>>params[2]>>params[3]>>params[4]>>params[5]>>params[6]){for(I t:params)assert(-1000000<=t&&t<=1000000);L a=L::var(1),b=L::var(2),d=L::var(3),u=L::var(4),v=L::var(5),e=L::var(6);P x1{a,b},x2{a+d*sx,b+d*sy},o1{a+1,b+1},o2{a,b+d*sy},x3{u,v};if(sx==1&&sy==-1)o2={a+d*sx,b};if(mode==1)o2=(sx==1&&sy==-1)?P{a,b+d*sy}:P{a+d*sx,b};if(line==1)x3={a,v};if(line==2)x3={u,b};if(line==3)x3={a+d*sx,v};if(line==4)x3={u,b+d*sy};if(line==5)x3={u,b+(u-a)*(sx*sy)};PS x={x1,x2,x3},o={o1,o2};Game game(params[0],3);Prover p{game};if(p.prove(x,o)){auto s=p.guard.str();cout<<"OK "<<p.n4<<" "<<s.size()<<"\n"<<s<<endl;}else cout<<"FAIL\n"<<endl; } return 0; }
int main(int argc,char**argv){if(argc<2)return 2;string mode=argv[1];if(mode=="generic")return generic_main(argc-1,argv+1);if(mode=="diagonal")return diagonal_main(argc-1,argv+1);return 2;}
