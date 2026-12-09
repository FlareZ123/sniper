// Exact maximum-support census for heterogeneous matching modules.
#include <cassert>
#include <cstdint>
#include <iostream>
#include <random>
#include <set>
#include <vector>
using U=uint64_t;
using Adj=std::vector<U>;
using Sets=std::set<U>;
int pop(U x){return __builtin_popcountll(x);}
int low(U x){return __builtin_ctzll(x);}
void add(Adj &a,int i,int j){a[i]|=U(1)<<j;a[j]|=U(1)<<i;}
Adj input(int n,U m){Adj a(n);int c=0;for(int i=0;i<n;++i)for(int j=0;j<i;++j,++c)if(m>>c&1)add(a,i,j);return a;}
std::pair<int,Sets> independent(const Adj &a){int n=a.size(),k=-1;Sets sets;for(U S=0;S<(U(1)<<n);++S){if(pop(S)<k)continue;bool ok=true;for(U b=S;b;b&=b-1)if(a[low(b)]&S){ok=false;break;}if(!ok)continue;if(pop(S)>k){k=pop(S);sets.clear();}sets.insert(S);}return {k,sets};}
struct Graph{Adj a;std::vector<U>M;std::vector<int>P;U hard;};
Graph make(const Adj &h,U hard){int N=4*h.size()+pop(hard);Graph g{Adj(N),{},{},hard};int p=0;for(int v=0;v<(int)h.size();++v){int m=(hard>>v&1)?4:3;U M=((U(1)<<m)-1)<<p;g.M.push_back(M);g.P.push_back(p+m);add(g.a,p,p+1);if(m==4)add(g.a,p+2,p+3);for(int i=0;i<m;++i)add(g.a,p+i,p+m);p+=m+1;}
for(int i=0;i<(int)h.size();++i)for(int j=0;j<i;++j)if(h[i]>>j&1)for(U x=g.M[i];x;x&=x-1)for(U y=g.M[j];y;y&=y-1)add(g.a,low(x),low(y));return g;}
bool peel(U W,const Adj &a,bool ordinary=false){while(W){U rem=0;for(int i=0;i<(int)a.size();++i){if(ordinary&&(W>>i&1))continue;U b=a[i]&W;if(b&&!(b&(b-1))){rem=b;break;}}if(!rem)return false;W^=rem;}return true;}
std::pair<int,Sets> exact_forward(const Adj&a){int n=a.size();U F=(U(1)<<n)-1;std::vector<U> cov(F+1);std::vector<char> reach(F+1);reach[0]=1;int k=-1;Sets out;for(U S=0;S<=F;++S){if(S){U b=S&-S;cov[S]=cov[S^b]|a[low(b)];}if(!reach[S])continue;if(pop(S)>k){k=pop(S);out.clear();}if(pop(S)==k)out.insert(S);for(U b=F^S;b;b&=b-1){U t=b&-b;if(a[low(t)]&~cov[S])reach[S|t]=1;}}return {k,out};}
void predict(U I,int v,const Graph &g,U W,Sets &out){if(v==(int)g.M.size()){out.insert(W);return;}U M=g.M[v],P=U(1)<<g.P[v];if(!(I>>v&1)){for(U b=M;b;b&=b-1)predict(I,v+1,g,W|(b&-b)|P,out);return;}if(!(g.hard>>v&1)){predict(I,v+1,g,W|M|P,out);return;}predict(I,v+1,g,W|M,out);for(U b=M;b;b&=b-1)predict(I,v+1,g,W|(M^(b&-b))|P,out);}
struct Blow{Adj a;std::vector<U> cls;};
Blow blow(const Graph&g,int s,bool tag){std::vector<int> sizes(g.a.size(),s);for(int i=0;i<(int)g.P.size();++i)sizes[g.P[i]]*=tag?(i+2):2;int N=0;for(int z:sizes)N+=z;assert(N<64);Blow b{Adj(N),{}};int p=0;for(int z:sizes){b.cls.push_back(((U(1)<<z)-1)<<p);p+=z;}for(int i=0;i<(int)g.a.size();++i)for(U q=g.a[i];q;q&=q-1){int j=low(q);for(U r=b.cls[i];r;r&=r-1)b.a[low(r)]|=b.cls[j];}return b;}
U representative(U W,const Blow &b){U r=0;for(U q=W;q;q&=q-1){U c=b.cls[low(q)];r|=c&-c;}return r;}
U projection(U W,const Blow&b){U r=0;for(int i=0;i<(int)b.cls.size();++i){if(pop(W&b.cls[i])>1)return ~U(0);if(W&b.cls[i])r|=U(1)<<i;}return r;}
long long supportcount=0,orbitcount=0;int cases=0,blowcases=0,literalcases=0;long long literalsets=0;
void check(const Adj&h,U hard,bool literal){Graph g=make(h,hard);auto [alpha,mis]=independent(h);int k=2*(h.size()+alpha);Sets ex;long long orbits=0;for(U I:mis){predict(I,0,g,0,ex);U pad=((U(1)<<h.size())-1)^hard;orbits+=1LL<<(pop(I&hard)+pop(pad&~I));}auto [rank,out]=exact_forward(g.a);assert(rank==k&&out==ex);for(U W:out)assert(peel(W,g.a));++cases;supportcount+=out.size();orbitcount+=orbits;
 if(h.size()<=3){auto b=blow(g,2,true);U F=(U(1)<<g.a.size())-1;for(U W=0;W<=F;++W){assert(peel(W,g.a)==peel(representative(W,b),b.a,true));}++blowcases;}
 if(literal){auto b=blow(g,2,false);U F=(U(1)<<b.a.size())-1;int best=-1;Sets proj;long long cnt=0;for(U W=0;W<=F;++W){if(pop(W)<best||!peel(W,b.a,true))continue;if(pop(W)>best){best=pop(W);proj.clear();cnt=0;}++cnt;proj.insert(projection(W,b));}assert(best==k&&proj==ex);long long expected=0;for(U W:ex){long long c=1;for(U q=W;q;q&=q-1)c*=pop(b.cls[low(q)]);expected+=c;}assert(cnt==expected);++literalcases;literalsets+=cnt;}}
int main(){for(int n=1;n<=3;++n)for(U m=0;m<(U(1)<<(n*(n-1)/2));++m)for(U hard=0;hard<(U(1)<<n);++hard)check(input(n,m),hard,n==1);
 std::mt19937_64 rng(20261202);for(int i=0;i<160;++i){int n=4;check(input(n,rng()%64),rng()%16,false);}std::cout<<"graph instances "<<cases<<", optimum supports "<<supportcount<<", predicted tagged orbits "<<orbitcount<<"\nrepresentative blowup comparisons "<<blowcases<<", literal all-vertex blowups "<<literalcases<<", literal optimum sets "<<literalsets<<"\nPASS\n";}
