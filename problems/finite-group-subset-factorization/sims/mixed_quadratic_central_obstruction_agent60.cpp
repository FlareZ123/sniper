#define main affine_main
#include "mixed_affine_central_obstruction_agent60.cpp"
#undef main
#include <array>
using Triple=array<int,3>;
int expof[128],xpow[128][127],den2[127][127];
int pos(int i){i%=127;if(i<0)i+=127;return i;}
int signnorm(int i){i=pos(i);return min(i,127-i);}
int main(){
 for(int a=0;a<128;a++)for(int b=0;b<128;b++)mul[a][b]=gf(a,b);
 power[0]=1;Mask seen=0;
 for(int i=0;i<127;i++){if(i)power[i]=mul[power[i-1]][2];assert(power[i]&&!(seen&bit(power[i])));seen|=bit(power[i]);expof[power[i]]=i;}
 assert(mul[power[126]][2]==1);
 for(int i=0;i<127;i++)inv[power[i]]=power[(127-i)%127];
 for(int x=0;x<128;x++){int y=x;for(int r=0;r<7;r++){tr[x]^=y;y=mul[y][y];}assert(tr[x]<2);xpow[x][0]=1;for(int e=1;e<127;e++)xpow[x][e]=mul[xpow[x][e-1]][x];}
 for(int d=1;d<127;d++)for(int e=1;e<127;e++)den2[d][e]=1^power[pos(-d*e)];
 long long cubes=0,allcubes=0,cases=0,small[2]={},noflat[2]={},survive[2]={};int maxcomp[2]={};long long hist[2][129]={};
 for(int a=1;a<=63;a++)for(int b=a+1;b<=63;b++)for(int c=b+1;c<=63;c++){
  int J[8]={0,a,b,c,pos(a+b),pos(a+c),pos(b+c),pos(a+b+c)};Mask jm=0;for(int j:J)jm|=bit(j);if(pc(jm)!=8)continue;allcubes++;
  Triple now={a,b,c},best=now;for(int r=1;r<7;r++){Triple t={signnorm(a*(1<<r)),signnorm(b*(1<<r)),signnorm(c*(1<<r))};sort(t.begin(),t.end());best=min(best,t);}if(best!=now)continue;cubes++;
  // Input Tr(coeff*x^e) yields field-valued polynomial K^-1(x K Tr(coeff*x^e)).
  auto solve=[&](int e,int coeff,int *F){int g=mul[mul[den2[a][e]][den2[b][e]]][den2[c][e]];int d=mul[g][coeff];int ep=e;fill(F,F+128,0);for(int r=0;r<7;r++){int p=pos(ep+1);assert(p);int den=mul[mul[den2[a][p]][den2[b][p]]][den2[c][p]];assert(den);int cf=mul[d][inv[den]];for(int x=1;x<128;x++)F[x]^=mul[cf][xpow[x][p]];d=mul[d][d];ep=pos(2*ep);}};
  int FL[7][128];uint8_t BL[7][128],vjx[8][128];for(int l=0;l<7;l++){solve(1,1<<l,FL[l]);for(int x=1;x<128;x++)BL[l][x]=tr[mul[1<<l][x]];}for(int j=0;j<8;j++)for(int x=1;x<128;x++)vjx[j][x]=mul[power[J[j]]][x];
  for(int r=1;r<=3;r++){int e=1+(1<<r),F[128],B[128];solve(e,1,F);for(int x=1;x<128;x++)B[x]=tr[xpow[x][e]];
   for(int i=0;i<128;i++){if(i){int l=__builtin_ctz(i);for(int x=1;x<128;x++){F[x]^=FL[l][x];B[x]^=BL[l][x];}}
    cases++;Mask S[2]={};for(int x=1;x<128;x++){S[B[x]^1]|=bit(F[x]);for(int j=0;j<8;j++)S[B[x]]|=bit(F[x]^vjx[j][x]);if(S[0]==~Mask(0)&&S[1]==~Mask(0))break;}
    for(int w=0;w<2;w++){Mask comp=~S[w];int n=pc(comp);maxcomp[w]=max(maxcomp[w],n);hist[w][n]++;if(n<8)small[w]++;else if(!flat(comp))noflat[w]++;else {survive[w]++;if(survive[w]<=10)cout<<"SURVIVE "<<a<<' '<<b<<' '<<c<<" r="<<r<<" d="<<(i^(i>>1))<<" w="<<w<<" comp="<<n<<endl;}}
   }
  }
 }
 cout<<"signed valid "<<allcubes<<" Frobenius reps "<<cubes<<" cases "<<cases<<endl;
 for(int w=0;w<2;w++){cout<<"w="<<w<<" maxcomp="<<maxcomp[w]<<" fail_small="<<small[w]<<" fail_flat="<<noflat[w]<<" survive="<<survive[w]<<endl;for(int n=0;n<=128;n++)if(hist[w][n])cout<<n<<":"<<hist[w][n]<<" ";cout<<endl;}
 assert(allcubes==38430&&cubes==5490&&cases==2108160&&small[0]==2107752&&small[1]==2107858&&noflat[0]==408&&noflat[1]==302&&survive[0]==0&&survive[1]==0);
}
