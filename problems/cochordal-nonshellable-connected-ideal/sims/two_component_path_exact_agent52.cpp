// Exact compressed two-path enumeration for the one-private-root case.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <set>
#include <tuple>
#include <unordered_set>
#include <vector>
using namespace std; using U=uint64_t;
int pc(U x){return __builtin_popcountll(x);} int low(U x){return __builtin_ctzll(x);}
int ebit[4][4],ep[6],eq[6];
int mark_edges(int m){int z=0;for(int e=0;e<6;e++)if((m>>ep[e]&1)&&(m>>eq[e]&1))z|=1<<e;return z;}
int comp(int E,int s){for(int old=-1;old!=s;){old=s;for(int e=0;e<6;e++)if(E>>e&1){int q=(1<<ep[e])|(1<<eq[e]);if(s&q)s|=q;}}return s;}
int verts(int E){int z=0;for(int e=0;e<6;e++)if(E>>e&1)z|=(1<<ep[e])|(1<<eq[e]);return z;}
int rootmask(int v,int C0){return (v==0?1:0)|(v==3?2:0)|((C0>>v&1)?4:0);}
struct Mask {int C0,single,n0,n1,m0,mb,mc; bool operator<(const Mask&x)const{return tie(C0,single,n0,n1,m0,mb,mc)<tie(x.C0,x.single,x.n0,x.n1,x.m0,x.mb,x.mc);}};
struct Path {vector<int> v;array<int,3> used;}; // v is sequence of core-label masks (7 bits), used counts internal attachments of 0,b,c.
int freeLabels[3]={0,5,6};
void gaps(const vector<int>&anchors,int i,vector<int>&v,const array<int,3>&used,vector<Path>&out){if(i==(int)anchors.size()){out.push_back({v,used});return;}for(int k=0;k<=2;k++){for(int z=0;z<k;z++)v.push_back(0);v.push_back(anchors[i]);gaps(anchors,i+1,v,used,out);for(int z=0;z<=k;z++)v.pop_back();}}
void anchor_sequences(int allow,int seen,array<int,3>&used,const array<int,3>&cap,vector<int>&anchors,int far,vector<Path>&out){
 if(seen==allow){anchors.push_back(far);vector<int> v={anchors[0]};gaps(anchors,1,v,used,out);anchors.pop_back();}
 for(int s=allow;s;s=(s-1)&allow){bool ok=true;int mask=0;for(int i=0;i<3;i++)if(s>>i&1){if(used[i]>=cap[i])ok=false;mask|=1<<freeLabels[i];}if(!ok)continue;for(int i=0;i<3;i++)if(s>>i&1)++used[i];anchors.push_back(mask);anchor_sequences(allow,seen|s,used,cap,anchors,far,out);anchors.pop_back();for(int i=0;i<3;i++)if(s>>i&1)--used[i];}
}
vector<Path> expand(const Mask&a,int j,const array<int,3>&cap){int nmask=j?a.n1:a.n0,ne=1<<(3*j),fa=(a.single>>j&1)?ne:2*ne,mid=4*ne;int near=nmask,far=1<<4,allow=0;int freeM[3]={a.m0,a.mb,a.mc};for(int i=0;i<3;i++){if(freeM[i]&ne)near|=1<<freeLabels[i];if(freeM[i]&fa)far|=1<<freeLabels[i];if(freeM[i]&mid)allow|=1<<i;}
 if(a.single>>j&1)return {{{near|far},{0,0,0}}};
 vector<Path> out;array<int,3>used={0,0,0};vector<int> anchors={near};anchor_sequences(allow,0,used,cap,anchors,far,out);return out;
}
struct Graph{int h,n;vector<U> adj;U all,R[3];vector<int> hit;vector<int> branch[2];
 Graph(int C0,const Path&A,const Path&B){h=A.v.size()+B.v.size();n=h+4;assert(n<64);all=(U(1)<<n)-1;adj.assign(n,0);hit.assign(n,0);for(int i=0;i<3;i++)edge(i,i+1);for(int i=0;i<4;i++)hit[i]=rootmask(i,C0);int off=4;for(int j=0;j<2;j++){auto&v=j?B.v:A.v;branch[j]=v;for(int i=0;i<(int)v.size();i++){if(i)edge(off+i-1,off+i);for(int p=0;p<4;p++)if(v[i]>>p&1)edge(p,off+i);hit[off+i]=(v[i]>>4)&7;}off+=v.size();}for(int q=0;q<3;q++){R[q]=0;for(int i=0;i<n;i++)if(hit[i]>>q&1)R[q]|=U(1)<<i;}}
 void edge(int u,int v){adj[u]|=U(1)<<v;adj[v]|=U(1)<<u;}
 bool connected(U S)const{if(!S)return false;U todo=S&-S,seen=0;while(todo){int x=low(todo);todo&=todo-1;seen|=U(1)<<x;todo|=adj[x]&S&~seen;}return seen==S;}
 bool good(U del)const{U S=all^del;return (S&R[0])&&(S&R[1])&&(S&R[2])&&connected(S);}
 bool small()const{for(int i=0;i<n;i++){if(hit[i]==7)return true;for(U s=adj[i];s;s&=s-1){int j=low(s);if((hit[i]|hit[j])==7)return true;for(U t=s&(s-1);t;t&=t-1){int k=low(t);if((hit[i]|hit[j]|hit[k])==7)return true;}}}return false;}
};
struct Hori{int p,u,v;};struct Vert{int p,q,u,e;};struct Tri{int m,e;};
struct Rel{int h,T=0,marks=0;array<U,4> mixed{};vector<Hori> hs;vector<Vert> vs;vector<Tri> fs;
 Rel(const Graph&g):h(g.h){for(int p=0;p<4;p++)for(int u=0;u<h;u++)for(int v=u+1;v<h;v++)if(g.good((U(1)<<p)|(U(1)<<(4+u))|(U(1)<<(4+v)))){hs.push_back({p,u,v});marks|=1<<p;mixed[p]|=(U(1)<<u)|(U(1)<<v);}
 for(int p=0;p<4;p++)for(int q=p+1;q<4;q++)for(int u=0;u<h;u++)if(g.good((U(1)<<p)|(U(1)<<q)|(U(1)<<(4+u)))){int e=ebit[p][q];vs.push_back({p,q,u,e});T|=e;marks|=(1<<p)|(1<<q);mixed[p]|=U(1)<<u;mixed[q]|=U(1)<<u;}
 for(int p=0;p<4;p++)if(g.good(15^(1<<p))){int M=15^(1<<p),E=mark_edges(M);fs.push_back({M,E});T|=E;marks|=M;}}
};
struct DSU{vector<int> p,sz,w;DSU(int n):p(n),sz(n,1),w(n){for(int i=0;i<n;i++)p[i]=i;}int find(int x){if(p[x]==x)return x;int a=p[x];p[x]=find(a);w[x]^=w[a];return p[x];}int join(int x,int y,int c){int a=find(x),b=find(y),z=w[x]^w[y]^c;if(a==b)return z;if(sz[a]<sz[b])swap(a,b);p[b]=a;w[b]=z;sz[a]+=sz[b];return 0;}};
struct Basis{int b[6]={},rank=0;void add(int x){for(int i=5;i>=0;i--)if(x>>i&1){if(b[i])x^=b[i];else{b[i]=x;++rank;return;}}}};
// Necessary tests from the relative-shellability compression theorem.
int testCM(const Rel&r){DSU d(4*r.h);Basis bas;auto id=[&](int p,int u){return p*r.h+u;};for(auto x:r.hs)bas.add(d.join(id(x.p,x.u),id(x.p,x.v),0));for(auto x:r.vs)bas.add(d.join(id(x.p,x.u),id(x.q,x.u),x.e));for(auto x:r.fs)bas.add(x.e);
 int M=r.marks,b1=pc(r.T)-pc(M);while(M){int C=comp(r.T,M&-M);M&=~C;++b1;int rep=-1;bool hori=false;for(int p=0;p<4;p++)if(C>>p&1)for(U s=r.mixed[p];s;s&=s-1){int a=d.find(id(p,low(s)));if(rep<0)rep=a;else if(rep!=a)return 1;}for(auto x:r.hs)if(C>>x.p&1){hori=true;break;}if(!hori)return 1;}
 // Link of each actual mark.
 for(int p=0;p<4;p++)if(r.marks>>p&1){DSU l(r.h+4);U V=r.mixed[p]<<4;for(int q=0;q<4;q++)if(r.T&ebit[p][q])V|=U(1)<<q;for(auto x:r.hs)if(x.p==p)l.join(4+x.u,4+x.v,0);for(auto x:r.vs){if(x.p==p)l.join(x.q,4+x.u,0);if(x.q==p)l.join(x.p,4+x.u,0);}for(auto x:r.fs)if(x.m>>p&1){int y=x.m^(1<<p);l.join(low(y),low(y&(y-1)),0);}if(!V)return 2;int a=l.find(low(V));for(U s=V;s;s&=s-1)if(l.find(low(s))!=a)return 2;}
 if(bas.rank!=b1)return 3;return 0;
}
struct State{int old=0,co=0;array<U,4> m{};bool operator==(const State&x)const{return old==x.old&&co==x.co&&m==x.m;}};
struct Hash{size_t operator()(const State&s)const{size_t h=s.old+16*s.co;for(U x:s.m)h^=x+0x9e3779b97f4a7c15ULL+(h<<6)+(h>>2);return h;}};
void sat(const Rel&r,State&s){for(;;){State t=s;for(auto x:r.hs)if(s.old>>x.p&1){U a=(U(1)<<x.u)|(U(1)<<x.v);if(s.m[x.p]&a)s.m[x.p]|=a;}for(auto x:r.vs)if((s.old>>x.p&1)&&(s.old>>x.q&1)){U b=U(1)<<x.u;bool a=s.m[x.p]&b,c=s.m[x.q]&b;if((a&&c)||((a||c)&&(s.co&x.e))){s.co|=x.e;s.m[x.p]|=b;s.m[x.q]|=b;}}for(auto x:r.fs)if((s.old&x.m)==x.m&&pc(s.co&x.e)>=2)s.co|=x.e;if(s==t)return;}}
bool shell_rec(const Rel&r,State s,unordered_set<State,Hash>&memo){sat(r,s);if(s.old==r.marks&&s.co==r.T&&s.m==r.mixed)return true;if(!memo.insert(s).second)return false;
 for(auto x:r.hs)if(!(s.old>>x.p&1)){State t=s;t.old|=1<<x.p;t.m[x.p]|=(U(1)<<x.u)|(U(1)<<x.v);if(shell_rec(r,t,memo))return true;}
 for(auto x:r.vs){int P=(1<<x.p)|(1<<x.q);if(pc(P&s.old)!=1)continue;int p=(s.old>>x.p&1)?x.p:x.q;if(!(s.m[p]>>x.u&1))continue;State t=s;t.old|=P;t.co|=x.e;t.m[x.p]|=U(1)<<x.u;t.m[x.q]|=U(1)<<x.u;if(shell_rec(r,t,memo))return true;}
 for(auto x:r.fs)if(pc(x.m&s.old)==2&&(x.e&s.co)){State t=s;t.old|=x.m;t.co|=x.e;if(shell_rec(r,t,memo))return true;}
 return false;
}
bool shell(const Rel&r){unordered_set<State,Hash>memo;return shell_rec(r,{},memo);}
U expanded=0,smallreject=0,repeatedreject=0,incfail=0,linkfail=0,rankfail=0,shelled=0,unresolved=0;int maxh=0;
void examine(const Mask&a,const Path&A,const Path&B){++expanded;Graph g(a.C0,A,B);maxh=max(maxh,g.h);if(g.small()){++smallreject;return;}Rel r(g);int count[6]={};for(auto x:r.vs)if(x.p==0)++count[low(x.e)];bool repeated=false;for(int e=0;e<6;e++)if(count[e]>=2)repeated=true;if(!repeated){++repeatedreject;return;}
 int t=testCM(r);if(t){if(t==1)++incfail;if(t==2)++linkfail;if(t==3)++rankfail;return;}
 if(shell(r)){++shelled;return;}++unresolved;cout<<"FAIL C0="<<a.C0<<" A=";for(int x:A.v)cout<<x<<",";cout<<" B=";for(int x:B.v)cout<<x<<",";cout<<" T="<<r.T<<" h="<<g.h<<" H/V/F="<<r.hs.size()<<"/"<<r.vs.size()<<"/"<<r.fs.size()<<"\n";cout.flush();}
int main(int argc,char**argv){int e=0;for(int p=0;p<4;p++)for(int q=p+1;q<4;q++){ebit[p][q]=ebit[q][p]=1<<e;ep[e]=p;eq[e]=q;++e;}if(argc<2){cerr<<"usage: path_exact masks.txt [start] [end]\n";return 2;}ifstream f(argv[1]);set<Mask>ms;int x[13];while(f>>x[0]){for(int i=1;i<13;i++)f>>x[i];ms.insert({x[0],x[1],x[2],x[3],x[4],x[5],x[6]});}int start=argc>2?atoi(argv[2]):0,end=argc>3?atoi(argv[3]):ms.size(),i=0;for(auto a:ms){if(i<start||i>=end){++i;continue;}int freeM[3]={a.m0,a.mb,a.mc};array<int,3>cap={3-(a.C0&1),2,3-pc(a.C0)};for(int k=0;k<3;k++)for(int j=0;j<2;j++){int ne=1<<(3*j),fa=(a.single>>j&1)?ne:ne*2;cap[k]-=pc(freeM[k]&(ne|fa));}auto A=expand(a,0,cap),B=expand(a,1,cap);for(auto&aa:A)for(auto&bb:B){bool ok=true;for(int k=0;k<3;k++)if(aa.used[k]+bb.used[k]>cap[k])ok=false;if(ok)examine(a,aa,bb);}if((i-start)%50==49)cerr<<"mask "<<i+1<<" expanded "<<expanded<<" unresolved "<<unresolved<<"\n";++i;}cerr<<"range "<<start<<" "<<end<<" masks "<<ms.size()<<" expanded "<<expanded<<" maxh "<<maxh<<" small "<<smallreject<<" repeat "<<repeatedreject<<" incidence "<<incfail<<" link "<<linkfail<<" rank "<<rankfail<<" shelled "<<shelled<<" unresolved "<<unresolved<<"\n";return unresolved?1:0;}
