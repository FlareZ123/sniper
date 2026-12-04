// Exact early-information theorem for the 13-ply square achievement game.
// Standalone C++20; 128-bit integer support, assertions enabled.
// Exterior signature construction reused from uniform13-agent29.cpp.
#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>
#include <map>
#include <set>
#include <cstdlib>

using namespace std;
using U=__uint128_t;using W=uint64_t;
constexpr int R=9,N=R*R,A=2*R-1;
const U all=(U(1)<<N)-1;
U bit(int a){return U(1)<<a;}int idx(U u){assert(u);return W(u)?countr_zero(W(u)):64+countr_zero(W(u>>64));}int pc(U u){return popcount(W(u))+popcount(W(u>>64));}bool single(U u){return u&&!(u&(u-1));}
W mix(W x){x^=x>>30;x*=0xbf58476d1ce4e5b9ull;x^=x>>27;x*=0x94d049bb133111ebull;return x^(x>>31);}
struct Pairs{array<array<unsigned char,2>,2> z{};int k=0;};
struct Tac{U win=0;array<U,N> next{};bool done=false;};
struct Sig{vector<U> forbid,edge;U one=0;auto operator<=>(const Sig&)const=default;void norm(){for(auto*p:{&forbid,&edge}){sort(p->begin(),p->end());p->erase(unique(p->begin(),p->end()),p->end());}}};
struct Mixed{U in=0;vector<int> out;};
struct State{Sig s;int outside=0;vector<int> next;};
struct Entry{U x=0,o=0;int sid=-1,gen=0;unsigned char r=0,ans=0;};
struct Game{
 array<Pairs,N*N> pairs{};array<int,N> order{},weight{};vector<Mixed> mixed;vector<int> out,ones,twos;vector<State> states;vector<Entry> tt;U P=all;uint64_t nodes=0,hits=0;int gen=0;bool finite=false;
 Game(int bits=20):tt(size_t(1)<<bits){
  for(int i=0;i<A;++i)for(int j=0;j<A;++j)if(i>=R||j>=R)out.push_back(i*A+j);
  for(int i=0;i<A;++i)for(int j=0;j<A;++j)for(int d=1;i+d<A&&j+d<A;++d){Mixed m;int a[]={i*A+j,(i+d)*A+j,i*A+j+d,(i+d)*A+j+d};for(int c:a){if(c/A<R&&c%A<R)m.in|=bit(c/A*R+c%A);else m.out.push_back(c);}if(m.out.empty()){for(U x=m.in;x;x&=x-1){int u=idx(x);++weight[u];for(U y=x&(x-1);y;y&=y-1){int v=idx(y);U z=m.in^bit(u)^bit(v);int z1=idx(z),z2=idx(z&(z-1));for(auto [s,t]:{pair{u,v},pair{v,u}}){auto& p=pairs[s*N+t];assert(p.k<2);p.z[p.k++]={(unsigned char)z1,(unsigned char)z2};}}}}else if(m.in){assert(m.out.size()>=2);mixed.push_back(m);}}
  iota(order.begin(),order.end(),0);stable_sort(order.begin(),order.end(),[&](int a,int b){return weight[a]>weight[b];});
  // The conservative signature transitions are the geometric abstraction of Agent66's optimal-rule proof.
  states.push_back({{},0,{}});map<Sig,int> seen;
  auto get2=[&](Sig s){auto it=seen.find(s);if(it!=seen.end())return it->second;int id=states.size();seen.emplace(s,id);states.push_back({move(s),2,{}});twos.push_back(id);return id;};
  vector<int> near,far;for(int p:out){int id=states.size();states.push_back({signature(p,-1),1,{}});ones.push_back(id);near.push_back(id);}
  for(int t=0;t<=4*R-1;++t){int id=states.size();states.push_back({{},1,{}});ones.push_back(id);far.push_back(id);}
  auto profile=[&](int t,int c){int x=c/R,y=c%R;if(t==0)return false;if(t<=R)return x==t-1;if(t<=2*R)return y==t-R-1;return x-y==t-(2*R+1)-(R-1);};
  auto nearHazard=[&](int p,int c){int a=p/A,b=p%A,x=c/R,y=c%R;if(a==x){int d=abs(b-y);return d>0&&a+d>=A;}if(b==y){int d=abs(a-x);return d>0&&b+d>=A;}return false;};
  for(size_t i=0;i<out.size();++i)for(size_t j=i+1;j<out.size();++j){int k=get2(signature(out[i],out[j]));states[near[i]].next.push_back(k);states[near[j]].next.push_back(k);}
  for(size_t i=0;i<out.size();++i){int u=near[i],p=out[i];Sig s=states[u].s;int k=get2(s);states[u].next.push_back(k);for(int j:far)states[j].next.push_back(k);for(int c=0;c<N;++c)if(nearHazard(p,c)){Sig z=s;z.one|=bit(c);k=get2(z);states[u].next.push_back(k);for(int t=0;t<(int)far.size();++t)if(profile(t,c))states[far[t]].next.push_back(k);}}
  int e=get2({});for(int t=0;t<(int)far.size();++t){states[far[t]].next.push_back(e);for(int c=0;c<N;++c)if(profile(t,c)){Sig z;z.one=bit(c);int k=get2(z);states[far[t]].next.push_back(k);}}
  states[0].next=ones;size_t transitions=0;for(int i:ones){auto&v=states[i].next;sort(v.begin(),v.end());v.erase(unique(v.begin(),v.end()),v.end());transitions+=v.size();}
  cout<<"SIGNATURES one="<<ones.size()<<" two="<<twos.size()<<" transitions="<<transitions<<endl;
 }
 Sig signature(int p,int q){Sig s;for(auto&m:mixed){int k=count(m.out.begin(),m.out.end(),p)+count(m.out.begin(),m.out.end(),q);int in=pc(m.in);if(in==2){if(k==1)s.forbid.push_back(m.in);else if(k==2)s.edge.push_back(m.in);}else if(in==1&&k==2)s.one|=m.in;}s.norm();return s;}
 Tac tactics(U x,U o){Tac t;for(U a=x;a;a&=a-1){int i=idx(a);for(U b=a&(a-1);b;b&=b-1){int j=idx(b);const auto&p=pairs[i*N+j];for(int k=0;k<p.k;++k){auto[u,v]=p.z[k];U A=bit(u),B=bit(v);if(o&(A|B))continue;if((x&A)&&(x&B))t.done=true;else if(x&A)t.win|=B;else if(x&B)t.win|=A;else {t.next[u]|=B;t.next[v]|=A;}}}}return t;}

 // A union signature rejects every O threat present in at least one of the represented types.
 vector<Sig> unions; map<Sig,int> uid;
 int intern(Sig s){s.norm();auto it=uid.find(s);if(it!=uid.end())return it->second;int i=unions.size();uid.emplace(s,i);unions.push_back(move(s));return i;}
 Sig combine(const vector<int>& ids){Sig s;for(int z:ids){const auto&t=states[z].s;s.forbid.insert(s.forbid.end(),t.forbid.begin(),t.forbid.end());s.edge.insert(s.edge.end(),t.edge.begin(),t.edge.end());s.one|=t.one;}s.norm();return s;}
 W hash(U x,U o,int sid,int r){return mix(W(x))^rotl(mix(W(x>>64)),11)^rotl(mix(W(o)),23)^rotl(mix(W(o>>64)),37)^mix(sid*8+r);}
 // Returns true if an already existing exterior/inaccessible O completion invalidates any nonwinning X move.
 bool danger(const Sig&s,U x,U o,Tac&to,U&co){if(to.done)return true;for(U e:s.edge)if((e&o)==e)return true;if(s.one&o)return true;for(U e:s.forbid)if((e&o)==e)return true;co=to.win;for(U e:s.edge)if(single(e&o)&&!(e&x))co|=e&~o;return co&&!single(co);}
 bool pure(U x,U o,int r,int uid0){++nodes;const auto&s=unions[uid0];auto tx=tactics(x,o),to=tactics(o,x);if(to.done)return false;for(U e:s.edge)if((e&o)==e)return false;if(r<=0)return false;if(tx.win&P)return true;if(r==1)return false;U co=0;if(danger(s,x,o,to,co))return false;
 W h=hash(x,o,uid0,r)&(tt.size()-1);auto&e=tt[h];if(e.gen==gen&&e.x==x&&e.o==o&&e.sid==uid0&&e.r==r){++hits;return e.ans;}
 auto finish=[&](bool v){tt[h]={x,o,uid0,gen,(unsigned char)r,(unsigned char)v};return v;};U legal=P&~(x|o);if(co)legal&=co;
 for(int c:order)if(legal&bit(c)){U t=tx.next[c]|tx.win;if(!(t&~P)&&t&&!single(t))return finish(true);}if(r==2)return finish(false);
 for(int c:order)if(legal&bit(c)){U t=tx.next[c]|tx.win;if(!(t&~P)&&single(t)&&pure(x|bit(c),o|t,r-1,uid0))return finish(true);}return finish(false);
 }
 bool maybeQuiet(U x,U o,int r,const vector<int>&types){int cur=intern(combine(types));if(pure(x,o,r,cur))return true;if(r<=2||pc(x)!=2)return false;auto tx=tactics(x,o),to=tactics(o,x);U co=0;if(danger(unions[cur],x,o,to,co))return false;U legal=P&~(x|o);if(co)legal&=co;
 vector<int> nxt;for(int z:types)nxt.insert(nxt.end(),states[z].next.begin(),states[z].next.end());sort(nxt.begin(),nxt.end());nxt.erase(unique(nxt.begin(),nxt.end()),nxt.end());int nu=intern(combine(nxt));
 for(int c:order)if((legal&bit(c))&&!(tx.next[c]|tx.win)){U xx=x|bit(c);bool yes=true;auto nx=tactics(xx,o);for(int pass=0;pass<3&&yes;++pass)for(int d:order)if(!((xx|o)&bit(d))){int p=to.next[d]?0:nx.next[d]?1:2;if(p==pass&&!pure(xx,o|bit(d),r-1,cur)){yes=false;break;}}if(yes&&!nxt.empty()&&!pure(xx,o,r-1,nu))yes=false;if(yes)return true;}return false;
 }

 // Explicit both-hidden line, followed until a fork or the opponent deviates.
 struct Step{U x,o;int c;U t;};using Line=vector<Step>;
 Line makeLine(int c,const array<int,3>&moves,const array<U,3>&targets){U x=bit(40)|bit(c),o=0;Line L;for(int i=0;i<3;i++){int d=moves[i];auto tx=tactics(x,o);assert((P&bit(d))&&!((x|o)&bit(d))&&!tx.win);U t=tx.next[d];assert(t==targets[i]&&t&&!(t&~P));L.push_back({x,o,d,t});x|=bit(d);if(i<2){assert(single(t));o|=t;}else assert(!single(t));}return L;}
 bool safe(const Line&L,const Sig&s){for(const auto&a:L){auto to=tactics(a.o,a.x);U co=0;if(danger(s,a.x,a.o,to,co))return false;if(co&&co!=bit(a.c))return false;}return true;}
 void lower(){P=all;++gen;nodes=hits=0;int id=intern({});array<vector<int>,3>support;for(int c=0;c<N;c++)if(c!=40){int n=0;for(int k=0;k<3;k++){bool ok=true;for(int b=0;b<N;b++)if(b!=40&&b!=c&&(k==0?b/R==4:k==1?b%R==4:b/R==b%R)){if(!pure(bit(40)|bit(c),bit(b),5,id)){ok=false;break;}}if(ok){++n;support[k].push_back(c);}}assert(n<=1);}assert((support[0]==vector<int>{38,39,41,42}));assert((support[1]==vector<int>{22,31,49,58}));assert((support[2]==vector<int>{20,24,30,32,48,50,56,60}));for(int k=0;k<3;k++){cout<<"LOWER profile "<<k<<" admissible X2:";for(int c:support[k])cout<<" "<<c;cout<<endl;}cout<<"LOWER PASS: pairwise disjoint, 80 second moves, nodes="<<nodes<<endl;}
 void upper(U p){P=p;++gen;nodes=hits=0;assert(pc(P)==37&&(P&bit(40)));uint64_t visible=0,hidden2=0;
 // Visible O1: no message at all. For each visible O2 use its location; for hidden O2 use every one-point type.
 for(int b:order)if(b!=40){bool ok=false;for(int c:order)if(c!=40&&c!=b&&(P&bit(c))){U x=bit(40)|bit(c),o=bit(b);bool pass=true;for(int d:order)if(!((x|o)&bit(d))){if(!maybeQuiet(x,o|bit(d),5,{0})){pass=false;break;}}if(pass&&maybeQuiet(x,o,5,ones)){cout<<"VISIBLE OPEN "<<b<<" -> "<<c<<endl;visible+=78;hidden2++;ok=true;break;}}assert(ok);}assert(visible==6240&&hidden2==80);
 // Hidden O1: the message is the first of three groups to which its exact first-point type is eligible.
 array<int,3>c={30,39,22};array<Line,3>ls={makeLine(30,{31,32,22},{bit(39),bit(41),bit(21)|bit(23)}),makeLine(39,{30,48,38},{bit(31),bit(49),bit(29)|bit(47)}),makeLine(22,{20,24,4},{bit(38),bit(42),bit(2)|bit(6)})};
 set<int>assigned;array<int,3>sizes={179,18,47};uint64_t oneHidden=0,pairTypes=0;
 for(int k=0;k<3;k++){U x=bit(40)|bit(c[k]);vector<int>bad;for(int b:order)if(!(x&bit(b))&&!maybeQuiet(x,bit(b),5,ones))bad.push_back(b);vector<bool>good(states.size());for(int z:twos)good[z]=safe(ls[k],states[z].s);vector<int>g;
  for(int z:ones)if(!assigned.count(z)){bool ok=true;for(int b:bad)if(!maybeQuiet(x,bit(b),5,{z})){ok=false;break;}if(!ok)continue;for(int d:states[z].next)if(!good[d]){ok=false;break;}if(ok){g.push_back(z);assigned.insert(z);}}
  assert((int)g.size()==sizes[k]);for(int b:order)if(!(x&bit(b))){assert(maybeQuiet(x,bit(b),5,g));oneHidden++;}set<int>nxt;for(int z:g)nxt.insert(states[z].next.begin(),states[z].next.end());for(int z:nxt)assert(safe(ls[k],states[z].s));pairTypes+=nxt.size();
  cout<<"MESSAGE "<<k<<" X2="<<c[k]<<" first types="<<g.size()<<" pair types="<<nxt.size()<<" : ";for(int z:g)cout<<z<<",";cout<<endl;
 }
 assert(assigned.size()==ones.size());assert(oneHidden==237);cout<<"UPPER PASS: 3 early messages, no later information; visible-visible="<<visible<<" visible-hidden="<<hidden2<<" hidden-visible="<<oneHidden<<" pair-class checks="<<pairTypes<<" nodes="<<nodes<<" hits="<<hits<<endl;
 }
};
int main(){Game g(20);g.lower();U P=0;for(int i=0;i<R;i++)for(int j=0;j<R;j++)if((i==0||i==8)&&(j==2||j==4||j==6)||(j==0||j==8)&&(i==2||i==4||i==6)||(i>=2&&i<=6&&j>=2&&j<=6))P|=bit(i*R+j);g.upper(P);cout<<"ALL PASS"<<endl;}
