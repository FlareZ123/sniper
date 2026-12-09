// Exhaustive search of H3-invariant quaternary Legendre pairs at length 76.
// Certified fixed-point DFT rejection; exact additive correlation hash; exact witness check.
#include <algorithm>
#include <array>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <string>
#include <vector>
using namespace std;
const int R[4]={1,0,-1,0},I[4]={0,1,0,-1};
const int C[19]={1024,969,808,560,251,-85,-411,-694,-901,-1010,-1010,-901,-694,-411,-85,251,560,808,969};
const int S[19]={0,332,629,857,993,1021,938,753,487,169,-169,-487,-753,-938,-1021,-993,-857,-629,-332};
const int T=164249856;
array<int,19> orb;vector<int> rep,half;
using Row=array<uint8_t,19>;
struct Z {int r,i; int norm()const{return r*r+i*i;} Z operator+(Z b)const{return{r+b.r,i+b.i};}Z operator-(Z b)const{return{r-b.r,i-b.i};}};
struct Entry{Row a;array<Z,6> f;uint64_t self;bool canonical;};
struct Block{array<int,6> er,ei,fr,fi,en,fn;uint64_t hash;uint16_t a,b;};
struct Record{uint64_t hash,code;bool operator<(const Record&b)const{return hash<b.hash;}};
array<vector<Entry>,4> d;array<vector<uint64_t>,4> h1;array<vector<uint64_t>,2> h2;
array<uint64_t,27> weights;
uint64_t mix(uint64_t x){x+=0x9e3779b97f4a7c15ULL;x=(x^(x>>30))*0xbf58476d1ce4e5b9ULL;x=(x^(x>>27))*0x94d049bb133111ebULL;return x^(x>>31);}
void init(){orb.fill(-1);orb[0]=0;rep={0};for(int x=1;x<19;x++)if(orb[x]<0){int k=rep.size();rep.push_back(x);int t=x;do{orb[t]=k;t=t*7%19;}while(t!=x);}for(int i=1;i<7;i++)if(i<orb[19-rep[i]])half.push_back(rep[i]);if(rep.size()!=7||half.size()!=3)abort();for(int i=0;i<27;i++)weights[i]=mix(0x123456789abcdeULL+i);}
Z corr(const Row&a,const Row&b,int sh){Z z{0,0};for(int t=0;t<19;t++){int q=(a[t]-b[(t+sh)%19])&3;z.r+=R[q];z.i+=I[q];}return z;}
uint64_t w(int off,Z z){return weights[off]*uint64_t(z.r)+weights[off+1]*uint64_t(z.i);}
uint64_t selfHash(const Row&a){uint64_t h=0;for(int k=0;k<3;k++)h+=w(2*k,corr(a,a,half[k]));return h;}
uint64_t edgeHash(const Row&a,const Row&b){uint64_t h=0;for(int k=0;k<7;k++)h+=w(6+2*k,corr(a,b,rep[k]));return h;}
uint64_t oppHash(const Row&a,const Row&b){uint64_t h=weights[20]*uint64_t(2*corr(a,b,0).r);for(int k=0;k<3;k++)h+=w(21+2*k,corr(a,b,half[k])+corr(b,a,half[k]));return h;}
uint64_t targetHash(){uint64_t t=0;for(int i=0;i<20;i+=2)t-=2*weights[i];t-=2*weights[20];for(int i=21;i<27;i+=2)t-=2*weights[i];return t;}
vector<Entry> makeDomain(int a,int b){vector<Entry> v;for(int m=0;m<(1<<14);m++){array<int,7> e;int x=0,y=0;for(int j=0;j<7;j++){e[j]=(m>>(2*j))&3;int w=j?3:1;x+=w*R[e[j]];y+=w*I[e[j]];}if(x!=a||y!=b)continue;Entry g{};for(int j=0;j<19;j++)g.a[j]=e[orb[j]];g.self=selfHash(g.a);g.canonical=true;
 for(int j=1;j<7;j++){Row t;for(int k=0;k<19;k++)t[k]=g.a[k*rep[j]%19];if(t<g.a)g.canonical=false;}
 for(int k=0;k<6;k++){Z z{0,0};for(int t=0;t<19;t++){int u=t*rep[k+1]%19,ph=g.a[t];z.r+=R[ph]*C[u]-I[ph]*S[u];z.i+=R[ph]*S[u]+I[ph]*C[u];}g.f[k]=z;}v.push_back(g);}return v;}
void prepare(const array<int,8>&p){for(int j=0;j<4;j++){d[j]=makeDomain(p[2*j],p[2*j+1]);if(d[j].empty()||d[j].size()>=512)abort();}for(int i=0;i<4;i++){int j=(i+1)%4;h1[i].resize(d[i].size()*d[j].size());for(int a=0;a<(int)d[i].size();a++)for(int b=0;b<(int)d[j].size();b++)h1[i][a*d[j].size()+b]=edgeHash(d[i][a].a,d[j][b].a);}for(int i=0;i<2;i++){h2[i].resize(d[i].size()*d[i+2].size());for(int a=0;a<(int)d[i].size();a++)for(int b=0;b<(int)d[i+2].size();b++)h2[i][a*d[i+2].size()+b]=oppHash(d[i][a].a,d[i+2][b].a);}}
vector<Block> blocks(int i,bool canonical){vector<Block> z;int j=i+2;for(int a=0;a<(int)d[i].size();a++){if(canonical&&i==0&&!d[i][a].canonical)continue;for(int b=0;b<(int)d[j].size();b++){Block g{};g.a=a;g.b=b;g.hash=d[i][a].self+d[j][b].self+h2[i][a*d[j].size()+b];bool ok=true;for(int k=0;k<6;k++){Z e=d[i][a].f[k]+d[j][b].f[k],f=d[i][a].f[k]-d[j][b].f[k];int en=e.norm(),fn=f.norm();if(en>T||fn>T){ok=false;break;}g.er[k]=e.r;g.ei[k]=e.i;g.fr[k]=f.r;g.fi[k]=f.i;g.en[k]=en;g.fn[k]=fn;}if(ok)z.push_back(g);}}return z;}
// Given the partial bound, all components <=sqrt(T) and these products/sums fit signed int32.
bool compatible(const Block& a,const Block&b){for(int k=0;k<6;k++){int dot=a.er[k]*b.er[k]+a.ei[k]*b.ei[k];if(a.en[k]+b.en[k]+2*abs(dot)>T)return false;int cross=a.fr[k]*b.fi[k]-a.fi[k]*b.fr[k];if(a.fn[k]+b.fn[k]+2*abs(cross)>T)return false;}return true;}
uint64_t hashPair(const Block&e,const Block&o){int a=e.a,c=e.b,b=o.a,f=o.b;return e.hash+o.hash+h1[0][a*d[1].size()+b]+h1[1][b*d[2].size()+c]+h1[2][c*d[3].size()+f]+h1[3][f*d[0].size()+a];}
uint64_t codePair(const Block&e,const Block&o){return uint64_t(e.a)|(uint64_t(o.a)<<9)|(uint64_t(e.b)<<18)|(uint64_t(o.b)<<27);}
string decode(uint64_t code){array<int,4> a;for(int i=0;i<4;i++){a[i]=(code>>(9*i))&511;if(a[i]>=(int)d[i].size())abort();}string s;for(int t=0;t<76;t++)s+=char('0'+d[t%4][a[t%4]].a[t%19]);return s;}
array<int,8> parseProfile(const string&path,int idx,int side){ifstream in(path);array<int,16> p;for(int k=0;k<=idx;k++)for(int& x:p)if(!(in>>x))abort();array<int,8> q;copy(p.begin()+8*side,p.begin()+8*(side+1),q.begin());return q;}
void generate(const array<int,8>&p,bool canonical,const string&out){prepare(p);auto a=blocks(0,canonical),b=blocks(1,false);cerr<<"blocks "<<a.size()<<' '<<b.size()<<" combinations "<<uint64_t(a.size())*b.size()<<'\n';
 vector<Record> v;auto start=chrono::steady_clock::now();uint64_t tested=0;for(const auto&e:a){for(const auto&o:b)if(compatible(e,o)){v.push_back({hashPair(e,o),codePair(e,o)});}tested+=b.size();}
 cerr<<"survivors "<<v.size()<<" tested "<<tested<<" seconds "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<'\n';
 sort(v.begin(),v.end());ofstream f(out,ios::binary);f.write(reinterpret_cast<const char*>(v.data()),v.size()*sizeof(Record));if(!f)abort();cerr<<"sorted and saved "<<out<<'\n';}
vector<Record> read(const string&p){ifstream f(p,ios::binary|ios::ate);if(!f)abort();auto n=f.tellg();if(n%sizeof(Record))abort();vector<Record> v(n/sizeof(Record));f.seekg(0);f.read(reinterpret_cast<char*>(v.data()),n);if(!f)abort();return v;}
uint64_t directHash(const string&s){array<Row,4> a;for(int t=0;t<76;t++)a[t%4][t%19]=s[t]-'0';uint64_t h=0;for(int j=0;j<4;j++)h+=selfHash(a[j])+edgeHash(a[j],a[(j+1)%4]);for(int j=0;j<2;j++)h+=oppHash(a[j],a[j+2]);return h;}
bool verify(const string&a,const string&b){for(int t=1;t<76;t++){int re=0,im=0;for(const string* s:{&a,&b})for(int j=0;j<76;j++){int q=((*s)[j]-(*s)[(j+t)%76])&3;re+=R[q];im+=I[q];}if(re!=-2||im!=0)return false;}return true;}
void match(const array<int,8>&a,const array<int,8>&b,const string&fa,const string&fb){auto x=read(fa),y=read(fb);uint64_t target=targetHash();uint64_t hits=0;vector<pair<uint64_t,uint64_t>> hitcodes;for(const auto&r:x){uint64_t want=target-r.hash;auto lo=lower_bound(y.begin(),y.end(),Record{want,0});for(auto it=lo;it!=y.end()&&it->hash==want;++it){hits++;hitcodes.emplace_back(r.code,it->code);}}cerr<<"hash hits "<<hits<<'\n';prepare(a);vector<string> A;for(auto [u,v]:hitcodes)A.push_back(decode(u));prepare(b);for(size_t k=0;k<hitcodes.size();k++){auto B=decode(hitcodes[k].second);if(directHash(A[k])+directHash(B)!=target)abort();if(verify(A[k],B)){cout<<"WITNESS\n"<<A[k]<<'\n'<<B<<'\n';return;}}cout<<"No witness among "<<x.size()<<" A and "<<y.size()<<" B spectral candidates; hash hits "<<hits<<'\n';}
int main(int argc,char**argv){init();if(argc<2)return 1;string mode=argv[1];if(mode=="gen"&&argc==6){int idx=stoi(argv[3]),side=stoi(argv[4]);generate(parseProfile(argv[2],idx,side),side==0,argv[5]);}else if(mode=="match"&&argc==6){int idx=stoi(argv[3]);match(parseProfile(argv[2],idx,0),parseProfile(argv[2],idx,1),argv[4],argv[5]);}else return 2;}
