#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <vector>
using namespace std;
using A4=array<int,4>; using F=array<int,16>;
int m[8][8],inv[8];
int mul(int a,int b){int c=0;for(;b;b>>=1){if(b&1)c^=a;a<<=1;if(a&8)a^=11;}return c;}
F tab(A4 a){F t{};for(int z=1;z<16;++z){int i=__builtin_ctz(z);t[z]=t[z^(1<<i)]^a[i];}return t;}
A4 companion(int p){return {2,4,8,p^16};}
struct Record{int r,s,z,alpha; A4 beta;};
int dot(A4 a,A4 b){int v=0;for(int j=0;j<4;j++)v^=m[a[j]][b[j]];return v;}
A4 scale(A4 a,int c){for(int &x:a)x=m[x][c];return a;}
A4 add(A4 a,A4 b){for(int j=0;j<4;j++)a[j]^=b[j];return a;}
struct Elim{array<A4,4> row{};int rank=0;void insert(A4 a){for(int j=0;j<4;j++)if(a[j]){if(row[j][j])a=add(a,scale(row[j],a[j]));else{row[j]=scale(a,inv[a[j]]);++rank;return;}}}bool accepts(A4 x)const{for(auto r:row)if(dot(r,x))return false;return true;}};
int main(){for(int a=0;a<8;a++)for(int b=0;b<8;b++){m[a][b]=mul(a,b);if(m[a][b]==1)inv[a]=b;}
// Check all nonsingular H pencils after fixing a scalar; every b is scalar.
for(int a=2;a<8;a++){int cnt=0;for(int code=0;code<512;code++){array<int,3>b{code&7,(code>>3)&7,(code>>6)&7};bool ok=true;for(int z=1;z<8;z++){int bz=0;for(int j=0;j<3;j++)if(z>>j&1)bz^=b[j];if(bz==0||bz==z||bz==m[a][z]||bz==m[a^1][z]){ok=false;break;}}if(ok){++cnt;for(int j=0;j<3;j++)assert(b[j]==m[b[0]][1<<j]);}}assert(cnt==4);}
vector<pair<int,A4>> heads{{19,companion(19)},{25,companion(25)},{31,companion(31)},{21,companion(21)},{707,{2,3,8,12}}};
uint64_t total=0,pass=0,nonzero=0;for(auto [tag,ac]:heads){auto a=tab(ac);for(int z=1;z<16;z++)assert(a[z]&&a[z]!=z);uint64_t n=0,slopeOK=0;map<int,uint64_t> ranks;uint64_t residual=0,nonzeroResidual=0;int sample=0;for(int bits=0;bits<65536;bits++){A4 bc{bits&15,(bits>>4)&15,(bits>>8)&15,(bits>>12)&15};auto b=tab(bc);bool ok=true;for(int z=1;z<16;z++)if(!b[z]||b[z]==z||b[z]==a[z]||b[z]==(z^a[z])){ok=false;break;}if(!ok)continue;n++;
array<F,8> R{},RI{}; for(int r=1;r<8;r++)for(int z=0;z<16;z++){R[r][z]=((r&1)?z:0)^((r&2)?a[z]:0)^((r&4)?b[z]:0);RI[r][R[r][z]]=z;}
// Quotient support hyperplanes: their masks must be pairwise distinct.
array<int,16> masks{};for(int z=1;z<16;z++){for(int r=1;r<8;r++)masks[z]|=1<<R[r][z];for(int y=1;y<z;y++)assert(masks[y]!=masks[z]);}
Elim eq;vector<array<Record,3>> equal;
for(int x=1;x<16&&ok;x++)for(int y=x+1;y<16&&ok;y++){
 array<Record,3> rs;int k=0;
 for(int r=1;r<8;r++) {int z=RI[r][x]; for(int s=1;s<8;s++)if(R[s][z]==y){assert(k<3);int al=m[s][inv[r]];int c=((s&4)?1:0)^((r&4)?al:0);A4 beta{};for(int j=0;j<4;j++)if(z>>j&1)beta[j]=c;rs[k++]={r,s,z,al,beta};}}
 assert(k==3);auto [p,q,t]=rs;int c=p.alpha^q.alpha,d=p.alpha^t.alpha;
 if(c==0&&d==0)equal.push_back(rs);
 else if(c==0||d==0||c==d)ok=false;
 else eq.insert(add(scale(add(p.beta,t.beta),c),scale(add(p.beta,q.beta),d)));
}
if(!ok)continue;slopeOK++;ranks[eq.rank]++;for(int code=0;code<4096;code++){A4 x{code&7,(code>>3)&7,(code>>6)&7,(code>>9)&7};if(!eq.accepts(x))continue;bool good=true;for(auto rs:equal){int p=dot(rs[0].beta,x),q=dot(rs[1].beta,x),t=dot(rs[2].beta,x);if((p==q)+(p==t)+(q==t)==1){good=false;break;}}if(good){residual++;if(code){nonzeroResidual++;if(!sample){sample=bits;cerr<<"sample "<<tag<<" b="<<bits<<" B="<<code<<" rank="<<eq.rank<<"\n";}}}}
}
cout<<"a="<<tag<<" pencils="<<n<<" slopeOK="<<slopeOK<<" ranks=";for(auto [k,v]:ranks)cout<<k<<":"<<v<<",";cout<<" B_solutions="<<residual<<" nonzero="<<nonzeroResidual<<"\n";total+=n;pass+=slopeOK;nonzero+=nonzeroResidual;
}cout<<"TOTAL pencils="<<total<<" slopeOK="<<pass<<" nonzero="<<nonzero<<"\n";}
