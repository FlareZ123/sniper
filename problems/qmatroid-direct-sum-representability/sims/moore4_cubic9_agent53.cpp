// Compile normally for cross-product/Gray-code census.
// Compile with -DELIM for echelon/explicit-assignment census.
#include <array>
#include <vector>
#include <algorithm>
#include <random>
#include <iostream>
#include <cassert>
#include <cstdint>
using namespace std;
constexpr unsigned Q=1<<18,M=Q-1;
unsigned mod,ex[M*2],lg[Q],w,r;
unsigned mul(unsigned a,unsigned b){return a&&b?ex[lg[a]+lg[b]]:0;}
unsigned inv(unsigned a){assert(a);return ex[M-lg[a]];}
unsigned powr(unsigned a,unsigned e){return e?(a?ex[(uint64_t(lg[a])*e)%M]:0):1;}
unsigned sc[4][Q],rt[Q],wt[Q],wrt[Q];
unsigned ef[64],ei[Q],em[64][64],ed[64][64],ec[Q],eF[4];uint64_t ep[64];
struct E3{unsigned a,b,c;};
E3 toE(unsigned x){x=ec[x];return {x&63,(x>>6)&63,x>>12};}
E3 cross(E3 x,E3 y){return {em[x.b][y.c]^em[x.c][y.b],em[x.a][y.c]^em[x.c][y.a],em[x.a][y.b]^em[x.b][y.a]};}
unsigned dot(E3 x,E3 y){return em[x.a][y.a]^em[x.b][y.b]^em[x.c][y.c];}
uint64_t fbits;
#ifndef ELIM
bool goodE(unsigned a,unsigned b,unsigned c,unsigned d){E3 A=toE(a),B=toE(b),C=toE(c),D=toE(d);auto ab=cross(A,B);if(!(ab.a|ab.b|ab.c))return false;unsigned abc=dot(ab,C),abd=dot(ab,D);if(!abc&&!abd)return false;if(!abc){swap(C,D);swap(abc,abd);}unsigned k1=dot(cross(B,C),D),k2=dot(cross(C,A),D),k3=abd;unsigned n1=ed[k1][abc],n2=ed[k2][abc],n3=ed[k3][abc];if(!(fbits>>n1&1))return !((ep[n1]>>n2&1)&&(ep[n1]>>n3&1));if(!(fbits>>n2&1))return !(ep[n2]>>n3&1);return false;}
#else
bool goodE(unsigned a,unsigned b,unsigned c,unsigned d){unsigned x[3][4]={{ec[a]&63,ec[b]&63,ec[c]&63,ec[d]&63},{(ec[a]>>6)&63,(ec[b]>>6)&63,(ec[c]>>6)&63,(ec[d]>>6)&63},{ec[a]>>12,ec[b]>>12,ec[c]>>12,ec[d]>>12}};unsigned p=0;while(p<3&&!x[p][0])p++;if(p==3)return false;for(unsigned i=0;i<4;i++)swap(x[0][i],x[p][i]);unsigned t[4]={1};for(unsigned j=1;j<4;j++){t[j]=ed[x[0][j]][x[0][0]];for(unsigned i=1;i<3;i++)x[i][j]^=em[t[j]][x[i][0]];}if(!x[1][1])for(unsigned j=0;j<4;j++)swap(x[1][j],x[2][j]);if(!x[1][1])return false;unsigned c2=ed[x[1][2]][x[1][1]],d2=ed[x[1][3]][x[1][1]],c3=x[2][2]^em[c2][x[2][1]],d3=x[2][3]^em[d2][x[2][1]];if(!c3){swap(c3,d3);swap(c2,d2);swap(t[2],t[3]);}if(!c3)return false;unsigned n3=ed[d3][c3],n2=d2^em[n3][c2],n1=t[3]^em[n2][t[1]]^em[n3][t[2]];unsigned piv[6]={},rank=0;for(unsigned v:{1u,n1,n2,n3})for(unsigned z:{v,em[eF[2]][v]}){while(z){unsigned k=31-__builtin_clz(z);if(!piv[k]){piv[k]=z;rank++;break;}z^=piv[k];}}return rank==6;}
#endif
bool goodB(unsigned a,unsigned b,unsigned c,unsigned d){unsigned piv[18]={};for(unsigned x:{a,b,c,d})for(unsigned y:{x,wt[x],rt[x],wrt[x]}){while(y){unsigned p=31-__builtin_clz(y);if(!piv[p]){piv[p]=y;break;}y^=piv[p];}if(!y)return false;}return true;}
void init(){for(unsigned p=1;p<Q;p+=2){unsigned x=1,i=0;fill(lg,lg+Q,M);while(i<M&&x&&lg[x]==M){lg[x]=i;ex[i++]=x;x<<=1;if(x&Q)x^=Q|p;}if(i==M&&x==1){mod=p;break;}}assert(mod);copy(ex,ex+M,ex+M);w=ex[M/3];r=ex[M/63];assert(w>1&&r>1&&powr(r,64)==r&&powr(r,4)!=r);for(unsigned i=0;i<Q;i++){sc[1][i]=i;sc[2][i]=wt[i]=mul(w,i);sc[3][i]=i^wt[i];rt[i]=mul(r,i);wrt[i]=mul(w,rt[i]);}for(unsigned i=0;i<64;i++){unsigned x=0;for(unsigned j=0;j<6;j++)if(i>>j&1)x^=powr(r,j);ef[i]=x;ei[x]=i;}for(unsigned i=0;i<64;i++)for(unsigned j=0;j<64;j++){em[i][j]=ei[mul(ef[i],ef[j])];if(j)ed[i][j]=ei[mul(ef[i],inv(ef[j]))];}for(unsigned i=0;i<4;i++){eF[i]=ei[sc[i][1]];fbits|=1ull<<eF[i];}for(unsigned i=0;i<64;i++)for(unsigned j=0;j<4;j++)for(unsigned k=0;k<4;k++)ep[i]|=1ull<<(eF[j]^em[i][eF[k]]);for(unsigned i=0;i<64;i++)for(unsigned j=0;j<64;j++)for(unsigned k=0;k<64;k++){unsigned x=ef[i]^mul(2,ef[j])^mul(4,ef[k]);ec[x]=i|(j<<6)|(k<<12);}for(unsigned i=0;i<Q;i++){E3 e=toE(i);assert(i==(ef[e.a]^mul(2,ef[e.b])^mul(4,ef[e.c])));}cerr<<"mod="<<mod<<" F4 omega="<<w<<" cubic ratio="<<r<<"\n";mt19937 rng(173);for(int i=0;i<10000;i++){array<unsigned,4>a;for(auto& x:a)x=rng()%Q;assert(goodB(a[0],a[1],a[2],a[3])==goodE(a[0],a[1],a[2],a[3]));}}
struct Dir{array<unsigned char,5> c;unsigned p;};vector<Dir> dirs;
void initdirs(){dirs.clear();for(unsigned p=0;p<5;p++){unsigned n=1u<<(2*(4-p));for(unsigned i=0;i<n;i++){Dir x{};x.p=p;x.c[p]=1;for(unsigned j=p+1;j<5;j++)x.c[j]=(i>>(2*(j-p-1)))&3;dirs.push_back(x);}}assert(dirs.size()==341);}
using Vec=array<unsigned,5>;
int score(const Vec&a,const Vec&b,int cutoff=342,bool alt=false){unsigned mat[5][5]={};for(int i=0;i<5;i++)for(int j=i+1;j<5;j++)mat[i][j]=mat[j][i]=mul(a[i],b[j])^mul(a[j],b[i]);int bad=0;for(const Dir& u:dirs){unsigned z[4],k=0;for(unsigned i=0;i<5;i++)if(i!=u.p){unsigned v=mat[u.p][i];for(unsigned j=u.p+1;j<5;j++)v^=sc[u.c[j]][mat[j][i]];z[k++]=v;}if(!(alt?goodB(z[0],z[1],z[2],z[3]):goodE(z[0],z[1],z[2],z[3]))&&++bad>=cutoff)return bad;}return bad;}
uint64_t total=0;uint64_t passed[341]={};Vec a{},b{};unsigned powers[9],frob[Q],ss;
bool check(){unsigned mat[5][5]={};for(int i=0;i<5;i++)for(int j=i+1;j<5;j++)mat[i][j]=mat[j][i]=mul(a[i],b[j])^mul(a[j],b[i]);unsigned k=0;for(const Dir& u:dirs){unsigned z[4],kk=0;for(unsigned i=0;i<5;i++)if(i!=u.p){unsigned v=mat[u.p][i];for(unsigned j=u.p+1;j<5;j++)v^=sc[u.c[j]][mat[j][i]];z[kk++]=v;}if(!goodE(z[0],z[1],z[2],z[3]))return false;passed[k++]++;}assert(score(a,b,342,true)==0);cout<<"WITNESS s="<<ss<<" mod="<<mod<<" r="<<r<<" n="<<total<<" a=";for(auto x:a)cout<<x<<",";cout<<" b=";for(auto x:b)cout<<x<<",";cout<<"\n";return true;}
int main(int argc,char**argv){
 init();initdirs();ss=argc>1?stoul(argv[1]):1;assert(ss<9);
 unsigned l=argc>2?stoul(argv[2]):0,h=argc>3?stoul(argv[3]):35,step=1u<<(2*ss);
 for(unsigned i=0;i<Q;i++)frob[i]=powr(i,step);
 powers[0]=1;for(unsigned i=1;i<9;i++)powers[i]=mul(powers[i-1],2);
 a[0]=1;a[1]=2;b[0]=1;b[1]=frob[2];mt19937 rng(535300);shuffle(dirs.begin(),dirs.end(),rng);
 unsigned idx=0;
 for(unsigned i=0;i<7;i++)for(unsigned j=i+1;j<7;j++)for(unsigned k=j+1;k<7;k++,idx++){
 if(idx<l||idx>=h)continue;
 unsigned piv[3]={i,j,k},all=(1u<<i)|(1u<<j)|(1u<<k);
 vector<pair<unsigned,unsigned>> free;
 for(unsigned row=0;row<3;row++)for(unsigned bit=0;bit<piv[row];bit++)if(!(all>>bit&1))free.push_back({row+2,bit+2});
 for(unsigned row=0;row<3;row++)a[row+2]=powers[piv[row]+2];
#ifndef ELIM
 for(unsigned t=0;t<(1u<<(2*free.size()));t++){
 if(t){unsigned bit=__builtin_ctz(t),digit=bit>>1;auto [row,pos]=free[digit];a[row]^=sc[1u<<(bit&1)][powers[pos]];}
#else
 for(unsigned t=argc>4?stoul(argv[4]):0,end=argc>5?min(stoul(argv[5]),1ul<<(2*free.size())):1u<<(2*free.size());t<end;t++){
 for(unsigned row=0;row<3;row++)a[row+2]=powers[piv[row]+2];
 for(unsigned k=0;k<free.size();k++){auto [row,pos]=free[k];a[row]^=sc[(t>>(2*k))&3][powers[pos]];}
#endif
 for(unsigned row=2;row<5;row++)b[row]=frob[a[row]];total++;if(check())return 0;
 }}
 cout<<"DONE s="<<ss<<" pivots="<<l<<":"<<h<<" total="<<total<<"\n";for(unsigned i=0;i<341;i++)if(passed[i])cout<<i+1<<":"<<passed[i]<<" ";cout<<"\n";
}
