#include <array>
#include <vector>
#include <iostream>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <set>
using namespace std;
using A3=array<int,3>; using B4=array<int,4>;
int mul[16][16],iv[16];
int raw(int a,int b){int r=0;while(b){if(b&1)r^=a;b>>=1;a<<=1;if(a&16)a^=19;}return r;}
int par(int x){return __builtin_parity((unsigned)x);}
int pack(A3 a){return a[0]|a[1]<<4|a[2]<<8;}
A3 unpack(int a){return {a&15,(a>>4)&15,(a>>8)&15};}
int smul(int a,int x){A3 v=unpack(a);for(int&y:v)y=mul[y][x];return pack(v);}
A3 cross(A3 a,A3 b){return {mul[a[1]][b[2]]^mul[a[2]][b[1]],mul[a[2]][b[0]]^mul[a[0]][b[2]],mul[a[0]][b[1]]^mul[a[1]][b[0]]};}
int dot(A3 a,A3 b){return mul[a[0]][b[0]]^mul[a[1]][b[1]]^mul[a[2]][b[2]];}
A3 decomp(int w,int a,int b,int c){A3 v=unpack(w),x=unpack(a),y=unpack(b),z=unpack(c);int d=dot(x,cross(y,z));assert(d);return {mul[dot(v,cross(y,z))][iv[d]],mul[dot(v,cross(z,x))][iv[d]],mul[dot(v,cross(x,y))][iv[d]]};}
int maskterm(int i,int x){return i<3?(x<<(4*i)):0;}
struct Pair {int i,j,k;B4 I;array<int,4> dep;array<int,16> depmask;array<array<int,16>,7> qlo,qmask;};
vector<Pair> pairs;vector<array<int,3>> planes; int H[6];
// Precompute the binary lift-functional masks and quotient coordinates for every split.
void setup(){pairs.clear();for(int i=0;i<6;i++)for(int j=i+1;j<6;j++){Pair p{};p.i=i;p.j=j;int n=0;for(int l=0;l<6;l++)if(l!=i&&l!=j)p.I[n++]=l;p.k=p.I[0];auto I=p.I;
 A3 a=decomp(H[I[3]],H[I[0]],H[I[1]],H[I[2]]);p.dep={a[0],a[1],a[2],1};for(int c:p.dep)assert(c);
 for(int x=0;x<16;x++){int mask=0;for(int k=0;k<4;k++)mask^=maskterm(I[k],mul[p.dep[k]][x]);p.depmask[x]=mask;}
 const int split[7]={1,2,4,8,3,5,9};
 for(int s=0;s<7;s++)for(int x=0;x<16;x++){int w=0,mask=0;for(int a=0;a<4;a++)if(split[s]>>a&1){int c=mul[p.dep[a]][x];w^=smul(H[I[a]],c);mask^=maskterm(I[a],c);}A3 v=decomp(w,H[i],H[j],H[p.k]);p.qlo[s][x]=v[2];p.qmask[s][x]=mask^maskterm(i,v[0])^maskterm(j,v[1]);}
 pairs.push_back(p);
 }}
int det3(int a,int b,int c){return dot(unpack(a),cross(unpack(b),unpack(c)));}
int normpoint(A3 a){int p=0;while(p<3&&!a[p])p++;assert(p<3);int c=iv[a[p]];for(int &x:a)x=mul[x][c];return pack(a);}
int code(int a,int b){return a|(b<<12);}
array<int,6> fromcode(int k){return {1,16,256,273,k&4095,k>>12};}
bool goodarc(array<int,6> h){for(int i=0;i<6;i++)for(int j=i+1;j<6;j++)for(int k=j+1;k<6;k++)if(!det3(h[i],h[j],h[k]))return false;for(int i=1;i<6;i++)for(int j=1;j<6;j++)if(j!=i)for(int k=j+1;k<6;k++)if(k!=i){int u=-1,v=-1;for(int l=1;l<6;l++)if(l!=i&&l!=j&&l!=k){if(u<0)u=l;else v=l;}assert(u>=0&&v>=0);if(!dot(cross(unpack(h[0]),unpack(h[i])),cross(cross(unpack(h[j]),unpack(h[k])),cross(unpack(h[u]),unpack(h[v])))))return false;}return true;}
set<int> orbit(array<int,6> h){set<int> out;array<int,6> p{0,1,2,3,4,5};do{A3 d=decomp(h[p[3]],h[p[0]],h[p[1]],h[p[2]]),a=decomp(h[p[4]],h[p[0]],h[p[1]],h[p[2]]),b=decomp(h[p[5]],h[p[0]],h[p[1]],h[p[2]]);for(int i=0;i<3;i++){assert(d[i]);a[i]=mul[a[i]][iv[d[i]]];b[i]=mul[b[i]][iv[d[i]]];}int A=normpoint(a),B=normpoint(b);for(int f=0;f<4;f++){out.insert(code(A,B));A3 a=unpack(A),b=unpack(B);for(int i=0;i<3;i++){a[i]=mul[a[i]][a[i]];b[i]=mul[b[i]][b[i]];}A=pack(a);B=pack(b);}}while(next_permutation(p.begin(),p.end()));return out;}
array<uint64_t,16> hist{};uint64_t full=0,pass=0;
void scan(){setup();for(int lam=0;lam<4096;lam++){bool all=true;int np=0;for(int id=0;id<15;id++){auto&p=pairs[id];uint32_t mask=~1u;int count=0;bool bad=false;for(int x=1;x<16;x++)if(!par(p.depmask[x]&lam)){count++;for(int s=0;s<7;s++){int q=p.qlo[s][x]|(par(p.qmask[s][x]&lam)<<4);if(!q)bad=true;mask&=~(1u<<q);}}if(count!=7||bad){all=false;break;}bool ok=false;for(auto P:planes){uint32_t m=(1u<<P[0])|(1u<<P[1])|(1u<<P[2]);if((m&mask)==m){ok=true;break;}}np+=ok;}if(!all)continue;full++;hist[np]++;if(np==15)pass++;}}
int main(){for(int a=0;a<16;a++)for(int b=0;b<16;b++)mul[a][b]=raw(a,b);for(int a=1;a<16;a++){for(int b=1;b<16;b++)if(mul[a][b]==1)iv[a]=b;assert(iv[a]);}
 for(int a=1;a<32;a++)for(int b=a+1;b<32;b++)if((a^b)>b)planes.push_back({a,b,a^b});assert(planes.size()==155);
 set<int> valid;int arcs=0;for(int a=1;a<16;a++)for(int b=1;b<16;b++)for(int c=1;c<16;c++)for(int d=1;d<16;d++){int k=code(pack({1,a,b}),pack({1,c,d}));auto h=fromcode(k);bool arc=true;for(int i=0;i<6;i++)for(int j=i+1;j<6;j++)for(int l=j+1;l<6;l++)if(!det3(h[i],h[j],h[l]))arc=false;if(arc)arcs++;if(arc&&goodarc(h))valid.insert(k);}
 assert(arcs==24206&&valid.size()==4464);cout<<"arcs="<<arcs<<" no-concurrence="<<valid.size()<<endl;int types=0;while(!valid.empty()){int k=*valid.begin();auto h=fromcode(k);auto orb=orbit(h);for(int a:orb){assert(valid.erase(a)==1);}types++;copy(h.begin(),h.end(),H);uint64_t prev=full;cout<<"type "<<types<<" orbit="<<orb.size()<<" columns";for(int a:h)cout<<' '<<a;cout<<flush;scan();cout<<" full-lifts="<<full-prev<<endl;}
 assert(types==4&&full==5220&&pass==0);cout<<"types="<<types<<" full="<<full<<" pass="<<pass<<" hist";for(int k=0;k<=15;k++)if(hist[k])cout<<' '<<k<<':'<<hist[k];cout<<endl;}
