#include <array>
#include <vector>
#include <map>
#include <set>
#include <algorithm>
#include <iostream>
#include <sstream>
#include <fstream>
#include <cassert>
#include <cstdint>
using namespace std;
using Vec=array<int,5>;using V4=array<int,4>;using F=uint16_t;
int M[16][16],iv[16];int mul(int a,int b){int r=0;while(b){if(b&1)r^=a;b>>=1;a<<=1;if(a&16)a^=19;}return r;}
int ev(const V4& a,int p){int z=0;for(int j=0;j<4;j++)if(p>>j&1)z^=a[j];return z;}
V4 decode(int f){return {0,f&15,f>>4&15,f>>8&15};}
int pack(const V4&a){return a[1]+16*a[2]+256*a[3];}
int val(int x,int r){return (x&1?1:0)^(x&2?r:0);}
int dot(const Vec&a,const Vec&b){int z=0;for(int i=0;i<5;i++)z^=M[a[i]][b[i]];return z;}
struct Test{int p,s,x,y,idx,scale;};vector<Test> tests;vector<Vec> dirs;
void init(){for(int a=0;a<16;a++)for(int b=0;b<16;b++)M[a][b]=mul(a,b);for(int a=1;a<16;a++)for(int b=1;b<16;b++)if(M[a][b]==1)iv[a]=b;
 map<Vec,int> ids;for(int p=1;p<16;p++)for(int s=p+1;s<16;s++)if((p^s)>s)for(int x=0;x<4;x++)for(int y=0;y<4;y++){
 Vec v{};for(int j=0;j<2;j++)v[j]=(x>>j&1?s:0)^(y>>j&1?p:0);for(int j=1;j<4;j++)v[j+1]=(p>>j&1?s:0)^(s>>j&1?p:0);int a=*find_if(v.begin(),v.end(),[](int a){return a!=0;});int sc=iv[a];for(int&b:v)b=M[sc][b];if(!ids.count(v)){ids[v]=dirs.size();dirs.push_back(v);}tests.push_back({p,s,x,y,ids[v],sc});}assert(tests.size()==560);cout<<"dirs="<<dirs.size()<<"\n";
}
struct Local {int id,lambda;V4 g;int h[16][16]{},k[16][16]{};};
vector<Local> load(const char*path){ifstream in(path);string l;vector<Local> cs;while(getline(in,l))if(l.rfind("LOCAL ",0)==0){istringstream s(l.substr(6));Local c;s>>c.id>>c.lambda;int K[4][4]{};for(int j=1;j<4;j++)for(int a=0;a<4;a++)s>>K[j][a];int H[4][4]{},f[4];for(int a=0;a<4;a++){s>>f[a];assert(f[a]>=0&&f[a]<4096);for(int j=1;j<4;j++)s>>H[a][j];}c.g=decode(f[0]);for(int a=0;a<4;a++){auto d=decode(f[a]);for(int j=0;j<4;j++)assert(d[j]==M[c.g[j]][1<<a]);}for(int p=0;p<16;p++)for(int t=0;t<16;t++)for(int j=0;j<4;j++)if(p>>j&1)for(int a=0;a<4;a++)if(t>>a&1){c.k[p][t]^=K[j][a];c.h[p][t]^=H[a][j];}cs.push_back(c);}return cs;}
// Greedy independent direction basis. Each candidate coordinate vector is
// replaced by its five evaluations on the selected basis; all constraints
// then have exactly equivalent field-linear forms.
uint64_t nodes=0,leaves=0,covered=0,csps=0;int maxprod=0;map<int,uint64_t> producthist;
struct Constraint{Vec c;F allow;};
bool rec(const vector<Constraint>& cons,int d,Vec& vals,Vec& witness){nodes++;if(d==5){leaves++;witness=vals;return true;}F allow=65535;for(auto &c:cons){int last=-1;for(int i=4;i>=0;i--)if(c.c[i]){last=i;break;}if(last!=d)continue;int z=0;for(int i=0;i<d;i++)z^=M[c.c[i]][vals[i]];F mask=0;for(int v=0;v<16;v++)if(c.allow>>(z^M[c.c[d]][v])&1)mask|=1<<v;allow&=mask;if(!allow)return false;}while(allow){int v=__builtin_ctz(allow);allow&=allow-1;vals[d]=v;if(rec(cons,d+1,vals,witness))return true;}return false;}
bool csp(const vector<F>& forb){for(F f:forb)if(f==65535){covered++;return false;}csps++;vector<int> order;for(int i=0;i<dirs.size();i++)if(forb[i])order.push_back(i);sort(order.begin(),order.end(),[&](int a,int b){return __builtin_popcount(forb[a])>__builtin_popcount(forb[b]);});
 array<Vec,5> basis{},rows{};int rank=0,prod=1;for(int idx:order){Vec v=dirs[idx];for(int j=0;j<5;j++)if(v[j]){if(rows[j][j]){int a=v[j];for(int i=j;i<5;i++)v[i]^=M[a][rows[j][i]];}else{int a=iv[v[j]];for(int i=j;i<5;i++)v[i]=M[a][v[i]];rows[j]=v;basis[rank++]=dirs[idx];prod*=16-__builtin_popcount(forb[idx]);break;}}if(rank==5)break;}
 if(rank<5){for(int j=0;j<5;j++)if(rank<5){Vec v{};v[j]=1;Vec w=v;for(int a=0;a<5;a++)if(w[a]){if(rows[a][a]){int s=w[a];for(int i=a;i<5;i++)w[i]^=M[s][rows[a][i]];}else{int s=iv[w[a]];for(int i=a;i<5;i++)w[i]=M[s][w[i]];rows[a]=w;basis[rank++]=v;break;}}}}assert(rank==5);maxprod=max(maxprod,prod);producthist[prod]++;
 // Invert the matrix with basis vectors as rows. Then c*B^-1 is the
 // coefficient vector in the basis evaluation coordinates.
 array<array<int,10>,5> mat{};for(int i=0;i<5;i++){for(int j=0;j<5;j++)mat[i][j]=basis[i][j];mat[i][i+5]=1;}
 for(int j=0;j<5;j++){int k=j;while(!mat[k][j])k++;swap(mat[k],mat[j]);int a=iv[mat[j][j]];for(int l=0;l<10;l++)mat[j][l]=M[a][mat[j][l]];for(int i=0;i<5;i++)if(i!=j){int b=mat[i][j];for(int l=0;l<10;l++)mat[i][l]^=M[b][mat[j][l]];}}
 vector<Constraint> cons;for(int idx:order){Vec c{};for(int i=0;i<5;i++)for(int j=0;j<5;j++)c[i]^=M[dirs[idx][j]][mat[j][i+5]];cons.push_back({c,F(65535^forb[idx])});}
 Vec vals{},w{};return rec(cons,0,vals,w);
}
bool extension(const Local&c,int r,int f0){auto F0=decode(f0);vector<F> forb(dirs.size());for(auto test:tests){int p=test.p,s=test.s,x=test.x,y=test.y;int R=ev(F0,p)^val(x,r),S=ev(F0,s)^val(y,r),gp=ev(c.g,p),gs=ev(c.g,s);int det=M[s][gp]^M[p][gs],num=M[s][R]^M[p][S];if(!det&&num)continue;int t0=det?M[num][iv[det]]:0,nt=det?1:16;for(int z=0;z<nt;z++){int t=det?t0:z,w=M[R^M[gp][t]][iv[p]];assert((M[gs][t]^M[s][w]^S)==0);int h1=c.h[p][t]^c.k[p][w]^(x&1?t:0)^(x&2?M[c.lambda][t]:0);int h2=c.h[s][t]^c.k[s][w]^(y&1?t:0)^(y&2?M[c.lambda][t]:0);int b=M[test.scale][M[s][h1]^M[p][h2]];forb[test.idx]|=1<<b;if(forb[test.idx]==65535){covered++;return false;}}}return csp(forb);}
int main(int argc,char**argv){assert(argc>=2);init();auto cs=load(argv[1]);int lo=argc>2?atoi(argv[2]):0,hi=argc>3?atoi(argv[3]):cs.size();hi=min(hi,(int)cs.size());for(int i=lo;i<hi;i++){auto &c=cs[i];set<int> J;for(int t=0;t<16;t++){V4 d{};for(int j=0;j<4;j++)d[j]=M[c.g[j]][t];J.insert(pack(d));}assert(J.size()==16);vector<int> reps;for(int f=0;f<4096;f++){bool least=true;for(int j:J)if((f^j)<f){least=false;break;}if(least)reps.push_back(f);}assert(reps.size()==256);uint64_t ok=0,beforeN=nodes,beforeC=covered,beforeS=csps;for(int r=2;r<16;r++){int good=0;for(int f:reps)if(extension(c,r,f)){ok++;good++;if(good<=2)cout<<"\nWIT "<<c.id<<" r="<<r<<" f="<<f<<"\n";}cout<<"r="<<r<<":"<<good<<" ";}cout<<"\nLOCAL "<<c.id<<" passes="<<ok<<" covered="<<covered-beforeC<<" csps="<<csps-beforeS<<" nodes="<<nodes-beforeN<<"\n";cout.flush();}cout<<"TOTAL covered="<<covered<<" csps="<<csps<<" nodes="<<nodes<<" leaves="<<leaves<<" maxprod="<<maxprod<<"\n";}
