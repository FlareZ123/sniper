#include <algorithm>
#include <array>
#include <cassert>
#include <iostream>
#include <set>
#include <vector>
using namespace std;
int inv[17],pw[17][17];int mod(int x){x%=17;return x<0?x+17:x;}
vector<int> bits(unsigned mask){vector<int>v;for(int z=0;z<17;z++)if(mask>>z&1)v.push_back(z);return v;}
vector<unsigned> orbits(int n){set<unsigned>seen;vector<unsigned>r;for(unsigned M=0;M<(1u<<17);M++)if(__builtin_popcount(M)==n&&!seen.count(M)){r.push_back(M);auto V=bits(M);for(int a=1;a<17;a++)for(int b=0;b<17;b++){unsigned m=0;for(int z:V)m|=1u<<mod(a*z+b);seen.insert(m);}}return r;}
bool fit(const vector<int>&X,const vector<int>&Y,int d){if(d<0){for(int y:Y)if(y)return false;return true;}if((int)X.size()<=d+1)return true;auto v=Y;for(int k=1;k<(int)X.size();k++){for(int i=X.size()-1;i>=k;i--)v[i]=mod((v[i]-v[i-1])*inv[mod(X[i]-X[i-k])]);if(k>d&&v[k])return false;}return true;}
vector<int> interp(const vector<int>&X,const vector<int>&Y,const vector<int>&Z){vector<int>out;for(int z:Z){int v=0;for(int i=0;i<(int)X.size();i++){int s=Y[i];for(int j=0;j<(int)X.size();j++)if(i!=j)s=mod(s*(z-X[j])*inv[mod(X[i]-X[j])]);v+=s;}out.push_back(mod(v));}return out;}
int rows[17]={16640,130,1,1040,8,1,64,1,1,8192,4096,65568,512,4,1,2048,32768};int neg[4]={0,1,3,11},moment[18][16];unsigned M=132015;
int lin(int x,int y,int d){return d==17?mod(x):mod(y-d*x);}
using Row=array<int,17>;
long long rowpass=0,radpass=0,nonunique=0;
bool heavycheck(const vector<int>&U,const vector<int>&rich,const int*w,int root){
 vector<Row> profiles[17][18];for(int d=0;d<18;d++){vector<int> interpvals[8];for(int j=3;j<=7;j++){int m=16-j;vector<int> vals;for(int z:U){int lam=root<0?1:mod(z-root);vals.push_back(moment[d][m]*pw[lam][m]*inv[w[z]]%17);}interpvals[j]=interp(U,vals,rich);}
 for(int i=0;i<(int)rich.size();i++){int z=rich[i];if(find(U.begin(),U.end(),z)!=U.end())continue;int lam=root<0?1:mod(z-root),ex[17]={};for(int a:neg)ex[lin(lam*(a-8),0,d)]++;
 if(M>>d&1){Row row;for(int r=0;r<17;r++)row[r]=2+ex[r];profiles[z][d]={row};continue;}
 int high[17]={};for(int r=0;r<17;r++){for(int j=3;j<=7;j++)high[r]-=interpvals[j][i]*w[z]*pw[r][j];high[r]=mod(high[r]+ex[r]);}
 for(int c2=0;c2<17;c2++)for(int c1=0;c1<17;c1++)for(int c0=0;c0<17;c0++){Row row;int sum=0;bool ok=1;for(int r=0;r<17;r++){int f=mod(high[r]+c0+c1*r+c2*r*r);if(f>14){ok=0;break;}row[r]=f;sum+=f;}if(ok&&sum==38)profiles[z][d].push_back(row);}
 if(profiles[z][d].empty())return false;}}
 ++rowpass;for(int z:rich)if(find(U.begin(),U.end(),z)==U.end()){bool unique=true;for(int d=0;d<18;d++)if(profiles[z][d].size()!=1)unique=false;if(!unique){++nonunique;cerr<<"nonunique z="<<z<<"\n";continue;}for(int x=0;x<17;x++)for(int y=0;y<17;y++){int s=-38;for(int d=0;d<18;d++)s+=profiles[z][d][0][lin(x,y,d)];if(s<0||s>34||s%17)return false;}}
 ++radpass;return true;
}
int main(){for(int i=1;i<17;i++)for(int j=1;j<17;j++)if(i*j%17==1)inv[i]=j;for(int x=0;x<17;x++){pw[x][0]=1;for(int k=1;k<17;k++)pw[x][k]=pw[x][k-1]*x%17;}
 for(int d=0;d<18;d++)for(int m=1;m<=15;m++){int v=0;for(int x=0;x<17;x++)for(int y=0;y<17;y++)if(rows[x]>>y&1)v+=pw[lin(x-8,y,d)][m];for(int x:neg)v-=pw[lin(x-8,0,d)][m];moment[d][m]=mod(v);}int mom[16]={};for(int m=1;m<=15;m++){int v=0;for(int x=0;x<17;x++)for(int y=0;y<17;y++)if(rows[x]>>y&1)v+=pw[mod(y-4*(x-8))][m];for(int x:neg)v-=pw[mod(-4*(x-8))][m];mom[m]=mod(v);}for(int m=1;m<=15;m++)cout<<m<<":"<<mom[m]<<" ";cout<<"\n";assert(mom[9]);
 for(int h=0;h<=2;h++){long long tested=0,passed[16]={};for(unsigned E:orbits(6+h)){auto thin=bits(E);unsigned Z=((1u<<17)-1)^E;auto rich=bits(Z);int w[17]={};for(int z:rich){int v=16;for(int a:thin)v=mod(v*(z-a));w[z]=v;assert(v);}for(unsigned H=Z;;H=(H-1)&Z){if(__builtin_popcount(H)==h){auto U=bits(Z^H);for(int root=-1;root<17;root++){if(root>=0&&(Z^H)>>root&1)continue;++tested;bool ok=true;for(int m=9;m<=15;m++)if(mom[m]){vector<int> vals;for(int z:U){int lam=root<0?1:mod(z-root);vals.push_back(pw[lam][m]*inv[w[z]]%17);}if(!fit(U,vals,m-6-h)){ok=false;break;}passed[m]++;}if(ok&&heavycheck(U,rich,w,root))cout<<"W "<<h<<" "<<E<<" "<<H<<" "<<root<<"\n";}}if(!H)break;}}
 cout<<"rows="<<rowpass<<" radon="<<radpass<<" nonunique="<<nonunique<<" h="<<h<<" tested="<<tested<<" pass=";for(int m=9;m<=15;m++)cout<<m<<":"<<passed[m]<<" ";cout<<"\n";assert(tested==(h==0?343:h==1?6750:37620));assert(passed[9]==(h==2?42:0));}
 assert(rowpass==16&&radpass==0&&nonunique==0);
}
