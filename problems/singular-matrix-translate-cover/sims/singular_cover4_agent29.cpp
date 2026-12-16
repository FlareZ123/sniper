#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <random>
#include <unordered_set>
#include <vector>
#if defined(__AVX512F__)
#include <immintrin.h>
#endif
using namespace std;
using M=uint16_t;
constexpr int N=4, U=65536, W=1024, BLOCKS=128, K=256;
array<uint8_t,U> rk{};
array<array<uint8_t,16>,U> rt{};
vector<M> gl;
M mul(M a,M b){M z=0;for(int i=0;i<4;i++)z|=M(rt[b][(a>>(4*i))&15])<<(4*i);return z;}
M diag(int n){M x=0;for(int i=0;i<n;i++)x|=M(1)<<(5*i);return x;}
M trans(M a){M b=0;for(int i=0;i<4;i++)for(int j=0;j<4;j++)if(a&(1<<(4*i+j)))b|=1<<(4*j+i);return b;}
M inv(M a){M x=a,b=diag(4);for(int i=0;i<4;i++){int j=i;while(j<4&&!(x&(1<<(4*j+i))))j++;assert(j<4);if(j!=i){auto u=((x>>(4*i))^(x>>(4*j)))&15;x^=(u<<(4*i))|(u<<(4*j));u=((b>>(4*i))^(b>>(4*j)))&15;b^=(u<<(4*i))|(u<<(4*j));}for(j=0;j<4;j++)if(j!=i&&(x&(1<<(4*j+i)))){x^=((x>>(4*i))&15)<<(4*j);b^=((b>>(4*i))&15)<<(4*j);}}assert(x==diag(4)&&mul(a,b)==diag(4));return b;}
unsigned rank4(M x){unsigned p=0;for(unsigned c=0;c<4;c++){unsigned q=p;while(q<4&&!(x&(1<<(4*q+c))))q++;if(q==4)continue;unsigned u=((x>>(4*p))^(x>>(4*q)))&15;x^=(u<<(4*p))^(u<<(4*q));for(unsigned j=p+1;j<4;j++)if(x&(1<<(4*j+c)))x^=((x>>(4*p))&15)<<(4*j);++p;}return p;}
struct G{M p,q; M act(M x)const{return mul(p,mul(x,q));} uint32_t key()const{return (uint32_t(p)<<16)|q;}};
G compose(G g,G h){return {mul(g.p,h.p),mul(h.q,g.q)};}
G inverse(G g){return{inv(g.p),inv(g.q)};}
vector<G> gens(int r){vector<G>g;M I=diag(4);for(int i=0;i<4;i++)for(int j=0;j<4;j++)if(i!=j){M L=I^(1<<(4*i+j));if(i<r&&j<r)g.push_back({L,L});if(i>=r&&j>=r){g.push_back({L,I});g.push_back({I,L});}if(i<r&&j>=r){g.push_back({L,I});g.push_back({I,trans(L)});}}return g;}
uint64_t permxor(uint64_t a,unsigned x){if(x&1)a=((a&0x5555555555555555ULL)<<1)|((a>>1)&0x5555555555555555ULL);if(x&2)a=((a&0x3333333333333333ULL)<<2)|((a>>2)&0x3333333333333333ULL);if(x&4)a=((a&0x0f0f0f0f0f0f0f0fULL)<<4)|((a>>4)&0x0f0f0f0f0f0f0f0fULL);if(x&8)a=((a&0x00ff00ff00ff00ffULL)<<8)|((a>>8)&0x00ff00ff00ff00ffULL);if(x&16)a=((a&0x0000ffff0000ffffULL)<<16)|((a>>16)&0x0000ffff0000ffffULL);if(x&32)a=(a<<32)|(a>>32);return a;}
struct alignas(64) Bits{array<uint64_t,W> w{};};
Bits bad0;
Bits translate_bad(M x){Bits b;for(int j=0;j<W;j++)b.w[j]=permxor(bad0.w[j^(x>>6)],x&63);return b;}
vector<M> orbit_reps_C(const vector<G>& stabilizer, const vector<M>& admissible){
 // The selected elements all fix 0,A,B. Any generated subgroup suffices.
 if(stabilizer.empty())return admissible;
 vector<vector<M>> act(stabilizer.size(),vector<M>(U));for(size_t i=0;i<stabilizer.size();i++)for(int x=0;x<U;x++)act[i][x]=stabilizer[i].act(M(x));
 vector<uint8_t> seen(U);vector<M> out,queue;
 for(M c:admissible)if(!seen[c]){out.push_back(c);queue={c};seen[c]=1;for(size_t k=0;k<queue.size();k++)for(auto& a:act){M d=a[queue[k]];if(!seen[d]){seen[d]=1;queue.push_back(d);}}}
 size_t count=0;for(M c:admissible)count+=seen[c];assert(count==admissible.size());return out;
}
struct Task{int r;M a,b;vector<G> stab;};
vector<Task> tasks(){vector<Task> ts;M I=diag(4);for(int r=1;r<=4;r++){M a=diag(r);auto gs=gens(r);for(G g:gs)assert(g.act(a)==a);vector<uint8_t> seen(U);vector<G> to(U),back(U);vector<M> Q;
 for(int bi=0;bi<U;bi++)if(!seen[bi]){M b=bi;Q={b};seen[b]=1;to[b]=back[b]={I,I};unordered_set<uint32_t> uniq;
  for(size_t k=0;k<Q.size();k++)for(G g:gs){M x=Q[k],y=g.act(x);G h=compose(g,to[x]);if(!seen[y]){seen[y]=1;Q.push_back(y);to[y]=h;back[y]=inverse(h);}else {G z=compose(back[y],h);if(z.key()!=G{I,I}.key())uniq.insert(z.key());}}
  if(b==0||b==a||rk[b]>r||rk[b^a]>r)continue;
  vector<uint32_t> us(uniq.begin(),uniq.end());sort(us.begin(),us.end());mt19937 rng(uint32_t(r)*65537+b);shuffle(us.begin(),us.end(),rng);if(us.size()>12)us.resize(12);vector<G> st;for(auto u:us){G g={M(u>>16),M(u)};assert(g.act(a)==a&&g.act(b)==b);st.push_back(g);}ts.push_back({r,a,b,move(st)});
 }
 assert(count(seen.begin(),seen.end(),uint8_t(1))==U);
 }
 return ts;
}
int main(int argc,char**argv){for(int b=0;b<U;b++)for(int v=0;v<16;v++){int z=0;for(int i=0;i<4;i++)if(v&(1<<i))z^=(b>>(4*i))&15;rt[b][v]=z;}for(int x=0;x<U;x++){rk[x]=rank4(x);if(rk[x]==4)gl.push_back(x);else bad0.w[x/64]|=1ULL<<(x%64);}assert(gl.size()==20160);
 auto ts=tasks();cerr<<"tasks="<<ts.size()<<"\n";int start=argc>1?atoi(argv[1]):0, end=argc>2?atoi(argv[2]):ts.size();assert(start>=0&&end<=(int)ts.size()&&start<=end);
 for(int ti=start;ti<end;ti++){const auto&t=ts[ti];M a=t.a,b=t.b;int r=t.r;vector<M>s3,admissible;Bits allowed;for(M x:gl)if(rk[x^a]==4&&rk[x^b]==4)s3.push_back(x);for(int x=0;x<U;x++)if(x!=0&&x!=a&&x!=b&&rk[x]<=r&&rk[x^a]<=r&&rk[x^b]<=r){admissible.push_back(x);allowed.w[x/64]|=1ULL<<(x%64);}
  vector<M> reps=orbit_reps_C(t.stab,admissible);mt19937 rng(173921u+ti);shuffle(s3.begin(),s3.end(),rng);int ns=min(K,(int)s3.size());vector<Bits> bm;for(int j=0;j<ns;j++)bm.push_back(translate_bad(s3[j]));
  uint64_t survivors=0,covers=0;unsigned maxmin=0;for(M c:reps){int js[K],nn=0;for(int j=0;j<ns;j++)if(rk[s3[j]^c]==4)js[nn++]=j;
   for(int block=0;block<BLOCKS;block++){const int off=block*8;alignas(64) uint64_t out[8];
#if defined(__AVX512F__)
__m512i cur=_mm512_load_si512(allowed.w.data()+off);if(_mm512_test_epi64_mask(cur,cur)==0)continue;for(int k=0;k<nn;k++){cur=_mm512_and_si512(cur,_mm512_load_si512(bm[js[k]].w.data()+off));if(_mm512_test_epi64_mask(cur,cur)==0)break;}if(_mm512_test_epi64_mask(cur,cur)==0)continue;_mm512_store_si512(out,cur);
#else
for(int j=0;j<8;j++){uint64_t w=allowed.w[off+j];for(int k=0;k<nn&&w;k++)w&=bm[js[k]].w[off+j];out[j]=w;}
#endif
for(int j=0;j<8;j++){uint64_t bits=out[j];while(bits){int pos=__builtin_ctzll(bits);bits&=bits-1;M d=M((off+j)*64+pos);if(c==d||rk[c^d]>r)continue;++survivors;bool cover=true;for(M x:s3)if(rk[x^c]==4&&rk[x^d]==4){cover=false;break;}if(cover){++covers;M z[5]={0,a,b,c,d};unsigned mn=4;for(int i=0;i<5;i++)for(int k=0;k<i;k++)mn=min(mn,unsigned(rk[z[i]^z[k]]));maxmin=max(maxmin,mn);cout<<"COVER "<<ti<<" "<<r<<" "<<a<<" "<<b<<" "<<c<<" "<<d<<" "<<mn<<"\n";}}}}
  }
  cerr<<"DONE "<<ti<<" r="<<r<<" a="<<a<<" b="<<b<<" s3="<<s3.size()<<" admiss="<<admissible.size()<<" reps="<<reps.size()<<" surviving="<<survivors<<" covers="<<covers<<" maxmin="<<maxmin<<"\n";
 }
}
