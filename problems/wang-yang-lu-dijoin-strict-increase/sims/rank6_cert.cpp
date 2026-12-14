#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <numeric>
#include <set>
#include <unordered_map>
#include <vector>
#include <chrono>
#include <omp.h>
using namespace std;using U=uint64_t;using V=vector<int>;using Sig=array<U,3>;
const int d=6,N=15,cap=4;
struct Hash {size_t operator()(const Sig&s)const{U x=0x9e3779b97f4a7c15ull;for(U y:s){y^=y>>30;y*=0xbf58476d1ce4e5b9ull;y^=y>>27;y*=0x94d049bb133111ebull;y^=y>>31;x^=y+0x9e3779b97f4a7c15ull+(x<<6)+(x>>2);}return x;}};
inline int pos(int i,int j){int k=0;for(int a=0;a<i;a++)k+=5-a;return k+j-i-1;}
int wedge(int a,int b){int k=0,z=0;for(int i=0;i<d;i++)for(int j=i+1;j<d;j++,k++)z|=((((a>>i)&1)*((b>>j)&1))^(((a>>j)&1)*((b>>i)&1)))<<k;return z;}
int outer(int a){int k=0,z=0;for(int i=0;i<d;i++)for(int j=i+1;j<d;j++,k++)z|=(((a>>i)&1)*((a>>j)&1))<<k;return z;}
int bilinear_eq(int a,int b){return wedge(a,b)|((a&b)<<15);}
int wedges[64][64],outers[64];
inline U xor_perm64(U x,int s){if(s&1)x=((x&0x5555555555555555ULL)<<1)|((x>>1)&0x5555555555555555ULL);if(s&2)x=((x&0x3333333333333333ULL)<<2)|((x>>2)&0x3333333333333333ULL);if(s&4)x=((x&0x0f0f0f0f0f0f0f0fULL)<<4)|((x>>4)&0x0f0f0f0f0f0f0f0fULL);if(s&8)x=((x&0x00ff00ff00ff00ffULL)<<8)|((x>>8)&0x00ff00ff00ff00ffULL);if(s&16)x=((x&0x0000ffff0000ffffULL)<<16)|((x>>16)&0x0000ffff0000ffffULL);if(s&32)x=(x<<32)|(x>>32);return x;}
struct Basis{array<int,21>b{};int rank=0;bool add(int a){for(int i=20;i>=0;i--)if(a>>i&1){if(b[i])a^=b[i];else{b[i]=a;rank++;return true;}}return false;}int reduce(int a)const{for(int i=20;i>=0;i--)if(b[i]&&(a>>i&1))a^=b[i];return a;}V rows()const{V z;for(int a:b)if(a)z.push_back(a);return z;}};
struct Quot{Basis B;V free;void add(int a){B.add(a);}void finish(){for(int i=0;i<N;i++)if(!B.b[i])free.push_back(i);}int reduce(int a){a=B.reduce(a);int z=0,j=0;for(int i:free)z|=((a>>i)&1)<<j++;return z;}};
inline void shift_or(U*dst,const U*src,int blocks,int z){int hi=z>>6,lo=z&63;if(!lo){for(int i=0;i<blocks;i++)dst[i^hi]|=src[i];}else{for(int i=0;i<blocks;i++)if(src[i])dst[i^hi]|=xor_perm64(src[i],lo);}}
struct Perm{array<uint8_t,64> map;array<uint8_t,15> invedge;array<uint8_t,64> g,sh;};vector<Perm> perms;
V decode(const Sig&s){V x;for(int a=1;a<64;a++){int n=(s[(a-1)/21]>>((20-(a-1)%21)*3))&7;for(int j=0;j<n;j++)x.push_back(a);}return x;}
pair<Sig,int> canon(const V&x){array<int,64>cnt{};for(int a:x)cnt[a]++;V types;for(int a=1;a<64;a++)if(cnt[a])types.push_back(a);Sig best{};int bp=0;for(int k=0;k<(int)perms.size();k++){auto&p=perms[k];Sig s{};for(int a:types)s[p.g[a]]|=U(cnt[a])<<p.sh[a];if(s>best){best=s;bp=k;}}return {best,bp};}
int unperm(int b,int p){int z=0;while(b){int i=__builtin_ctz(b);b&=b-1;z|=1<<perms[p].invedge[i];}return z;}
struct Info{V orth;U sat=0;};
U saturation(const V&B){U s=0;auto in=[&](int a){for(int b:B)if(__builtin_parity(a&b))return false;return true;};for(int a=0;a<64;a++){bool ok=in(outers[a]);for(int i=0;i<d&&ok;i++)if(!in(wedges[a][1<<i]))ok=false;if(ok)s|=1ull<<a;}return s;}
Info period(const V&extra){array<int,64>cnt{};for(int i=0;i<d;i++)cnt[1<<i]++;for(int a:extra)cnt[a]++;V types,mult,radix;size_t M=1;Quot Q;for(int a=1;a<64;a++)if(cnt[a]){types.push_back(a);mult.push_back(cnt[a]);radix.push_back(M);M*=cnt[a]+1;Q.add(outers[a]);}Q.finish();int n=Q.free.size(),blocks=1<<max(0,n-6);if(M*blocks>100000000ull){cerr<<"DP memory cap M "<<M<<" blocks "<<blocks<<" word";for(int a:extra)cerr<<" "<<a;cerr<<"\n";abort();}int m=types.size();vector<U>dp(M*blocks);dp[0]=1;int W[64][64]{};for(int i=0;i<m;i++)for(int j=i+1;j<m;j++)W[i][j]=Q.reduce(wedges[types[i]][types[j]]);
 for(size_t s=1;s<M;s++){U*dst=dp.data()+s*blocks;int c[64]{};for(int i=0;i<m;i++)c[i]=(s/radix[i])%(mult[i]+1);for(int i=0;i<m;i++)if(c[i]){int z=0;for(int j=i+1;j<m;j++)if(c[j]&1)z^=W[i][j];shift_or(dst,dp.data()+(s-radix[i])*blocks,blocks,z);}}
 int K=1<<n;vector<int>a(K);U*bits=dp.data()+(M-1)*blocks;for(int i=0;i<K;i++)a[i]=(bits[i>>6]>>(i&63))&1;for(int k=1;k<K;k*=2)for(int j=0;j<K;j+=2*k)for(int i=0;i<k;i++){int x=a[j+i],y=a[j+i+k];a[j+i]=x+y;a[j+i+k]=x-y;}
 Basis B;for(int i=0;i<K;i++)if(a[i])B.add(i);V orth;for(int b:B.rows()){int z=0;for(int j=0;j<N;j++)z|=__builtin_parity(b&Q.reduce(1<<j))<<j;orth.push_back(z);}return {orth,saturation(orth)};
}
struct Sub{U elements=0,support=0;V basis,eq;int dim=0;};vector<Sub> subs;
void init(){for(int a=0;a<64;a++){outers[a]=outer(a);for(int b=0;b<64;b++)wedges[a][b]=wedge(a,b);}V p(d);iota(p.begin(),p.end(),0);do{Perm P{};for(int a=0;a<64;a++){int z=0;for(int i=0;i<d;i++)if(a>>i&1)z|=1<<p[i];P.map[a]=z;if(a){P.g[a]=(z-1)/21;P.sh[a]=(20-(z-1)%21)*3;}}for(int i=0;i<d;i++)for(int j=i+1;j<d;j++){int a=p[i],b=p[j];if(a>b)swap(a,b);P.invedge[pos(a,b)]=pos(i,j);}perms.push_back(P);}while(next_permutation(p.begin(),p.end()));set<U> S={1},prev={1};for(int dim=1;dim<=d;dim++){set<U> next;for(U a:prev)for(int b=1;b<64;b++)if(!(a>>b&1)){U t=a,z=a;while(t){int x=__builtin_ctzll(t);t&=t-1;z|=1ull<<(x^b);}next.insert(z);}for(U el:next){Sub F;F.elements=el;F.dim=dim;Basis B;U t=el;while(t){int a=__builtin_ctzll(t);t&=t-1;if(B.add(a))F.basis.push_back(a);}assert((int)F.basis.size()==dim);for(int a=0;a<64;a++){for(int f:F.basis)if(__builtin_parity(a&f)){F.support|=1ull<<a;break;}}for(int i=0;i<dim;i++)for(int j=i;j<dim;j++)F.eq.push_back(bilinear_eq(F.basis[i],F.basis[j]));subs.push_back(move(F));}prev=move(next);}cerr<<"subspaces "<<subs.size()<<"\n";}
int rank_rows(int*rows,int n){int r=0;for(int j=0;j<n;j++){int k=r;while(k<n&&!(rows[k]>>j&1))k++;if(k==n)continue;swap(rows[r],rows[k]);for(int i=r+1;i<n;i++)if(rows[i]>>j&1)rows[i]^=rows[r];r++;}return r;}
int rank_form(int A){int rows[6]{};for(int i=0;i<6;i++)for(int j=0;j<6;j++){int k=i==j?15+i:pos(min(i,j),max(i,j));rows[i]|=((A>>k)&1)<<j;}return rank_rows(rows,6);}
int restrict_rank(int A,const Sub&F){int rows[6]{};int k=0;for(int i=0;i<F.dim;i++)for(int j=i;j<F.dim;j++){int b=__builtin_parity(A&F.eq[k++]);rows[i]|=b<<j;if(i!=j)rows[j]|=b<<i;}return rank_rows(rows,F.dim);}
// Returns 0 on certified; else an actual nonsingular inverse form which
// is not covered by this sufficient certificate (not a counterexample).
int certify(const V&extra,const Info&I){int cnt[64]{};U caps=0,types=0;int sum=0;for(int i=0;i<6;i++)cnt[1<<i]++;int ec[64]{};for(int a:extra){cnt[a]++;ec[a]++;if(ec[a]>=cap)caps|=1ull<<a;}for(int a=1;a<64;a++)if(cnt[a]){types|=1ull<<a;if(cnt[a]&1)sum^=a;}if(!caps&&(6+(int)extra.size()<=11||(6+(int)extra.size()==12&&sum==0)))return 0;bool capSat=(caps&~I.sat)==0;Basis E;vector<pair<int,const Sub*>> bounds;
 for(auto&F:subs){if(F.support&caps)continue;int q=0;U s=F.support&types;while(s){int a=__builtin_ctzll(s);s&=s-1;q+=cnt[a];if(q>2*F.dim)break;}if(q>2*F.dim)continue;if(F.dim==6&&q>11)continue;
  if(q==F.dim||(q==F.dim+1&&!(F.support>>sum&1))){if(F.dim>3)return 0;for(int e:F.eq)E.add(e);}
  else bounds.push_back({(q+1)/2,&F});
 }
 bool included=capSat;for(int b:I.orth)if(E.reduce(b))included=false;if(included)return 0;
 // Kernel basis for the linear conditions E*A=0.  Free bits are
 // chosen, pivot coordinates filled from low to high (row echelon).
 V K;for(int j=0;j<21;j++)if(!E.b[j]){int a=1<<j;for(int i=0;i<21;i++)if(E.b[i]&&__builtin_parity(a&E.b[i]))a^=1<<i;K.push_back(a);}sort(bounds.begin(),bounds.end(),[](auto&a,auto&b){return a.first<b.first||(a.first==b.first&&a.second->dim>b.second->dim);});
 int A=0,prev=0;for(int m=1;m<(1<<(int)K.size());m++){int gray=m^(m>>1);A^=K[__builtin_ctz(gray^prev)];prev=gray;if(capSat){bool in=true;for(int b:I.orth)if(__builtin_parity(A&b)){in=false;break;}if(in)continue;}if(rank_form(A)!=6)continue;bool low=false;for(auto [r,F]:bounds)if(restrict_rank(A,*F)>=r){low=true;break;}if(!low)return A;}
 return 0;
}
int main(int argc,char**argv){int kmax=argc>1?atoi(argv[1]):40;bool failed=false;init();unordered_map<Sig,Info,Hash> prev;prev[Sig{}]=period({});for(int k=1;k<=kmax;k++){auto t=chrono::steady_clock::now();unordered_map<Sig,char,Hash> cand;for(auto&[s,I]:prev){V x=decode(s);int cnt[64]{};for(int a:x)cnt[a]++;for(int a=1;a<64;a++)if(cnt[a]<cap){x.push_back(a);cand[canon(x).first]=0;x.pop_back();}}vector<Sig>C;for(auto&[s,_]:cand)C.push_back(s);sort(C.begin(),C.end());vector<Info>Is(C.size());vector<int>status(C.size()),err(C.size());int prop=0,calc=0,discard=0;
 #pragma omp parallel for schedule(dynamic) reduction(+:prop,calc,discard)
 for(int ci=0;ci<(int)C.size();ci++){V x=decode(C[ci]);bool valid=true,has=false;Info I;for(int i=0;i<k;i++){if(i&&x[i]==x[i-1])continue;V y=x;int a=y[i];y.erase(y.begin()+i);auto [s,p]=canon(y);auto it=prev.find(s);if(it==prev.end()){valid=false;break;}if(!has&&(it->second.sat>>perms[p].map[a]&1)){has=true;for(int b:it->second.orth)I.orth.push_back(unperm(b,p));I.sat=saturation(I.orth);}}
  if(!valid){discard++;status[ci]=0;continue;}if(has)prop++;else{calc++;I=period(x);}if(I.orth.empty()){status[ci]=1;continue;}status[ci]=2;err[ci]=certify(x,I);Is[ci]=move(I);
 }
 prev.clear();int unresolved=0,passes=0;ostream& bad=cout;for(int i=0;i<(int)C.size();i++){if(status[i]==1)passes++;if(status[i]!=2)continue;if(err[i]){unresolved++;failed=true;V x=decode(C[i]);for(int a:x)bad<<a<<" ";bad<<"; A "<<err[i]<<"; sat "<<Is[i].sat<<"; orth";for(int b:Is[i].orth)bad<<" "<<b;bad<<"\n";}prev.emplace(C[i],move(Is[i]));}
 cerr<<"level "<<k<<" raw "<<C.size()<<" discarded "<<discard<<" pass "<<passes<<" bad "<<prev.size()<<" computed "<<calc<<" propagated "<<prop<<" unresolved "<<unresolved<<" time "<<chrono::duration<double>(chrono::steady_clock::now()-t).count()<<"\n";if(prev.empty())break;
 }
 if(failed||!prev.empty())return 1;
}
