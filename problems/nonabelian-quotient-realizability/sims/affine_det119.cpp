#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <unordered_map>
#include <vector>
using U=uint64_t;
int main(int argc,char**argv){
 bool elementary=argc>1; const int n=9;
 auto add=[&](int a,int b){return elementary?((a%3+b%3)%3)+3*((a/3+b/3)%3):(a+b)%9;};
 auto neg=[&](int a){return elementary?((3-a%3)%3)+3*((3-a/3)%3):(9-a)%9;};
 U p[18];p[0]=1;for(int i=1;i<18;i++)p[i]=10*p[i-1];
 std::array<int,n> perm;std::iota(perm.begin(),perm.end(),0);
 std::unordered_map<U,int> seen;seen.reserve(3300000);U changes[n],codes[1<<n];
 do{
 U code=0;for(int i=0;i<n;i++){U a=p[add(perm[i],neg(i))],b=p[n+add(perm[i],i)];code+=a;changes[i]=b-a;}
 codes[0]=code;for(int s=1;s<(1<<n);s++)codes[s]=codes[s&(s-1)]+changes[__builtin_ctz(s)];
 int sign=1;for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)if(perm[i]>perm[j])sign=-sign;for(U x:codes)seen[x]+=sign;
 }while(std::next_permutation(perm.begin(),perm.end()));
 std::array<unsigned long long,10> total{},missing{},cancel{};std::vector<int> list;
 auto check=[&](auto&&self,int start,int remaining,U code,int k)->void{
 if(!remaining){total[k]++;if(!seen.count(code)){if(k&&k<n&&missing[k]<10){std::cout<<"missing "<<k<<":";for(int x:list)std::cout<<" "<<x;std::cout<<"\n";}missing[k]++;}else if(seen[code]==0){if(k&&k<n&&cancel[k]<3){std::cout<<"cancel "<<k<<":";for(int x:list)std::cout<<" "<<x;std::cout<<"\n";}cancel[k]++;}return;}
 for(int x=start;x<2*n;x++){list.push_back(x);self(self,x,remaining-1,code+p[x],k+(x>=n));list.pop_back();}};
 check(check,0,n,0,0);
 std::cout<<(elementary?"C3^2":"C9")<<" seen "<<seen.size()<<"\n";for(int k=0;k<=n;k++)std::cout<<k<<" "<<total[k]<<" "<<missing[k]<<" "<<cancel[k]<<"\n";
}
