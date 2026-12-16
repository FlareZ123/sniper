// Trace-zero triples of height multisets, polynomial E2 degree <=4 and E3 <=6.
#include <array>
#include <vector>
#include <iostream>
#include <cassert>
#include <algorithm>
#include <set>
using namespace std;
constexpr int p=17;int inv[p],M5[16][5],M7[16][7],M3[16][3];
vector<int> allowed[p];int root[p][p][3],rc[p][p],cost[p][p];
long long tested=0,leaves=0,surv=0,bad=0;int e2[16],e3[16];
int dot(const int *v,const int *m,int n){int a=0;for(int j=0;j<n;j++)a+=v[j]*m[j];return a%p;}
void coeff(int n,int *m,int t){for(int i=1;i<=n;i++){int a=1;for(int j=1;j<=n;j++)if(i!=j)a=a*((t-j+p)%p)*inv[(i-j+p)%p]%p;m[i-1]=a;}}
void check(int C){leaves++;for(int i=7;i<16;i++){int v=dot(e3,M7[i],7);if(!rc[e2[i]][v])return;C+=cost[e2[i]][v];if(C>6)return;e3[i]=v;}surv++;
 set<array<int,3>> branches;int y[3];for(int i=0;i<3;i++)for(int j=0;j<3;j++)for(int k=0;k<3;k++){
 y[0]=root[e2[0]][e3[0]][i];y[1]=root[e2[1]][e3[1]][j];y[2]=root[e2[2]][e3[2]][k];bool ok=true;
 for(int l=3;l<16&&ok;l++){int v=dot(y,M3[l],3);ok=(v*v%p*v+e2[l]*v+p-e3[l])%p==0;}if(ok)branches.insert({y[0],y[1],y[2]});
 }
 if(branches.size()!=3){bad++;if(bad<=20){cout<<"EXCEPTION count "<<branches.size()<<" C "<<C<<" e2";for(int i=0;i<16;i++)cout<<' '<<e2[i];cout<<" e3";for(int i=0;i<16;i++)cout<<' '<<e3[i];cout<<'\n';}}
 else {for(int i=0;i<16;i++){vector<int> a;for(auto y:branches)a.push_back(dot(y.data(),M3[i],3));sort(a.begin(),a.end());assert(equal(a.begin(),a.end(),root[e2[i]][e3[i]]));}}
}
void rec3(int j,int C){if(j==7){check(C);return;}for(int x:allowed[e2[j]]){int c=C+cost[e2[j]][x];if(c<=6){e3[j]=x;rec3(j+1,c);}}}
void rec2(int j){if(j==5){tested++;for(int i=5;i<16;i++)e2[i]=dot(e2,M5[i],5);rec3(0,0);return;}for(e2[j]=0;e2[j]<17;e2[j]++)rec2(j+1);}
int main(){for(int i=1;i<p;i++)for(int j=1;j<p;j++)if(i*j%p==1)inv[i]=j;
for(int a=0;a<p;a++)for(int b=a;b<p;b++)for(int c=b;c<p;c++)if((a+b+c)%p==0){int x=(a*b+a*c+b*c)%p,y=a*b*c%p;assert(rc[x][y]==0);allowed[x].push_back(y);rc[x][y]=3;cost[x][y]=(a==b)+(a==c)+(b==c);root[x][y][0]=a;root[x][y][1]=b;root[x][y][2]=c;}
assert(allowed[0].size()==1&&allowed[0][0]==0&&cost[0][0]==3);
for(int i=0;i<16;i++){coeff(5,M5[i],i+1);coeff(7,M7[i],i+1);coeff(3,M3[i],i+1);}
for(int a:{1,3}){e2[0]=a;rec2(1);}cerr<<"tested "<<tested<<" leaves "<<leaves<<" survivors "<<surv<<" exceptions "<<bad<<'\n';assert(bad==0);}
