#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <set>
#include <vector>
using namespace std;
#ifndef NFORMS
#define NFORMS 7
#endif
#ifndef TARGET_SIZE
#define TARGET_SIZE 29
#endif
constexpr int N=NFORMS, C=12-N, R=N-4, TARGET=TARGET_SIZE;
using T3=array<int,3>; using V=array<int,4>; using P=array<int,N>; using Proj=array<int,12>;
struct M {uint64_t lo,hi; M operator&(M x)const{return {lo&x.lo,hi&x.hi};}M operator|(M x)const{return {lo|x.lo,hi|x.hi};}bool operator==(M x)const{return lo==x.lo&&hi==x.hi;}int size()const{return __builtin_popcountll(lo)+__builtin_popcountll(hi);}void add(int i){if(i<64)lo|=1ull<<i;else hi|=1ull<<(i-64);}};
int mod(int x){ x%=11;return x<0?x+11:x;}int iv[11];
vector<T3> triples,tr,af;int affIdx[2],mult[11][15],bound[16][16][16][16];
T3 normalize(T3 A,bool scale){T3 best={11,11,11};for(int a=1;a<=(scale?10:1);a++)for(int b=0;b<11;b++){T3 t;for(int j=0;j<3;j++)t[j]=mod(a*A[j]+b);sort(t.begin(),t.end());best=min(best,t);}return best;}
void prep(){for(int a=1;a<11;a++)for(int b=1;b<11;b++)if(mod(a*b)==1)iv[a]=b;
 for(int a=0;a<11;a++)for(int b=a+1;b<11;b++)for(int c=b+1;c<11;c++){T3 A={a,b,c};triples.push_back(A);if(normalize(A,false)==A)tr.push_back(A);if(normalize(A,true)==A)af.push_back(A);}
 assert(tr.size()==15&&af.size()==2);for(int i=0;i<2;i++)affIdx[i]=find(tr.begin(),tr.end(),af[i])-tr.begin();
 for(int c=0;c<11;c++)for(int i=0;i<15;i++){if(c==0){mult[c][i]=15;continue;}T3 a;for(int j=0;j<3;j++)a[j]=mod(c*tr[i][j]);a=normalize(a,false);mult[c][i]=find(tr.begin(),tr.end(),a)-tr.begin();assert(mult[c][i]<15);}
 auto all=tr;all.push_back({0,0,0});
 for(int a=0;a<16;a++)for(int b=0;b<16;b++)for(int c=0;c<16;c++)for(int d=0;d<16;d++){array<int,11> f{};for(int i:all[a])for(int j:all[b])for(int k:all[c])for(int l:all[d])f[(i+j+k+l)%11]++;sort(f.begin(),f.end(),greater<int>());bound[a][b][c][d]=f[0]+f[1]+f[2];}
}
vector<Proj> pgl(){set<Proj>S;for(int a=0;a<11;a++)for(int b=0;b<11;b++)for(int c=0;c<11;c++)for(int d=0;d<11;d++){if(mod(a*d-b*c)==0)continue;Proj g;for(int t=0;t<12;t++){int n=t==11?a:mod(a*t+b),den=t==11?c:mod(c*t+d);g[t]=den?mod(n*iv[den]):11;}S.insert(g);}assert(S.size()==1320);return {S.begin(),S.end()};}
struct Orbit {P keep;vector<P> stab;};
vector<Orbit> timeorbits(){auto G=pgl();set<vector<int>>seen;vector<Orbit> ans;
 for(int mask=0;mask<(1<<12);mask++)if(__builtin_popcount(mask)==C){vector<int>A;for(int t=0;t<12;t++)if(mask>>t&1)A.push_back(t);if(seen.count(A))continue;Orbit o;int k=0;for(int t=0;t<12;t++)if(find(A.begin(),A.end(),t)==A.end())o.keep[k++]=t;
  for(auto g:G){vector<int>B;for(int t:A)B.push_back(g[t]);sort(B.begin(),B.end());seen.insert(B);if(A==B){P p;for(int i=0;i<N;i++){p[i]=find(o.keep.begin(),o.keep.end(),g[o.keep[i]])-o.keep.begin();assert(p[i]<N);}o.stab.push_back(p);}}ans.push_back(o);cerr<<"omit=";for(int x:A)cerr<<x<<",";cerr<<" stab="<<o.stab.size()<<"\n";
 }return ans;}
V form(int t,int s){int a=t==11?0:1,b=t==11?1:t,c=s==11?0:1,d=s==11?1:s;return {a*c,b*c,a*d,b*d};}
// Express each row L in basis rows B: L = c_0 B_0 + ... + c_3 B_3.
bool invert(const array<V,4>&B,array<V,4>&I){int a[4][8]{};for(int i=0;i<4;i++)for(int j=0;j<4;j++){a[i][j]=B[i][j];a[i][j+4]=i==j;}for(int k=0;k<4;k++){int i=k;while(i<4&&!a[i][k])i++;if(i==4)return false;for(int j=0;j<8;j++)swap(a[i][j],a[k][j]);int s=iv[a[k][k]];for(int j=0;j<8;j++)a[k][j]=mod(a[k][j]*s);for(i=0;i<4;i++)if(i!=k){int h=a[i][k];for(int j=0;j<8;j++)a[i][j]=mod(a[i][j]-h*a[k][j]);}}for(int i=0;i<4;i++)for(int j=0;j<4;j++)I[i][j]=a[i][j+4];return true;}
struct Basis {array<int,4> idx;array<V,R> coef;int score=-1;};
Basis choose(const array<V,N>&L){Basis best;for(int i=0;i<N;i++)for(int j=i+1;j<N;j++)for(int k=j+1;k<N;k++)for(int l=k+1;l<N;l++){array<V,4>B={L[i],L[j],L[k],L[l]},I;if(!invert(B,I))continue;Basis b;b.idx={i,j,k,l};int r=0,score=0;for(int t=0;t<N;t++)if(t!=i&&t!=j&&t!=k&&t!=l){V c{};int nz=0;for(int u=0;u<4;u++){for(int v=0;v<4;v++)c[u]+=L[t][v]*I[v][u];c[u]=mod(c[u]);nz+=c[u]!=0;}b.coef[r++]=c;score+=nz*nz;}b.score=score;if(score>best.score)best=b;}return best;}
struct Stats {uint64_t orbits=0,rank3=0,grids=0,prepass=0,nodes=0,leaves=0;int maxleaf=0;};
struct Search {
 Stats &s; array<array<M,11>,R> F{}; Basis B; P p;array<int,4> grid;
 Search(Stats &s,Basis B,P p):s(s),B(B),p(p){}
 void makeF(){F={};int id=0;for(int a:tr[grid[0]])for(int b:tr[grid[1]])for(int c:tr[grid[2]])for(int d:tr[grid[3]]){for(int j=0;j<R;j++){auto w=B.coef[j];int t=(a*w[0]+b*w[1]+c*w[2]+d*w[3])%11;F[j][t].add(id);}id++;}assert(id==81);}
 void dfs(M m,int rem){s.nodes++;int n=m.size();if(n<TARGET)return;int v=-1,upper=82;for(int j=0;j<R;j++)if(rem>>j&1){int a=0,b=0,c=0;for(auto f:F[j]){int k=(m&f).size();if(k>=a){c=b;b=a;a=k;}else if(k>=b){c=b;b=k;}else if(k>c)c=k;}int u=a+b+c;if(u<TARGET)return;if(u<upper){upper=u;v=j;}}
  if(v<0||upper==n){s.leaves++;s.maxleaf=max(s.maxleaf,n);{cout<<"LEAF size="<<n<<" perm=";for(int x:p)cout<<x<<",";cout<<" basis=";for(int x:B.idx)cout<<x<<",";cout<<" grid=";for(int x:grid)cout<<x<<",";cout<<" mask="<<m.lo<<","<<m.hi<<"\n";}return;}
  for(T3 a:triples){M child=m&(F[v][a[0]]|F[v][a[1]]|F[v][a[2]]);if(child.size()>=TARGET)dfs(child,rem^(1<<v));}
 }
 void run(){for(int a:affIdx)for(int b=0;b<15;b++)for(int c=0;c<15;c++)for(int d=0;d<15;d++){grid={a,b,c,d};s.grids++;bool ok=true;for(V w:B.coef)if(bound[mult[w[0]][a]][mult[w[1]][b]][mult[w[2]][c]][mult[w[3]][d]]<TARGET){ok=false;break;}if(!ok)continue;s.prepass++;makeF();dfs({~0ull,(1ull<<17)-1},(1<<R)-1);}}
};
int main(int argc,char**argv){prep();auto O=timeorbits();int task=argc>1?stoi(argv[1]):-1,from=argc>2?stoi(argv[2]):1,to=argc>3?stoi(argv[3]):10000000;
 for(int a=0;a<(int)O.size();a++)for(int b=0;b<(int)O.size();b++){int taskid=O.size()*a+b;if(task>=0&&taskid!=task)continue;Stats stats;int orbit=0;set<P>seen;P p;for(int j=0;j<N;j++)p[j]=j;do{if(seen.count(p))continue;for(P f:O[a].stab)for(P g:O[b].stab){P q;for(int j=0;j<N;j++)q[j]=g[p[f[j]]];seen.insert(q);}orbit++;if(orbit<from||orbit>to)continue;stats.orbits++;array<V,N>L;for(int t=0;t<N;t++)L[t]=form(O[a].keep[t],O[b].keep[p[t]]);auto B=choose(L);if(B.score<0){stats.rank3++;continue;}Search search(stats,B,p);search.run();}while(next_permutation(p.begin(),p.end()));int fact=1;for(int j=1;j<=N;j++)fact*=j;assert(seen.size()==fact);cout<<"task="<<taskid<<" orbit_total="<<orbit<<" processed="<<stats.orbits<<" rank3="<<stats.rank3<<" grids="<<stats.grids<<" prepass="<<stats.prepass<<" nodes="<<stats.nodes<<" leaves="<<stats.leaves<<" maxleaf="<<stats.maxleaf<<"\n";
 }
}
