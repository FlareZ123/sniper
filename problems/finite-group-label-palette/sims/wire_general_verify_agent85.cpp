#include <array>
#include <vector>
#include <cstdint>
#include <iostream>
#include <fstream>
#include <sstream>
#include <string>
#include <stdexcept>
#include <unordered_map>
#include <algorithm>
#include <immintrin.h>
using namespace std;
using U=uint16_t;using M=array<U,16>;
struct K{int p,q,m,n,c,d,g,k,a,b,f;};
int pi=0,modk=2;
K dec(int z){return {z&1,z>>1&1,z>>2&1,z>>3&1,z>>4&1,z>>5&1,z>>6&1,z>>7&3,z>>9&1,z>>10&1,z>>11&1};}
int enc(K k){return k.p+2*k.q+4*k.m+8*k.n+16*k.c+32*k.d+64*k.g+128*k.k+512*(k.f?0:k.a)+1024*k.b+2048*k.f;}
int mod4(int x){return (x%4+4)%4;}
int sumhalf(int p,int q,int x,int y){int h=p+q+2*x+2*y;return mod4((h-(h%2))/2);}
bool loop(int l,int q){q=mod4(q);return l==0?q==0:l==1?q==2:q%2==1;}
struct E{int s,t,x,y;};
void put(M&m,E e){m[4*e.s+e.t]|=1u<<(4*e.x+e.y);}
struct Rec{int key;K k;M m;array<int,16> rows{};};
array<vector<Rec>,2> all;array<array<vector<M>,4096>,2> groups;
vector<U> rowmasks;array<int,65536> rowid;
uint64_t tests=0,finals=0,npar=0,nseries=0,nwrap=0;
bool sub(const M&a,const M&b){auto aa=_mm256_loadu_si256((const __m256i*)a.data());auto bb=_mm256_loadu_si256((const __m256i*)b.data());return _mm256_testc_si256(bb,aa);}
void cover(int kind,K k,const M&m){++tests;for(const M&r:groups[kind][enc(k)])if(sub(r,m))return;throw runtime_error("uncovered kind="+to_string(kind)+" key="+to_string(enc(k)));}
void reverse(int kind,const Rec&a){K k=a.k;M m{};for(int s=0;s<4;s++)for(int t=0;t<4;t++)for(int x=0;x<4;x++)for(int y=0;y<4;y++)if(a.m[4*s+t]>>(4*x+y)&1)put(m,{t,s,y,x});k.a=(k.a+k.c*k.k)%2;k.b=(k.b+k.c*k.k)%2;swap(k.p,k.q);swap(k.m,k.n);cover(kind,k,m);}
struct Pair {int p,m,c,g,s,e;vector<pair<int,int>> vals;};vector<Pair> phys;
void initpairs(){// Literal physical incidence enumeration; no use of generator's pair formulas.
 for(int g=0;g<=1;g++)for(int m=0;m<=1;m++)if(g||m)for(int c=0;c<=1;c++)if(!g||c)for(int s=0;s<=m;s++){
  Pair P{(g+m)%2,m,c,g,s,(g+m)%2,{}};
  for(int a=1;a<=(g?3:1);a+=2)for(int b=1;b<=(m?3:1);b+=2){int u=(g?a:0)+(m?b:0),v=(g?a:0)+(m?(s?4-b:b):0);P.vals.emplace_back((u-P.p)/2,(v-P.p)/2);}phys.push_back(P);}}
void seed(){for(const Pair&P:phys){M m{};for(int s=0;s<4;s++)for(int t=0;t<4;t++)if(!P.g||s!=t)for(auto [x,y]:P.vals)put(m,{s,t,x,y});cover(0,{P.p,P.p,P.m,P.m,P.c,P.g,P.g,0,P.s,(P.e+P.s)%2,0},m);}}
// Build exact row convolution by direct physical half-residue addition of singleton tuples.
// A carry bit selects the parity pair (0,0) or (1,1); all parity pairs with the same carry have identical half-sum.
vector<vector<U>> parLUT;
int pindex(int cx,int cy,int id){return (4*id+2*cx+cy);}
void initpar(){parLUT.resize(4*rowmasks.size());for(int id=0;id<(int)rowmasks.size();id++)for(int cx=0;cx<2;cx++)for(int cy=0;cy<2;cy++){
 array<U,16> single{};for(int a=0;a<16;a++)for(int b=0;b<16;b++)if(rowmasks[id]>>b&1){int x=sumhalf(cx,cx,a/4,b/4),y=sumhalf(cy,cy,a%4,b%4);single[a]|=1u<<(4*x+y);}
 auto&v=parLUT[pindex(cx,cy,id)];v.resize(65536);for(int a=1;a<65536;a++){int bit=__builtin_ctz((unsigned)a);v[a]=v[a^(1<<bit)]|single[bit];}}}
void parallel(const Rec&a,const Rec&b){const K&A=a.k;const K&B=b.k;if(A.c!=B.c||A.d+B.d>1||A.m+B.m>1||A.n+B.n>1)return;M m{};int cx=A.p*B.p,cy=A.q*B.q;for(int r=0;r<16;r++)m[r]=parLUT[pindex(cx,cy,b.rows[r])][a.m[r]];cover(1,{(A.p+B.p)%2,(A.q+B.q)%2,A.m+B.m,A.n+B.n,A.c,A.d+B.d,A.g||B.g,(A.k+B.k)%modk,(A.a+B.a)%2,(A.b+B.b)%2,A.f||B.f},m);++npar;}
// Series rows: literal tuple pairs with common middle target, and all three loop classes.
vector<array<U,3>> serLUT;
size_t sindex(int carry,int u,int a,int b){return ((carry*4+u)*rowmasks.size()+a)*rowmasks.size()+b;}
void initser(){int n=rowmasks.size();serLUT.resize(8*n*n);for(int c=0;c<2;c++)for(int u=0;u<4;u++)for(int a=0;a<n;a++)for(int b=0;b<n;b++){
 auto&v=serLUT[sindex(c,u,a,b)];for(int i=0;i<16;i++)if(rowmasks[a]>>i&1)for(int j=0;j<16;j++)if(rowmasks[b]>>j&1)for(int l=0;l<3;l++)if(loop(l,u-sumhalf(c,c,i%4,j/4)))v[l]|=1u<<(4*(i/4)+j%4);}}
void series(const Rec&a,const Rec&b){const K&A=a.k;const K&B=b.k;if((A.q+B.p)%2!=pi||A.n+B.m>1||!(A.g||B.g))return;array<M,3> m{};int carry=A.q*B.p;for(int s=0;s<4;s++)for(int t=0;t<4;t++)for(int u=0;u<4;u++){const auto&v=serLUT[sindex(carry,u,a.rows[4*s+u],b.rows[4*u+t])];for(int l=0;l<3;l++)m[l][4*s+t]|=v[l];}
 for(int l=0;l<3;l++)cover(0,{A.p,B.q,A.m,B.n,(A.c+B.c)%2,0,A.g&&B.g,(A.k+B.k+1)%modk,(A.a+B.a+A.c*(B.k+1)+(l==1))%2,(A.b+B.b+A.c*(B.k+1)+(l==2))%2,A.f||B.f||l==2},m[l]);++nseries;}
// Each wrap map is generated from literal physical edge weights and finalized targets.
struct WrapMap{array<array<M,9>,256> a{};};vector<WrapMap> wraps;
size_t windex(int i,int j,int p,int q){return ((i*phys.size()+j)*2+p)*2+q;}
void initwrap(){wraps.resize(phys.size()*phys.size()*4);for(int i=0;i<(int)phys.size();i++)for(int j=0;j<(int)phys.size();j++)for(int p=0;p<2;p++)for(int q=0;q<2;q++){
 const Pair&L=phys[i];const Pair&R=phys[j];auto&maps=wraps[windex(i,j,p,q)].a;for(int u=0;u<4;u++)for(int v=0;v<4;v++)for(int a=0;a<4;a++)for(int b=0;b<4;b++){
 auto&m=maps[64*u+16*v+4*a+b];for(auto [x,z]:L.vals)for(auto [y,w]:R.vals)for(int l=0;l<3;l++)if(loop(l,u-sumhalf(p,L.p,a,z)))for(int r=0;r<3;r++)if(loop(r,v-sumhalf(q,R.p,b,w)))for(int s=0;s<4;s++)if(!L.g||s!=u)for(int t=0;t<4;t++)if(!R.g||t!=v)put(m[3*l+r],{s,t,x,y});}}}
void wrap(const Rec&a){const K&A=a.k;for(int i=0;i<(int)phys.size();i++)for(int j=0;j<(int)phys.size();j++){const Pair&L=phys[i];const Pair&R=phys[j];if((A.p+L.p)%2!=pi||(A.q+R.p)%2!=pi||A.m+L.m>1||A.n+R.m>1)continue;if((!A.g&&!(L.g&&R.g))||(A.g&&!(L.g||R.g)))continue;
 const auto&maps=wraps[windex(i,j,A.p,A.q)].a;array<__m256i,9> m;for(auto&z:m)z=_mm256_setzero_si256();for(int row=0;row<16;row++){U bits=a.m[row];while(bits){int bit=__builtin_ctz(bits);bits&=bits-1;const auto&z=maps[16*row+bit];for(int l=0;l<9;l++)m[l]=_mm256_or_si256(m[l],_mm256_loadu_si256((const __m256i*)z[l].data()));}}
 int C=L.c*A.k+A.c,S=L.s+R.s,E=L.e+R.e;for(int l=0;l<3;l++)for(int r=0;r<3;r++){M z;_mm256_storeu_si256((__m256i*)z.data(),m[3*l+r]);cover(0,{L.p,R.p,L.m,R.m,(L.c+A.c+R.c)%2,0,L.g&&A.g&&R.g,(A.k+2)%modk,(A.a+C+S+(l==1)+(r==1))%2,(A.b+C+S+E+(l==2)+(r==2))%2,A.f||l==2||r==2},z);}++nwrap;}}
void final(const Rec&a){const K&A=a.k;if(!A.g||A.p!=pi||A.q!=pi||A.k%2)return;for(int l=0;l<3;l++)for(int r=0;r<3;r++){if((A.b+A.c+(l==2)+(r==2)+pi*((A.k+2)/2))%2!=1)continue;if(!(A.f||l==2||r==2)&&(A.a+A.c+(l==1)+(r==1))%2)continue;++finals;bool ok=false;for(int s=0;s<4;s++)for(int t=0;t<4;t++)for(int x=0;x<4;x++)for(int y=0;y<4;y++)if((a.m[4*s+t]>>(4*x+y)&1)&&loop(l,s-x)&&loop(r,t-y))ok=true;if(!ok)throw runtime_error("infeasible final");}}
int main(int argc,char**argv){if(argc!=3)throw runtime_error("usage: verify pi certificate");pi=stoi(argv[1]);if(pi!=0&&pi!=1)throw runtime_error("bad parity");modk=pi?4:2;ifstream f(argv[2]);string line;getline(f,line);int p0;long long w0,p1;unsigned long long nt;if(sscanf(line.c_str(),"DONE pi=%d W=%lld P=%lld tests=%llu",&p0,&w0,&p1,&nt)!=4||p0!=pi)throw runtime_error("missing generator completion");rowid.fill(-1);
 while(getline(f,line)){istringstream in(line);char c;int key;if(!(in>>c>>key)||!(c=='W'||c=='P')||key<0||key>=4096)throw runtime_error("bad row");K k=dec(key);if(enc(k)!=key||k.k>=modk||(k.d&&(!k.c||!k.g))||((k.p+k.q+pi*k.k)%2))throw runtime_error("bad key");Rec rec{key,k,{},{}};for(auto&v:rec.m){int x;if(!(in>>x)||x<0||x>65535)throw runtime_error("bad row bits");v=x;}string extra;if(in>>extra)throw runtime_error("extra fields");int kind=c=='P';if(!kind){if((!k.p&&!k.m)||(!k.q&&!k.n))throw runtime_error("nonwire key");for(int i=0;i<16;i++){U u=rec.m[i];if(rowid[u]<0){rowid[u]=rowmasks.size();rowmasks.push_back(u);}rec.rows[i]=rowid[u];for(int bit=0;bit<16;bit++)if(u>>bit&1){int x=bit/4,y=bit%4;if((k.p?x>1:x==0)||(k.q?y>1:y==0))throw runtime_error("nonwire tuple");}}}groups[kind][key].push_back(rec.m);all[kind].push_back(rec);}
 if(all[0].size()!=w0||all[1].size()!=p1||w0==0||p1==0)throw runtime_error("truncated certificate");initpairs();initpar();initser();initwrap();seed();for(const Rec&a:all[0]){reverse(0,a);cover(1,a.k,a.m);for(const Rec&b:all[0])series(a,b);}size_t done=0;for(const Rec&a:all[1]){reverse(1,a);wrap(a);final(a);for(const Rec&b:all[0])parallel(a,b);if(++done%10000==0)cerr<<"P checked "<<done<<"/"<<all[1].size()<<" coverage="<<tests<<"\n";}cout<<"VERIFIED pi="<<pi<<" W="<<all[0].size()<<" P="<<all[1].size()<<" coverage="<<tests<<" series="<<nseries<<" parallel="<<npar<<" wraps="<<nwrap<<" finals="<<finals<<"\n";}
