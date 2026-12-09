#include <array>
#include <vector>
#include <iostream>
using namespace std;
using A=array<int,25>;
int p=5; vector<array<int,4>> rays; int sums[6][5]{}; int f[25]{}; int cl[25][6]; long long leaves=0,ok=0; int target;
vector<array<int,4>> comp[16];
void rec(int r,int rem){if(r==6){if(rem)return;leaves++; for(int i=0;i<6;i++)for(int j=1;j<5;j++)if((sums[i][j]-sums[i][0])%5)return;ok++;if(ok<=10){cout<<"witness:";for(int j=0;j<25;j++)if(f[j])cout<<' '<<j<<':'<<f[j];cout<<'\n';}return;}
for(int n=1;n<=rem-(5-r);n++){// plane containing central weight 4; count 4+n, all four parallel counts same residue and nonnegative
 int v=4+n, residue=v%5;if(v+4*residue>target)continue;
 for(auto c:comp[n]){for(int j=0;j<4;j++){int t=rays[r][j];f[t]=c[j];for(int i=0;i<6;i++)sums[i][cl[t][i]]+=c[j];}rec(r+1,rem-n);for(int j=0;j<4;j++){int t=rays[r][j];for(int i=0;i<6;i++)sums[i][cl[t][i]]-=c[j];f[t]=0;}}
}}
int main(){for(int m=0;m<6;m++){array<int,4> ray;for(int t=1;t<5;t++)ray[t-1]=m==5?t:5*t+(m*t)%5;rays.push_back(ray);}for(int i=0;i<25;i++){int x=i/5,y=i%5;for(int m=0;m<6;m++)cl[i][m]=m==5?x:(y-m*x+25)%5;}for(int a=0;a<6;a++)for(int b=0;b<6;b++)for(int c=0;c<6;c++)for(int d=0;d<6;d++)if(a+b+c+d<16)comp[a+b+c+d].push_back({a,b,c,d});for(target=5;target<=15;target+=5){leaves=ok=0;f[0]=4;for(int i=0;i<6;i++)sums[i][0]=4;rec(0,target-4);cout<<"target "<<target<<" leaves "<<leaves<<" ok "<<ok<<endl;}}
