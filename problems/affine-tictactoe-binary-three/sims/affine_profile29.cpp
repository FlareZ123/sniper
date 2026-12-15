// Independent full-potential exploration, all maximum-score ties.
#include <algorithm>
#include <array>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <set>
#include <unordered_set>
#include <vector>
using U=uint32_t;using K=uint64_t;
int pc(U u){return __builtin_popcount(u);}int lo(U u){return __builtin_ctz(u);}U bit(int x){return U(1)<<x;}
K key(U a,U b){return K(a)|(K(b)<<32);}
std::vector<U> flats;
void init(){std::set<U>s;for(int u=1;u<32;u++)for(int v=u+1;v<32;v++){U f[4]={};for(int x=0;x<32;x++)f[(__builtin_parity(u&x)<<1)|__builtin_parity(v&x)]|=bit(x);for(U q:f)s.insert(q);}flats.assign(s.begin(),s.end());if(flats.size()!=620)throw 1;}
K hash1(K z){z+=0x9e3779b97f4a7c15ULL;z=(z^(z>>30))*0xbf58476d1ce4e5b9ULL;z=(z^(z>>27))*0x94d049bb133111ebULL;return z^(z>>31);}
U translate(U x,int d){static constexpr U m[]={0x55555555U,0x33333333U,0x0f0f0f0fU,0x00ff00ffU,0x0000ffffU};for(int i=0;i<5;i++)if(d>>i&1)x=((x&m[i])<<(1<<i))|((x&~m[i])>>(1<<i));return x;}
struct Image{K k=~K(0);U map=0;};
struct Canon{
 U a,b,occ;K sig[32]={};int span[32]={};int leaves=0;Image best;
 Canon(K k):a(U(k)),b(U(k>>32)),occ(a|b){}
 void fingerprints(){for(int d=1;d<32;d++){U at=translate(a,d),bt=translate(b,d);K c=pc(a&at)+33*pc(b&bt)+1089*pc(a&bt);for(U m=at;m;m&=m-1)sig[lo(m)]+=hash1(2*c);for(U m=bt;m;m&=m-1)sig[lo(m)]+=hash1(2*c+1);}for(int i=0;i<32;i++)sig[i]=(sig[i]&((K(1)<<62)-1))|(K((a&bit(i))?0:1)<<62);}
 void emit(int sz,U used){for(int k=sz;k<32;k*=2){int d=lo(~used)^span[0];for(int j=0;j<k;j++){span[j+k]=span[j]^d;used|=bit(span[j+k]);}}U aa=0,bb=0,m=span[0];for(int j=0;j<32;j++){if(a&bit(span[j]))aa|=bit(j);if(b&bit(span[j]))bb|=bit(j);}for(int j=0;j<5;j++)m|=U(span[1<<j]^span[0])<<(5*(j+1));K k=key(aa,bb);if(k<best.k||(k==best.k&&m<best.map))best={k,m};leaves++;}
 void rec(int sz,U used){if(leaves>=32)return;if(sz==32||!(occ&~used)){emit(sz,used);return;}K min=~K(0);U cand=0;for(U m=occ&~used;m;m&=m-1){int x=lo(m);if(sig[x]<min){min=sig[x];cand=0;}if(sig[x]==min)cand|=bit(x);}for(U m=cand;m&&leaves<32;m&=m-1){int d=lo(m)^span[0];U next=used;for(int i=0;i<sz;i++){span[i+sz]=span[i]^d;next|=bit(span[i+sz]);}rec(2*sz,next);}}
 Image run(){fingerprints();K min=~K(0);for(U m=occ;m;m&=m-1)min=std::min(min,sig[lo(m)]);for(U m=occ;m&&leaves<32;m&=m-1)if(sig[lo(m)]==min){span[0]=lo(m);rec(1,bit(span[0]));}if(!leaves)throw 2;return best;}
};
int main(int argc,char**argv){if(argc!=3)return 2;int t=std::stoi(argv[2]);if(t<0||t>5)return 2;init();std::ofstream out(argv[1]);out<<"affine-truncated-profile-v1\n";std::unordered_set<K>seen={0};std::vector<K>todo={0};size_t edges=0,term=0,mak=0,gre=0,ties=0,phiterm=0;int last=-1, mx=0;for(size_t i=0;i<todo.size();i++){K k=todo[i];U a=U(k),b=U(k>>32),free=~(a|b);bool maker=pc(a)==pc(b);int depth=pc(a|b);if(depth!=last){std::cerr<<"layer "<<depth<<" previous_max_potential="<<mx<<" seen="<<todo.size()<<"\n";last=depth;mx=0;}
 int phi=0;K score[32]={};bool viable=false;for(U f:flats)if(!(f&b)){int n=pc(f&free);if(n==0){std::cerr<<"FAIL completed flat: "<<std::hex<<k<<"\n";return 1;}if(n>16-pc(a))continue;viable=true;int w=1<<(8-n);phi+=w;for(U m=f&free;m;m&=m-1)score[lo(m)]+=(K(w)<<(8*t))+(n<=t?(K(1)<<(8*(t-n))):0);}mx=std::max(mx,phi);out<<std::hex<<k;
 if(!viable){out<<" T\n";term++;continue;}if(!maker&&phi<256){out<<" P\n";term++;phiterm++;continue;}U choices=free;if(!maker){K best=0;choices=0;for(U m=free;m;m&=m-1){int x=lo(m);if(score[x]>best){best=score[x];choices=0;}if(score[x]==best)choices|=bit(x);}gre++;ties+=pc(choices)>1;out<<" G";}else{mak++;out<<" M";}for(U m=choices;m;m&=m-1){int x=lo(m);Image z=Canon(maker?key(a|bit(x),b):key(a,b|bit(x))).run();out<<" "<<std::hex<<x<<" "<<z.map;edges++;if(seen.insert(z.k).second)todo.push_back(z.k);}out<<"\n";if(todo.size()>3000000){std::cerr<<"STATE LIMIT\n";return 3;}}
 out.close();if(!out)return 4;std::cout<<"TRUNCATED PROFILE PASS nodes="<<todo.size()<<" edges="<<edges<<" terminals="<<term<<" potential="<<phiterm<<" Maker="<<mak<<" greedy="<<gre<<" ties="<<ties<<"\n";}
