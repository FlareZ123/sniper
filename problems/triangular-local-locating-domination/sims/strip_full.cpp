// Exact strip certificate using all binary assignments of a normal column's union of radius-two balls.
// Compile: g++ -O3 -std=c++17 strip_full.cpp -o strip_full
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <deque>
#include <fstream>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <unordered_map>
#include <vector>
using namespace std;using U=uint64_t;using I=int64_t;using Pt=pair<int,int>;
const int MAXW=9;int W,H,K,T,B;
struct Tile{int mask,cost;};vector<Tile>tiles;vector<int>E(1<<19,-1);
vector<Pt>P,Q;map<Pt,int>id,qid;
int dist(Pt p){auto[x,y]=p;return max({abs(x),abs(y),abs(x-y)});}
using Bits=vector<U>;
map<Pt,vector<Bits>>comp;Bits ALL;array<int,MAXW> col;
vector<U> maskKnown;vector<vector<U>> placed;
unordered_map<U,int> seenPatterns;
vector<U>patterns;vector<int>cost;
int sig(int m,const vector<int>&v){int z=0;for(int j=0;j<(int)v.size();++j)z|=((m>>v[j])&1)<<j;return z;}
void prep(int dy){Pt d{0,dy};if(comp.count(d))return;vector<int>A,C;for(auto[x,y]:P){auto it=id.find({x,y-dy});if(it!=id.end()){A.push_back(id[{x,y}]);C.push_back(it->second);}}
 vector<Bits>q(T+1,Bits(B));if(A.empty()){for(auto&b:q)b=ALL;comp[d]=move(q);return;}vector<Bits>buckets(1<<A.size(),Bits(B));for(int i=0;i<T;++i)buckets[sig(tiles[i].mask,C)][i/64]|=U(1)<<(i%64);
 for(int i=0;i<T;++i){q[i]=buckets[sig(tiles[i].mask,A)];q[i][T/64]|=U(1)<<(T%64);}q[T]=ALL;comp[d]=move(q);
}
void intersect(Bits&x,const Bits&y){for(int j=0;j<B;++j)x[j]&=y[j];}
int extract(U m,int y){int r=0;for(int j=0;j<19;++j){auto[x,z]=P[j];r|=((m>>qid.at({x,z+y}))&1)<<j;}return r;}
vector<U> constraints;
void init(const char*fname){ifstream f(fname);int n;f>>n;assert(f&&n==19);for(int x=-2;x<=2;++x)for(int y=-2;y<=2;++y)if(dist({x,y})<=2){id[{x,y}]=P.size();P.emplace_back(x,y);}assert(P.size()==19);int m,e;while(f>>m>>e){assert(e>=0&&m>=0&&m<(1<<19)&&E[m]<0);E[m]=e;if(e<H)tiles.push_back({m,e});}T=tiles.size();tiles.push_back({-1,H});B=(T+1+63)/64;ALL.assign(B,~U(0));if((T+1)%64)ALL.back()=(U(1)<<((T+1)%64))-1;
 for(int dy=1;dy<W;++dy)prep(dy);for(int x=-2;x<=2;++x)for(int y=-2;y<W+2;++y){bool yes=false;for(int k=0;k<W;++k)yes|=id.count({x,y-k});if(yes){qid[{x,y}]=Q.size();Q.emplace_back(x,y);}}assert(Q.size()<64);maskKnown.resize(W);placed.assign(W,vector<U>(T));
 for(int k=0;k<W;++k)for(int j=0;j<19;++j){auto[x,y]=P[j];U bit=U(1)<<qid.at({x,y+k});maskKnown[k]|=bit;for(int t=0;t<T;++t)if(tiles[t].mask>>j&1)placed[k][t]|=bit;}
 set<Pt>ball;ball.insert({0,0});vector<Pt>dirs{{1,0},{1,1},{0,1},{-1,0},{-1,-1},{0,-1}};for(auto d:dirs)ball.insert(d);vector<set<Pt>>temp{ball};for(int d=0;d<3;++d){auto[dx,dy]=dirs[d];set<Pt>s=ball;for(auto[x,y]:ball){Pt p{x+dx,y+dy};if(s.count(p))s.erase(p);else s.insert(p);}s.insert({0,0});s.insert({dx,dy});temp.push_back(s);}set<U> c;for(auto[x,y]:Q)for(auto&t:temp){bool yes=true;U m=0;for(auto[a,b]:t){auto z=qid.find({x+a,y+b});if(z==qid.end()){yes=false;break;}m|=U(1)<<z->second;}if(yes)c.insert(m);}constraints.assign(c.begin(),c.end());
 cout<<"tiles "<<T<<" W "<<W<<" H "<<H<<" K "<<K<<" cells "<<Q.size()<<" constraints "<<constraints.size()<<endl;}
long long complete=0;
void emit(U ones,U known){++complete;U free=((U(1)<<Q.size())-1)&~known;for(U f=free;;f=(f-1)&free){U z=ones|f;if(!seenPatterns.count(z)){bool ok=true;for(U c:constraints)if(!(z&c)){ok=false;break;}if(ok){int high=0,sum=0;for(int y=0;y<W;++y){int e=E[extract(z,y)];if(e<0){ok=false;break;}high+=e>=H;sum+=e;}if(ok&&high<=K){seenPatterns.emplace(z,patterns.size());patterns.push_back(z);cost.push_back(sum);if(patterns.size()>4000000){cerr<<"CAP patterns"<<endl;exit(2);}}}}if(!f)break;}}
void enumer(int r,int wild,U ones,U known){if(r==W){emit(ones,known);return;}Bits q=ALL;for(int j=0;j<r;++j)if(col[j]<T)intersect(q,comp[{0,r-j}][col[j]]);if(wild==K)q[T/64]&=~(U(1)<<(T%64));for(int j=0;j<B;++j){U x=q[j];while(x){int i=j*64+__builtin_ctzll(x);x&=x-1;col[r]=i;if(i==T)enumer(r+1,wild+1,ones,known);else enumer(r+1,wild,ones|placed[r][i],known|maskKnown[r]);}}}
struct Edge{int v;unsigned char d;};
// Factor transition edges through overlap-signature buckets. d=1..5 means d-1 heavy columns.
vector<vector<Edge>>adj;int N;
U project(U m,const vector<int>&inds){U z=0;for(size_t j=0;j<inds.size();++j)z|=((m>>inds[j])&1)<<j;return z;}
void graph(){N=patterns.size();seenPatterns.clear();seenPatterns.rehash(0);adj.resize(N);for(int d=1;d<=5;++d){vector<int>A,C;for(auto[x,y]:Q){auto it=qid.find({x-d,y});if(it!=qid.end()){A.push_back(qid[{x,y}]);C.push_back(it->second);}}unordered_map<U,int>ids;ids.reserve(N/3+10);for(int v=0;v<N;++v){U s=project(patterns[v],C);auto[it,fresh]=ids.emplace(s,adj.size());if(fresh)adj.emplace_back();adj[it->second].push_back({v,0});}long long arcs=0;for(int u=0;u<N;++u){U s=project(patterns[u],A);auto it=ids.find(s);if(it!=ids.end()){adj[u].push_back({it->second,(unsigned char)d});++arcs;}}cout<<"gap "<<d-1<<" overlap "<<A.size()<<" buckets "<<ids.size()<<" outgoing "<<arcs<<endl;}cout<<"graph nodes "<<adj.size()<<endl;}
bool check(int target){int M=adj.size();vector<I>h(M);vector<int>pred(M,-1);vector<unsigned char>predD(M),inq(M,1);deque<int>q;for(int i=0;i<M;++i)q.push_back(i);long long steps=0,relax=0,last=0;int heavy=(K+1)*H;assert(target<=heavy);
 auto wt=[&](int v,int d)->I{return d?I(d-1)*(heavy-target):cost[v]-target;};
 auto cycle=[&](){vector<unsigned char>mark(M);vector<int>path;for(int u=0;u<M;++u){if(mark[u]||pred[u]<0)continue;int v=u;path.clear();while(v>=0&&!mark[v]){mark[v]=1;path.push_back(v);v=pred[v];}if(v>=0&&mark[v]==1){I val=0;int l=0,z=v;do{val+=wt(z,predD[z]);l+=predD[z]?predD[z]-1:1;z=pred[z];}while(z!=v);if(val<0){cout<<"NEG "<<target<<" cols "<<l<<" cost "<<val<<" raw "<<val+I(target)*l<<endl;return true;}}for(int z:path)mark[z]=2;}return false;};
 while(!q.empty()){int u=q.front();q.pop_front();inq[u]=0;++steps;for(auto e:adj[u]){I x=h[u]+wt(e.v,e.d);if(x<h[e.v]){h[e.v]=x;pred[e.v]=u;predD[e.v]=e.d;++relax;if(!inq[e.v]){inq[e.v]=1;if(!q.empty()&&h[e.v]<h[q.front()])q.push_front(e.v);else q.push_back(e.v);}}}if(relax-last>=2000000||steps%2000000==0){last=relax;if(cycle())return false;}}
 for(int u=0;u<M;++u)for(auto e:adj[u])assert(h[e.v]<=h[u]+wt(e.v,e.d));cout<<"PASS "<<target<<" min "<<*min_element(h.begin(),h.end())<<" max "<<*max_element(h.begin(),h.end())<<" steps "<<steps<<" relax "<<relax<<endl;return true;}
int main(int argc,char**argv){assert(argc>=5);W=atoi(argv[1]);H=atoi(argv[2]);K=atoi(argv[3]);assert(W>=1&&W<=MAXW&&K>=0&&K<W);init(argv[4]);enumer(0,0,0,0);cout<<"patterns "<<patterns.size()<<" completed "<<complete<<endl;graph();if(argc>5)for(int i=5;i<argc;++i)check(atoi(argv[i]));else{int lo=0,hi=min(536*W,(K+1)*H)+1;while(lo+1<hi){int m=(lo+hi)/2;if(check(m))lo=m;else hi=m;}cout<<"LOWER "<<lo<<"/"<<W<<endl;}}
