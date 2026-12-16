#include <array>
#include <algorithm>
#include <cstdint>
#include <iostream>
#include <vector>
#include <set>
#include <cstdlib>
#include <chrono>
using namespace std;
constexpr int Q=127,N=22,NB=1<<11;
int mul(int a,int b){int c=0;while(b){if(b&1)c^=a;b>>=1;a<<=1;if(a&128)a^=131;}return c;}
int trace(int a){int r=0;for(int k=0;k<7;k++){r^=a;a=mul(a,a);}if(r>1)abort();return r;}
array<array<uint8_t,128>,128> M;array<uint8_t,128>T{},R{};array<int,Q>pw,lg;array<int,64> H0,H1;array<uint32_t,128> RHS{};
int gamma(int d){return pw[(Q-d)%Q];}
int par(unsigned x){return __builtin_parity(x);}int pc(unsigned x){return __builtin_popcount(x);}
void prep(){for(int a=0;a<128;a++){T[a]=trace(a);for(int b=0;b<128;b++)M[a][b]=mul(a,b);}for(int a=0;a<128;a++)for(int k=0;k<7;k++)R[a]|=T[M[a][1<<k]]<<k;pw[0]=1;for(int i=1;i<Q;i++)pw[i]=mul(pw[i-1],2);if(set<int>(pw.begin(),pw.end()).size()!=Q||mul(pw.back(),2)!=1)abort();for(int i=0;i<Q;i++)lg[pw[i]-1]=i;
 int pivot=0;while(!T[1<<pivot])pivot++;int cb[6],n=0;for(int k=0;k<7;k++)if(k!=pivot)cb[n++]=k;for(int y=0;y<64;y++){int x=0;for(int k=0;k<6;k++)if(y>>k&1)x|=1<<cb[k];if(T[x])x^=1<<pivot;H0[y]=x;H1[y]=x^(1<<pivot);uint32_t mon=1|(y<<1);int i=7;for(int a=0;a<6;a++)for(int b=a+1;b<6;b++){if((y>>a&1)&&(y>>b&1))mon|=1u<<i;i++;}RHS[H1[y]]=mon;}
}
vector<array<int,3>> cubes(bool frob){vector<array<int,3>> out;for(int a=1;a<=63;a++)for(int b=a+1;b<=63;b++)for(int c=b+1;c<=63;c++){array<int,3>d={a,b,c};set<int>J;for(int e=0;e<8;e++){int s=0;for(int k=0;k<3;k++)if(e>>k&1)s+=d[k];J.insert(s%Q);}if(J.size()!=8)continue;if(frob){array<int,3> z=d;bool ok=true;for(int k=1;k<7;k++){for(int&x:z){x=2*x%Q;x=min(x,Q-x);}sort(z.begin(),z.end());if(z<d){ok=false;break;}}if(!ok)continue;}out.push_back(d);}return out;}
array<uint32_t,128> inverse_rhs(array<int,3>d){array<uint32_t,Q>b;for(int h=0;h<Q;h++)b[h]=RHS[pw[h]];uint32_t total=0;for(auto x:b)total^=x;if(total)abort();for(int k:d){array<uint32_t,Q>c{};int h=0;uint32_t s=0;for(int j=1;j<Q;j++){int prev=h;h=(h+k)%Q;c[h]=c[prev]^b[h];s^=c[h];}if((c[0]^c[Q-k])!=b[0])abort();for(auto&x:c)x^=s;b=c;}array<uint32_t,128>F{};for(int h=0;h<Q;h++)F[pw[h]]=b[h];return F;}
struct Eq6{unsigned p[6]{};bool add(unsigned x){while(x&63){int k=__builtin_ctz(x);if(!p[k]){p[k]=x;return true;}x^=p[k];}return !x;}unsigned free_mask(){unsigned z=0;for(int k=0;k<6;k++)if(!p[k])z|=1u<<k;return z;}unsigned sol(unsigned z){for(int k=5;k>=0;k--)if(p[k]&&((p[k]>>6)^par((p[k]&63)&z)))z|=1u<<k;return z;}};
struct Hi{unsigned diag=0;unsigned adj[15]{},lin[15]{};};
vector<unsigned> candidates(const array<uint32_t,128>&F,array<int,3>d){
 // coefficients of the second elementary symmetric function of the 8 bits on H0
 // row i contains monomials coefficient_i * coefficient_j for j>=i.
 array<array<uint32_t,N>,64> q{};int G[8];for(int e=0;e<8;e++){int s=0;for(int k=0;k<3;k++)if(e>>k&1)s+=d[k];G[e]=gamma(s%Q);}
 for(int y=0;y<64;y++){unsigned p[N]{};uint32_t xsum=0;for(int e=0;e<8;e++){auto v=F[M[G[e]][H0[y]]];xsum^=v;while(v){int k=__builtin_ctz(v);v&=v-1;p[k]|=1u<<e;}}if(xsum)abort();for(int i=0;i<N;i++){if((pc(p[i])>>1)&1)q[y][i]|=1u<<i;for(int j=i+1;j<N;j++)if(par(p[i]&p[j]))q[y][i]|=1u<<j;}}
 for(int k=0;k<6;k++)for(int y=0;y<64;y++)if(y>>k&1)for(int i=0;i<N;i++)q[y][i]^=q[y^(1<<k)][i];
 vector<Hi> hi;for(int y=0;y<64;y++)if(pc(y)>=5){Hi h;for(int i=0;i<N;i++)for(unsigned v=q[y][i];v;){int j=__builtin_ctz(v);v&=v-1;if(i==0||j<7)abort();if(i<7)h.lin[j-7]|=1u<<(i-1);else if(i==j)h.diag|=1u<<(i-7);else{h.adj[i-7]|=1u<<(j-7);h.adj[j-7]|=1u<<(i-7);}}hi.push_back(h);}if(hi.size()!=7)abort();
 vector<unsigned> out;unsigned qv=0;array<unsigned,7> eq{};for(unsigned i=1;i<(1u<<15);i++){int k=__builtin_ctz(i);for(int r=0;r<7;r++){eq[r]^=hi[r].lin[k];if(((hi[r].diag>>k)&1)^par(qv&hi[r].adj[k]))eq[r]^=64;}qv^=1u<<k;Eq6 s;bool ok=true;for(unsigned r:eq)if(!s.add(r)){ok=false;break;}if(!ok)continue;unsigned fm=s.free_mask(),z=fm;for(;;){unsigned w=(qv<<7)|(s.sol(z)<<1);out.push_back(w);out.push_back(w|1);if(!z)break;z=(z-1)&fm;}}
 return out;
}
struct Eq14{unsigned p[14]{};bool add(unsigned x){while(x&16383){int k=__builtin_ctz(x);if(!p[k]){p[k]=x;return true;}x^=p[k];}return !x;}unsigned free_mask(){unsigned z=0;for(int k=0;k<14;k++)if(!p[k])z|=1u<<k;return z;}unsigned sol(unsigned z){for(int k=13;k>=0;k--)if(p[k]&&((p[k]>>14)^par((p[k]&16383)&z)))z|=1u<<k;return z;}};
struct Model{array<array<uint8_t,NB>,64>lo,hi;array<array<uint16_t,256>,64> eq;array<array<unsigned,4>,64>co;long long linpass=0,sols=0;
 Model(const array<uint32_t,128>&F,array<int,3>d){int a=gamma(d[0]),b=gamma(d[1]),c=gamma(d[2]);int g[4]={1,b,c,M[b][c]};for(int y=1;y<64;y++){int x=H0[y];co[y]={0,R[x],unsigned(R[x])<<7,unsigned(R[M[x][c]])|(unsigned(R[x])<<7)};unsigned p[N]{};for(int j=0;j<4;j++){int t=M[g[j]][x];for(int e=0;e<2;e++){uint32_t v=F[e?M[a][t]:t];while(v){int k=__builtin_ctz(v);v&=v-1;p[k]|=1u<<(2*j+e);}}}lo[y][0]=hi[y][0]=0;for(int i=1;i<NB;i++){int k=__builtin_ctz(i),z=i&(i-1);lo[y][i]=lo[y][z]^p[k];hi[y][i]=hi[y][z]^p[k+11];}
 for(int v=0;v<256;v++){int act[4],m=0;for(int j=0;j<4;j++)if(((v>>(2*j))^(v>>(2*j+1)))%2==0)act[m++]=j;if(!m)eq[y][v]=0;else if(m&1)eq[y][v]=0xffff;else if(m==2){int i=act[0],j=act[1];eq[y][v]=(co[y][i]^co[y][j])|((1^((v>>(2*i))&1)^((v>>(2*j))&1))<<14);}else{int rhs=0;for(int j=0;j<4;j++)rhs^=(v>>(2*j))&1;eq[y][v]=(co[y][0]^co[y][1]^co[y][2]^co[y][3])|(rhs<<14)|32768;}}
 }}
 vector<unsigned> offsets(unsigned b){Eq14 s;int l=b&(NB-1),h=b>>11;uint16_t hard[64];int nh=0;for(int y=1;y<64;y++){int p=lo[y][l]^hi[y][h];unsigned z=eq[y][p];if(z==65535||!s.add(z&32767))return {};if(z&32768)hard[nh++]=(y<<8)|p;}linpass++;vector<unsigned> out;unsigned fm=s.free_mask(),z=fm;for(;;){unsigned a=s.sol(z);bool ok=true;for(int i=0;i<nh;i++){int y=hard[i]>>8,p=hard[i]&255;int ct=0;for(int j=0;j<4;j++)ct+=((p>>(2*j))&1)^par(co[y][j]&a);if(ct!=2){ok=false;break;}}if(ok){out.push_back(a);sols++;}if(!z)break;z=(z-1)&fm;}return out;}
};

using W=__uint128_t;
W bit(int x){return W(1)<<x;}int pop(W x){return __builtin_popcountll((uint64_t)x)+__builtin_popcountll((uint64_t)(x>>64));}int first(W x){return (uint64_t)x?__builtin_ctzll((uint64_t)x):64+__builtin_ctzll((uint64_t)(x>>64));}
array<W,128> TM;W evenmask=0;vector<W> spaces;
void prepfull(){for(int x=0;x<128;x++){TM[x]=0;for(int f=0;f<128;f++)if(T[M[x][f]])TM[x]|=bit(f);if(!(x&1))evenmask|=bit(x);}set<W> ss;for(int a=2;a<128;a+=2)for(int b=a+2;b<128;b+=2){W s=0;for(int z:{0,1,a,a^1,b,b^1,a^b,a^b^1})s|=bit(z);ss.insert(s);}spaces={ss.begin(),ss.end()};if(spaces.size()!=651)abort();}
// b(t)=P(y)+(1+Tr(t))*L(y). 22 P coefficients and 7 L coefficients.
using FieldFunc=array<uint8_t,128>;
array<FieldFunc,29> basis(array<int,3>d){array<FieldFunc,29> F{};for(int i=0;i<29;i++){array<int,Q>b{};for(int y=0;y<64;y++){int m=RHS[H1[y]];if(i<22){if(m>>i&1){if(H1[y])b[lg[H1[y]-1]]=H1[y];if(H0[y])b[lg[H0[y]-1]]=H0[y];}}else if(m>>(i-22)&1){if(H0[y])b[lg[H0[y]-1]]=H0[y];}}int s=0;for(int x:b)s^=x;if(s)abort();for(int k:d){array<int,Q>c{};int h=0,s=0;for(int j=1;j<Q;j++){int prev=h;h=(h+k)%Q;c[h]=c[prev]^b[h];s^=c[h];}if((c[0]^c[Q-k])!=b[0])abort();for(int&x:c)x^=s;b=c;}for(int h=0;h<Q;h++)F[i][pw[h]]=b[h];}return F;}
void xorf(FieldFunc&f,const FieldFunc&g){for(int i=0;i<128;i++)f[i]^=g[i];}
FieldFunc eval(const array<FieldFunc,29>&F,unsigned p){FieldFunc f{};while(p){int k=__builtin_ctz(p);p&=p-1;xorf(f,F[k]);}return f;}
struct FullModel{array<array<uint8_t,8>,128> xarg;array<array<uint8_t,8>,128> off;long long tests=0,passed=0;FullModel(array<int,3>d,unsigned o){int A=o&127,C=o>>7;int g[8];for(int e=0;e<8;e++){int s=0;for(int k=0;k<3;k++)if(e>>k&1)s+=d[k];g[e]=gamma(s%Q);}for(int t=1;t<128;t++)for(int e=0;e<8;e++){xarg[t][e]=M[g[e]][t];int r=0;if(e&2)r^=(e&4)?M[gamma(d[2])][A]:A;if(e&4)r^=C;off[t][e]=M[t][r];}}
 W good(const FieldFunc&F){++tests;W good=~W(0);for(int t=1;t<128;t++){W p0=0,p1=0,p2=0,p3=0;for(int e=0;e<8;e++){W v=TM[F[xarg[t][e]]^off[t][e]],c=p0&v;p0^=v;v=p1&c;p1^=c;c=p2&v;p2^=v;p3^=c;}W bal=(~p0)&(~p1)&p2&(~p3);good&=(TM[t]|bal);good|=bit(0);W pairs=good&(good>>1)&evenmask;if(pop(pairs)<4)return 0;}
 W answer=0;for(W s:spaces)if(!(s&~good))answer|=s;if(answer)++passed;return answer;}
};
int main(int argc,char**argv){prep();prepfull();auto ds=cubes(true);if(ds.size()!=5490)abort();int lo=argc>1?atoi(argv[1]):0,hi=argc>2?atoi(argv[2]):ds.size();auto t0=chrono::steady_clock::now();long long bcount=0,tests=0,linpass=0,sols=0,fulltests=0,fullpass=0;int bad=0;for(int id=lo;id<hi;id++){auto d=ds[id];auto F=inverse_rhs(d);auto cand=candidates(F,d);auto BF=basis(d);bcount+=cand.size();int pass=0;do{Model mod(F,d);for(unsigned b:cand){auto ofs=mod.offsets(b);if(ofs.empty())continue;auto f0=eval(BF,b);for(unsigned o:ofs){++pass;FullModel fm(d,o);FieldFunc f=f0;unsigned lv=0;for(unsigned i=0;i<128;i++){if(i){int k=__builtin_ctz(i);lv^=1u<<k;xorf(f,BF[22+k]);}W good=fm.good(f);if(good){++fullpass;cout<<"FULL "<<id<<" "<<d[0]<<","<<d[1]<<","<<d[2]<<" b="<<b<<" L="<<lv<<" off="<<o<<" good=";for(W z=good;z;){int k=first(z);z^=bit(k);cout<<k<<",";}cout<<"\n";}}fulltests+=fm.tests;}}tests+=cand.size();linpass+=mod.linpass;sols+=mod.sols;}while(next_permutation(d.begin(),d.end()));if(pass)bad++;if(id%10==0||fullpass)cout<<"END "<<id<<" "<<d[0]<<","<<d[1]<<","<<d[2]<<" cand="<<cand.size()<<" pass="<<pass<<" full="<<fullpass<<"\n";cout.flush();}
 cerr<<"DONE "<<lo<<" "<<hi<<" bcount="<<bcount<<" tests="<<tests<<" linpass="<<linpass<<" sols="<<sols<<" bad="<<bad<<" fulltests="<<fulltests<<" fullpass="<<fullpass<<" secs="<<chrono::duration<double>(chrono::steady_clock::now()-t0).count()<<"\n";
}
