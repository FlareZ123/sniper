// Exhaustive normalized B5 enumeration from an invertible 2-space.
// Distinguished W2 normal forms; output is not yet a full GL4xGL4 orbit list.
#include <array>
#include <vector>
#include <set>
#include <map>
#include <unordered_set>
#include <iostream>
#include <fstream>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <string>
#include <chrono>
using namespace std; using M=uint16_t;
const M I=33825;
int act(M a,int p){int z=0;for(int i=0;i<4;i++)if(p>>i&1)z^=(a>>(4*i))&15;return z;}
M mm(M a,M b){M z=0;for(int i=0;i<4;i++)z|=act(a,(b>>(4*i))&15)<<(4*i);return z;}
M tr(M a){M z=0;for(int i=0;i<4;i++)for(int j=0;j<4;j++)z|=((a>>(4*i+j))&1)<<(4*j+i);return z;}
M outer(int p,int l){M z=0;for(int j=0;j<4;j++)if(p>>j&1)z|=l<<(4*j);return z;}
int dot(int a,int b){return __builtin_parity(a&b);}
int rk[65536],km[65536],lm[65536];M inv[65536];vector<M> GL;
void init(){for(int m=0;m<65536;m++){unsigned im=0;for(int p=0;p<16;p++){int q=act(m,p);im|=1u<<q;if(p&&!q)km[m]|=1<<p;}rk[m]=__builtin_ctz(__builtin_popcount(im));if(rk[m]==4){GL.push_back(m);for(int i=0;i<4;i++)for(int p=1;p<16;p++)if(act(m,p)==(1<<i))inv[m]|=p<<(4*i);}}for(int m=0;m<65536;m++)lm[m]=km[tr(m)];assert(GL.size()==20160);}
vector<M> span(const vector<M>&b){vector<M>s{0};for(M a:b){int n=s.size();for(int i=0;i<n;i++)s.push_back(a^s[i]);}return s;}
M least(M a,const vector<M>&s){M c=a;for(M b:s)c=min(c,M(a^b));return c;}
struct G{M l,r; M operator()(M a)const{return mm(l,mm(a,r));}};
struct State{int r=0,l=0,k=0;};
State state(const vector<M>&s){State t;for(M b:s)if(b){assert(rk[b]>=2&&!(t.r&km[b])&&!(t.l&lm[b]));t.r|=km[b];t.l|=lm[b];t.k+=rk[b]==2;}return t;}
bool extend(const vector<M>&s,M a,State t,int maxk){for(M b:s){M z=a^b;if(rk[z]<2||(t.r&km[z])||(t.l&lm[z]))return false;t.r|=km[z];t.l|=lm[z];t.k+=rk[z]==2;if(t.k>maxk)return false;}return true;}
// All 3-/4-dimensional subspaces of the 5-bit parameter space.
vector<uint32_t> masks3,masks4;
void initmasks(){for(int a=1;a<32;a++)for(int b=a+1;b<32;b++)if(b<(a^b))for(int c=b+1;c<32;c++)if(c<(c^a)&&c<(c^b)&&c<(c^a^b)&&c!=(a^b)){uint32_t m=0;for(int x:{a,b,a^b,c,c^a,c^b,c^a^b})m|=1u<<x;if(__builtin_popcount(m)==7)masks3.push_back(m);}sort(masks3.begin(),masks3.end());masks3.erase(unique(masks3.begin(),masks3.end()),masks3.end());assert(masks3.size()==155);for(int l=1;l<32;l++){uint32_t m=0;for(int p=1;p<32;p++)if(!dot(l,p))m|=1u<<p;masks4.push_back(m);}assert(masks4.size()==31);}
bool has3(uint32_t m){for(uint32_t x:masks3)if((x&m)==x)return true;return false;}
bool has4(uint32_t m){for(uint32_t x:masks4)if((x&m)==x)return true;return false;}
uint32_t invertmask(const vector<M>&s){uint32_t m=0;for(size_t i=1;i<s.size();i++)if(rk[s[i]]==4)m|=1u<<i;return m;}
// Affine equations <row,D>=1 for the already-used kernel and left-kernel points.
struct Aff{bool ok;M origin;vector<M> basis;};
Aff constraints4(const vector<M>&s,State t){vector<uint32_t> rows;for(int p=1;p<16;p++)if(t.r>>p&1){int l0=0;for(int l=1;l<16;l++){bool ok=true;for(M a:s)if(dot(l,act(a,p))){ok=false;break;}if(ok){assert(!l0);l0=l;}}assert(l0);rows.push_back(outer(p,l0)|65536u);}for(int l=1;l<16;l++)if(t.l>>l&1){int p0=0;for(int p=1;p<16;p++){bool ok=true;for(M a:s)if(dot(l,act(a,p))){ok=false;break;}if(ok){assert(!p0);p0=p;}}assert(p0);rows.push_back(outer(p0,l)|65536u);}uint32_t piv[16]={};for(uint32_t a:rows){for(int j=15;j>=0&&(a&65535u);j--)if(a>>j&1){if(piv[j])a^=piv[j];else{piv[j]=a;a=0;break;}}if(a==65536u)return {false,0,{}};}M org=0;vector<M> ret;for(int j=0;j<16;j++)if(piv[j]&&dot(piv[j],org)!=(int)(piv[j]>>16))org^=1<<j;for(int i=0;i<16;i++)if(!piv[i]){M a=1<<i;for(int j=0;j<16;j++)if(piv[j]&&dot(a,piv[j]))a^=1<<j;ret.push_back(a);}for(uint32_t a:rows){assert(dot(a,org)==1);for(M v:ret)assert(!dot(a,v));}assert(ret.size()>=4);return {true,org,ret};}
// Canonical bit-row basis of a subspace, suitable for exact hashing.
array<M,5> key5(const vector<M>&s){M piv[16]={};for(M a:s)for(int j=15;j>=0&&a;j--)if(a>>j&1){if(piv[j])a^=piv[j];else{piv[j]=a;break;}}for(int i=0;i<16;i++)if(piv[i])for(int j=i+1;j<16;j++)if(piv[j]>>i&1)piv[j]^=piv[i];array<M,5> b{};int n=0;for(M a:piv)if(a){assert(n<5);b[n++]=a;}assert(n==5);return b;}
struct KH{size_t operator()(const array<M,5>&b)const{uint64_t x=0x9e3779b97f4a7c15ULL;for(M a:b)x=(x^a)*0xbf58476d1ce4e5b9ULL;return x^(x>>32);}};
int main(int argc,char**argv){assert(argc>=3&&argc<=7);int typ=stoi(argv[1]),maxk=stoi(argv[2]);bool no3=argc>=4&&string(argv[3])=="no3";string output=argc>=5?argv[4]:"";int start=argc>=6?stoi(argv[5]):0,stop=argc>=7?stoi(argv[6]):65536;assert(0<=typ&&typ<5&&0<=maxk&&maxk<=2);init();initmasks();M A=array<M,5>{14402,38978,63554,22594,51250}[typ];assert(rk[A]==4&&rk[A^I]==4);vector<M>s2=span({I,A});vector<G> G2;for(M m:s2)if(m)for(M n:s2)if(n&&n!=m)for(M l:GL){M r=mm(inv[l],m);if(mm(l,mm(A,r))==n)G2.push_back({l,r});}cerr<<"type "<<typ<<" group "<<G2.size()<<"\n";vector<bool>seen3(65536);long long raw3=0,rep3=0,raw4=0,rep4=0,bad4=0,incon=0,tries5=0,valid5=0,with4=0,with3=0;long long count[3]={};map<int,long long> ndims;unordered_set<array<M,5>,KH> exact;ofstream out;if(!output.empty())out.open(output);auto st=chrono::steady_clock::now();for(int ci=1;ci<65536;ci++){M C=ci;if(least(C,s2)!=C||!extend(s2,C,{},maxk))continue;auto s3=span({I,A,C});if(no3&&has3(invertmask(s3)))continue;raw3++;if(seen3[C])continue;rep3++;vector<G> G3;for(G g:G2){M c=least(g(C),s2);seen3[c]=true;if(c==C)G3.push_back(g);}assert(!G3.empty());if(rep3-1<start||rep3-1>=stop)continue;auto t3=state(s3);vector<bool>seen4(65536);for(int di=1;di<65536;di++){M D=di;if(least(D,s3)!=D||!extend(s3,D,t3,maxk))continue;auto s4=span({I,A,C,D});uint32_t m4=invertmask(s4);if(has4(m4)||(no3&&has3(m4))){bad4++;continue;}raw4++;if(seen4[D])continue;rep4++;for(G g:G3)seen4[least(g(D),s3)]=true;auto t4=state(s4);auto a=constraints4(s4,t4);if(!a.ok){incon++;continue;}ndims[a.basis.size()]++;for(M h:span(a.basis)){M E=h^a.origin;if(!E||least(E,s4)!=E)continue;tries5++;if(!extend(s4,E,t4,maxk))continue;auto s5=span({I,A,C,D,E});auto t5=state(s5);assert(t5.r==65534&&t5.l==65534);valid5++;uint32_t m5=invertmask(s5);if(has4(m5)){with4++;continue;}if(has3(m5)){with3++;if(no3)continue;}auto k=key5(s5);if(exact.insert(k).second){count[t5.k]++;if(out){for(M x:k)out<<x<<" ";out<<t5.k<<"\n";}}}}if(rep3%25==0){double sec=chrono::duration<double>(chrono::steady_clock::now()-st).count();cerr<<"at "<<rep3<<" raw4 "<<raw4<<" rep4 "<<rep4<<" valid5 "<<valid5<<" exact "<<exact.size()<<" sec "<<sec<<"\n";}}
cout<<"range "<<start<<" "<<stop<<" type "<<typ<<" maxk "<<maxk<<" no3 "<<no3<<" group "<<G2.size()<<" raw3 "<<raw3<<" rep3 "<<rep3<<" raw4 "<<raw4<<" rep4 "<<rep4<<" bad4 "<<bad4<<" incon "<<incon<<" tries5 "<<tries5<<" valid5 "<<valid5<<" with4 "<<with4<<" with3 "<<with3<<" distinct "<<exact.size()<<" counts "<<count[0]<<" "<<count[1]<<" "<<count[2]<<"\n";for(auto [d,n]:ndims)cout<<"nullspace dim "<<d<<" "<<n<<"\n";}
