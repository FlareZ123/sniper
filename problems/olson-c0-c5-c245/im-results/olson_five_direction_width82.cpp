#include <array>
#include <algorithm>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
using namespace std;
constexpr int N=759375;
struct O{int a[2];};
O option[15]; int index_of[5][5],power[5]={1,15,225,3375,50625};
array<int8_t,5> w[N];
int main(){
 int k=0; for(int a=0;a<=4;++a)for(int b=0;b<=4-a;++b){option[k]={{a,b}};index_of[a][b]=k++;}
 int count[21]={},minw[21],bad[21]={};fill(minw,minw+21,100);
 for(int id=0;id<N;++id){
  int digits[5],c[5][2],r=0,z=id; for(int i=0;i<5;++i){digits[i]=z%15;z/=15;for(int j=0;j<2;++j){c[i][j]=option[digits[i]].a[j];r+=c[i][j];}}
  bool reach[5][5]={{}}; reach[0][0]=true;
  for(int i=0;i<5;++i)for(int j=0;j<2;++j)for(int n=0;n<c[i][j];++n){bool next[5][5];for(int y=0;y<5;++y)for(int x=0;x<5;++x)next[y][x]=reach[y][x]||reach[(y+5-j-1)%5][(x+10-i*(j+1))%5];for(int y=0;y<5;++y)for(int x=0;x<5;++x)reach[y][x]=next[y][x];}
  for(int y=0;y<5;++y){w[id][y]=-100;int num=0;for(int x=0;x<5;++x)num+=reach[y][x];if(!num)continue;for(int d=0;d<=4;++d){bool found=false;for(int s=0;s<5;++s){bool ok=true;for(int x=0;x<5;++x)if(reach[y][x]&&(x+5-s)%5>d)ok=false;if(ok){found=true;break;}}if(found){w[id][y]=d;break;}}}
  for(int j=0;j<2;++j)for(int a=0;a<5;++a)for(int b=a+1;b<5;++b){if(!c[a][j]||!c[b][j])continue;int aa=index_of[c[a][0]-(j==0)][c[a][1]-(j==1)],bb=index_of[c[b][0]-(j==0)][c[b][1]-(j==1)];int sub=id+(aa-digits[a])*power[a]+(bb-digits[b])*power[b];if(sub<0||sub>=id)abort();int d=((b-a)*(j+1))%5;d=min(d,5-d);for(int y=0;y<5;++y){int u=w[sub][(y+5-j-1)%5];if(u>=0)w[id][y]=max((int)w[id][y],d+u);}}
  int m=*min_element(w[id].begin(),w[id].end());++count[r];minw[r]=min(minw[r],m);if(r>=9&&m<r-8)++bad[r];
 }
 for(int r=0;r<=20;++r)printf("%d %d %d %d\n",r,count[r],minw[r],bad[r]);
 for(int r=9;r<=20;++r)if(bad[r])return 1;
}
