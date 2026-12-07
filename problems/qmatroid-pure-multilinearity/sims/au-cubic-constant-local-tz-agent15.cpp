// Exact local obstruction test for constant-label cubic heads at q=2.
// F8 = F2[z]/(z^3+z+1). All F2-linear maps K->K are encoded by
// their three column images (9 bits). A 7-variable linear system
// represents avoidance of all scalar-ground singular pairs.
#include <array>
#include <cstdint>
#include <cstdio>
#include <vector>
using namespace std;
int mul[8][8], tr[8], inv[8];
int eval(int M,int x){int y=0;for(int i=0;i<3;i++)if(x>>i&1)y^=(M>>(3*i))&7;return y;}
int forb[64], val[64], solg[6];
long long testedSystems=0;
bool complete(int k,int mask){
 if(k==6)return true;
 for(int z=0;z<8;z++)if(tr[z]==((mask>>k)&1)){
  bool ok=true;int top=1<<k;
  for(int x=0;x<top;x++){val[x+top]=val[x]^z;if(val[x+top]==forb[x+top]){ok=false;break;}}
  if(ok){solg[k]=z;if(complete(k+1,mask))return true;}
 }
 return false;
}
int power(int x,int a){int r=1;while(a--){r=mul[r][x];}return r;}
int main(){
 for(int x=0;x<8;x++)for(int y=0;y<8;y++){
  int a=x,b=y,r=0;while(b){if(b&1)r^=a;b>>=1;a<<=1;if(a&8)a^=11;}mul[x][y]=r;
 }
 for(int x=0;x<8;x++){tr[x]=x^power(x,2)^power(x,4);if(tr[x]>1)return 2;if(x)for(int y=1;y<8;y++)if(mul[x][y]==1)inv[x]=y;}
 int scattered=0,monomial=0;
 for(int M=0;M<512;M++){
  int slopes=0;for(int c=1;c<8;c++)slopes|=1<<mul[eval(M,c)][inv[c]];
  if(__builtin_popcount((unsigned)slopes)!=7)continue;scattered++;
  bool ok=false;for(int a=0;a<8;a++)for(int b=1;b<8;b++)for(int r:{2,4}){
   bool yes=true;for(int c=0;c<8;c++)if(eval(M,c)!=(mul[a][c]^mul[b][power(c,r)]))yes=false;
   if(yes)ok=true;
  }if(!ok){printf("unexpected scattered map %d\n",M);return 3;}monomial++;
 }
 printf("scattered maps %d, normalized monomial %d\n",scattered,monomial);
 if(scattered!=112||monomial!=112)return 5;
 vector<int> gl;for(int M=0;M<512;M++){bool ok=true;for(int x=1;x<8;x++)if(!eval(M,x))ok=false;if(ok)gl.push_back(M);}
 printf("GL3(F2) %zu\n",gl.size());
 for(int r:{2,4}){
  // witness[c][z] chooses d such that d^r + y_c*d = z, or -1.
  int y[8]={}, witness[8][8];for(int c=1;c<8;c++){
   y[c]=mul[power(c,r)][inv[c]];
   for(int z=0;z<8;z++)witness[c][z]=-1;
   for(int d=0;d<8;d++)witness[c][power(d,r)^mul[y[c]][d]]=d;
  }
  uint64_t checked=0,consistent=0,solutions=0,completed=0,tracezero=0;int firstG=0,firstH=0,firstb=0;unsigned firstsys[7]={};
  for(int G:gl)for(int H=0;H<512;H++)for(int b=0;b<8;b++){
   checked++;unsigned piv[7]={};bool bad=false;
   for(int c=1;c<8&&!bad;c++)for(int x=0;x<8&&!bad;x++){
    if(tr[mul[c][x]])continue;
    int z=b^eval(G,x)^eval(H,y[c]),d=witness[c][z];if(d<0)continue;
    // Avoidance requires bit 1, not 0, in the first component modulo H.
    unsigned row=(unsigned)(x|(y[c]<<3)|64|((1^tr[mul[d][x]])<<7));
    for(int k=0;k<7;k++)if(row>>k&1){if(piv[k])row^=piv[k];else{piv[k]=row;row=0;break;}}
    if(row==128)bad=true;
   }
   if(!bad){if(!consistent){firstG=G;firstH=H;firstb=b;for(int i=0;i<7;i++)firstsys[i]=piv[i];}consistent++;
    for(int x=0;x<64;x++){int a=x&7,y0=x>>3;forb[x]=y0?mul[mul[a][inv[y0]]][eval(G,a)^eval(H,y0)]:-1;}
    for(int mask=0;mask<128;mask++){
     bool ok=true;for(int k=0;k<7;k++)if(piv[k]&&(__builtin_parity((unsigned)(piv[k]&mask))!=int(piv[k]>>7))){ok=false;break;}if(!ok)continue;
     solutions++;
     bool tz=false;for(int z=0;z<8;z++){
      bool all=true;for(int y0:{1,2,4}){int a=mul[z][y0],x=a|(y0<<3);if(__builtin_parity((unsigned)(x&mask))!=tr[mul[z][eval(G,a)^eval(H,y0)]]){all=false;break;}}
      if(all){tz=true;break;}
     }if(tz)tracezero++;
     if(complete(0,mask)){
       completed++;if(completed==1){printf("r=%d FIRST completed G=%d H=%d b=%d mask=%d topcols",r,G,H,b,mask);for(int z:solg)printf(" %d",z);puts("");}
     }
    }
   }
  }
  printf("r=%d checked=%llu consistent=%llu",r,(unsigned long long)checked,(unsigned long long)consistent);
  printf(" linear solutions=%llu tracezero=%llu with no K-eigenvectors=%llu",(unsigned long long)solutions,(unsigned long long)tracezero,(unsigned long long)completed);
  if(consistent){printf(" first G=%d H=%d b=%d piv",firstG,firstH,firstb);for(auto p:firstsys)printf(" %u",p);}puts("");
  if(checked!=688128||consistent!=42112||solutions!=42112||tracezero!=solutions||completed!=0)return 6;
 }
}
