#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <unordered_map>
#include <numeric>
#include <limits>
using namespace std;
using U=uint64_t;
const int N=10;const int INF=100000000;
int ed[N][N];vector<pair<int,int>> ee;U F,allowed;int m;
struct Cover {U e;int centers;int bad;array<U,15> bits;array<int,10> adj;};vector<Cover>C[2];vector<U>P;
void init(Cover &c){c.bits={};c.bad=0;c.adj={};for(int i=0;i<(int)P.size();i++)if(__builtin_popcountll(P[i]&c.e)>=2){c.bits[i/64]|=1ULL<<(i%64);c.bad++;}for(U q=c.e;q;q&=q-1){auto [u,v]=ee[__builtin_ctzll(q)];c.adj[u]|=1<<v;c.adj[v]|=1<<u;}}
int nw;
int I(const Cover&a,const Cover&b){int d=0;for(int k=0;k<nw;k++)d+=__builtin_popcountll(a.bits[k]&b.bits[k]);return d;}
// Deliberately independent enumeration: every 5- or 6-edge subset, not a component/leaf generator.
void gen(U rem,int k,U used,array<int,10>&deg,int seen){if(k==0){if(seen!=1023)return;int ncent=0,cent=0;for(int i=0;i<N;i++){if(deg[i]>2)return;if(deg[i]==2){if(i<2*m)return;ncent++;cent|=1<<i;}}if(ncent!=0&&ncent!=2)return;for(U q=used;q;q&=q-1){auto [u,v]=ee[__builtin_ctzll(q)];if(deg[u]>1&&deg[v]>1)return;}Cover c{};c.e=used;c.centers=cent;C[ncent/2].push_back(c);return;}
 if(__builtin_popcount((unsigned)(1023^seen))>2*k)return;
 for(U q=rem;__builtin_popcountll(q)>=k;q&=q-1){int e=__builtin_ctzll(q);auto [u,v]=ee[e];if(deg[u]>=2||deg[v]>=2||(deg[u]&&u<2*m)||(deg[v]&&v<2*m))continue;deg[u]++;deg[v]++;gen(q&(q-1),k-1,used|(1ULL<<e),deg,seen|(1<<u)|(1<<v));deg[u]--;deg[v]--;}}
vector<int> reps(const vector<Cover>&L){unordered_map<U,int> ix;for(int i=0;i<(int)L.size();i++)assert(ix.emplace(L[i].e,i).second);vector<array<int,10>> gs;auto id=[](){array<int,10> p;iota(p.begin(),p.end(),0);return p;};for(int i=0;i<m;i++){auto p=id();swap(p[2*i],p[2*i+1]);gs.push_back(p);}for(int i=0;i+1<m;i++){auto p=id();swap(p[2*i],p[2*i+2]);swap(p[2*i+1],p[2*i+3]);gs.push_back(p);}for(int i=2*m;i+1<10;i++){auto p=id();swap(p[i],p[i+1]);gs.push_back(p);}vector<array<U,45>> trans;for(auto p:gs){array<U,45> t{};for(int j=0;j<45;j++){auto[u,v]=ee[j];t[j]=1ULL<<ed[p[u]][p[v]];}trans.push_back(t);}vector<char> seen(L.size());vector<int> ret;for(int i=0;i<(int)L.size();i++)if(!seen[i]){ret.push_back(i);vector<int>q={i};seen[i]=1;for(int a=0;a<(int)q.size();a++)for(auto&t:trans){U x=0;for(U b=L[q[a]].e;b;b&=b-1)x|=t[__builtin_ctzll(b)];int j=ix.at(x);if(!seen[j]){seen[j]=1;q.push_back(j);}}}return ret;}
// Two-star partition relaxation: for each pair of vertices, actual other covers
// give a partition of each residual star. Preserve their shared edge consistency.
// Track exact numbers of each type (a,b), all costs signed integers.
struct TwoDP{
 int n1,n2,bmax,W,full1,full2;vector<vector<array<int,4>>> choices;vector<int> memo;
 TwoDP(int n,int q,int b):n1(n),n2(q),bmax(b),W(1<<q),full1((1<<n)-1),full2((1<<q)-1),choices(n),memo((1<<n)*W*(b+1)*8,INF+1){}
 int solve(int p,int q,int a,int b){if(!p)return (!q&&!a&&!b)?0:INF;if(a<0||b<0||a+b==0)return INF;int ap=__builtin_popcount((unsigned)p),aq=__builtin_popcount((unsigned)q);if(ap<a+b||ap>a+2*b||aq<a+b||aq>a+2*b)return INF;int &z=memo[(((p*W+q)*(bmax+1)+b)*8+a)];if(z!=INF+1)return z;z=INF;int u=__builtin_ctz((unsigned)p);for(auto o:choices[u]){auto [p0,q0,t,w]=o;if((p&p0)!=p0||(q&q0)!=q0||(t?b==0:a==0))continue;int x=solve(p^p0,q^q0,a-!t,b-t);if(x<INF)z=min(z,x+w);}return z;}
};
int compress(int mask,int universe){int i=0,out=0;for(int q=universe;q;q&=q-1,i++)if(mask&(q&-q))out|=1<<i;return out;}
int two(const Cover&x,int a,int b,int v,int u,const vector<pair<const Cover*,int>> partners[2]){int S=1023^(1<<v)^x.adj[v],T=1023^(1<<u)^x.adj[u];if(v<2*m)S^=1<<(v^1);if(u<2*m)T^=1<<(u^1);int ns=__builtin_popcount((unsigned)S),nt=__builtin_popcount((unsigned)T);TwoDP d(ns,nt,b);vector<int> cost((1<<ns)*(1<<nt)*2,INF);for(int t=0;t<2;t++)for(auto [y,w]:partners[t]){int p=compress(y->adj[v],S),q=compress(y->adj[u],T);int &z=cost[(p*(1<<nt)+q)*2+t];z=min(z,w);}for(int p=1;p<(1<<ns);p++)for(int q=1;q<(1<<nt);q++)for(int t=0;t<2;t++){int w=cost[(p*(1<<nt)+q)*2+t];if(w==INF)continue;for(int z=p;z;z&=z-1)d.choices[__builtin_ctz((unsigned)z)].push_back({p,q,t,w});}return d.solve(d.full1,d.full2,a,b);}
int main(int argc,char**argv){m=argc>1?atoi(argv[1]):0;assert(0<=m&&m<=5);for(int i=0;i<N;i++)for(int j=i+1;j<N;j++){ed[i][j]=ed[j][i]=ee.size();ee.emplace_back(i,j);}F=0;for(int i=0;i<m;i++)F|=1ULL<<ed[2*i][2*i+1];allowed=((1ULL<<45)-1)^F;array<int,10>deg{};gen(allowed,5,0,deg,0);gen(allowed,6,0,deg,0);for(auto&c:C[0])P.push_back(c.e);nw=(P.size()+63)/64;for(auto& L:C)for(auto&c:L)init(c);
 int a=3+m,b=5-m;vector<int> rr[2]={reps(C[0]),reps(C[1])};int Umax[2]={0,0},L[2][2]={{INF,INF},{INF,INF}},Ldirect[2]={INF,INF},Ltwo[2]={INF,INF},zero=0;
 for(int t=0;t<2;t++){if(!(t?b:a))continue;for(int i:rr[t]){auto&x=C[t][i];Umax[t]=max(Umax[t],x.bad);vector<pair<const Cover*,int>> partners[2];int z=0;int ap=a-!t,bp=b-t;
 for(int s=0;s<2;s++){if(!(s?bp:ap))continue;for(auto&y:C[s])if(!(x.e&y.e)&&!(x.centers&y.centers)){int k=I(x,y);L[t][s]=min(L[t][s],k);if(m==5&&k==0)z++;if(m==5&&k>0)assert(k>=2);partners[s].push_back({&y,7*k-x.bad-y.bad});}}zero=max(zero,z);int direct=0;for(int s=0;s<2;s++){int need=s?bp:ap;if(!need)continue;auto&v=partners[s];assert((int)v.size()>=need);partial_sort(v.begin(),v.begin()+need,v.end(),[](auto p,auto q){return p.second<q.second;});for(int k=0;k<need;k++)direct+=v[k].second;}Ldirect[t]=min(Ldirect[t],direct);int dt=direct;
 // Check all pairs, stopping once a sufficient directed bound for R>=48 is reached? No: exact maximum.
 if(argc<=2||atoi(argv[2]))for(int v=0;v<N;v++)for(int u=v+1;u<N;u++){int h=two(x,ap,bp,v,u,partners);dt=max(dt,h);}
 Ltwo[t]=min(Ltwo[t],dt);cerr<<"m "<<m<<" t "<<t<<" rep "<<i<<" direct "<<direct<<" two "<<dt<<endl;}}
 int old=(int)P.size()-a*Umax[0]-b*Umax[1]+a*(a-1)/2*(L[0][0]==INF?0:L[0][0])+a*b*(L[0][1]==INF?0:L[0][1])+b*(b-1)/2*(L[1][1]==INF?0:L[1][1]);if(m==5)old=(int)P.size()-a*Umax[0]+2*(28-4*zero);cout<<"m "<<m<<" P "<<P.size()<<" A "<<C[0].size()<<" B "<<C[1].size()<<" reps "<<rr[0].size()<<" "<<rr[1].size()<<" U "<<Umax[0]<<" "<<Umax[1]<<" I "<<L[0][0]<<" "<<L[0][1]<<" "<<L[1][1]<<" zero "<<zero<<" old "<<old<<" direct "<<Ldirect[0]<<" "<<Ldirect[1]<<" two "<<Ltwo[0]<<" "<<Ltwo[1]<<" 14R "<<14*(int)P.size()+a*Ltwo[0]+(b?b*Ltwo[1]:0)<<endl;
}
