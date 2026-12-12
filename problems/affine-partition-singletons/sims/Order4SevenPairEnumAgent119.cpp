#include <array>
#include <algorithm>
#include <vector>
#include <iostream>
#include <fstream>
#include <cstdint>
#include <cassert>
#include <cstdlib>
#include <cstring>
using namespace std;
using U128=unsigned __int128;
using Prof=array<unsigned char,7>;
struct Key{uint64_t lo;uint16_t hi;};
struct Rec{uint64_t lo,prof;uint16_t hi;};
static_assert(sizeof(Rec)==24);
constexpr int K=17;
int mu[4]={1,4,16,13},inv[17],idx[17],val[72][K],choose[73][8];
struct Small{unsigned char e1[K],e2[K],e3[K],e4[K];};
vector<Small>T,Q;
U128 trans[72][2][72],bit[72];
int mod(int x){x%=17;return x<0?x+17:x;}
int fourth(int x){x=mod(x);return x*x%17*x%17*x%17;}
int comb3(int a,int b,int c){return choose[a][1]+choose[b][2]+choose[c][3];}
int comb4(int a,int b,int c,int d){return choose[a][1]+choose[b][2]+choose[c][3]+choose[d][4];}
uint64_t pack(const Prof&s){uint64_t k=0;for(int id:s)k=(k<<7)|id;return k;}
Prof unpack(uint64_t k){Prof s;for(int i=6;i>=0;--i){s[i]=k&127;k>>=7;}return s;}
bool nofull(const Prof&s){for(int i=0;i<4;++i)if(s[i]/4==s[i+3]/4)return false;return true;}
void init(){for(int a=1;a<17;++a)for(int b=1;b<17;++b)if(a*b%17==1)inv[a]=b;for(int i=0;i<4;++i)idx[mu[i]]=i;
 for(int n=0;n<=72;++n){choose[n][0]=1;for(int k=1;k<=4;++k)choose[n][k]=(n?choose[n-1][k-1]+choose[n-1][k]:0);}
 for(int id=0;id<72;++id){bit[id]=U128(1)<<(71-id);int t=id/4,c=mu[id%4];for(int j=0;j<K;++j){int x=(j==0?(t==17?0:1):(t==17?1:t-(j-1)));val[id][j]=c*fourth(x)%17;}}
 for(int anchor=4;anchor<68;++anchor){int t=anchor/4,c=mu[anchor%4];for(int ty=0;ty<2;++ty){int a=ty?t:inv[t],d=inv[c*(ty?fourth(t):1)%17];for(int id=0;id<72;++id){int s=id/4,x,y;if(!ty){x=s==17?0:1;y=s==17?a:a*s%17;}else{x=s==17?1:s;y=s==17?0:a;}int s2=x?y*inv[x]%17:17,sc=fourth(x?x:y);int c2=mu[id%4]*d%17*sc%17;trans[anchor][ty][id]=bit[4*s2+idx[c2]];}}}
 auto fill=[&](Small&z,const vector<int>&s){for(int j=0;j<K;++j){int e1=0,e2=0,e3=0,e4=0;for(int id:s){int v=val[id][j];e4=(e4+e3*v)%17;e3=(e3+e2*v)%17;e2=(e2+e1*v)%17;e1=(e1+v)%17;}z.e1[j]=e1;z.e2[j]=e2;z.e3[j]=e3;z.e4[j]=e4;}};
 T.resize(choose[72][3]);Q.resize(choose[72][4]);for(int a=0;a<72;++a)for(int b=a+1;b<72;++b)for(int c=b+1;c<72;++c){fill(T[comb3(a,b,c)],{a,b,c});for(int d=c+1;d<72;++d)fill(Q[comb4(a,b,c,d)],{a,b,c,d});}
}
Key key(const Prof&s,bool complement){auto&a=T[comb3(s[0],s[1],s[2])];auto&b=Q[comb4(s[3],s[4],s[5],s[6])];Key k{0,0};for(int j=0;j<K;++j){int v=(b.e4[j]+a.e3[j]*b.e1[j]+a.e2[j]*b.e2[j]+a.e1[j]*b.e3[j])%17;if(complement)v=(j<2?16-v:32-v)%17;if(j<2)k.hi=17*k.hi+v;else k.lo=17*k.lo+v;}return k;}
// Among all representatives with anchor (direction 1,label 1), keep the lexicographically first.
bool canonicalA(const Prof&s){if(!nofull(s))return false;U128 z=0;for(int id:s)z|=bit[id];for(int anchor:s)if(anchor>=4&&anchor<68)for(int ty=0;ty<2;++ty){U128 zz=0;for(int id:s)zz|=trans[anchor][ty][id];if(zz>z)return false;}return true;}
// Enumerate six-subsets excluding anchor 4.  The first selected nonanchor is restricted to [lo,hi).
vector<Rec> A;uint64_t leaves=0;Prof s;
void recA(int depth,int start,int lo,int hi){if(depth==6){++leaves;Prof p=s;p[6]=4;sort(p.begin(),p.end());if(canonicalA(p)){Key k=key(p,true);A.push_back({k.lo,pack(p),k.hi});}return;}for(int id=start;id<=72-(6-depth);++id){if(id==4)continue;if(depth==0&&(id<lo||id>=hi))continue;s[depth]=id;recA(depth+1,id+1,lo,hi);}}
uint64_t mix(uint64_t z){z^=z>>30;z*=0xbf58476d1ce4e5b9ULL;z^=z>>27;z*=0x94d049bb133111ebULL;return z^(z>>31);}
uint64_t hashkey(Key k){return mix(k.lo^(uint64_t(k.hi)*0x9e3779b97f4a7c15ULL));}
vector<uint32_t> H; vector<uint64_t> pre; constexpr uint64_t P10=2015993900449ULL; constexpr uint64_t P5=1419857ULL; constexpr uint64_t P7=410338673ULL; uint64_t query=0,match=0,pairs=0;ofstream out;
void buildIndex(){size_t n=1;while(n<A.size()*2)n*=2;H.assign(n,0);pre.assign((P7+63)/64,0);for(size_t i=0;i<A.size();){size_t j=i+1;while(j<A.size()&&A[j].lo==A[i].lo&&A[j].hi==A[i].hi)++j;uint64_t pr=uint64_t(A[i].hi)*P5+A[i].lo/P10;pre[pr>>6]|=1ULL<<(pr&63);size_t h=hashkey({A[i].lo,A[i].hi})&(n-1);while(H[h])h=(h+1)&(n-1);H[h]=i+1;i=j;}}
void checkB(const Prof&p){++query;auto&a=T[comb3(p[0],p[1],p[2])];auto&b=Q[comb4(p[3],p[4],p[5],p[6])];Key k{0,0};for(int j=0;j<7;++j){int v=(b.e4[j]+a.e3[j]*b.e1[j]+a.e2[j]*b.e2[j]+a.e1[j]*b.e3[j])%17;if(j<2)k.hi=17*k.hi+v;else k.lo=17*k.lo+v;}uint64_t pr=uint64_t(k.hi)*P5+k.lo;if(!(pre[pr>>6]>>(pr&63)&1))return;for(int j=7;j<K;++j){int v=(b.e4[j]+a.e3[j]*b.e1[j]+a.e2[j]*b.e2[j]+a.e1[j]*b.e3[j])%17;k.lo=17*k.lo+v;}size_t i=hashkey(k)&(H.size()-1);while(H[i]){size_t j=H[i]-1;if(A[j].lo==k.lo&&A[j].hi==k.hi){++match;do{++pairs;uint64_t b=pack(p);out.write((char*)&A[j].prof,8);out.write((char*)&b,8);++j;}while(j<A.size()&&A[j].lo==k.lo&&A[j].hi==k.hi);return;}i=(i+1)&(H.size()-1);}}
// first occupied direction's canonical mask is 1,3,5,7. Only 5 has residual scalar symmetry.
bool canonicalB2(const Prof&p){int masks[18]={};for(int id:p)masks[id/4]|=1<<(id%4);for(int m:masks){int r=((m<<2)|(m>>2))&15;if(r<m)return false;if(r>m)return true;}return true;}
void recB(int depth,int start,bool sym){if(depth==7){if(nofull(s)&&(!sym||canonicalB2(s)))checkB(s);return;}for(int id=start;id<=72-(7-depth);++id){if(depth>=3&&s[depth-3]/4==id/4)continue;s[depth]=id;recB(depth+1,id+1,sym);}}
void enumB(int lo,int hi,int mask,int tailLo,int tailHi){for(int t=lo;t<hi;++t)for(int m:{1,3,5,7}){if(mask&&m!=mask)continue;int n=0;for(int j=0;j<4;++j)if((m>>j)&1)s[n++]=4*t+j;for(int j=max(4*(t+1),tailLo);j<min(73-(7-n),tailHi);++j){s[n]=j;recB(n+1,j+1,m==5);}}}
bool cmp(const Rec&a,const Rec&b){return a.hi!=b.hi?a.hi<b.hi:(a.lo!=b.lo?a.lo<b.lo:a.prof<b.prof);}
int main(int argc,char**argv){if(argc<4)return 2;init();string mode=argv[1];if(mode=="A"){int lo=atoi(argv[2]),hi=atoi(argv[3]);recA(0,0,lo,hi);sort(A.begin(),A.end(),cmp);string path="A_"+to_string(lo)+"_"+to_string(hi)+".bin";ofstream f(path,ios::binary);f.write((char*)A.data(),A.size()*sizeof(Rec));cout<<"A range "<<lo<<" "<<hi<<" leaves "<<leaves<<" canonical "<<A.size()<<endl;return 0;}
 if(mode=="B"){assert(argc>=8);int lo=atoi(argv[2]),hi=atoi(argv[3]);int mask=atoi(argv[4]),tl=atoi(argv[5]),th=atoi(argv[6]);for(int j=7;j<argc;++j){ifstream f(argv[j],ios::binary|ios::ate);auto bytes=f.tellg();assert(bytes>=0&&bytes%sizeof(Rec)==0);size_t n=bytes/sizeof(Rec),old=A.size();A.resize(old+n);f.seekg(0);f.read((char*)(A.data()+old),bytes);assert(f.good());}assert(A.size()==11506487);sort(A.begin(),A.end(),cmp);for(size_t i=1;i<A.size();++i)assert(A[i].prof!=A[i-1].prof);buildIndex();out.open("B_"+to_string(lo)+"_"+to_string(hi)+"_"+to_string(mask)+"_"+to_string(tl)+"_"+to_string(th)+".bin",ios::binary);enumB(lo,hi,mask,tl,th);cout<<"B range "<<lo<<" "<<hi<<" mask "<<mask<<" tail "<<tl<<" "<<th<<" A "<<A.size()<<" query "<<query<<" hit "<<match<<" pairs "<<pairs<<endl;return 0;}
}
