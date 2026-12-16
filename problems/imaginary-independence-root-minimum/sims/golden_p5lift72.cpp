#define main symmetry_main
#include "golden_weighted_sym72.cpp"
#undef main
#include <functional>
#include <numeric>
#include <chrono>
int rot5(int x,int a){return ((x<<a)|(x>>(5-a)))&31;}
int canon5(int x){int b=x;for(int i=1;i<5;i++)b=min(b,rot5(x,i));return b;}
int rev5(int x){int b=x&1;for(int i=1;i<5;i++)if(x>>i&1)b|=1<<(5-i);return b;}
array<array<int,32>,32> av;
array<R,26> B,X;
vector<int> reps;
// pairval[d][U][V] for two independent orbits, allowed vertex masks U and V.
R pairval[32][32][32];
// Add a third independent set of z vertices and k already chosen vertices.
R terms[32][32][32][6][11];
void init5(){for(int i=0;i<26;i++){B[i]=binompoly(i);X[i]=xp(i);}for(int i=0;i<32;i++)if(canon5(i)==i)reps.push_back(i);for(int m=0;m<32;m++){av[m][0]=31;for(int s=1;s<32;s++)av[m][s]=av[m][s&(s-1)]&~rot5(m,__builtin_ctz(s));for(int U=0;U<32;U++)for(int V=0;V<32;V++){R r{};for(int Y=U;;Y=(Y-1)&U){r=add(r,mul(X[__builtin_popcount(Y)],B[__builtin_popcount(V&av[m][Y])]));if(!Y)break;}pairval[m][U][V]=r;for(int z=0;z<=5;z++)for(int k=0;k<=10;k++)terms[m][U][V][z][k]=mul(mul(r,B[z]),X[k]);}}}
struct Edge{int i,j;};using Mat=array<array<int,5>,5>;
struct Result{U tested=0,hits=0;};
// General graph with two adjacent conditioning orbits (u,v); residual singleton w and pair (a,b), with no w-pair edges.
R eval2(const Mat&M,int u,int v,int w,int a,int b){R r{};int d=M[a][b];for(int S:reps){int mult=(S==0||S==31)?1:5;int Yavail=av[M[u][v]][S];int W0=av[M[u][w]][S],A0=av[M[u][a]][S],B0=av[M[u][b]][S];R s{};for(int T=Yavail;;T=(T-1)&Yavail){int k=__builtin_popcount(S)+__builtin_popcount(T);int z=__builtin_popcount(W0&av[M[v][w]][T]);int U=A0&av[M[v][a]][T],V=B0&av[M[v][b]][T];s=add(s,terms[d][U][V][z][k]);if(!T)break;}for(int i=0;i<4;i++)r[i]+=mult*s[i];}return r;}
R evalBowtie(const Mat&M){R r{};for(int S:reps){int mult=(S==0||S==31)?1:5;int U=av[M[4][0]][S],V=av[M[4][3]][S],A=av[M[4][1]][S],B=av[M[4][2]][S];R t=mul(X[__builtin_popcount(S)],mul(pairval[M[0][3]][U][V],pairval[M[1][2]][A][B]));for(int i=0;i<4;i++)r[i]+=mult*t[i];}return r;}
// Normalize shift masks on any spanning forest; all remaining edges unrestricted.
Result connected(U code, int kind){G g=decode(code,5);vector<Edge>E;for(int i=0;i<5;i++)for(int j=i+1;j<5;j++)if(g[i]>>j&1)E.push_back({i,j});Mat M{};array<int,5> par; iota(par.begin(),par.end(),0);auto root=[&](int a){while(par[a]!=a)a=par[a];return a;};vector<bool> tree;for(auto e:E){int a=root(e.i),b=root(e.j);tree.push_back(a!=b);if(a!=b)par[a]=b;}Result r;function<void(int)> go=[&](int z){if(z==(int)E.size()){R v=kind==0?eval2(M,3,4,0,1,2):kind==1?eval2(M,2,3,1,0,4):evalBowtie(M);r.tested++;if(zero(v)){r.hits++;cout<<"HIT "<<code;for(auto e:E)cout<<" "<<M[e.i][e.j];cout<<endl;}return;}auto e=E[z];for(int a=1;a<32;a++){if(tree[z]&&canon5(a)!=a)continue;M[e.i][e.j]=a;M[e.j][e.i]=rev5(a);go(z+1);}};go(0);cout<<"P5 allgood code="<<code<<" tests="<<r.tested<<" hits="<<r.hits<<endl;return r;}
// One ineligible orbit, 4 eligible forming P3+isolate. Fix 1-3 and 2-3 shift masks,
// cache P3 polynomial for all available masks, then enumerate links from bad orbit 4.
R star[32][32][32];
R evalBad(const Mat&M,bool clique){R r{};for(int S:reps){if(__builtin_popcount(S)>2)continue;if(__builtin_popcount(S)==2){if(clique)continue; if(S&rot5(S,1))continue;}int mult=(S==0)?1:5;int U=av[M[4][1]][S],V=av[M[4][2]][S],W=av[M[4][3]][S];R t=mul(mul(X[__builtin_popcount(S)],B[__builtin_popcount(av[M[4][0]][S])]),star[U][V][W]);for(int i=0;i<4;i++)r[i]+=mult*t[i];}return r;}
Result oneBad(){Result r;Mat M{};for(int a:reps)if(a)for(int b:reps)if(b){M[3][1]=a;M[1][3]=rev5(a);M[3][2]=b;M[2][3]=rev5(b);for(int U=0;U<32;U++)for(int V=0;V<32;V++)for(int W=0;W<32;W++){R s{};for(int S=W;;S=(S-1)&W){s=add(s,mul(X[__builtin_popcount(S)],B[__builtin_popcount(U&av[a][S])+__builtin_popcount(V&av[b][S])]));if(!S)break;}star[U][V][W]=s;}
 for(int conn=1;conn<8;conn++){int first=__builtin_ctz(conn)+1;for(int m0:reps)if(m0){M[4][0]=m0;M[0][4]=rev5(m0);for(int m1=0;m1<32;m1++)for(int m2=0;m2<32;m2++)for(int m3=0;m3<32;m3++){int ms[4]={0,m1,m2,m3};bool ok=true;for(int i=1;i<=3;i++)if(bool(ms[i])!=bool(conn>>(i-1)&1))ok=false;if(!ok||canon5(ms[first])!=ms[first])continue;for(int i=1;i<=3;i++){M[4][i]=ms[i];M[i][4]=rev5(ms[i]);}for(int clique=0;clique<=1;clique++){R v=evalBad(M,clique);r.tested++;if(zero(v)){r.hits++;cout<<"BADHIT "<<a<<" "<<b<<" "<<m0<<" "<<m1<<" "<<m2<<" "<<m3<<" "<<clique<<endl;}}}}}
 }cout<<"P5 onebad tests="<<r.tested<<" hits="<<r.hits<<endl;return r;}
int main(int argc,char**argv){init5();int task=argc>1?atoi(argv[1]):-1;if(task<0||task==0)connected(748,0);if(task<0||task==1)connected(884,1);if(task<0||task==2)connected(972,2);if(task<0||task==3)oneBad();return 0;}
