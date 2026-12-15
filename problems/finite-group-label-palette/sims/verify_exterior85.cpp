// Independent finite-certificate checker. No dependency on generator headers.
#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <map>
#include <sstream>
#include <stdexcept>
#include <string>
#include <vector>
#include <immintrin.h>
using namespace std;
using Row=uint16_t;
using M=array<Row,16>;
struct K{int p,q,m,n,c,d,g,k,a,b,f;};
int pi=0,modk=2;
K dec(int z){return {z&1,z>>1&1,z>>2&1,z>>3&1,z>>4&1,z>>5&1,z>>6&1,z>>7&3,z>>9&1,z>>10&1,z>>11&1};}
int enc(K z){return z.p+2*z.q+4*z.m+8*z.n+16*z.c+32*z.d+64*z.g+128*z.k+512*(z.f?0:z.a)+1024*z.b+2048*z.f;}
bool valid(int z){if(z<0||z>=4096)return false;K a=dec(z);return enc(a)==z&&a.k<modk&&(a.p+a.q+pi*a.k)%2==0&&(!a.d||(a.g&&a.c));}
void require(bool ok,const string&what){if(!ok)throw runtime_error(what);}
int mod4(int x){return ((x%4)+4)%4;}
int half(int d,int x){return (d-d%2)/2+x;}
void put(M&m,int s,int t,int x,int y){m[4*s+t]|=1u<<(4*mod4(x)+mod4(y));}
bool has(const M&m,int s,int t,int x,int y){return (m[4*s+t]>>(4*mod4(x)+mod4(y)))&1;}
bool subset(const M&a,const M&b){auto aa=_mm256_loadu_si256((const __m256i*)a.data());auto bb=_mm256_loadu_si256((const __m256i*)b.data());return _mm256_testc_si256(bb,aa);}
bool hit(const M&a,const M&b){auto aa=_mm256_loadu_si256((const __m256i*)a.data());auto bb=_mm256_loadu_si256((const __m256i*)b.data());return !_mm256_testz_si256(aa,bb);}
vector<int> values(int l){return l==0?vector<int>{0}:l==1?vector<int>{2}:vector<int>{1,3};}
// Independently generate paired exterior templates using all possible degree categories.
struct C{int p,q,k,b;array<Row,2> row;};
int cid(C a){return a.p+2*a.q+4*a.k+16*a.b;}
bool small(C a,C b){return cid(a)==cid(b)&&!(a.row[0]&~b.row[0])&&!(a.row[1]&~b.row[1]);}
void minimize(vector<C>&v,C a){for(C b:v)if(small(b,a))return;v.erase(remove_if(v.begin(),v.end(),[&](C b){return small(a,b);}),v.end());v.push_back(a);}
Row addrow(Row a,Row b,int p,int q){Row r=0;for(int x=0;x<16;x++)if(a>>x&1)for(int y=0;y<16;y++)if(b>>y&1){int s=mod4(x/4+y/4+p),t=mod4(x%4+y%4+q);r|=1u<<(4*s+t);}return r;}
C add(C a,C b){return {(a.p+b.p)%2,(a.q+b.q)%2,(a.k+b.k)%modk,(a.b+b.b)%2,{addrow(a.row[0],b.row[0],a.p*b.p,a.q*b.q),addrow(a.row[1],b.row[1],a.p*b.p,a.q*b.q)}};}
vector<C> connected(){vector<C> v;for(int ds=1;ds<=4;ds++)for(int dt=1;dt<=4;dt++)for(int k=0;k<modk;k++)if((ds+dt+pi*k)%2==0)for(int b=0;b<2;b++){
 C a={ds%2,dt%2,k,b,{}};
 // Exterior parity equation on boundary bits (before degree-offset carry).
 // Sum c+h*k = internal edges + (ds+dt-pi*k)/2 + signed internal/boundary + loop positives + boundary bits.
 // As b counts internal+crossing edges and c, the required boundary bit sum is b+(ds+dt)-(ds+dt-pi*k)/2+h*k mod2.
 for(int h=0;h<2;h++)for(int j=0;j<=ds;j++)for(int l=0;l<=dt;l++)if((j+l+b+ds+dt-(ds+dt-pi*k)/2+h*k)%2==0){int x=mod4(half(ds,j)),y=mod4(half(dt,l));a.row[h]|=1u<<(4*x+y);}minimize(v,a);
 }return v;}
vector<C> closure(vector<C> v){for(;;){auto old=v;for(C a:old)for(C b:old)minimize(v,add(a,b));bool same=v.size()==old.size();if(same)for(C a:v){bool eq=false;for(C b:old)if(small(a,b)&&small(b,a)){eq=true;break;}if(!eq){same=false;break;}}if(same)return v;}}
struct Direct{int c,g,m,sign;C z;M mask;};
vector<Direct> direct(){vector<Direct> v;for(int g=0;g<2;g++)for(int m=0;m<2;m++)if(g+m)for(int c=0;c<2;c++)if(!g||c)for(int z=0;z<(m?2:1);z++){
 Direct a{c,g,m,z,{(g+m)%2,(g+m)%2,0,(g+m+z)%2,{}},{}};
 for(int i=1;i<=(g?3:1);i+=2)for(int j=1;j<=(m?3:1);j+=2){int u=(g?i:0)+(m?j:0),w=(g?i:0)+(m?(z?4-j:j):0);int x=(u-u%2)/2,y=(w-w%2)/2;for(int s=0;s<4;s++)for(int t=0;t<4;t++)if(!g||s!=t)put(a.mask,s,t,x,y);a.z.row[0]|=1u<<(4*x+y);a.z.row[1]=a.z.row[0];}v.push_back(a);
 }return v;}
struct Ext{C z;int directIndex;bool interior;};
array<vector<M>,4096> reqAll,reqConn;
M rootreq(int l,int r){M z{};for(int s=0;s<4;s++)for(int t=0;t<4;t++)for(int a:values(l))for(int b:values(r))put(z,s,t,s-a,t-b);return z;}
bool rootlegal(K a,int l,int r){if(!a.g||a.p!=pi||a.q!=pi||a.k%2)return false;int f=(l==2)+(r==2),n=(l==1)+(r==1);return (a.b+a.c+f+pi*(a.k+2)/2)%2==1&&(a.f||f||(a.a+a.c+n)%2==0);}
void reqadd(vector<M>&v,M m){for(auto&a:v)if(subset(a,m))return;v.erase(remove_if(v.begin(),v.end(),[&](const M&a){return subset(m,a);}),v.end());v.push_back(m);}
void makeReq(){auto con=connected();auto clo=closure(con);auto d=direct();vector<Ext> all,conn;for(C a:con)conn.push_back({a,-1,true});for(C a:clo){all.push_back({a,-1,true});for(int i=0;i<int(d.size());i++)all.push_back({add(a,d[i].z),i,true});}for(int i=0;i<int(d.size());i++)all.push_back({d[i].z,i,false});
 require(con.size()==(pi?16:8)&&clo.size()==(pi?56:32),"baseline count");
 for(int key=0;key<4096;key++)if(valid(key)){K a=dec(key);for(int l=0;l<3;l++)for(int r=0;r<3;r++){
  if(rootlegal(a,l,r))reqadd(reqAll[key],rootreq(l,r));
  auto build=[&](const vector<Ext>&es,vector<M>&v){for(Ext e:es){C b=e.z;if((a.p+b.p)%2!=pi||(a.q+b.q)%2!=pi||(a.k+b.k)%2)continue;if(e.directIndex>=0){Direct x=d[e.directIndex];if(x.c!=a.c||x.g+a.d>1||x.m+a.m>1||x.m+a.n>1)continue;}
   if((a.b+b.b+a.c+(l==2)+(r==2)+pi*(a.k+b.k+2)/2)%2!=1)continue;
   if(!e.interior&&!a.f&&l!=2&&r!=2&&(a.a+d[e.directIndex].sign+a.c+(l==1)+(r==1))%2)continue;
   M z{};for(int h=0;h<2;h++)for(int s=h;s<4;s+=2)for(int t=(h+a.c)%2;t<4;t+=2)for(int bx=0;bx<4;bx++)for(int by=0;by<4;by++)if((b.row[h]>>(4*bx+by))&1)for(int L:values(l))for(int R:values(r))put(z,s,t,s-bx-(a.p+b.p)/2-L,t-by-(a.q+b.q)/2-R);reqadd(v,z);
  }};build(all,reqAll[key]);build(conn,reqConn[key]);
 }}
 long n=0,c=0;for(auto&v:reqAll)n+=v.size();for(auto&v:reqConn)c+=v.size();cout<<"INDEPENDENT EXTERIOR pi="<<pi<<" connected="<<con.size()<<" baseline="<<clo.size()<<" general="<<all.size()<<" requirements="<<n<<" connected_requirements="<<c<<"\n";require(n==(pi?4872:3396)&&c==(pi?3840:1920),"requirement counts");
}
bool good(int key,const M&m,bool conn=false){require(valid(key),"operation invalid key");for(const M&r:(conn?reqConn[key]:reqAll[key]))if(!hit(m,r))return false;return true;}
array<array<vector<M>,4096>,2> fam;
struct Entry{int key,sort;M m;bool conn;};vector<Entry> entries;
long long obligations=0,discard=0,lower=0,connskip=0;
void cover(int sort,int key,const M&m){++obligations;if(good(key,m)){++discard;return;}for(auto&x:fam[sort][key])if(subset(x,m)){++lower;return;}throw runtime_error("uncovered sort="+to_string(sort)+" key="+to_string(key));}
void seeds(bool relay){auto d=direct();for(auto a:d){int key=enc({a.z.p,a.z.q,a.m,a.m,a.c,a.g,a.g,0,a.sign,a.z.b,0});for(int sort=0;sort<2;sort++)cover(sort,key,a.mask);}if(!relay)return;
 int count=0;
 // Literal list-coloring DP, rather than generator's constant-list case formula.
 for(int ell=1;ell<=3;ell++)for(int j=-1;j<=ell;j++)for(int sign=0;sign<(j<0?1:2);sign++)for(int delta=0;delta<(j<0?1:2);delta++)for(int nu=0;nu<(1<<ell);nu++){
  int colors=0;for(int i=0;i<=ell;i++)colors^=(i==j?delta:1);
  int key=enc({1,1,j==0,j==ell,colors,0,j<0,(2*ell)%modk,sign,(ell+1+(pi?0:ell)+sign)%2,0});M m{};
  for(int s=0;s<4;s++)for(int t=0;t<4;t++)for(int x=0;x<2;x++){
   int poss=1<<s;for(int i=0;i<ell;i++){int bit=x^((j>=0&&j<=i)?sign:0),n=(nu>>i)&1;int next=0;for(int off=pi?0:1;off<=(pi?1:3);off++){int value=mod4(1+2*bit+2*n+off);if(i==j?poss!=0:(poss&~(1<<value))!=0)next|=1<<value;}poss=next;}if(ell==j?poss!=0:(poss&~(1<<t))!=0)put(m,s,t,x,x^sign);
  }
  for(int sort=0;sort<2;sort++)cover(sort,key,m);++count;
 }require(count==206,"relay count");
}
Row shifted[16][65536];uint8_t sums[16][16];Row transpose[65536];
void init(){for(int i=0;i<16;i++)for(int j=0;j<16;j++)for(int a=0;a<4;a++)if(i>>a&1)for(int b=0;b<4;b++)if(j>>b&1)sums[i][j]|=1u<<mod4(a+b);for(int i=1;i<65536;i++){int b=__builtin_ctz(i);transpose[i]=transpose[i^(1<<b)]|(1u<<(4*(b%4)+b/4));}for(int a=0;a<16;a++)for(int i=1;i<65536;i++){int b=__builtin_ctz(i);shifted[a][i]=shifted[a][i^(1<<b)]|(1u<<(4*mod4(a/4+b/4)+mod4(a%4+b%4)));}}
struct Cache{uint32_t key=0;bool valid=false;array<Row,4> row{};};vector<Cache> cache(1<<18);
array<Row,4> srow(Row a,Row b){uint32_t key=(uint32_t(a)<<16)|b,h=(key^(key>>16))*0x9e3779b1u;auto&e=cache[(h^(h>>15))&((1<<18)-1)];if(e.valid&&e.key==key)return e.row;array<Row,4> out{};Row B=transpose[b];for(int x=0;x<4;x++)for(int y=0;y<4;y++){int z=sums[(a>>(4*x))&15][(B>>(4*y))&15];for(int c=0;c<4;c++)if(z>>c&1)out[c]|=1u<<(4*x+y);}e={key,true,out};return out;}
array<M,3> series(const Entry&a,const Entry&b){array<M,3> out{};K A=dec(a.key),B=dec(b.key);int carry=(A.q+B.p)/2;for(int s=0;s<4;s++)for(int t=0;t<4;t++)for(int u=0;u<4;u++){Row x=a.m[4*s+u],y=b.m[4*u+t];if(!x||!y)continue;auto r=srow(x,y);out[0][4*s+t]|=r[mod4(u-carry)];out[1][4*s+t]|=r[mod4(u-carry-2)];out[2][4*s+t]|=r[mod4(u-carry-1)]|r[mod4(u-carry-3)];}return out;}
M parallel(const Entry&a,const Entry&b){M out{};K A=dec(a.key),B=dec(b.key);int p=(A.p+B.p)/2,q=(A.q+B.q)/2;for(int i=0;i<16;i++){Row u=a.m[i],v=b.m[i];if(!u||!v)continue;if(__builtin_popcount(u)+__builtin_popcount(v)>16){out[i]=65535;continue;}if(__builtin_popcount(u)>__builtin_popcount(v))swap(u,v);while(u){int x=__builtin_ctz(u);u&=u-1;out[i]|=shifted[4*mod4(x/4+p)+mod4(x%4+q)][v];}}return out;}
void checks(){for(auto a:entries){K A=dec(a.key);M rev{};for(int s=0;s<4;s++)for(int t=0;t<4;t++)for(int x=0;x<4;x++)for(int y=0;y<4;y++)if(has(a.m,s,t,x,y))put(rev,t,s,y,x);K B=A;swap(B.p,B.q);swap(B.m,B.n);B.a=(A.a+A.c*A.k)%2;B.b=(A.b+A.c*A.k)%2;cover(a.sort,enc(B),rev);for(int l=0;l<3;l++)for(int r=0;r<3;r++)if(rootlegal(A,l,r))require(hit(a.m,rootreq(l,r)),"root closure");}
 long long seriespairs=0,parallelpairs=0;for(size_t i=0;i<entries.size();i++)for(size_t j=0;j<entries.size();j++){
  const Entry&a=entries[i],&b=entries[j];K A=dec(a.key),B=dec(b.key);
  if(b.sort==1&&(A.q+B.p)%2==pi&&A.n+B.m<=1&&(A.g||B.g)){
   ++seriespairs;if((a.sort==1&&a.conn)||b.conn){++connskip;}else{auto z=series(a,b);for(int l=0;l<3;l++){int cc=A.c*(B.k+1);K C={A.p,B.q,A.m,B.n,(A.c+B.c)%2,0,A.g&&B.g,(A.k+B.k+1)%modk,(A.a+B.a+cc+(l==1))%2,(A.b+B.b+cc+(l==2))%2,A.f||B.f||l==2};cover(0,enc(C),z[l]);}}
  }
  if(i<=j&&!(a.sort&&b.sort)&&A.c==B.c&&A.d+B.d<=1&&A.m+B.m<=1&&A.n+B.n<=1){++parallelpairs;K C={(A.p+B.p)%2,(A.q+B.q)%2,A.m+B.m,A.n+B.n,A.c,A.d+B.d,A.g||B.g,(A.k+B.k)%modk,(A.a+B.a)%2,(A.b+B.b)%2,A.f||B.f};cover(1,enc(C),parallel(a,b));}
 }
 cout<<"VERIFIED pi="<<pi<<" masks="<<entries.size()<<" series_pairs="<<seriespairs<<" parallel_pairs="<<parallelpairs<<" connected_skips="<<connskip<<" obligations="<<obligations<<" exterior_discharges="<<discard<<" lower_covers="<<lower<<"\n";
}
int main(int argc,char**argv){require(argc>=3,"usage verify pi certificate [relay=1]");pi=stoi(argv[1]);require(pi==0||pi==1,"parity");modk=pi?4:2;bool relay=argc<4||stoi(argv[3]);makeReq();init();ifstream f(argv[2]);string line;require(bool(getline(f,line)),"header missing");int p0;long long ns,np,h,t;require(sscanf(line.c_str(),"DONE pi=%d S=%lld P=%lld head=%lld tests=%lld",&p0,&ns,&np,&h,&t)==5&&p0==pi,"header invalid");long long cnt[2]={};while(getline(f,line)){istringstream s(line);char c;int key;require(bool(s>>c>>key)&&(c=='S'||c=='P')&&valid(key),"row metadata");M m{};for(auto&x:m){int v;require(bool(s>>v)&&v>=0&&v<65536,"row value");x=v;}string extra;require(!(s>>extra),"extra fields");int sort=c=='P';fam[sort][key].push_back(m);entries.push_back({key,sort,m,sort==1&&good(key,m,true)});cnt[sort]++;}require(cnt[0]==ns&&cnt[1]==np,"count mismatch");seeds(relay);checks();}
