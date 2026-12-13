#include <array>
#include <vector>
#include <iostream>
#include <fstream>
#include <map>
#include <algorithm>
#include <cassert>
using namespace std;
using T=array<int,12>;const int inv[5]={0,1,3,2,4};int md(int a){a%=5;return a<0?a+5:a;}
const T bases[3]={{1,0,0,1,5,6,6,5,21,5,20,21},{1,0,0,1,5,6,6,5,6,5,5,21},{1,0,0,1,5,6,21,5,6,5,20,21}};
const vector<int> exceptions[3]={{1530,2174,2280,2362,2506,2668,3178,3324},{150,240,436,466,530,628,644,738,816,854,934,960,1044,1138,1154,1252,1334,1360,1440,1478,1542,1632,1828,1858},{376,494,874,1918,2174,2362,2476,2856,3374,3704,3900}};
vector<int>C;int sum(T t,int c){int v=0;for(int i=0;i<12;i++)v+=((c>>i&1)?-1:1)*t[i];return md(3*v);}
using Row=array<int,47>; // 23 unknowns plus at most 24 possible exception RHS
int main(int argc,char**argv){assert(argc==2);for(int m=0;m<4096;m+=2){int b=0;for(int i=0;i<12;i++)if(m>>i&1)b^=i+4;if(!b)C.push_back(m);}assert(C.size()==128);ifstream in(argv[1]);assert(in);int f,a,b,rr;unsigned m,rep;long long N[3]{},good[3]{},assign[3]{};map<pair<int,int>,int> hist;
 while(in>>f>>a>>b>>m>>rep>>rr){N[f]++;T x{},y{},s{};for(int i=0;i<12;i++){x[i]=bases[f][i]%5;y[i]=bases[f][i]/5;}vector<int> free;int fixed=1;while(!y[fixed])fixed++;for(int i=1;i<12;i++)if(i!=fixed)free.push_back(i);int A=a,B=b;for(int i=0;i<5;i++){s[free[i]]=A%5;A/=5;s[free[i+5]]=B%5;B/=5;}
  vector<Row> mat;int ne=exceptions[f].size();for(int c:C){int X=sum(x,c),Y=sum(y,c),S=sum(s,c);Row r{};for(int i=0;i<10;i++)r[i]=md(3*((c>>free[i]&1)?-1:1)*(X*X-1));int v[13]={S,X,Y,S*S*S,S*S*X,S*S*Y,S*X*X,S*X*Y,S*Y*Y,X*X*X,X*X*Y,X*Y*Y,Y*Y*Y};for(int i=0;i<13;i++)r[10+i]=md(v[i]);for(int i=0;i<ne;i++)r[23+i]=(c==exceptions[f][i]);mat.push_back(r);}
  int rank=0;vector<int> piv;for(int j=0;j<23;j++){int k=rank;while(k<128&&!mat[k][j])k++;if(k==128)continue;swap(mat[k],mat[rank]);auto &row=mat[rank];int t=inv[row[j]];for(int i=j;i<23+ne;i++)row[i]=md(t*row[i]);for(int k=0;k<128;k++)if(k!=rank&&mat[k][j]){int t=mat[k][j];for(int i=j;i<23+ne;i++)mat[k][i]=md(mat[k][i]-t*row[i]);}piv.push_back(j);rank++;}
  bool any=false;for(int i=0;i<ne;i++){bool ok=true;for(int k=rank;k<128;k++)if(mat[k][23+i])ok=false;if(ok){any=true;good[f]++;hist[{f,rank}]++;cout<<f<<' '<<a<<' '<<b<<' '<<exceptions[f][i]<<' '<<rank<<'\n';}}
  if(any)assign[f]++;
 }
 for(int f=0;f<3;f++)cerr<<f<<" s lifts "<<N[f]<<" passing lifts "<<assign[f]<<" passing (lift,exception) "<<good[f]<<'\n';for(auto [k,v]:hist)cerr<<"rank "<<k.first<<','<<k.second<<": "<<v<<'\n';
 assert(N[0]==1392&&N[1]==1360&&N[2]==1400);
 assert(good[0]==0&&good[1]==0&&good[2]==0);
}
