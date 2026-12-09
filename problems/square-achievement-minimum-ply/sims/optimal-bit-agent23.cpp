// Sharp one-bit outside summary for a pure forcing square-game strategy.
// Direct triple-corner certificate; no affine solver or outside signature code.
#include <algorithm>
#include <array>
#include <cassert>
#include <iostream>
#include <set>
#include <tuple>
#include <vector>
using namespace std;
using P=pair<int,int>;
using L=vector<P>;
int R=6;
P pt(int c){return {c/R,c%R};}
int id(P p){return p.first*R+p.second;}
bool inside(P p){return p.first>=0&&p.second>=0&&p.first<R&&p.second<R;}
bool has(const L&v,P p){return find(v.begin(),v.end(),p)!=v.end();}
bool legal(const L&X,const L&O,P p){return inside(p)&&!has(X,p)&&!has(O,p);}
// A triple determines at most one square. The missing corner lies in any
// square board containing the three present corners, so no board parameter.
bool fourth(P a,P b,P c,P&z){
 int x=min({a.first,b.first,c.first}),u=max({a.first,b.first,c.first});
 int y=min({a.second,b.second,c.second}),v=max({a.second,b.second,c.second});
 if(u-x<=0||u-x!=v-y)return false;
 auto corner=[&](P p){return (p.first==x||p.first==u)&&(p.second==y||p.second==v);};
 if(!corner(a)||!corner(b)||!corner(c)||a==b||a==c||b==c)return false;
 for(P p:array<P,4>{{{x,y},{x,v},{u,y},{u,v}}})if(p!=a&&p!=b&&p!=c){z=p;return true;}
 assert(false);return false;
}
set<P> threats(const L&X,const L&O){set<P> C;for(size_t i=0;i<X.size();++i)for(size_t j=i+1;j<X.size();++j)for(size_t k=j+1;k<X.size();++k){P p;if(fourth(X[i],X[j],X[k],p)&&!has(X,p)&&!has(O,p))C.insert(p);}return C;}
P opening(){return {R==6?2:3,R==6?2:3};}
P second(P p){
 if(R==6){if(p==P{1,2}||p==P{1,3})return {3,2};if(p==P{2,3})return {2,1};if(p==P{3,2}||p==P{3,3})return {1,2};return {2,3};}
 if(inside(p)){switch(id(p)){case 8:case 10:case 11:case 31:case 32:case 39:return {2,3};case 17:case 38:return {4,3};case 18:case 22:case 25:case 36:return {3,2};}}
 return {3,4};
}
L cells(initializer_list<int> v){L r;for(int x:v)r.push_back(pt(x));return r;}
L oneOutside(P x2,P p){
 if(R==6){
  if(x2==P{3,2})return cells({19,21,26});
  if(x2==P{1,2})return cells({7,2,9});
  if(x2==P{2,1})return cells({7,12,19});
  assert((x2==P{2,3}));
  switch(id(p)){
  case 7:case 13:case 19:case 27:case 33:return cells({9,16,21});
  case 8:return cells({20,13,3,17,27});
  case 9:return cells({20,13,7,6,1});
  case 20:return cells({8,13,3,17,27});
  case 21:return cells({8,13,19,18,25});
  default:return cells({8,13,20});}
 }
 int c=id(p);
 if(x2==P{2,3})return (c==10||c==11)?cells({23,25,31}):cells({16,10,18});
 if(x2==P{4,3})return c==17?cells({30,32,38}):cells({23,17,25});
 if(x2==P{3,2})return c==22?cells({17,25,31}):cells({16,22,30});
 assert((x2==P{3,4}));
 switch(c){
 case 4:case 16:case 23:case 30:case 39:case 46:return cells({18,26,32});
 case 2:return cells({17,31,23});
 case 17:return cells({31,23,11,27,39});
 case 18:return cells({31,23,16,15,9});
 case 31:return cells({17,23,9,21,37});
 case 32:return cells({17,23,30,29,37});
 default:return cells({17,23,31});}
}
P shift(P p){int d=R-6;return {p.first+d,p.second+d};}
bool bitMessage(P p,P q){P z;return fourth(p,q,shift({1,2}),z)||fourth(p,q,shift({1,4}),z);}
L twoOutside(bool bit){L r=bit?L{{1,2},{3,2},{2,1}}:L{{1,3},{2,4},{3,3}};for(auto& p:r)p=shift(p);return r;}
int verify(L X,L O,const L&line){
 for(size_t i=0;i<line.size();++i){P p=line[i];assert(threats(X,O).empty());assert(legal(X,O,p));X.push_back(p);assert(threats(O,X).empty());auto C=threats(X,O);assert(!C.empty());for(P z:C)assert(inside(z));if(C.size()>=2){assert(i+1==line.size());return 2*(int)X.size()+1;}O.push_back(*C.begin());}
 assert(false);return -1;
}
bool search(L&X,L&O,int depth,L&line){if(depth<=0)return false;assert(threats(X,O).empty());for(int c=0;c<R*R;++c){P p=pt(c);if(!legal(X,O,p))continue;X.push_back(p);auto C=threats(X,O);if(!C.empty()&&threats(O,X).empty()){
 line.push_back(p);if(C.size()>=2){X.pop_back();return true;}O.push_back(*C.begin());bool w=search(X,O,depth-1,line);O.pop_back();if(w){X.pop_back();return true;}line.pop_back();}X.pop_back();}return false;}
int main(int argc,char**argv){
 if(argc>1)R=atoi(argv[1]);
 assert(R==6||R==7);
 P x1=opening(),far{22,22};int one=0,two=0,local=0,m1=0,m2=0,ml=0;
 L outs;for(int i=0;i<2*R-1;++i)for(int j=0;j<2*R-1;++j)if(!inside({i,j}))outs.push_back({i,j});outs.push_back(far);assert(outs.size()==(size_t)((2*R-1)*(2*R-1)-R*R+1));
 for(int i=0;i<R*R;++i){P p=pt(i);if(p==x1)continue;
  for(int j=0;j<R*R;++j){P q=pt(j),x2=second(p);if(q==p||q==x1||q==x2)continue;L X{x1,x2},O{p,q},line;assert(search(X,O,R==6?6:5,line));ml=max(ml,verify(X,O,line));++local;}
  for(P q:outs){P x2=second(p);L X{x1,x2};m1=max(m1,verify(X,{p,q},oneOutside(x2,p)));++one;
   x2=second(q);if(p==x2)continue;X={x1,x2};m1=max(m1,verify(X,{q,p},oneOutside(x2,p)));++one;}
 }
 assert(one==(2*R*R-3)*(int)outs.size()&&local==(R*R-1)*(R*R-3));
 // Diagnostic check of the analytic two-outside argument over B23.
 L big;for(int i=0;i<23;++i)for(int j=0;j<23;++j)if(!inside({i,j}))big.push_back({i,j});
 for(P p:big)for(P q:big)if(p!=q){m2=max(m2,verify({x1,second(p)},{p,q},twoOutside(bitMessage(p,q))));++two;}
 cout<<"PASS R="<<R<<" local="<<local<<" max="<<ml<<" one-outside="<<one<<" max="<<m1<<" two-outside diagnostic="<<two<<" max="<<m2<<endl;
}
