#define WIDTH_HITTING_LIB
#include "palette_width_parallel_close20.cpp"
#undef WIDTH_HITTING_LIB
#include <memory>
// Parallel fragments at u,v, add a new root z via physical primitive
// pairs u-z and z-v, and close u,v with their actual private-loop types.
// Need[t][r] is the set of summed fragment residues (before parallel carry)
// that can produce root tuple r at boundary-target pair t.
using Need=array<array<uint16_t,16>,16>;
array<unique_ptr<uint16_t[]>,65536> corr;
int corr_count=0;
const uint16_t* correlation(uint16_t m){if(corr[m])return corr[m].get();auto f=make_unique<uint16_t[]>(65536);uint16_t base[16]={};for(int a=0;a<16;a++)for(int x=0;x<16;x++)if(m>>x&1)base[a]|=1u<<(4*((x/4-a/4+4)%4)+(x%4-a%4+4)%4);for(int a=1;a<65536;a++)f[a]=f[a&(a-1)]|base[__builtin_ctz(a)];corr_count++;corr[m]=move(f);return corr[m].get();}
Need mkneed(Meta a,Meta b,EdgeType e,EdgeType f,int lu,int lv){auto ed=arcs(e,0,1),ed2=arcs(f,1,2);ed.insert(ed.end(),ed2.begin(),ed2.end());int deg[3]={};for(auto x:ed){deg[x.u]++;deg[x.v]++;}int pu=deg[0]%2,pv=deg[2]%2,pz=deg[1]%2;Need need{};int cu=a.p*b.p+(a.p^b.p)*pu,cv=a.q*b.q+(a.q^b.q)*pv;
 for(int mask=0;mask<(1<<(int)ed.size());mask++){int W[3]={};for(size_t i=0;i<ed.size();i++){auto x=ed[i];int z=mask>>i&1;W[x.u]+=1+2*z;W[x.v]+=1+2*(z^x.s);}int qu=(W[0]-pu)/2,qv=(W[2]-pv)/2,qz=(W[1]-pz)/2%4;
  for(int u=0;u<4;u++)for(int v=0;v<4;v++)for(int z=0;z<4;z++){if((e.g&&u==z)||(f.g&&v==z))continue;for(int x=0;x<4;x++)if(allowed(lu,x))for(int y=0;y<4;y++)if(allowed(lv,y))need[4*u+v][4*z+qz]|=1u<<(4*((u-qu-cu-x+16)%4)+(v-qv-cv-y+16)%4);}}
 return need;}
bool checkmiddle(int ka,int kb,int out,const Need&need){if(tab[ka].size()>tab[kb].size())swap(ka,kb);if(hits[out].empty()){cerr<<"Missing root key "<<out<<"\n";return false;}
 // Coalesce identical missing-target tests, then precompute exact row
 // correlations. A hit set forbids every B tuple that could realize it.
 vector<array<const uint16_t*,16>> look;vector<array<uint16_t,16>> uniq;
 for(auto z:hits[out]){array<uint16_t,16> all{};for(int t=0;t<16;t++)for(int r=0;r<16;r++)if(z>>r&1)all[t]|=need[t][r];if(find(uniq.begin(),uniq.end(),all)!=uniq.end())continue;uniq.push_back(all);array<const uint16_t*,16> L;for(int t=0;t<16;t++)L[t]=correlation(all[t]);look.push_back(L);}
 for(auto&A:tab[ka]){source_masks++;uint16_t rows[16];for(int t=0;t<16;t++)rows[t]=row(A,t);for(auto& L:look){Bits allow;for(int u=0;u<4;u++){uint64_t w=0;for(int v=0;v<4;v++)w|=uint64_t(L[4*u+v][rows[4*u+v]])<<(16*v);allow.w[u]=~w;}if(exists_subset(kb,allow)){int j=witness(kb,allow);assert(j>=0);cerr<<"UNCOVERED middle-close keys="<<ka<<","<<kb<<" root="<<out<<"\n";dump(ka,A);dump(kb,tab[kb][j]);return false;}}}
 pairs+=uint64_t(tab[ka].size())*tab[kb].size();keypairs++;return true;}
int main(int argc,char**argv){assert(argc>=3);pi=atoi(argv[1]);ifstream in(argv[2]);assert(in);char type;int k;long long nt=0,nr=0;
 while(in>>type>>k){if(type=='T'){assert(k>=0&&k<4096&&encode(readmeta(k))==k);Bits r;for(int i=0;i<16;i++){unsigned x;in>>x;assert(x<65536);r.w[i/4]|=uint64_t(x)<<(16*(i%4));}auto a=readmeta(k);for(int j=0;j<256;j++)assert(r.has(j)==r.has(tref(j,a)));tab[k].push_back(r);nt++;}else{assert(type=='R'&&k>=0&&k<128&&encode(readroot(k))==k);unsigned r;in>>r;assert(r<65536);for(int j=0;j<16;j++)assert(((r>>j)&1)==((r>>refl(j,readroot(k).p))&1));roots[k].push_back(r);nr++;}}
 assert(in.eof()&&nt&&nr);top.fill(-1);for(int k=0;k<4096;k++)if(!tab[k].empty())top[k]=build(k,0,tab[k].size());makehits();cerr<<"MIDDLE CHECK pi="<<pi<<" T="<<nt<<" nodes="<<nodes.size()<<"\n";int first=argc>3?atoi(argv[3]):0,last=argc>4?atoi(argv[4]):4096;
 vector<EdgeType> et;for(int c=0;c<2;c++)for(int g=0;g<=c;g++)for(int s=-1;s<2;s++)et.push_back({c,g,s});
 for(int ka=first;ka<last;ka++)if(top[ka]>=0){auto a=readmeta(ka);for(int kb=ka;kb<4096;kb++)if(top[kb]>=0){auto b=readmeta(kb);if(a.c!=b.c||a.m+b.m>1||a.n+b.n>1||a.d+b.d>1)continue;Meta x{a.p^b.p,a.q^b.q,a.m+b.m,a.n+b.n,a.c,a.d||b.d,a.g||b.g,a.k+b.k,a.a^b.a,a.b^b.b,a.f||b.f};
 for(auto e:et)for(auto f:et){int me=e.s>=0,mf=f.s>=0,pu=e.g^me,pv=f.g^mf;if((e.c^f.c)!=x.c||x.m+me>1||x.n+mf>1||me+mf>1||(x.p^pu)!=pi||(x.q^pv)!=pi||(!e.g&&!f.g)||(!x.g&&!(e.g&&f.g)))continue;int S=max(e.s,0)^max(f.s,0),shift=e.c*(x.k%2);
 for(int lu=0;lu<3;lu++)for(int lv=0;lv<3;lv++){RM y{pu^pv,me+mf,x.k+2,x.a^S^x.c^(lu==1)^(lv==1)^shift,x.b^pu^pv^S^x.c^(lu==2)^(lv==2)^shift,x.f||(lu==2)||(lv==2)};int out=encode(y);if(!checkmiddle(ka,kb,out,mkneed(a,b,e,f,lu,lv))){cerr<<"edgetypes "<<e.c<<","<<e.g<<","<<e.s<<" "<<f.c<<","<<f.g<<","<<f.s<<" loops "<<lu<<","<<lv<<"\n";return 2;}}}}
 if(ka%16<4)cerr<<"key "<<ka<<" keypairs "<<keypairs<<" pairs "<<pairs<<" source "<<source_masks<<" queries "<<queries<<" uncached "<<misses<<" LUTs "<<corr_count<<"\n";}
 cout<<"VERIFIED parallel-middle hitting pi="<<pi<<" keypairs="<<keypairs<<" pairs="<<pairs<<" source="<<source_masks<<" queries="<<queries<<" uncached="<<misses<<" LUTs="<<corr_count<<"\n";
}
