// Uniform B9-region experiment. Compile C++20 with 128-bit integer support.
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
 W hash(U x,U o,int sid,int r){return mix(W(x))^rotl(mix(W(x>>64)),11)^rotl(mix(W(o)),23)^rotl(mix(W(o>>64)),37)^mix(sid*8+r);}
 bool win(U x,U o,int r,int sid){++nodes;auto &st=states[sid];auto&s=st.s;auto tx=tactics(x,o),to=tactics(o,x);if(to.done)return false;for(U e:s.edge)if((e&o)==e)return false;if(tx.done)return true;if(r<=0)return false;if(tx.win&P)return true;if(r==1)return false;
  // No immediate O win can be ignored unless X wins now.
  if(s.one&o)return false;for(U e:s.forbid)if((e&o)==e)return false;U co=to.win;for(U e:s.edge)if(single(e&o)&&!(e&x))co|=e&~o;if(co&&!single(co))return false;
  W h=hash(x,o,sid,r)&(tt.size()-1);auto&e=tt[h];if(e.gen==gen&&e.x==x&&e.o==o&&e.sid==sid&&e.r==r){++hits;return e.ans;}
  auto finish=[&](bool v){tt[h]={x,o,sid,gen,(unsigned char)r,(unsigned char)v};return v;};U legal=P&~(x|o);if(co)legal&=co;U qm=0;
  for(int c:order)if(legal&bit(c)){U t=tx.next[c]|tx.win;if(t&~P)continue;if(t&&!single(t))return finish(true);if(!t)qm|=bit(c);}
  if(r==2)return finish(false);
  for(int c:order)if(legal&bit(c)){U t=tx.next[c]|tx.win;if(!(t&~P)&&single(t)&&win(x|bit(c),o|t,r-1,sid))return finish(true);}
  if(pc(x)>2||st.outside>=2)return finish(false); // X2, and optional X3 only.
  for(int c:order)if(qm&bit(c)){U xx=x|bit(c);auto nx=tactics(xx,o);bool ok=true;for(int pass=0;pass<3&&ok;++pass)for(int d:order)if(!((xx|o)&bit(d))){int p=to.next[d]?0:nx.next[d]?1:2;if(p==pass&&!win(xx,o|bit(d),r-1,sid)){ok=false;break;}}
   if(ok&&!finite)for(int k:st.next)if(!win(xx,o,r-1,k)){ok=false;break;}if(ok)return finish(true);}
  return finish(false);
 }
 bool root(U p,bool f){P=p;finite=f;++gen;nodes=hits=0;int a=40;assert(P&bit(a));for(int o:order)if(o!=a&&!win(bit(a),bit(o),6,0)){cout<<"FAIL O1 inner "<<o<<" nodes="<<nodes<<endl;return false;}if(!finite)for(int sid:ones)if(!win(bit(a),0,6,sid)){cout<<"FAIL O1 outside type "<<sid<<" nodes="<<nodes<<endl;return false;}cout<<"PASS region="<<pc(P)<<" finite="<<f<<" inner=80 outer="<<(f?0:ones.size())<<" nodes="<<nodes<<" hits="<<hits<<endl;return true;}
};
int main(int argc,char**argv){Game g(20);U P=0;for(int i=0;i<R;i++)for(int j=0;j<R;j++)if((i==0||i==8)&&(j==2||j==4||j==6)||(j==0||j==8)&&(i==2||i==4||i==6)||(i>=2&&i<=6&&j>=2&&j<=6))P|=bit(i*R+j);assert(pc(P)==37);if(argc>1&&atoi(argv[1])==0)P=all;return !g.root(P,argc>1&&atoi(argv[1])==2);}
