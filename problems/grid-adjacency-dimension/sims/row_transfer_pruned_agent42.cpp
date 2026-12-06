#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <filesystem>
#include <fstream>
#include <iostream>
#include <limits>
#include <map>
#include <string>
#include <vector>
using namespace std;
using K=uint64_t;using U=uint32_t;using V=uint16_t;
constexpr K EMPTY=~K(0);constexpr V INF=65535;
static inline K mix(K z){z^=z>>30;z*=0xbf58476d1ce4e5b9ull;z^=z>>27;z*=0x94d049bb133111ebull;return z^(z>>31);}
static inline V lo(U x){return x&65535;}static inline V hi(U x){return x>>16;}static inline U pack(V a,V b){return U(a)|(U(b)<<16);}static inline V addcost(V a,int b){return a==INF?INF:V(a+b);}
struct Flat {
 vector<K> keys;vector<U> vals;size_t n=0,mask=0;
 Flat(size_t expected=0){size_t cap=16;while(cap*3/4<expected)cap*=2;keys.assign(cap,EMPTY);vals.resize(cap);mask=cap-1;}
 size_t pos(K k) const {size_t i=mix(k)&mask;while(keys[i]!=EMPTY&&keys[i]!=k)i=(i+1)&mask;return i;}
 U get(K k) const {size_t i=pos(k);return keys[i]==EMPTY?pack(INF,INF):vals[i];}
 void grow(){Flat b(keys.size()*3/2);for(size_t i=0;i<keys.size();i++)if(keys[i]!=EMPTY){auto j=b.pos(keys[i]);b.keys[j]=keys[i];b.vals[j]=vals[i];++b.n;}*this=move(b);}
 void put(K k,U v){if(v==pack(INF,INF))return;size_t i=pos(k);if(keys[i]==EMPTY){if((n+1)*4>keys.size()*3){grow();i=pos(k);}keys[i]=k;vals[i]=v;++n;}else{U a=vals[i];vals[i]=pack(min(lo(a),lo(v)),min(hi(a),hi(v)));}}
};
// Row symbol: d=0 -> c+2R; d=1 -> 4+P. c is trimmed at d=1 and sandwiched zero.
static inline int D(int x){return x>=4;}static inline int C(int x){return x<4?(x&1):0;}static inline int R(int x){return x<4?(x>>1):0;}static inline int P(int x){return x>=4?(x&1):0;}
// Necessary triple conditions for reachable trimmed states.
static inline bool triple(int a,int b,int c){
 if(P(b)&&(C(a)||C(c)))return false;
 if(D(b))return true;
 int k=D(a)+D(c);
 if(k==2)return b==0;
 if(!C(b))return R(b)==(k? (P(a)||P(c)):0);
 return true;
}
struct Engine {
 int w;K WORD;U M;bool valid[8][8][8]{}; array<array<array<uint16_t,8192>,2>,2> trans{};
 Engine(int w_):w(w_),WORD((K(1)<<(3*w))-1),M((1u<<w)-1){assert(w>=1&&w<=18);
  for(int a=0;a<6;a++)for(int b=0;b<6;b++)for(int c=0;c<6;c++)valid[a][b][c]=triple(a,b,c);
  for(int first=0;first<2;first++)for(int last=0;last<2;last++)for(int a=0;a<6;a++)for(int b=0;b<6;b++)for(int c=0;c<6;c++)for(int ca=0;ca<8;ca++)for(int em1=0;em1<2;em1++){
   int dm1=ca&1,ob=(ca>>1)&1,e=(ca>>2)&1;int d=D(a),cd=C(a),r=R(a),p=P(a),dp1=D(b),cp1=C(b),dp2=D(c);
   if(r&&!e)continue;int u=!(d||cd||dm1||dp1),h=u&&!e;uint16_t out=0;
   for(int ep1=0;ep1<=!last;ep1++){
    if(!last&&R(b)&&!ep1)continue;
    if(!first&&!last&&d&&!dm1&&!dp1&&!ob&&!cp1&&!em1&&!ep1&&!dp2)continue;
    int rp=!e&&((p&&!em1&&!ep1)||(!last&&!em1&&!dp1&&!cp1&&!dp2&&(d||ep1))||(!first&&!ep1&&!dm1&&!ob&&(d||em1)));
    int cp=d&&!e&&!(em1&&ep1),pp=e&&u,y=e?4+pp:cp+2*rp;
    int nc=d|((!d&&(cd||dm1))<<1)|(ep1<<2);
    out|=uint16_t(128|y|(nc<<3)|(h<<6))<<(8*ep1);
   }
   trans[first][last][a|(b<<3)|(c<<6)|(ca<<9)|(em1<<12)]=out;
  }
 }
 int sym(K x,int r) const {return r<0||r>=w?0:(x>>(3*r))&7;}
 K reverse(K x)const{K y=0;for(int r=0;r<w;r++){y=(y<<3)|(x&7);x>>=3;}return y;}
 K canon(K x)const{return min(x,reverse(x));}
 K encode(U c,U d,U r,U p)const{c &= M&~(d|((d<<1)&(d>>1)));K x=0;for(int i=0;i<w;i++){int z=(d>>i&1)?4+(p>>i&1):(c>>i&1)+2*(r>>i&1);x|=K(z)<<(3*i);}return canon(x);}
 array<U,4> decode(K x)const{U c=0,d=0,r=0,p=0;for(int i=0;i<w;i++){int z=sym(x,i);c|=C(z)<<i;d|=D(z)<<i;r|=R(z)<<i;p|=P(z)<<i;}return {c,d,r,p};}
 U und(U c,U d)const{return M&~(d|c|(d<<1)|(d>>1));}
 int holes(U c,U d,U r,U e)const{if(r&~e)return -1;U a=M&~(c|d|e),up=a&(d<<1)&~(d>>1),down=a&(d>>1)&~(d<<1);if(down&(up>>2))return -1;int h=__builtin_popcount(und(c,d)&~e);return h<=1?h:-1;}
 K fullnext(U c,U d,U p,U e)const{U r2=P(0);r2=p&~(e|(e<<1)|(e>>1));r2|=(M>>1)&~(e|(e<<1)|(d>>1)|(c>>1)|(d>>2))&(d|(e>>1));r2|=(M^1)&~(e|(e>>1)|(d<<1)|(c<<1)|(d<<2))&(d|(e<<1));return encode(d,e,r2&M,e&und(c,d));}
 Flat initial()const{Flat f(M+1);for(U d=0;d<=M;d++)f.put(encode(0,d,0,0),pack(__builtin_popcount(d),INF));return f;}
 Flat direct(const Flat &f)const{Flat g(f.n*2);for(size_t z=0;z<f.keys.size();z++)if(f.keys[z]!=EMPTY){auto[c,d,r,p]=decode(f.keys[z]);U v=f.vals[z];U opt=M^r;for(U x=opt;;x=(x-1)&opt){U e=x|r;int h=holes(c,d,r,e),k=__builtin_popcount(e);if(h>=0)g.put(fullnext(c,d,p,e),h?pack(INF,addcost(lo(v),k)):pack(addcost(lo(v),k),addcost(hi(v),k)));if(!x)break;}}return g;}
 Flat step(const Flat& f,bool verbose=false)const{
  // carry: old d[i-1], (old c[i-1] or old d[i-2]), chosen e[i].
  Flat cur(f.n*2);for(size_t z=0;z<f.keys.size();z++)if(f.keys[z]!=EMPTY){K x=f.keys[z];U v=f.vals[z];if(!R(sym(x,0)))cur.put(x,v);cur.put(x|(K(4)<<(3*w)),v);}
  for(int i=0;i<w;i++){
   bool last=i+1==w;Flat nxt(last?max(f.n,cur.n/4)+1:cur.n+cur.n/5+1);K field=K(7)<<(3*i);const auto& tab=trans[i==0][last];
   for(size_t z=0;z<cur.keys.size();z++)if(cur.keys[z]!=EMPTY){K key=cur.keys[z],word=key&WORD;int carry=key>>(3*w),e=(carry>>2)&1;
    int idx=sym(word,i)|(sym(word,i+1)<<3)|(sym(word,i+2)<<6)|(carry<<9)|((i?D(sym(word,i-1)):0)<<12);
    uint16_t t=tab[idx];if(!t)continue;U v=cur.vals[z];bool h=(t&128)?(t&64):(t&(64<<8));if(h&&lo(v)==INF)continue;
    U cost=h?pack(INF,addcost(lo(v),e)):pack(addcost(lo(v),e),addcost(hi(v),e));
    for(;t;t>>=8)if(t&128){int y=t&7,nc=(t>>3)&7;
     if(i&&!valid[sym(word,i-2)][sym(word,i-1)][y])continue;
     if(last&&!valid[sym(word,i-1)][y][0])continue;
     K out=(word&~field)|(K(y)<<(3*i));if(last)out=canon(out);else out|=K(nc)<<(3*w);nxt.put(out,cost);}
   }
   cur=move(nxt);if(verbose)cerr<<" row "<<i+1<<" states "<<cur.n<<" cap "<<cur.keys.size()<<"\n";
  }
  return cur;
 }
 pair<int,int> finish(const Flat& f)const{int A=INF,L=INF;for(size_t z=0;z<f.keys.size();z++)if(f.keys[z]!=EMPTY){auto[c,d,r,p]=decode(f.keys[z]);int h=holes(c,d,r,0);if(h<0)continue;U v=f.vals[z];A=min(A,int(lo(v)));if(!h){A=min(A,int(hi(v)));L=min(L,int(lo(v)));}}return{A,L};}
 bool equal(const Flat&a,const Flat&b,int shift=0)const{if(a.n!=b.n)return false;for(size_t i=0;i<a.keys.size();i++)if(a.keys[i]!=EMPTY){U x=a.vals[i],y=b.get(a.keys[i]);for(int j=0;j<2;j++){int u=j?hi(x):lo(x),v=j?hi(y):lo(y);if(u==INF||v==INF){if(u!=v)return false;}else if(v-u!=shift)return false;}}return true;}
 pair<K,int> signature(const Flat&f)const{int m=INF;for(size_t i=0;i<f.keys.size();i++)if(f.keys[i]!=EMPTY)m=min(m,int(min(lo(f.vals[i]),hi(f.vals[i]))));K h=mix(f.n);for(size_t i=0;i<f.keys.size();i++)if(f.keys[i]!=EMPTY){U v=f.vals[i];K a=lo(v)==INF?INF:lo(v)-m,b=hi(v)==INF?INF:hi(v)-m;h^=mix(f.keys[i]^mix(a|(b<<16)));}return{h,m};}
 void save(const Flat&f,const string&path)const{ofstream o(path+".tmp",ios::binary);uint64_t n=f.n;o.write((char*)&n,8);for(size_t i=0;i<f.keys.size();i++)if(f.keys[i]!=EMPTY){o.write((char*)&f.keys[i],8);o.write((char*)&f.vals[i],4);}assert(o);o.close();filesystem::rename(path+".tmp",path);}
 Flat load(const string&path)const{ifstream o(path,ios::binary);uint64_t n;o.read((char*)&n,8);Flat f(n);for(uint64_t i=0;i<n;i++){K k;U v;o.read((char*)&k,8);o.read((char*)&v,4);f.put(k,v);}assert(o&&f.n==n);return f;}
 void run(int maxn,const string&dir,bool compare){assert(maxn*w<INF);filesystem::create_directories(dir);auto path=[&](int n){return dir+"/vec"+to_string(n)+".bin";};map<K,pair<int,int>>seen;int n=1;Flat f=initial();while(filesystem::exists(path(n))){f=load(path(n));auto[h,m]=signature(f);seen[h]={n,m};n++;}if(n>1)f=step(f);for(;n<=maxn;n++){auto[A,L]=finish(f);auto[h,m]=signature(f);cout<<n<<" "<<A<<" "<<L<<" "<<f.n<<endl;auto it=seen.find(h);if(it!=seen.end()){auto[n0,m0]=it->second;auto old=load(path(n0));if(equal(old,f,m-m0)){cout<<"PERIOD "<<n0<<" "<<n-n0<<" "<<m-m0<<endl;return;}}save(f,path(n));seen[h]={n,m};if(n<maxn){auto g=step(f,n==3||n==10);if(compare){auto d=direct(f);assert(equal(g,d));}f=move(g);}}cout<<"NO PERIOD"<<endl;}
};
int main(int argc,char**argv){assert(argc>=4);Engine e(stoi(argv[1]));e.run(stoi(argv[2]),argv[3],argc>4);}
