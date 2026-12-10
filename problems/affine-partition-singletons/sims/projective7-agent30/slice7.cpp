#include <bits/stdc++.h>
using namespace std;
int md(int x){x%=17;return x<0?x+17:x;}
int powm(int a,int n){int r=1;while(n--)r=r*a%17;return r;}
int main(){int B[11][22]{};for(int k=0;k<11;k++){for(int x=0;x<11;x++)B[k][x]=powm(x,k);B[k][11+k]=1;}for(int k=0;k<11;k++){int i=k;while(!B[i][k])i++;for(int j=0;j<22;j++)swap(B[i][j],B[k][j]);int inv=powm(B[k][k],15);for(int j=0;j<22;j++)B[k][j]=md(B[k][j]*inv);for(i=0;i<11;i++)if(i!=k){int v=B[i][k];for(int j=0;j<22;j++)B[i][j]=md(B[i][j]-v*B[k][j]);}}
 int T[6][11];for(int i=0;i<6;i++)for(int j=0;j<11;j++){int s=0;for(int k=0;k<11;k++)s+=B[j][11+k]*powm(11+i,k);T[i][j]=md(-s);}
 vector<array<int,7>> fixed;array<int,7> V{};auto rec=[&](auto&&self,int i,int sum)->void{if(i==6){V[6]=sum;fixed.push_back(V);return;}for(int j=0;j<=7&&sum+j<=23;j++){V[i]=j;self(self,i+1,sum+j);}};rec(rec,0,0);
 int id,a,b,d,sy[11],A[11];map<int,int> bad;
 while(cin>>id>>a>>b>>d){for(auto &x:sy)cin>>x;for(int j=0;j<11;j++){int s=0;for(int k=0;k<11;k++)s+=B[j][11+k]*sy[k];A[j]=md(s);}int count=0;for(auto v:fixed){int sum=v[6];bool ok=true;for(int j=0;j<11;j++){int x=A[j];for(int k=0;k<6;k++)x+=T[k][j]*v[k];x=md(x);sum+=x;if(x>7||sum>23){ok=false;break;}}if(ok&&sum==23)count++;}if(!count)bad[id]++;cout<<id<<" "<<a<<" "<<b<<" "<<d<<" "<<count<<"\n";}
 for(auto [i,n]:bad)cerr<<i<<" "<<n<<"\n";
}
