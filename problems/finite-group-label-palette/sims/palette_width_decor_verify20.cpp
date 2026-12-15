// Independent certificate checker: actual primitive bits and singleton-tuple maps.
// The two-boundary base operations follow the A121 independent verifier.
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
int pi,mode;
Meta readmeta(int k){return {k&1,k>>1&1,k>>2&1,k>>3&1,k>>4&1,k>>5&1,k>>6&1,k>>7&3,k>>9&1,k>>10&1,k>>11&1};}
RM readroot(int k){return {k&1,k>>1&1,k>>2&3,k>>4&1,k>>5&1,k>>6&1};}
int encode(Meta x){return x.p+2*x.q+4*x.m+8*x.n+16*x.c+32*x.d+64*x.g+128*(x.k%(pi?4:2))+512*(x.f?0:x.a)+1024*x.b+2048*x.f;}
int encode(RM x){return x.p+2*x.m+4*(x.k%(pi?4:2))+16*(x.f?0:x.a)+32*x.b+64*x.f;}
struct Frag {Meta k;Bits r;};
array<vector<Bits>,4096> tab;
array<vector<unsigned>,128> roots;
uint64_t tests=0, rootjoins=0, attaches=0;
// Static subset-search trees. Every shortcut is an exact subset test.
struct Node {Bits all,any;int left=-1,right=-1,lo=0,hi=0,bit=-1;};
vector<Node> nodes;array<int,4096> top;
int build(int k,int lo,int hi){assert(lo<hi);Node n;n.lo=lo;n.hi=hi;n.all=tab[k][lo];n.any=n.all;int freq[256]={};
 for(int i=lo;i<hi;i++){auto& r=tab[k][i];for(int w=0;w<4;w++){n.all.w[w]&=r.w[w];n.any.w[w]|=r.w[w];for(uint64_t a=r.w[w];a;a&=a-1)freq[64*w+__builtin_ctzll(a)]++;}}
 int at=nodes.size();nodes.push_back(n);if(hi-lo<=8)return at;int best=0,balance=0;for(int j=0;j<256;j++){int b=min(freq[j],hi-lo-freq[j]);if(b>balance){best=j;balance=b;}}
 if(!balance)return at;auto& v=tab[k];auto mid=partition(v.begin()+lo,v.begin()+hi,[&](const Bits&r){return !r.has(best);})-v.begin();assert(mid>lo&&mid<hi);
 int l=build(k,lo,mid),r=build(k,mid,hi);nodes[at].left=l;nodes[at].right=r;nodes[at].bit=best;return at;}
bool covered(int k,int at,const Bits& r){if(at<0)return false;const Node& n=nodes[at];if(!contained(n.all,r))return false;if(contained(n.any,r)||contained(tab[k][n.lo],r))return true;if(n.left<0){for(int i=n.lo+1;i<n.hi;i++)if(contained(tab[k][i],r))return true;return false;}
 if(covered(k,n.left,r))return true;return r.has(n.bit)&&covered(k,n.right,r);}
// Exact-result memo, no hash-only acceptance.
struct Memo {int k=-1;Bits r;};vector<Memo> memo(1<<20);
uint64_t hashword(uint64_t a){a^=a>>30;a*=0xbf58476d1ce4e5b9ULL;a^=a>>27;a*=0x94d049bb133111ebULL;return a^(a>>31);}
bool covered(int k,const Bits&r){uint64_t h=k+0x9e3779b97f4a7c15ULL;for(auto x:r.w)h=hashword(h^x);auto& z=memo[h&(memo.size()-1)];if(z.k==k&&z.r.w==r.w)return true;if(!covered(k,top[k],r))return false;z={k,r};return true;}
void cover(Meta k,const Bits&r){++tests;if(covered(encode(k),r))return;cerr<<"Uncovered T "<<encode(k)<<" pop "<<r.size()<<"\n";exit(2);}
void cover(RM k,unsigned r){++tests;for(auto x:roots[encode(k)])if((x&~r)==0)return;cerr<<"Uncovered R "<<encode(k)<<" mask "<<r<<"\n";exit(2);}
bool allowed(int loop,int diff){diff=(diff+8)%4;return loop==0?diff==0:loop==1?diff==2:diff%2==1;}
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
struct EdgeType {int c,g,s;};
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
struct Transform {vector<Bits> lut;Transform():lut(32*256){} void build(const array<Bits,256>&basis){for(int j=0;j<32;j++)for(int a=1;a<256;a++){auto v=lut[j*256+(a&(a-1))];v.join(basis[8*j+__builtin_ctz(a)]);lut[j*256+a]=v;}} Bits apply(const Bits&x)const{Bits y;for(int w=0;w<4;w++){auto a=x.w[w];for(int j=0;j<8;j++){if(a&255)y.join(lut[(w*8+j)*256+(a&255)]);a>>=8;}}return y;}};
Transform parmap(const Frag&f,int carry0,int carry1){array<Bits,256> basis;for(int j=0;j<256;j++){auto [u,v,a,b]=tuple4(j);for(int k=0;k<16;k++)if(f.r.has(16*(4*u+v)+k))basis[j].add(id(u,v,(a+k/4+carry0)%4,(b+k%4+carry1)%4));}Transform t;t.build(basis);return t;}
Transform sermap(const Frag&f,int carry,int loop){array<Bits,256> basis;for(int j=0;j<256;j++){auto [u,v,a,b]=tuple4(j);for(int k=0;k<256;k++)if(f.r.has(k)){auto [m,t,x,y]=tuple4(k);if(m==v&&allowed(loop,v-b-x-carry))basis[j].add(id(u,t,a,y));}}Transform t;t.build(basis);return t;}
// New one-boundary join and attachment operations, independent tuple maps.
unsigned root_join(RM a,unsigned r,RM b,unsigned s){unsigned out=0;for(int u=0;u<4;u++)for(int i=0;i<4;i++)if(r>>(4*u+i)&1)for(int j=0;j<4;j++)if(s>>(4*u+j)&1)out|=1u<<(4*u+((i+j+a.p*b.p)%4));return out;}
uint16_t alut[2][2][16][65536];
void attach_init(){for(int side=0;side<2;side++)for(int c=0;c<2;c++)for(int s=0;s<16;s++){uint16_t basis[16]={};for(int i=0;i<16;i++)for(int j=0;j<4;j++)if(s>>j&1){int x=i/4,y=i%4;if(side)y=(y+j+c)%4;else x=(x+j+c)%4;basis[i]|=1u<<(4*x+y);}for(int i=1;i<65536;i++)alut[side][c][s][i]=alut[side][c][s][i&(i-1)]|basis[__builtin_ctz(i)];}}
Bits attach_mask(Meta a,const Bits&r,RM b,unsigned s,int side){Bits out;int c=b.p*(side?a.q:a.p);for(int t=0;t<16;t++){unsigned row=(r.w[t/4]>>(16*(t%4)))&65535,rr=(s>>(4*(side?t%4:t/4)))&15;out.w[t/4]|=uint64_t(alut[side][c][rr][row])<<(16*(t%4));}return out;}
Frag attach_frag(Frag a,RM b,unsigned s,int side){assert((side?a.k.n:a.k.m)+b.m<=1);auto x=a.k;int flip=side*x.c*(b.k%2);Meta k{x.p^(side?0:b.p),x.q^(side?b.p:0),x.m+(side?0:b.m),x.n+(side?b.m:0),x.c,x.d,x.g,x.k+b.k,x.a^b.a^flip,x.b^b.b^flip,x.f||b.f};return {readmeta(encode(k)),attach_mask(x,a.r,b,s,side)};}
Frag series_frag(Frag A,Frag B,int l){auto a=A.k,b=B.k;assert((a.q^b.p)==pi&&a.n+b.m<=1&&(a.g||b.g));int flip=a.c*(b.k%2);Meta x{a.p,b.q,a.m,b.n,a.c^b.c,0,a.g&&b.g,a.k+b.k+1,a.a^b.a^flip^a.c^(l==1),a.b^b.b^flip^a.c^(l==2),a.f||b.f||(l==2)};Bits out;for(int j=0;j<256;j++)if(A.r.has(j)){auto [u,v,p,q]=tuple4(j);for(int k=0;k<256;k++)if(B.r.has(k)){auto [m,t,x,y]=tuple4(k);if(m==v&&allowed(l,v-q-x-(a.q&b.p)))out.add(id(u,t,p,y));}}return {readmeta(encode(x)),out};}
void addminimal(vector<Bits>&v,Bits r){for(auto x:v)if(contained(x,r))return;v.erase(remove_if(v.begin(),v.end(),[&](const Bits&x){return contained(r,x);}),v.end());v.push_back(r);}
bool hascover(const vector<Bits>&v,const Bits&r){for(auto x:v)if(contained(x,r))return true;return false;}
// Check the decorated primitive reduction independently from physical primitive
// bits, root lower bounds, and literal singleton tuple joins. A boundary-
// decorated primitive can be glued by ordinary parallel followed by root
// attachments, whereas every extra mask is checked as an additional primitive.
void check_decor(const vector<Frag>&es,const vector<Frag>&base,const vector<Frag>&extra){array<vector<Bits>,4096>D,X;vector<pair<RM,unsigned>>R;for(int k=0;k<128;k++)for(auto s:roots[k])R.push_back({readroot(k),s});for(auto p:extra)addminimal(X[encode(p.k)],p.r);
 uint64_t nb=0,good=0,ex=0;for(auto a:base)for(auto [l,s]:R){if(a.k.m+l.m>1)continue;auto A=attach_frag(a,l,s,0);for(auto [r,t]:R){if(A.k.n+r.m>1)continue;auto B=attach_frag(A,r,t,1);addminimal(D[encode(B.k)],B.r);++nb;}}
 for(auto a:es)for(auto b:es)for(auto [r,t]:R){if(a.k.n+r.m+b.k.m>1||(a.k.q^r.p^b.k.p)!=pi||(!a.k.g&&!b.k.g))continue;auto A=attach_frag(a,r,t,1);for(int l=0;l<3;l++){auto P=series_frag(A,b,l);int k=encode(P.k);if(hascover(D[k],P.r))++good;else if(hascover(X[k],P.r))++ex;else{cerr<<"Uncovered decorated middle key="<<k<<" pop="<<P.r.size()<<"\n";exit(4);}}}
 cout<<"DECORATED boundary masks checked="<<nb<<" middle via boundary="<<good<<" middle via extra="<<ex<<" extras="<<extra.size()<<"\n";
}
void attach_check(Meta a,const Bits&r,RM b,unsigned s,int side){if((side?a.n:a.m)+b.m>1)return;int flip=side*a.c*(b.k%2);Meta x{a.p^(side?0:b.p),a.q^(side?b.p:0),a.m+(side?0:b.m),a.n+(side?b.m:0),a.c,a.d,a.g,a.k+b.k,a.a^b.a^flip,a.b^b.b^flip,a.f||b.f};++attaches;cover(x,attach_mask(a,r,b,s,side));}
int main(int argc,char**argv){assert(argc==4||argc==5);pi=atoi(argv[1]);mode=atoi(argv[3]);assert(pi==0||pi==1);ifstream in(argv[2]);assert(in);char type;int k;long long nt=0,nr=0;
 while(in>>type>>k){if(type=='T'){assert(k>=0&&k<4096&&encode(readmeta(k))==k);Bits r;for(int i=0;i<16;i++){unsigned row;in>>row;assert(row<65536);r.w[i/4]|=uint64_t(row)<<(16*(i%4));}tab[k].push_back(r);nt++;}else{assert(type=='R'&&k>=0&&k<128&&encode(readroot(k))==k);unsigned r;in>>r;assert(r<65536);roots[k].push_back(r);nr++;}}
 assert(in.eof()&&nt&&nr);top.fill(-1);for(int k=0;k<4096;k++)if(!tab[k].empty())top[k]=build(k,0,tab[k].size());cerr<<"INDEX "<<nodes.size()<<" nodes\n";
 vector<EdgeType> et;for(int c=0;c<2;c++)for(int g=0;g<=c;g++)for(int s=-1;s<2;s++)et.push_back({c,g,s});
 vector<Frag> es,ps;for(auto t:et){es.push_back(edge(t));ps.push_back(es.back());}
 for(auto a:et)for(auto b:et){int m=(a.s>=0)+(b.s>=0),d=a.g+b.g+m;if(d%2!=pi||m>1||(!a.g&&!b.g))continue;for(int l=0;l<3;l++)ps.push_back(path(a,b,l));}
 vector<Frag> extra;if(argc==5){assert(mode==4);ifstream x(argv[4]);assert(x);char ty;int kk;while(x>>ty>>kk){assert(ty=='T'&&kk>=0&&kk<4096&&encode(readmeta(kk))==kk);Bits rr;for(int i=0;i<16;i++){unsigned row;x>>row;assert(row<65536);rr.w[i/4]|=uint64_t(row)<<(16*(i%4));}extra.push_back({readmeta(kk),rr});}assert(x.eof());attach_init();check_decor(es,ps,extra);ps.insert(ps.end(),extra.begin(),extra.end());}
 for(auto p:ps)cover(p.k,p.r);cover(RM{0,0,0,0,0,0},0x1111);
 vector<array<Transform,4>> P;for(auto p:ps)P.push_back({parmap(p,0,0),parmap(p,0,1),parmap(p,1,0),parmap(p,1,1)});
 vector<array<Transform,6>> S;for(auto e:es)S.push_back({sermap(e,0,0),sermap(e,0,1),sermap(e,0,2),sermap(e,1,0),sermap(e,1,1),sermap(e,1,2)});
 if(argc==4)attach_init();
 cerr<<"CHECK pi="<<pi<<" T="<<nt<<" R="<<nr<<" primitives="<<ps.size()<<" edge types="<<es.size()<<" mode="<<mode<<"\n";
 for(int k=0;k<4096;k++){if(k%128==0)cerr<<"key "<<k<<" tests "<<tests<<" attachments "<<attaches<<"\n";auto a=readmeta(k);for(auto& r:tab[k]){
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
  if(mode>=2)for(int j=0;j<128;j++){auto b=readroot(j);for(auto s:roots[j]){attach_check(a,r,b,s,0);attach_check(a,r,b,s,1);}}
 }}
 for(int k=0;k<128;k++){auto b=readroot(k);for(auto rr:roots[k]){finalcheck(b,rr);for(auto e:es){attach_check(e.k,e.r,b,rr,0);attach_check(e.k,e.r,b,rr,1);}
 if(mode>=1)for(int j=0;j<128;j++){auto a=readroot(j);if(a.m+b.m>1)continue;for(auto s:roots[j]){++rootjoins;cover(RM{a.p^b.p,a.m+b.m,a.k+b.k,a.a^b.a,a.b^b.b,a.f||b.f},root_join(a,s,b,rr));}}}}
 cout<<"VERIFIED pi="<<pi<<" mode="<<mode<<" T="<<nt<<" R="<<nr<<" coverage checks="<<tests<<" rootjoins="<<rootjoins<<" attaches="<<attaches<<" all compatible final closures nonempty\n";
}
