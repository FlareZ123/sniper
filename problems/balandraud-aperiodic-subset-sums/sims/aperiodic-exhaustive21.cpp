#include <algorithm>
#include <array>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using U=uint64_t;
struct Search{
 vector<int> d,rep,period,counts,witness; int n=1, maxm=0; U full; vector<array<array<U,256>,8>> sh;
 vector<long long> nodes,aper,def; vector<int> mins; bool bad=false,aborted=false; long long visited=0,limit;
 Search(vector<int> f,long long cap):d(f),limit(cap){for(int a:d)n*=a;full=n==64?~0ULL:(1ULL<<n)-1;sh.resize(n);for(int x=0;x<n;x++)for(int k=0;k<8;k++)for(int c=0;c<256;c++){U y=0;for(int b=0;b<8;b++)if((c>>b&1)&&8*k+b<n)y|=1ULL<<add(x,8*k+b);sh[x][k][c]=y;}
 for(int x=1;x<n;x++){int y=neg(x);if(x<y)rep.push_back(x);int o=1,z=x;while(z){z=add(z,x);o++;}bool prime=o>1;for(int p=2;p*p<=o;p++)if(o%p==0)prime=false;if(prime){int lo=x,z=x;for(int k=2;k<o;k++){z=add(z,x);lo=min(lo,z);}if(lo==x)period.push_back(x);}}
 counts.resize(rep.size()); nodes.resize(2*rep.size()+1);aper=def=nodes;mins.assign(nodes.size(),n+1);}
 int add(int a,int b){int z=0,m=1;for(int q:d){z+=((a%q+b%q)%q)*m;a/=q;b/=q;m*=q;}return z;}
 int neg(int a){int z=0,m=1;for(int q:d){z+=((q-a%q)%q)*m;a/=q;m*=q;}return z;}
 U shift(U a,int x){if(d.size()==1){if(n==64)return (a<<x)|(a>>(64-x));return ((a<<x)|(a>>(n-x)))&full;}U out=0;for(int k=0;k<(n+7)/8;k++,a>>=8)out|=sh[x][k][a&255];return out;}
 bool aperiodic(U a){if(a==full)return false;int s=__builtin_popcountll(a);if(gcd(n,s)==1)return true;for(int x:period){if(shift(a,x)==a)return false;}return true;}
 void dfs(int i,U b,int m){if(aborted)return;if(++visited>limit){aborted=true;return;}nodes[m]++;if(m){int z=__builtin_popcountll(b);if(4*z<m*(m+2)+4){bad=true;witness=counts;cout<<"COUNTEREXAMPLE n="<<n<<" m="<<m<<" sum="<<z<<" S:";for(int j=0;j<(int)rep.size();j++)if(counts[j])cout<<' '<<rep[j]<<':'<<counts[j];cout<<endl;aborted=true;return;}mins[m]=min(mins[m],z);maxm=max(maxm,m);}
  for(int j=i;j<(int)rep.size()&&!aborted;j++){int x=rep[j];U c=b|shift(b,x);if(!aperiodic(c))continue;counts[j]=1;dfs(j+1,c,m+1);if(!aborted){U e=c|shift(c,x);if(aperiodic(e)){counts[j]=2;dfs(j+1,e,m+2);}}counts[j]=0;}}
 void run(){auto t=chrono::steady_clock::now();dfs(0,1,0);cout<<"GROUP";for(int a:d)cout<<' '<<a;cout<<" nodes="<<visited<<" completed="<<!aborted<<" maxm="<<maxm<<" time="<<chrono::duration<double>(chrono::steady_clock::now()-t).count()<<" min:";for(int i=1;i<=maxm;i++)cout<<' '<<i<<':'<<mins[i];cout<<endl;}
};
void factors(int n,int min,vector<int>& f,vector<vector<int>>& out){if(n==1){out.push_back(f);return;}for(int q=min;q<=n;q++)if(n%q==0&&(f.empty()||q%f.back()==0)){f.push_back(q);factors(n/q,q,f,out);f.pop_back();}}
int main(int argc,char**argv){int lo=atoi(argv[1]),hi=atoi(argv[2]);long long limit=atoll(argv[3]);for(int n=lo;n<=hi;n++){vector<vector<int>> fs;vector<int> f;factors(n,2,f,fs);for(auto d:fs){Search s(d,limit);s.run();if(s.bad)return 1;}}}
