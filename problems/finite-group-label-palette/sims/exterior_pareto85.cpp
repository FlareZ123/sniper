#include "exterior_pruning85.hpp"
#include <cassert>
#include <fstream>
#include <chrono>
#include <sstream>
#include <string>
#include <deque>
#include <memory>
#include <immintrin.h>
using namespace std;
using namespace ep85;
int pi=0,modk=2;
unique_ptr<Filter> filt;
int cap=16;
int encode(K a){return a.p+2*a.q+4*a.m+8*a.n+16*a.c+32*a.d+64*a.g+128*a.k+512*(a.f?0:a.a)+1024*a.b+2048*a.f;}
bool valid(int z){auto a=decode(z);return a.k<modk&&!(a.f&&a.a)&&(!a.d||(a.c&&a.g))&&!((a.p+a.q+pi*a.k)&1);}
bool serieslegal(K a,K b){return (a.q^b.p)==pi&&a.n+b.m<=1&&(a.g||b.g);}
bool parallellegal(K a,K b){return a.c==b.c&&a.d+b.d<=1&&a.m+b.m<=1&&a.n+b.n<=1;}
int skey(K a,K b,int l){int c=a.c*((b.k+1)&1);return encode({a.p,b.q,a.m,b.n,a.c^b.c,0,a.g&b.g,(a.k+b.k+1)%modk,a.a^b.a^c^(l==1),a.b^b.b^c^(l==2),a.f|b.f|(l==2)});}
int pkey(K a,K b){return encode({a.p^b.p,a.q^b.q,a.m|b.m,a.n|b.n,a.c,a.d|b.d,a.g|b.g,(a.k+b.k)%modk,a.a^b.a,a.b^b.b,a.f|b.f});}
U shifts[16][65536],trans[65536];
uint8_t rowprod[4][65536][16];
void init(){for(int a=0;a<16;a++)for(int i=1;i<65536;i++){int b=__builtin_ctz((unsigned)i);int z=4*((a/4+b/4)&3)+((a+b)&3);shifts[a][i]=shifts[a][i&(i-1)]|U(1u<<z);}for(int i=1;i<65536;i++){int b=__builtin_ctz((unsigned)i);trans[i]=trans[i&(i-1)]|U(1u<<(4*(b%4)+b/4));}for(int h=0;h<4;h++)for(int b=0;b<65536;b++)for(int x=1;x<16;x++){int y=__builtin_ctz(x),q=(h-y)&3;rowprod[h][b][x]=rowprod[h][b][x&(x-1)]|((b>>(4*q))&15);}}
U conv(U a,U b,int cx,int cy){if(!a||!b)return 0;if(__builtin_popcount(a)+__builtin_popcount(b)>16)return 65535;if(__builtin_popcount(a)>__builtin_popcount(b))swap(a,b);U y=0;while(a&&y!=65535){int z=__builtin_ctz(a);a&=a-1;int zz=4*((z/4+cx)&3)+((z+cy)&3);y|=shifts[zz][b];}return y;}
inline U mult(U a,U b,int sh){if(!a||!b)return 0;auto*r=rowprod[sh][b];return r[a&15]|(r[(a>>4)&15]<<4)|(r[(a>>8)&15]<<8)|(r[(a>>12)&15]<<12);}
array<Mask,3> ser(const Mask&a,const Mask&b,int carry){array<Mask,3> z{};for(int s=0;s<4;s++)for(int t=0;t<4;t++){int l=0,n=0,f=0;for(int u=0;u<4;u++){U x=a[4*s+u],y=b[4*u+t];if(!x||!y)continue;int sh=(u-carry)&3;if(l!=65535)l|=mult(x,y,sh);if(n!=65535)n|=mult(x,y,(sh+2)&3);if(f!=65535)f|=mult(x,y,(sh+1)&3)|mult(x,y,(sh+3)&3);if(l==65535&&n==65535&&f==65535)break;}z[0][4*s+t]=l;z[1][4*s+t]=n;z[2][4*s+t]=f;}return z;}
Mask par(const Mask&a,const Mask&b,int cx,int cy){Mask z{};for(int i=0;i<16;i++)z[i]=conv(a[i],b[i],cx,cy);return z;}
pair<int,Mask> rev(int key,const Mask&a){K k=decode(key);Mask b{};for(int s=0;s<4;s++)for(int t=0;t<4;t++)b[4*t+s]=trans[a[4*s+t]];k.a^=k.c*(k.k&1);k.b^=k.c*(k.k&1);swap(k.p,k.q);swap(k.m,k.n);return {encode(k),b};}
inline bool subset(const Mask&a,const Mask&b){auto aa=_mm256_loadu_si256((const __m256i*)a.data());auto bb=_mm256_loadu_si256((const __m256i*)b.data());return _mm256_testc_si256(bb,aa);}
struct Record{Mask z;int key,sort;bool live=true,conn=false;int id=-1,size=0;char op=0;int left=-1,right=-1,arg=0;};
vector<Record> records;
array<array<vector<int>,4096>,2> ids;
array<vector<int>,2> keys;
long long live[2]={},good=0,connskip=0,test=0,covered=0;
bool final_ok(int key,const Mask&z){auto a=decode(key);for(int l=0;l<3;l++)for(int r=0;r<3;r++)if(root_compatible(a,l,r,pi)&&!hit(z,root_req(l,r)))return false;return true;}
void print_record(ostream&o,int sort,int key,const Mask&z){o<<(sort?'P':'S')<<' '<<key;for(U x:z)o<<' '<<x;o<<'\n';}
void add(int sort,int key,const Mask&z,int size,char op,int left=-1,int right=-1,int arg=0){++test;if(size>cap)return;if(!valid(key))throw runtime_error("invalid key");if(filt->good(key,z)){++good;return;}auto&v=ids[sort][key];for(int i:v)if(records[i].size<=size&&subset(records[i].z,z)){++covered;return;}if(!final_ok(key,z)){cerr<<"FINAL FAILURE (lower response, investigate derivation)\n";print_record(cerr,sort,key,z);exit(2);}if(v.empty()&&find(keys[sort].begin(),keys[sort].end(),key)==keys[sort].end())keys[sort].push_back(key);size_t n=0;for(int i:v){if(size<=records[i].size&&subset(z,records[i].z)){records[i].live=false;--live[sort];}else v[n++]=i;}v.resize(n);int i=records.size();v.push_back(i);records.push_back({z,key,sort,true,sort==1&&filt->connected_good(key,z),i,size,op,left,right,arg});++live[sort];}
void do_series(const Record&a,const Record&b){if((a.sort==1&&a.conn)||(b.sort==1&&b.conn)){++connskip;return;}auto A=decode(a.key),B=decode(b.key);auto z=ser(a.z,b.z,A.q*B.p);for(int l=0;l<3;l++)add(0,skey(A,B,l),z[l],a.size+b.size+1,'S',a.id,b.id,l);}
void do_parallel(const Record&a,const Record&b){auto A=decode(a.key),B=decode(b.key);add(1,pkey(A,B),par(a.z,b.z,A.p*B.p,A.q*B.q),a.size+b.size,'P',a.id,b.id,0);}
void seeds(bool relay){for(auto x:direct()){auto b=x.base;int key=encode({b.p,b.q,x.m,x.m,x.c,x.g,x.g,0,x.sign,b.b,0});Mask z{};for(int s=0;s<4;s++)for(int t=0;t<4;t++)if(!x.g||s!=t)z[4*s+t]=b.rows[0];for(int sort=0;sort<2;sort++)add(sort,key,z,0,'E',-1,-1,x.g+2*x.m+4*x.c+8*x.sign);}if(!relay)return;
 for(int ell=1;ell<=3;ell++)for(int j=-1;j<=ell;j++)for(int sg=0;sg<(j<0?1:2);sg++)for(int delta=0;delta<(j<0?1:2);delta++)for(int nu=0;nu<(1<<ell);nu++){
  K a={1,1,j==0,j==ell,(ell+1-(j>=0)+delta)&1,0,j<0,(2*ell)%modk,sg,(1+pi*ell+sg)&1,0};Mask z{};
  for(int s=0;s<4;s++)for(int t=0;t<4;t++)for(int x=0;x<2;x++){
   bool ok=true;if(pi&&j<0&&(nu==0||nu==(1<<ell)-1)){int v=(1+2*x+2*(nu&1))&3;auto in=[&](int w){return w==v||w==((v+1)&3);};ok=!(in(s)&&in(t)&&((s!=t)==bool(ell&1)));}if(ok)z[4*s+t]|=1u<<(4*x+(x^sg));}
  for(int sort=0;sort<2;sort++)add(sort,encode(a),z,2*ell+(!pi&&j>=0?2*((j>0)+(j<ell)):0),'D',-1,-1,ell+4*(j+1)+32*sg+64*delta+128*nu);
 }}
void save(const string&name,int head){ofstream o(name);o<<"DONE pi="<<pi<<" S="<<live[0]<<" P="<<live[1]<<" head="<<head<<" tests="<<test<<'\n';for(auto&r:records)if(r.live)print_record(o,r.sort,r.key,r.z);}
int main(int argc,char**argv){pi=argc>1?atoi(argv[1]):0;modk=pi?4:2;bool relay=argc>2?atoi(argv[2]):1;long long limit=argc>3?atoll(argv[3]):0;cap=argc>4?atoi(argv[4]):16;filt=make_unique<Filter>(pi);init();seeds(relay);cerr<<"SEEDS S="<<live[0]<<" P="<<live[1]<<" good="<<good<<'\n';size_t head=0;auto start=chrono::steady_clock::now();while(head<records.size()){int i=head++;auto a=records[i];if(!a.live)continue;auto [k,z]=rev(a.key,a.z);add(a.sort,k,z,a.size,'R',a.id);auto A=decode(a.key);for(int sort=0;sort<2;sort++){
  auto keycopy=keys[sort];for(int kb:keycopy){auto B=decode(kb);bool para=(a.sort==0||sort==0)&&parallellegal(A,B);bool ab=sort==1&&serieslegal(A,B),ba=a.sort==1&&serieslegal(B,A);if(!para&&!ab&&!ba)continue;auto v=ids[sort][kb];for(int j:v){if(j>i||!records[j].live)continue;auto b=records[j];if(para)do_parallel(a,b);if(ab)do_series(a,b);if(ba&&(i!=j||!ab))do_series(b,a);}}
 }
 if(head%1000==0){auto sec=chrono::duration_cast<chrono::seconds>(chrono::steady_clock::now()-start).count();cerr<<"head="<<head<<" queue="<<records.size()<<" S="<<live[0]<<" P="<<live[1]<<" tests="<<test<<" good="<<good<<" connskip="<<connskip<<" sec="<<sec<<'\n';save("pareto-ext85-"+to_string(pi)+".txt",head);}if(limit&&test>=limit){save("pareto-ext85-"+to_string(pi)+".txt",head);return 3;}}
 save("pareto-ext85-"+to_string(pi)+".txt",head);ofstream w("pareto-witness85-"+to_string(pi)+".txt");int maxs[2]={},maxk[4096]={};w<<"WITNESS pi="<<pi<<" records="<<records.size()<<"\n";for(auto&r:records){w<<r.id<<' '<<(r.sort?'P':'S')<<' '<<r.key<<' '<<r.size<<' '<<r.live<<' '<<r.op<<' '<<r.left<<' '<<r.right<<' '<<r.arg;for(U x:r.z)w<<' '<<x;w<<'\n';if(r.live){maxs[r.sort]=max(maxs[r.sort],r.size);maxk[r.key]=max(maxk[r.key],r.size);}}cerr<<"MAX_WITNESS S="<<maxs[0]<<" P="<<maxs[1]<<'\n';cout<<"FIXED pi="<<pi<<" S="<<live[0]<<" P="<<live[1]<<" records="<<records.size()<<" tests="<<test<<" good="<<good<<" connskip="<<connskip<<" covered="<<covered<<'\n';}
