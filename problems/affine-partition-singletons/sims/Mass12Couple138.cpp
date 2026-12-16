#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <set>
#include <vector>
using namespace std;
constexpr int p=17;int inv[17],pw[17][17],binom[16][16];
int mod(int x){x%=17;return x<0?x+17:x;}
vector<int> bits(unsigned mask){vector<int>v;for(int z=0;z<17;z++)if(mask>>z&1)v.push_back(z);return v;}
vector<unsigned> orbits(int n){set<unsigned>seen;vector<unsigned>r;for(unsigned M=0;M<(1u<<17);M++)if(__builtin_popcount(M)==n&&!seen.count(M)){r.push_back(M);auto V=bits(M);for(int a=1;a<17;a++)for(int b=0;b<17;b++){unsigned m=0;for(int z:V)m|=1u<<mod(a*z+b);seen.insert(m);}}return r;}
vector<int> interp(const vector<int>&X,const vector<int>&Y,const vector<int>&Z){vector<int>out;for(int z:Z){int v=0;for(int i=0;i<(int)X.size();i++){int s=Y[i];for(int j=0;j<(int)X.size();j++)if(i!=j)s=mod(s*(z-X[j])*inv[mod(X[i]-X[j])]);v+=s;}out.push_back(mod(v));}return out;}
bool fit(const vector<int>&X,const vector<int>&Y,int d){if(d<0){for(int y:Y)if(y)return false;return true;}if((int)X.size()<=d+1)return true; // divided differences
 auto v=Y;for(int k=1;k<(int)X.size();k++){for(int i=X.size()-1;i>=k;i--)v[i]=mod((v[i]-v[i-1])*inv[mod(X[i]-X[i-k])]);if(k>d&&v[k])return false;}return true;}

// Full scalar moment data in every direction for centered dirty shapes.
int rows[2][17]={{65792,4112,257,128,1,32,2,16384,8192,64,1024,8,4,32768,2048,65536,512},{514,513,257,32,65536,32768,64,16384,4,8192,8192,128,4096,8,2048,1024,16}};
int lin(int x,int y,int d){return d==17?mod(x):mod(y-d*x);}
int mom[2][18][16];
int vd[2]={8,13};
void initmom(){for(int type=0;type<2;type++)for(int d=0;d<18;d++)for(int m=1;m<=15;m++){int v=0;for(int x=0;x<17;x++)for(int y=0;y<17;y++)if(rows[type][x]>>y&1)v+=pw[lin(x-1,y-vd[type],d)][m];for(int i=-1;i<=1;i++)v-=pw[lin(i,vd[type]*i,d)][m];mom[type][d][m]=mod(v);}}
long long dirpass[3]={},heavypass[3]={};
bool fullcheck(int h,int type,const vector<int>&U,const vector<int>&rich,unsigned D,const vector<int>&v,const vector<int>&J,const vector<int>&base,const int*w,const int*lam,int k5){
 int u=U.size(),a5=mom[type][5][8];vector<array<int,17>> profiles[17][18];auto testdir=[&](int d,int k,bool heavy){int a=mom[type][d][8];if(!a){if(heavy)for(int z:rich)if(find(U.begin(),U.end(),z)==U.end()){array<int,17> row{};int a=lin(lam[z],vd[type]*lam[z],d);for(int r=0;r<17;r++)row[r]=2+(r==0)+(r==a)+(r==mod(-a));profiles[z][d]={row};}return true;}vector<int> values[16];for(int i=0;i<u;i++){int z=U[i];int B8=mod(a*v[i]*w[z]), B9=mod(k*base[i]*w[z]);int center=mod(B9*inv[mod(9*B8)]);for(int m=8;m<=15;m++){int B=(D>>i&1)?mom[type][d][m]*pw[lam[z]][m]%17:mod(binom[m][8]*B8*pw[center][m-8]);values[m].push_back(B*inv[w[z]]%17);}}
 for(int m=8;m<=15;m++)if(!fit(U,values[m],m-5-h))return false;
 if(!heavy||h==0)return true;
 // Determine signed row coefficients c_j=-B_(16-j) at heavy levels whenever fixed.
 vector<int> coeff[9];for(int j=1;j<=8;j++){int m=16-j,deg=m-5-h;if(deg<u){coeff[j]=interp(U,values[m],rich);}}
 for(int i=0;i<(int)rich.size();i++){int z=rich[i];if(find(U.begin(),U.end(),z)!=U.end())continue;int c[9]={};int unk=0;for(int j=1;j<=8;j++)if(coeff[j].empty()){assert(j==1);unk=1;}else c[j]=mod(-coeff[j][i]*w[z]);bool ok=false;profiles[z][d].clear();
 for(int c1=0;c1<(unk?17:1);c1++){if(unk)c[1]=c1;for(int c0=0;c0<17;c0++){c[0]=c0;int sum=0;bool valid=true;array<int,17> row{};for(int r=0;r<17;r++){int g=0;for(int j=0;j<=8;j++)g+=c[j]*pw[r][j];g=mod(g);int a=lin(lam[z],vd[type]*lam[z],d);int extra=(r==0)+(r==a)+(r==mod(-a));int f=mod(g+extra); // original row <=14 outside U
 if(f>14||f-extra < -3){valid=false;break;}sum+=f;row[r]=f;}
 if(valid&&sum==37){ok=true;profiles[z][d].push_back(row);}}}
 if(!ok)return false;}
 return true;};
 // H9 is zero except h=0, exactly four dirty levels: one vector center coefficient.
 for(int cx=0;cx<(h==0&&__builtin_popcount(D)==4?17:1);cx++){int cy=mod(5*cx+k5*inv[a5]);bool ok=true;for(int d=0;d<18;d++){int k=mod(mom[type][d][8]*lin(cx,cy,d));if(!testdir(d,k,false)){ok=false;break;}}if(!ok)continue;++dirpass[h];bool ok2=true;for(int d=0;d<18;d++){int k=mod(mom[type][d][8]*lin(cx,cy,d));if(!testdir(d,k,true)){ok2=false;break;}}if(ok2){++heavypass[h];bool radon=true;for(int z:rich)if(find(U.begin(),U.end(),z)==U.end()){bool unique=true;for(int d=0;d<18;d++)if(profiles[z][d].size()!=1)unique=false;if(!unique){cerr<<"nonunique heavy\n";continue;}int doubles=0;for(int x=0;x<17;x++)for(int y=0;y<17;y++){int v0=0;for(int d=0;d<18;d++)v0+=profiles[z][d][0][lin(x,y,d)];v0-=37;if(v0<0||v0>34||v0%17)radon=false;else if(v0==34)doubles++;}if(doubles>18)radon=false;}if(radon)return true;}}
 return false;
}
int main(){for(int i=1;i<17;i++)for(int j=1;j<17;j++)if(i*j%17==1)inv[i]=j;for(int x=0;x<17;x++){pw[x][0]=1;for(int k=1;k<17;k++)pw[x][k]=pw[x][k-1]*x%17;}for(int i=0;i<16;i++){binom[i][0]=binom[i][i]=1;for(int j=1;j<i;j++)binom[i][j]=(binom[i-1][j-1]+binom[i-1][j])%17;}
 initmom();
 int moments[2][16]={{0},{0}};moments[0][8]=2;moments[0][10]=5;moments[0][12]=4;moments[0][14]=5;moments[1][8]=15;moments[1][10]=6;moments[1][12]=16;moments[1][14]=10;
 for(int h=0;h<=2;h++){uint64_t cases=0,poly=0,compat=0,sets=0,jpass=0,h9pass=0,final=0;map<int,uint64_t> Dcounts;for(unsigned E:orbits(5+h)){auto thin=bits(E);unsigned Z=((1u<<17)-1)^E;auto rich=bits(Z);int w[17]={};for(int z:rich){int v=16;for(int a:thin)v=mod(v*(z-a));w[z]=v;assert(v);}
 for(unsigned H=Z;;H=(H-1)&Z){if(__builtin_popcount(H)==h){auto U=bits(Z^H);int u=U.size(),deg=3-h;assert(u==12-2*h);for(int root=-1;root<17;root++){++cases;int lam[17];for(int z=0;z<17;z++)lam[z]=root<0?1:mod(z-root);vector<int> target;unsigned usable=0;for(int i=0;i<u;i++){int z=U[i];target.push_back(pw[lam[z]][8]*inv[w[z]]%17);if(lam[z])usable|=1u<<i;}
 set<vector<int>> seen;for(unsigned I=usable;I;I=(I-1)&usable)if(__builtin_popcount(I)==deg+1){vector<int>X,Y;for(int i=0;i<u;i++)if(I>>i&1){X.push_back(U[i]);Y.push_back(target[i]);}auto v=interp(X,Y,U);if(!seen.insert(v).second)continue;++poly;unsigned M=0;bool nz=true;for(int i=0;i<u;i++){if(!v[i])nz=false;if(v[i]==target[i]&&v[i])M|=1u<<i;}if(!nz||__builtin_popcount(M)<4)continue;++compat;
 for(unsigned D=M;D;D=(D-1)&M){int nd=__builtin_popcount(D);if(nd<4)continue;bool cleanok=true;for(int i=0;i<u;i++)if(!(D>>i&1)){int q=mod(v[i]*w[U[i]]);if(q!=8&&q!=9){cleanok=false;break;}}if(!cleanok)continue;++sets;vector<int> J;for(int i=0;i<u;i++){int z=U[i];J.push_back((D>>i&1)?pw[lam[z]][2]*pw[inv[w[z]]][2]%17:0);}if(!fit(U,J,8-2*h))continue;++jpass;Dcounts[nd]++;
 vector<int> H9base;for(int z:U){int v=1;for(int i=0;i<u;i++)if(D>>i&1)v=mod(v*(z-U[i]));H9base.push_back(v);}for(int type=0;type<2;type++){int a=moments[type][8],b=moments[type][10];for(int k=0;k<(nd<=4-h?17:1);k++){vector<int> H10;int center[17];for(int i=0;i<u;i++){int z=U[i];int B8=mod(a*v[i]*w[z]);int B9=mod(k*H9base[i]*w[z]);center[z]=mod(B9*inv[mod(9*B8)]);int B10=mod((a*b*J[i]*pw[w[z]][2]+10*B9*B9)*inv[B8]);H10.push_back(B10*inv[w[z]]%17);}if(!fit(U,H10,5-h))continue;++h9pass;bool ok=true;for(int m=11;m<=15;m++){vector<int> vals;for(int i=0;i<u;i++){int z=U[i],v0=0;if(D>>i&1)v0=moments[type][m]*pw[lam[z]][m]%17;else v0=mod(binom[m][8]*a*v[i]*w[z]*pw[center[z]][m-8]);vals.push_back(v0*inv[w[z]]%17);}if(!fit(U,vals,m-5-h)){ok=false;break;}}if(ok&&fullcheck(h,type,U,rich,D,v,J,H9base,w,lam,k)){++final;cout<<"W h="<<h<<" E="<<E<<" H="<<H<<" root="<<root<<" D="<<D<<" type="<<type<<" k="<<k<<"\n";}}}
 }
 }
 }}if(!H)break;}
 }cout<<"dirpass="<<dirpass[h]<<" heavypass="<<heavypass[h]<<" h="<<h<<" cases="<<cases<<" H8="<<poly<<" compatible="<<compat<<" dirtysets="<<sets<<" J="<<jpass<<" H10="<<h9pass<<" final="<<final<<" hist=";for(auto [k,v]:Dcounts)cout<<k<<":"<<v<<" ";cout<<"\n";assert(final==0);if(h==2)assert(dirpass[h]==72&&heavypass[h]==18);}
}
