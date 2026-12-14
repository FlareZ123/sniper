#include <array>
#include <vector>
#include <iostream>
#include <cassert>
#include <map>
using namespace std;
using Q=array<int,4>; // a,b,c,d, q_j(1,t)=a+b*t+c*t^(2^j)+d*t^(2^j+1)
int M[16][16],iv[16],pw[16][16],tr[16];
int mul(int a,int b){int z=0;while(b){if(b&1)z^=a;b>>=1;a<<=1;if(a&16)a^=19;}return z;}
int ev(Q q,int j,int t){if(t==16)return q[3];return q[0]^M[q[1]][t]^M[q[2]][pw[t][1<<j]]^M[q[3]][pw[t][(1<<j)+1]];}
int rank8(array<int,8> xs){int p[8]={},r=0;for(int x:xs)while(x){int i=31-__builtin_clz((unsigned)x);if(p[i])x^=p[i];else{p[i]=x;r++;break;}}return r;}
int evlin(Q co,int x){int z=0;for(int j=0;j<4;j++)z^=M[co[j]][pw[x][1<<j]];return z;}
int main(){for(int a=0;a<16;a++)for(int b=0;b<16;b++)M[a][b]=mul(a,b);for(int a=0;a<16;a++){pw[a][0]=1;for(int j=1;j<16;j++)pw[a][j]=M[pw[a][j-1]][a];if(a){assert(pw[a][15]==1);iv[a]=pw[a][14];}tr[a]=a^pw[a][2]^pw[a][4]^pw[a][8];assert(tr[a]<2);}
// u0=d0=1, slope t=2 has degree four. q0 needs only three independent values.
long long tested=0,allrank[18]={},noinv[18]={},full[18]={};bool printed[18]={};map<array<int,9>,int> profiles;int T=2;
for(int ui=1;ui<16;ui++)for(int u1=1;u1<16;u1++){
 Q q0={1,1^ui^u1,0,ui};int ut=ev(q0,0,T);if(!ut)continue;
 for(int di=1;di<16;di++)for(int d1=1;d1<16;d1++)for(int dt=1;dt<16;dt++){
  Q q[4]={q0};tested++;
  for(int j=1;j<4;j++){int n=(1<<j)-1,di0=M[ui][pw[di][n]],d10=M[u1][pw[d1][n]],dt0=M[ut][pw[dt][n]];int sum=d10^1^di0;int c=M[dt0^1^M[di0][pw[T][(1<<j)+1]]^M[sum][T]][iv[pw[T][1<<j]^T]];q[j]={1,sum^c,c,di0};assert(ev(q[j],j,1)==d10&&ev(q[j],j,T)==dt0);}
  int cnt=0,invlines=0;int mask=0;Q vals[17];
  for(int t=0;t<=16;t++){Q z;for(int j=0;j<4;j++)z[j]=ev(q[j],j,t);vals[t]=z;bool ok=false;if(z[0]&&z[1]){int d=M[z[1]][iv[z[0]]];ok=z[2]==M[z[0]][pw[d][3]]&&z[3]==M[z[0]][pw[d][7]];}if(ok){cnt++;mask|=1<<t;}else if(!(z[0]|z[1]|z[2]|z[3]))invlines++;}
  assert(cnt>=4);allrank[cnt]++;if(invlines)continue;noinv[cnt]++;if(cnt<6)continue;
  // Reconstruct A_j from q_j, choosing common scalar coefficient A_0(1,1)=0.
  // q0 middle coefficient is A0(1,1)+A0(2,2), hence A0(2,2)=q0[1].
  // For finite slopes, x is first coordinate, so aligned eigenvalue equals W_1(x,tx)/x.
  int singular=0;for(int t=0;t<=16;t++)for(int x=1;x<16;x++)if(evlin(vals[t],x)==0){int w=0;if(t==16){w=M[q0[1]][x];for(int j=1;j<4;j++)w^=M[q[j][2]][pw[x][1<<j]];}else{int tx=M[t][x];w=M[q0[3]][tx];for(int j=1;j<4;j++)w^=M[q[j][1]][pw[x][1<<j]]^M[q[j][3]][pw[tx][1<<j]];}singular|=1<<M[w][iv[x]];}
  int good=65535^singular;int af=0;for(int a=1;a<16;a++)for(int b=0;b<2;b++){int h=0;for(int x=0;x<16;x++)if(tr[M[a][x]]==b)h|=1<<x;if((h&good)==h)af++;}
  if(af){assert(af==1&&cnt==6);full[cnt]++;array<int,9> prof{};int good2=0;
  for(int l=0;l<16;l++){array<int,8> xs{};for(int k=0;k<8;k++){int x=(1<<k)&15,y=(1<<k)>>4;int v=M[q0[3]][y]^M[l][x],w=M[q0[0]][x]^M[q0[1]^l][y];for(int j=1;j<4;j++){v^=M[q[j][1]][pw[x][1<<j]]^M[q[j][3]][pw[y][1<<j]];w^=M[q[j][0]][pw[x][1<<j]]^M[q[j][2]][pw[y][1<<j]];}xs[k]=v|(w<<4);}int r=rank8(xs);prof[r]++;if(r==8)good2|=1<<l;}
  assert(good2==good);profiles[prof]++;if(!printed[cnt]){printed[cnt]=true;cout<<"witness "<<cnt<<" ui,u1,di,d1,dt "<<ui<<","<<u1<<","<<di<<","<<d1<<","<<dt<<" rank1 mask "<<mask<<" good "<<good<<" affine spaces "<<af<<"\n";for(int j=0;j<4;j++){cout<<"q"<<j;for(int v:q[j])cout<<" "<<v;cout<<"\n";}}}
 }
}
assert(tested==712125&&allrank[4]==672344&&allrank[5]==28796&&allrank[6]==10816&&allrank[15]==156&&allrank[16]==13);assert(noinv[4]==672070&&noinv[5]==28796&&noinv[6]==10816&&full[6]==24);for(auto [pr,n]:profiles){cout<<"shift-rank profile ";for(int j=0;j<=8;j++)if(pr[j])cout<<j<<":"<<pr[j]<<" ";cout<<"count "<<n<<"\n";}assert(profiles.size()==2);array<int,9> prA{};prA[2]=1;prA[6]=4;prA[8]=11;array<int,9> prB{};prB[4]=2;prB[6]=6;prB[8]=8;assert(profiles[prA]==16&&profiles[prB]==8);
cout<<"tested "<<tested<<"\n";for(int k=4;k<=17;k++)if(allrank[k])cout<<k<<" all "<<allrank[k]<<" no invariant "<<noinv[k]<<" affine pass (tested only k>=6) "<<full[k]<<"\n";
}
