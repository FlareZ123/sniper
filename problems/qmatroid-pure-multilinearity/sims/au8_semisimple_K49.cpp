// Conditional binary semisimple quartic-square K-linear shortened-pencil obstruction, Agent49.
// Compiled exhaustive enumeration; emits remaining commuting pencil bases.
// GF(16)=F2[x]/(x^4+x+1), alpha=x, R=beta I; beta=2,4,6.
#include <array>
#include <vector>
#include <cstdint>
#include <cstdio>
#include <cassert>
#include <algorithm>
#include <cstdlib>
using namespace std;
using Mask=uint16_t;
int mul(int a,int b){int z=0;while(b){if(b&1)z^=a;b>>=1;a<<=1;if(a&16)a^=0x13;}return z;}
int tr(int a){int r=0;for(int i=0;i<4;i++){r^=a;a=mul(a,a);}assert(r<=1);return r;}
int beta=2, BITS=12, LIM=4096;
struct Mat{int a,b,c,d;};
Mat decode(int v){int a=v&15,b=(v>>4)&15,c=(v>>8)&15;return {a,b,c,a^(v>>12)};}
int ev(int v,int x,int y){auto m=decode(v);return (mul(m.a,x)^mul(m.b,y))|((mul(m.c,x)^mul(m.d,y))<<4);}
int pairing(int w,int v){return tr(mul(w&15,v&15)^mul(w>>4,v>>4));}
int head(int w){int u=w&15,v=w>>4;return mul(2,u)|(mul(2,v)<<4);}
struct Basis{
 array<Mask,14> row{};int r=0;
 Mask red(Mask v)const{for(int j=BITS-1;j>=0;j--)if((v>>j)&1)v^=row[j];return v;}
 bool has(Mask v)const{return red(v)==0;}
 bool add(Mask v){for(int j=BITS-1;j>=0;j--)if((v>>j)&1){if(row[j])v^=row[j];else{row[j]=v;r++;return true;}}return false;}
 vector<Mask> vectors()const{vector<Mask> z{0};for(auto b:row)if(b){int n=z.size();for(int i=0;i<n;i++)z.push_back(z[i]^b);}return z;}
 vector<Mask> kernel()const{vector<Mask> z{0};for(int f=0;f<BITS;f++)if(!row[f]){Mask x=1<<f;for(int j=0;j<BITS;j++)if(row[j]&&__builtin_parity((unsigned)(row[j]&x)))x^=1<<j;int n=z.size();for(int i=0;i<n;i++)z.push_back(z[i]^x);}return z;}
};
struct Pair{Mask a,b;int w;};
array<vector<Pair>,17> pairs;
array<array<Mask,256>,17> maskOf;
array<array<int,16384>,17> lab;
array<array<int,16384>,17> companion;
array<bool,16384> good;
uint64_t nodes[18]{}, full=0, nonsing=0, incidence=0, bijective=0, pass=0, noncommute=0, pruned=0, extensions=0;
array<array<uint8_t,256>,16384> invEv;
uint32_t wedge(int a,int b){uint32_t r=0;int k=0;for(int i=0;i<8;i++)for(int j=i+1;j<8;j++,k++)if((((a>>i)&(b>>j))^((a>>j)&(b>>i)))&1)r|=1u<<k;return r;}
int A(int s){int x=s&15,y=s>>4;return mul(2,x)|(mul(2,y)<<4);}
int R(int s){return mul(beta,s&15)|(mul(beta,s>>4)<<4);}
Mat matmul(Mat X,Mat Y){return {mul(X.a,Y.a)^mul(X.b,Y.c),mul(X.a,Y.b)^mul(X.b,Y.d),mul(X.c,Y.a)^mul(X.d,Y.c),mul(X.c,Y.b)^mul(X.d,Y.d)};}
bool equal(Mat X,Mat Y){return X.a==Y.a&&X.b==Y.b&&X.c==Y.c&&X.d==Y.d;}
Mat inverse(Mat X){int z=mul(X.a,X.d)^mul(X.b,X.c),i=1;while(mul(z,i)!=1)i++;return {mul(i,X.d),mul(i,X.b),mul(i,X.c),mul(i,X.a)};}
int momentWitness(const vector<Mask>& u, int &coordinate){
 // A homogeneous quadratic is determined by values on basis vectors and pair sums.
 for(int s=1;s<256;s++)if(__builtin_popcount((unsigned)s)<=2){
  uint32_t z=0;for(Mask v:u)if(v)z^=wedge(invEv[v][s],invEv[v][A(s)]);
  if(z!=wedge(s,R(s))){coordinate=__builtin_ctz(z^wedge(s,R(s)));return s;}
 }
 return 0;
}
// Necessary condition for partial W: W intersection E_t^*(dual) has dimension <=2;
// if already dimension 2 it must be one of the head planes.
bool compatible(const Basis& B){
 auto v=B.vectors();
 for(int t=0;t<17;t++){
  int count=0; bool hp=false;
  for(Mask m:v)if(m&&lab[t][m]){if(++count>3)return false; if(B.has(companion[t][m]))hp=true;}
  if(count==3&&!hp)return false;
 }
 return true;
}
void check(const Basis& B){
 assert(B.r==BITS-6);full++;
 auto u=B.kernel();assert(u.size()==64);
 for(Mask v:u)if(v&&!good[v])return;
 nonsing++;
 if(!compatible(B))return;
 // In the nonsingular case all 17 eval images have dimension 6, so W intersects
 // each dual eval image in exactly dimension 2. Verify explicitly nonetheless.
 auto v=B.vectors();
 array<bool,17> used{};bool bij=true;
 for(int t=0;t<17;t++){
  int count=0;bool hp=false;int ww=0;
  for(Mask m:v)if(m&&lab[t][m]){count++;if(B.has(companion[t][m])){hp=true;ww=lab[t][m];}}
  if(count!=3||!hp)return;
  int a=ww&15,b=ww>>4,ix=0;if(b){for(int j=0;j<16;j++)if(mul(j,b)==a){ix=j+1;break;}}
  if(used[ix])bij=false;
  used[ix]=true;
 }
 incidence++;
 if(!bij)return;
 bijective++;
 int coordinate=-1;int witness=momentWitness(u,coordinate);
 if(witness)return;
 pass++;
 Mat i0=inverse(decode(u[1]));bool comm=true;
 for(int i=0;i<6;i++)for(int j=i+1;j<6;j++){
  Mat X=matmul(decode(u[1<<i]),i0),Y=matmul(decode(u[1<<j]),i0);
  if(!equal(matmul(X,Y),matmul(Y,X)))comm=false;
 }
 if(!comm)noncommute++;
 printf("SURVIVOR [");for(int i=0;i<6;i++)printf("%s%u",i?", ":"",u[1<<i]);printf("], commuting=%d\n",comm?1:0);
}
void extend(Basis B){
 if(B.r==BITS-6){check(B);return;}
 extensions++;
 // Enumerate all one-dimensional quotient extensions; reduce to free-bit representatives.
 int free=0;for(int i=0;i<BITS;i++)if(!B.row[i])free|=1<<i;
 for(int s=free;s;s=(s-1)&free){Basis C=B;assert(C.add(s));if(compatible(C))extend(C);}
}
void dfs(Basis B,int t){
 nodes[t]++;
 if(B.r==BITS-6){check(B);return;}
 if(t==17){extend(B);return;}
 // If the current constraints already determine this line's head plane,
 // every extension also satisfies it. No branch is needed.
 for(auto p:pairs[t])if(B.has(p.a)&&B.has(p.b)){dfs(B,t+1);return;}
 for(auto p:pairs[t]){
  Basis C=B;C.add(p.a);C.add(p.b);
  if(C.r>BITS-6)continue;
  if(C.r<BITS-6&&!compatible(C)){pruned++;continue;}
  dfs(C,t+1);
 }
}
int main(int argc,char**argv){
 if(argc>1)beta=atoi(argv[1]);
 assert(beta==2||beta==4||beta==6);BITS=(beta==4?14:12);LIM=1<<BITS;
 for(int v=0;v<LIM;v++){auto m=decode(v);good[v]=(mul(m.a,m.d)^mul(m.b,m.c))!=0;if(good[v])for(int x=0;x<256;x++)invEv[v][ev(v,x&15,x>>4)]=x;}
 for(int t=0;t<17;t++){
  int x=t==0?1:t-1,y=t==0?0:1;
  for(int w=1;w<256;w++){
   Mask m=0;for(int j=0;j<BITS;j++)if(pairing(w,ev(1<<j,x,y)))m|=1<<j;
   assert(m&&lab[t][m]==0);lab[t][m]=w;maskOf[t][w]=m;
  }
  for(int w=1;w<256;w++){
   Mask a=maskOf[t][w],b=maskOf[t][head(w)];assert(a&&b&&a!=b);
   pairs[t].push_back({a,b,w});companion[t][a]=b;
  }
 }
 for(auto p:pairs[0]){
  // Upper triangular K-linear conjugations fixing e1 act on dual w=(u,v).
  // For u!=0 normalize v=0; for u=0 rescale v to 1.
  if((p.w&15)&&(p.w>>4))continue;
  if(!(p.w&15)&&(p.w>>4)!=1)continue;
  Basis B;B.add(p.a);B.add(p.b);assert(B.r==2);
  if(compatible(B))dfs(B,1);
 }
 printf("nodes:");for(int t=0;t<18;t++)printf(" %llu",(unsigned long long)nodes[t]);puts("");
 printf("pruned=%llu extensions=%llu full=%llu nonsing=%llu incidence=%llu bijective=%llu moment_pass=%llu noncommuting=%llu\n",(unsigned long long)pruned,(unsigned long long)extensions,(unsigned long long)full,(unsigned long long)nonsing,(unsigned long long)incidence,(unsigned long long)bijective,(unsigned long long)pass,(unsigned long long)noncommute);
 return noncommute?1:0;
}
