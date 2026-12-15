#define main oldmain
#include "palette_width_glue_verify20.cpp"
#undef main
// Exact arbitrary parallel-then-close check using minimal hitting sets of
// the 16-bit target root invariant. No pairwise enumeration is necessary.
uint16_t forbid[2][2][3][4][4][65536];
void initforbid(){for(int c0=0;c0<2;c0++)for(int c1=0;c1<2;c1++)for(int l=0;l<3;l++)for(int v=0;v<4;v++)for(int x=0;x<4;x++){
 uint16_t base[16]={};for(int a=0;a<4;a++)for(int b=0;b<4;b++)for(int y=0;y<4;y++)if(allowed(l,v-b-y-c1))base[4*a+b]|=1u<<(4*((x-a-c0+8)%4)+y);
 auto&f=forbid[c0][c1][l][v][x];for(int m=1;m<65536;m++)f[m]=f[m&(m-1)]|base[__builtin_ctz(m)];}}
uint16_t row(const Bits&r,int t){return (r.w[t/4]>>(16*(t%4)))&65535;}
int refl(int j,int p){return 4*((pi-j/4+4)%4)+(p-j%4+4)%4;}
int tref(int j,Meta a){auto[u,v,x,y]=tuple4(j);return id((pi-u+4)%4,(pi-v+4)%4,(a.p-x+4)%4,(a.q-y+4)%4);}
array<vector<unsigned>,128> hits;
void makehits(){for(int k=0;k<128;k++)if(!roots[k].empty()){int p=readroot(k).p;vector<unsigned> h{0};for(auto r:roots[k]){unsigned s=0;for(int j=0;j<16;j++)if(r>>j&1)s|=1u<<min(j,refl(j,p));vector<unsigned> next;for(auto a:h)if(a&s)next.push_back(a);else for(int j=0;j<16;j++)if(s>>j&1)next.push_back(a|(1u<<j));sort(next.begin(),next.end(),[](unsigned a,unsigned b){return pair<int,unsigned>{__builtin_popcount(a),a}<pair<int,unsigned>{__builtin_popcount(b),b};});h.clear();for(auto a:next){bool keep=true;for(auto b:h)if((a&b)==b){keep=false;break;}if(keep)h.push_back(a);}}
 for(auto&h0:h){unsigned z=h0;for(int j=0;j<16;j++)if(h0>>j&1)z|=1u<<refl(j,p);h0=z;}hits[k]=move(h);}}
struct NegMemo{int k=-1;Bits r;bool val=false;};vector<NegMemo> neg(1<<21);uint64_t queries=0,misses=0;
bool exists_subset(int k,const Bits&r){queries++;uint64_t h=k+0x9e3779b97f4a7c15ULL;for(auto x:r.w)h=hashword(h^x);auto&z=neg[h&(neg.size()-1)];if(z.k==k&&z.r.w==r.w)return z.val;misses++;bool v=covered(k,top[k],r);z={k,r,v};return v;}
void dump(int k,const Bits&r){cerr<<"T "<<k;for(int t=0;t<16;t++)cerr<<" "<<row(r,t);cerr<<"\n";}
int witness(int k,const Bits&r){for(int i=0;i<(int)tab[k].size();i++)if(contained(tab[k][i],r))return i;return -1;}
uint64_t keypairs=0,pairs=0,source_masks=0;
bool checkpair(int ka,int kb,int out,int l,int c0,int c1){if(tab[ka].size()>tab[kb].size())swap(ka,kb);assert(!hits[out].empty());for(auto&A:tab[ka]){source_masks++;uint64_t F[4][16]={};for(int u=0;u<4;u++){for(int x=0;x<4;x++)for(int v=0;v<4;v++)F[u][1<<x]|=uint64_t(forbid[c0][c1][l][v][x][row(A,4*u+v)])<<(16*v);for(int m=1;m<16;m++)if(m&(m-1))F[u][m]=F[u][m&(m-1)]|F[u][m&-m];}
 for(auto z:hits[out]){Bits allow;for(int u=0;u<4;u++)allow.w[u]=~F[u][(z>>(4*u))&15];if(exists_subset(kb,allow)){int j=witness(kb,allow);assert(j>=0);cerr<<"UNCOVERED parallel-close keys="<<ka<<","<<kb<<" root="<<out<<" loop="<<l<<" missing="<<z<<"\n";dump(ka,A);dump(kb,tab[kb][j]);return false;}}}
 pairs+=uint64_t(tab[ka].size())*tab[kb].size();keypairs++;return true;}

#ifndef WIDTH_HITTING_LIB
int main(int argc,char**argv){assert(argc>=3);pi=atoi(argv[1]);ifstream in(argv[2]);assert(in);char type;int k;long long nt=0,nr=0;
 while(in>>type>>k){if(type=='T'){assert(k>=0&&k<4096&&encode(readmeta(k))==k);Bits r;for(int i=0;i<16;i++){unsigned x;in>>x;assert(x<65536);r.w[i/4]|=uint64_t(x)<<(16*(i%4));}auto a=readmeta(k);for(int j=0;j<256;j++)assert(r.has(j)==r.has(tref(j,a)));tab[k].push_back(r);nt++;}else{assert(type=='R'&&k>=0&&k<128&&encode(readroot(k))==k);unsigned r;in>>r;assert(r<65536);for(int j=0;j<16;j++)assert(((r>>j)&1)==((r>>refl(j,readroot(k).p))&1));roots[k].push_back(r);nr++;}}
 assert(in.eof()&&nt&&nr);top.fill(-1);for(int k=0;k<4096;k++)if(!tab[k].empty())top[k]=build(k,0,tab[k].size());initforbid();makehits();cerr<<"HITTING CHECK pi="<<pi<<" T="<<nt<<" nodes="<<nodes.size()<<"\n";int first=argc>3?atoi(argv[3]):0,last=argc>4?atoi(argv[4]):4096;
 for(int ka=first;ka<last;ka++)if(top[ka]>=0){auto a=readmeta(ka);for(int kb=ka;kb<4096;kb++)if(top[kb]>=0){auto b=readmeta(kb);if(a.c!=b.c||a.m+b.m>1||a.n+b.n>1||a.d+b.d>1)continue;Meta x{a.p^b.p,a.q^b.q,a.m+b.m,a.n+b.n,a.c,a.d||b.d,a.g||b.g,a.k+b.k,a.a^b.a,a.b^b.b,a.f||b.f};if(!x.g||x.q!=pi)continue;for(int l=0;l<3;l++){RM y{x.p,x.m,x.k+1,x.a^x.c^(l==1),x.b^x.c^(l==2),x.f||(l==2)};int out=encode(y);if(!checkpair(ka,kb,out,l,a.p*b.p,a.q*b.q))return 2;}}if(ka%16<4)cerr<<"key "<<ka<<" keypairs "<<keypairs<<" pairs "<<pairs<<" source "<<source_masks<<" queries "<<queries<<" uncached "<<misses<<"\n";}
 cout<<"VERIFIED parallel-close hitting pi="<<pi<<" keypairs="<<keypairs<<" pairs="<<pairs<<" source="<<source_masks<<" queries="<<queries<<" uncached="<<misses<<"\n";
}

#endif
