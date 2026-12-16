#include <bits/stdc++.h>
#include <omp.h>
#include <immintrin.h>
using namespace std; using U=uint32_t;using L=uint64_t;
constexpr int M=5,Q=1<<M,N=Q-1,POLY=0x25,K=1<<15,H=15,NE=5456;
int ex[2*N],lg[Q],mul[Q][Q],iv[Q];
void init(){bool seen[Q]={};int x=1;for(int e=0;e<N;e++){assert(x&&!seen[x]);seen[x]=1;lg[x]=e;ex[e]=ex[e+N]=x;x<<=1;if(x&Q)x^=POLY;}assert(x==1);for(int a=1;a<Q;a++){iv[a]=ex[N-lg[a]];for(int b=1;b<Q;b++)mul[a][b]=ex[lg[a]+lg[b]];}for(int x=0;x<Q;x++)assert((mul[mul[x][x]][x]^x^1)!=0);}
// K=E[w], w^3=w+1.
int kmul(int x,int y){int a=x&(Q-1),b=(x>>M)&(Q-1),c=x>>(2*M),d=y&(Q-1),e=(y>>M)&(Q-1),f=y>>(2*M);int z0=mul[a][d],z1=mul[a][e]^mul[b][d],z2=mul[a][f]^mul[b][e]^mul[c][d],z3=mul[b][f]^mul[c][e],z4=mul[c][f];return (z0^z3)|((z1^z3^z4)<<M)|((z2^z4)<<(2*M));}
int kinv(int x){assert(x);int y=1,n=K-2;while(n){if(n&1)y=kmul(y,x);x=kmul(x,x);n>>=1;}return y;}
struct C{int a,b,c,dir;};struct Ext{array<int,3> r;array<C,3> co;L mask;};vector<Ext> ext;int col[K],frob[NE][H],orbmin[NE],period[NE];
void classes(){fill(col,col+K,-1);set<L> masks;for(int x=Q;x<K;x++)if(col[x]<0){Ext e;int r=x,i=ext.size();e.mask=0;for(int j=0;j<3;j++){e.r[j]=r;col[r]=col[r^1]=i;int a=r&(Q-1),b=(r>>M)&(Q-1),c=r>>(2*M);int dir=c?mul[b][iv[c]]:Q;assert(!(e.mask>>dir&1));e.mask|=1ull<<dir;e.co[j]={a,b,c,dir};r=kinv(r^1);}assert(r==x);assert(masks.insert(e.mask).second);ext.push_back(e);}assert(ext.size()==NE&&masks.size()==NE);cerr<<"external classes "<<ext.size()<<" distinct direction triples "<<masks.size()<<'\n';for(int i=0;i<NE;i++){int x=ext[i].r[0];orbmin[i]=i;period[i]=H;for(int e=0;e<H;e++){int j=col[x];assert(j>=0);frob[i][e]=j;orbmin[i]=min(orbmin[i],j);if(e&&j==i)period[i]=min(period[i],e);x=kmul(x,x);}assert(x==ext[i].r[0]);}}
bool canon(int i,int j,int k){if(orbmin[j]<i||orbmin[k]<i)return false;if(period[i]==H&&orbmin[j]>i&&orbmin[k]>i)return true;for(int e=1;e<H;e++){array<int,3>a={frob[i][e],frob[j][e],frob[k][e]};sort(a.begin(),a.end());if(a<array<int,3>{i,j,k})return false;}return true;}
int det(C a,C b){return mul[a.b][b.c]^mul[a.c][b.b];}
uint8_t rank4[1<<20];void prep(){for(int a=0;a<Q;a++)for(int b=0;b<Q;b++)for(int c=0;c<Q;c++)for(int d=0;d<Q;d++){int x[4]={a,b,c,d};int p[M]={},r=0;for(int u:x)while(u){int j=31-__builtin_clz(u);if(!p[j]){p[j]=u;r++;break;}u^=p[j];}rank4[a|(b<<M)|(c<<(2*M))|(d<<(3*M))]=(r==4);}}
struct Pair {uint8_t det,ea,eb;}; // no projection direction overlap in pairs retained.
bool survive(int i,int j,int k,const Pair pa[3][3]){for(int a=0;a<3;a++)for(int b=0;b<3;b++){C x=ext[i].co[a],y=ext[j].co[b];auto p=pa[a][b];assert(p.det);for(C z:ext[k].co){int u=det(y,z),v=det(x,z),w=p.det;assert(u&&v);int s=mul[u][x.a]^mul[v][y.a]^mul[w][z.a];if(!rank4[u|(v<<M)|(w<<(2*M))|(s<<(3*M))])return false;}}return true;}
constexpr int T=5,D=32;constexpr U top=1u<<31;
U lows[T],keep;unordered_map<U,U> witness;vector<L> table(1ull<<(D-T-1-6));vector<U> terms[D]; int ei[T][T];
U swapvar(U p,int i){int h=1<<i;U m=lows[i];return ((p&m)<<h)|((p&~m)>>h);}
U trans(U p,int i){return p^((p&~lows[i])>>(1<<i));}
U normalize(U p){assert(p);int j=31-__builtin_clz(p);for(int i=0;i<T;i++)if(!(j>>i&1))p=swapvar(p,i);for(int i=0;i<T;i++)if(p>>(31-(1<<i))&1)p=trans(p,i);return p;}
bool bad(U p){if(!p)return false;U x=_pext_u32(normalize(p),keep);return table[x>>6]>>(x&63)&1;}
void prepare(){keep=~top;for(int i=0;i<T;i++){keep &= ~(1u<<(31-(1<<i)));for(int j=0;j<D;j++)if(!(j>>i&1))lows[i]|=1u<<j;}int e=0;for(int i=0;i<T;i++)for(int j=0;j<T;j++)if(i!=j)ei[i][j]=e++;for(int s=0;s<D;s++){vector<int>a;for(int i=0;i<T;i++)if(s>>i&1)a.push_back(i);vector<int>b=a;do{U x=0;bool ok=true;for(int j=0;j<(int)a.size();j++){if(a[j]==b[j]){ok=false;break;}x|=1u<<ei[a[j]][b[j]];}if(ok)terms[s].push_back(x);}while(next_permutation(b.begin(),b.end()));}int cnt=0;for(U a=0;a<(1u<<e);a++){U p=top;for(int s=1;s<D;s++){int bit=0;for(U t:terms[s])bit^=(a&t)==t;if(bit)p|=1u<<(31-s);}U k=_pext_u32(p,keep);if(!(table[k>>6]>>(k&63)&1)){table[k>>6]|=1ull<<(k&63);witness.emplace(k,a);cnt++;}}cerr<<"det patterns "<<cnt<<'\n';assert(cnt==241269);}

// Each rejected kernel vector is checked by explicit K-kernel and F-carrier extraction,
// independently of the principal-minor test which selected it.
void verifycarrier(U p,const array<int,5>&r){
 array<int,5> z=r;int j=31-__builtin_clz(p);
 for(int i=0;i<5;i++)if(!(j>>i&1)){p=swapvar(p,i);z[i]=kinv(z[i]);}
 for(int i=0;i<5;i++)if(p>>(31-(1<<i))&1){p=trans(p,i);z[i]^=1;}
 U k=_pext_u32(p,keep),a=witness.at(k);
 int A[5][5],G[5][5];
 for(int i=0;i<5;i++)for(int j=0;j<5;j++)G[i][j]=A[i][j]=(i==j?0:int((a>>ei[i][j])&1));
 for(int i=0;i<5;i++)G[i][i]=z[i];
 int piv[5],rk=0;
 for(int j=0;j<5;j++){
  int t=rk;while(t<5&&!G[t][j])t++;if(t==5)continue;
  for(int h=0;h<5;h++)swap(G[t][h],G[rk][h]);
  int u=kinv(G[rk][j]);for(int h=0;h<5;h++)G[rk][h]=kmul(G[rk][h],u);
  for(int t=0;t<5;t++)if(t!=rk){int v=G[t][j];for(int h=0;h<5;h++)G[t][h]^=kmul(v,G[rk][h]);}
  piv[rk++]=j;
 }
 assert(rk<5);bool pivot[5]={};for(int i=0;i<rk;i++)pivot[piv[i]]=true;
 int f=0;while(pivot[f])f++;int x[5]={};x[f]=1;for(int i=0;i<rk;i++)x[piv[i]]=G[i][f];
 int B[H]={},rank=0,support=0;
 for(int i=0;i<5;i++){
  int t=0;for(int j=0;j<5;j++)if(A[i][j])t^=x[j];assert(t==kmul(x[i],z[i]));
  if(!x[i])continue;support++;int b=kmul(x[i],z[i]),c[3]={x[i],b,x[i]^b};assert(c[0]&&c[1]&&c[2]);
  // Find an actual scale for the ORIGINAL ratio, rather than assuming a
  // Mobius transformation has preserved the scalar class.
  int v=0,w=0;for(int h:c){int y=kmul(h,r[i]);if(y==c[0]||y==c[1]||y==c[2]){v=h;w=y;break;}}
  assert(v&&w&&v!=w);
  for(int y:{v,w})while(y){int j=31-__builtin_clz(y);if(!B[j]){B[j]=y;rank++;break;}y^=B[j];}
 }
 assert(support&&rank<=support);
}
bool kdet(const array<int,5>&r){
 int products[32]={1},piv[H]={};U why[H]={},ker[32]={};int k=0;
 for(int i=0;i<5;i++)for(int j=0;j<(1<<i);j++)products[j+(1<<i)]=kmul(products[j],r[i]);
 for(int i=0;i<32;i++){int x=products[i];U w=1u<<i;while(x){int j=31-__builtin_clz(x);if(!piv[j]){piv[j]=x;why[j]=w;break;}x^=piv[j];w^=why[j];}if(!x){if(bad(w)){verifycarrier(w,r);return false;}ker[k++]=w;}}
 U p=0;for(L i=1;i<(1ull<<k);i++){p^=ker[__builtin_ctzll(i)];if(bad(p)){verifycarrier(p,r);return false;}}return true;
}

vector<int> internal_reps;
void internalclasses(){set<int> seen;for(int x=2;x<Q;x++)if(!seen.count(x)){internal_reps.push_back(x);int r=x;for(int j=0;j<3;j++){seen.insert(r);seen.insert(r^1);r=iv[r^1];}}assert(internal_reps.size()==5);}
int main(int argc,char**argv){init();classes();prep();prepare();internalclasses();vector<int> er;for(int i=0;i<NE;i++)if(orbmin[i]==i)er.push_back(i);int lo=argc>1?atoi(argv[1]):0,hi=argc>2?atoi(argv[2]):er.size();assert(lo>=0&&hi<=int(er.size())&&lo<=hi);L sum=0;for(int e=0;e<H;e++){L f=0,c2=0,c3=0;for(int i=0;i<NE;i++){int j=frob[i][e],k=frob[j][e];if(j==i)f++;else if(k==i)c2++;else if(frob[k][e]==i)c3++;}assert(c2%2==0&&c3%3==0);sum+=f*(f-1)*(f-2)/6+f*c2/2+c3/3;}assert(sum%H==0);L expected=sum/H;cerr<<"external orbits "<<er.size()<<" triple orbits "<<expected<<" range "<<lo<<' '<<hi<<'\n';atomic<L> visited{0},disjoint{0},resid{0},checked{0},wins{0};
#pragma omp parallel for schedule(dynamic,1)
for(int z=lo;z<hi;z++){int i=er[z];L v=0,d=0,rc=0,ck=0,w=0;for(int j=i+1;j<NE;j++){if(orbmin[j]<i)continue;L mask=ext[i].mask|ext[j].mask;bool ok=!(ext[i].mask&ext[j].mask);Pair pa[3][3];if(ok)for(int a=0;a<3;a++)for(int b=0;b<3;b++){int dd=det(ext[i].co[a],ext[j].co[b]);assert(dd);pa[a][b]={(uint8_t)dd,0,0};}for(int k=j+1;k<NE;k++){if(!canon(i,j,k))continue;v++;if(!ok||(mask&ext[k].mask))continue;d++;if(survive(i,j,k,pa)){rc++;for(int a=0;a<5;a++)for(int b=a+1;b<5;b++){ck++;array<int,5> r={internal_reps[a],internal_reps[b],ext[i].r[0],ext[j].r[0],ext[k].r[0]};if(kdet(r)){w++;
#pragma omp critical
{cout<<"WITNESS";for(int x:r)cout<<' '<<x;cout<<'\n'<<flush;}}}}}}visited+=v;disjoint+=d;resid+=rc;checked+=ck;wins+=w;if(z%5==0){
#pragma omp critical
cerr<<"z "<<z<<" visits "<<visited<<" disjoint "<<disjoint<<" residual triples "<<resid<<" final checks "<<checked<<" wins "<<wins<<'\n';}}
if(lo==0&&hi==(int)er.size())assert(visited==expected);cerr<<"DONE "<<lo<<' '<<hi<<" visits "<<visited<<" disjoint "<<disjoint<<" residual triples "<<resid<<" final checks "<<checked<<" wins "<<wins<<'\n';}
