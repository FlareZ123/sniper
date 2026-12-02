#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <map>
#include <set>
using namespace std;
using U=uint64_t;
struct Graph {
 vector<U> a; int s=-1,t=-1,core=0;
 int vertex(){a.emplace_back(0);return int(a.size())-1;}
 void edge(int u,int v){assert(u!=v);a[u]|=U(1)<<v;a[v]|=U(1)<<u;}
 void leaf(int u,int n){for(int i=0;i<n;++i)edge(u,vertex());}
 int path(int u,int n){for(int i=0;i<n;++i){int v=vertex();edge(u,v);u=v;}return u;}
 U full() const{return (U(1)<<a.size())-1;}
 U close(U blue) const {for(;;){U add=0; for(int i=0;i<(int)a.size();i++)if(blue>>i&1){U w=a[i]&~blue;if(w && (w&(w-1))==0)add|=w;}if(!add)return blue;blue|=add;}}
 bool connected()const{U c=1;for(;;){U d=c;for(int i=0;i<(int)a.size();i++)if(c>>i&1)d|=a[i];if(c==d)return c==full();c=d;}}
 bool marked()const {U S=(U(1)<<s)|(U(1)<<t),C=(U(1)<<core)-1;if(close(S)!=C || close(U(1)<<s)&(U(1)<<t)||close(U(1)<<t)&(U(1)<<s))return false;for(int i=core;i<(int)a.size();i++){U x=U(1)<<i;if(!(close(x|(U(1)<<s))&(U(1)<<t))&&!(close(x|(U(1)<<t))&(U(1)<<s)))return false;}return true;}
};
// A degree <=2 elimination with fill is safe: the fill edge is obtained
// by contracting the eliminated vertex to one neighbor. Reverse the
// elimination to attach a bag consisting of the vertex and its neighbors.
bool width2(Graph g){U live=g.full();while(live){int v=-1;for(U b=live;b;b&=b-1){int i=__builtin_ctzll(b);if(__builtin_popcountll(g.a[i]&live)<=2){v=i;break;}}if(v<0)return false;U nb=g.a[v]&live; if(__builtin_popcountll(nb)==2){int a=__builtin_ctzll(nb),b=__builtin_ctzll(nb&(nb-1));g.edge(a,b);}live^=U(1)<<v;}return true;}
struct Stats {long total=0,eligible=0;int maxn=0;void run(const Graph&g){total++;if(!g.connected()||!g.marked())return;eligible++;maxn=max(maxn,int(g.a.size()));if(!width2(g)){cerr<<"counterexample n="<<g.a.size()<<" s="<<g.s<<" t="<<g.t<<"\n";exit(1);}}
void report(const string&name){cout<<name<<" total="<<total<<" eligible="<<eligible<<" max_n="<<maxn<<" PASS\n";}};
Graph twoCore(int p,int q,int de){Graph g;g.vertex();g.vertex();if(de)g.edge(0,1);g.s=g.path(0,p);g.t=g.path(1,q);g.core=g.a.size();return g;}
int main(){
 for(int k=2;k<=4;k++){Stats stats;for(int p=0;p<=1;p++)for(int q=0;q<=1;q++)for(int de=0;de<2;de++)for(int edges=0;edges<(1<<(k*(k-1)/2));edges++)for(int leafmask=0;leafmask<(1<<(2*k));leafmask++){auto g=twoCore(p,q,de);int x=g.a.size();for(int i=0;i<k;i++)g.vertex();g.edge(0,x);g.edge(0,x+1);g.edge(1,x+k-2);g.edge(1,x+k-1);int bit=0;for(int i=0;i<k;i++)for(int j=i+1;j<k;j++,bit++)if(edges>>bit&1)g.edge(x+i,x+j);for(int i=0;i<k;i++)g.leaf(x+i,(leafmask>>(2*i))&3);stats.run(g);}stats.report("low-low k="+to_string(k));}
 Stats mixed;for(int p=0;p<=1;p++)for(int q=0;q<=1;q++)for(int de=0;de<2;de++)for(int edges=0;edges<8;edges++)for(int mask=0;mask<1024;mask++)for(int triangle=0;triangle<2;triangle++){
  auto g=twoCore(p,q,de);int u=g.vertex(),v=g.vertex();g.edge(0,u);g.edge(0,v);if(edges&1)g.edge(1,u);if(edges&2)g.edge(1,v);if(edges&4)g.edge(u,v);g.leaf(u,mask&3);g.leaf(v,mask>>2&3);g.leaf(1,mask>>4&3);for(int i=0;i<(mask>>6&3);i++){int x=g.vertex();g.edge(1,x);g.edge(u,x);}for(int i=0;i<(mask>>8&3);i++){int x=g.vertex();g.edge(1,x);g.edge(v,x);}if(triangle){int x=g.vertex(),y=g.vertex();g.edge(1,x);g.edge(1,y);g.edge(x,y);}int b=__builtin_popcountll(g.a[1]&~((U(1)<<g.core)-1));if(b>=3&&(!triangle||b==3))mixed.run(g);
 }mixed.report("mixed");
}
