#include <array>
#include <vector>
#include <set>
#include <algorithm>
#include <iostream>
#include <cassert>
using namespace std;int pw[20]={1};
int add(int a,int b){int z=0,j=0;while(a||b){z+=((a+b)%3)*pw[j++];a/=3;b/=3;}return z;}
int neg(int a){return add(a,a);}int sub(int a,int b){return add(a,neg(b));}
int mul(int a,int b){int r=0;while(b){int d=b%3;if(d)r=add(r,d==1?a:neg(a));b/=3;a*=3;}return r;}
int deg(int a){int r=-1;while(a){a/=3;r++;}return r;}
int remp(int a,int b){int d=deg(b),ld=b/pw[d];assert(b);while(a&&deg(a)>=d){int e=deg(a),q=(a/pw[e]*ld)%3;a=sub(a,mul(q*pw[e-d],b));}return a;}
bool irreducible(int p){int d=deg(p);assert(p/pw[d]==1);for(int j=1;j<=d/2;j++)for(int a=pw[j];a<2*pw[j];a++)if(a%3&&remp(p,a)==0)return false;return true;}
using V=array<int,3>;V scale(int x,V a){return {mul(x,a[0]),mul(x,a[1]),mul(x,a[2])};}V vadd(V a,V b){return {add(a[0],b[0]),add(a[1],b[1]),add(a[2],b[2])};}
int det(V a,V b,V c){int t1=mul(a[0],sub(mul(b[1],c[2]),mul(b[2],c[1])));int t2=mul(a[1],sub(mul(b[0],c[2]),mul(b[2],c[0])));int t3=mul(a[2],sub(mul(b[0],c[1]),mul(b[1],c[0])));return add(sub(t1,t2),t3);}
int main(){for(int i=1;i<20;i++)pw[i]=3*pw[i-1];array<V,6>G={V{1,0,0},V{0,1,0},V{3,9,0},V{0,0,1},V{550,1627,3},V{1628,1414,9}};int count=0,zeros=0,maxd=-1;set<int>ds;for(int i=0;i<6;i++)for(int j=i+1;j<6;j++)for(int l=j+1;l<6;l++){int p[3]={i,j,l};vector<pair<int,int>>pos;for(int r=0;r<3;r++)for(int c=p[r]+1;c<6;c++)if(c!=i&&c!=j&&c!=l)pos.push_back({r,c});for(int z=0;z<pw[pos.size()];z++){array<V,3>v={G[i],G[j],G[l]};for(int a=0;a<(int)pos.size();a++)v[pos[a].first]=vadd(v[pos[a].first],scale(z/pw[a]%3,G[pos[a].second]));int d=det(v[0],v[1],v[2]);bool X=i==0&&j==1&&l==2&&z==0;assert((d==0)==X);count++;if(!d)zeros++;else{maxd=max(maxd,deg(d));ds.insert(d);}}}cout<<"polynomial count="<<count<<" zeros="<<zeros<<" distinct="<<ds.size()<<" maxdegree="<<maxd<<endl;for(int m=7;m<=maxd;m++){int found=0;for(int a=pw[m]+1;a<2*pw[m];a++){if(a%3==0)continue;bool ok=true;for(int d:ds)if(remp(d,a)==0){ok=false;break;}if(!ok)continue;if(!irreducible(a))continue;found=a;break;}if(!found){cout<<"no modulus "<<m<<endl;continue;}cout<<"m="<<m<<" lower="<<found-pw[m]<<" monic="<<found<<endl;for(int d:ds)assert(remp(d,found)!=0);}}
