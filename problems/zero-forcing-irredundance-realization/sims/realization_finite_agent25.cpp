#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <vector>
using namespace std;using U=uint64_t;
struct Graph{vector<U>a;int d=0,e=1,s,t,nc;int add(){a.push_back(0);return a.size()-1;}void edge(int i,int j){a[i]|=1ull<<j;a[j]|=1ull<<i;}U full()const{return (1ull<<a.size())-1;}U close(U S)const{U c=S;while(1){U old=c;for(U b=c;b;b&=b-1){int v=__builtin_ctzll(b);U w=a[v]&~c;if(w&&!(w&(w-1)))c|=w;}if(old==c)return c;}}bool conn()const{U c=1;while(1){U old=c;for(U b=c;b;b&=b-1)c|=a[__builtin_ctzll(b)];if(old==c)return c==full();}}bool pair()const{U A=1ull<<s,B=1ull<<t,C=(1ull<<nc)-1;if((close(A)&B)||(close(B)&A)||close(A|B)!=C)return false;for(int x=nc;x<(int)a.size();x++){U X=1ull<<x;if(!(close(A|X)&B)&&!(close(B|X)&A))return false;}return true;}};
Graph core(int p,int q,int de){Graph g;g.add();g.add();if(de)g.edge(0,1);g.s=0;g.t=1;for(int i=0;i<p;i++){int j=g.add();g.edge(g.s,j);g.s=j;}for(int i=0;i<q;i++){int j=g.add();g.edge(g.t,j);g.t=j;}g.nc=g.a.size();return g;}
void leaves(Graph&g,int v,int t){while(t--){int j=g.add();g.edge(v,j);}}


struct Counts{long total=0,eligible=0,wf=0,gap1=0,gap2=0,subset_checks=0;map<int,long> byn;map<array<int,3>,long> tuples;
 void add(const Graph&g){total++;if(!g.conn()||!g.pair())return;eligible++;int n=g.a.size();byn[n]++;U full=g.full();assert(n<32);vector<U> c(full+1);for(U S=0;S<=full;S++)c[S]=g.close(S);subset_checks+=full+1;int Z=n+1,UZ=-1,ZIR=-1;for(U S=0;S<=full;S++){bool ir=true;for(U b=S;b;b&=b-1){U x=b&-b;if(c[S^x]&x){ir=false;break;}}if(!ir)continue;int k=__builtin_popcountll(S);ZIR=max(ZIR,k);if(c[S]==full){Z=min(Z,k);UZ=max(UZ,k);}}
 if(Z==UZ){wf++;tuples[{Z,UZ,ZIR}]++;if(ZIR==Z+1)gap1++;if(Z>=3&&ZIR>=Z+2){gap2++;cerr<<"GAP "<<Z<<" "<<ZIR<<" n="<<n<<" s="<<g.s<<" t="<<g.t<<" edges:";for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)if((g.a[i]>>j)&1)cerr<<" "<<i<<"-"<<j;cerr<<"\n";}}}
 void report(string name){cout<<name<<" total="<<total<<" eligible="<<eligible<<" wf="<<wf<<" gap1="<<gap1<<" gap2="<<gap2<<" subset_checks="<<subset_checks<<" max_n="<<(byn.empty()?0:byn.rbegin()->first)<<"\n";for(auto [t,v]:tuples)cout<<" tuple="<<t[0]<<","<<t[1]<<","<<t[2]<<" count="<<v<<"\n";if(gap2)exit(1);}};
int main(){

 for(int k=2;k<=4;k++){Counts c;for(int p=0;p<=3;p++)for(int q=0;q<=3;q++)for(int de=0;de<2;de++)for(int em=0;em<(1<<(k*(k-1)/2));em++)for(int lm=0;lm<(1<<(2*k));lm++){
 Graph g=core(p,q,de);int x=g.a.size();for(int i=0;i<k;i++)g.add();g.edge(0,x);g.edge(0,x+1);g.edge(1,x+k-2);g.edge(1,x+k-1);int b=0;for(int i=0;i<k;i++)for(int j=i+1;j<k;j++,b++)if(em>>b&1)g.edge(x+i,x+j);for(int i=0;i<k;i++)leaves(g,x+i,(lm>>(2*i))&3);c.add(g);}c.report("both low k="+to_string(k));}

 Counts c;
 for(int p=0;p<=3;p++)for(int q=0;q<=3;q++)for(int de=0;de<2;de++)for(int em=0;em<8;em++)for(int lm=0;lm<1024;lm++)for(int tri=0;tri<2;tri++){
 Graph g=core(p,q,de);int u=g.add(),v=g.add();g.edge(0,u);g.edge(0,v);if(em&1)g.edge(1,u);if(em&2)g.edge(1,v);if(em&4)g.edge(u,v);leaves(g,u,lm&3);leaves(g,v,(lm>>2)&3);leaves(g,1,(lm>>4)&3);for(int i=0;i<((lm>>6)&3);i++){int x=g.add();g.edge(1,x);g.edge(u,x);}for(int i=0;i<((lm>>8)&3);i++){int x=g.add();g.edge(1,x);g.edge(v,x);}if(tri){int x=g.add(),y=g.add();g.edge(1,x);g.edge(1,y);g.edge(x,y);}int coredeg=__builtin_popcountll(g.a[1]&~((1ull<<g.nc)-1));if(coredeg<3||(tri&&coredeg!=3))continue;c.add(g);
 }c.report("one low one high");
 Counts h;
 for(int p=0;p<=3;p++)for(int q=0;q<=3;q++)for(int de=0;de<2;de++)for(int l0=0;l0<=3;l0++)for(int l1=0;l1<=3;l1++)for(int m=0;m<=3;m++)for(int tri=0;tri<4;tri++)for(int cross=0;cross<=1;cross++){
 if(cross&&(p||q))continue;int b0=l0+m+2*(tri&1)+cross,b1=l1+m+2*((tri>>1)&1)+cross;if(b0<3||b1<3||((tri&1)&&b0!=3)||((tri&2)&&b1!=3))continue;Graph g=core(p,q,de);leaves(g,0,l0);leaves(g,1,l1);for(int j=0;j<m;j++){int x=g.add();g.edge(0,x);g.edge(1,x);}for(int j=0;j<2;j++)if(tri>>j&1){int x=g.add(),y=g.add();g.edge(j,x);g.edge(j,y);g.edge(x,y);}if(cross){int x=g.add(),y=g.add();g.edge(0,x);g.edge(x,y);g.edge(y,1);}h.add(g);
 }h.report("both high finite");
 Counts o;
 for(int p=0;p<=3;p++)for(int q=1;q<=4;q++)for(int mark=0;mark<2;mark++)for(int ed=0;ed<2;ed++)for(int a=0;a<=3;a++)for(int b=0;b<=3;b++){
 Graph g;g.add();g.s=0;for(int i=0;i<p;i++){int x=g.add();g.edge(g.s,x);g.s=x;}int last=0,first=-1;for(int i=0;i<q;i++){int x=g.add();g.edge(last,x);last=x;if(i==0)first=x;}g.t=mark?first:last;g.nc=g.a.size();int u=g.add(),v=g.add();g.edge(0,u);g.edge(0,v);if(ed)g.edge(u,v);leaves(g,u,a);leaves(g,v,b);o.add(g);
 }o.report("one boundary");
 Counts sp;
 for(int p=0;p<=3;p++)for(int q=2;q<=4;q++)for(int l=2;l<=3;l++){
 Graph g;g.add();g.s=0;for(int i=0;i<p;i++){int x=g.add();g.edge(g.s,x);g.s=x;}int last=0;for(int i=0;i<q;i++){int x=g.add();g.edge(last,x);last=x;if(i==0)g.t=x;}g.nc=g.a.size();int u=g.add(),v=g.add();g.edge(0,u);g.edge(0,v);g.edge(u,v);leaves(g,last,l);sp.add(g);
 }sp.report("special tail");
}
