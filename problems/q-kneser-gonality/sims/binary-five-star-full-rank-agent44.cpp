// Exact maximal-deficiency star full-incidence-basis exclusion.
#include <array>
#include <algorithm>
#include <bit>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <cstring>
using namespace std;
using Mask=uint32_t;
struct Tri {Mask span, pairs;};
Tri tri[32][32][32];
int fixedA[3]={4,2,1}, fixedB[3]={16,8^1^2,8};
int X[9];
Mask unavailable=1|(1u<<1)|(1u<<2)|(1u<<4)|(1u<<8)|(1u<<11)|(1u<<16);
struct Constraint{int u[4];int a,b;vector<Mask> tab[4];};
Constraint con[9];
vector<int> belongs[9];
uint64_t nodes[10]={},solutions=0;
int key(int x,int y,int z){return (x<<10)|(y<<5)|z;}
bool allowed(int a,int b,int x,int y,int z,int w){auto l=tri[a][x][y],r=tri[b][z][w];if(!l.span||!r.span)return false;Mask t=l.span&r.span;return popcount(t)==1&&(t&l.pairs&r.pairs);}
struct Edge{int i,j;};
Edge edges[15]; int edgeidx[6][6],G[15]; vector<array<int,15>> gdata; int Xall[15];
int subsets[15][6]; int rcount=0;
vector<uint64_t> good[15][64]; size_t words;uint64_t paired=0,withG=0;
uint64_t prof[16]={};
int rank3(int a,int b,int c){return a&&b&&c&&a!=b&&a!=c&&b!=c&&(a^b^c);}
void gdfs(int d){if(d==15){array<int,15>a;copy(G,G+15,a.begin());gdata.push_back(a);return;}if(G[d]){gdfs(d+1);return;}auto [i,j]=edges[d];for(int c=1;c<8;c++){bool ok=true;for(int k=0;k<6;k++)if(k!=i&&k!=j){int a=G[edgeidx[i][k]],b=G[edgeidx[j][k]];if(a==c||b==c||(a&&b&&(a^b)==c)){ok=false;break;}}if(ok){G[d]=c;gdfs(d+1);G[d]=0;}}}
void setupG(){int t=0;for(int i=0;i<6;i++)for(int j=i+1;j<6;j++){edges[t]={i,j};edgeidx[i][j]=edgeidx[j][i]=t++;}G[edgeidx[0][1]]=1;G[edgeidx[0][2]]=2;G[edgeidx[1][2]]=4;gdfs(0);assert(gdata.size()==11670);words=(gdata.size()+63)/64;int inc[15][6];for(int i=0;i<6;i++)for(int j=i+1;j<6;j++){int r=0,v[4],n=0;for(int k=0;k<6;k++)if(k!=i&&k!=j)v[n++]=k;for(int a=0;a<4;a++)for(int b=a+1;b<4;b++){subsets[rcount][r]=edgeidx[v[a]][v[b]];inc[rcount][r++]=(1<<a)^(1<<b);}rcount++;}assert(rcount==15);
for(int r=0;r<15;r++)for(int m=0;m<64;m++)good[r][m].resize(words);
for(size_t n=0;n<gdata.size();n++)for(int r=0;r<15;r++){int g[6],ker[7],nn=0;for(int a=0;a<6;a++)g[a]=gdata[n][subsets[r][a]];for(int x=1;x<64;x++){int s=0;for(int a=0;a<6;a++)if(x>>a&1)s^=g[a];if(!s)ker[nn++]=x;}assert(nn==7);for(int m=1;m<64;m++){bool ok=true;for(int k=0;k<7;k++){int s=0;for(int a=0;a<6;a++)if((m&ker[k])>>a&1)s^=inc[r][a];if(!s){ok=false;break;}}if(ok)good[r][m][n/64]|=1ull<<(n%64);}}
}
struct Triple{int verts[3],inner[3],p[3];int comp;};
Triple triples[20];int tcount=0;
uint64_t withM=0,validM=0,mtested=0;
int Xp[32][15];
int parity(int x){return popcount((unsigned)x)&1;}
void setupTriples(){int m[64]={};for(int a=0;a<6;a++)for(int b=a+1;b<6;b++)for(int c=b+1;c<6;c++){int n=tcount++;m[(1<<a)|(1<<b)|(1<<c)]=n;triples[n]={{a,b,c},{edgeidx[a][b],edgeidx[a][c],edgeidx[b][c]},{},0};}for(int t=0;t<20;t++){auto &T=triples[t];T.comp=m[63^((1<<T.verts[0])|(1<<T.verts[1])|(1<<T.verts[2]))];}}
void prepP(){for(int p=0;p<32;p++)for(int e=0;e<15;e++)Xp[p][e]=parity(p&Xall[e]);for(int t=0;t<20;t++){auto &T=triples[t];auto &E=triples[T.comp];int n=0;for(int p=1;p<32;p++)if(!Xp[p][E.inner[0]]&&!Xp[p][E.inner[1]]&&!Xp[p][E.inner[2]]){assert(n<3);T.p[n++]=p;}assert(n==3&&T.p[2]==(T.p[0]^T.p[1]));}}
int goodZ(Triple &T,int p,int z){int c=0;for(int j=0;j<3;j++)c|=Xp[p][T.inner[j]]<<j;int b=(z^c)&3;int d=(z&2)|(z&4);int f=(z&1)|((z^c)&4);return rank3(b,d,f);}
struct TG{int lookup[8];int off[3];vector<pair<int,int>> choices;};
TG gt[20];
bool makeTG(const array<int,15>&g){for(int t=0;t<20;t++){auto &T=triples[t];auto &P=gt[t];int mask=(1<<T.verts[0])|(1<<T.verts[1])|(1<<T.verts[2]);for(int z=0;z<8;z++){int a=0;for(int j=0;j<3;j++)if(z>>j&1)a^=g[T.inner[j]];P.lookup[a]=z;}for(int j=0;j<3;j++){int p=T.p[j],a=0;for(int e=0;e<15;e++)if(!(mask>>edges[e].i&1)&&(mask>>edges[e].j&1)&&Xp[p][e])a^=g[e];P.off[j]=a;}P.choices.clear();for(int a=0;a<8;a++)if(goodZ(T,T.p[0],P.lookup[a^P.off[0]]))for(int b=0;b<8;b++)if(goodZ(T,T.p[1],P.lookup[b^P.off[1]])&&goodZ(T,T.p[2],P.lookup[a^b^P.off[2]]))P.choices.emplace_back(a,b);assert(P.choices.size()==2);}return true;}
void testM(const array<int,15>&g){makeTG(g);int t=0,e=triples[t].comp;auto &T=triples[t];auto &E=triples[e];int bas[5]={T.p[0],T.p[1],E.p[0],E.p[1],0};int xs[32];for(int i=0;i<16;i++){int x=0;for(int j=0;j<4;j++)if(i>>j&1)x^=bas[j];xs[i]=x;}for(int p=1;p<32;p++)if(find(xs,xs+16,p)==xs+16){bas[4]=p;break;}assert(bas[4]);for(int i=0;i<16;i++)xs[i+16]=xs[i]^bas[4];bool alive=false;
 for(auto a:gt[t].choices)for(auto b:gt[e].choices)for(int c=0;c<8;c++){int M[32],w[5]={a.first,a.second,b.first,b.second,c};for(int i=0;i<32;i++){int x=0;for(int j=0;j<5;j++)if(i>>j&1)x^=w[j];M[xs[i]]=x;}mtested++;bool ok=true;for(int r=0;r<20;r++)if(r!=t&&r!=e){auto &R=triples[r];auto &P=gt[r];if(!goodZ(R,R.p[0],P.lookup[M[R.p[0]]^P.off[0]])||!goodZ(R,R.p[1],P.lookup[M[R.p[1]]^P.off[1]])||!goodZ(R,R.p[2],P.lookup[M[R.p[2]]^P.off[2]])){ok=false;break;}}if(ok){validM++;alive=true;if(validM<=10){cout<<"M PASS X";for(int x:Xall)cout<<" "<<x;cout<<" G";for(int a:g)cout<<" "<<a;cout<<" M";for(int p=1;p<32;p*=2)cout<<" "<<M[p];cout<<endl;}}}if(alive)withM++;
}
void pairtest(){for(int i=0;i<3;i++)for(int j=i+1;j<3;j++){Xall[edgeidx[i][j]]=fixedA[3-i-j];Xall[edgeidx[i+3][j+3]]=fixedB[3-i-j];}for(int i=0;i<3;i++)for(int j=0;j<3;j++)Xall[edgeidx[i][j+3]]=X[3*i+j];
 vector<uint64_t> valid(words,~0ull);if(gdata.size()%64)valid.back()=(1ull<<(gdata.size()%64))-1;
 int done=0;for(int r=0;r<15;r++){int a[6];for(int k=0;k<6;k++)a[k]=Xall[subsets[r][k]];for(int m=1;m<64;m++){int s=0;for(int k=0;k<6;k++)if(m>>k&1)s^=a[k];if(!s){bool any=false;for(size_t w=0;w<words;w++){valid[w]&=good[r][m][w];any|=valid[w]!=0;}if(!any){prof[done]++;return;}}}done++;}
 withG++;prepP();uint64_t ct=0;for(auto w:valid)ct+=popcount(w);paired+=ct;
 for(size_t w=0;w<words;w++){auto m=valid[w];while(m){int b=countr_zero(m);m&=m-1;testM(gdata[64*w+b]);}}
}
void dfs(int d,Mask used){nodes[d]++;if(d==9){solutions++;pairtest();return;}
 int best=-1; Mask bm=0;int sz=33, tie=-1;
 for(int i=0;i<9;i++)if(!X[i]){
  Mask m=~used;int strength=0;
  for(int j:belongs[i]){auto &c=con[j];int vals[3],k=0,miss=0,pos=-1;for(int t=0;t<4;t++){int v=c.u[t];if(v==i){pos=t;continue;}vals[k++]=X[v];miss+=!X[v];}
   strength+=3-miss;
   if(!miss)m &= c.tab[pos][key(vals[0],vals[1],vals[2])];
   if(!m)return;
  }
  for(int j:belongs[i]){auto &c=con[j];for(int t=0;t<4;t++)if(c.u[t]==i){int other=c.u[t^1];int f=t<2?c.a:c.b;if(X[other])m&=~(1u<<(X[other]^f));}}
  int cnt=popcount(m);if(!cnt)return;if(cnt<sz||(cnt==sz&&strength>tie)){best=i;bm=m;sz=cnt;tie=strength;}
 }
 while(bm){int v=countr_zero(bm);bm&=bm-1;X[best]=v;dfs(d+1,used|(1u<<v));X[best]=0;}
}
int main(){setupG();setupTriples();for(int a=1;a<32;a++)for(int b=1;b<32;b++)for(int c=1;c<32;c++)if(a!=b&&a!=c&&b!=c&&(a^b^c)!=0){Mask p=(1u<<(a^b))|(1u<<(a^c))|(1u<<(b^c));tri[a][b][c]={p|(1u<<a)|(1u<<b)|(1u<<c)|(1u<<(a^b^c)),p};}
for(int a=0;a<3;a++)for(int b=0;b<3;b++){int j=3*a+b;auto &c=con[j];int k=0;for(int i=0;i<3;i++)if(i!=a)c.u[k++]=3*i+b;for(int i=0;i<3;i++)if(i!=b)c.u[k++]=3*a+i;c.a=fixedA[a];c.b=fixedB[b];for(int t=0;t<4;t++){belongs[c.u[t]].push_back(j);c.tab[t].resize(32768);}
for(int x=1;x<32;x++)if(!(unavailable>>x&1))for(int y=1;y<32;y++)if(!(unavailable>>y&1)&&y!=x)for(int z=1;z<32;z++)if(!(unavailable>>z&1)&&z!=x&&z!=y)for(int w=1;w<32;w++)if(!(unavailable>>w&1)&&w!=x&&w!=y&&w!=z&&allowed(c.a,c.b,x,y,z,w)){int v[4]={x,y,z,w};for(int t=0;t<4;t++){int a[3],k=0;for(int s=0;s<4;s++)if(s!=t)a[k++]=v[s];c.tab[t][key(a[0],a[1],a[2])]|=1u<<v[t];}}}
dfs(0,unavailable);for(int d=0;d<=9;d++)cout<<d<<" "<<nodes[d]<<endl;cout<<"solutions "<<solutions<<" with G "<<withG<<" paired "<<paired<<" M tested "<<mtested<<" valid M "<<validM<<" with M "<<withM<<endl;for(int i=0;i<15;i++)cout<<i<<" reject "<<prof[i]<<endl;assert(solutions==225840&&withG==22840&&paired==89120&&mtested==2851840&&validM==0&&withM==0);}
