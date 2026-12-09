#include <bits/stdc++.h>
#include <omp.h>
#include <immintrin.h>
using namespace std;using U=uint32_t;using L=uint64_t;
constexpr int M=8,Q=1<<M,N=Q-1,F=0x11d,H=2*M,NI=43,NS=381,NE=10880; int delta;
int lg[Q],ex[2*N],col[Q],col3[Q][Q],mult[Q][Q],iv[Q];vector<int> reps,keys3;
int mul(int a,int b){return mult[a][b];}int divi(int a,int b){return mul(a,iv[b]);}
int key3(int a,int b){int w[7]={1,a,b,a^1,b^1,a^b,a^b^1},ans=Q*Q;for(int u:w){int x=Q,y=Q;for(int v:w)if(u!=v)x=min(x,divi(v,u));for(int v:w)if(u!=v){int z=divi(v,u);if(z!=x&&z!=(x^1))y=min(y,z);}ans=min(ans,x*Q+y);}return ans;}
void init(){bool seen[Q]={};int a=1;for(int i=0;i<N;i++){assert(a&&!seen[a]);seen[a]=1;lg[a]=i;ex[i]=ex[i+N]=a;a<<=1;if(a&Q)a^=F;}assert(a==1);for(int a=1;a<Q;a++){iv[a]=ex[N-lg[a]];for(int b=1;b<Q;b++)mult[a][b]=ex[lg[a]+lg[b]];}fill(col,col+Q,-1);for(int a=2;a<Q;a++)if(col[a]<0){int i=reps.size(),r=a;reps.push_back(a);for(int j=0;j<3;j++){col[r]=col[r^1]=i;r=iv[r^1];}}assert(reps.size()==NI);map<int,int> ids;for(int a=2;a<Q;a++)for(int b=2;b<Q;b++)if(b!=a&&b!=(a^1)){int k=key3(a,b);auto [it,newkey]=ids.emplace(k,ids.size());col3[a][b]=it->second;if(newkey)keys3.push_back(k);}assert(keys3.size()==NS);cerr<<"plane classes "<<reps.size()<<" 3-space classes "<<keys3.size()<<'\n';}
vector<array<uint8_t,4>> covers;
uint8_t cof(const array<int,2>&rows,int omit){int cols[2],k=0;for(int j=0;j<3;j++)if(j!=omit)cols[k++]=j;int p[2]={0,1};uint8_t out=0;do{uint8_t cur=1;for(int i=0;i<2;i++){int j=cols[p[i]],v=(rows[i]>>(2*j))&3;uint8_t z=0;if(v&1)z^=cur;if(v&2)z^=cur<<(1<<j);cur=z;}out^=cur;}while(next_permutation(p,p+2));return out;}
void prep(){int total=0;for(int p0=0;p0<6;p0++)for(int p1=p0+1;p1<6;p1++){int pm=(1<<p0)|(1<<p1),ps[2]={p0,p1};vector<pair<int,int>> free;for(int i=0;i<2;i++)for(int j=ps[i]+1;j<6;j++)if(!(pm>>j&1))free.push_back({i,j});for(int f=0;f<(1<<(int)free.size());f++){array<int,2> r={1<<p0,1<<p1};for(int i=0;i<(int)free.size();i++)if(f>>i&1)r[free[i].first]|=1<<free[i].second;uint8_t c[3];bool ok=true;for(int j=0;j<3;j++){c[j]=cof(r,j);if(!c[j])ok=false;}total++;
 // Independent literal strictness check: dim(H intersect E_J) = 2-rank(projection outside J).
 bool strict=true;
 for(int J=1;J<7;J++){
  int outside=0;for(int z=0;z<3;z++)if(!(J>>z&1))outside|=3<<(2*z);
  int x=r[0]&outside,y=r[1]&outside;
  int rank=(x||y)?((x&&y&&x!=y)?2:1):0;
  if(2-rank>__builtin_popcount((unsigned)J)-1)strict=false;
 }
 assert(strict==ok);if(!ok)continue;array<uint8_t,4>w;int k=0;for(int j=0;j<6;j++)if(!(pm>>j&1))w[k++]=c[j/2]<<((j%2)*(1<<(j/2)));covers.push_back(w);}}cerr<<"RREF "<<total<<" strict "<<covers.size()<<'\n';}
vector<array<int,3>> triples;void goodtriples(bool all=false){vector<vector<int>> ori(NI);for(int i=0;i<NI;i++){int r=reps[i];for(int j=0;j<3;j++){ori[i].push_back(r);r=iv[r^1];}}vector<bitset<NI>> badpair(NI*NI);for(int i=0;i<NI;i++)for(int j=i+1;j<NI;j++)for(int a:ori[i])for(int b:ori[j]){int w[7]={1,a,b,a^1,b^1,a^b,a^b^1};for(int x=0;x<7;x++)for(int y=x+1;y<7;y++)badpair[i*NI+j].set(col[divi(w[x],w[y])]);}set<array<int,3>> seen;int count=0;for(int i=0;i<NI;i++)for(int j=i+1;j<NI;j++)for(int k=j+1;k<NI;k++){if(badpair[i*NI+j][k])continue;count++;array<int,3> r={reps[i],reps[j],reps[k]},key={i,j,k};for(int t=0;t<M-1;t++){for(int&x:r)x=mul(x,x);array<int,3> kk={col[r[0]],col[r[1]],col[r[2]]};sort(kk.begin(),kk.end());key=min(key,kk);}if(all || seen.insert(key).second)triples.push_back({reps[i],reps[j],reps[k]});}cerr<<"good triples "<<count<<(all?" retained ":" orbits ")<<triples.size()<<'\n';}
vector<array<int,3>> hyper;void prephyp(){for(int a=1;a<16;a++){array<int,3> b;int k=0;for(int j=0;j<4;j++)if(j!=__builtin_ctz(a)){b[k++]=(1<<j)|(((__builtin_parity(a&(1<<j))))<<__builtin_ctz(a));}assert(k==3);hyper.push_back(b);}}
constexpr int T=5,D=32;constexpr U top=1u<<31;
U lows[T],keep;unordered_map<U,U> witness;vector<L> table(1ull<<(D-T-1-6));vector<U> terms[D]; int ei[T][T];
U swapvar(U p,int i){int h=1<<i;U m=lows[i];return ((p&m)<<h)|((p&~m)>>h);}
U trans(U p,int i){return p^((p&~lows[i])>>(1<<i));}
U normalize(U p){assert(p);int j=31-__builtin_clz(p);for(int i=0;i<T;i++)if(!(j>>i&1))p=swapvar(p,i);for(int i=0;i<T;i++)if(p>>(31-(1<<i))&1)p=trans(p,i);return p;}
bool bad(U p){if(!p)return false;U x=_pext_u32(normalize(p),keep);return table[x>>6]>>(x&63)&1;}
void prepare(){keep=~top;for(int i=0;i<T;i++){keep &= ~(1u<<(31-(1<<i)));for(int j=0;j<D;j++)if(!(j>>i&1))lows[i]|=1u<<j;}int e=0;for(int i=0;i<T;i++)for(int j=0;j<T;j++)if(i!=j)ei[i][j]=e++;for(int s=0;s<D;s++){vector<int>a;for(int i=0;i<T;i++)if(s>>i&1)a.push_back(i);vector<int>b=a;do{U x=0;bool ok=true;for(int j=0;j<(int)a.size();j++){if(a[j]==b[j]){ok=false;break;}x|=1u<<ei[a[j]][b[j]];}if(ok)terms[s].push_back(x);}while(next_permutation(b.begin(),b.end()));}int cnt=0;for(U a=0;a<(1u<<e);a++){U p=top;for(int s=1;s<D;s++){int bit=0;for(U t:terms[s])bit^=(a&t)==t;if(bit)p|=1u<<(31-s);}U k=_pext_u32(p,keep);if(!(table[k>>6]>>(k&63)&1)){table[k>>6]|=1ull<<(k&63);witness.emplace(k,a);cnt++;}}cerr<<"det patterns "<<cnt<<'\n';assert(cnt==241269);}

constexpr int KQ=1<<H;
void initdelta(){for(int a=1;a<Q;a++){int tr=0,x=a;for(int e=0;e<M;e++){tr^=x;x=mul(x,x);}assert(tr==0||tr==1);if(tr){delta=a;break;}}assert(delta);for(int a=0;a<Q;a++)assert((mul(a,a)^a^delta)!=0);cerr<<"quadratic delta "<<delta<<'\n';}
int kmul(int x,int y){int a=x&(Q-1),b=x>>M,c=y&(Q-1),d=y>>M;int ac=mul(a,c),bd=mul(b,d);return (ac^mul(delta,bd))|((mul(a,d)^mul(b,c)^bd)<<M);}
int kconj(int x){return x^(x>>M);}
int kinv(int x){int a=x&(Q-1),b=x>>M;int n=mul(a,a)^mul(a,b)^mul(delta,mul(b,b));assert(n);return mul(a^b,iv[n])|(mul(b,iv[n])<<M);}
int kcolor[KQ];struct Ext {array<int,3> r;int sigma;};vector<Ext> ext;
void initext(){fill(kcolor,kcolor+KQ,-1);for(int x=Q;x<KQ;x++)if(kcolor[x]<0){Ext e;int r=x,i=ext.size();for(int j=0;j<3;j++){e.r[j]=r;kcolor[r]=kcolor[r^1]=i;r=kinv(r^1);}ext.push_back(e);}for(int i=0;i<(int)ext.size();i++){ext[i].sigma=kcolor[kconj(ext[i].r[0])];assert(ext[i].sigma>=0);}cerr<<"external classes "<<ext.size()<<'\n';assert(ext.size()==NE);}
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
struct Tab {uint16_t ad[Q],vd[Q];};
void maketab(int r,Tab& t){int a=r&(Q-1),b=r>>M;int u=iv[b],v=mul(a,u);for(int d=1;d<Q;d++){t.ad[d]=mul(v,d);t.vd[d]=mul(u,d);}}


constexpr int C=NS+NI, MAXTRIP=NI*(NI-1)*(NI-2)/6, NW=(MAXTRIP+511)/512*8;
alignas(64) L holes[C][NW];
int freq[C], ckey[Q][Q], orbitmin[NE], period[NE];
int frob[NE][H];
void masks(){
 assert(triples.size()<=MAXTRIP);
 for(int u=0;u<Q;u++)for(int v=1;v<Q;v++){
  if(u<2)ckey[u][v]=v<2?-1:NS+col[v];
  else if(v==1||v==u||v==(u^1))ckey[u][v]=NS+col[u];
  else ckey[u][v]=col3[u][v];
 }
 // Store a bit for each internal triple not covered by the coefficient space.
 // Each thread fills its own 64-triple word, no shared word updates.
 #pragma omp parallel for schedule(dynamic,1)
 for(int t=0;t<(int(triples.size())+63)/64;t++){
  for(int n=t*64;n<min(t*64+64,int(triples.size()));n++){
   auto r=triples[n];int mon[8]={1},ev[256]={};
   for(int i=0;i<3;i++)for(int j=0;j<(1<<i);j++)mon[j+(1<<i)]=mul(mon[j],r[i]);
   for(int i=1;i<256;i++){int j=__builtin_ctz(i);ev[i]=ev[i^(1<<j)]^mon[j];}
   bitset<C> out;
   for(auto&cw:covers){int w[16]={};for(int i=1;i<16;i++){int j=__builtin_ctz(i);w[i]=w[i^(1<<j)]^ev[cw[j]];assert(w[i]);}
    for(auto [a,b,c]:hyper){int x=divi(w[b],w[a]),y=divi(w[c],w[a]);assert(x>1&&y>1&&x!=y&&x!=(y^1));out.set(col3[x][y]);}
    for(int i=1;i<16;i++)for(int j=i+1;j<16;j++)if(j<(i^j))out.set(NS+col[divi(w[i],w[j])]);
    if(out.all())break;
   }
   for(int k=0;k<C;k++)if(!out[k])holes[k][t]|=1ull<<(n%64);
  }
 }
 int nonzero=0,minpos=INT_MAX,maxfreq=0,nonzero2=0;
 for(int i=0;i<C;i++){for(int j=0;j<NW;j++)freq[i]+=__builtin_popcountll(holes[i][j]);if(freq[i]){nonzero++;minpos=min(minpos,freq[i]);maxfreq=max(maxfreq,freq[i]);if(i>=NS)nonzero2++;}}
 cerr<<"mask rows "<<C<<" nonzero "<<nonzero<<" nonzero2 "<<nonzero2<<" minpos "<<minpos<<" max "<<maxfreq<<" words "<<NW<<'\n';
 for(int i=0;i<(int)ext.size();i++){int x=ext[i].r[0];orbitmin[i]=i;period[i]=H;for(int e=0;e<H;e++){int j=kcolor[x];assert(j>=0);frob[i][e]=j;orbitmin[i]=min(orbitmin[i],j);if(e&&j==i)period[i]=min(period[i],e);x=kmul(x,x);}assert(x==ext[i].r[0]);}
}
int getkey(int s,const Tab&t){int c=s&(Q-1),d=s>>M;return ckey[c^t.ad[d]][t.vd[d]];}
bool canonical(int i,int j){if(orbitmin[j]<i)return false;if(period[i]==H&&orbitmin[j]>i)return true;for(int e=1;e<H;e++){int a=frob[i][e],b=frob[j][e];if(min(a,b)<i||(min(a,b)==i&&max(a,b)<j))return false;}return true;}
int main(int argc,char**argv){init();initdelta();prep();goodtriples(true);prephyp();initext();prepare();masks();vector<int> er;for(int i=0;i<(int)ext.size();i++)if(orbitmin[i]==i)er.push_back(i);int lo=argc>1?atoi(argv[1]):0,hi=argc>2?atoi(argv[2]):er.size();assert(lo>=0&&hi<=int(er.size())&&lo<=hi);L fixedsum=0;for(int e=0;e<H;e++){L f=0,twice=0;for(int i=0;i<(int)ext.size();i++){if(frob[i][e]==i)f++;else if(frob[frob[i][e]][e]==i)twice++;}assert(twice%2==0);fixedsum+=f*(f-1)/2+twice/2;}
 assert(fixedsum%H==0);L expected=fixedsum/H;
 cerr<<"external orbits "<<er.size()<<" pair orbits by Burnside "<<expected<<" range "<<lo<<' '<<hi<<'\n';atomic<L> visited{0},live{0},pass{0},wins{0};
 #pragma omp parallel for schedule(dynamic,1)
 for(int z=lo;z<hi;z++){int i=er[z];Tab tabs[3];for(int t=0;t<3;t++)maketab(ext[i].r[t],tabs[t]);L v=0,l=0,p=0,w=0;
  for(int j=i+1;j<(int)ext.size();j++){
   if(!canonical(i,j))continue;v++;int ks[9],n=0;bool ok=true;
   for(int t=0;t<3&&ok;t++)for(int k=0;k<3&&ok;k++){int h=getkey(ext[j].r[k],tabs[t]);if(h<0||!freq[h]){ok=false;break;}ks[n++]=h;}
   if(!ok)continue;l++;
   // Sort keys by number of holes to make the filter as sparse as possible.
   sort(ks,ks+n,[](int a,int b){return pair{freq[a],a}<pair{freq[b],b};});n=unique(ks,ks+n)-ks;
   const L *a=holes[ks[0]],*b=holes[ks[min(1,n-1)]],*c=holes[ks[min(2,n-1)]],*d=holes[ks[min(3,n-1)]],*e=holes[ks[min(4,n-1)]];
   for(int q=0;q<NW;q+=8){
    alignas(64) L bits[8];
#ifdef __AVX512F__
    auto t=_mm512_and_si512(_mm512_load_si512(a+q),_mm512_load_si512(b+q));
    t=_mm512_and_si512(t,_mm512_load_si512(c+q));t=_mm512_and_si512(t,_mm512_load_si512(d+q));t=_mm512_and_si512(t,_mm512_load_si512(e+q));
    if(!_mm512_test_epi64_mask(t,t))continue;
    for(int h=5;h<n;h++)t=_mm512_and_si512(t,_mm512_load_si512(holes[ks[h]]+q));
    if(!_mm512_test_epi64_mask(t,t))continue;
    _mm512_store_si512(bits,t);
#else
    for(int k=0;k<8;k++){L t=a[q+k]&b[q+k]&c[q+k]&d[q+k]&e[q+k];for(int h=5;t&&h<n;h++)t&=holes[ks[h]][q+k];bits[k]=t;}
#endif
    for(int k=0;k<8;k++)while(bits[k]){int idx=(q+k)*64+__builtin_ctzll(bits[k]);bits[k]&=bits[k]-1;assert(idx<(int)triples.size());p++;auto r=triples[idx];array<int,5> rr={r[0],r[1],r[2],ext[i].r[0],ext[j].r[0]};if(kdet(rr)){w++;
     #pragma omp critical
     cout<<"WITNESS "<<rr[0]<<' '<<rr[1]<<' '<<rr[2]<<' '<<rr[3]<<' '<<rr[4]<<'\n'<<flush;
    }}
   }
  }
  visited+=v;live+=l;pass+=p;wins+=w;
  if(z%10==0){
   #pragma omp critical
   cerr<<"z "<<z<<" visits "<<visited<<" live "<<live<<" candidates "<<pass<<" wins "<<wins<<'\n';
  }
 }
 if(lo==0&&hi==(int)er.size())assert(visited==expected);
 cerr<<"DONE "<<lo<<' '<<hi<<" visits "<<visited<<" live "<<live<<" candidates "<<pass<<" wins "<<wins<<'\n';
}
