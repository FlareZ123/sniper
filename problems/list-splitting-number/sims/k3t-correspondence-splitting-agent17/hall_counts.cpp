#include <algorithm>
#include <array>
#include <boost/multiprecision/cpp_int.hpp>
#include <cstdio>
#include <iostream>
#include <map>
#include <vector>
using namespace std;using boost::multiprecision::cpp_int;
int k,j,s,n,m;int cap[4],rem[4],T[4][4];cpp_int fact[100],C[100][100],D,total=0;map<array<int,4>,cpp_int> hist;long long tabs=0;
void table(int row,int col,int left,cpp_int w){if(row==s){if(col!=0)abort();++tabs;array<int,4> a={};if(j==2){a[0]=T[0][1]+T[1][0];a[1]=2*k-T[0][0]-a[0];a[2]=2*k-T[1][1]-a[0];if(a[1]>a[2])swap(a[1],a[2]);}else{a[0]=0;a[1]=T[0][1]+T[1][0];a[2]=T[0][2]+T[2][0];a[3]=T[1][2]+T[2][1];sort(a.begin()+1,a.end());}hist[a]+=w;return;} if(col==s){if(left)return;table(row+1,0,row+1<s?cap[row+1]:0,w);return;}int low=max(0,left-([&]{int u=0;for(int z=col+1;z<s;++z)u+=rem[z];return u;})());int high=min(left,rem[col]);for(int x=low;x<=high;++x){T[row][col]=x;rem[col]-=x;table(row,col+1,left-x,w*C[left][x]);rem[col]+=x;}}
cpp_int count3(array<int,4>a){int L=m-a[0];if(L<=0)return D;cpp_int ans=0;for(int x=0;x<=min(k,a[1]);++x)for(int y=0;y<=min(k,a[2]);++y)for(int z=0;z<=(j==3?min(k,a[3]):0);++z){int r=x+y+z;if(r<L)continue;cpp_int v=fact[n-r]/(fact[k-x]*fact[k-y]*fact[(4-j)*k]*(j==3?fact[k-z]:cpp_int(1)));v*=C[a[1]][x]*C[a[2]][y]*C[a[3]][z]*C[r-1][L-1];if((r-L)%2)ans-=v;else ans+=v;}if(ans<0||ans>D)abort();return ans;}
int main(int argc,char**argv){k=atoi(argv[1]);j=atoi(argv[2]);s=j+1;n=4*k;m=(4-j)*k+1;for(int i=0;i<100;++i){fact[i]=i?fact[i-1]*i:cpp_int(1);C[i][0]=C[i][i]=1;for(int t=1;t<i;++t)C[i][t]=C[i-1][t-1]+C[i-1][t];}for(int i=0;i<s;++i)cap[i]=rem[i]=(i<j?k:(4-j)*k);D=fact[n]/fact[(4-j)*k];for(int i=0;i<j;++i)D/=fact[k];table(0,0,cap[0],1);cpp_int sum=0;for(auto [a,w]:hist){sum+=w;total+=w*count3(a);}if(sum!=D)abort();cout<<k<<" "<<j<<" "<<tabs<<" "<<hist.size()<<" "<<total<<" "<<D*D<<" "<<total.convert_to<long double>()/D.convert_to<long double>()/D.convert_to<long double>()<<endl;}
