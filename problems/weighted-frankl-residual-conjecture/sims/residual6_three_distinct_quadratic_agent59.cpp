#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;using U=uint32_t;using L=int64_t;
int pc(U x){return __builtin_popcount(x);}int sb(U x){return __builtin_ctz(x);}int last(U x){return 31-__builtin_clz(x);}
template<class F> void en(U inc,U rem,const F& f){if(!rem){f(inc);return;}int x=last(rem);U bit=1u<<x;rem^=bit;if(inc&bit){en(inc,rem,f);return;}en(inc,rem,f);U next=inc|bit;for(U m=inc;m;m&=m-1)next|=1u<<(x&sb(m));en(next,rem,f);}
using Row=array<int,3>;using Mat=array<Row,3>;
bool copo(const Mat&M){for(int i=0;i<3;i++)if(M[i][i]<0)return false;L a=M[0][0],b=M[1][1],c=M[2][2],d=M[0][1]+M[1][0],e=M[0][2]+M[2][0],f=M[1][2]+M[2][1];if((d<0&&d*d>4*a*b)||(e<0&&e*e>4*a*c)||(f<0&&f*f>4*b*c))return false;L A=a+c-e,B=b+c-f,C=d-e-f+2*c,D=e-2*c,E=f-2*c,det=4*A*B-C*C;if(!det)return true;L x=C*E-2*B*D,y=C*D-2*A*E;if(det<0){det=-det;x=-x;y=-y;}if(x<=0||y<=0||x+y>=det)return true;return (__int128)c*det*det+(__int128)D*x*det+(__int128)E*y*det+(__int128)A*x*x+(__int128)B*y*y+(__int128)C*x*y>=0;}
vector<U> fam;
struct DP{int exp[16]{},co[3][16]{};vector<Row> val;vector<Row> min;DP(int i,int pm,int r[]){if(r[i]<0)return;for(int x=0;x<16;x++){int j=r[i];exp[x]=(x&((1<<j)-1))|((x>>j)<<(j+1))|(1<<j);for(int k=0;k<3;k++)co[k][x]=4*(4-(r[k]>=0)-2*pc(exp[x])+2*(r[k]>=0&&(exp[x]>>r[k]&1)))-(i==k);}val.resize(fam.size());min.resize(65536,Row{9999,9999,9999});for(size_t z=0;z<fam.size();z++){U F=fam[z];Row t{};for(U m=F;m;m&=m-1)for(int k=0;k<3;k++)t[k]+=co[k][sb(m)];val[z]=t;min[F]=t;}for(int i=0;i<16;i++)for(int x=0;x<65536;x++)if(x>>i&1)for(int j=0;j<3;j++)min[x][j]=std::min(min[x][j],min[x^(1<<i)][j]);}};
int main(){en(1,65535^1,[&](U F){fam.push_back(F);});assert(fam.size()==4542);for(int pm:{0,1,3,7}){int r[3]={-1,-1,-1},n=0;for(int i=0;i<3;i++)if(pm>>i&1)r[i]=n++;DP dp[3]={{0,pm,r},{1,pm,r},{2,pm,r}};U mandatory=1;for(int j=0;j<5;j++)mandatory|=1u<<(1<<j);uint64_t total=0,bad=0,refnodes=0,fail=0;en(mandatory,~mandatory,[&](U H){++total;U A=0;Row base{};for(U m=H;m;m&=m-1){int x=sb(m);for(int j=0;j<3;j++)base[j]+=4*(6-(r[j]>=0)-2*pc(x)+2*(r[j]>=0&&(x>>r[j]&1)));}for(int x=0;x<32;x++){bool ok=true;for(U m=H;m;m&=m-1)if(!(H>>(x&sb(m))&1)){ok=false;break;}if(ok)A|=1u<<x;}array<U,3> allow{};Mat M{};for(int i=0;i<3;i++){M[i]=base;M[i][i]+=pc(H);if(r[i]>=0){for(int x=0;x<16;x++)if(A>>dp[i].exp[x]&1)allow[i]|=1u<<x;for(int j=0;j<3;j++)M[i][j]+=dp[i].min[allow[i]][j];}}if(copo(M))return;++bad;
 U compat[3][16][3]{};for(int i=0;i<3;i++)if(r[i]>=0)for(int j=0;j<3;j++)if(i!=j&&r[j]>=0)for(int x=0;x<16;x++)for(int y=0;y<16;y++)if(H>>(dp[i].exp[x]&dp[j].exp[y])&1)compat[i][x][j]|=1u<<y;
 auto dfs=[&](auto&&self,int i,Mat m,array<U,3> al)->bool{++refnodes;if(copo(m))return true;if(i==3)return false;if(r[i]<0)return self(self,i+1,m,al);for(size_t z=0;z<fam.size();z++)if(!(fam[z]&~al[i])){Mat mm=m;for(int j=0;j<3;j++)mm[i][j]=base[j]+dp[i].val[z][j]+(i==j?pc(H):0);auto aa=al;for(int j=i+1;j<3;j++)if(r[j]>=0){for(U v=fam[z];v;v&=v-1)aa[j]&=compat[i][sb(v)][j];for(int k=0;k<3;k++)mm[j][k]=base[k]+dp[j].min[aa[j]][k]+(j==k?pc(H):0);}if(!self(self,i+1,mm,aa))return false;}return true;};
 if(!dfs(dfs,0,M,allow)){++fail;if(fail<=5)cout<<"FAIL pm="<<pm<<" H="<<H<<"\n";}
});cout<<"pm="<<pm<<" total="<<total<<" bad="<<bad<<" refnodes="<<refnodes<<" fail="<<fail<<endl;assert(total==1405050&&fail==0);}}
