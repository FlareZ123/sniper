// Independent inductive-invariant checker for normalized C8 width-two fragments.
// Does not use search, provenance, antichain insertion, or its mask formulas.
#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <vector>
using namespace std;
struct Bits {array<uint64_t,4> w{}; void add(int j){w[j/64]|=1ull<<(j%64);} bool has(int j)const{return w[j/64]>>(j%64)&1;} void join(const Bits& b){for(int i=0;i<4;i++)w[i]|=b.w[i];} int size()const{int r=0;for(auto u:w)r+=__builtin_popcountll(u);return r;}};
bool contained(const Bits&a,const Bits&b){return !(a.w[0]&~b.w[0])&&!(a.w[1]&~b.w[1])&&!(a.w[2]&~b.w[2])&&!(a.w[3]&~b.w[3]);}
int id(int s,int t,int a,int b){return 64*s+16*t+4*a+b;}
array<int,4> tuple4(int j){return {j/64,j/16%4,j/4%4,j%4};}
struct Meta {int p,q,m,n,c,d,g,k,a,b,f;};
struct RM {int p,m,k,a,b,f;};
int pi;
Meta readmeta(int k){return {k&1,k>>1&1,k>>2&1,k>>3&1,k>>4&1,k>>5&1,k>>6&1,k>>7&3,k>>9&1,k>>10&1,k>>11&1};}
RM readroot(int k){return {k&1,k>>1&1,k>>2&3,k>>4&1,k>>5&1,k>>6&1};}
int encode(Meta x){return x.p+2*x.q+4*x.m+8*x.n+16*x.c+32*x.d+64*x.g+128*(x.k%(pi?4:2))+512*(x.f?0:x.a)+1024*x.b+2048*x.f;}
int encode(RM x){return x.p+2*x.m+4*(x.k%(pi?4:2))+16*(x.f?0:x.a)+32*x.b+64*x.f;}
struct Frag {Meta k;Bits r;};
array<vector<Bits>,4096> tab;
array<vector<unsigned>,128> roots;
uint64_t tests=0;
void cover(Meta k,const Bits&r){++tests;for(auto& x:tab[encode(k)])if(contained(x,r))return;cerr<<"Uncovered T "<<encode(k)<<" pop "<<r.size()<<"\n";exit(2);}
void cover(RM k,unsigned r){++tests;for(auto x:roots[encode(k)])if((x&~r)==0)return;cerr<<"Uncovered R "<<encode(k)<<" mask "<<r<<"\n";exit(2);}
bool allowed(int loop,int diff){diff=(diff+8)%4;return loop==0?diff==0:loop==1?diff==2:diff%2==1;}
// Check final closure directly by scanning individual tuples.
void finalcheck(Meta x,const Bits&r){if(!x.g||x.p!=pi||x.q!=pi||x.k%2)return;
 for(int l=0;l<3;l++)for(int h=0;h<3;h++){
  int F=x.f||(l==2)||(h==2), A=x.a^x.c^(l==1)^(h==1), B=x.b^x.c^(l==2)^(h==2);
  if((B^(pi*((x.k+2)%4/2)))!=1||(!F&&A))continue;
  bool found=false;for(int j=0;j<256;j++)if(r.has(j)){auto [s,t,u,v]=tuple4(j);if(allowed(l,s-u)&&allowed(h,t-v))found=true;}
  if(!found){cerr<<"Bad T final "<<encode(x)<<" "<<l<<" "<<h<<"\n";exit(3);}
 }}
void finalcheck(RM x,unsigned r){if(x.p!=pi||x.k%2!=1)return;for(int l=0;l<3;l++){
 int F=x.f||(l==2),A=x.a^(l==1),B=x.b^(l==2);
 if((B^(pi*((x.k+1)%4/2)))!=1||(!F&&A))continue;
 bool found=false;for(int j=0;j<16;j++)if(r>>j&1)if(allowed(l,j/4-j%4))found=true;
 if(!found){cerr<<"Bad R final "<<encode(x)<<" "<<l<<"\n";exit(3);}
}}
// Primitive fragments are independently enumerated from actual edge bits.
struct EdgeType {int c,g,s;}; // s=-1 absent, 0/1 passive sign
struct Inc {int u,v,s;bool g;};
vector<Inc> arcs(EdgeType t,int u,int v){vector<Inc> r;if(t.g)r.push_back({u,v,0,true});if(t.s>=0)r.push_back({u,v,t.s,false});return r;}
Frag edge(EdgeType t){auto e=arcs(t,0,1);int p=e.size()%2,m=t.s>=0,S=max(t.s,0);Meta k{p,p,m,m,t.c,t.g,t.g,0,S,p^S,0};Bits r;
 for(int j=0;j<(1<<(int)e.size());j++){int W[2]={};for(size_t z=0;z<e.size();z++){int b=j>>z&1;W[0]+=1+2*b;W[1]+=1+2*(b^e[z].s);}for(int a=0;a<4;a++)for(int b=0;b<4;b++)if(!t.g||a!=b)r.add(id(a,b,(W[0]-p)/2%4,(W[1]-p)/2%4));}
 return {k,r};}
Frag path(EdgeType a,EdgeType b,int l){auto e=arcs(a,0,1);auto e2=arcs(b,1,2);e.insert(e.end(),e2.begin(),e2.end());int deg[3]={},match[3]={},S=0;for(auto x:e){deg[x.u]++;deg[x.v]++;if(!x.g){match[x.u]++;match[x.v]++;S^=x.s;}}
 assert(deg[1]%2==pi&&match[1]<=1&&(a.g||b.g));
 Meta k{deg[0]%2,deg[2]%2,match[0],match[2],a.c^b.c,0,a.g&&b.g,1,S^a.c^(l==1),int(e.size()%2)^S^a.c^(l==2),l==2};Bits r;
 for(int mask=0;mask<(1<<(int)e.size());mask++){int W[3]={};for(size_t i=0;i<e.size();i++){auto x=e[i];int z=mask>>i&1;W[x.u]+=1+2*z;W[x.v]+=1+2*(z^x.s);}
  for(int L=0;L<4;L++)if(allowed(l,L)){int mid=((W[1]-pi)/2+L)%4;for(int u=0;u<4;u++)for(int v=0;v<4;v++)if((!a.g||u!=mid)&&(!b.g||v!=mid))r.add(id(u,v,(W[0]-k.p)/2%4,(W[2]-k.q)/2%4));}}
 return {k,r};}
// A Boolean-linear map specified by its image on EACH singleton tuple, then
// applied using a byte lookup. This is intentionally not the search's algebra.
struct Transform {vector<Bits> lut;Transform():lut(32*256){} void build(const array<Bits,256>&basis){for(int j=0;j<32;j++)for(int a=1;a<256;a++){auto v=lut[j*256+(a&(a-1))];v.join(basis[8*j+__builtin_ctz(a)]);lut[j*256+a]=v;}} Bits apply(const Bits&x)const{Bits y;for(int w=0;w<4;w++){auto a=x.w[w];for(int j=0;j<8;j++){if(a&255)y.join(lut[(w*8+j)*256+(a&255)]);a>>=8;}}return y;}};
Transform parmap(const Frag&f,int carry0,int carry1){array<Bits,256> basis;for(int j=0;j<256;j++){auto [u,v,a,b]=tuple4(j);for(int k=0;k<16;k++)if(f.r.has(16*(4*u+v)+k))basis[j].add(id(u,v,(a+k/4+carry0)%4,(b+k%4+carry1)%4));}Transform t;t.build(basis);return t;}
Transform sermap(const Frag&f,int carry,int loop){array<Bits,256> basis;for(int j=0;j<256;j++){auto [u,v,a,b]=tuple4(j);for(int k=0;k<256;k++)if(f.r.has(k)){auto [m,t,x,y]=tuple4(k);if(m==v&&allowed(loop,v-b-x-carry))basis[j].add(id(u,t,a,y));}}Transform t;t.build(basis);return t;}
int main(int argc,char**argv){assert(argc==3);pi=atoi(argv[1]);assert(pi==0||pi==1);ifstream in(argv[2]);assert(in);char type;int k;long long nt=0,nr=0;
 while(in>>type>>k){if(type=='T'){assert(k>=0&&k<4096&&encode(readmeta(k))==k);Bits r;for(int i=0;i<16;i++){unsigned row;in>>row;assert(row<65536);r.w[i/4]|=uint64_t(row)<<(16*(i%4));}tab[k].push_back(r);nt++;}else{assert(type=='R'&&k>=0&&k<128&&encode(readroot(k))==k);unsigned r;in>>r;assert(r<65536);roots[k].push_back(r);nr++;}}
 assert(in.eof()&&nt&&nr);for(auto& v:tab)sort(v.begin(),v.end(),[](auto&a,auto&b){return a.size()<b.size();});
 vector<EdgeType> et;for(int c=0;c<2;c++)for(int g=0;g<=c;g++)for(int s=-1;s<2;s++)et.push_back({c,g,s});
 vector<Frag> es,ps;for(auto t:et){es.push_back(edge(t));ps.push_back(es.back());}
 for(auto a:et)for(auto b:et){int m=(a.s>=0)+(b.s>=0),d=a.g+b.g+m;if(d%2!=pi||m>1||(!a.g&&!b.g))continue;for(int l=0;l<3;l++)ps.push_back(path(a,b,l));}
 for(auto p:ps)cover(p.k,p.r);cover(RM{0,0,0,0,0,0},0x1111);
 vector<array<Transform,4>> P;for(auto p:ps)P.push_back({parmap(p,0,0),parmap(p,0,1),parmap(p,1,0),parmap(p,1,1)});
 vector<array<Transform,6>> S;for(auto e:es)S.push_back({sermap(e,0,0),sermap(e,0,1),sermap(e,0,2),sermap(e,1,0),sermap(e,1,1),sermap(e,1,2)});
 cerr<<"CHECK pi="<<pi<<" T="<<nt<<" R="<<nr<<" primitives="<<ps.size()<<" edge types="<<es.size()<<"\n";
 for(int k=0;k<4096;k++){if(k%128==0)cerr<<"key "<<k<<" tests "<<tests<<"\n";auto a=readmeta(k);for(auto& r:tab[k]){
  finalcheck(a,r);
  Bits rev;for(int j=0;j<256;j++)if(r.has(j)){auto[u,v,x,y]=tuple4(j);rev.add(id(v,u,y,x));}
  int flip=a.c*(a.k%2);cover(Meta{a.q,a.p,a.n,a.m,a.c,a.d,a.g,a.k,a.a^flip,a.b^flip,a.f},rev);
  if(a.g&&a.q==pi)for(int l=0;l<3;l++){unsigned out=0;for(int j=0;j<256;j++)if(r.has(j)){auto[u,v,x,y]=tuple4(j);if(allowed(l,v-y))out|=1u<<(4*u+x);}cover(RM{a.p,a.m,a.k+1,a.a^a.c^(l==1),a.b^a.c^(l==2),a.f||(l==2)},out);}
  for(size_t j=0;j<ps.size();j++){auto b=ps[j].k;if(a.c!=b.c||a.m+b.m>1||a.n+b.n>1||a.d+b.d>1)continue;
   Meta x{a.p^b.p,a.q^b.q,a.m+b.m,a.n+b.n,a.c,a.d||b.d,a.g||b.g,a.k+b.k,a.a^b.a,a.b^b.b,a.f||b.f};
   cover(x,P[j][2*(a.p&b.p)+(a.q&b.q)].apply(r));}
  for(size_t j=0;j<es.size();j++){auto b=es[j].k;if((a.q^b.p)!=pi||a.n+b.m>1||(!a.g&&!b.g))continue;for(int l=0;l<3;l++){
   int flip=a.c*(b.k%2);Meta x{a.p,b.q,a.m,b.n,a.c^b.c,0,a.g&&b.g,a.k+b.k+1,a.a^b.a^flip^a.c^(l==1),a.b^b.b^flip^a.c^(l==2),a.f||b.f||(l==2)};
   cover(x,S[j][3*(a.q&b.p)+l].apply(r));}}
 }}
 for(int k=0;k<128;k++){auto b=readroot(k);for(auto rr:roots[k]){finalcheck(b,rr);for(auto e:es){auto a=e.k;if(a.m+b.m>1)continue;Bits out;for(int j=0;j<256;j++)if(e.r.has(j)){auto[u,v,x,y]=tuple4(j);for(int z=0;z<4;z++)if(rr>>(4*u+z)&1)out.add(id(u,v,(x+z+(a.p&b.p))%4,y));}
 cover(Meta{a.p^b.p,a.q,a.m+b.m,a.n,a.c,a.d,a.g,a.k+b.k,a.a^b.a,a.b^b.b,a.f||b.f},out);}}}
 cout<<"VERIFIED pi="<<pi<<" T="<<nt<<" R="<<nr<<" coverage checks="<<tests<<" all compatible final closures nonempty\n";
}
