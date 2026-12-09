// Exact finite-field line-multiset lifting certificate; C++17.
// Compile g++ -O3 -std=c++17 file.cpp -o check; run check p t zcount.
#include <algorithm>
#include <array>
#include <cassert>
#include <functional>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <set>
#include <string>
#include <unordered_map>
#include <vector>
using namespace std;
using V=array<int,3>; using U=uint64_t; using A=vector<int>;
struct F {
 int p; int md(int x) const {x%=p;return x<0?x+p:x;}
 int inv(int x)const {for(int i=1;i<p;i++)if(md(x*i)==1)return i;assert(false);return 0;}
 V cross(V a,V b)const{return {md(a[1]*b[2]-a[2]*b[1]),md(a[2]*b[0]-a[0]*b[2]),md(a[0]*b[1]-a[1]*b[0])};}
 int dot(V a,V b)const{return md(a[0]*b[0]+a[1]*b[1]+a[2]*b[2]);}
 V norm(V a)const{for(int j=0;j<3;j++)if(md(a[j])){int t=inv(md(a[j]));for(int&i:a)i=md(i*t);return a;}assert(false);return a;}
 vector<V> dirs()const{vector<V>d={{1,0,0},{0,1,0},{0,0,1}};for(int a=-1;a<=1;a++)for(int b=-1;b<=1;b++)for(int c=-1;c<=1;c++){
 V v={a,b,c};int first=0,k=0;for(int x:v)if(x){if(!first)first=x;k++;}if(first==1&&k>=2)d.push_back(norm(v));}assert(d.size()==13);return d;}
 vector<V> points()const{vector<V>P;for(int a=0;a<p;a++)for(int b=0;b<p;b++)for(int c=0;c<p;c++){V v={a,b,c};if(v!=V{0,0,0}&&norm(v)==v)P.push_back(v);}assert(P.size()==size_t(p*p+p+1));return P;}
};
vector<A> perms(A a){sort(a.begin(),a.end());vector<A>out;do{out.push_back(a);}while(next_permutation(a.begin(),a.end()));return out;}
vector<A> marginals(F f,int r,bool signs){vector<A>out;A a(r,0);function<void(int,int)> rec=[&](int i,int lo){if(i==r){A best=a;for(int s:{1,-1}){if(s==-1&&!signs)continue;for(int t=0;t<f.p;t++){A b=a;for(int&x:b)x=f.md(s*x+t);sort(b.begin(),b.end());best=min(best,b);}}if(best==a)out.push_back(a);return;}for(int x=lo;x<f.p;x++){a[i]=x;rec(i+1,x);}};rec(0,0);return out;}
struct Geometry{
 F f;vector<V>D,Z;vector<int>order;vector<array<int,2>>sources;vector<V>E;bool edge0[13][13]{};bool edge[13][13]{};
 Geometry(F f_,vector<V> z):f(f_),D(f.dirs()),Z(move(z)){
 vector<int>Vtx;for(int i=0;i<13;i++){if(find(Z.begin(),Z.end(),D[i])==Z.end())Vtx.push_back(i);for(int j=0;j<13;j++){edge0[i][j]=(i!=j);for(V v:Z)if(f.dot(f.cross(D[i],D[j]),v)==0)edge0[i][j]=false;}}
 auto make_order=[&](vector<int>S){vector<array<int,2>>src(3,{-1,-1});while(S.size()<Vtx.size()){int best=-1,bscore=-1;array<int,2>bs={-1,-1};for(int h:Vtx){if(find(S.begin(),S.end(),h)!=S.end())continue;int score=0;for(int i:S)score+=edge0[h][i];if(score<bscore)continue;for(int i=0;i<(int)S.size();i++)for(int j=i+1;j<(int)S.size();j++)if(edge0[h][S[i]]&&edge0[h][S[j]]&&f.dot(f.cross(D[S[i]],D[S[j]]),D[h])){if(score>bscore||best<0){best=h;bscore=score;bs={i,j};}}}if(best<0)break;S.push_back(best);src.push_back(bs);}return pair{S,src};};
 if(Z.empty()){auto q=make_order({0,1,2});order=q.first;sources=q.second;}
 else {for(int i:Vtx)for(int j:Vtx)for(int k:Vtx){if(!(i<j&&j<k&&edge0[i][j]&&edge0[i][k]&&edge0[j][k]&&f.dot(f.cross(D[i],D[j]),D[k])))continue;auto q=make_order({i,j,k});if(q.first.size()>order.size()){order=q.first;sources=q.second;}if(order.size()==Vtx.size())goto done;}}
 done: if(order.size()!=Vtx.size()){order.clear();return;}V a=D[order[0]],b=D[order[1]],c=D[order[2]];int iv=f.inv(f.dot(f.cross(a,b),c));vector<V>dual={f.cross(b,c),f.cross(c,a),f.cross(a,b)};for(auto&v:dual)for(auto&x:v)x=f.md(x*iv);for(int i:order)E.push_back({f.dot(dual[0],D[i]),f.dot(dual[1],D[i]),f.dot(dual[2],D[i])});assert(E[0]==(V{1,0,0})&&E[1]==(V{0,1,0})&&E[2]==(V{0,0,1}));for(int i=0;i<(int)order.size();i++)for(int j=0;j<(int)order.size();j++)edge[i][j]=edge0[order[i]][order[j]];
 }
};
struct Solver{
 F f;int r,M;Geometry g;int pw[7],pivot[13],other[13][2],weights[13][13][49]{};int table[13][7][7]{};U assigned[13]{};vector<array<U,13>>lifts;vector<unordered_map<U,vector<U>>>cache;uint64_t axes=0,leaves=0,nodes=0,bad=0;bool stop=false;
 Solver(F f_,int r_,vector<V>Z):f(f_),r(r_),g(f_,Z){M=g.order.size();if(!M)return;cache.resize(M);pw[0]=1;for(int i=1;i<f.p;i++)pw[i]=pw[i-1]*(r+1);for(int j=0;j<M;j++){V e=g.E[j];pivot[j]=0;while(!e[pivot[j]])pivot[j]++;int k=0;for(int i=0;i<3;i++)if(i!=pivot[j])other[j][k++]=i;for(int h=0;h<M;h++){V L=f.cross(e,g.E[h]);for(int a=0;a<f.p;a++)for(int b=0;b<f.p;b++){V v={0,0,0};v[other[j][0]]=a;v[other[j][1]]=b;weights[j][h][a*f.p+b]=pw[f.dot(v,L)];}}if(j>=3){auto[i,h]=g.sources[j];V L=f.cross(e,g.E[i]),R=f.cross(e,g.E[h]);for(int a=0;a<f.p;a++)for(int b=0;b<f.p;b++){V v={0,0,0};v[other[j][0]]=a;v[other[j][1]]=b;table[j][f.dot(v,L)][f.dot(v,R)]=a*f.p+b;}}}}
 int sig(int j,U X,int h)const{int s=0;while(X){int k=__builtin_ctzll(X);X&=X-1;s+=weights[j][h][k];}return s;}
 U project(int j,const vector<V>&P)const{U s=0;V e=g.E[j];int iv=f.inv(e[pivot[j]]);for(V v:P){int a=f.md(v[other[j][0]]-e[other[j][0]]*iv*v[pivot[j]]),b=f.md(v[other[j][1]]-e[other[j][1]]*iv*v[pivot[j]]);s|=U(1)<<(a*f.p+b);}return s;}
 U pairmask(const A&a,const A&b)const{U s=0;for(int i=0;i<r;i++)s|=U(1)<<(a[i]*f.p+b[i]);return s;}
 A decode(int s)const{A a;for(int v=0;v<f.p;v++){int c=s%(r+1);s/=(r+1);while(c--)a.push_back(v);}assert(a.size()==size_t(r));return a;}
 const vector<U>& candidates(int j,int A0,int B0){U key=(U(A0)<<32)|unsigned(B0);auto it=cache[j].find(key);if(it!=cache[j].end())return it->second;A a=decode(A0),b=decode(B0);vector<U>C;do{U x=0;for(int i=0;i<r;i++)x|=U(1)<<table[j][a[i]][b[i]];if(__builtin_popcountll(x)==r)C.push_back(x);}while(next_permutation(b.begin(),b.end()));sort(C.begin(),C.end());C.erase(unique(C.begin(),C.end()),C.end());return cache[j].emplace(key,move(C)).first->second;}
 void print_bad(){cerr<<"BAD p="<<f.p<<" r="<<r<<" Z=";for(auto v:g.Z)cerr<<"("<<v[0]<<","<<v[1]<<","<<v[2]<<")";cerr<<"\n";for(int j=0;j<M;j++){V e=g.E[j];cerr<<"dir "<<e[0]<<","<<e[1]<<","<<e[2]<<" lines ";U x=assigned[j];while(x){int k=__builtin_ctzll(x);x&=x-1;cerr<<"("<<k/f.p<<","<<k%f.p<<")";}cerr<<"\n";}}
 void dfs(int j,U mask){if(stop)return;nodes++;if(j==M){leaves++;if(!mask){bad++;stop=true;print_bad();}return;}auto[i,k]=g.sources[j];int A0=sig(i,assigned[i],j),B0=sig(k,assigned[k],j);
 auto negsig=[&](int s){int t=0;for(int v=0;v<f.p;v++){int c=s%(r+1);s/=(r+1);t+=c*pw[f.md(-v)];}return t;};A0=negsig(A0);B0=negsig(B0);
 const auto&C=candidates(j,A0,B0);for(U x:C){bool ok=true;for(int h=0;h<j;h++)if(g.edge[j][h]&&h!=i&&h!=k&&sig(j,x,h)!=negsig(sig(h,assigned[h],j))){ok=false;break;}if(!ok)continue;assigned[j]=x;U next=0,tmp=mask;while(tmp){int h=__builtin_ctzll(tmp);tmp&=tmp-1;if(lifts[h][j]==x)next|=U(1)<<h;}dfs(j+1,next);if(stop)return;}}
 void run(){if(!M){cerr<<"NO GEOMETRIC SEED\n";stop=true;bad++;return;}if(r==1){return;}auto marg=marginals(f,r,g.Z.empty());vector<vector<A>> ps;for(auto a:marg)ps.push_back(perms(a));for(int ix=0;ix<(int)marg.size();ix++)for(int iy=0;iy<(int)marg.size();iy++)for(int iz=0;iz<(int)marg.size();iz++){
 if(g.Z.empty()&&!(ix<=iy&&iy<=iz))continue;const A&x=marg[ix];for(const A&y:ps[iy]){U xy=pairmask(x,y);if(__builtin_popcountll(xy)!=r)continue;for(const A&z:ps[iz]){U xz=pairmask(x,z);if(__builtin_popcountll(xz)!=r)continue;for(const A&zp:ps[iz]){U yz=pairmask(y,zp);if(__builtin_popcountll(yz)!=r)continue;axes++;assigned[0]=yz;assigned[1]=xz;assigned[2]=xy;lifts.clear();for(const A&zz:ps[iz])if(pairmask(x,zz)==xz&&pairmask(y,zz)==yz){vector<V>P;for(int i=0;i<r;i++)P.push_back({x[i],y[i],zz[i]});array<U,13>L{};for(int j=0;j<M;j++)L[j]=project(j,P);if(find(lifts.begin(),lifts.end(),L)==lifts.end())lifts.push_back(L);}assert(lifts.size()<64);dfs(3,(U(1)<<lifts.size())-1);if(stop)return;}}}}
 }
};
int main(int argc,char**argv){if(argc!=4){cerr<<"usage p r zcount\n";return 2;}F f{stoi(argv[1])};int r=stoi(argv[2]),k=stoi(argv[3]);if((f.p!=5&&f.p!=7)||r<1||r>4||k<0||k>3)return 2;auto pts=f.points();vector<V>Z;uint64_t cases=0,axes=0,leaves=0,nodes=0;bool bad=false;auto start=chrono::steady_clock::now();function<void(int)>rec=[&](int i){if(bad)return;if((int)Z.size()==k){Solver s(f,r,Z);s.run();cases++;axes+=s.axes;leaves+=s.leaves;nodes+=s.nodes;if(s.bad){bad=true;return;}if(cases%100==0)cerr<<"cases="<<cases<<" axes="<<axes<<" leaves="<<leaves<<"\n";return;}for(int j=i;j<(int)pts.size();j++){Z.push_back(pts[j]);rec(j+1);Z.pop_back();if(bad)return;}};rec(0);cout<<"p="<<f.p<<" r="<<r<<" z="<<k<<" cases="<<cases<<" axes="<<axes<<" nodes="<<nodes<<" leaves="<<leaves<<" bad="<<bad<<" secs="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<"\n";return bad;}
