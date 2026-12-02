#include <array>
#include <vector>
#include <cassert>
#include <algorithm>
#include <fstream>
#include <iostream>
#include <cstdint>
using namespace std;
using Mask=array<uint64_t,4>;
const int N=243;
int p3[]={1,3,9,27,81,243};
int add[N][N],neg[N],twice[N],mul[27][27],inv[27];
int power(int a,int e){int r=1;while(e){if(e&1)r=mul[r][a];a=mul[a][a];e/=2;}return r;}
int trace(int a){return add[add[a][power(a,3)]][power(a,9)];}
int F(int a,int w){int a3=power(a,3),ws=power(w,3),ws2=power(w,9);return add[add[mul[a3][w]][mul[mul[power(6,9)][power(power(a,9),3)]][ws]]][add[mul[mul[14][a3]][ws2]][mul[mul[10][a3]][ws]]];}
int R(int a,int x,int w){return add[mul[a][x]][F(a,w)]+27*(mul[a][w]/3);}
using Code=array<uint8_t,121>;
vector<Code> E,coset;
vector<array<int,5>> C;
int S[121][243],V[121];
vector<vector<uint32_t>> masks;
uint32_t groupMask[27][3];
using Bits=vector<uint64_t>;
struct Graph{int n,L;vector<Bits>A;long long edges=0;Graph(int n):n(n),L((n+63)/64),A(n,Bits(L)){}void edge(int i,int j){A[i][j/64]|=1ull<<(j%64);A[j][i/64]|=1ull<<(i%64);edges++;}bool adj(int i,int j)const{return A[i][j/64]>>(j%64)&1;}int degree(int i)const{int s=0;for(auto a:A[i])s+=__builtin_popcountll(a);return s;}};
int dot(int a,int b){int s=0;for(int j=0;j<3;j++)s+=a/p3[j]%3*(b/p3[j]%3);return s%3;}
// Greedy coloring on arbitrary induced subset. Each color is independent.
int color_bound(const Graph&g,Bits P,int stop){int n=0;while(true){bool nonempty=false;for(auto x:P)nonempty|=x!=0;if(!nonempty)return n;if(++n>=stop)return n;Bits Q=P;for(int j=0;j<g.L;j++)while(Q[j]){int k=__builtin_ctzll(Q[j]);int v=j*64+k;assert(v<g.n);Q[j]&=Q[j]-1;P[j]&=~(1ull<<k);for(int h=j;h<g.L;h++)Q[h]&=~g.A[v][h];}}}
long long calls=0;int maxDepth=0;
bool clique(const Graph&g,Bits P,int need){calls++;maxDepth=max(maxDepth,need);if(need==0)return true;if(color_bound(g,P,need)<need)return false;while(true){int j=g.L-1;while(j>=0&&!P[j])j--;if(j<0)return false;int k=63-__builtin_clzll(P[j]);int v=64*j+k;P[j]&=~(1ull<<k);Bits Q(g.L);for(int h=0;h<g.L;h++)Q[h]=P[h]&g.A[v][h];if(clique(g,Q,need-1))return true;if(color_bound(g,P,need)<need)return false;}}
int main(int argc,char**argv){for(int a=0;a<N;a++){int c=0;for(int j=0;j<5;j++)c+=((3-a/p3[j]%3)%3)*p3[j];neg[a]=c;twice[a]=c;for(int b=0;b<N;b++){int s=0;for(int j=0;j<5;j++)s+=((a/p3[j]+b/p3[j])%3)*p3[j];add[a][b]=s;}}for(int a=0;a<27;a++)for(int b=0;b<27;b++){int c[5]={};for(int i=0;i<3;i++)for(int j=0;j<3;j++)c[i+j]=(c[i+j]+a/p3[i]%3*(b/p3[j]%3))%3;for(int j=4;j>=3;j--){c[j-3]=(c[j-3]+2*c[j])%3;c[j-2]=(c[j-2]+c[j])%3;}mul[a][b]=c[0]+3*c[1]+9*c[2];if(mul[a][b]==1)inv[a]=b;}for(int a=1;a<27;a++)assert(inv[a]);assert(trace(1)==0&&trace(3)==0);ifstream f(argc>1?argv[1]:"solutions.txt");array<int,5> c;while(f>>c[0]>>c[1]>>c[2]>>c[3]>>c[4])C.push_back(c);assert(C.size()==3596);int h=0;for(int j=0;j<5;j++)for(int z=0;z<p3[j];z++)V[h++]=p3[j]+z;assert(h==121);for(int j=0;j<121;j++){fill(S[j],S[j]+243,-1);int v=V[j],x=v%9,w=v/9;for(int a=0;a<27;a++){int y=R(a,x,w);assert(S[j][y]==-1);S[j][y]=a;}}
for(auto c:C){Code e={},k={};for(int j=0;j<121;j++){int v=V[j],y=0;for(int i=0;i<5;i++){int b=v/p3[i]%3;if(b)y=add[y][b==1?c[i]:twice[c[i]]];}assert(S[j][y]<0);e[j]=y;int mn=y;for(int a=0;a<27;a++)mn=min(mn,add[y][R(a,v%9,v/9)]);k[j]=mn;}E.push_back(e);coset.push_back(k);}
int n=C.size();masks.resize(n);long long empty=0;vector<int> edeg(n);for(int i=0;i<n;i++){masks[i].resize(n-i-1);for(int j=i+1;j<n;j++){uint32_t m=0;for(int k=0;k<121;k++)if(coset[i][k]==coset[j][k]){int d=add[E[i][k]][neg[E[j][k]]];int a=S[k][d];assert(a>=0);m|=1u<<a;}masks[i][j-i-1]=m;if(!m){empty++;edeg[i]++;edeg[j]++;}}}assert(empty==1798);assert(all_of(edeg.begin(),edeg.end(),[](int a){return a==1;}));cerr<<"whole orbit graph perfect matching "<<empty<<" edges\n";
vector<int> normals;for(int j=0;j<3;j++)for(int z=0;z<p3[j];z++)normals.push_back(p3[j]+z);assert(normals.size()==13);
for(int normal:normals){for(int a=0;a<27;a++)groupMask[normal][dot(normal,a)]|=1u<<a;Graph g(3*n);for(int i=0;i<n;i++)for(int a=0;a<3;a++)for(int b=a+1;b<3;b++)g.edge(3*i+a,3*i+b);for(int i=0;i<n;i++)for(int j=i+1;j<n;j++){uint32_t m=masks[i][j-i-1];for(int d=0;d<3;d++)if(!(m&groupMask[normal][d]))for(int a=0;a<3;a++)g.edge(3*i+a,3*j+(a+d)%3);}int mx=0,ub=0;calls=0;bool found=false;for(int v=0;v<g.n;v++){mx=max(mx,g.degree(v));Bits P=g.A[v];for(int j=0;j<v/64;j++)P[j]=0;P[v/64]&=~0ull<<(v%64);int b=color_bound(g,P,23);ub=max(ub,1+b);if(b>=23&&clique(g,P,23)){found=true;break;}}cerr<<"normal "<<normal<<" edges "<<g.edges<<" maxdegree "<<mx<<" neighborhood color upper "<<ub<<" search calls "<<calls<<" clique24 "<<found<<"\n";assert(!found);}
}
