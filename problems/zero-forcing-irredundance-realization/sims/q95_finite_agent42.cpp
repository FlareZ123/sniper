// Independent enumeration of the marked finite skeletons in Agent25 Q9.5.
// This is an overcover, with no isomorphism reduction.
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <algorithm>
using U=uint64_t;
struct G {
 std::vector<U> adj; int s=-1,t=-1,core=0;
 int add(){adj.push_back(0);return adj.size()-1;}
 void edge(int a,int b){adj[a]|=U(1)<<b;adj[b]|=U(1)<<a;}
 U mask()const{return (U(1)<<adj.size())-1;}
 U close(U b)const{for(;;){U c=b;for(U u=b;u;u&=u-1){U w=adj[__builtin_ctzll(u)]&~b;if(w&&!(w&(w-1)))c|=w;}if(b==c)return b;b=c;}}
 bool connected()const{U c=1;for(;;){U d=c;for(U u=c;u;u&=u-1)d|=adj[__builtin_ctzll(u)];if(d==c)return c==mask();c=d;}}
 bool maximalpair(int a,int b)const{U A=U(1)<<a,B=U(1)<<b,C=(U(1)<<core)-1;if((close(A)&B)||(close(B)&A)||close(A|B)!=C)return false;for(int x=core;x<(int)adj.size();++x){U X=U(1)<<x;if(!(close(A|X)&B)&&!(close(B|X)&A))return false;}return true;}
 void leaves(int v,int n){for(int i=0;i<n;++i)edge(v,add());}
 int path(int v,int n){while(n--){int w=add();edge(v,w);v=w;}return v;}
};
int pop(U n){return __builtin_popcountll(n);}
struct Stats{
 long total=0,eligible=0,wf=0,gap=0,all_wf=0;int maxn=0;
 void run(const G&g,bool leafcase=false){++total;if(!g.connected())return;bool marked=false;if(leafcase){for(int a=0;a<g.core;++a)for(int b=a+1;b<g.core;++b)if(g.maximalpair(a,b))marked=true;}else marked=g.maximalpair(g.s,g.t);if(!marked&&!leafcase)return;
  if(marked){++eligible;maxn=std::max(maxn,(int)g.adj.size());}
  U full=g.mask();assert(g.adj.size()<=22);std::vector<U> cl(full+1);for(U b=0;b<=full;++b)cl[b]=g.close(b);int lo=1000,hi=-1,ir=-1;
  for(U b=0;b<=full;++b){bool irr=true;for(U u=b;u;u&=u-1){U v=u&-u;if(cl[b^v]&v){irr=false;break;}}if(!irr)continue;int k=pop(b);ir=std::max(ir,k);if(cl[b]==full){lo=std::min(lo,k);hi=std::max(hi,k);}}
  assert(lo<=hi&&hi<=ir);if(lo==hi){++all_wf;if(marked){++wf;gap=std::max(gap,(long)(ir-lo));if(leafcase||lo>=3)assert(ir-lo<=1);}}
 }
 void print(const char* label)const{std::cout<<label<<" total="<<total<<" marked="<<eligible<<" well_forced_marked="<<wf<<" all_well_forced_checked="<<all_wf<<" max_marked_order="<<maxn<<" max_marked_gap="<<gap<<'\n';}
};
G core2(int a,int b,bool edge){G g;g.add();g.add();if(edge)g.edge(0,1);g.s=g.path(0,a);g.t=g.path(1,b);g.core=g.adj.size();return g;}
int main(){
 for(int k=2;k<=4;++k){Stats S;for(int a=0;a<=3;++a)for(int b=0;b<=3;++b)for(int e=0;e<2;++e)for(int edges=0;edges<(1<<(k*(k-1)/2));++edges)for(int ls=0;ls<(1<<(2*k));++ls){G g=core2(a,b,e);int x=g.adj.size();for(int i=0;i<k;++i)g.add();g.edge(0,x);g.edge(0,x+1);g.edge(1,x+k-2);g.edge(1,x+k-1);int bit=0;for(int i=0;i<k;++i)for(int j=i+1;j<k;++j,++bit)if(edges>>bit&1)g.edge(x+i,x+j);for(int i=0;i<k;++i)g.leaves(x+i,(ls>>(2*i))&3);S.run(g);}S.print(k==2?"low-low-2":k==3?"low-low-3":"low-low-4");}
 {Stats S;for(int a=0;a<=3;++a)for(int b=0;b<=3;++b)for(int e=0;e<2;++e)for(int edge=0;edge<8;++edge)for(int ls=0;ls<1024;++ls)for(int tri=0;tri<2;++tri){G g=core2(a,b,e);int x=g.add(),y=g.add();g.edge(0,x);g.edge(0,y);if(edge&1)g.edge(1,x);if(edge&2)g.edge(1,y);if(edge&4)g.edge(x,y);g.leaves(x,ls&3);g.leaves(y,(ls>>2)&3);g.leaves(1,(ls>>4)&3);for(int i=0;i<((ls>>6)&3);++i){int u=g.add();g.edge(1,u);g.edge(x,u);}for(int i=0;i<((ls>>8)&3);++i){int u=g.add();g.edge(1,u);g.edge(y,u);}if(tri){int u=g.add(),v=g.add();g.edge(1,u);g.edge(1,v);g.edge(u,v);}int deg=pop(g.adj[1]&~((U(1)<<g.core)-1));if(deg>=3&&(!tri||deg==3))S.run(g);}S.print("low-high");}
 {Stats S;for(int a=0;a<=3;++a)for(int b=0;b<=3;++b)for(int e=0;e<2;++e)for(int l=0;l<=3;++l)for(int r=0;r<=3;++r)for(int p=0;p<=3;++p)for(int t=0;t<4;++t)for(int q=0;q<2;++q){if(q&&(a||b))continue;int dl=l+p+2*(t&1)+q,dr=r+p+2*((t>>1)&1)+q;if(dl<3||dr<3||((t&1)&&dl!=3)||((t&2)&&dr!=3))continue;G g=core2(a,b,e);g.leaves(0,l);g.leaves(1,r);for(int i=0;i<p;++i){int u=g.add();g.edge(0,u);g.edge(1,u);}for(int v=0;v<2;++v)if(t>>v&1){int x=g.add(),y=g.add();g.edge(v,x);g.edge(v,y);g.edge(x,y);}if(q){int x=g.add(),y=g.add();g.edge(0,x);g.edge(x,y);g.edge(y,1);}S.run(g);}S.print("high-high");}
 {Stats S;for(int a=0;a<=3;++a)for(int b=1;b<=4;++b)for(int mark=0;mark<2;++mark)for(int e=0;e<2;++e)for(int l=0;l<=3;++l)for(int r=0;r<=3;++r){G g;g.add();g.s=g.path(0,a);int first=g.path(0,1),last=g.path(first,b-1);g.t=mark?first:last;g.core=g.adj.size();int x=g.add(),y=g.add();g.edge(0,x);g.edge(0,y);if(e)g.edge(x,y);g.leaves(x,l);g.leaves(y,r);S.run(g);}S.print("one-boundary");}
 {Stats S;for(int a=0;a<=3;++a)for(int b=2;b<=4;++b)for(int l=2;l<=3;++l){G g;g.add();g.s=g.path(0,a);g.t=g.path(0,1);int last=g.path(g.t,b-1);g.core=g.adj.size();int x=g.add(),y=g.add();g.edge(0,x);g.edge(0,y);g.edge(x,y);g.leaves(last,l);S.run(g);}S.print("special-tail");}
 {Stats S;for(int two=0;two<=1;++two)for(int p=1;p<=(two?7:3);++p)for(int e=two?0:-1;e<(two?p:0);++e){if(two&&(e>3||p-1-e>3))continue;for(int mask=1;mask<(1<<p);++mask){G g;for(int i=0;i<=p;++i)g.add();for(int i=1;i<p;++i)g.edge(i-1,i);for(int i=0;i<p;++i)if(mask>>i&1)g.edge(i,p);g.core=p+1;g.leaves(p,2);if(two)g.leaves(e,2);S.run(g,true);}}S.print("leaf-only");}
}
