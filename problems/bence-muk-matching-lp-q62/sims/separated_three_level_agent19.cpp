// Exact separated three-level witness. Two independent type-closure problems.
// Builds on Agent98's exact suffix-state census; no floating point.
#include <algorithm>
#include <array>
#include <cassert>
#include <iostream>
#include <fstream>
#include <queue>
#include <numeric>
#include <stdexcept>
#include <map>
#include <set>
#include <string>
#include <unordered_map>
#include <unordered_set>
#include <vector>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std; using boost::multiprecision::cpp_int;
using I=cpp_int; using U=uint64_t;
int r,n,Q,T; vector<int> u,x,y; int D;
void require(bool b){if(!b)throw runtime_error("certificate check failed");}
I choose(int a,int b){I z=1;for(int i=1;i<=b;i++)z=z*(a-i+1)/i;return z;}
int F(int s,int t){return s<0?-1:min(r,(t-s)/2);}
int G(int s,int t,int prev){return s<0?-1:max(-1,min(prev,t-2*s));}
int flag(int z,int v,int t){return z&&v>=0&&2*u[t]+v>t?(z==2||v>=u[t]?2:1):0;}
bool allowed(int s,int t){return s>=0&&3*s>t;}
bool valid(int s,int t){return s>=0&&s<=r&&s<=t&&s>=r-(n-t);}
// State at t: s(t), suffix minima for G(s), G(F(s)), G(G(s));
// seven ternary H flags (s,F,G,FF,FG,GF,GG); allowed flags for s,F,G.
using State=array<int,6>;
struct Hash{size_t operator()(const State& a)const{size_t h=0;for(int v:a)h=h*1000003u+v+1;return h;}};
int pow3[]={1,3,9,27,81,243,729};
State step(State a,int s,int t){int f=F(s,t),g=G(s,t,a[1]),gf=G(f,t,a[2]),gg=G(g,t,a[3]);int v[]={s,f,g,F(f,t),gf,F(g,t),gg};int z=0;for(int i=0;i<7;i++)z+=pow3[i]*flag(a[4]/pow3[i]%3,v[i],t);int b=a[5]|int(allowed(s,t))|int(allowed(f,t))*2|int(allowed(g,t))*4;return {s,g,gf,gg,z,b};}
int type(int m,int h,int f,int g){return m+T*(h+2*!f+4*!g);}

using Row=array<int,4>;
struct Data{map<Row,I> rows,lanes;I V=0,A=0;};
struct Leaf{int x,al,f,g;};
int p3(int x){return x<0?-1:__builtin_popcount(unsigned(x&7));}
int lane3(int x){return x>=0&&(x&7)==4?x:-1;}
Leaf leaf(State a,int sm,int fm,int gm){
 int h[7];for(int i=0;i<7;i++)h[i]=a[4]/pow3[i]%3==2;
 return {type(sm,h[0],h[1],h[2]),a[5]&1,
 (a[5]&2)?type(fm,h[1],h[3],h[4]):-1,
 (a[1]>=0&&(a[5]&4))?type(gm,h[2],h[5],h[6]):-1};
}
void finish(Data& d,State a,int t,int sm,int fm,int gm,const I&w,array<Leaf,3>*l){
 if(t){int f=F(a[0],t);for(int b=0;b<=1;b++){int s=a[0]-b;if(!valid(s,t-1))continue;State c=step(a,s,t-1);
 finish(d,c,t-1,sm+(b<<(t-1)),fm+((f-F(s,t-1))<<(t-1)),gm+((a[1]>=0&&c[1]>=0&&a[1]>c[1])<<(t-1)),w,l);}return;}
 Leaf z=leaf(a,sm,fm,gm);d.V+=w;if(z.al)d.A+=w;
 d.rows[{z.x,z.al,z.f,z.g}]+=w;
 if(l){int i=(sm&7)==1?0:(sm&7)==2?1:2;require((sm&7)==(1<<i));(*l)[i]=z;}
}
void prefix(Data&d,State a,int t,int sm,int fm,int gm,const I&w){
 if(t==3){if(a[0]!=1){finish(d,a,t,sm,fm,gm,w,nullptr);return;}
 array<Leaf,3> l;finish(d,a,t,sm,fm,gm,w,&l);
 d.lanes[{l[2].al?l[2].x:-1,lane3(l[0].f),lane3(l[1].f),lane3(l[1].g)}]+=w;return;}
 int f=F(a[0],t);for(int b=0;b<=1;b++){int s=a[0]-b;if(!valid(s,t-1))continue;State c=step(a,s,t-1);
 prefix(d,c,t-1,sm+(b<<(t-1)),fm+((f-F(s,t-1))<<(t-1)),gm+((a[1]>=0&&c[1]>=0&&a[1]>c[1])<<(t-1)),w);}
}
Data census(const vector<int>& profile){u=profile;Data d;unordered_map<State,I,Hash> cur,nxt;
 cur[step({r,r,r,r,1093,0},r,n)]=1;
 for(int t=n-1;t>=Q;t--){nxt.clear();for(const auto&[a,w]:cur)for(int b=0;b<=1;b++){int s=a[0]-b;if(valid(s,t))nxt[step(a,s,t)]+=w;}cur.swap(nxt);}
 for(const auto&[a,w]:cur)prefix(d,a,Q,0,0,0,w);
 require(d.V==choose(n,r));require(d.A*(r+1)==d.V*r);
 I sum=0;for(auto&[z,w]:d.lanes)sum+=w;require(sum==choose(n-3,r-1));
 return d;
}
struct E{int v,rev;I cap,orig;};
struct Network{vector<vector<E>> a;vector<int>lev,it;Network(int n):a(n){}
 void add(int v,int w,I c){E x{w,int(a[w].size()),c,c},y{v,int(a[v].size()),0,0};a[v].push_back(x);a[w].push_back(y);}
 bool bfs(int s,int t){lev.assign(a.size(),-1);lev[s]=0;vector<int>q{s};for(size_t i=0;i<q.size();i++)for(const E&e:a[q[i]])if(e.cap>0&&lev[e.v]<0){lev[e.v]=lev[q[i]]+1;q.push_back(e.v);}return lev[t]>=0;}
 I dfs(int v,int t,I w){if(v==t)return w;for(int &i=it[v];i<(int)a[v].size();i++){E&e=a[v][i];if(e.cap>0&&lev[e.v]==lev[v]+1){I f=dfs(e.v,t,min(w,e.cap));if(f>0){e.cap-=f;a[e.v][e.rev].cap+=f;return f;}}}return 0;}
 I flow(int s,int t,I inf){I f=0;while(bfs(s,t)){it.assign(a.size(),0);while(true){I g=dfs(s,t,inf);if(g==0)break;f+=g;}}I cut=0;vector<I>bal(a.size());
 for(int v=0;v<(int)a.size();v++)for(const E&e:a[v])if(e.orig>0){const E&back=a[e.v][e.rev];require(e.cap>=0&&back.cap>=0&&e.cap+back.cap==e.orig);bal[v]-=back.cap;bal[e.v]+=back.cap;if(lev[v]>=0&&lev[e.v]<0)cut+=e.orig;}
 for(int v=0;v<(int)a.size();v++)require(bal[v]==(v==s?-f:v==t?f:I(0)));require(cut==f);return f;}
};
template<class F> void order(F f){for(int i=0;i<8*T;i++){for(int j=0;j<Q+3;j++)if(!(i>>j&1))f(i,i|(1<<j));
 for(int j=1;j<Q;j++)if((i>>j&1)&&!(i>>(j-1)&1))f(i,i^(3<<(j-1)));}}
void check_order(const vector<int>&z){require(z.size()==size_t(8*T));for(int b:z)require(b==0||b==1);order([&](int a,int b){require(z[a]<=z[b]);});}
bool sel(const vector<int>&z,int i){return i>=0&&z[i];}
using Pair=array<int,2>;
vector<int> closure(const Data&d,bool high){
 vector<I>gain(8*T);map<Pair,I>loss;
 auto add=[&](int a,int b,const I&w){if(a<0&&b<0)return;if(a==b)b=-1;if(a>b)swap(a,b);loss[{a,b}]+=w;};
 if(high){for(const auto&[z,w]:d.rows){auto[x,a,f,g]=z;if(a&&p3(x)>=2)gain[x]+=w;if(a&&p3(x)==0)add(p3(f)>=2?f:-1,p3(g)>=2?g:-1,w);}}
 else for(const auto&[z,w]:d.lanes){auto[b,f,f2,g2]=z;if(b>=0)gain[b]+=w;add(f,-1,w);add(f2,g2,w);}
 int N=8*T,s=N+loss.size(),t=s+1;I inf=3*d.V+1,tot=0;Network net(t+1);
 for(int i=0;i<N;i++)if(gain[i]>0){net.add(s,i,gain[i]);tot+=gain[i];}
 order([&](int a,int b){net.add(a,b,inf);});
 int k=N;for(const auto&[z,w]:loss){net.add(k,t,w);for(int a:z)if(a>=0)net.add(a,k,inf);k++;}
 I f=net.flow(s,t,inf);vector<int> z(N);for(int i=0;i<N;i++)z[i]=net.lev[i]>=0;check_order(z);
 I val=0;for(int i=0;i<N;i++)if(z[i])val+=gain[i];for(const auto&[a,w]:loss)if(sel(z,a[0])||sel(z,a[1]))val-=w;
 require(val==tot-f);return z;
}
struct High{I H=0,Z=0;I value()const{return H-Z;}};
struct Lane{I B=0,C=0,D=0;I value()const{return B-C-D;}};
High high_count(const Data&d,const vector<int>&z){check_order(z);High h;for(const auto&[a,w]:d.rows){auto[x,al,f,g]=a;
 if(al&&p3(x)>=2&&sel(z,x))h.H+=w;
 if(al&&p3(x)==0&&((p3(f)>=2&&sel(z,f))||(p3(g)>=2&&sel(z,g))))h.Z+=w;}return h;}
Lane lane_count(const Data&d,const vector<int>&z){check_order(z);Lane l;for(const auto&[a,w]:d.lanes){auto[b,f,f2,g2]=a;bool B=sel(z,b),F=sel(z,f),P=sel(z,f2)||sel(z,g2);require(!F||P);
 if(B&&!P)l.B+=w;if(!B&&P)l.C+=w;if(!B&&F)l.D+=w;}return l;}
// Independent literal controls: construct shifted path types using direct
// prefix arrays, use all literal pairs and all disjoint triples, not census.
using Path=vector<int>;
Path path(unsigned m){Path p(n+1);for(int t=1;t<=n;t++)p[t]=p[t-1]+((m>>(t-1))&1);return p;}
Path directF(const Path&p){if(p.empty())return {};Path q(n+1);for(int t=0;t<=n;t++)q[t]=F(p[t],t);return q;}
Path directG(const Path&p){if(p.empty())return {};Path q(n+1);int v=r;for(int t=n;t>=0;t--){v=min(v,t-2*p[t]);q[t]=v;}if(v<0)return {};return q;}
bool directH(const Path&p,const vector<int>&u){if(p.empty())return false;bool hit=false;for(int t=0;t<=n;t++){if(2*u[t]+p[t]<=t)return false;if(p[t]>=u[t])hit=true;}return hit;}
bool directA(const Path&p){for(int t=0;t<=n;t++)if(3*p[t]>t)return true;return false;}
int directType(const Path&p,const vector<int>&u){int m=0;for(int t=1;t<=Q;t++)m|=(p[t]-p[t-1])<<(t-1);return type(m,directH(p,u),directH(directF(p),u),directH(directG(p),u));}
bool pairF(const Path&p,const Path&q){for(int t=0;t<=n;t++)if(2*p[t]+q[t]>t)return false;return true;}
bool pairP(const Path&p,const Path&q){return pairF(p,q)||pairF(q,p);}
void literal_control(const vector<int>&u3,const vector<int>&u2,const vector<int>&z3,const vector<int>&z2,const High&h,const Lane&l,const I&S){
 if(r>4)return;unsigned N=1u<<n;vector<unsigned> masks,H,B;vector<Path> paths(N);vector<int>weights(N,-1),isH(N),isB(N),allowed(N);
 for(unsigned m=0;m<N;m++)if(__builtin_popcount(m)==r){masks.push_back(m);paths[m]=path(m);allowed[m]=directA(paths[m]);if(allowed[m]&&__builtin_popcount(m&7)>=2&&sel(z3,directType(paths[m],u3))){isH[m]=1;H.push_back(m);}if(allowed[m]&&(m&7)==4&&sel(z2,directType(paths[m],u2))){isB[m]=1;B.push_back(m);}}
 I Z=0,bc=0,cc=0,dc=0,total=0;
 for(unsigned m:masks){bool z=false;for(unsigned p:H)if(pairP(paths[m],paths[p])){z=true;break;}if(z&&allowed[m])Z++;
 int k=__builtin_popcount(m&7);bool hi=k>=2;
 if(k==1){unsigned tail=m&~7u,a=tail|4,b=tail|2,c=tail|1;bool F=false,P=false;for(unsigned p:B){F|=pairF(paths[p],paths[c]);P|=pairP(paths[p],paths[b]);}
 require(!F||P);if(m==a&&isB[a]&&!P)bc++;if(m==a&&!isB[a]&&P)cc++;if(m==a&&!isB[a]&&F)dc++;
 hi=(m==a?isB[a]&&!P:m==b?isB[a]||!P:isB[a]||!F);}
 int w=!allowed[m]||z?0:isH[m]?3:hi?2:1;require(!isH[m]||w==3);weights[m]=w;total+=w;}
 require(I(H.size())==h.H&&Z==h.Z&&bc==l.B&&cc==l.C&&dc==l.D&&total==S);
 for(unsigned a:masks){for(int t=1;t<n;t++)if((a>>t&1)&&!(a>>(t-1)&1))require(weights[a]<=weights[a^(3u<<(t-1))]);
 for(unsigned b:masks)if(pairP(paths[a],paths[b]))require(weights[a]+weights[b]<=3);
 unsigned rem=(N-1)^a;for(unsigned b=rem;b;b=(b-1)&rem)if(__builtin_popcount(b)==r){unsigned rest=rem^b;for(unsigned c=rest;c;c=(c-1)&rest)if(__builtin_popcount(c)==r)require(weights[a]+weights[b]+weights[c]<=6);}}
 cout<<"LITERAL CONTROL PASS rank "<<r<<" subsets "<<masks.size()<<"\n";
}
vector<int> profile(){vector<int>v(n+1);for(int t=0;t<=n;t++)require(bool(cin>>v[t])&&3*v[t]>t&&v[t]<=r+1);return v;}
vector<int> bits(){vector<int>v(8*T);for(int&i:v)require(bool(cin>>i));check_order(v);return v;}
void print_vec(ostream&out,const vector<int>&v){for(int x:v)out<<x<<" ";out<<"\n";}
int main(int argc,char**argv){
 require(bool(cin>>r>>Q)&&r>=1&&r<=60);n=3*r+1;require(Q>=3&&Q<=min(10,n));T=1<<Q;
 string mode=argc>1?argv[1]:"verify";vector<int>u3=profile(),u2=mode=="scan"?u3:profile();
 Data d3=census(u3),d2=u2==u3?d3:census(u2);require(d2.V==d3.V&&d2.A==d3.A);
 vector<int>z3,z2;
 if(mode=="verify"){z3=bits();z2=bits();}else if(mode=="scan"||mode=="solve"){z3=closure(d3,true);z2=closure(d2,false);}else require(false);
 High h=high_count(d3,z3);Lane l=lane_count(d2,z2);I U=d3.V-choose(n-2,r),H2=U+l.value(),S=d3.A+H2+h.value(),gap=S-3*U;
 cout<<"rank "<<r<<" Q "<<Q<<"\nV "<<d3.V<<"\nA "<<d3.A<<"\nU "<<U<<"\nH "<<h.H<<"\nZ "<<h.Z<<"\nB "<<l.B<<"\nC "<<l.C<<"\nD "<<l.D<<"\nH2 "<<H2<<"\nS "<<S<<"\ngap "<<gap<<"\n";
 cout<<"HIGH_VALUE "<<h.value()<<"\nLANE_VALUE "<<l.value()<<"\n";
 literal_control(u3,u2,z3,z2,h,l,S);
 if(mode=="solve"&&argc>2){ofstream f(argv[2]);require(bool(f));f<<r<<" "<<Q<<"\n";print_vec(f,u3);print_vec(f,u2);print_vec(f,z3);print_vec(f,z2);}
 if(mode=="verify"&&argc>2&&string(argv[2])=="positive")require(gap>0);
}
