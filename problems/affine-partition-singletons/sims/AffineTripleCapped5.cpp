// Enumerate trace-zero split cubic on all 17 sites, E2 degree <=2, E3 <=3.
#include <array>
#include <vector>
#include <set>
#include <algorithm>
#include <iostream>
#include <cassert>
using namespace std;
constexpr int p=17;int inv[p],M3[17][3],M4[17][4],E2[17],E3[17];
vector<int> allowed[p];int root[p][p][3],ok[p][p],cost[p][p];
long long tested=0,leaves=0,surv=0,bad=0;
int dot(const int *v,const int *m,int n){int a=0;for(int j=0;j<n;j++)a+=v[j]*m[j];return a%p;}
void coeff(int n,int *m,int t){for(int i=0;i<n;i++){int a=1;for(int j=0;j<n;j++)if(i!=j)a=a*((t-j+p)%p)*inv[(i-j+p)%p]%p;m[i]=a;}}
void check(int C){leaves++;for(int i=4;i<17;i++){int v=dot(E3,M4[i],4);if(!ok[E2[i]][v])return;C+=cost[E2[i]][v];if(C>8)return;E3[i]=v;}surv++;
 set<array<int,2>> branches;
 for(int a:root[E2[0]][E3[0]])for(int b:root[E2[1]][E3[1]]){int slope=(b-a+p)%p;bool yes=true;for(int i=2;i<p;i++){int v=(a+i*slope)%p;if((v*v%p*v+E2[i]*v+p-E3[i])%p){yes=false;break;}}if(yes)branches.insert({a,slope});}
 if(branches.size()!=3){bad++;cerr<<"exception "<<branches.size()<<"\n";return;}
 for(int i=0;i<p;i++){vector<int>a;for(auto v:branches)a.push_back((v[0]+i*v[1])%p);sort(a.begin(),a.end());assert(equal(a.begin(),a.end(),root[E2[i]][E3[i]]));}
}
void rec3(int j,int C){if(j==4){check(C);return;}for(int x:allowed[E2[j]]){int c=C+cost[E2[j]][x];if(c<=8){E3[j]=x;rec3(j+1,c);}}}
void rec2(int j){if(j==3){tested++;for(int i=3;i<17;i++)E2[i]=dot(E2,M3[i],3);rec3(0,0);return;}for(E2[j]=0;E2[j]<17;E2[j]++)rec2(j+1);}
int main(){for(int i=1;i<p;i++)for(int j=1;j<p;j++)if(i*j%p==1)inv[i]=j;
for(int a=0;a<p;a++)for(int b=a;b<p;b++)for(int c=b;c<p;c++)if((a+b+c)%p==0){int x=(a*b+a*c+b*c)%p,y=a*b*c%p;assert(!ok[x][y]);allowed[x].push_back(y);ok[x][y]=1;cost[x][y]=(a==b)+(a==c)+(b==c);root[x][y][0]=a;root[x][y][1]=b;root[x][y][2]=c;}
for(int i=0;i<p;i++){coeff(3,M3[i],i);coeff(4,M4[i],i);}rec2(0);cout<<"E2 tuples "<<tested<<" E3 leaves "<<leaves<<" survivors "<<surv<<" exceptions "<<bad<<'\n';assert(bad==0);}
