#include <array>
#include <vector>
#include <algorithm>
#include <iostream>
#include <cassert>
using namespace std;
using A=array<unsigned short,200>;using Z=array<int,5>;
int perm[10][8][200], sh[2][8][200];
long long tested=0,passed=0;Z row1,row2;
int id(int x,int y,int z){return ((x+5)%5*5+(y+5)%5)*8+(z+8)%8;}
A update(const A& a,int i,int z){A b;auto &p=perm[i][z];for(int j=0;j<200;j++)b[j]=a[j]+a[p[j]];return b;}
bool canonical(Z a){for(int c=0;c<5;c++){Z b,d;for(int x=0;x<5;x++){b[x]=a[(x+c)%5];d[x]=(8-a[(c-x+5)%5])%8;}if(b<a||d<a)return false;}return true;}
void check(const A&a){tested++; // d1=(1,0,1), d2=(2,0,2t+1) mod16
 int mx=*max_element(a.begin(),a.end()); if(mx>11)return;
 int top=max_element(a.begin(),a.end())-a.begin();int good=255;
 for(int t=0;t<8;t++)if(a[top]+a[sh[0][t][top]]>11 || a[top]+a[sh[1][t][top]]>11)good&=~(1<<t);
 for(int j=0;j<200 && good;j++){if(a[j]+mx<=11)continue;for(int g=good;g;g&=g-1){int t=__builtin_ctz(g);if(a[j]+a[sh[0][t][j]]>11||a[j]+a[sh[1][t][j]]>11)good&=~(1<<t);}}
 if(good){passed++;cerr<<"PASS projection row1 ";for(int v:row1)cerr<<v<<' ';cerr<<" row2 ";for(int v:row2)cerr<<v<<' ';cerr<<" mask "<<good<<'\n';}
}
void rec(const A&a,int i){if(i==10){check(a);return;}for(int z=0;z<8;z++){row2[i-5]=z;A b=update(a,i,z);rec(b,i+1);}}
int main(int argc,char**argv){int lo=argc>1?stoi(argv[1]):0,hi=argc>2?stoi(argv[2]):32768;for(int i=0;i<10;i++)for(int z=0;z<8;z++)for(int x=0;x<5;x++)for(int y=0;y<5;y++)for(int s=0;s<8;s++)perm[i][z][id(x,y,s)]=id(x-i%5,y-(i/5+1),s-z);for(int t=0;t<8;t++)for(int x=0;x<5;x++)for(int y=0;y<5;y++)for(int s=0;s<8;s++){sh[0][t][id(x,y,s)]=id(x-3,y,s-(t+1));sh[1][t][id(x,y,s)]=id(x-1,y,s-t);}
int rows=0;for(int i=lo;i<hi;i++){int t=i;for(int j=4;j>=0;j--){row1[j]=t%8;t/=8;}if(!canonical(row1))continue;A a={1};for(int j=0;j<5;j++)a=update(a,j,row1[j]);rec(a,5);rows++;if(rows%100==0)cerr<<"rows "<<rows<<" tested "<<tested<<" passes "<<passed<<'\n';}cout<<"range "<<lo<<' '<<hi<<" rows "<<rows<<" tested "<<tested<<" passes "<<passed<<'\n';}
