#include <array>
#include <cassert>
#include <algorithm>
#include <iostream>
#include <vector>
#include <fstream>
#include <map>
using namespace std;
constexpr int p=5;
int a[12],sc[3][3],v[12],id[3][3][3],inv[5]={0,1,3,2,4};
vector<pair<int,int>> freev;
vector<array<int,3>> good;
vector<vector<array<int,3>>> sumrows;
int nr=0;long long assignments=0,goodpass=0,allpass=0,patterns=0,badpatterns=0;
int mod(int x){x%=p;return x<0?x+p:x;}
int coeff(array<int,3> t){return v[t[0]]*v[t[1]]*v[t[2]]%5;}
int idx(array<int,3> t){return id[a[t[0]]][a[t[1]]][a[t[2]]];}
void test(){assignments++;for(int i=0;i<12;i++)v[i]=sc[i/4][a[i]];
 int vals[10];fill(vals,vals+10,-1);
 for(auto t:good){int i=idx(t),b=inv[coeff(t)];if(vals[i]>=0&&vals[i]!=b)return;vals[i]=b;}
 goodpass++;
 int R[10][11]={};bool used[10]={};
 for(auto &ts:sumrows){int row[11]={};row[10]=ts.size()==4?2:1;
  for(auto t:ts){int i=idx(t),c=coeff(t);if(vals[i]>=0)row[10]=mod(row[10]-c*vals[i]);else row[i]=mod(row[i]+c);}
  bool done=false;
  for(int j=0;j<10;j++)if(row[j]){if(used[j]){int c=row[j];for(int l=j;l<=10;l++)row[l]=mod(row[l]-c*R[j][l]);}else{int c=inv[row[j]];for(int l=j;l<=10;l++)R[j][l]=row[l]*c%5;used[j]=true;done=true;break;}}
  if(!done&&row[10])return;
 }
 allpass++;if(allpass<=10){cout<<"PASS ";for(int i=0;i<12;i++)cout<<a[i]<<":"<<v[i]<<" ";cout<<"\n";}
}
void scalars(int i){if(i==(int)freev.size()){test();return;}auto [r,c]=freev[i];for(int s=1;s<p;s++){sc[r][c]=s;scalars(i+1);}}
void pattern(){patterns++;freev.clear();bool seen[3]={};for(int r=0;r<3;r++)for(int c=0;c<3;c++)if(find(a+4*r,a+4*r+4,c)!=a+4*r+4){if(seen[c])freev.push_back({r,c});else sc[r][c]=1;seen[c]=true;}
 long long b=allpass;scalars(0);if(allpass>b)badpatterns++;
}
int rc[3][3];void colors(int i,int used){if(i==12){if(used==3)pattern();return;}for(int c=0;c<=min(2,used);c++)if(rc[i/4][c]<2){a[i]=c;rc[i/4][c]++;colors(i+1,max(used,c+1));rc[i/4][c]--;}}
int main(int argc,char**argv){for(int i=0;i<3;i++)for(int j=i;j<3;j++)for(int k=j;k<3;k++){array<int,3> x={i,j,k};do{id[x[0]][x[1]][x[2]]=nr;}while(next_permutation(x.begin(),x.end()));nr++;}
 for(int r=0;r<3;r++)for(int i=0;i<4;i++)for(int j=i+1;j<4;j++)for(int k=j+1;k<4;k++)good.push_back({4*r+i,4*r+j,4*r+k});for(int i=0;i<4;i++)for(int j=0;j<4;j++)good.push_back({i,4+j,8+(i^j)});
 for(int j=0;j<4;j++)for(int k=0;k<4;k++){vector<array<int,3>> ts;for(int t=0;t<4;t++)ts.push_back({t,4+(j^t),8+(k^t)});sumrows.push_back(ts);}
 for(int y=0;y<3;y++){int x=(y+1)%3,z=(y+2)%3;for(int d=1;d<4;d++)for(int s=0;s<2;s++)for(int k=0;k<4;k++){auto ell=[d](int t){return t!=0&&t!=d;};int i=0,j=0;while(ell(i)!=s)i++;while(ell(j)!=(1^s^ell(k)))j++;sumrows.push_back({{4*x+i,4*x+(i^d),4*y+k},{4*z+j,4*z+(j^d),4*y+(k^d)}});}}
 assert(argc==1);colors(0,0);
 cout<<"patterns "<<patterns<<" assignments "<<assignments<<" goodpass "<<goodpass<<" allpass "<<allpass<<" badpatterns "<<badpatterns<<"\n";
 assert(patterns==26136&&assignments==45342720&&goodpass==26208&&allpass==0&&badpatterns==0);
}
