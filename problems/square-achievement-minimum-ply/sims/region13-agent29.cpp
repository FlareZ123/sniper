#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>
#include <chrono>
#include <cstdlib>
using namespace std;
using U=__uint128_t; using W=uint64_t;
constexpr int R=9,N=81;
const U all=(U(1)<<N)-1;
U bit(int a){return U(1)<<a;} int idx(U u){assert(u);return W(u)?countr_zero(W(u)):64+countr_zero(W(u>>64));}
int pc(U u){return popcount(W(u))+popcount(W(u>>64));} bool single(U u){return u&&!(u&(u-1));}
struct Pairs{array<array<unsigned char,2>,2> z{}; int k=0;};
struct Tac{U win=0;array<U,N> next{};};
struct Entry{U x=0,o=0;int gen=0;unsigned char r=0,ans=0;};
W mix(W x){x^=x>>30;x*=0xbf58476d1ce4e5b9ull;x^=x>>27;x*=0x94d049bb133111ebull;return x^(x>>31);}
struct Game{
 array<Pairs,N*N> pairs{};array<int,N> order{},weight{};vector<Entry> tt; U P=all,Q=all; int gen=0;bool strong=false,quietFirst=false;uint64_t nodes=0,hits=0;
 Game(int bits=20):tt(size_t(1)<<bits){
  for(int i=0;i<R;++i)for(int j=0;j<R;++j)for(int d=1;i+d<R&&j+d<R;++d){int a[]={i*R+j,(i+d)*R+j,i*R+j+d,(i+d)*R+j+d};for(int u=0;u<4;++u){++weight[a[u]];for(int v=u+1;v<4;++v){int z[2],k=0;for(int w=0;w<4;++w)if(w!=u&&w!=v)z[k++]=a[w];for(auto [s,t]:{pair{a[u],a[v]},pair{a[v],a[u]}}){auto& p=pairs[s*N+t];assert(p.k<2);p.z[p.k++]={(unsigned char)z[0],(unsigned char)z[1]};}}}}
  iota(order.begin(),order.end(),0);stable_sort(order.begin(),order.end(),[&](int a,int b){return weight[a]>weight[b];});
 }
 Tac tactics(U x,U o){Tac t;for(U a=x;a;a&=a-1){int i=idx(a);for(U b=a&(a-1);b;b&=b-1){int j=idx(b);const auto&p=pairs[i*N+j];for(int k=0;k<p.k;++k){auto[u,v]=p.z[k];U A=bit(u),B=bit(v);if(o&(A|B))continue;if((x&A)&&(x&B))continue;if(x&A)t.win|=B;else if(x&B)t.win|=A;else {t.next[u]|=B;t.next[v]|=A;}}}}return t;}
 W hash(U x,U o,int r,int q){return mix(W(x))^rotl(mix(W(x>>64)),11)^rotl(mix(W(o)),23)^rotl(mix(W(o>>64)),37)^mix(r*8+q+1);}
 // Terminal X/O squares never passed in: O cannot complete since its immediate winning cells are blocked, and X immediate winning moves return at once.
 bool win(U x,U o,int r,int q){++nodes;if(r<=0)return false;W h=hash(x,o,r,q)&(tt.size()-1);auto&e=tt[h];if(e.gen==gen&&e.x==x&&e.o==o&&e.r==r*8+q+1){++hits;return e.ans;}
  auto finish=[&](bool v){tt[h]={x,o,gen,(unsigned char)(r*8+q+1),(unsigned char)v};return v;};
  auto tx=tactics(x,o);if(tx.win&P)return finish(true);if(r==1)return finish(false);auto to=tactics(o,x);if(to.win&&!single(to.win))return finish(false);
  U legal=P&~(x|o);if(to.win)legal&=to.win;U quietMoves=0;
  // In move-only confinement, ignored completions outside P are not threats.
  for(int c:order)if(legal&bit(c)){U t=tx.next[c];if(strong&&((t|tx.win)&~Q))continue;t&=P;if(t&&!single(t))return finish(true);if(!t)quietMoves|=bit(c);}
  if(r==2)return finish(false);
  for(int c:order)if(legal&bit(c)){U t=tx.next[c];if(strong&&((t|tx.win)&~Q))continue;t&=P;if(single(t)&&win(x|bit(c),o|t,r-1,q))return finish(true);}
  if((q==0&&pc(x)>=2)||(quietFirst&&pc(x)>2))return finish(false);
  // Quiet move: universal O response. For q=-1 no restriction; X2 never consumes a quiet budget.
  for(int c:order)if(quietMoves&bit(c)){U xx=x|bit(c);auto nx=tactics(xx,o);bool ok=true;int qq=(q>0&&pc(x)>=2)?q-1:q;
   for(int pass=0;pass<3&&ok;++pass)for(int d:order)if(!((xx|o)&bit(d))){int p=to.next[d]?0:nx.next[d]?1:2;if(p==pass&&!win(xx,o|bit(d),r-1,qq)){ok=false;break;}}
   if(ok)return finish(true);
  }
  return finish(false);
 }
 int tr(int c,int s){int a=c/R,b=c%R;if(s&1)swap(a,b);if(s&2)a=R-1-a;if(s&4)b=R-1-b;return a*R+b;}
 U trans(U p,int s){U q=0;for(;p;p&=p-1)q|=bit(tr(idx(p),s));return q;}
 bool root(int a,U p,U read,bool st,int q,int witness=-1){P=p;Q=read;strong=st;++gen;nodes=hits=0;if(!(P&bit(a))){cout<<"ROOT "<<a<<" NO opening excluded"<<endl;return false;}
  vector<int> sym;for(int s=0;s<8;s++)if(tr(a,s)==a&&trans(P,s)==P&&trans(Q,s)==Q)sym.push_back(s);
  vector<int> oo; if(witness>=0&&witness!=a)oo.push_back(witness);int i=a/R,j=a%R;if(i+1<R&&j+1<R&&a+R+1!=witness)oo.push_back(a+R+1);for(int c:order)if(c!=a&&find(oo.begin(),oo.end(),c)==oo.end())oo.push_back(c);
  int cnt=0;for(int o:oo){bool canon=true;for(int s:sym)if(tr(o,s)<o&&o!=witness&&o!=a+R+1){canon=false;break;}if(!canon)continue;++cnt;if(!win(bit(a),bit(o),6,q)){cout<<"ROOT "<<a<<" NO O1="<<o<<" nodes="<<nodes<<" hits="<<hits<<" tested="<<cnt<<endl;return false;}}
  cout<<"ROOT "<<a<<" YES nodes="<<nodes<<" hits="<<hits<<" tested="<<cnt<<endl;return true;
 }
};
void show(U p){for(int i=0;i<R;i++){for(int j=0;j<R;j++)cout<<((p&bit(i*R+j))?'#':'.');cout<<'\n';}}
int main(int argc,char**argv){int mode=argc>1?atoi(argv[1]):0;int q=argc>2?atoi(argv[2]):-1;int bits=argc>3?atoi(argv[3]):20;Game g(bits);if(mode==0){for(int a:g.order){bool canon=true;for(int s=0;s<8;s++)if(g.tr(a,s)<a)canon=false;if(canon)g.root(a,all,all,false,q);}return 0;}
 int a=argc>4?atoi(argv[4]):40;int st=argc>5?atoi(argv[5]):0;if(mode==2){int c=atoi(argv[6]);cout<<"OMIT "<<c<<" ";return !(st==2?g.root(a,all,all^bit(c),true,q):g.root(a,all^bit(c),all^bit(c),st==1,q));}if(mode==3){U p=0;for(int z=6;z<argc;z++)p|=bit(atoi(argv[z]));show(p);return !(st==2?g.root(a,all,p,true,q):g.root(a,p,p,st==1,q));}
 if(mode==7){U p=0;for(int i=0;i<R;i++)for(int j=0;j<R;j++)if(((i==0||i==8)&&(j==2||j==4||j==6))||((j==0||j==8)&&(i==2||i==4||i==6))||(i>=2&&i<=6&&j>=2&&j<=6))p|=bit(i*R+j);int c=atoi(argv[6]);cout<<"P37 OMIT "<<c<<" ";return !g.root(a,p^bit(c),p^bit(c),st==1,q);}
 if(mode==6){U mandatory=0;vector<U> opts;for(int c:{4,20,22,31,40})for(int s=0;s<8;s++)mandatory|=bit(g.tr(c,s));for(int c:{0,1,2,3,10,11,12,13,21,30}){U m=0;for(int s=0;s<8;s++)m|=bit(g.tr(c,s));opts.push_back(m);}int cnt=0,passed=0;int from=argc>6?atoi(argv[6]):0,to=argc>7?atoi(argv[7]):1024;for(int k=from;k<to;k++){U p=mandatory;for(int b=0;b<10;b++)if(k>>b&1)p|=opts[b];if(pc(p)!=33)continue;++cnt;cout<<"SYM "<<k<<" ";if(g.root(a,p,p,false,q)){++passed;show(p);}}cout<<"SYMMETRIC "<<cnt<<" PASS "<<passed<<endl;return 0;}
 if(mode==4||mode==5){U p=all;g.quietFirst=true;int begin=6;if(mode==5){p=0;for(int z=6;z<argc&&atoi(argv[z])>=0;z++,begin++)p|=bit(atoi(argv[z]));++begin;}for(int k=begin;k<argc;k++){int c=atoi(argv[k]);U orb=0;if(mode==4)for(int s=0;s<8;s++)orb|=bit(g.tr(c,s));else orb=bit(c);if(!(p&orb))continue;U t=p&~orb;cout<<"TRY "<<c<<" size="<<pc(t)<<" ";if(g.root(a,t,t,st==1,q)){p=t;cout<<"ACCEPT "<<pc(p)<<" cells=";for(int z=0;z<N;z++)if(p&bit(z))cout<<z<<",";cout<<endl;} }show(p);return 0;}
 U mandatory=0;vector<int> flex;for(int c=0;c<N;c++){bool canon=true;for(int s=0;s<8;s++)if(g.tr(a,s)==a&&g.tr(c,s)<c)canon=false;if(!canon)continue;cout<<"OMIT "<<c<<" ";bool w=st==2?g.root(a,all,all^bit(c),true,q):g.root(a,all^bit(c),all^bit(c),st==1,q);for(int s=0;s<8;s++)if(g.tr(a,s)==a){int z=g.tr(c,s);if(w){if(find(flex.begin(),flex.end(),z)==flex.end())flex.push_back(z);}else mandatory|=bit(z);}}
 cout<<"MANDATORY "<<pc(mandatory)<<" FLEX "<<flex.size()<<endl;show(mandatory);bool ok=st==2?g.root(a,all,mandatory,true,q):g.root(a,mandatory,mandatory,st==1,q);cout<<"UNION "<<ok<<endl;
}
