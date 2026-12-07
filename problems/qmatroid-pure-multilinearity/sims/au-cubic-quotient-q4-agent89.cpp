// Independent GF(64) linearized-polynomial checker, q=4.
#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <vector>
#include <tuple>
#include <string>
#include <chrono>
#include <omp.h>
using U64=uint64_t;
using C=std::array<int,3>;
using B4=std::array<U64,4>;
constexpr int N=64,QF=4;
int m[64][64],inv[64],fro[6][64],p[3][64],tr[64],norm[64],fi[64],base[4];
int rawmul(int a,int b){int c=0;while(b){if(b&1)c^=a;b>>=1;a<<=1;if(a&64)a^=0x43;}return c;}
int powr(int a,int e){int r=1;while(e){if(e&1)r=m[r][a];a=m[a][a];e>>=1;}return r;}
int ev(C c,int x){return m[c[0]][x]^m[c[1]][p[1][x]]^m[c[2]][p[2][x]];}
int enc(C c){return c[0]|(c[1]<<6)|(c[2]<<12);}
C dec(int c){return {c&63,(c>>6)&63,(c>>12)&63};}
int encF(int b,int c){return b|(c<<6);}
int nz(C c){for(int j=0;j<3;j++)if(c[j])return j;assert(false);return 0;}
C sc(C c,int a){for(int&z:c)z=m[z][a];return c;}
C normalize(C c){return sc(c,inv[c[nz(c)]]);}
C trf(C c,int lambda,int k){for(int j=0;j<3;j++)c[j]=m[fro[k][c[j]]][p[j][lambda]];return c;}
C adj(C c){return {c[0],p[1][c[2]],p[2][c[1]]};}
B4 phi[64][16];
std::vector<int> ulist;
std::array<std::array<int,16>,64> zrep;
void init(){
 for(int x=0;x<N;x++)for(int y=0;y<N;y++)m[x][y]=rawmul(x,y);
 for(int x=1;x<N;x++){inv[x]=powr(x,62);assert(m[x][inv[x]]==1);}
 for(int x=0;x<N;x++)for(int k=0;k<6;k++)fro[k][x]=powr(x,1<<k);
 for(int x=0;x<N;x++){p[0][x]=x;p[1][x]=fro[2][x];p[2][x]=fro[4][x];tr[x]=x^p[1][x]^p[2][x];norm[x]=powr(x,21);}
 int nb=0;for(int x=0;x<N;x++)if(p[1][x]==x){base[nb]=x;fi[x]=nb++;}assert(nb==4);
 for(int x=0;x<N;x++){assert(p[1][tr[x]]==tr[x]&&p[1][norm[x]]==norm[x]);for(int y=0;y<N;y++){assert(m[x][y]==m[y][x]);assert(tr[x^y]==(tr[x]^tr[y]));}}
 U64 useen=0;for(int u=1;u<N;u++)if(!(useen>>u&1)){
   ulist.push_back(u);for(int k:base)useen|=1ull<<m[k][u];
   U64 seen=0;int j=0;for(int z=0;z<N;z++)if(!(seen>>z&1)){zrep[u][j++]=z;for(int k:base)seen|=1ull<<(z^m[k][u]);}assert(j==16&&seen==~0ull);
 }assert(ulist.size()==21);
 for(int a=0;a<N;a++)for(int r=0;r<N;r++)for(int di=0;di<4;di++){
   int v=fi[base[di]^tr[m[a][r]]];for(int mask=0;mask<16;mask++)if(mask>>v&1)phi[a][mask][di]|=1ull<<r;
 }
}
std::vector<C> qorbits(){
 std::vector<char> good(1<<18),seen(1<<18);int cnt=0;
 for(int code=1;code<(1<<18);code++){C c=dec(code);if(c[nz(c)]!=1)continue;bool ok=true;for(int x=1;x<N;x++)if(!ev(c,x)){ok=false;break;}if(ok){good[code]=1;cnt++;}}
 assert(cnt==2880);
 std::vector<C> out;
 for(int code=1;code<(1<<18);code++)if(good[code]&&!seen[code]){C c=dec(code);out.push_back(c);for(int lam=1;lam<N;lam++)for(int k=0;k<6;k++){int e=enc(normalize(trf(c,lam,k)));assert(good[e]);seen[e]=1;}}
 assert(out.size()==31);return out;
}
std::vector<std::pair<int,int>> forbits(C Q){
 // Q'=mu^-1 sigma(Q)(lambda u); Q normalized first nonzero coefficient 1.
 struct Sym{int lam,k,mu;};std::vector<Sym> syms;for(int lam=1;lam<N;lam++)for(int k=0;k<6;k++){C d=trf(Q,lam,k);int mu=d[nz(d)];if(normalize(d)==Q)syms.push_back({lam,k,mu});}
 std::vector<char> seen(4096);std::vector<std::pair<int,int>> out;int num=0;
 for(int b=0;b<N;b++)for(int c=0;c<N;c++)if(norm[b]!=norm[c])num++;
 assert(num==2772);
 for(int code=0;code<4096;code++){int b=code&63,c=code>>6;if(norm[b]==norm[c]||seen[code])continue;out.emplace_back(b,c);
   for(auto s:syms)for(int k:base)if(k){int bb=m[k][m[s.mu][m[fro[s.k][b]][p[1][s.lam]]]],cc=m[k][m[s.mu][m[fro[s.k][c]][p[2][s.lam]]]];assert(norm[bb]!=norm[cc]);seen[encF(bb,cc)]=1;}
 }
 for(int code=0;code<4096;code++)if(norm[code&63]!=norm[code>>6])assert(seen[code]);
 return out;
}
struct Rdata{int code;U64 rmask;std::array<uint8_t,64> ad;};
std::vector<Rdata> rreps(C Q){
 std::vector<int> trans;for(int c=0;c<N;c++){C d=sc(Q,c);d[0]^=ev(Q,c);trans.push_back(enc(d));}
 std::sort(trans.begin(),trans.end());trans.erase(std::unique(trans.begin(),trans.end()),trans.end());assert(trans.size()==(Q[1]||Q[2]?64:1));
 std::vector<char> seen(1<<18);std::vector<Rdata> out;
 int repcount=0;
 for(int code=0;code<(1<<18);code++)if(!seen[code]){repcount++;for(int t:trans)seen[code^t]=1;C R=dec(code);U64 bad=0;
   for(int z=0;z<N;z++)bad|=1ull<<(ev(R,z)^m[z][ev(Q,z)]);
   if(bad==~0ull)continue;
   Rdata rr;rr.code=code;rr.rmask=~bad;C A=adj(R);for(int a=0;a<N;a++)rr.ad[a]=ev(A,a);out.push_back(rr);
 }
 assert(repcount==(1<<18)/(int)trans.size());return out;
}
U64 xperm(U64 b,int shift){
 if(shift&1)b=((b&0x5555555555555555ull)<<1)|((b&0xaaaaaaaaaaaaaaaaull)>>1);
 if(shift&2)b=((b&0x3333333333333333ull)<<2)|((b&0xccccccccccccccccull)>>2);
 if(shift&4)b=((b&0x0f0f0f0f0f0f0f0full)<<4)|((b&0xf0f0f0f0f0f0f0f0ull)>>4);
 if(shift&8)b=((b&0x00ff00ff00ff00ffull)<<8)|((b&0xff00ff00ff00ff00ull)>>8);
 if(shift&16)b=((b&0x0000ffff0000ffffull)<<16)|((b&0xffff0000ffff0000ull)>>16);
 if(shift&32)b=(b<<32)|(b>>32);
 return b;
}
struct Udata{int u,a,nvalid;std::array<uint8_t,64> masks;std::array<U64,64> shifted;};
std::vector<Udata> constraints(C Q,int beta,int gamma){
 std::vector<Udata> us;C F={0,beta,gamma};U64 aseen=0;
 for(int u:ulist){Udata U;U.u=u;U.a=m[ev(F,u)][inv[u]];assert(!(aseen>>U.a&1));aseen|=1ull<<U.a;int qu=ev(Q,u);U64 nonempty=0;
  for(int xi=0;xi<N;xi++)U.masks[xi]=15;
  for(int z:zrep[u]){int b=ev(F,z)^m[U.a][z],qz=ev(Q,z),s0=tr[m[b][qu]],s1=tr[m[b][qz]];
   for(int xi=0;xi<N;xi++)if(tr[m[xi][u]]==s0)U.masks[xi]&=~(1u<<fi[tr[m[xi][z]]^s1]);
  }
  for(int xi=0;xi<N;xi++)if(U.masks[xi])nonempty|=1ull<<xi;
  U.nvalid=__builtin_popcountll(nonempty);for(int shift=0;shift<N;shift++)U.shifted[shift]=xperm(nonempty,shift);
  us.push_back(U);
 }
 std::sort(us.begin(),us.end(),[](auto&x,auto&y){return x.nvalid<y.nvalid;});return us;
}
struct Counts{U64 maps=0,etas=0,tuples=0,goodR=0;};
Counts search_one(C Q,const std::vector<Rdata>& rs,int beta,int gamma,FILE*out){
 auto us=constraints(Q,beta,gamma);Counts cc;
 for(const auto& R:rs){
  U64 etas=~0ull;
  for(auto&U:us){etas&=U.shifted[R.ad[U.a]];if(!etas)break;}
  if(!etas)continue;
  cc.maps++;cc.etas+=__builtin_popcountll(etas);bool rgood=false;
  while(etas){int eta=__builtin_ctzll(etas);etas&=etas-1;B4 v={R.rmask,R.rmask,R.rmask,R.rmask};
   for(const auto& U:us){int mask=U.masks[eta^R.ad[U.a]];const B4& p=phi[U.a][mask];for(int d=0;d<4;d++)v[d]&=p[d];if(!(v[0]|v[1]|v[2]|v[3]))break;}
   for(int di=0;di<4;di++)while(v[di]){int r=__builtin_ctzll(v[di]);v[di]&=v[di]-1;cc.tuples++;rgood=true;
    #pragma omp critical
    {fprintf(out,"GOOD Q=%d R=%d r=%d F=%d,%d eta=%d d=%d\n",enc(Q),R.code,r,beta,gamma,eta,base[di]);fflush(out);}
   }
  }
  if(rgood)cc.goodR++;
 }
 return cc;
}
int main(int argc,char**argv){init();auto qs=qorbits();int start=argc>1?atoi(argv[1]):0,end=argc>2?atoi(argv[2]):qs.size();assert(0<=start&&start<=end&&end<=(int)qs.size());
 for(int qi=start;qi<end;qi++){auto Q=qs[qi];auto fs=forbits(Q);auto rs=rreps(Q);printf("Qindex=%d code=%d coeff=%d,%d,%d Fs=%zu Rs=%zu\n",qi,enc(Q),Q[0],Q[1],Q[2],fs.size(),rs.size());fflush(stdout);
  auto begin=std::chrono::steady_clock::now();U64 maps=0,etas=0,tuples=0,goodR=0;
  #pragma omp parallel for reduction(+:maps,etas,tuples,goodR) schedule(dynamic,1)
  for(int i=0;i<(int)fs.size();i++){auto c=search_one(Q,rs,fs[i].first,fs[i].second,stdout);maps+=c.maps;etas+=c.etas;tuples+=c.tuples;goodR+=c.goodR;}
  double elapsed=std::chrono::duration<double>(std::chrono::steady_clock::now()-begin).count();printf("DONE Qindex=%d pairs=%llu maps=%llu etas=%llu tuples=%llu goodR=%llu time=%.3f\n",qi,(unsigned long long)fs.size()*rs.size(),(unsigned long long)maps,(unsigned long long)etas,(unsigned long long)tuples,(unsigned long long)goodR,elapsed);fflush(stdout);
 }
}
