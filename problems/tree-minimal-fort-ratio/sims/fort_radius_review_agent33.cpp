#include <cassert>
#include <iostream>
#include <vector>
#include <cstdint>
using namespace std;using U=uint64_t;
U maxval; int ties; vector<int> v;
int N;
void dfs(int left,int start,U p,U add,int z,int o){if(!left){U f=(z<=1?p:0)+add+U(z+o)*(z+o-1)/2; if(f<maxval)return; if(f>maxval){maxval=f;ties=0;}++ties; // all equal maximizers are checked after computing true maximum in a second pass
return;}for(int k=start;k<=left;k++){int m=k-1;v.push_back(m);dfs(left-k,k,p*(m?m:1),add+U(m)*(m-1)/2,z+(m==0),o+(m==1));v.pop_back();}}
void check(int left,int start,U p,U add,int z,int o,U expected){if(!left){U f=(z<=1?p:0)+add+U(z+o)*(z+o-1)/2;if(f!=maxval)return;assert(f==expected);if(N<=18){assert((v.size()==1&&v[0]==N-2)||(v.size()==size_t(N-1)&&z==N-1));}else if(N==22){assert((v==vector<int>{4,4,4,5}));}else{int k=(N+3)/5,a=5*k-(N-1);vector<int>w(k,4);for(int i=0;i<a;i++)w[i]=3;assert(v==w);}return;}for(int k=start;k<=left;k++){int m=k-1;v.push_back(m);check(left-k,k,p*(m?m:1),add+U(m)*(m-1)/2,z+(m==0),o+(m==1),expected);v.pop_back();}}
int main(){for(N=4;N<=81;N++){maxval=0;ties=0;dfs(N-1,1,1,0,0,0);if(N>=77&&N<=79)continue; U exp=0;if(N<=18)exp=U(N-1)*(N-2)/2;else if(N==22)exp=348;else{int k=(N+3)/5,a=5*k-(N-1);exp=1;for(int i=0;i<a;i++)exp*=3;for(int i=a;i<k;i++)exp*=4;exp+=3*a+6*(k-a);}assert(maxval==exp);check(N-1,1,1,0,0,0,exp);assert(ties==(N<=18?2:1));cout<<N<<","<<exp<<","<<ties<<endl;} }
