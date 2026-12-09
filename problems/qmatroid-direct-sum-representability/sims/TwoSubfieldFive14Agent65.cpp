#include <bits/stdc++.h>
#include <omp.h>
#include <immintrin.h>
using namespace std;using U=uint32_t;using L=uint64_t;
constexpr int M=7,Q=1<<M,N=Q-1,F=0x83;
int lg[Q],ex[2*N],col[Q],col3[Q][Q],mult[Q][Q],iv[Q];vector<int> reps,keys3;
int mul(int a,int b){return mult[a][b];}int divi(int a,int b){return mul(a,iv[b]);}
int key3(int a,int b){int w[7]={1,a,b,a^1,b^1,a^b,a^b^1},ans=Q*Q;for(int u:w){int x=Q,y=Q;for(int v:w)if(u!=v)x=min(x,divi(v,u));for(int v:w)if(u!=v){int z=divi(v,u);if(z!=x&&z!=(x^1))y=min(y,z);}ans=min(ans,x*Q+y);}return ans;}
void init(){bool seen[Q]={};int a=1;for(int i=0;i<N;i++){assert(a&&!seen[a]);seen[a]=1;lg[a]=i;ex[i]=ex[i+N]=a;a<<=1;if(a&Q)a^=F;}assert(a==1);for(int a=1;a<Q;a++){iv[a]=ex[N-lg[a]];for(int b=1;b<Q;b++)mult[a][b]=ex[lg[a]+lg[b]];}fill(col,col+Q,-1);for(int a=2;a<Q;a++)if(col[a]<0){int i=reps.size(),r=a;reps.push_back(a);for(int j=0;j<3;j++){col[r]=col[r^1]=i;r=iv[r^1];}}assert(reps.size()==21);map<int,int> ids;for(int a=2;a<Q;a++)for(int b=2;b<Q;b++)if(b!=a&&b!=(a^1)){int k=key3(a,b);auto [it,newkey]=ids.emplace(k,ids.size());col3[a][b]=it->second;if(newkey)keys3.push_back(k);}assert(keys3.size()==93);cerr<<"internal classes "<<reps.size()<<" 3-space classes "<<keys3.size()<<'\n';}
constexpr int T=5,D=32;constexpr U top=1u<<31;
U lows[T],keep;unordered_map<U,U> witness;vector<L> table(1ull<<(D-T-1-6));vector<U> terms[D]; int ei[T][T];
U swapvar(U p,int i){int h=1<<i;U m=lows[i];return ((p&m)<<h)|((p&~m)>>h);}
U trans(U p,int i){return p^((p&~lows[i])>>(1<<i));}
U normalize(U p){assert(p);int j=31-__builtin_clz(p);for(int i=0;i<T;i++)if(!(j>>i&1))p=swapvar(p,i);for(int i=0;i<T;i++)if(p>>(31-(1<<i))&1)p=trans(p,i);return p;}
bool bad(U p){if(!p)return false;U x=_pext_u32(normalize(p),keep);return table[x>>6]>>(x&63)&1;}
void prepare(){keep=~top;for(int i=0;i<T;i++){keep &= ~(1u<<(31-(1<<i)));for(int j=0;j<D;j++)if(!(j>>i&1))lows[i]|=1u<<j;}int e=0;for(int i=0;i<T;i++)for(int j=0;j<T;j++)if(i!=j)ei[i][j]=e++;for(int s=0;s<D;s++){vector<int>a;for(int i=0;i<T;i++)if(s>>i&1)a.push_back(i);vector<int>b=a;do{U x=0;bool ok=true;for(int j=0;j<(int)a.size();j++){if(a[j]==b[j]){ok=false;break;}x|=1u<<ei[a[j]][b[j]];}if(ok)terms[s].push_back(x);}while(next_permutation(b.begin(),b.end()));}int cnt=0;for(U a=0;a<(1u<<e);a++){U p=top;for(int s=1;s<D;s++){int bit=0;for(U t:terms[s])bit^=(a&t)==t;if(bit)p|=1u<<(31-s);}U k=_pext_u32(p,keep);if(!(table[k>>6]>>(k&63)&1)){table[k>>6]|=1ull<<(k&63);witness.emplace(k,a);cnt++;}}cerr<<"det patterns "<<cnt<<'\n';assert(cnt==241269);}

constexpr int KQ=1<<(2*M);
int kmul(int x,int y){int a=x&(Q-1),b=x>>M,c=y&(Q-1),d=y>>M;int ac=mul(a,c),bd=mul(b,d);return (ac^bd)|((mul(a,d)^mul(b,c)^bd)<<M);}
int kconj(int x){return x^(x>>M);}
int kinv(int x){int a=x&(Q-1),b=x>>M;int n=mul(a,a)^mul(a,b)^mul(b,b);assert(n);return mul(a^b,iv[n])|(mul(b,iv[n])<<M);}
int kcolor[KQ];struct Ext {array<int,3> r;int sigma;};vector<Ext> ext;
void initext(){fill(kcolor,kcolor+KQ,-1);for(int x=Q;x<KQ;x++)if(kcolor[x]<0){Ext e;int r=x,i=ext.size();for(int j=0;j<3;j++){e.r[j]=r;kcolor[r]=kcolor[r^1]=i;r=kinv(r^1);}ext.push_back(e);}for(int i=0;i<(int)ext.size();i++){ext[i].sigma=kcolor[kconj(ext[i].r[0])];assert(ext[i].sigma>=0);}cerr<<"external classes "<<ext.size()<<'\n';assert(ext.size()==2710);}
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
 int B[18]={},rank=0,support=0;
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
 int products[32]={1},piv[18]={};U why[18]={},ker[32]={};int k=0;
 for(int i=0;i<5;i++)for(int j=0;j<(1<<i);j++)products[j+(1<<i)]=kmul(products[j],r[i]);
 for(int i=0;i<32;i++){int x=products[i];U w=1u<<i;while(x){int j=31-__builtin_clz(x);if(!piv[j]){piv[j]=x;why[j]=w;break;}x^=piv[j];w^=why[j];}if(!x){if(bad(w)){verifycarrier(w,r);return false;}ker[k++]=w;}}
 U p=0;for(L i=1;i<(1ull<<k);i++){p^=ker[__builtin_ctzll(i)];if(bad(p)){verifycarrier(p,r);return false;}}return true;
}

constexpr int K=2710, H=14;
int frob[K][H],orbmin[K],period[K];
struct Coord{int x,y;}; Coord co[K][3];
void coords(){for(int i=0;i<K;i++){int x=ext[i].r[0];orbmin[i]=i;period[i]=H;for(int e=0;e<H;e++){int j=kcolor[x];assert(j>=0);frob[i][e]=j;orbmin[i]=min(orbmin[i],j);if(e&&j==i)period[i]=min(period[i],e);x=kmul(x,x);}assert(x==ext[i].r[0]);for(int e=0;e<3;e++){int r=ext[i].r[e],a=r&(Q-1),b=r>>M;co[i][e]={iv[b],divi(a,b)};}}}
// Check whether the normalized sorted triple is the least Frobenius representative.
bool canonical(int i,int j,int k){if(orbmin[j]<i||orbmin[k]<i)return false;if(period[i]==H&&orbmin[j]>i&&orbmin[k]>i)return true;for(int e=1;e<H;e++){array<int,3>a={frob[i][e],frob[j][e],frob[k][e]};sort(a.begin(),a.end());if(a<array<int,3>{i,j,k})return false;}return true;}
using Big=__uint128_t;
struct Mask{Big w;int y;};
bool pairmask(int i,int j,Mask a[9]){int n=0;for(auto u:co[i])for(auto v:co[j]){int x=u.x,z=v.x,t=u.y^v.y;int w[8]={0,x,z,x^z,t,x^t,z^t,x^z^t};Big m=0;for(int u:w)m|=Big(1)<<u;if(__builtin_popcountll((L)m)+__builtin_popcountll((L)(m>>64))!=8)return false;a[n++]={m,u.y};}return true;}
bool allowed(int k,const Mask a[9]){for(int j=0;j<9;j++)for(auto c:co[k]){int y=c.y^a[j].y;Big test=(Big(1)<<c.x)|(Big(1)<<y)|(Big(1)<<(c.x^y));if(test&a[j].w)return false;}return true;}
// independent literal dimension check on each allowed external triple
bool literal(int i,int j,int k){for(auto a:co[i])for(auto b:co[j])for(auto c:co[k]){int p[M]={},rk=0;for(int x:{a.x,b.x,c.x,a.y^b.y,a.y^c.y})while(x){int h=31-__builtin_clz(x);if(!p[h]){p[h]=x;rk++;break;}x^=p[h];}if(rk!=5)return false;}return true;}

struct B{L a[4]={};bool any()const{return a[0]||a[1]||a[2]||a[3];}void set(int j){a[j>>6]|=1ull<<(j&63);}B operator&(const B&b)const{return {{a[0]&b.a[0],a[1]&b.a[1],a[2]&b.a[2],a[3]&b.a[3]}};}void erase(const B&b){for(int i=0;i<4;i++)a[i]&=~b.a[i];}int count()const{return __builtin_popcountll(a[0])+__builtin_popcountll(a[1])+__builtin_popcountll(a[2])+__builtin_popcountll(a[3]);}};
constexpr int NP=210,C=93+21+1;
B covers[C],all,graph[K*(K-1)/2];
int ckey[Q][Q],ip[21][21],perm[H][NP];vector<pair<int,int>> ipairs;
inline int eid(int i,int j){if(i>j)swap(i,j);assert(i<j);return j*(j-1)/2+i;}
void prepinternal(){
 for(int a=0;a<Q;a++)for(int b=0;b<Q;b++){
  if(a<2&&b<2)ckey[a][b]=C-1;
  else if(a<2)ckey[a][b]=93+col[b];
  else if(b<2||a==b||a==(b^1))ckey[a][b]=93+col[a];
  else ckey[a][b]=col3[a][b];
 }
 for(int i=0;i<21;i++)for(int j=i+1;j<21;j++){
  int t=ipairs.size();ip[i][j]=ip[j][i]=t;ipairs.push_back({i,j});all.set(t);covers[C-1].set(t);
  int x=reps[i];for(int a=0;a<3;a++){
   int y=reps[j];for(int b=0;b<3;b++){
    int w[7]={1,x,y,x^1,y^1,x^y,x^y^1};assert(col3[x][y]>=0);covers[col3[x][y]].set(t);
    for(int u=0;u<7;u++)for(int v=u+1;v<7;v++)covers[93+col[divi(w[u],w[v])]].set(t);
    y=iv[y^1];
   }x=iv[x^1];
  }
 }
 assert(ipairs.size()==NP);
 for(int t=0;t<NP;t++){auto[i,j]=ipairs[t];int a=reps[i],b=reps[j];for(int e=0;e<H;e++){perm[e][t]=ip[col[a]][col[b]];a=mul(a,a);b=mul(b,b);}}
}
// Exact rank <=3 coefficient-space key; every argument is an element of E.
int key4(int a,int b,int c,int d){assert(a);int x=divi(b,a),y=divi(c,a),z=divi(d,a);if(x<2)swap(x,y);if(x<2)swap(x,z);if(x<2)return C-1;if(y<2||y==x||y==(x^1))swap(y,z);if(y<2||y==x||y==(x^1))return 93+col[x];assert(z==0||z==1||z==x||z==y||z==(x^1)||z==(y^1)||z==(x^y)||z==(x^y^1));return col3[x][y];}
// True four-variable determinant table. All 2^12 binary zero-diagonal matrices;
// normalized mask has full coefficient 1 and vanishing degree-three coefficients.
uint8_t bad4[65536];
void prepare4(){constexpr int n=4;int ids[n][n],m=0;for(int i=0;i<n;i++)for(int j=0;j<n;j++)if(i!=j)ids[i][j]=m++;vector<int> terms[16];for(int s=1;s<16;s++){vector<int>a;for(int i=0;i<n;i++)if(s>>i&1)a.push_back(i);auto b=a;do{int p=0;bool ok=true;for(int i=0;i<(int)a.size();i++){if(a[i]==b[i]){ok=false;break;}p|=1<<ids[a[i]][b[i]];}if(ok)terms[s].push_back(p);}while(next_permutation(b.begin(),b.end()));}bool norm[65536]={};int cnt=0;for(int a=0;a<(1<<m);a++){int p=1<<15;for(int s=1;s<16;s++){int bit=0;for(int v:terms[s])bit^=(a&v)==v;if(bit)p|=1<<(15-s);}if(!norm[p]){norm[p]=true;cnt++;}}int lows[4]={};for(int i=0;i<n;i++)for(int j=0;j<16;j++)if(!(j>>i&1))lows[i]|=1<<j;int num=0;for(int p=1;p<65536;p++){int x=p,j=31-__builtin_clz(p);for(int i=0;i<n;i++)if(!(j>>i&1)){int d=1<<i;x=((x&lows[i])<<d)|((x&~lows[i])>>d);}for(int i=0;i<n;i++)if(x>>(15-(1<<i))&1)x^=(x&~lows[i])>>(1<<i);bad4[p]=norm[x];assert(bool(bad4[p])==bad(U(p)));num+=bad4[p];}cerr<<"four normalized patterns "<<cnt<<" all "<<num<<'\n';}
bool det4(const array<int,4>&r){int products[16]={1},piv[2*M]={};int why[2*M]={},ker[16]={},k=0;for(int i=0;i<4;i++)for(int j=0;j<(1<<i);j++)products[j+(1<<i)]=kmul(products[j],r[i]);for(int i=0;i<16;i++){int x=products[i],w=1<<i;while(x){int j=31-__builtin_clz(x);if(!piv[j]){piv[j]=x;why[j]=w;break;}x^=piv[j];w^=why[j];}if(!x){if(bad4[w])return false;ker[k++]=w;}}int p=0;for(int i=1;i<(1<<k);i++){p^=ker[__builtin_ctz(i)];if(bad4[p])return false;}return true;}
bool canonical2(int i,int j){if(orbmin[j]<i)return false;if(period[i]==H&&orbmin[j]>i)return true;for(int e=1;e<H;e++){int a=frob[i][e],b=frob[j][e];if(min(a,b)<i||(min(a,b)==i&&max(a,b)<j))return false;}return true;}
void buildgraph(const vector<int>&er){atomic<L> visits{0},tested{0},good{0};
#pragma omp parallel for schedule(dynamic,1)
for(int z=0;z<(int)er.size();z++){int i=er[z];L v=0,t=0,g=0;for(int j=i+1;j<K;j++){if(!canonical2(i,j))continue;v++;B b=all;for(auto u:co[i])for(auto w:co[j])b.erase(covers[ckey[divi(w.x,u.x)][divi(u.y^w.y,u.x)]]);B goodmask;for(int a=0;a<4;a++)while(b.a[a]){int k=a*64+__builtin_ctzll(b.a[a]);b.a[a]&=b.a[a]-1;assert(k<NP);auto[x,y]=ipairs[k];t++;if(det4({reps[x],reps[y],ext[i].r[0],ext[j].r[0]})){g++;goodmask.set(k);}}
 // Fill every Frobenius translate, simultaneously transporting the internal pair.
 for(int e=0;e<H;e++){B next;for(int a=0;a<4;a++){L u=goodmask.a[a];while(u){int k=a*64+__builtin_ctzll(u);u&=u-1;next.set(perm[e][k]);}}graph[eid(frob[i][e],frob[j][e])]=next;}}
 visits+=v;tested+=t;good+=g;}
 L sum=0;for(int e=0;e<H;e++){L f=0,c2=0;for(int i=0;i<K;i++){int j=frob[i][e];if(j==i)f++;else if(frob[j][e]==i)c2++;}assert(c2%2==0);sum+=f*(f-1)/2+c2/2;}assert(sum%H==0&&sum/H==visits);
 L edges=0;for(auto b:graph)edges+=b.count();cerr<<"graph pair orbits "<<visits<<" four tests "<<tested<<" good orbit edges "<<good<<" total edges "<<edges<<'\n';
}
// If three outside projection lines are distinct, normalize them to 1,t,1+t.
// A relation among four E-vectors is linear in t, hence at most 15 candidate t.
// Remove every internal pair covered by such a rank <=3 coefficient space.
void refine(int i,int j,int k,B&b){for(auto x:co[i])for(auto y:co[j])for(auto z:co[k]){int a[4]={x.x,0,z.x,x.y^z.y},d[4]={0,y.x,z.x,y.y^z.y};int A[16]={},D[16]={};for(int f=1;f<16;f++){int q=__builtin_ctz(f);A[f]=A[f^(1<<q)]^a[q];D[f]=D[f^(1<<q)]^d[q];assert(A[f]||D[f]);if(!D[f])continue;int t=divi(A[f],D[f]);if(t<2)continue;int w=mul(t,y.x),v=mul(t^1,z.x),u=(x.y^z.y)^mul(t,y.y^z.y);b.erase(covers[key4(x.x,w,v,u)]);if(!b.any())return;}}}
int main(int argc,char**argv){init();initext();prepare();prepare4();coords();prepinternal();vector<int> er;for(int i=0;i<K;i++)if(orbmin[i]==i)er.push_back(i);int lo=argc>1?atoi(argv[1]):0,hi=argc>2?atoi(argv[2]):er.size();assert(lo>=0&&hi<=int(er.size())&&lo<=hi);L sum=0;for(int e=0;e<H;e++){L f=0,c2=0,c3=0;for(int i=0;i<K;i++){int j=frob[i][e],k=frob[j][e];if(j==i)f++;else if(k==i)c2++;else if(frob[k][e]==i)c3++;}assert(c2%2==0&&c3%3==0);sum+=f*(f-1)*(f-2)/6+f*c2/2+c3/3;}assert(sum%H==0);L expected=sum/H;cerr<<"external orbits "<<er.size()<<" triple orbits Burnside "<<expected<<" range "<<lo<<' '<<hi<<'\n';buildgraph(er);atomic<L> visited{0},triangles{0},live{0},before{0},after{0},wins{0};
#pragma omp parallel for schedule(dynamic,1)
for(int z=lo;z<hi;z++){int i=er[z];L v=0,tr=0,l=0,b0=0,b1=0,w=0;for(int j=i+1;j<K;j++){if(orbmin[j]<i)continue;Mask a[9];bool ok=pairmask(i,j,a);B e=graph[eid(i,j)];for(int k=j+1;k<K;k++){if(!canonical(i,j,k))continue;v++;if(!ok||!e.any())continue;B b=e&graph[eid(i,k)]&graph[eid(j,k)];if(!b.any())continue;tr++;if(!allowed(k,a))continue;l++;assert(literal(i,j,k));b0+=b.count();refine(i,j,k,b);b1+=b.count();for(int q=0;q<4;q++)while(b.a[q]){int h=q*64+__builtin_ctzll(b.a[q]);b.a[q]&=b.a[q]-1;auto[x,y]=ipairs[h];array<int,5>r={reps[x],reps[y],ext[i].r[0],ext[j].r[0],ext[k].r[0]};if(kdet(r)){w++;
#pragma omp critical
 cout<<"WITNESS "<<r[0]<<' '<<r[1]<<' '<<r[2]<<' '<<r[3]<<' '<<r[4]<<'\n'<<flush;}}}}
 visited+=v;triangles+=tr;live+=l;before+=b0;after+=b1;wins+=w;if(z%5==0){
#pragma omp critical
 cerr<<"z "<<z<<" visits "<<visited<<" triangles "<<triangles<<" live "<<live<<" before "<<before<<" after "<<after<<" wins "<<wins<<'\n';}}
if(lo==0&&hi==(int)er.size())assert(visited==expected);
cerr<<"DONE "<<lo<<' '<<hi<<" visits "<<visited<<" triangles "<<triangles<<" live "<<live<<" before "<<before<<" after "<<after<<" wins "<<wins<<'\n';}
