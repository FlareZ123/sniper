/* Complete monic degree-eleven specialization census, q=5 or 7.
g++ -O3 -march=native -fopenmp -std=c++17 -DPRIME=7 specialization_agent25.cpp -o sp7
OMP_NUM_THREADS=4 ./sp7 [first f10] [last f10 exclusive]
PRIME=5 selects known quinary family. Keep assertions enabled. */
#include <bits/stdc++.h>
#include <omp.h>
using namespace std;using U=uint32_t;using L=uint64_t;
#ifndef PRIME
#define PRIME 7
#endif
constexpr int Q=PRIME;static_assert(Q==5||Q==7);
constexpr U qp(int i){U x=1;while(i--)x*=Q;return x;}
constexpr U SZ=qp(11),LOW=qp(10),B1=qp(5),B2=qp(6);
constexpr L MASK=(1ull<<44)-1,M10=(1ull<<40)-1,ONES=0x11111111111ull,HIGH=0x88888888888ull;
L scTab[Q][65536];U codeTab[65536];L packTab[qp(4)];int iv[Q];
inline L add(L a,L b){L x=a+b;L mask=(x+(8-Q)*ONES)&HIGH;return x-((mask>>3)*Q);}
inline L sc(L a,int s){return scTab[s][a&65535]|(scTab[s][(a>>16)&65535]<<16)|(scTab[s][a>>32]<<32);}
inline L sub(L a,L b){return add(a,sc(b,Q-1));}
inline L pack(U a){U c=a%qp(4);a/=qp(4);U b=a%qp(4);a/=qp(4);return packTab[c]|(packTab[b]<<16)|(packTab[a]<<32);}
inline U code(L a){return codeTab[a&65535]+qp(4)*codeTab[(a>>16)&65535]+qp(8)*codeTab[a>>32];}
void setup(){for(int i=1;i<Q;i++)for(int j=1;j<Q;j++)if(i*j%Q==1)iv[i]=j;for(U i=0;i<qp(4);i++){U j=i;L z=0;for(int k=0;k<4;k++){z|=L(j%Q)<<(4*k);j/=Q;}packTab[i]=z;codeTab[z]=i;for(int s=0;s<Q;s++){L w=0;for(int k=0;k<4;k++){int r=((z>>(4*k)&15)*s)%Q;w|=L(r)<<(4*k);}scTab[s][z]=w;}}}
constexpr int ms[11]={3,5,6,9,10,12,7,11,13,14,15};
constexpr int E[6][2]={{0,1},{0,2},{1,2},{0,3},{1,3},{2,3}};
int A[4][4]={};vector<L> seen((SZ+63ull)/64);vector<U> sigs;L matrices=0;
inline int tri(int i,int j,int k){return (A[i][j]*A[j][k]*A[k][i]+A[i][k]*A[k][j]*A[j][i])%Q;}
inline int cycle(int i,int j,int k){return A[0][i]*A[i][j]*A[j][k]*A[k][0];}
void emit(){int p[6];for(int e=0;e<6;e++){int i=E[e][0],j=E[e][1];p[e]=A[i][j]*A[j][i]%Q;}int d=p[0]*p[5]+p[1]*p[4]+p[2]*p[3]-(cycle(1,2,3)+cycle(1,3,2)+cycle(2,1,3)+cycle(2,3,1)+cycle(3,1,2)+cycle(3,2,1));d=(d%Q+Q)%Q;U z=0;for(int e=0;e<6;e++)z+=((Q-p[e])%Q)*qp(e);z+=tri(0,1,2)*qp(6)+tri(0,1,3)*qp(7)+tri(0,2,3)*qp(8)+tri(1,2,3)*qp(9)+d*qp(10);assert(z<SZ);L &w=seen[z>>6],b=1ull<<(z&63);if(!(w&b)){w|=b;sigs.push_back(z);}matrices++;}
vector<pair<int,int>> vars;
void values(int k){if(k==(int)vars.size()){emit();return;}auto [i,j]=vars[k];for(int x=1;x<Q;x++){A[i][j]=x;values(k+1);}}
void patterns(){for(int z=0;z<(1<<12);z++){int parent[]={0,1,2,3};auto get=[&](int i){while(i!=parent[i])i=parent[i];return i;};memset(A,0,sizeof(A));vars.clear();for(int e=0;e<6;e++){int s=(z>>(2*e))&3,i=E[e][0],j=E[e][1];if(!s)continue;int x=get(i),y=get(j);bool tree=x!=y;if(tree)parent[x]=y;if(s&1){if(tree)A[i][j]=1;else vars.emplace_back(i,j);}if(s&2){if(tree&&!(s&1))A[j][i]=1;else vars.emplace_back(j,i);}}assert(vars.size()<=9);values(0);}}
using Poly=array<int,12>;using Tensor=array<int,16>;
Poly pd(U x){Poly p{};for(int i=0;i<12;i++){p[i]=x%Q;x/=Q;}assert(!x);return p;}
Poly pmul(const Poly&a,const Poly&b){Poly c{};for(int i=0;i<12;i++)if(a[i])for(int j=0;j<12;j++)if(b[j]){assert(i+j<12);c[i+j]=(c[i+j]+a[i]*b[j])%Q;}return c;}
Poly padd(const Poly&a,const Poly&b,int s){Poly c{};for(int i=0;i<12;i++)c[i]=(a[i]+s*b[i])%Q;return c;}
int degp(const Poly&p){for(int i=11;i>=0;i--)if(p[i])return i;return -1;}
Poly P[4],R[4];Poly col[16];vector<Tensor>K;Poly piv[12];Tensor lifts[12];bool has[12];
void pencils(){U raw[4][2];if(Q==7){U a[4][2]={{1,7},{1,49},{1469,1493},{24097,77450}};memcpy(raw,a,sizeof(raw));}else{U a[4][2]={{1,5},{1,25},{176,34},{9384,4715}};memcpy(raw,a,sizeof(raw));}for(int j=0;j<4;j++){P[j]=pd(raw[j][0]);R[j]=pd(raw[j][1]);if(degp(P[j])>degp(R[j]))swap(P[j],R[j]);int k=degp(R[j]),s=iv[R[j][k]];for(auto& x:R[j])x=x*s%Q;P[j]=padd(P[j],R[j],(Q-P[j][k])%Q);assert(degp(P[j])<k&&degp(P[j])>=0);}
 for(int i=0;i<16;i++){Poly p=pd(1);for(int j=0;j<4;j++)p=pmul(p,(i&(1<<j))?R[j]:P[j]);col[i]=p;Tensor t{};t[i]=1;while(degp(p)>=0){int k=degp(p),a=p[k];if(!has[k]){int s=iv[a];for(int j=0;j<12;j++)p[j]=p[j]*s%Q;for(int j=0;j<16;j++)t[j]=t[j]*s%Q;has[k]=true;piv[k]=p;lifts[k]=t;break;}p=padd(p,piv[k],Q-a);for(int j=0;j<16;j++)t[j]=(t[j]+(Q-a)*lifts[k][j])%Q;}if(degp(p)<0)K.push_back(t);}
 assert(K.size()==4&&all_of(has,has+12,[](bool b){return b;}));assert(col[15][11]==1);for(int i=0;i<15;i++)assert(!col[i][11]);}
bool real(const Tensor&t){int k=0;while(!t[k])k++;Tensor d;for(int i=0;i<16;i++)d[i]=t[i^(15^k)]*iv[t[k]]%Q;assert(d[15]==1);for(int i=0;i<4;i++){int b=1<<i,a=d[15^b];for(int j=0;j<16;j++)if(!(j&b))d[j]=(d[j]+(Q-a)*d[j|b])%Q;}U z=0;for(int j=0;j<11;j++)z+=d[15^ms[j]]*qp(j);return (seen[z>>6]>>(z&63))&1;}
void rationalCheck(){vector<Tensor>L(1);U count=0;for(auto &x:K){for(auto&y:L){Tensor t;for(int j=0;j<16;j++)t[j]=(x[j]+y[j])%Q;assert(!real(t));count++;}vector<Tensor>N;for(int s=0;s<Q;s++)for(auto& y:L){Tensor t;for(int j=0;j<16;j++)t[j]=(s*x[j]+y[j])%Q;N.push_back(t);}L.swap(N);}assert(count==(qp(4)-1)/(Q-1));cerr<<"rational kernel PASS "<<count<<"\n";}
L pk(const Poly&p){L z=0;for(int i=0;i<11;i++)z|=L(p[i])<<(4*i);return z;}
vector<L> chunk(const vector<L>&p,L constant){vector<L> t(1,constant);for(L v:p){size_t s=t.size();t.resize(s*Q);for(int a=1;a<Q;a++){L w=sc(v,a);for(size_t i=0;i<s;i++)t[a*s+i]=add(t[i],w);}}return t;}
L modp;L red[Q];inline L mx(L a){return add((a<<4)&MASK,red[a>>40]);}
inline L mul(L a,L b){L c=0;for(int j=10;j>=0;j--){c=mx(c);int s=(b>>(4*j))&15;if(s)c=add(c,sc(a,s));}return c;}
L powr(L a,L n){L c=1;while(n){if(n&1)c=mul(c,a);a=mul(a,a);n>>=1;}return c;}
bool irreducible(U f){modp=pack(f);for(int r=0;r<Q;r++){int z=1;for(int i=10;i>=0;i--)z=(z*r+((modp>>(4*i)&15))%Q)%Q;if(!z)return false;}for(int i=0;i<Q;i++)red[i]=sc(modp,(Q-i)%Q);return powr(16,qp(11))==16;}
struct Diag{int a[4];};
void markDiag(const Diag&d,vector<L>&bits,int f10){Poly h[4];for(int i=0;i<4;i++)h[i]=padd(R[i],P[i],d.a[i]);Poly c=pd(1);for(int i=0;i<4;i++)c=pmul(c,h[i]);assert(c[11]==1&&c[10]==f10);vector<L>v1,v2;for(int j=0;j<11;j++){Poly p=pd(1);for(int i=0;i<4;i++)p=pmul(p,(ms[j]&(1<<i))?P[i]:h[i]);assert(degp(p)<=9);(j<5?v1:v2).push_back(pk(p));}auto t1=chunk(v1,pk(c)&M10),t2=chunk(v2,0);assert(t1.size()==B1&&t2.size()==B2);for(U z:sigs){L p=add(t1[z%B1],t2[z/B1]);U i=code(p);assert(i<LOW);bits[i>>6]|=1ull<<(i&63);}}
int main(int argc,char**argv){double st=omp_get_wtime();setup();pencils();patterns();cerr<<"q="<<Q<<" gauge matrices="<<matrices<<" distinct signatures="<<sigs.size()<<" seconds="<<omp_get_wtime()-st<<"\n";rationalCheck();vector<Diag>D[Q];for(int a=0;a<Q;a++)for(int b=0;b<Q;b++)for(int c=0;c<Q;c++)for(int d=0;d<Q;d++){Diag t{{a,b,c,d}};Poly p=pd(1);for(int i=0;i<4;i++)p=pmul(p,padd(R[i],P[i],t.a[i]));assert(p[11]==1);D[p[10]].push_back(t);}int lo=argc>1?atoi(argv[1]):0,hi=argc>2?atoi(argv[2]):Q;assert(0<=lo&&lo<=hi&&hi<=Q);int nt=omp_get_max_threads();size_t len=(LOW+63ull)/64;L totalmissing=0,totalirr=0;for(int f10=lo;f10<hi;f10++){assert(D[f10].size()==qp(3));vector<vector<L>> bits(nt,vector<L>(len));atomic<int> done(0);
 #pragma omp parallel for schedule(dynamic,1)
 for(int j=0;j<(int)D[f10].size();j++){markDiag(D[f10][j],bits[omp_get_thread_num()],f10);int n=++done;if(n%32==0){
 #pragma omp critical
 cerr<<"f10="<<f10<<" diagonals="<<n<<"/"<<D[f10].size()<<" elapsed="<<omp_get_wtime()-st<<"\n";}}
 for(int j=1;j<nt;j++)for(size_t k=0;k<len;k++)bits[0][k]|=bits[j][k];L missing=0,irr=0;for(U f=0;f<LOW;f++)if(!(bits[0][f>>6]>>(f&63)&1)){missing++;U full=U(f10)*LOW+f;if(irreducible(full)){irr++;cout<<"GOOD q="<<Q<<" f="<<full<<"\n";}}totalmissing+=missing;totalirr+=irr;cout<<"SLICE q="<<Q<<" f10="<<f10<<" monic="<<LOW<<" unmarked="<<missing<<" irreducible="<<irr<<" elapsed="<<omp_get_wtime()-st<<endl;}
 cout<<"TOTAL q="<<Q<<" slices="<<lo<<":"<<hi<<" monic="<<L(hi-lo)*LOW<<" unmarked="<<totalmissing<<" irreducible="<<totalirr<<"\n";}
