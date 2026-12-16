#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std; using boost::multiprecision::cpp_int;
using W=vector<pair<int,int>>;
int n; vector<int>a; vector<W> weights; vector<cpp_int> sums; vector<vector<cpp_int>> powers; unsigned long long good=0,nodes=0;
cpp_int gcd(cpp_int a,cpp_int b){if(a<0)a=-a;if(b<0)b=-b;while(b!=0){cpp_int r=a%b;a=b;b=r;}return a;}
void accumulate(){
 int sign=1;cpp_int q=1; vector<int>s(n);for(int i=0;i<n;++i)s[i]=a[i]+a[(i+1)%n];
 for(int i=0;i<n;++i)for(int j=i+1;j<n;++j){if(a[i]>a[j])sign=-sign;if(j==i+1||(i==0&&j==n-1))continue;q*=s[j]-s[i];}
 assert(q!=0);if(sign<0)q=-q; ++good;
 for(size_t b=0;b<weights.size();++b){cpp_int sw=0; for(int i=0;i<n;++i){cpp_int u=1,v=1;for(auto [j,k]:weights[b]){u*=powers[a[(i+j)%n]][k];v*=powers[a[(i-j+n)%n]][k];}sw+=u-v;}sums[b]+=q*sw;}
}
void dfs(int d,uint32_t labels,uint64_t colors){
 ++nodes;
 if(d==n){if(a[1]>a[n-1]||(colors&(1ULL<<a[n-1])))return;accumulate();return;}
 uint32_t choices=labels;while(choices){int x=__builtin_ctz(choices);choices&=choices-1;int color=x+a[d-1];if(colors&(1ULL<<color))continue;if(d==n-1&&(x<a[1]||(colors&(1ULL<<x))||color==x))continue;a[d]=x;dfs(d+1,labels^(1U<<x),colors|(1ULL<<color));}
}
void add(W w){int s=0;for(auto [i,e]:w){assert(i>=0&&i<n&&e>0&&e<n);s+=e;}assert(s==n);weights.push_back(w);}
int main(int argc,char**argv){assert(argc==2);n=stoi(argv[1]);assert(n>=5&&n<=16);a.resize(n);if(n==5){add({{0,1},{2,4}});add({{0,2},{1,3}});}else if(n==6){add({{0,1},{2,5}});add({{0,2},{1,4}});}else if(n==7){add({{0,1},{1,6}});add({{0,2},{2,5}});}else if(n==8){add({{0,2},{2,6}});add({{1,2},{2,2},{3,1},{5,2},{6,1}});}else if(n==9){add({{0,1},{1,8}});add({{0,3},{2,6}});}else if(n==10){add({{0,1},{1,9}});add({{0,1},{3,1},{4,3},{5,4},{8,1}});}else if(n==11){add({{0,1},{1,10}});add({{0,1},{2,10}});}else{for(int k=1;k<=3;++k)for(int d=1;d<=2;++d)add({{0,k},{d,n-k}});add({{0,1},{3,1},{4,3},{5,n-6},{8,1}});}
 sums.resize(weights.size());powers.resize(n,vector<cpp_int>(n,1));for(int i=0;i<n;++i)for(int k=1;k<n;++k)powers[i][k]=powers[i][k-1]*i;
 dfs(1,((1U<<n)-1)^1U,0);
 cpp_int D=1;for(int k=1;k<n;++k)for(int j=1;j<=k;++j)D*=j;
 cpp_int g=0;cout<<"n="<<n<<" good="<<good<<" nodes="<<nodes<<"\n";
 for(size_t b=0;b<weights.size();++b){assert(sums[b]%D==0);cpp_int c=sums[b]/D;if((n*(n-1)/2)%2)c=-c;for(auto [i,e]:weights[b])cout<<i<<":"<<e<<",";cout<<" "<<c<<"\n";g=gcd(g,c);}cout<<"gcd="<<g<<endl;
}
