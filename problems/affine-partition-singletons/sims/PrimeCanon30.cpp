#include <cassert>
#include <array>
#include <vector>
#include <iostream>
#include <algorithm>
#include <set>
#include <map>
#include <fstream>
#include <sstream>
using namespace std;using A=array<int,4>;constexpr int p=5;
int m(int x){x%=p;if(x<0)x+=p;return x;}int id(A a){return ((a[0]*p+a[1])*p+a[2])*p+a[3];}int det(A a){return m(a[0]*a[3]-a[1]*a[2]);}A sub(A a,A b){for(int i=0;i<4;i++)a[i]=m(a[i]-b[i]);return a;}
A mul(A a,A b){return {m(a[0]*b[0]+a[2]*b[1]),m(a[1]*b[0]+a[3]*b[1]),m(a[0]*b[2]+a[2]*b[3]),m(a[1]*b[2]+a[3]*b[3])};}
A inv(A a){int d=det(a),s=1;while(m(d*s)!=1)s++;return {m(s*a[3]),m(-s*a[1]),m(-s*a[2]),m(s*a[0])};}
vector<int> canon(vector<A>B,bool time){vector<int>best(B.size(),10000);for(int a=0;a<(time?p:1);a++)for(int b=1;b<(time?p:2);b++){A P={1,a,0,b};vector<A>C;for(A x:B)C.push_back(mul(x,P));for(A x:C)for(A y:C){A D=sub(y,x);if(!det(D))continue;A invD=inv(D);vector<int>v;for(A z:C)v.push_back(id(mul(invD,sub(z,x))));sort(v.begin(),v.end());best=min(best,v);}}assert(best[0]!=10000);return best;}
int main(){for(int n:{10,15}){string s;ifstream f("base"+to_string(n)+".txt");map<vector<int>,string> reps,reps2;while(getline(f,s)){istringstream ss(s);vector<A>B;for(int i=0;i<n;i++){int x,y,u,v;ss>>x>>y>>u>>v;B.push_back({x,y,m(u-x),m(v-y)});}reps.emplace(canon(B,false),s);reps2.emplace(canon(B,true),s);}cerr<<n<<" left reps "<<reps.size()<<" affine-time reps "<<reps2.size()<<"\n";ofstream o("reps"+to_string(n)+".txt");for(auto&[k,v]:reps2)o<<v<<"\n";}}
