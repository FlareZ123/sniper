#include <cassert>
#include <cstdio>
#include <vector>
#include <cstdint>
#include <algorithm>
#include <map>
using namespace std; using U=uint64_t;
const int N=64,Q=N*N,poly=0x43;
int mul(int a,int b){int c=0;while(b){if(b&1)c^=a;b>>=1;a<<=1;if(a&N)a^=poly;}return c;}
int pw(int a,int d){int c=1;while(d){if(d&1)c=mul(c,a);a=mul(a,a);d>>=1;}return c;}
int tr(int a){int r=0;for(int i=0;i<6;i++){r^=a;a=mul(a,a);}assert(r==0||r==1);return r;}
int primitive=10;
int blep(int x){auto z=[](int e){return pw(primitive,e);};return pw(x,3)^mul(z(17),pw(x,17)^pw(x,18)^pw(x,20)^pw(x,24))^mul(z(14),mul(z(18),pw(x,9))^mul(z(36),pw(x,18))^mul(z(9),pw(x,36))^pw(x,21)^pw(x,42))^mul(z(14),tr(mul(z(52),pw(x,3))^mul(z(6),pw(x,5))^mul(z(19),pw(x,7))^mul(z(28),pw(x,11))^mul(z(2),pw(x,13)) ));}
int S[N];U D[Q],E[Q];bool inS[Q];
int pop(U x){return __builtin_popcountll(x);}
int ctz(U x){return __builtin_ctzll(x);}
U reduce(U v,U *rows){while(v){int p=ctz(v);if(!rows[p])return v;v^=rows[p];}return 0;}
void run(const char *name,int(*fun)(int)){
 fill(D,D+Q,0);fill(E,E+Q,0);fill(inS,inS+Q,false);
 for(int x=0;x<N;x++){S[x]=(x<<6)|fun(x);inS[S[x]]=true;}
 for(int x=0;x<N;x++)for(int y=x+1;y<N;y++){int d=S[x]^S[y];assert(!D[d]);D[d]=(U(1)<<x)|(U(1)<<y);}
 for(int z=0;z<Q;z++)for(int x=0;x<N;x++)if(D[z^S[x]])E[z]|=U(1)<<x;
 for(int z=0;z<Q;z++)assert((pop(E[z])%2)==1);
 map<int,int>dims;int tried=0,parfails=0;
 for(int h=1;h<Q;h++){if(D[h])continue;U rows[N]={};int rank=0;
  for(int d=1;d<Q;d++){if(d>(d^h)||!D[d]||!D[d^h])continue;U v=reduce(D[d]^D[d^h],rows);if(v){rows[ctz(v)]=v;rank++;}}
  dims[N-rank]++;tried++;
  for(int z=0;z<Q;z++){U v=E[z]^E[z^h];if(inS[z]^inS[z^h])v^=~U(0);if(reduce(v,rows)){parfails++;printf("parity-defect row h%d z%d\n",h,z);break;}}
 }
 printf("%s tested%d parfails%d dims",name,tried,parfails);for(auto [d,k]:dims)printf(" %d:%d",d,k);puts("");
 assert(parfails==0);
}
int gold(int x){return pw(x,3);}
int main(){assert(pw(2,63)==1&&pw(2,21)!=1&&pw(2,9)!=1);assert(pw(2,13)==primitive);run("Gold",gold);run("BLEP",blep);}
