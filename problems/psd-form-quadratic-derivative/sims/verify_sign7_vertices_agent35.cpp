#include <array>
#include <algorithm>
#include <vector>
#include <set>
#include <iostream>
#include <cassert>
#include <numeric>
#include <cstdint>
#include <limits>
using namespace std;
using I=int64_t;using W=__int128_t;using Row=array<I,5>;using Mat=array<array<W,4>,4>;
W det3(W a,W b,W c,W d,W e,W f,W g,W h,W i){return a*(e*i-f*h)-b*(d*i-f*g)+c*(d*h-e*g);}
W det(const Mat& m){W s=0;for(int j=0;j<4;j++){array<W,9> v;int k=0;for(int r=1;r<4;r++)for(int c=0;c<4;c++)if(c!=j)v[k++]=m[r][c];W d=det3(v[0],v[1],v[2],v[3],v[4],v[5],v[6],v[7],v[8]);s+=(j%2?-1:1)*m[0][j]*d;}return s;}
W absw(W x){return x<0?-x:x;}
W gcdw(W a,W b){a=absw(a);b=absw(b);while(b){W t=a%b;a=b;b=t;}return a;}
int main(){vector<Row> rows;Row r;while(cin>>r[0]>>r[1]>>r[2]>>r[3]>>r[4]){for(I x:r)if(absw(x)>1000000)return 2;rows.push_back(r);}int n=rows.size();set<Row> out;
for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)for(int k=j+1;k<n;k++)for(int l=k+1;l<n;l++){
 array<Row,4> q={rows[i],rows[j],rows[k],rows[l]};Mat m;for(int x=0;x<4;x++)for(int y=0;y<4;y++)m[x][y]=q[x][y];W d=det(m);if(!d)continue;array<W,4> num;for(int x=0;x<4;x++){Mat a=m;for(int y=0;y<4;y++)a[y][x]=q[y][4];num[x]=det(a);}if(d<0){d=-d;for(W& x:num)x=-x;}
 bool ok=true;for(auto& row:rows){W sum=0;for(int x=0;x<4;x++)sum+=(W)row[x]*num[x];if(sum>(W)row[4]*d){ok=false;break;}}if(!ok)continue;W g=d;for(W x:num)g=gcdw(g,x);Row v;v[0]=d/g;if((W)v[0]!=d/g)return 3;for(int x=0;x<4;x++){v[x+1]=num[x]/g;if((W)v[x+1]!=num[x]/g)return 3;}out.insert(v);
}
for(auto& v:out){for(int i=0;i<5;i++)cout<<v[i]<<(i==4?'\n':' ');}cerr<<"PASS "<<out.size()<<" exact vertices, "<<n<<" inequalities\n";
}
