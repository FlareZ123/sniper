#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <stdexcept>
#include <functional>
#include <cstdlib>
#include <unordered_map>
#include <unordered_set>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <vector>
using namespace std;
using I=int64_t;using W=__int128_t;const int M=5;using P=array<I,M>;using V=vector<P>;
I chk(W x){if(x<-(W(1)<<60)||x>=(W(1)<<60))throw runtime_error("integer overflow");return I(x);}
int dim=0;I denom=1;I oddinv=1;
P operator+(P a,P b){for(int i=0;i<M;i++)a[i]+=b[i];return a;}
P operator-(P a,P b){for(int i=0;i<M;i++)a[i]-=b[i];return a;}
P operator*(I k,P a){for(int i=0;i<M;i++)a[i]*=k;return a;}
I val(P a,P r){W z=0;for(int i=0;i<M;i++)z+=W(a[i])*r[i];return chk(z);}
int par(P a,P r){I x=val(a,r);assert(x%denom==0);return int((x/denom%2+2)%2);}
void uniq(V& v){sort(v.begin(),v.end());v.erase(unique(v.begin(),v.end()),v.end());}
V uni(const V&a,const V&b){V c;set_union(a.begin(),a.end(),b.begin(),b.end(),back_inserter(c));return c;}
bool disj(const V&a,const V&b){size_t i=0,j=0;while(i<a.size()&&j<b.size()){if(a[i]==b[j])return false;if(a[i]<b[j])i++;else j++;}return true;}
V sums(const V&a,const V&b){V v;for(auto x:a)for(auto y:b)v.push_back(x+y);uniq(v);return v;}
V self(const V&a){V v;for(int i=0;i<(int)a.size();i++)for(int j=i+1;j<(int)a.size();j++)v.push_back(a[i]+a[j]);uniq(v);return v;}
struct C{V labels,o;unsigned em;};
struct Shape{V a,b,sa,sb;unsigned em;};
long long tested=0,total0=0,total1=0,nodes=0,anchors=0,rawshapes=0;int pmax=11,qmax=15,min0=3,max0=7,min1=1,max1=5,mode0=0; bool allow28=false;
vector<V> fibers(const V&e){set<P> E;for(auto x:e)E.insert(2*x);V vs;for(int i=0;i<(int)e.size();i++)for(int j=i+1;j<(int)e.size();j++)for(int k=0;k<(int)e.size();k++)if(k!=i&&k!=j)vs.push_back(e[i]+e[j]-e[k]);uniq(vs);int n=vs.size();vector<vector<int>> adj(n);for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)if(E.count(vs[i]+vs[j]))adj[i].push_back(j);vector<V> out;V cur;auto walk=[&](auto&& rec,const vector<int>& a)->void{if(cur.size()>=(mode0?8:min0))out.push_back(cur);if(cur.size()==max0||cur.size()+a.size()<(mode0?8:min0))return;for(int k=0;k<(int)a.size();k++){int i=a[k];vector<int> b;set_intersection(a.begin()+k+1,a.end(),adj[i].begin(),adj[i].end(),back_inserter(b));cur.push_back(vs[i]);rec(rec,b);cur.pop_back();}};vector<int> all(n);iota(all.begin(),all.end(),0);walk(walk,all);return out;}
unsigned emask(const V&e,const V& colors,I scale){unsigned em=0;for(auto p:colors){bool ok=false;for(int i=0;i<(int)e.size();i++)if(p==scale*e[i]){em|=1u<<i;ok=true;break;}assert(ok);}return em;}
int modval(P a,P r,int m){I x=val(a,r);assert(x%denom==0);return int(((x/denom% m)*oddinv%m+m)%m);}
vector<C> zero(const V&e,const vector<V>&fs,P r,bool cap=true){vector<C> out;set<V> seen;
 auto emit=[&](const V&a,const V&b,unsigned em){if(!disj(a,b))return;auto o=sums(a,b);if(cap&&(int)o.size()>qmax)return;auto v=uni(a,b);if(seen.insert(v).second)out.push_back({v,o,em});};
 struct F{V a;unsigned m;};vector<F> by[9][2];
 if(!mode0)for(auto& f:fs){V a=f;for(auto&x:a)x=2*x;by[f.size()][par(f[0],r)].push_back({move(a),emask(e,self(f),2)});}
 if(!mode0)for(int n=min0;n<=max0;n++)if(10-n>=min0&&10-n<=max0)for(auto&a:by[n][0])for(auto&b:by[10-n][1])emit(a.a,b.a,a.m|b.m);
 if(allow28)for(auto& b:fs)if(b.size()==8){V bb=b;for(auto& x:bb)x=2*x;unsigned bm=emask(e,self(b),2);V diffs;for(int i=0;i<8;i++)for(int j=i+1;j<8;j++)diffs.push_back(b[i]-b[j]);uniq(diffs);for(int k=0;k<(int)e.size();k++)for(auto d:diffs){P x=2*e[k]+d,y=2*e[k]-d;if(modval(x,r,4)!=2*(1-par(b[0],r))||modval(y,r,4)!=2*(1-par(b[0],r)))continue;V aa{x,y};uniq(aa);if(aa.size()==2)emit(aa,bb,bm|(1u<<k));}}
 return out;}
vector<Shape> shapes(const V&e){vector<Shape> out;set<pair<V,V>> seen;int p=e.size();for(int k=0;k<=p-9;k++){P q=e[k];V f;for(int i=k;i<p;i++)f.push_back(e[i]-q);set<P> F(f.begin(),f.end());int n=f.size();for(int a=min1;a<=max1;a++){int b=10-a;for(int m=1;m<(1<<n);m+=2){if(__builtin_popcount((unsigned)m)!=a)continue;V A;for(int i=0;i<n;i++)if(m>>i&1)A.push_back(f[i]);V B;for(auto x:f){bool ok=true;for(auto y:A)if(!F.count(x+y)){ok=false;break;}if(ok)B.push_back(x);}if((int)B.size()<b)continue;int bn=B.size();for(int z=1;z<(1<<bn);z+=2){if(__builtin_popcount((unsigned)z)!=b)continue;V BB;for(int j=0;j<bn;j++)if(z>>j&1)BB.push_back(B[j]+q);auto AA=A;uniq(AA);uniq(BB);if(!seen.insert({AA,BB}).second)continue;auto sa=self(AA),sb=self(BB);if((int)sa.size()>qmax||(int)sb.size()>qmax)continue;for(auto& x:sa)x=4*x;for(auto& x:sb)x=4*x;out.push_back({AA,BB,sa,sb,emask(e,sums(AA,BB),1)});}}}}rawshapes+=out.size();return out;}
struct Hash{size_t operator()(const P& a)const{uint64_t h=0x9e3779b97f4a7c15ULL;for(auto x:a)h^=uint64_t(x)+0x9e3779b97f4a7c15ULL+(h<<6)+(h>>2);return h;}};
using Counts=unordered_map<P,int,Hash>;
struct Prep{Counts inter;};
vector<Prep> prepare(const vector<Shape>&sh){vector<Prep> out;for(auto&s:sh){Prep p;for(auto a:s.sa)for(auto b:s.sb){P x=b-a;bool even=true;for(auto& y:x){if(y%2)even=false;y/=2;}if(even)p.inter[x]++;}out.push_back(move(p));}return out;}
vector<C> one(const vector<Shape>&sh,const vector<Prep>&prep,const V&oa){vector<C> out;set<V> seen;for(int si=0;si<(int)sh.size();si++){auto&s=sh[si];auto&inter=prep[si].inter;Counts matches;for(auto p:oa){for(auto x:s.sa)matches[p-x]++;for(auto x:s.sb)matches[x-p]++;}int need=int(oa.size()+s.sa.size()+s.sb.size())-qmax;for(auto [h,c]:matches){auto it=inter.find(h);if(c+(it==inter.end()?0:it->second)<need)continue;V o1,o2;for(auto x:s.sa)o1.push_back(x+h);for(auto x:s.sb)o2.push_back(x-h);V o=uni(o1,o2);if((int)uni(o,oa).size()>qmax)continue;V v;for(auto x:s.a)v.push_back(8*x+h);for(auto x:s.b)v.push_back(8*x-h);uniq(v);if(v.size()!=10)continue;if(seen.insert(v).second)out.push_back({v,o,s.em});}}return out;}
// Four cliques at 26 colors have no private color, and every triple
// already has all p+q colors. Fix earliest type-0 and earliest type-1
// anchors, then complete with two further candidates. Compress colors
// outside the first anchor into small sorted integer lists.
struct Small{array<int,16> x{};int n=0;void add(int a){assert(n<16);x[n++]=a;}const int* begin()const{return x.data();}const int* end()const{return x.data()+n;}};
struct Comp{int t;const C* c;unsigned om;Small ext;};
bool subsmall(const Small&a,const Small&b){return includes(b.begin(),b.end(),a.begin(),a.end());}
void joinSmall(const Small&a,const Small&b,Small&u,Small&sing){int i=0,j=0;while(i<a.n||j<b.n){if(j==b.n||(i<a.n&&a.x[i]<b.x[j])){u.add(a.x[i]);sing.add(a.x[i++]);}else if(i==a.n||b.x[j]<a.x[i]){u.add(b.x[j]);sing.add(b.x[j++]);}else{u.add(a.x[i]);i++;j++;}}}
bool test(const V&e,P r,const vector<V>&fs,const vector<Shape>&sh,const vector<Prep>&prep,map<V,vector<C>>&cache){
 tested++;auto c0=zero(e,fs,r);total0+=c0.size();if(c0.empty())return false;unsigned full=(1u<<e.size())-1, allE=0;for(auto&a:c0)allE|=a.em;for(auto&a:sh)allE|=a.em;if(allE!=full)return false;
 sort(c0.begin(),c0.end(),[](const C&a,const C&b){return tie(a.o,a.labels)<tie(b.o,b.labels);});V previous;vector<C> c1;
 for(int i=0;i<(int)c0.size();i++){auto&a=c0[i];anchors++;if(i==0||a.o!=previous){c1=one(sh,prep,a.o);previous=a.o;}total1+=c1.size();if(c1.empty())continue;
 vector<pair<int,const C*>> c;for(int j=i+1;j<(int)c0.size();j++)if(disj(a.labels,c0[j].labels)&&(int)uni(a.o,c0[j].o).size()<=qmax)c.push_back({0,&c0[j]});int n0=c.size();if(dim==1&&e.back()[0]-e.front()[0]<=12){c.clear();n0=0;}for(auto&b:c1)c.push_back({1,&b});if(c.size()<3)continue;
 unsigned allm=0,allom=0,omfull=(1u<<a.o.size())-1;int budget=qmax-a.o.size();map<P,int> ids;vector<Comp> w;w.reserve(c.size());
 for(auto [t,b]:c){Comp z{t,b,0,{}};for(auto x:b->o){auto it=lower_bound(a.o.begin(),a.o.end(),x);if(it!=a.o.end()&&*it==x)z.om|=1u<<(it-a.o.begin());else{auto q=ids.emplace(x,ids.size());z.ext.add(q.first->second);}}sort(z.ext.x.begin(),z.ext.x.begin()+z.ext.n);assert(z.ext.n<=budget);allm|=b->em;allom|=z.om;w.push_back(z);}if(allm!=full||allom!=omfull||(int)ids.size()<budget)continue;
 auto good=[&](const Comp&x,const Comp&y){return x.t!=y.t||disj(x.c->labels,y.c->labels);};
 // Index the short outside-color sets. All completions of a triple
 // come from groups with exactly one of at most 2^budget outside sets.
 struct G{Small ext;vector<int> members;unsigned em=0,om=0;};vector<G> gs;map<vector<int>,int> gid;vector<int> which(w.size());
 for(int j=0;j<(int)w.size();j++){auto&z=w[j];vector<int> key(z.ext.begin(),z.ext.end());auto it=gid.emplace(key,gs.size());if(it.second)gs.push_back({z.ext,{},0,0});int g=it.first->second;which[j]=g;gs[g].members.push_back(j);gs[g].em|=z.c->em;gs[g].om|=z.om;}
 struct Completion{int g;vector<int> dg;};map<int,vector<Completion>> comps;
 auto options=[&](int bg)->const vector<Completion>&{auto it=comps.find(bg);if(it!=comps.end())return it->second;vector<Completion> out;
  for(int cg=0;cg<(int)gs.size();cg++){Small u,sing;joinSmall(gs[bg].ext,gs[cg].ext,u,sing);if(u.n!=budget)continue;vector<int> ds;for(int mask=0;mask<(1<<u.n);mask++){vector<int> key;for(int i=0;i<u.n;i++)if(mask>>i&1)key.push_back(u.x[i]);if(!includes(key.begin(),key.end(),sing.begin(),sing.end()))continue;auto hit=gid.find(key);if(hit!=gid.end())ds.push_back(hit->second);}if(!ds.empty())out.push_back({cg,move(ds)});}
  return comps.emplace(bg,move(out)).first->second;};
 for(int j=n0;j<(int)w.size();j++){auto&b=w[j];unsigned once=a.em|b.c->em,twice=a.em&b.c->em,missing=full^once;
  for(auto&op:options(which[j])){auto&cg=gs[op.g];if((cg.em&missing)!=missing)continue;for(int k:cg.members){if(k>=n0&&k<=j)continue;auto&cc=w[k];nodes++;if((cc.c->em&missing)!=missing||!good(b,cc))continue;
   unsigned needE=full^(twice|(once&cc.c->em)),needO=omfull^(b.om|cc.om);
   for(int dg:op.dg){auto& gg=gs[dg];if((gg.em&needE)!=needE||(gg.om&needO)!=needO)continue;for(int l:gg.members){if(l<=k||(l>=n0&&l<=j))continue;auto&dd=w[l];nodes++;if((dd.c->em&needE)!=needE||(dd.om&needO)!=needO||!good(b,dd)||!good(cc,dd))continue;
    cerr<<"FOUND r=";for(auto x:r)cerr<<x<<",";cerr<<"\nE ";for(auto x:e){cerr<<"(";for(auto y:x)cerr<<y<<",";cerr<<") ";}cerr<<"\n";
    for(auto [t,z]:vector<pair<int,const C*>>{{0,&a},{b.t,b.c},{cc.t,cc.c},{dd.t,dd.c}}){cerr<<"TYPE "<<t<<" ";for(auto x:z->labels){cerr<<"(";for(auto y:x)cerr<<y<<",";cerr<<") ";}cerr<<"\n";}cerr<<"O "<<qmax<<"\n";return true;
   }}
  }}
 }

 }return false;
}
struct Family{int d;I D;V e;bool operator<(const Family& b)const{return tie(d,D,e)<tie(b.d,b.D,b.e);}};
I det(const vector<vector<I>>&a){int n=a.size();if(!n)return 1;if(n==1)return a[0][0];W ans=0;for(int j=0;j<n;j++){vector<vector<I>> b(n-1);for(int i=1;i<n;i++)for(int k=0;k<n;k++)if(k!=j)b[i-1].push_back(a[i][k]);ans+=(j%2?-1:1)*W(a[0][j])*det(b);}return chk(ans);}
I gcdp(P a){I g=0;for(auto x:a)g=gcd(g,x);return g;}
P primitive(P a){I g=gcdp(a);if(!g)return a;for(auto x:a)if(x){if(x<0)g=-g;break;}for(auto& x:a)x/=g;return a;}
bool independent(const V&b,int d){int n=b.size();if(n>d)return false;vector<int> cols;bool yes=false;auto rec=[&](auto&&self,int start){if(yes)return;if((int)cols.size()==n){vector<vector<I>> a(n);for(int i=0;i<n;i++)for(int j:cols)a[i].push_back(b[i][j]);yes=det(a)!=0;return;}for(int i=start;i<d;i++){cols.push_back(i);self(self,i+1);cols.pop_back();}};rec(rec,0);return yes;}
Family canonical(V e,int d){V b;for(int j=int(e.size())-1;j>=1;j--){b.push_back(e[j]-e[j-1]);if(!independent(b,d))b.pop_back();if((int)b.size()==d)break;}assert((int)b.size()==d);reverse(b.begin(),b.end());vector<vector<I>> a;for(auto x:b)a.emplace_back(x.begin(),x.begin()+d);I D=det(a);assert(D);V out;for(P p:e){P x{};for(int i=0;i<d;i++){auto c=a;for(int j=0;j<d;j++)c[i][j]=p[j];x[i]=det(c);}out.push_back(x);}if(D<0){D=-D;for(auto& x:out)x=-1*x;}I g=D;for(auto x:out)g=gcd(g,gcdp(x));D/=g;for(auto& x:out)for(auto& y:x)y/=g;return {d,D,out};}
Family reflectCanon(Family f){V e;for(int i=int(f.e.size())-1;i>=0;i--)e.push_back(f.e.back()-f.e[i]);auto g=canonical(e,f.d);return g<f?g:f;}
bool feasible(const Family& f){int d=f.d;V a;for(int i=1;i<(int)f.e.size();i++)a.push_back(f.e[i]-f.e[i-1]);int n=a.size();unsigned cover=0;vector<int> active;auto walk=[&](auto&&self,int start)->void{if(cover==((1u<<n)-1))return;if((int)active.size()==d-1){P v{};for(int j=0;j<d;j++){vector<vector<I>> b;for(int i:active){vector<I> r;for(int k=0;k<d;k++)if(k!=j)r.push_back(a[i][k]);b.push_back(r);}v[j]=(j%2?-1:1)*det(b);}if(!gcdp(v))return;unsigned pos=0,neg=0;for(int i=0;i<n;i++){I z=val(a[i],v);if(z>0)pos|=1u<<i;if(z<0)neg|=1u<<i;}if(!neg)cover|=pos;if(!pos)cover|=neg;return;}for(int i=start;i<n;i++){active.push_back(i);self(self,i+1);active.pop_back();}};walk(walk,0);return cover==((1u<<n)-1);}
Family specialize(const Family& f,P a){int p=0;while(!a[p])p++;V out;for(P x:f.e){P z{};int j=0;for(int k=0;k<f.d;k++)if(k!=p)z[j++]=chk(W(a[p])*x[k]-W(a[k])*x[p]);out.push_back(z);}return canonical(out,f.d-1);}
I mod(W x,I m){I y=I(x%m);return y<0?y+m:y;}
I invmod(I a,I m){I oldr=a,r=m;W oldt=1,t=0;while(r){I q=oldr/r;I rr=oldr-q*r;oldr=r;r=rr;W tt=oldt-W(q)*t;oldt=t;t=tt;}assert(oldr==1);return mod(oldt,m);}
vector<P> parity_residues(const Family& f){I D=denom,L=allow28?4:2,Q=chk(W(D)*L);if(f.d==1)return {P{f.D}};V B(f.d);for(int i=0;i<f.d;i++)B[i][i]=1;
 if(D>1)for(auto a:f.e){P c{};I g=D;int p=-1;for(int j=0;j<f.d;j++){W z=0;for(int k=0;k<f.d;k++)z+=W(a[k])*B[j][k];c[j]=mod(z,D);I gg=gcd(D,c[j]);if(gg<g){g=gg;p=j;}}if(p<0)continue;I m=D/g,iv=invmod(c[p]/g,m);P bp=B[p];for(int j=0;j<f.d;j++)if(j!=p){I t=mod(-W(c[j]/g)*iv,m);for(int k=0;k<f.d;k++)B[j][k]=mod(W(B[j][k])+W(t)*bp[k],Q);}for(int k=0;k<f.d;k++)B[p][k]=mod(W(m)*bp[k],Q);}
 map<unsigned,P> classes;P r{};auto rec=[&](auto&&self,int k){if(k==f.d){unsigned mask=0;for(int i=0;i<(int)f.e.size();i++){I z=val(f.e[i],r);assert(z%D==0);int v=int(mod(W(z/D)*oddinv,L));mask|=unsigned(v)<<(2*i);}if(mask&0x55555555u)classes.emplace(mask,r);return;}P old=r;for(I i=0;i<L;i++){self(self,k+1);for(int j=0;j<f.d;j++)r[j]=mod(W(r[j])+B[k][j],Q);}r=old;};rec(rec,0);vector<P> out;for(auto&[m,x]:classes)out.push_back(x);return out;}
void addhyper(set<P>&hs,P a){if(!gcdp(a))return;bool pos=false,neg=false;for(auto x:a){pos|=x>0;neg|=x<0;}if(pos&&neg)hs.insert(primitive(a));}
bool coarseE(vector<unsigned> a,vector<unsigned> b,unsigned full){sort(a.begin(),a.end());a.erase(unique(a.begin(),a.end()),a.end());sort(b.begin(),b.end());b.erase(unique(b.begin(),b.end()),b.end());if(a.empty()||b.empty())return false;unsigned cover=0;for(auto x:a)cover|=x;for(auto x:b)cover|=x;if(cover!=full)return false;
 auto pairs=[](const vector<unsigned>&a,const vector<unsigned>&b){vector<pair<unsigned,unsigned>> v;for(auto x:a)for(auto y:b)v.push_back({x|y,x&y});sort(v.begin(),v.end());v.erase(unique(v.begin(),v.end()),v.end());return v;};
 auto ab=pairs(a,b),aa=pairs(a,a),bb=pairs(b,b);
 auto check=[&](const auto& u,const auto& v){for(auto [x,xx]:u)for(auto [y,yy]:v)if((xx|yy|(x&y))==full)return true;return false;};return check(ab,bb)||check(aa,bb)||check(aa,ab);}
using MaskPairs=vector<pair<unsigned,unsigned>>;
MaskPairs maskpairs(vector<unsigned> a,vector<unsigned> b){sort(a.begin(),a.end());a.erase(unique(a.begin(),a.end()),a.end());sort(b.begin(),b.end());b.erase(unique(b.begin(),b.end()),b.end());MaskPairs v;for(auto x:a)for(auto y:b)v.push_back({x|y,x&y});sort(v.begin(),v.end());v.erase(unique(v.begin(),v.end()),v.end());return v;}
void addcap(set<P>&rays,set<V>&seen,const V& e,V u){if((int)u.size()<=qmax)return;P z=u[0];for(auto& x:u)x=x-z;I g=0;for(auto x:u)g=gcd(g,gcdp(x));for(auto& x:u)for(auto& y:x)y/=g;if(!seen.insert(u).second)return;
 if(dim==2){map<P,int> counts;for(int i=0;i<(int)u.size();i++)for(int j=i+1;j<(int)u.size();j++){P d=primitive(u[i]-u[j]);if(d[0]&&d[1]&&(d[0]>0)!=(d[1]>0))counts[d]++;}for(auto [d,c]:counts){if(c<(int)u.size()-qmax)continue;P r{abs(d[1]),abs(d[0])};bool ok=true;for(int i=1;i<(int)e.size();i++)if(val(e[i]-e[i-1],r)<=0){ok=false;break;}if(!ok)continue;set<I> v;for(auto x:u){v.insert(val(x,r));if((int)v.size()>qmax)break;}if((int)v.size()<=qmax)rays.insert(d);}return;}
 set<P> best;bool first=true;for(int k=0;k+qmax<(int)u.size();k++){set<P> v;for(int i=k;i<=k+qmax;i++)for(int j=i+1;j<=k+qmax;j++)addhyper(v,u[i]-u[j]);if(first||v.size()<best.size()){best=move(v);first=false;}if(best.empty())break;}rays.insert(best.begin(),best.end());}
set<P> exceptional(const V&e,const vector<V>&fs,const vector<Shape>&sh,const vector<P>&residues){set<P> rays;V ss=sums(e,e);for(int i=0;i<(int)ss.size();i++)for(int j=i+1;j<(int)ss.size();j++)addhyper(rays,ss[i]-ss[j]);
 vector<unsigned> bm;for(auto& s:sh)bm.push_back(s.em);unsigned full=(1u<<e.size())-1;set<V> capseen;for(auto r:residues){auto c=zero(e,fs,r,true);vector<unsigned> am;for(auto& a:c)am.push_back(a.em);if(!coarseE(am,bm,full))continue;
 auto aa=maskpairs(am,am),ab=maskpairs(am,bm),bb=maskpairs(bm,bm);MaskPairs any=aa;any.insert(any.end(),ab.begin(),ab.end());any.insert(any.end(),bb.begin(),bb.end());MaskPairs with1=ab;with1.insert(with1.end(),bb.begin(),bb.end());map<tuple<unsigned,unsigned,int>,bool> memo;
 auto possible=[&](unsigned a,unsigned b,int t){auto key=make_tuple(a,b,t);auto it=memo.find(key);if(it!=memo.end())return it->second;unsigned x=a|b,xx=a&b;bool ok=false;for(auto [y,yy]:(t?any:with1))if((xx|yy|(x&y))==full){ok=true;break;}memo[key]=ok;return ok;};
 for(int i=0;i<(int)c.size();i++){auto& a=c[i];bool poss=false;for(auto b:bm)if(possible(a.em,b,1)){poss=true;break;}if(!poss)continue;if((int)a.o.size()>qmax){addcap(rays,capseen,e,a.o);continue;}
 V o=a.o,other;unsigned cover=0;bool has1=false;for(int j=i+1;j<(int)c.size();j++){auto& b=c[j];if(!disj(a.labels,b.labels)||!possible(a.em,b.em,0))continue;V u=uni(a.o,b.o);if((int)u.size()>qmax)addcap(rays,capseen,e,u);else{cover|=b.em;other=uni(other,b.o);}}
 for(auto& s:sh){if(!possible(a.em,s.em,1))continue;V shifts;for(auto p:a.o){for(auto x:s.sa)shifts.push_back(p-x);for(auto x:s.sb)shifts.push_back(x-p);}uniq(shifts);for(auto h:shifts){V b1,b2;for(auto x:s.sa)b1.push_back(x+h);for(auto x:s.sb)b2.push_back(x-h);V b=uni(b1,b2);V u=uni(a.o,b);if((int)u.size()>qmax)addcap(rays,capseen,e,u);else{has1=true;cover|=s.em;other=uni(other,b);}}}
 if(!has1||cover!=full)continue;V missing;set_difference(a.o.begin(),a.o.end(),other.begin(),other.end(),back_inserter(missing));if(!missing.empty()){for(auto b:other)addhyper(rays,missing[0]-b);}else{o=uni(o,other);for(int j=0;j<(int)o.size();j++)for(int k=j+1;k<(int)o.size();k++)addhyper(rays,o[j]-o[k]);}}
 }return rays;}
// A color is isolated if it lies in no nontrivial equality of two pair sums.
// Every cross color (both fibers >=2) and every restricted color of a
// fiber >=4 lies in a four-term equality. A color isolated in the actual
// palette therefore needs two distinct type-0 small fibers (size <=3).
// Their complementary fibers are >=7. At p=12 even one isolated color,
// and at p=13 two isolated colors, force both large fibers to be 7-APs
// with the same 11-color restricted palette, impossible by disjointness.
long long isolated_pruned=0;
bool isolated_hyperplanes(const V&e,set<P>&hs){
 int p=e.size(),all=(1<<p)-1,covered=0;map<P,vector<pair<int,int>>> pairs;
 for(int i=0;i<p;i++)for(int j=i;j<p;j++)pairs[e[i]+e[j]].push_back({i,j});
 for(auto&[z,ps]:pairs)if(ps.size()>1)for(auto [i,j]:ps)covered|=(1<<i)|(1<<j);
 int need=p==12?1:2;if(p!=12&&p!=13)return false;
 if(__builtin_popcount((unsigned)(all^covered))<need)return false;
 vector<set<P>> opts;for(int i=0;i<p;i++)if(!(covered>>i&1)){set<P> h;
   for(int j=0;j<p;j++)for(auto&[z,ps]:pairs)if(e[i]+e[j]!=z)addhyper(h,e[i]+e[j]-z);
   opts.push_back(move(h));}
 bool first=true;for(int i=0;i<(int)opts.size();i++){
   if(need==1){if(first||opts[i].size()<hs.size())hs=opts[i];first=false;}
   else for(int j=i+1;j<(int)opts.size();j++){set<P> h=opts[i];h.insert(opts[j].begin(),opts[j].end());if(first||h.size()<hs.size())hs=move(h);first=false;}}
 assert(!first);isolated_pruned++;return true;
}
bool layer=false;set<Family> children;set<Family> seen,bad;long long dims[M+1]={},hyper=0,feaschecks=0;I maxdenom=0;
bool visit(Family f);
bool child(Family f){if(!layer)return visit(f);f=reflectCanon(f);if(children.count(f)||bad.count(f))return false;if(!feasible(f)){bad.insert(f);return false;}children.insert(f);return false;}
bool visit(Family f){f=reflectCanon(f);if(seen.count(f)||bad.count(f))return false;if(!feasible(f)){bad.insert(f);return false;}seen.insert(f);for(auto x:f.e)for(auto y:x)if(abs(y)>1000000000)throw runtime_error("large palette coefficient");dims[f.d]++;maxdenom=max(maxdenom,f.D);dim=f.d;set<P> ih;if(isolated_hyperplanes(f.e,ih)){if(f.d==1)return false;hyper+=ih.size();for(P a:ih){feaschecks++;if(child(specialize(f,a)))return true;}return false;}denom=f.D&-f.D;oddinv=(f.D/denom)%4;auto fs=fibers(f.e);auto sh=shapes(f.e);auto residues=parity_residues(f);auto prep=prepare(sh);map<V,vector<C>> cache;for(auto r:residues)if(test(f.e,r,fs,sh,prep,cache)){cerr<<"FAMILY d="<<f.d<<" D="<<f.D<<" r=";for(auto x:r)cerr<<x<<",";cerr<<"\n";return true;}if(f.d==1){if(dims[1]%1000==0)cerr<<"D1 "<<dims[1]<<" tested "<<tested<<" nodes "<<nodes<<endl;return false;}if(f.d==2&&dims[2]%50==0)cerr<<"D2 "<<dims[2]<<" D1 "<<dims[1]<<" tested "<<tested<<" nodes "<<nodes<<endl;
 auto hs=exceptional(f.e,fs,sh,residues);hyper+=hs.size();if(f.d>=3)cerr<<"D"<<f.d<<" "<<dims[f.d]<<" fs "<<fs.size()<<" sh "<<sh.size()<<" hyp "<<hs.size()<<" D2 "<<dims[2]<<" D1 "<<dims[1]<<endl;
 for(P a:hs){auto g=specialize(f,a);feaschecks++;if(child(g))return true;}return false;}
int main(int argc,char**argv){if(argc<2)return 2;ifstream in(argv[1]);int d;I D;if(argc>=6){pmax=atoi(argv[4]);qmax=26-pmax;min0=pmax>=13?3:4;max0=(pmax+3)/2;min0=max(3,10-max0);allow28=max0>=8;min1=max(1,10-(qmax+3)/2);if(argc>=7)mode0=atoi(argv[6]);if(mode0==1){allow28=true;min0=8;max0=8;}else if(mode0==2){mode0=0;allow28=false;min0=3;max0=7;}if(argc>=8)min1=atoi(argv[7]);if(argc>=9)layer=atoi(argv[8]);}int count=0,mod=argc>2?atoi(argv[2]):1,shard=argc>3?atoi(argv[3]):0;while(in>>d>>D){assert(d<=M);V e(pmax);for(auto& x:e)for(int j=0;j<d;j++)in>>x[j];auto f=canonical(e,d);assert(f.D==D&&f.e==e);count++;if((count-1)%mod!=shard)continue;if(visit(f))return 1;cerr<<"ANCHOR "<<count<<" dim "<<d<<" D3 "<<dims[3]<<" D2 "<<dims[2]<<" D1 "<<dims[1]<<" bad "<<bad.size()<<" tested "<<tested<<endl;}if(layer)for(auto&f:children){cout<<f.d<<" "<<f.D;for(auto x:f.e)for(int j=0;j<f.d;j++)cout<<" "<<x[j];cout<<"\n";}cerr<<"PASS anchors "<<count<<" dims ";for(int d=M;d;d--)cerr<<dims[d]<<",";cerr<<" bad "<<bad.size()<<" hyper "<<hyper<<" checks "<<feaschecks<<" Dmax "<<maxdenom<<" tests "<<tested<<" shapes "<<rawshapes<<" c0 "<<total0<<" anchors "<<anchors<<" c1 "<<total1<<" nodes "<<nodes<<" isolated "<<isolated_pruned<<" children "<<children.size()<<endl;}
