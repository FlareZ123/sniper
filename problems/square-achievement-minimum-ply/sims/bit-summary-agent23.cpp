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
constexpr int R=6;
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
P second(P p){
 if(p==P{1,3}||p==P{2,3}||p==P{3,3})return {2,1};
 if(p==P{2,1}||p==P{4,3})return {2,3};
 if(p==P{3,1}||p==P{3,2})return {1,2};
 return {3,2};
}
L cells(initializer_list<int> v){L r;for(int x:v)r.push_back(pt(x));return r;}
L oneOutside(P x2,P p){
 if(x2==P{2,1})return cells({7,12,19});
 if(x2==P{2,3})return cells({9,16,21});
 if(x2==P{1,2})return cells({7,2,9});
 assert((x2==P{3,2}));
 switch(id(p)){
 case 7:case 8:case 9:case 23:return cells({19,21,26});
 case 13:return cells({15,8,18,22,32});
 case 15:return cells({13,8,18,22,32});
 case 19:return cells({15,8,7,1,6});
 case 21:return cells({13,8,9,3,10});
 case 22:return cells({15,8,13});
 default:return cells({13,8,15});
 }
}
// The only message: does the outside pair have a square with either A or B?
bool bitMessage(P p,P q){P z;return fourth(p,q,{2,1},z)||fourth(p,q,{4,1},z);}
L twoOutside(bool bit){return bit?cells({13,15,8}):cells({19,26,21});}
int verify(L X,L O,const L&line){
 for(size_t i=0;i<line.size();++i){P p=line[i];assert(threats(X,O).empty());assert(legal(X,O,p));X.push_back(p);assert(threats(O,X).empty());auto C=threats(X,O);assert(!C.empty());for(P z:C)assert(inside(z));if(C.size()>=2){assert(i+1==line.size());return 2*(int)X.size()+1;}O.push_back(*C.begin());}
 assert(false);return -1;
}
bool search(L&X,L&O,int depth,L&line){if(depth<=0)return false;assert(threats(X,O).empty());for(int c=0;c<36;++c){P p=pt(c);if(!legal(X,O,p))continue;X.push_back(p);auto C=threats(X,O);if(!C.empty()&&threats(O,X).empty()){
 line.push_back(p);if(C.size()>=2){X.pop_back();return true;}O.push_back(*C.begin());bool w=search(X,O,depth-1,line);O.pop_back();if(w){X.pop_back();return true;}line.pop_back();}X.pop_back();}return false;}
int main(){
 P x1{2,2},far{22,22};int one=0,two=0,local=0,m1=0,m2=0,ml=0;
 L outs;for(int i=0;i<11;++i)for(int j=0;j<11;++j)if(!inside({i,j}))outs.push_back({i,j});outs.push_back(far);assert(outs.size()==86);
 for(int i=0;i<36;++i){P p=pt(i);if(p==x1)continue;
  for(int j=0;j<36;++j){P q=pt(j),x2=second(p);if(q==p||q==x1||q==x2)continue;L X{x1,x2},O{p,q},line;assert(search(X,O,6,line));ml=max(ml,verify(X,O,line));++local;}
  for(P q:outs){P x2=second(p);L X{x1,x2};m1=max(m1,verify(X,{p,q},oneOutside(x2,p)));++one;
   x2=second(q);if(p==x2)continue;X={x1,x2};m1=max(m1,verify(X,{q,p},oneOutside(x2,p)));++one;}
 }
 assert(one==69*86&&local==1155);
 // Diagnostic check of the analytic two-outside argument over B23.
 L big;for(int i=0;i<23;++i)for(int j=0;j<23;++j)if(!inside({i,j}))big.push_back({i,j});
 for(P p:big)for(P q:big)if(p!=q){m2=max(m2,verify({x1,second(p)},{p,q},twoOutside(bitMessage(p,q))));++two;}
 cout<<"PASS local="<<local<<" max="<<ml<<" one-outside="<<one<<" max="<<m1<<" two-outside diagnostic="<<two<<" max="<<m2<<endl;
}
