#include <array>
#include <algorithm>
#include <cassert>
#include <iostream>
#include <set>
#include <vector>
using namespace std;
int add[81][81],neg[81],mul[3][81];
void prep(){for(int a=0;a<81;a++)for(int b=0;b<81;b++){int s=0;for(int p=1;p<81;p*=3)s+=p*((a/p+b/p)%3);add[a][b]=s;if(!s)neg[a]=b;}for(int a=0;a<81;a++){mul[1][a]=a;mul[2][a]=neg[a];}}
int key(array<int,3>a){sort(a.begin(),a.end());return (a[0]*81+a[1])*81+a[2];}
bool zfree(array<int,3>const&a){for(int m=1;m<8;m++){int t=0;for(int i=0;i<3;i++)if(m>>i&1)t=add[t][a[i]];bool ok=false;for(int p=1;p<81;p*=3)if(t/p%3==1)ok=true;if(!ok)return false;}return true;}
void mark(array<int,7>const&A,set<int>&seen){for(int m=1;m<128;m++)if(__builtin_popcount(unsigned(m))==4){vector<int>b,e;for(int i=0;i<7;i++)(m>>i&1?b:e).push_back(A[i]);int inv[81];fill(inv,inv+81,-1);bool ok=true;for(int x=0;x<81;x++){int s=0,p=1;for(int i=0;i<4;i++,p*=3)s=add[s][mul[x/p%3][b[i]]];if(inv[s]>=0){ok=false;break;}inv[s]=x;}if(!ok)continue;array<int,4>perm{0,1,2,3};do{array<int,3>a{};for(int j=0;j<3;j++){int x=inv[e[j]],t=0;for(int i=0;i<4;i++)t+=x/(i==0?1:i==1?3:i==2?9:27)%3*(perm[i]==0?1:perm[i]==1?3:perm[i]==2?9:27);a[j]=t;}seen.insert(key(a));}while(next_permutation(perm.begin(),perm.end()));}}
int main(){prep();set<int> seen;int n=0,c=0;long long core=0;array<int,82>hist{};for(int a=1;a<81;a++)for(int b=a;b<81;b++)for(int d=b;d<81;d++){array<int,3> e{a,b,d};if(!zfree(e))continue;n++;if(seen.count(key(e)))continue;array<int,7>A{1,3,9,27,a,b,d};mark(A,seen);int q[81]={},lit[81]={},s[128]={};for(int m=0;m<128;m++){if(m){int i=__builtin_ctz(unsigned(m));s[m]=add[s[m&(m-1)]][A[i]];}lit[s[m]]=1;q[s[m]]=(q[s[m]]+(__builtin_parity(unsigned(m))?2:1))%3;}int H=81;for(int x:lit)H-=x;assert(H>0&&H<=27);long long k=1;for(int i=1;i<=7;i++)k=k*(H+i-1)/i;core+=k;hist[H]++;cout<<++c<<' '<<H;for(int x:A)cout<<' '<<x;cout<<'\n';}assert(int(seen.size())==n);cerr<<"norm "<<n<<" orbits "<<c<<" core multisets "<<core<<" hist";for(int h=0;h<=81;h++)if(hist[h])cerr<<' '<<h<<':'<<hist[h];cerr<<'\n';}
