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
// Exact treewidth using torso boundary of each eliminated connected component.
// A vertex's fill neighbors after deleting S are its original remaining
// neighbors and remaining vertices reachable via a path through S only.
int tw(const Graph&g){int n=g.a.size(); U full=g.full(); vector<unsigned char> dp(full+1,255);dp[0]=0;for(U S=0;S<full;S++)if(dp[S]!=255){for(U todo=full^S;todo;todo&=todo-1){U x=todo&-todo,N=g.a[__builtin_ctzll(x)],reach=N&S;for(;;){U r=reach;for(U b=reach;b;b&=b-1)r|=g.a[__builtin_ctzll(b)]&S;if(r==reach)break;reach=r;}for(U b=reach;b;b&=b-1)N|=g.a[__builtin_ctzll(b)];N&=full^(S|x);int d=__builtin_popcountll(N);dp[S|x]=min<int>(dp[S|x],max<int>(dp[S],d));}}return dp[full];}
int pw(const Graph&g){ U full=g.full(); vector<unsigned char> dp(full+1,255);dp[0]=0;for(U S=1;S<=full;S++){int boundary=0;for(U b=S;b;b&=b-1)boundary+=bool(g.a[__builtin_ctzll(b)]&(full^S));for(U b=S;b;b&=b-1)dp[S]=min<int>(dp[S],max<int>(boundary,dp[S^(b&-b)]));}return dp[full];}
struct Stats {
 long total=0,eligible=0,wf=0,closures=0,bad=0,widthcount=0,pw3=0;int maxn=0;map<array<int,3>,long> tuples;map<array<int,3>,long> twgap;bool tw3shown=false;set<string> signatures;
 void run(const Graph&g,bool leafonly=false){total++;if(!g.connected())return;int n=g.a.size(); if(!leafonly&&!g.marked())return;
  U full=g.full(); vector<U> c(full+1);vector<unsigned char> irr(full+1,1);for(U S=0;S<=full;S++)c[S]=g.close(S);
  int z=n,uz=0,I=0;for(U S=0;S<=full;S++){for(U b=S;b;b&=b-1){U x=b&-b;if(c[S^x]&x){irr[S]=0;break;}}if(irr[S]){int k=__builtin_popcountll(S);I=max(I,k);if(c[S]==full){z=min(z,k);uz=max(uz,k);}}}
  if(leafonly){bool mark=false;U C=(U(1)<<g.core)-1;for(U S=1;S<=C;S++)if(__builtin_popcountll(S)==2&&irr[S]&&c[S]==C){bool maximal=true;for(U b=full^S;b;b&=b-1)if(irr[S|(b&-b)]){maximal=false;break;}mark|=maximal;}if(!mark)return;}
  eligible++;closures+=full+1;maxn=max(maxn,n);if(z!=uz)return;wf++;tuples[{z,uz,I}]++;
  if((leafonly||z>=3)&&I>=z+2){bad++;cerr<<"GAP "<<z<<","<<uz<<","<<I<<"\n";}
  if(z>=3){int width=tw(g);widthcount++;assert(width<=2);int pathwidth=pw(g);if(pathwidth>2)pw3++;twgap[{z,I-z,width}]++;if(width>=3&&!tw3shown){tw3shown=true;cout<<"width witness n="<<n<<" z="<<z<<" I="<<I<<" tw="<<width<<" s="<<g.s<<" t="<<g.t<<" edges=";for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)if(g.a[i]>>j&1)cout<<i<<"-"<<j<<",";cout<<"\n";}}
 }
 void report(const string&name){cout<<name<<" total="<<total<<" eligible="<<eligible<<" wf="<<wf<<" closures="<<closures<<" max_n="<<maxn<<" bad="<<bad<<" widthcount="<<widthcount<<" pw3="<<pw3<<"\n";for(auto [k,v]:twgap)cout<<"  z="<<k[0]<<" gap="<<k[1]<<" tw="<<k[2]<<" count="<<v<<"\n";assert(!bad);}
};
Graph twoCore(int p,int q,int de){Graph g;g.vertex();g.vertex();if(de)g.edge(0,1);g.s=g.path(0,p);g.t=g.path(1,q);g.core=g.a.size();return g;}
int main(){
 for(int k=2;k<=4;k++){Stats stats;for(int p=0;p<=3;p++)for(int q=0;q<=3;q++)for(int de=0;de<2;de++)for(int edges=0;edges<(1<<(k*(k-1)/2));edges++)for(int leafmask=0;leafmask<(1<<(2*k));leafmask++){auto g=twoCore(p,q,de);int x=g.a.size();for(int i=0;i<k;i++)g.vertex();g.edge(0,x);g.edge(0,x+1);g.edge(1,x+k-2);g.edge(1,x+k-1);int bit=0;for(int i=0;i<k;i++)for(int j=i+1;j<k;j++,bit++)if(edges>>bit&1)g.edge(x+i,x+j);for(int i=0;i<k;i++)g.leaf(x+i,(leafmask>>(2*i))&3);stats.run(g);}stats.report("low-low k="+to_string(k));}
 Stats mixed;for(int p=0;p<=3;p++)for(int q=0;q<=3;q++)for(int de=0;de<2;de++)for(int edges=0;edges<8;edges++)for(int mask=0;mask<1024;mask++)for(int triangle=0;triangle<2;triangle++){
  auto g=twoCore(p,q,de);int u=g.vertex(),v=g.vertex();g.edge(0,u);g.edge(0,v);if(edges&1)g.edge(1,u);if(edges&2)g.edge(1,v);if(edges&4)g.edge(u,v);g.leaf(u,mask&3);g.leaf(v,mask>>2&3);g.leaf(1,mask>>4&3);for(int i=0;i<(mask>>6&3);i++){int x=g.vertex();g.edge(1,x);g.edge(u,x);}for(int i=0;i<(mask>>8&3);i++){int x=g.vertex();g.edge(1,x);g.edge(v,x);}if(triangle){int x=g.vertex(),y=g.vertex();g.edge(1,x);g.edge(1,y);g.edge(x,y);}int b=__builtin_popcountll(g.a[1]&~((U(1)<<g.core)-1));if(b>=3&&(!triangle||b==3))mixed.run(g);
 }mixed.report("mixed");
 Stats high;for(int p=0;p<=3;p++)for(int q=0;q<=3;q++)for(int de=0;de<2;de++)for(int a=0;a<=3;a++)for(int b=0;b<=3;b++)for(int c=0;c<=3;c++)for(int tri=0;tri<4;tri++)for(int cross=0;cross<=1;cross++){
  if(cross&&(p||q))continue;int da=a+c+2*(tri&1)+cross,db=b+c+2*(tri>>1&1)+cross;if(da<3||db<3||((tri&1)&&da!=3)||((tri&2)&&db!=3))continue;auto g=twoCore(p,q,de);g.leaf(0,a);g.leaf(1,b);for(int i=0;i<c;i++){int x=g.vertex();g.edge(0,x);g.edge(1,x);}for(int h=0;h<2;h++)if(tri>>h&1){int x=g.vertex(),y=g.vertex();g.edge(h,x);g.edge(h,y);g.edge(x,y);}if(cross){int x=g.vertex(),y=g.vertex();g.edge(0,x);g.edge(x,y);g.edge(y,1);}high.run(g);
 }high.report("high-high finite");
 Stats one;for(int p=0;p<=3;p++)for(int q=1;q<=4;q++)for(int mark=0;mark<2;mark++)for(int e=0;e<2;e++)for(int a=0;a<=3;a++)for(int b=0;b<=3;b++){
  Graph g;g.vertex();g.s=g.path(0,p);int first=g.path(0,1),last=g.path(first,q-1);g.t=mark?first:last;g.core=g.a.size();int u=g.vertex(),v=g.vertex();g.edge(0,u);g.edge(0,v);if(e)g.edge(u,v);g.leaf(u,a);g.leaf(v,b);one.run(g);
 }one.report("one boundary");
 Stats special;for(int p=0;p<=3;p++)for(int q=2;q<=4;q++)for(int l=2;l<=3;l++){Graph g;g.vertex();g.s=g.path(0,p);g.t=g.path(0,1);int last=g.path(g.t,q-1);g.core=g.a.size();int x=g.vertex(),y=g.vertex();g.edge(0,x);g.edge(0,y);g.edge(x,y);g.leaf(last,l);special.run(g);}special.report("special tail");
 Stats leaf;for(int two=0;two<=1;two++)for(int p=1;p<=(two?7:3);p++)for(int e=two?0:-1;e<(two?p:0);e++){if(two&&(e>3||p-1-e>3))continue;for(int mask=1;mask<(1<<p);mask++){Graph g;g.vertex();g.path(0,p-1);int d=g.vertex();for(int i=0;i<p;i++)if(mask>>i&1)g.edge(i,d);g.core=g.a.size();g.leaf(d,2);if(two)g.leaf(e,2);leaf.run(g,true);}}leaf.report("leaf-only");
}
