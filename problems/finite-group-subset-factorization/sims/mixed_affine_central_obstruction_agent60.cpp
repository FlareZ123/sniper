#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
using namespace std;
using Mask=__uint128_t;
int mul[128][128],power[127],inv[128],tr[128],xp[128][7];
int gf(int a,int b){int x=0;while(b){if(b&1)x^=a;b>>=1;a<<=1;if(a&128)a^=131;}return x;}
int pc(Mask x){return __builtin_popcountll((uint64_t)x)+__builtin_popcountll((uint64_t)(x>>64));}
Mask bit(int x){return Mask(1)<<x;}
int first(Mask x){assert(x);return (uint64_t)x?__builtin_ctzll((uint64_t)x):64+__builtin_ctzll((uint64_t)(x>>64));}
// Enumerate every affine 3-flat in the complement by an anchor and a basis.
bool flat(Mask comp){
 if(pc(comp)<8)return false;
 for(Mask s=comp;s;s&=s-1){
  int x=first(s);Mask D=0;
  for(Mask t=comp;t;t&=t-1)D|=bit(first(t)^x);
  for(Mask t=D&~bit(0);t;t&=t-1){
   int a=first(t);
   for(Mask u=t&(t-1);u;u&=u-1){
    int b=first(u);if(!(D&bit(a^b)))continue;
    for(Mask v=u&(u-1);v;v&=v-1){
     int c=first(v);if(c==(a^b))continue;
     Mask z=bit(c^a)|bit(c^b)|bit(c^a^b);
     if((D&z)==z)return true;
    }
   }
  }
 }
 return false;
}
int main(){
 for(int a=0;a<128;a++)for(int b=0;b<128;b++)mul[a][b]=gf(a,b);
 power[0]=1;Mask seen=0;
 for(int i=0;i<127;i++){
  if(i)power[i]=mul[power[i-1]][2];
  assert(power[i]&&!(seen&bit(power[i])));seen|=bit(power[i]);
 }
 assert(mul[power[126]][2]==1);
 for(int i=0;i<127;i++){inv[power[i]]=power[(127-i)%127];assert(mul[power[i]][inv[power[i]]]==1);}
 for(int x=0;x<128;x++){
  int y=x;
  for(int r=0;r<7;r++){tr[x]^=y;xp[x][r]=mul[x][y];y=mul[y][y];}
  assert(tr[x]<2);
 }
 // K=(1+T^a)(1+T^b)(1+T^c), T^d f(h)=f(h-d).
 // If b(x)=Tr(x)+w, (Kb)(x)=Tr(C*x), C=prod(1+alpha^-d).
 // K F=(Kb)(x)*x, solved by monomials x^(1+2^r).
 int den[127][7],coef[127];
 for(int d=1;d<127;d++){
  coef[d]=1^power[127-d];
  for(int r=0;r<7;r++)den[d][r]=1^power[(127-(d*((1+(1<<r))%127))%127)%127];
 }
 long long tested=0,fail_small[2]={},fail_flat[2]={},survive[2]={};
 int maxcomp[2]={};long long histogram[2][129]={};
 for(int a=1;a<127;a++)for(int b=a+1;b<127;b++)for(int c=b+1;c<127;c++){
  int J[8]={0,a,b,c,(a+b)%127,(a+c)%127,(b+c)%127,(a+b+c)%127};
  Mask jmask=0;for(int j:J)jmask|=bit(j);if(pc(jmask)!=8)continue;tested++;
  int C=mul[mul[coef[a]][coef[b]]][coef[c]],cf[7],D=C;
  for(int r=0;r<7;r++){
   int Q=mul[mul[den[a][r]][den[b][r]]][den[c][r]];
   assert(Q);cf[r]=mul[D][inv[Q]];D=mul[D][D];
  }
  Mask S[2]={};
  for(int x=1;x<128;x++){
   int F=0;for(int r=0;r<7;r++)F^=mul[cf[r]][xp[x][r]];
   S[tr[x]^1]|=bit(F);
   for(int j:J)S[tr[x]]|=bit(F^mul[power[j]][x]);
   if(S[0]==~Mask(0)&&S[1]==~Mask(0))break;
  }
  for(int w=0;w<2;w++){
   Mask comp=~S[w];int n=pc(comp);histogram[w][n]++;maxcomp[w]=max(maxcomp[w],n);
   if(n<8)fail_small[w]++;else if(!flat(comp))fail_flat[w]++;
   else {survive[w]++;cout<<"SURVIVE "<<a<<' '<<b<<' '<<c<<" w="<<w<<" comp="<<n<<endl;}
  }
 }
 cout<<"tested "<<tested<<endl;
 for(int w=0;w<2;w++){
  cout<<"w="<<w<<" maxcomp="<<maxcomp[w]<<" fail_small="<<fail_small[w]<<" fail_flat="<<fail_flat[w]<<" survive="<<survive[w]<<endl;
  for(int n=0;n<=128;n++)if(histogram[w][n])cout<<n<<":"<<histogram[w][n]<<" ";cout<<endl;
 }
 assert(tested==307440&&fail_small[0]==307384&&fail_flat[0]==56&&fail_small[1]==307440&&survive[0]==0&&survive[1]==0);
 return 0;
}
