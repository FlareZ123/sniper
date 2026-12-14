#include <algorithm>
#include <iostream>
#include <vector>
using namespace std;
int main(){int p,g,a,b,c,ok=0;long long shifts=0,steps=0;while(cin>>p>>g>>a>>b>>c){vector<int> f(p,-1);f[0]=0;int x=1,s[3]={a,b,c};for(int i=0;i<p-1;i++){if(f[x]!=-1)return 1;f[x]=(long long)x*s[i%3]%p;x=(long long)x*g%p;}if(x!=1)return 2;auto ff=f;sort(ff.begin(),ff.end());for(int i=0;i<p;i++)if(ff[i]!=i)return 3;vector<int> seen(p,-1);for(int j=0;j<p;j++){int fixed=0,even=0;for(int u=0;u<p;u++)if(seen[u]!=j){int v=u,len=0;do{if(seen[v]==j)return 4;seen[v]=j;len++;v=(f[v]+j)%p;}while(v!=u);if(len==1)fixed++;else if(len%2)return 5;else even++;}if(fixed!=1||even%2)return 6;shifts++;steps+=p;}ok++;}cout<<ok<<" witnesses, "<<shifts<<" translations, "<<steps<<" vertex visits\n";}
