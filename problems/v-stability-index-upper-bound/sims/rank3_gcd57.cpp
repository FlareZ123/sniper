#include <array>
#include <algorithm>
#include <numeric>
#include <iostream>
#include <vector>
#include <map>
using namespace std;
constexpr int MAXN=16;using R=array<int,MAXN>;using I=long long;
vector<R> options(int n,int E,int i){vector<R> out;R a{};a[i]=1;for(int j=0;j<n;j++)if(j!=i&&j!=(i+1)%n&&j!=(i+n-1)%n)a[j]=-1;int left=E-(n-3);if(left<0)return out;auto dfs=[&](auto&&self,int j,int k)->void{if(j==n){if(!k)out.push_back(a);return;}if(j==i){self(self,j+1,k);return;}int x=a[j];for(int t=0;t<=k;t++){a[j]=x-t;self(self,j+1,k-t);}a[j]=x;};dfs(dfs,0,left);return out;}
I det(const R&a,const R&b,const R&c,int x,int y,int z){return I(a[x])*(b[y]*c[z]-b[z]*c[y])-I(a[y])*(b[x]*c[z]-b[z]*c[x])+I(a[z])*(b[x]*c[y]-b[y]*c[x]);}
struct Scan{int n,E;vector<vector<R>> opts;vector<R> rows;map<int,I> hist;I triples=0,passed=0,completions=0;Scan(int n,int E):n(n),E(E){for(int i=0;i<n;i++)opts.push_back(options(n,E,i));}
 void full(){completions++;vector<R> diff;for(int i=1;i<n;i++){R r{};for(int j=0;j<n;j++)r[j]=rows[i][j]-rows[0][j];diff.push_back(r);}int g=0;for(int i=0;i<n-1;i++)for(int j=i+1;j<n-1;j++)for(int x=0;x<n;x++)for(int y=x+1;y<n;y++)g=gcd(g,diff[i][x]*diff[j][y]-diff[i][y]*diff[j][x]);hist[g]++;if(g>1){cout<<n<<" "<<E<<" "<<g;for(auto&r:rows)for(int j=0;j<n;j++)cout<<" "<<r[j];cout<<"\n";}}
 void rec(const vector<vector<R>>& C,int i){if(i==n){full();return;}for(auto&r:C[i]){rows.push_back(r);rec(C,i+1);rows.pop_back();}}
 void run(){for(auto&a:opts[0])for(auto&b:opts[1])for(auto&c:opts[2]){int x=-1,y=-1,z=-1;I D=0;for(int j=0;j<n&&!D;j++)for(int k=j+1;k<n&&!D;k++)for(int l=k+1;l<n&&!D;l++)if((D=det(a,b,c,j,k,l))){x=j;y=k;z=l;}if(!D)continue;triples++;vector<vector<R>> C(n);bool pass=true;for(int i=3;i<n;i++){for(auto&r:opts[i]){I da=det(r,b,c,x,y,z),db=det(a,r,c,x,y,z),dc=det(a,b,r,x,y,z);bool ok=true;for(int j=0;j<n;j++)if(D*r[j]!=da*a[j]+db*b[j]+dc*c[j]){ok=false;break;}if(ok)C[i].push_back(r);}if(C[i].empty()){pass=false;break;}}if(pass){passed++;rows={a,b,c};rec(C,3);}}
 cerr<<"n="<<n<<" E="<<E<<" options="<<opts[0].size()<<" triples="<<triples<<" passed="<<passed<<" completions="<<completions<<" gcd=";for(auto[g,k]:hist)cerr<<g<<":"<<k<<",";cerr<<"\n"<<flush;}
};
int main(int argc,char**argv){if(argc!=3)return 2;Scan(atoi(argv[1]),atoi(argv[2])).run();}
