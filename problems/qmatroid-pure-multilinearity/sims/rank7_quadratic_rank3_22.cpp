// Exact rank-three perturbations of GF16-linear maps on scalar-plane prefixes.
// Independent mask generator and trace-annihilator search. C++17; assertions on.
#include <algorithm>
#include <array>
#include <atomic>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <fstream>
#include <map>
#include <mutex>
#include <set>
#include <thread>
#include <unordered_set>
#include <vector>
#ifdef __BMI2__
#include <immintrin.h>
#endif
using namespace std;
using U64=uint64_t;
struct Bits{
 array<U64,4> w{};
 void add(int i){w[i>>6]|=1ull<<(i&63);}
 bool has(int i)const{return (w[i>>6]>>(i&63))&1;}
 bool empty()const{return !(w[0]|w[1]|w[2]|w[3]);}
 int size()const{return __builtin_popcountll(w[0])+__builtin_popcountll(w[1])+__builtin_popcountll(w[2])+__builtin_popcountll(w[3]);}
 bool operator==(const Bits&b)const{return w==b.w;}
 Bits operator&(const Bits&b)const{return {{w[0]&b.w[0],w[1]&b.w[1],w[2]&b.w[2],w[3]&b.w[3]}};}
 Bits operator~()const{return {{~w[0],~w[1],~w[2],~w[3]}};}
 Bits& operator|=(const Bits&b){for(int i=0;i<4;i++)w[i]|=b.w[i];return *this;}
 Bits& operator&=(const Bits&b){for(int i=0;i<4;i++)w[i]&=b.w[i];return *this;}
 template<class F> void each(F f)const{for(int j=0;j<4;j++)for(U64 q=w[j];q;q&=q-1)f(64*j+__builtin_ctzll(q));}
};
struct Hash{size_t operator()(const Bits&b)const{size_t h=0;for(U64 x:b.w)h^=hash<U64>{}(x)+0x9e3779b97f4a7c15ull+(h<<6)+(h>>2);return h;}};
using MaskSet=unordered_set<Bits,Hash>;
uint8_t mul[256][256],inv[256],tr[256][256],iapp[256][256],frob[256];
Bits trmask[256];
int gf(int a,int b){int c=0;while(b){if(b&1)c^=a;b>>=1;a<<=1;if(a&256)a^=0x11b;}return c;}
int pw(int a,int e){int r=1;while(e){if(e&1)r=mul[r][a];a=mul[a][a];e>>=1;}return r;}
int trace(int a){int r=0;for(int j=0;j<8;j++){r^=a;a=mul[a][a];}assert(r<2);return r;}
vector<int> H,beta,hreps;
void init(){for(int a=0;a<256;a++)for(int b=0;b<256;b++){mul[a][b]=gf(a,b);if(mul[a][b]==1)inv[a]=b;}for(int a=1;a<256;a++)assert(inv[a]);
 for(int x=0;x<256;x++){frob[x]=pw(x,16);for(int y=0;y<256;y++)if((tr[x][y]=trace(mul[x][y])))trmask[x].add(y);}
 for(int x=1;x<256;x++)if(pw(x,17)==1)H.push_back(x);assert(H.size()==17);
 bool used[256]{};for(int x=1;x<256;x++)if(!used[x]){beta.push_back(x);for(int h:H)used[mul[x][h]]=1;}assert(beta.size()==15);
 fill(used,used+256,false);for(int x=1;x<256;x++)if(!used[x]){hreps.push_back(x);for(int y=1;y<256;y++)if(frob[y]==y)used[mul[x][y]]=1;}assert(hreps.size()==17);
 for(int s=0;s<256;s++)if(pw(s,17)!=1)for(int x=0;x<256;x++){iapp[s][x]=mul[inv[1^pw(s,17)]][frob[x]^mul[frob[s]][x]];assert((frob[iapp[s][x]]^mul[s][iapp[s][x]])==x);}
}
Bits shift(Bits b,int x){static const U64 m[]={0x5555555555555555ULL,0x3333333333333333ULL,0x0f0f0f0f0f0f0f0fULL,0x00ff00ff00ff00ffULL,0x0000ffff0000ffffULL,0x00000000ffffffffULL};for(int k=0;k<6;k++)if(x>>k&1)for(U64 &q:b.w)q=((q&m[k])<<(1<<k))|((q&~m[k])>>(1<<k));if(x&64){swap(b.w[0],b.w[1]);swap(b.w[2],b.w[3]);}if(x&128){swap(b.w[0],b.w[2]);swap(b.w[1],b.w[3]);}return b;}
Bits scale(const Bits&D,int c){Bits B;D.each([&](int x){B.add(mul[x][c]);});return B;}
Bits square(const Bits&D){Bits B;D.each([&](int x){B.add(mul[x][x]);});return B;}
Bits sub(int a,int r){Bits b;int E[]={0,1,a,a^1};for(int x:E)for(int y:E)b.add(x^mul[r][y]);return b;}
vector<int> plane_reps(){set<array<int,4>> seen;vector<int> L;for(int l=2;l<256;l+=2){array<int,4> s{0,1,l,l^1};if(seen.count(s))continue;L.push_back(l);for(int d:{1,l,l^1}){array<int,4> t{};for(int i=0;i<4;i++)t[i]=mul[s[i]][inv[d]];sort(t.begin(),t.end());seen.insert(t);}}assert(L.size()==43);return L;}
MaskSet generate(){MaskSet literal;int tops[]={2,6,8,12,24,32,46,188};auto L=plane_reps();for(int a:tops){vector<Bits> sp(256);vector<vector<int>> cr(256);vector<array<Bits,15>> forb(256);int E[]={0,1,a,a^1};int emod[256];for(int x=0;x<256;x++){int y=x;for(int e:E)y=min(y,x^e);emod[x]=y;}
 for(int r=2;r<256;r++){sp[r]=sub(a,r);bool seen[256]{};for(int x=0;x<256;x++)if(!seen[x]){cr[r].push_back(x);sp[r].each([&](int y){seen[x^y]=true;});}for(int j=0;j<15;j++)sp[r].each([&](int x){for(int h:H)forb[r][j].add(x^mul[beta[j]][h]);});}
 U64 flags=0,base=0,cand=0;size_t old=literal.size();for(int l:L){int v[]={0,1,l,l^1};bool seen[256]{};for(int x:v)seen[x]=true;for(int p=2;p<256;p+=2){if(seen[p])continue;for(int x:v)seen[p^x]=true;if(frob[l]==l&&frob[p]==p)continue;flags++;int rr[6],kk[6],n=0;for(int s=1;s<4;s++)for(int t=0;t<4;t++)if(t<(t^s)){rr[n]=mul[p^v[t]][inv[v[s]]];assert(rr[n]>1);kk[n]=((t&2)?1:0)^((s&2)?rr[n]:0);n++;}assert(n==6);
  for(int f:cr[l])if(f){base++;int kf[6];Bits D;for(int j=0;j<6;j++){kf[j]=mul[kk[j]][f];D|=shift(sp[rr[j]],kf[j]);}for(int b=0;b<15;b++){Bits bad;for(int j=0;j<6;j++)bad|=shift(forb[rr[j]][b],kf[j]);(~bad).each([&](int x){if(emod[x]!=x)return;cand++;Bits Q=scale(shift(D,x),inv[beta[b]]);for(int h:H)assert(!Q.has(h));literal.insert(Q);});}}
 }}fprintf(stderr,"MASK a=%d flags=%llu base=%llu candidates=%llu new=%zu total=%zu\n",a,(unsigned long long)flags,(unsigned long long)base,(unsigned long long)cand,literal.size()-old,literal.size());}
 assert(literal.size()==318713);MaskSet canonical;
 while(!literal.empty()){Bits D=*literal.begin(),best=D;for(int i=0;i<8;i++){for(int h:H){Bits B=scale(D,h);literal.erase(B);if(B.w<best.w)best=B;}D=square(D);}canonical.insert(best);}assert(canonical.size()==209460);return canonical;
}
struct Plane{Bits orth;array<uint8_t,4> off;array<uint8_t,64> u;uint8_t v,w;};
vector<Plane> planes;
U64 ann[4][1<<16];
void prep_planes(){for(int v=1;v<256;v++)for(int w=v+1;w<256;w++)if((v^w)>w){Plane P{};P.v=v;P.w=w;P.orth=~trmask[v]&~trmask[w];assert(P.orth.size()==64);int off=0;for(int j=0;j<4;j++){P.off[j]=off;off+=__builtin_popcountll(P.orth.w[j]);}assert(off==64);vector<int>X;P.orth.each([&](int x){X.push_back(x);});for(int i=0;i<64;i++){int x=0;for(int j=0;j<6;j++)if(i>>j&1)x^=X[1<<j];assert(x==X[i]);}
 bool seen[64]{};for(int u=0;u<256;u++){int c=0;for(int j=0;j<6;j++)c|=tr[u][X[1<<j]]<<j;if(!seen[c]){seen[c]=true;P.u[c]=u;}}for(bool b:seen)assert(b);assert(P.u[0]==0);planes.push_back(P);}assert(planes.size()==10795);
 // Each table entry lists all linear functionals on F2^6 vanishing on a selected 16-vector chunk.
 for(int j=0;j<4;j++){U64 one[16]{};for(int i=0;i<16;i++)for(int c=0;c<64;c++)if(!__builtin_parity(c&(16*j+i)))one[i]|=1ull<<c;ann[j][0]=~0ull;for(int m=1;m<(1<<16);m++)ann[j][m]=ann[j][m&(m-1)]&one[__builtin_ctz(m)];}
}
inline U64 extract(U64 x,U64 m){
#ifdef __BMI2__
 return _pext_u64(x,m);
#else
 U64 r=0,b=1;for(;m;m&=m-1,b<<=1)if(x&(m&-m))r|=b;return r;
#endif
}
inline U64 packed(const Bits&S,const Plane&P){U64 b=0;for(int j=0;j<4;j++)if(P.orth.w[j])b|=extract(S.w[j],P.orth.w[j])<<P.off[j];return b;}
inline U64 annihilator(U64 m){U64 a=ann[0][m&65535]&ann[1][(m>>16)&65535];if(a==1)return 1;a&=ann[2][(m>>32)&65535];if(a==1)return 1;return a&ann[3][m>>48];}
struct Count{U64 masks=0,hs=0,planes=0,first=0,second=0,systems=0,consistent=0,rank3=0;};
mutex output;
int binrank(U64 R){int b[8]{},r=0;for(int i=0;i<8;i++){int x=(R>>(8*i))&255;while(x){int k=31-__builtin_clz(x);if(b[k])x^=b[k];else{b[k]=x;r++;break;}}}return r;}
U64 mat(int h,int k,int l,int u,int v,int w){U64 R=0;for(int i=0;i<8;i++)R|=U64((tr[h][1<<i]?u:0)^(tr[k][1<<i]?v:0)^(tr[l][1<<i]?w:0))<<(8*i);return R;}
void verify(const vector<int>&D,U64 R){assert(binrank(R)==3);for(int s:D){U64 A=R;for(int i=0;i<8;i++)A^=U64(frob[1<<i]^mul[s][1<<i])<<(8*i);assert(binrank(A)==8);}}
int normal(int a,int b){return ((((a>>1&1)&(b>>2&1))^((a>>2&1)&(b>>1&1)))<<0)|((((a>>2&1)&(b&1))^((a&1)&(b>>2&1)))<<1)|((((a&1)&(b>>1&1))^((a>>1&1)&(b&1)))<<2);}
void solve(const Bits&mask,const vector<int>&D,int h,int u,int v,int w,Count&n){n.first++;
 Bits K;for(int k=1;k<256;k++)if(k!=h)K.add(k);int U[8];for(int c=0;c<8;c++)U[c]=((c&1)?u:0)^((c&2)?v:0)^((c&4)?w:0);
 for(int s:D){const Bits &a=trmask[iapp[s][u]],&b=trmask[iapp[s][v]],&c=trmask[iapp[s][w]];
  int t=3^tr[h][iapp[s][u]]^(tr[h][iapp[s][v]]<<1)^(tr[h][iapp[s][w]]<<2);
  Bits bad=(~a&b&~c);bad|=((t&1)?a:~a)&((t&2)?b:~b)&((t&4)?c:~c);K&=~bad;if(K.empty())return;
 }
 n.second++;K.each([&](int k){n.systems++;int piv[8]{},rhs[8]{};for(int s:D){int x=iapp[s][u],y=iapp[s][v],z=iapp[s][w];int a=1^tr[h][x]^(tr[h][y]<<1)^(tr[h][z]<<2);int b=2^tr[k][x]^(tr[k][y]<<1)^(tr[k][z]<<2);assert(a&&b&&a!=b);int c=normal(a,b);assert(c);int row=iapp[s][U[c]],r=1^(c>>2&1);while(row){int i=31-__builtin_clz(row);if(!piv[i]){piv[i]=row;rhs[i]=r;break;}row^=piv[i];r^=rhs[i];}if(!row&&r)return;}
  n.consistent++;for(int l=1;l<256;l++)if(l!=h&&l!=k&&l!=(h^k)){bool good=true;for(int i=0;i<8;i++)if(piv[i]&&tr[l][piv[i]]!=rhs[i]){good=false;break;}if(!good)continue;n.rank3++;U64 R=mat(h,k,l,u,v,w);verify(D,R);lock_guard<mutex>L(output);printf("WITQ3 %016llx %016llx %016llx %016llx h %d k %d l %d u %d v %d w %d R %llu\n",(unsigned long long)mask.w[0],(unsigned long long)mask.w[1],(unsigned long long)mask.w[2],(unsigned long long)mask.w[3],h,k,l,u,v,w,(unsigned long long)R);fflush(stdout);}
 });
}
void scan(const Bits&mask,Count&n){n.masks++;vector<int>D;mask.each([&](int s){assert(pw(s,17)!=1);D.push_back(s);});for(int h:hreps){n.hs++;Bits S;for(int s:D)S.add(iapp[s][h]);assert(S.size()==mask.size());for(const Plane&P:planes){n.planes++;U64 A=annihilator(packed(S,P))&~1ull;while(A){int c=__builtin_ctzll(A);A&=A-1;int u=P.u[c];assert(u&&u!=P.v&&u!=P.w&&u!=(P.v^P.w));solve(mask,D,h,u,P.v,P.w,n);}}}}
int main(int argc,char**argv){init();if(argc==3&&string(argv[1])=="generate"){auto M=generate();map<int,size_t> hist;FILE*f=fopen(argv[2],"wb");assert(f);for(auto&D:M){fwrite(D.w.data(),sizeof(U64),4,f);hist[D.size()]++;}fclose(f);printf("MASKS %zu\n",M.size());for(auto&[s,n]:hist)printf("SIZE %d %zu\n",s,n);return 0;}
 if(argc!=5)return 2;prep_planes();ifstream in(argv[1],ios::binary);assert(in);vector<Bits>M;Bits b;while(in.read((char*)b.w.data(),32))M.push_back(b);assert(in.eof()&&in.gcount()==0);sort(M.begin(),M.end(),[](auto&a,auto&b){if(a.size()!=b.size())return a.size()<b.size();return a.w<b.w;});assert(M.size()==209460);int lo=atoi(argv[2]),hi=atoi(argv[3]),workers=atoi(argv[4]);assert(lo>=0&&hi<=(int)M.size()&&lo<hi&&workers>=1&&workers<=8);atomic<int>next{lo};vector<Count>ns(workers);vector<thread>ts;auto start=chrono::steady_clock::now();for(int i=0;i<workers;i++)ts.emplace_back([&,i]{for(;;){int j=next.fetch_add(1);if(j>=hi)break;scan(M[j],ns[i]);if((j-lo)%1000==0){lock_guard<mutex>L(output);fprintf(stderr,"Q3 at %d size %d local masks %llu first %llu second %llu systems %llu witnesses %llu time %.2f\n",j,M[j].size(),(unsigned long long)ns[i].masks,(unsigned long long)ns[i].first,(unsigned long long)ns[i].second,(unsigned long long)ns[i].systems,(unsigned long long)ns[i].rank3,chrono::duration<double>(chrono::steady_clock::now()-start).count());fflush(stderr);}}});for(auto&t:ts)t.join();Count n;for(auto&c:ns){n.masks+=c.masks;n.hs+=c.hs;n.planes+=c.planes;n.first+=c.first;n.second+=c.second;n.systems+=c.systems;n.consistent+=c.consistent;n.rank3+=c.rank3;}printf("DONEQ3 %d %d masks %llu hs %llu planes %llu first %llu second %llu systems %llu consistent %llu rank3 %llu\n",lo,hi,(unsigned long long)n.masks,(unsigned long long)n.hs,(unsigned long long)n.planes,(unsigned long long)n.first,(unsigned long long)n.second,(unsigned long long)n.systems,(unsigned long long)n.consistent,(unsigned long long)n.rank3);
}
