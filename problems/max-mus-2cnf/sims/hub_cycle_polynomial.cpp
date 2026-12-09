#include <bits/stdc++.h>
using namespace std;
// Full-endpoint MUSs of the two-hub directed d-cycle family.
int main(){for(int d=1;d<=8;d++){int N=1<<d,all=N-1;vector<int>g;for(int s=1;s<N;s++)if(__builtin_popcount(s)<=2)g.push_back(s);vector<vector<int>>R(N,vector<int>(N));int numE=d==1?1:N;
 for(int E=0;E<numE;E++){vector<int>r(d);for(int i=0;i<d;i++){r[i]=1<<i;int j=i;while((E>>j&1)&&!(r[i]>>(j+1)%d&1)){j=(j+1)%d;r[i]|=1<<j;}}for(int s=1;s<N;s++){int i=__builtin_ctz(s);R[E][s]=R[E][s&(s-1)]|r[i];}}
 uint64_t count=0;map<int,uint64_t>hist;uint64_t groupcount=0;
 auto bad=[&](int E,int a,int b,int c,int e){return (R[E][c]&a)&&(R[E][c]&b)&&(R[E][e]&a)&&(R[E][e]&b);};
 for(int a:g)for(int b:g)for(int c:g)for(int e:g){if((a|b|c|e)!=all)continue;groupcount++;for(int E=0;E<numE;E++){if(!bad(E,a,b,c,e))continue;bool minimal=true;int A[]={a,b,c,e};for(int i=0;i<4&&minimal;i++)for(int s=A[i];s;s&=s-1){int bit=s&-s;A[i]^=bit;if(bad(E,A[0],A[1],A[2],A[3]))minimal=false;A[i]^=bit;if(!minimal)break;}if(!minimal)continue;for(int s=E;s;s&=s-1)if(bad(E^(s&-s),a,b,c,e)){minimal=false;break;}if(!minimal)continue;count++;hist[__builtin_popcount(a)+__builtin_popcount(b)+__builtin_popcount(c)+__builtin_popcount(e)+__builtin_popcount(E)]++;}}
 cout<<"d "<<d<<" full endpoint groups "<<groupcount<<" coeff "<<count<<" hist ";for(auto[k,v]:hist)cout<<k<<":"<<v<<" ";cout<<"\n";
}}
