#include <vector>
#include <iostream>
#include <algorithm>
#include <cstdint>
using namespace std;
using I=int64_t;
using Row=vector<I>;
I det3(I a,I b,I c,I d,I e,I f,I g,I h,I i){return a*(e*i-f*h)-b*(d*i-f*g)+c*(d*h-e*g);}
I det3(const Row&a,const Row&b,const Row&c,int x,int y,int z){return det3(a[x],a[y],a[z],b[x],b[y],b[z],c[x],c[y],c[z]);}
vector<Row> rows(int n,int E,int i){vector<Row> o;Row r(n);r[i]=1;int rem=E;for(int j=0;j<n;j++)if(j!=i && (j-i+n)%n!=1 && (i-j+n)%n!=1){r[j]=-1;rem--;}if(rem<0)return o;
 auto dfs=[&](auto&&self,int j,int k)->void{if(j==n){if(k==0)o.push_back(r);return;}if(j==i){self(self,j+1,k);return;}I old=r[j];for(int t=0;t<=k;t++){r[j]=old-t;self(self,j+1,k-t);}r[j]=old;};dfs(dfs,0,rem);return o;}
bool span(const Row&a,const Row&b,const Row&c,const Row&r,int x,int y,int z,I D){I da=det3(r,b,c,x,y,z),db=det3(a,r,c,x,y,z),dc=det3(a,b,r,x,y,z);for(int j=0;j<(int)a.size();j++)if(D*r[j]!=da*a[j]+db*b[j]+dc*c[j])return false;return true;}
void scan(int n,int E){vector<vector<Row>> o;for(int i=0;i<n;i++)o.push_back(rows(n,E,i));uint64_t triples=0,success=0;vector<Row> witness;
for(auto&a:o[0])for(auto&b:o[1])for(auto&c:o[2]){I D=0;int x=0,y=0,z=0;for(int i=0;i<n && !D;i++)for(int j=i+1;j<n && !D;j++)for(int k=j+1;k<n && !D;k++){D=det3(a,b,c,i,j,k);if(D){x=i;y=j;z=k;}}if(!D)continue;triples++;vector<Row> w{a,b,c};for(int i=3;i<n;i++){auto it=find_if(o[i].begin(),o[i].end(),[&](auto&r){return span(a,b,c,r,x,y,z,D);});if(it==o[i].end())break;w.push_back(*it);}if(w.size()==size_t(n)){success++;if(witness.empty())witness=w;}}
cout<<n<<" "<<E<<" opts "<<o[0].size()<<" triples "<<triples<<" witness triples "<<success<<"\n";if(!witness.empty()){for(auto&r:witness){for(auto x:r)cout<<x<<" ";cout<<"\n";}}cout<<flush;}
int main(){for(int E=3;E<=5;E++)scan(5,E);for(int E=4;E<=7;E++)scan(6,E);for(int E=6;E<=8;E++)scan(7,E);}
