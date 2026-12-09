#include <bits/stdc++.h>
#include <omp.h>
using namespace std;using U=uint32_t;using L=uint64_t;
// universal four-block cover polynomials: for each strict 3D relation space,
// four cofactors, multiplied by one basis coordinate for each nonpivot column.
// Coefficients in a 16-bit multiaffine tensor indexed by exponent subsets.
vector<array<uint16_t,5>> covers;
uint16_t cofactor(const array<int,3>&rows,int omit){int cols[3],k=0;for(int j=0;j<4;j++)if(j!=omit)cols[k++]=j;int p[3]={0,1,2};uint16_t out=0;do{uint16_t cur=1;for(int i=0;i<3;i++){int j=cols[p[i]],v=(rows[i]>>(2*j))&3;uint16_t z=0;if(v&1)z^=cur;if(v&2)z^=cur<<(1<<j);cur=z;}out^=cur;}while(next_permutation(p,p+3));return out;}
void prepare(){int count=0;for(int p0=0;p0<8;p0++)for(int p1=p0+1;p1<8;p1++)for(int p2=p1+1;p2<8;p2++){int ps[3]={p0,p1,p2};int pm=(1<<p0)|(1<<p1)|(1<<p2);vector<pair<int,int>> free;for(int i=0;i<3;i++)for(int j=ps[i]+1;j<8;j++)if(!(pm>>j&1))free.push_back({i,j});for(int f=0;f<(1<<(int)free.size());f++){array<int,3> rows={1<<p0,1<<p1,1<<p2};for(int t=0;t<(int)free.size();t++)if(f>>t&1)rows[free[t].first]|=1<<free[t].second;uint16_t c[4];bool good=true;for(int j=0;j<4;j++){c[j]=cofactor(rows,j);if(!c[j])good=false;}count++;if(!good)continue;array<uint16_t,5> w;int k=0;for(int j=0;j<8;j++)if(!(pm>>j&1))w[k++]=c[j/2]<<((j%2)*(1<<(j/2)));covers.push_back(w);}}cerr<<"RREF "<<count<<" strict "<<covers.size()<<'\n';assert(covers.size()==65853);mt19937 rng(65);shuffle(covers.begin(),covers.end(),rng);}
// Finite field GF(2^18) polynomial mask, primitive field generator found from modulus.
constexpr int M=18,Q=1<<M,N=Q-1;
int lg[Q],ex[2*N],classlog[N],nclass; vector<int> reps;
int mult0(int a,int b,int f){int x=0;while(b){if(b&1)x^=a;b>>=1;a<<=1;if(a&Q)a^=f;}return x;}
void init(int f){int g=2;for(;g<Q;g++){vector<bool>seen(Q);int a=1;bool ok=true;for(int i=0;i<N;i++){if(!a||seen[a]){ok=false;break;}seen[a]=1;ex[i]=ex[i+N]=a;lg[a]=i;a=mult0(a,g,f);}if(ok&&a==1)break;}assert(g<Q);cerr<<"mod "<<f<<" primitive "<<g<<'\n';fill(classlog,classlog+N,-1);classlog[0]=-2;for(int e=1;e<N;e++)if(classlog[e]==-1){int r=ex[e];int a=r;for(int j=0;j<3;j++){classlog[lg[a]]=nclass;classlog[lg[a^1]]=nclass;a=ex[N-lg[a^1]];}reps.push_back(r);nclass++;}cerr<<"classes "<<nclass<<'\n';}
int mul(int a,int b){return a&&b?ex[lg[a]+lg[b]]:0;}
int divi(int a,int b){return a?ex[lg[a]+N-lg[b]]:0;}
// determinant table for 3-variable compatible triples: exact bad masks via principal minors
bool bad3[256];void prep3(){int lows[3]={},keep=255^128;bool table[256]={};int ei[3][3],e=0;for(int i=0;i<3;i++){keep &= ~(1<<(7-(1<<i)));for(int j=0;j<8;j++)if(!(j>>i&1))lows[i]|=1<<j;for(int j=0;j<3;j++)if(i!=j)ei[i][j]=e++;}for(int a=0;a<64;a++){int p=128;for(int i=0;i<3;i++)for(int j=i+1;j<3;j++)if((a>>ei[i][j]&1)&&(a>>ei[j][i]&1))p|=1<<(7-(1<<i)-(1<<j));int x=((a>>ei[0][1]&1)&&(a>>ei[1][2]&1)&&(a>>ei[2][0]&1))^((a>>ei[0][2]&1)&&(a>>ei[2][1]&1)&&(a>>ei[1][0]&1));p|=x;table[p]=true;}for(int p=1;p<256;p++){int x=p,j=31-__builtin_clz(p);for(int i=0;i<3;i++)if(!(j>>i&1))x=((x&lows[i])<<(1<<i))|((x&~lows[i])>>(1<<i));for(int i=0;i<3;i++)if(x>>(7-(1<<i))&1)x^=(x&~lows[i])>>(1<<i);bad3[p]=table[x];}}
bool good3(int a,int b,int c){int p[8]={1,a,b,mul(a,b),c,mul(a,c),mul(b,c),mul(mul(a,b),c)};int piv[M]={},why[M]={},ker[8]={},k=0;for(int i=0;i<8;i++){int x=p[i],w=1<<i;while(x){int j=31-__builtin_clz(x);if(!piv[j]){piv[j]=x;why[j]=w;break;}x^=piv[j];w^=why[j];}if(!x){if(bad3[w])return false;ker[k++]=w;}}int p0=0;for(int i=1;i<(1<<k);i++){p0^=ker[__builtin_ctz(i)];if(bad3[p0])return false;}return true;}
// for compatible prefix, every cover basis eval nonzero and independent. Each two-space
// in cover represented by unordered pair of smallest coefficient masks of its 3 nonzero points.
vector<pair<int,int>> plane5;int wconstant;
void init5(){for(int a=1;a<32;a++)for(int b=a+1;b<32;b++)if(b<(a^b))plane5.push_back({a,b});assert(plane5.size()==155);wconstant=ex[N/3];assert(mul(wconstant,wconstant)==(wconstant^1));}
int findfifth(int a,int b,int c,int &used){int rr[4]={wconstant,a,b,c},mon[16]={1};for(int i=0;i<4;i++)for(int j=0;j<(1<<i);j++)mon[j+(1<<i)]=mul(mon[j],rr[i]);int eval[65536],logeval[65536];eval[0]=0;logeval[0]=-1;for(int i=1;i<65536;i++){int j=__builtin_ctz(i);eval[i]=eval[i^(1<<j)]^mon[j];logeval[i]=eval[i]?lg[eval[i]]:-1;}vector<uint8_t> marked(nclass);int rem=nclass;used=0;for(auto&cw:covers){int w[32]={};int logs[32];for(int i=1;i<32;i++){int j=__builtin_ctz(i);w[i]=w[i^(1<<j)]^cw[j];logs[i]=logeval[w[i]];assert(logs[i]>=0);}for(auto [i,j]:plane5){int e=logs[i]-logs[j];if(e<0)e+=N;int k=classlog[e];assert(k>=0);if(!marked[k]){marked[k]=1;rem--;}}used++;if(!rem)return 0;}for(int i=0;i<nclass;i++)if(!marked[i])return reps[i];assert(false);return 0;}
int main(int argc,char**argv){prepare();prep3();int f=argc>1?atoi(argv[1]):262183;init(f);init5();int Egen=ex[N/511];vector<int> E;int x=1;set<int> seen;for(int i=0;i<511;i++){int cc=classlog[lg[x]];if(x!=1&&seen.insert(cc).second)E.push_back(x);x=mul(x,Egen);}sort(E.begin(),E.end());assert(E.size()==85);// Independent literal three-space test, no determinant oracle.
vector<vector<int>> ori(85); map<int,int> coloridx;
for(int i=0;i<85;i++){int r=E[i];coloridx[classlog[lg[r]]]=i;for(int z=0;z<3;z++){ori[i].push_back(r);r=divi(1,r^1);}}
vector<bitset<85>> badpair(85*85);
for(int i=0;i<85;i++)for(int j=i+1;j<85;j++)for(int a:ori[i])for(int b:ori[j]){
  int w[7]={1,a,b,a^1,b^1,a^b,a^b^1};
  set<int> distinct(w,w+7);assert(distinct.size()==7&&!distinct.count(0));
  for(int x=0;x<7;x++)for(int y=x+1;y<7;y++)badpair[i*85+j].set(coloridx.at(classlog[lg[divi(w[x],w[y])]]));
}
vector<array<int,3>> triples;set<array<int,3>> tset;int compatible=0;for(int i=0;i<85;i++)for(int j=i+1;j<85;j++)for(int k=j+1;k<85;k++){array<int,3> r={E[i],E[j],E[k]};bool dgood=good3(r[0],r[1],r[2]);bool literal=!badpair[i*85+j][k];assert(dgood==literal);if(!literal)continue;compatible++;array<int,3> key;for(int t=0;t<3;t++)key[t]=classlog[lg[r[t]]];sort(key.begin(),key.end());for(int pow=0;pow<8;pow++){for(int t=0;t<3;t++)r[t]=mul(r[t],r[t]);array<int,3> kk;for(int t=0;t<3;t++)kk[t]=classlog[lg[r[t]]];sort(kk.begin(),kk.end());key=min(key,kk);}if(tset.insert(key).second)triples.push_back({E[i],E[j],E[k]});}cerr<<"literal compatible triples "<<compatible<<"; Frobenius orbits "<<triples.size()<<'\n';mt19937 rng(65);shuffle(triples.begin(),triples.end(),rng);int lo=argc>2?atoi(argv[2]):0,hi=argc>3?atoi(argv[3]):triples.size();hi=min(hi,(int)triples.size());atomic<int> done{0},maxused{0},wins{0};atomic<L> total{0};
#pragma omp parallel for schedule(dynamic,1)
for(int i=lo;i<hi;i++){auto r=triples[i];int used=0;int x=findfifth(r[0],r[1],r[2],used);int d=++done;total+=used;int old=maxused.load();while(old<used&&!maxused.compare_exchange_weak(old,used)){}if(x){wins++;
#pragma omp critical
cout<<"WITNESS "<<wconstant<<' '<<r[0]<<' '<<r[1]<<' '<<r[2]<<' '<<x<<" modulus "<<f<<" used "<<used<<'\n'<<flush;}if(d%10==0){
#pragma omp critical
cerr<<"done "<<d<<" avg covers "<<total/d<<" max "<<maxused<<" wins "<<wins<<'\n';}}cerr<<"DONE "<<lo<<' '<<hi<<" total "<<total<<" max "<<maxused<<" wins "<<wins<<'\n';}
