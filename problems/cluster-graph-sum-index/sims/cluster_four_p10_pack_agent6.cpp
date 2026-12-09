#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <vector>
using namespace std;
using I=int64_t;using P=array<I,2>;using V=vector<P>;
P operator+(P a,P b){return {a[0]+b[0],a[1]+b[1]};}P operator-(P a,P b){return {a[0]-b[0],a[1]-b[1]};}P operator*(I k,P a){return {k*a[0],k*a[1]};}
I val(P a,P r){return a[0]*r[0]+a[1]*r[1];}
int par(P a,P r){return int((val(a,r)%2+2)%2);}
void uniq(V& v){sort(v.begin(),v.end());v.erase(unique(v.begin(),v.end()),v.end());}
V uni(const V&a,const V&b){V c;set_union(a.begin(),a.end(),b.begin(),b.end(),back_inserter(c));return c;}
bool disj(const V&a,const V&b){size_t i=0,j=0;while(i<a.size()&&j<b.size()){if(a[i]==b[j])return false;if(a[i]<b[j])i++;else j++;}return true;}
V sums(const V&a,const V&b){V v;for(auto x:a)for(auto y:b)v.push_back(x+y);uniq(v);return v;}
V self(const V&a){V v;for(int i=0;i<(int)a.size();i++)for(int j=i+1;j<(int)a.size();j++)v.push_back(a[i]+a[j]);uniq(v);return v;}
struct C{V labels,o;};
struct Shape{V a,b,sa,sb;};
long long tested=0,total0=0,total1=0,nodes=0,anchors=0,rawshapes=0;int qmax=16;
vector<V> fibers(const V&e){set<P> E;for(auto x:e)E.insert(2*x);V vs;for(int i=0;i<(int)e.size();i++)for(int j=i+1;j<(int)e.size();j++)for(int k=0;k<(int)e.size();k++)if(k!=i&&k!=j)vs.push_back(e[i]+e[j]-e[k]);uniq(vs);int n=vs.size();vector<vector<int>> adj(n);for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)if(E.count(vs[i]+vs[j]))adj[i].push_back(j);vector<V> out;V cur;auto walk=[&](auto&& rec,const vector<int>& a)->void{if(cur.size()>=4)out.push_back(cur);if(cur.size()==6||cur.size()+a.size()<4)return;for(int k=0;k<(int)a.size();k++){int i=a[k];vector<int> b;set_intersection(a.begin()+k+1,a.end(),adj[i].begin(),adj[i].end(),back_inserter(b));cur.push_back(vs[i]);rec(rec,b);cur.pop_back();}};vector<int> all(n);iota(all.begin(),all.end(),0);walk(walk,all);return out;}
vector<C> zero(const vector<V>&fs,P r){vector<C> out;set<V> seen;for(int i=0;i<(int)fs.size();i++)for(int j=i+1;j<(int)fs.size();j++){auto&a=fs[i];auto&b=fs[j];if(a.size()+b.size()!=10||par(a[0],r)==par(b[0],r))continue;assert(disj(a,b));auto o=sums(a,b);if((int)o.size()>qmax)continue;auto v=uni(a,b);if(seen.insert(v).second)out.push_back({v,o});}return out;}
vector<Shape> shapes(const V&e){vector<Shape> out;set<pair<V,V>> seen;int p=e.size();for(int k=0;k<=p-9;k++){P q=e[k];V f;for(int i=k;i<p;i++)f.push_back(e[i]-q);set<P> F(f.begin(),f.end());int n=f.size();for(int a=1;a<=5;a++){int b=10-a;for(int m=1;m<(1<<n);m+=2){if(__builtin_popcount((unsigned)m)!=a)continue;V A;for(int i=0;i<n;i++)if(m>>i&1)A.push_back(f[i]);V B;for(auto x:f){bool ok=true;for(auto y:A)if(!F.count(x+y)){ok=false;break;}if(ok)B.push_back(x);}if((int)B.size()<b)continue;int bn=B.size();for(int z=1;z<(1<<bn);z+=2){if(__builtin_popcount((unsigned)z)!=b)continue;V BB;for(int j=0;j<bn;j++)if(z>>j&1)BB.push_back(B[j]+q);auto AA=A;uniq(AA);uniq(BB);if(!seen.insert({AA,BB}).second)continue;auto sa=self(AA),sb=self(BB);for(auto& x:sa)x=2*x;for(auto& x:sb)x=2*x;out.push_back({AA,BB,sa,sb});}}}}rawshapes+=out.size();return out;}
vector<C> one(const vector<Shape>&sh,const V&oa){vector<C> out;set<V> seen;for(auto&s:sh){V shifts;for(auto p:oa){for(auto x:s.sa)shifts.push_back(p-x);for(auto x:s.sb)shifts.push_back(x-p);}uniq(shifts);for(auto h:shifts){V o;for(auto x:s.sa)o.push_back(x+h);for(auto x:s.sb)o.push_back(x-h);uniq(o);if((int)uni(o,oa).size()>qmax)continue;V v;for(auto x:s.a)v.push_back(4*x+h);for(auto x:s.b)v.push_back(4*x-h);uniq(v);if(v.size()!=10)continue;if(seen.insert(v).second)out.push_back({v,o});}}return out;}
bool test(const V&e,P r,const vector<V>&fs,const vector<Shape>&sh){tested++;auto c0=zero(fs,r);total0+=c0.size();if(c0.empty())return false;for(int i=0;i<(int)c0.size();i++){auto& a=c0[i];anchors++;auto c1=one(sh,a.o);total1+=c1.size();if(c1.empty())continue;vector<pair<int,const C*>> c;for(int j=i+1;j<(int)c0.size();j++)if(disj(a.labels,c0[j].labels)&&(int)uni(a.o,c0[j].o).size()<=qmax)c.push_back({0,&c0[j]});for(auto& b:c1)c.push_back({1,&b});vector<pair<int,const C*>> picked{{0,&a}};auto walk=[&](auto&& self,int start,V v0,V v1,V o,int n1)->bool{nodes++;if(picked.size()==4){if(!n1)return false;cerr<<"FOUND r="<<r[0]<<","<<r[1]<<"\nE ";for(auto x:e)cerr<<"("<<x[0]<<","<<x[1]<<") ";cerr<<"\n";for(auto [t,b]:picked){cerr<<"TYPE "<<t<<" ";for(auto x:b->labels)cerr<<"("<<x[0]<<","<<x[1]<<") ";cerr<<"\n";}cerr<<"O "<<o.size()<<"\n";return true;}if(c.size()-start<4-picked.size())return false;for(int j=start;j<(int)c.size();j++){auto [t,b]=c[j];if(!disj(t?v1:v0,b->labels))continue;auto oo=uni(o,b->o);if((int)oo.size()>qmax)continue;picked.push_back(c[j]);if(self(self,j+1,t?v0:uni(v0,b->labels),t?uni(v1,b->labels):v1,oo,n1+t))return true;picked.pop_back();}return false;};if(walk(walk,0,a.labels,{},a.o,0))return true;}return false;}
bool ordered(const V&e,P r){for(int i=1;i<(int)e.size();i++)if(val(e[i]-e[i-1],r)<=0)return false;return true;}
void addray(set<P>& rays,const V&e,P a){if(!a[0]||!a[1]||(a[0]>0)==(a[1]>0))return;I x=abs(a[1]),y=abs(a[0]),g=gcd(x,y);P r{x/g,y/g};if(ordered(e,r))rays.insert(r);}
set<P> exceptional(const V&e,const vector<V>&fs,const vector<Shape>&sh){set<P> rays;V vs;for(int i=0;i<(int)e.size();i++)for(int j=i+1;j<(int)e.size();j++)for(int k=0;k<(int)e.size();k++)if(k!=i&&k!=j)vs.push_back(e[i]+e[j]-e[k]);uniq(vs);
 for(int i=0;i<(int)vs.size();i++)for(int j=i;j<(int)vs.size();j++)for(auto q:e)addray(rays,e,vs[i]+vs[j]-2*q);
 V ss=sums(e,e);for(int i=0;i<(int)ss.size();i++)for(int j=i+1;j<(int)ss.size();j++)addray(rays,e,ss[i]-ss[j]);
 // Keep every potential cross color, including candidates with too-large generic palettes.
 V oa;for(int i=0;i<(int)fs.size();i++)for(int j=i+1;j<(int)fs.size();j++){auto&a=fs[i];auto&b=fs[j];if(a.size()+b.size()!=10||!disj(a,b))continue;bool parity=false;for(P r:{P{1,0},P{0,1},P{1,1}})if(par(a[0],r)!=par(b[0],r))parity=true;if(!parity)continue;for(auto x:a)for(auto y:b)oa.push_back(x+y);}uniq(oa);
 V o=oa;for(auto&s:sh){V shifts;for(auto p:oa){for(auto x:s.sa)shifts.push_back(p-x);for(auto x:s.sb)shifts.push_back(x-p);}uniq(shifts);for(auto h:shifts){for(auto x:s.sa)o.push_back(x+h);for(auto x:s.sb)o.push_back(x-h);}}uniq(o);for(int i=0;i<(int)o.size();i++)for(int j=i+1;j<(int)o.size();j++)addray(rays,e,o[i]-o[j]);return rays;}
int main(int argc,char**argv){if(argc<2)return 2;ifstream in(argv[1]);int dim;I D;set<V> scalars;int families=0;long long rays=0;while(in>>dim>>D){V e(10);for(auto& x:e){in>>x[0];if(dim==2)in>>x[1];}if(dim==1){I g=0;for(auto x:e)g=gcd(g,x[0]);for(auto& x:e)x[0]/=g;scalars.insert(e);continue;}assert(dim==2&&D==1);families++;auto fs=fibers(e);auto sh=shapes(e);for(P r: {P{1,0},P{0,1},P{1,1}})if(test(e,r,fs,sh))return 1;auto rr=exceptional(e,fs,sh);for(auto r:rr){V f;I g=0;for(auto p:e){I z=val(p,r);g=gcd(g,z);f.push_back({z,0});}assert(g>0);for(auto& z:f)z[0]/=g;scalars.insert(f);}rays+=rr.size();cerr<<"FAMILY "<<families<<" fs "<<fs.size()<<" sh "<<sh.size()<<" rays "<<rr.size()<<" scalars "<<scalars.size()<<endl;}
int done=0;for(auto&e:scalars){auto fs=fibers(e);auto sh=shapes(e);if(test(e,{1,0},fs,sh))return 1;done++;}cerr<<"PASS families "<<families<<" rays "<<rays<<" scalars "<<scalars.size()<<" tests "<<tested<<" shapes "<<rawshapes<<" c0 "<<total0<<" anchors "<<anchors<<" c1 "<<total1<<" nodes "<<nodes<<endl;}
