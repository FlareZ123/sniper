// Complete GF16 five-or-six slope normalization, including GF4 sublines.
#include <array>
#include <vector>
#include <iostream>
#include <cassert>
#include <map>
#include <set>
using namespace std;using Q=array<int,4>;using V=array<int,8>;
int M[16][16],iv[16],pw[16][16],tr[16];
int mul(int a,int b){int z=0;while(b){if(b&1)z^=a;b>>=1;a<<=1;if(a&16)a^=19;}return z;}
int ev(Q q,int j,int t){if(t==16)return q[3];return q[0]^M[q[1]][t]^M[q[2]][pw[t][1<<j]]^M[q[3]][pw[t][(1<<j)+1]];}
int rk(vector<int> xs){int p[8]={},r=0;for(int x:xs)while(x){int i=31-__builtin_clz((unsigned)x);if(p[i])x^=p[i];else{p[i]=x;r++;break;}}return r;}
int evlin(Q co,int x){int z=0;for(int j=0;j<4;j++)z^=M[co[j]][pw[x][1<<j]];return z;}
int act(Q* q,int z){int x=z&15,y=z>>4;int v=M[q[0][3]][y],w=M[q[0][0]][x]^M[q[0][1]][y];for(int j=1;j<4;j++){v^=M[q[j][1]][pw[x][1<<j]]^M[q[j][3]][pw[y][1<<j]];w^=M[q[j][0]][pw[x][1<<j]]^M[q[j][2]][pw[y][1<<j]];}return v|(w<<4);}
int scalar(int l,int z){return M[l][z&15]|(M[l][z>>4]<<4);}
int main(){for(int a=0;a<16;a++)for(int b=0;b<16;b++)M[a][b]=mul(a,b);for(int a=0;a<16;a++){pw[a][0]=1;for(int j=1;j<16;j++)pw[a][j]=M[pw[a][j-1]][a];if(a){assert(pw[a][15]==1);iv[a]=pw[a][14];}tr[a]=a^pw[a][2]^pw[a][4]^pw[a][8];assert(tr[a]<2);}
 for(int T:{2,6}){long long passed=0,tuples=0,coefs=0,eligible=0,fives=0,sixes=0;for(int ui=1;ui<16;ui++)for(int u1=1;u1<16;u1++){
 Q q0={1,1^ui^u1,0,ui};int ut=ev(q0,0,T);if(!ut)continue;
 for(int di=1;di<16;di++)for(int d1=1;d1<16;d1++)for(int dt=1;dt<16;dt++){
  tuples++;Q q[4]={q0};bool consistent=true;for(int j=1;j<4;j++){int n=(1<<j)-1,di0=M[ui][pw[di][n]],d10=M[u1][pw[d1][n]],dt0=M[ut][pw[dt][n]];int sum=d10^1^di0;int rhs=dt0^1^M[di0][pw[T][(1<<j)+1]]^M[sum][T],den=pw[T][1<<j]^T;int c=0;if(!den){assert(j==2);if(rhs){consistent=false;break;}}else c=M[rhs][iv[den]];q[j]={1,sum^c,c,di0};}if(!consistent)continue;for(int c=0;c<(T==6?16:1);c++){if(T==6){q[2][1]^=q[2][2]^c;q[2][2]=c;}coefs++;
  int cnt=0,invlines=0,mask=0;Q vals[17];array<int,5> defect{};
  for(int t=0;t<=16;t++){Q z;for(int j=0;j<4;j++)z[j]=ev(q[j],j,t);vals[t]=z;bool ok=false;if(z[0]&&z[1]){int d=M[z[1]][iv[z[0]]];ok=z[2]==M[z[0]][pw[d][3]]&&z[3]==M[z[0]][pw[d][7]];}if(ok){cnt++;mask|=1<<t;}else if(!(z[0]|z[1]|z[2]|z[3]))invlines++;}
  if(invlines||cnt<5||(T==6&&!(mask>>7&1)))continue;eligible++;if(cnt==5)fives++;else if(cnt==6)sixes++;else assert(false);
  int singular=0;for(int t=0;t<=16;t++)for(int x=1;x<16;x++)if(evlin(vals[t],x)==0){int z=t==16?x<<4:x|(M[t][x]<<4),w=act(q,z);singular|=1<<M[(t==16?w>>4:w&15)][iv[x]];}
  int good=65535^singular,aa=0,bb=0;for(int a=1;a<16;a++)for(int b=0;b<2;b++){int h=0;for(int x=0;x<16;x++)if(tr[M[a][x]]==b)h|=1<<x;if((h&good)==h){assert(!aa);aa=a;bb=b;}}
  if(!aa)continue;passed++;assert(cnt==6&&T==2);for(int t=0;t<=16;t++){vector<int> xs;for(int j=0;j<4;j++)xs.push_back(evlin(vals[t],1<<j));defect[rk(xs)]++;}cout<<"tuple "<<ui<<" "<<u1<<" "<<di<<" "<<d1<<" "<<dt<<" a,b "<<aa<<" "<<bb<<" mask "<<mask<<" defects";for(int v:defect)cout<<" "<<v;cout<<" shifts";for(int l=0;l<16;l++)if(!(good>>l&1)){vector<int> v;for(int i=0;i<8;i++)v.push_back(act(q,1<<i)^scalar(l,1<<i));cout<<" "<<l<<":"<<rk(v);}cout<<" Fcols";for(int i=0;i<8;i++)cout<<" "<<act(q,1<<i);cout<<"\n";
 }}
 }cerr<<"T "<<T<<" tuples "<<tuples<<" coefs "<<coefs<<" eligible "<<eligible<<" fives "<<fives<<" sixes "<<sixes<<" passed "<<passed<<"\n";
 assert(tuples==712125);
 if(T==2){assert(coefs==712125&&eligible==39612&&fives==28796&&sixes==10816&&passed==24);}
 else{assert(coefs==739152&&eligible==29424&&fives==27984&&sixes==1440&&passed==0);}
 }
}
