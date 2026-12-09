// Independent exact signature verification of Reid's deterministic plus rule.
// C++20. Uses only 36-bit corner occupancies plus static threat masks.
#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <map>
#include <set>
#include <string>
#include <tuple>
#include <vector>
using namespace std;
using M=uint64_t;
using Pt=pair<int,int>;
constexpr int S=6,R=11;
constexpr M FULL=(1ull<<36)-1;
M bit(int i){return 1ull<<i;}
int first(M m){assert(m);return countr_zero(m);}
int pc(M m){return popcount(m);}
int cell(Pt p){return p.first*S+p.second;}
Pt point(int c){return {c/S,c%S};}
bool inside(Pt p,int n){return p.first>=0&&p.second>=0&&p.first<n&&p.second<n;}
int mc(Pt p){return max(p.first,p.second);}
M smask(Pt p){return inside(p,S)?bit(cell(p)):0;}
struct Sq{M m;vector<Pt> out;int side;};
vector<Sq> local;
vector<M> squares;
void init(){
 for(int x=0;x<R;++x)for(int y=0;y<R;++y)for(int d=1;x+d<R&&y+d<R;++d){
  Sq q{0,{},max(x+d,y+d)+1};for(Pt p:vector<Pt>{{x,y},{x+d,y},{x,y+d},{x+d,y+d}}){if(inside(p,S))q.m|=smask(p);else q.out.push_back(p);}
  if(pc(q.m)==4)squares.push_back(q.m);
  else if(pc(q.m)==2||pc(q.m)==1)local.push_back(q);
  else assert(pc(q.m)==0);
 }
 assert(squares.size()==55);
}
struct Sig{
 vector<M> bad,edges; // outside completion if bad subset of O; inside completion on an edge
 bool operator<(const Sig&b)const{return tie(bad,edges)<tie(b.bad,b.edges);}
 bool operator==(const Sig&)const=default;
 void normalize(){sort(bad.begin(),bad.end());bad.erase(unique(bad.begin(),bad.end()),bad.end());sort(edges.begin(),edges.end());edges.erase(unique(edges.begin(),edges.end()),edges.end());}
};
Sig make_sig(const vector<Pt>&o,int base){
 Sig g;
 for(auto&q:local){if(q.side>base)continue;int k=0;for(Pt p:q.out)k+=count(o.begin(),o.end(),p);
  if(pc(q.m)==2){if(k==1)g.bad.push_back(q.m);if(k==2)g.edges.push_back(q.m);}
  if(pc(q.m)==1&&k==2)g.bad.push_back(q.m);
 }
 g.normalize();return g;
}
int farmcase(Pt p,Pt q){
 auto [x,y]=p;auto [u,v]=q;
 if(x<S&&y==v&&x<u&&u-x<=y&&y-(u-x)<S)return cell({x,y-(u-x)});
 if(y<S&&x==u&&y<v&&v-y<=x&&x-(v-y)<S)return cell({x-(v-y),y});
 if(x<S&&v<S&&y-v>=1&&y-v==u-x)return cell({x,v});
 return -1;
}
int farm(Pt p,Pt q,int t){if(mc(p)<t||mc(q)<t)return -1;int h=farmcase(p,q);return h>=0?h:farmcase(q,p);}
int opening(){return cell({2,2});}
int second(Pt o){
 if(o==Pt{1,3}||o==Pt{2,3}||o==Pt{3,3})return cell({2,1});
 if(o==Pt{2,1}||o==Pt{4,3})return cell({2,3});
 if(o==Pt{3,1}||o==Pt{3,2})return cell({1,2});
 return cell({3,2});
}
struct Profile{
 M x,o;Sig read,actual;int hot;
 bool operator<(const Profile&p)const{return tie(x,o,read,actual,hot)<tie(p.x,p.o,p.read,p.actual,p.hot);}
};
Profile frompair(Pt p,Pt q,int base,int t){
 assert(p!=q&&p!=point(opening())&&q!=point(opening())&&q!=point(second(p)));
 vector<Pt> os={p,q};
 return {bit(opening())|bit(second(p)),smask(p)|smask(q),make_sig(os,base),make_sig(os,R),farm(p,q,t)};
}
M threats(M mine,M opp){M a=0;for(M sq:squares)if(pc(sq&mine)==3&&!(sq&opp))a|=sq&~mine;return a;}
struct Threat{M in;bool out;};
Threat o_threat(M x,M o,const Sig&g){M in=threats(o,x);bool out=false;
 for(M e:g.edges)if(pc(o&e)==1&&!(x&e))in|=e&~o;
 for(M m:g.bad)if((o&m)==m)out=true;
 return {in,out};
}
bool no_o(M x,M o,const Sig&g){auto t=o_threat(x,o,g);return !t.in&&!t.out;}
struct State{M x,o;vector<int> pre;};
struct Line{vector<int> cells;tuple<int,int,int> key;};
bool force_line(M x,M o,const Sig&g,int hot,const vector<int>&moves){
 for(int c:moves){if((x|o)&bit(c))return false;x|=bit(c);if(!no_o(x,o,g))return false;M t=threats(x,o);if(!t)return false;if(pc(t)>=2)return true;int f=first(t);if(f==hot)return false;o|=t;}
 return false;
}
vector<vector<int>> allperm(vector<int> a){vector<vector<int>> z;vector<int> idx(a.size());for(int i=0;i<(int)a.size();++i)idx[i]=i;do{vector<int> w;for(int i:idx)w.push_back(a[i]);z.push_back(w);}while(next_permutation(idx.begin(),idx.end()));return z;}
vector<Line> pluses(M x,M o,const Sig&g,int hot,bool all=false){vector<Line> ans;
 for(int c=0;c<36;++c)if(x&bit(c)){auto [r,v]=point(c);for(int d=1;d<=2;++d){if(r<d||v<d||r+d>=S||v+d>=S)continue;
  vector<int> todo;bool ok=true;for(Pt p:vector<Pt>{{r-d,v},{r+d,v},{r,v-d},{r,v+d}}){int i=cell(p);if(x&bit(i))continue;if(o&bit(i)){ok=false;break;}todo.push_back(i);}
  if(!ok||todo.empty())continue;
  for(auto&w:allperm(todo))if(force_line(x,o,g,hot,w)){ans.push_back({w,{(int)todo.size(),d,c}});if(!all)break;}
 }}
 stable_sort(ans.begin(),ans.end(),[](auto&a,auto&b){return a.key<b.key;});return ans;
}
vector<int> bestline(const Profile&p){vector<State> F{{p.x,p.o,{}}};for(int dep=0;dep<=3;++dep){vector<int> best;tuple<int,int,int> key{100,100,100};
 for(auto&s:F){if(!no_o(s.x,s.o,p.read))continue;auto z=pluses(s.x,s.o,p.read,p.hot);if(!z.empty()&&z.front().key<key){key=z.front().key;best=s.pre;best.insert(best.end(),z.front().cells.begin(),z.front().cells.end());}}
 if(!best.empty())return best;if(dep==3)break;
 vector<State> N;for(auto&s:F)for(int c=0;c<36;++c)if(!((s.x|s.o)&bit(c))){M x=s.x|bit(c);if(!no_o(x,s.o,p.read))continue;M t=threats(x,s.o);if(pc(t)!=1||first(t)==p.hot)continue;auto pre=s.pre;pre.push_back(c);N.push_back({x,s.o|t,pre});}F.swap(N);
 }return {};
}
struct Result{bool win;int ply;vector<int> history;};
Result play(const Profile&p,const vector<int>&line){M x=p.x,o=p.o;vector<int> h;for(int turn=3;turn<=9;++turn){M a=threats(x,o);if(a){h.push_back(first(a));return {true,2*turn-1,h};}
 auto r=o_threat(x,o,p.read);if(r.out)return {false,2*turn-1,h};int c=-1;if(r.in)c=first(r.in);else for(int z:line)if(!(x&bit(z))){c=z;break;}
 if(c<0||((x|o)&bit(c)))return {false,2*turn-1,h};h.push_back(c);x|=bit(c);
 if(!no_o(x,o,p.actual))return {false,2*turn,h};M t=threats(x,o);if(!t)return {false,2*turn-1,h};if(pc(t)>=2)return {true,2*turn+1,h};h.push_back(first(t));o|=t;
 }return {false,19,h};}
vector<Pt> allpts(int k){vector<Pt> p;for(int i=0;i<k;++i)for(int j=0;j<k;++j)p.emplace_back(i,j);return p;}
bool valid(Pt p,Pt q){return p!=q&&p!=point(opening())&&q!=point(opening())&&q!=point(second(p));}
// b<=10 finite local + abstract far, or b>=11 universal; b=11,t=-1 escape-only.
set<Profile> profiles(int b,int t,bool universal){
 set<Profile> P;auto pts=allpts(R);int base=min(b,R);
 // two local replies: exact, including the low-threshold ordered FarmKey.
 for(Pt p:pts)for(Pt q:pts)if(valid(p,q)){
  if(universal){for(int u=0;u<=R;++u)P.insert(frompair(p,q,R,u));}
  else P.insert(frompair(p,q,base,t<0?100:t));
 }
 const Pt dummy1{22,22},dummy2{22,21};
 // Neither actual/read threat nor hot from a far stone with no singleton hazard.
 for(Pt p:pts)for(int order=0;order<2;++order){Pt q=dummy1;Pt a=order?q:p,c=order?p:q;if(!valid(a,c))continue;P.insert(frompair(a,c,base,100));}
 P.insert(frompair(dummy1,dummy2,base,100));
 // Far pair with exactly one S corner; V=both outside replies visible in read board.
 // h is the unique S corner. All abstract signatures below are supersets of the actual ones.
 auto put=[&](Pt p,Pt q,int h,bool vis,bool mark){if(!valid(p,q))return;auto g=frompair(p,q,base,100);g.actual.bad.push_back(bit(h));if(vis)g.read.bad.push_back(bit(h));g.actual.normalize();g.read.normalize();g.hot=mark?h:-1;P.insert(g);};
 for(int i=0;i<S;++i)for(int j=0;j<S;++j){int h=cell({i,j});
  if(universal){for(int v=0;v<2;++v)for(int m=0;m<2;++m)if(v||m||abs(i-j)>=3)put(dummy1,dummy2,h,v,m);}
  else put(dummy1,dummy2,h,false,true); // far is >=11; t<=8 or escape-only
  // One local arm. To have a far corner, side d>=6 or a+d>=11; d<=10.
  for(int trans=0;trans<2;++trans)for(int w=0;w<R;++w){int a=trans?j:i,c=trans?i:j,d=w-c;
   if(d<6||a+d<R)continue;Pt near=trans?Pt{w,a}:Pt{a,w};assert(inside(near,R)&&!inside(near,S));
   for(int order=0;order<2;++order){Pt p=order?dummy1:near,q=order?near:dummy1;
    if(universal){for(int v=0;v<2;++v)for(int m=0;m<2;++m)if(v||m||a-c>=3)put(p,q,h,v,m);}
    else put(p,q,h,false,t<0||mc(near)>=t);
   }
  }
 }
 return P;
}
void run(int b,int t,bool universal){auto P=profiles(b,t,universal);size_t n=0;int mx=0;map<int,size_t> hist;for(auto&p:P){auto line=bestline(p);auto r=play(p,line);if(!r.win){cerr<<"FAIL base="<<b<<" t="<<t<<" universal="<<universal<<" profile="<<n<<" x="<<p.x<<" o="<<p.o<<" hot="<<p.hot<<" actual bad:";for(auto m:p.actual.bad)cerr<<" "<<m;cerr<<" read bad:";for(auto m:p.read.bad)cerr<<" "<<m;cerr<<" history:";for(auto x:r.history)cerr<<" "<<x;cerr<<"\n";abort();}mx=max(mx,r.ply);++hist[r.ply];++n;}cout<<"PASS base="<<b<<" t="<<t<<" universal="<<universal<<" profiles="<<n<<" maxply="<<mx<<" distribution";for(auto[k,v]:hist)cout<<" "<<k<<":"<<v;cout<<endl;}
void lower(){
 auto check=[](Pt p,Pt q,int b,int t,int h,int ply,vector<int> expected){auto f=frompair(p,q,min(b,R),t);if(h>=0){f.actual.bad.push_back(bit(h));f.actual.normalize();}auto line=bestline(f);auto z=play(f,line);assert(!z.win&&z.ply==ply&&z.history==expected);};
 for(int b=6;b<=7;++b)for(int t=0;t<=20;++t)check({7,0},{3,1},b,t,-1,12,{21,15,26,27,12,24,2});
 for(int b=6;b<=13;++b)check({3,11},{13,11},b,12,cell({3,1}),8,{13,19,8});
 for(int b=6;b<=12;++b)check({3,10},{12,10},b,11,cell({3,1}),8,{13,19,8});
 for(int b=6;b<=30;++b)for(int t=b-1;t<=b+1;++t)check({3,b-2},{b,1},b,t,b>=11?cell({3,1}):-1,8,{13,19,8});
 cout<<"PASS lower: 42 B6/B7 threshold diagnostics; 15 original losses; 75 unbounded-family diagnostics"<<endl;
}
int main(int argc,char**argv){init();string mode=argc>1?argv[1]:"all";if(mode=="universal"||mode=="all")run(R,0,true);if(mode=="all"||mode=="small")for(int b=8;b<=10;++b)for(int t=0;t<=b-2;++t)run(b,t,false);if(mode=="all"||mode=="escape")run(11,-1,false);if(mode=="all"||mode=="lower")lower();return 0;}
