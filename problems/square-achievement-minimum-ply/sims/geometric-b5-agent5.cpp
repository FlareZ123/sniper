// Agent 5: exact five-by-five geometric target strategy. C++20.
#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <tuple>
#include <vector>
using namespace std;
using M=uint32_t;using W=uint64_t;
constexpr int N=25,R=5;constexpr M ALL=(1u<<N)-1;
M bit(int i){return 1u<<i;}bool one(M m){return m&&!(m&(m-1));}int first(M m){return countr_zero(m);}
struct Goal{M need,holes;int c,center,kind,da,db,quadrants;};
struct Tactic{M win=0;bool done=false;array<M,N> f{};};
struct Rec{W key=0;bool result=false;};
vector<array<int,4>> sq;
vector<M> sm;
vector<Goal> goals;
vector<int> order;
array<M,N> near1{};
vector<Rec> cache(1<<23);
W nodes=0,hits=0,qtrials=0,terminal=0;
int qrad=2,maxquiet=3,maxtempo=4,latest=7,early=0,allowT=21,maskpair=2054,quadrantmask=3;
W mix(W x){x^=x>>30;x*=0xbf58476d1ce4e5b9ull;x^=x>>27;x*=0x94d049bb133111ebull;return x^(x>>31);}
void setup(){
 vector<int>w(N);
 for(int x=0;x<R;++x)for(int y=0;y<R;++y)for(int d=1;x+d<R&&y+d<R;++d){array<int,4>a={x*R+y,(x+d)*R+y,x*R+y+d,(x+d)*R+y+d};M m=0;for(int z:a){m|=bit(z);w[z]++;}sq.push_back(a);sm.push_back(m);}
 assert(sq.size()==30);
 for(int a=0;a<N;++a)for(int b=0;b<N;++b)if(max(abs(a/R-b/R),abs(a%R-b%R))<=qrad)near1[a]|=bit(b);
 order.resize(N);iota(order.begin(),order.end(),0);stable_sort(order.begin(),order.end(),[&](int a,int b){return w[a]>w[b];});
 for(int i=0;i<int(sq.size());++i)for(int j=i+1;j<int(sq.size());++j){M I=sm[i]&sm[j];int k=popcount(I);if(k==0||k>2)continue;int da=abs(sq[i][1]/R-sq[i][0]/R),db=abs(sq[j][1]/R-sq[j][0]/R);for(int f:sq[i])if(!(I&bit(f)))for(int g:sq[j])if(!(I&bit(g))){M full=(sm[i]|sm[j])&~(bit(f)|bit(g));int type=da==db?4:5,center=-1;if(k==2){type=3;assert(da==db);for(M u=full;u;u&=u-1){int z=first(u),degree=0;for(M v=full&~bit(z);v;v&=v-1){int w=first(v);if(abs(z/R-w/R)+abs(z%R-w%R)==da)++degree;}if(degree==3){center=z;type=1;}}}for(M u=I;u;u&=u-1){int c=first(u),kind=type;if(center==c)kind=2;int qa=0,qb=0;for(int z:sq[i])if(z/R!=c/R&&z%R!=c%R)qa=(z/R>c/R?1:0)+(z%R>c%R?2:0);for(int z:sq[j])if(z/R!=c/R&&z%R!=c%R)qb=(z/R>c/R?1:0)+(z%R>c%R?2:0);int relation=popcount(unsigned(qa^qb));goals.push_back({full&~bit(c),bit(f)|bit(g),c,center,kind,min(da,db),max(da,db),relation});}}}

}
Tactic tac(M x,M o){Tactic t;for(M s:sm)if(!(s&o)){M m=s&~x;int p=popcount(m);if(!p)t.done=true;else if(p==1)t.win|=m;else if(p==2){int a=first(m),b=first(m&(m-1));t.f[a]|=bit(b);t.f[b]|=bit(a);}}return t;}
bool legal(M x,M o,Tactic&tx,M&le){tx=tac(x,o);auto to=tac(o,x);if(to.done)return false;if(tx.win||tx.done){le=0;return true;}if(to.win&&!one(to.win))return false;le=ALL&~(x|o);if(to.win)le&=to.win;return true;}
bool finish(M x,M o,int r,const Goal&g,const Tactic&tx,M le){if(r<2||g.need&o||g.holes&(x|o)||(x|o)&bit(g.c))return false;M miss=g.need&~x;if(popcount(miss)>r-2)return false;if(!miss)return bool(le&bit(g.c));for(M z=miss&le;z;z&=z-1){int c=first(z);M f=tx.f[c];if(!one(f))continue;M xx=x|bit(c),oo=o|f;Tactic nx;M ll;if(!legal(xx,oo,nx,ll))continue;if(nx.win||nx.done)return true;if(finish(xx,oo,r-1,g,nx,ll))return true;}return false;}
bool search(M x,M o,int r,int q,int t){++nodes;Tactic tx;M le;if(!legal(x,o,tx,le))return false;if(tx.done)return true;if(!r)return false;if(tx.win)return true;if(r==1)return false;
 W key=W(x)|(W(o)<<25)|(W(r)<<50)|(W(q)<<54)|(W(t)<<56);auto&z=cache[mix(key)&(cache.size()-1)];if(z.key==key){++hits;return z.result;}auto done=[&](bool v){z={key,v};return v;};
 if(allowT)for(auto&g:goals)if((allowT&(1<<(g.kind-1))) && (g.kind!=1 || (x&bit(g.center))) && (g.kind<=4||((maskpair&(1<<(g.da*4+g.db-5)))&&(quadrantmask&(1<<g.quadrants)))))if(finish(x,o,r,g,tx,le)){++terminal;return done(true);}
 if(!allowT)for(int c:order)if((le&bit(c))&&tx.f[c]&&!one(tx.f[c]))return done(true);
 if(r==2)return done(false);
 if(t)for(int c:order)if((le&bit(c))&&one(tx.f[c])&&search(x|bit(c),o|tx.f[c],r-1,q,t-1))return done(true);
 if(!q||popcount(x)+1>latest||(early&&t<maxtempo))return done(false);
 M near=0;for(M m=x;m;m&=m-1)near|=near1[first(m)];
 auto to=tac(o,x);
 for(int c:order)if((le&near&bit(c))&&!tx.f[c]){++qtrials;M xx=x|bit(c);auto nx=tac(xx,o);bool ok=true;
  for(int pass=0;pass<3&&ok;++pass)for(int d:order)if(!((xx|o)&bit(d))){int p=to.f[d]?0:nx.f[d]?1:2;if(p==pass&&!search(xx,o|bit(d),r-1,q-1,t)){ok=false;break;}}
  if(ok)return done(true);
 }
 return done(false);
}
bool opening(int z,int c){int a=12;if(z==a||c==a||c==z)return false;M x=bit(a)|bit(c),o=bit(z);for(int d:order)if(!((x|o)&bit(d))&&!search(x,o|bit(d),8,maxquiet,maxtempo))return false;return true;}
int second(int z){
 int x=z/R-2,y=z%R-2,u=abs(x),v=abs(y),sx=(x>0)-(x<0),sy=(y>0)-(y<0),dx=0,dy=0;
 assert(x||y);
 if(u==v){dx=-sx;dy=-sy;}
 else if(!u||!v){if(max(u,v)==1){dx=-2*sx;dy=-2*sy;}else {dx=-sy;dy=sx;}}
 else if(u>v)dx=-sx;else dy=-sy;
 return (2+dx)*R+2+dy;
}
int main(int argc,char**argv){
 // Optional experimental switches: tempo, quiet radius, early-only, motif
 // mask, latest quiet, unequal-side mask, quadrant mask. Defaults certify
 // the theorem; no arguments are needed.
 if(argc>1)maxtempo=atoi(argv[1]);if(argc>2)qrad=atoi(argv[2]);if(argc>3)early=atoi(argv[3]);if(argc>4)allowT=atoi(argv[4]);if(argc>5)latest=atoi(argv[5]);if(argc>6)maskpair=atoi(argv[6]);if(argc>7)quadrantmask=atoi(argv[7]);
 assert(maxtempo>=0&&maxtempo<=7&&qrad>=0&&latest>=3&&latest<=10);
 setup();cout<<"goals "<<goals.size()<<" T "<<maxtempo<<" qrad "<<qrad<<" early "<<early<<" latest "<<latest<<endl;
 for(int z=0;z<N;++z)if(z!=12){int c=second(z);bool yes=opening(z,c);cout<<"FIXED "<<z<<" "<<c<<" "<<yes<<" nodes "<<nodes<<endl;if(!yes)return 1;}
 cout<<"PASS 24 first replies; nodes "<<nodes<<" hits "<<hits<<" quiet "<<qtrials<<" terminal "<<terminal<<endl;
}
